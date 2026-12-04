[1mdiff --git a/pages/blog/[slug].js b/pages/blog/[slug].js[m
[1mindex 69f7569..5373e03 100644[m
[1m--- a/pages/blog/[slug].js[m
[1m+++ b/pages/blog/[slug].js[m
[36m@@ -77,20 +77,272 @@[m [mfunction extractFAQSchema(content) {[m
 }[m
 [m
 function mdToHtml(md) {[m
[31m-  return md[m
[31m-    .replace(/^### (.+)$/gm,"<h3 style='font-size:1rem;font-weight:700;color:#0D6E6E;margin:1.5rem 0 .5rem'>$1</h3>")[m
[31m-    .replace(/^## (.+)$/gm,"<h2 style='font-size:1.15rem;font-weight:800;color:#0A2A2A;margin:2rem 0 .625rem;padding-bottom:.5rem;border-bottom:2px solid #E6F4F1'>$1</h2>")[m
[31m-    .replace(/\*\*(.+?)\*\*/g,"<strong style='font-weight:700;color:#0A2A2A'>$1</strong>")[m
[31m-    .replace(/\*(.+?)\*/g,"<em>$1</em>")[m
[31m-    .replace(/\[(.+?)\]\((.+?)\)/g,'<a href="$2" target="_blank" rel="noopener" style="color:#0D6E6E;text-decoration:underline;font-weight:600">$1</a>')[m
[31m-    .replace(/^- (.+)$/gm,"<li style='margin-bottom:.35rem;color:#374151'>$1</li>")[m
[31m-    .replace(/^(\d+)\. (.+)$/gm,"<li style='margin-bottom:.35rem;color:#374151'>$2</li>")[m
[31m-    .replace(/(<li.*<\/li>\n?)+/g,m=>`<ul style='padding-left:1.5rem;margin:.75rem 0'>${m}</ul>`)[m
[31m-    .replace(/\n\n/g,"</p><p style='margin-bottom:1rem;color:#374151;font-size:14px;line-height:1.75'>")[m
[31m-    .replace(/^(?!<[hup])(.+)$/gm,"<p style='margin-bottom:1rem;color:#374151;font-size:14px;line-height:1.75'>$1</p>")[m
[31m-    .replace(/<p style[^>]+><\/p>/g,"");[m
[31m-}[m
[32m+[m[32m  const lines = String(md || "").replace(/\r\n/g, "\n").split("\n");[m
[32m+[m[32m  const html = [];[m
[32m+[m[32m  let paragraph = [];[m
[32m+[m[32m  let listType = null;[m
[32m+[m[32m  let tableRows = [];[m
[32m+[m[32m  let inTable = false;[m
[32m+[m
[32m+[m[32m  const escapeHtml = (value) =>[m
[32m+[m[32m    String(value)[m
[32m+[m[32m      .replace(/&/g, "&amp;")[m
[32m+[m[32m      .replace(/</g, "&lt;")[m
[32m+[m[32m      .replace(/>/g, "&gt;")[m
[32m+[m[32m      .replace(/"/g, "&quot;")[m
[32m+[m[32m      .replace(/'/g, "&#39;");[m
[32m+[m
[32m+[m[32m  const inline = (value) => {[m
[32m+[m[32m    let text = escapeHtml(value);[m
[32m+[m
[32m+[m[32m    text = text.replace([m
[32m+[m[32m      /\[([^\]]+)\]\((https?:\/\/[^)\s]+)\)/g,[m
[32m+[m[32m      '<a href="$2" target="_blank" rel="noopener noreferrer" style="color:#0D6E6E;text-decoration:underline;font-weight:600">$1</a>'[m
[32m+[m[32m    );[m
[32m+[m
[32m+[m[32m    text = text.replace([m
[32m+[m[32m      /\*\*(.+?)\*\*/g,[m
[32m+[m[32m      '<strong style="font-weight:700;color:#0A2A2A">$1</strong>'[m
[32m+[m[32m    );[m
[32m+[m
[32m+[m[32m    text = text.replace([m
[32m+[m[32m      /(?<!\*)\*([^*]+)\*(?!\*)/g,[m
[32m+[m[32m      "<em>$1</em>"[m
[32m+[m[32m    );[m
[32m+[m
[32m+[m[32m    return text;[m
[32m+[m[32m  };[m
[32m+[m
[32m+[m[32m  const closeList = () => {[m
[32m+[m[32m    if (!listType) return;[m
[32m+[m[32m    html.push(`</${listType}>`);[m
[32m+[m[32m    listType = null;[m
[32m+[m[32m  };[m
[32m+[m
[32m+[m[32m  const closeParagraph = () => {[m
[32m+[m[32m    if (!paragraph.length) return;[m
[32m+[m
[32m+[m[32m    html.push([m
[32m+[m[32m      `<p style="margin-bottom:1rem;color:#374151;font-size:14px;line-height:1.75">${inline(paragraph.join(" "))}</p>`[m
[32m+[m[32m    );[m
[32m+[m
[32m+[m[32m    paragraph = [];[m
[32m+[m[32m  };[m
[32m+[m
[32m+[m[32m  const closeTable = () => {[m
[32m+[m[32m    if (!inTable || !tableRows.length) return;[m
[32m+[m
[32m+[m[32m    const header = tableRows[0];[m
[32m+[m[32m    const body = tableRows.slice(1);[m
[32m+[m
[32m+[m[32m    let tableHtml = `[m
[32m+[m[32m      <div style="overflow-x:auto;margin:1.25rem 0">[m
[32m+[m[32m        <table style="width:100%;border-collapse:collapse;font-size:14px">[m
[32m+[m[32m          <thead>[m
[32m+[m[32m            <tr>[m
[32m+[m[32m    `;[m
[32m+[m
[32m+[m[32m    header.forEach((cell) => {[m
[32m+[m[32m      tableHtml += `[m
[32m+[m[32m        <th style="text-align:left;padding:.75rem;border:1px solid #E5E7EB;background:#F0F9F7;font-weight:700;color:#0A2A2A">[m
[32m+[m[32m          ${inline(cell)}[m
[32m+[m[32m        </th>[m
[32m+[m[32m      `;[m
[32m+[m[32m    });[m
[32m+[m
[32m+[m[32m    tableHtml += `[m
[32m+[m[32m            </tr>[m
[32m+[m[32m          </thead>[m
[32m+[m[32m          <tbody>[m
[32m+[m[32m    `;[m
[32m+[m
[32m+[m[32m    body.forEach((row) => {[m
[32m+[m[32m      tableHtml += "<tr>";[m
[32m+[m
[32m+[m[32m      row.forEach((cell) => {[m
[32m+[m[32m        tableHtml += `[m
[32m+[m[32m          <td style="padding:.75rem;border:1px solid #E5E7EB;color:#374151;vertical-align:top">[m
[32m+[m[32m            ${inline(cell)}[m
[32m+[m[32m          </td>[m
[32m+[m[32m        `;[m
[32m+[m[32m      });[m
[32m+[m
[32m+[m[32m      tableHtml += "</tr>";[m
[32m+[m[32m    });[m
[32m+[m
[32m+[m[32m    tableHtml += `[m
[32m+[m[32m          </tbody>[m
[32m+[m[32m        </table>[m
[32m+[m[32m      </div>[m
[32m+[m[32m    `;[m
[32m+[m
[32m+[m[32m    html.push(tableHtml);[m
[32m+[m
[32m+[m[32m    tableRows = [];[m
[32m+[m[32m    inTable = false;[m
[32m+[m[32m  };[m
[32m+[m
[32m+[m[32m  const isTableRow = (line) =>[m
[32m+[m[32m    /^\s*\|.*\|\s*$/.test(line);[m
[32m+[m
[32m+[m[32m  const isTableSeparator = (line) =>[m
[32m+[m[32m    /^\s*\|(?:\s*:?-+:?\s*\|)+\s*$/.test(line);[m
[32m+[m
[32m+[m[32m  const parseTableRow = (line) =>[m
[32m+[m[32m    line[m
[32m+[m[32m      .trim()[m
[32m+[m[32m      .replace(/^\|/, "")[m
[32m+[m[32m      .replace(/\|$/, "")[m
[32m+[m[32m      .split("|")[m
[32m+[m[32m      .map((cell) => cell.trim());[m
[32m+[m
[32m+[m[32m  for (let i = 0; i < lines.length; i++) {[m
[32m+[m[32m    const line = lines[i];[m
[32m+[m[32m    const trimmed = line.trim();[m
[32m+[m
[32m+[m[32m    if (!trimmed) {[m
[32m+[m[32m      closeParagraph();[m
[32m+[m
[32m+[m[32m      if (inTable) {[m
[32m+[m[32m        closeTable();[m
[32m+[m[32m      }[m
[32m+[m
[32m+[m[32m      continue;[m
[32m+[m[32m    }[m
[32m+[m
[32m+[m[32m    if ([m
[32m+[m[32m      /^(\*\s*){3,}$/.test(trimmed) ||[m
[32m+[m[32m      /^(-\s*){3,}$/.test(trimmed) ||[m
[32m+[m[32m      /^(_\s*){3,}$/.test(trimmed)[m
[32m+[m[32m    ) {[m
[32m+[m[32m      closeParagraph();[m
[32m+[m[32m      closeList();[m
[32m+[m[32m      closeTable();[m
[32m+[m
[32m+[m[32m      html.push([m
[32m+[m[32m        '<hr style="border:0;border-top:1px solid #E6F4F1;margin:2rem 0">'[m
[32m+[m[32m      );[m
[32m+[m
[32m+[m[32m      continue;[m
[32m+[m[32m    }[m
[32m+[m
[32m+[m[32m    if (isTableRow(line)) {[m
[32m+[m[32m      const nextLine = lines[i + 1] || "";[m
[32m+[m
[32m+[m[32m      if (!inTable && isTableSeparator(nextLine)) {[m
[32m+[m[32m        closeParagraph();[m
[32m+[m[32m        closeList();[m
[32m+[m
[32m+[m[32m        tableRows = [parseTableRow(line)];[m
[32m+[m[32m        inTable = true;[m
 [m
[32m+[m[32m        i++;[m
[32m+[m[32m        continue;[m
[32m+[m[32m      }[m
[32m+[m
[32m+[m[32m      if (inTable) {[m
[32m+[m[32m        tableRows.push(parseTableRow(line));[m
[32m+[m[32m        continue;[m
[32m+[m[32m      }[m
[32m+[m[32m    }[m
[32m+[m
[32m+[m[32m    if (inTable) {[m
[32m+[m[32m      closeTable();[m
[32m+[m[32m    }[m
[32m+[m
[32m+[m[32m    let match = trimmed.match(/^###\s+(.+)$/);[m
[32m+[m
[32m+[m[32m    if (match) {[m
[32m+[m[32m      closeParagraph();[m
[32m+[m[32m      closeList();[m
[32m+[m
[32m+[m[32m      html.push([m
[32m+[m[32m        `<h3 style="font-size:1rem;font-weight:700;color:#0D6E6E;margin:1.5rem 0 .5rem">${inline(match[1])}</h3>`[m
[32m+[m[32m      );[m
[32m+