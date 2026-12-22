//! Fast Lean module scanner and filesystem stat fingerprinter for Python tooling.

use rustc_hash::{FxHashMap, FxHashSet};
use std::fs;
use std::path::{Path, PathBuf};
use std::time::UNIX_EPOCH;

/// Result of scanning hand-written Lean modules in one pass.
pub struct LeanIndexOutput {
    pub decl_to_mods: Vec<(String, Vec<String>)>,
    pub mod_imports: Vec<(String, Vec<String>)>,
    pub has_instance: Vec<String>,
    pub decl_sigs: Vec<(String, String, String)>,
}

fn fnv1a_update(h: &mut u64, bytes: &[u8]) {
    for &b in bytes {
        *h ^= b as u64;
        *h = h.wrapping_mul(0x0000_0100_0000_01b3);
    }
}

fn collect_files(dir: &Path, out: &mut Vec<PathBuf>) -> Result<(), String> {
    let entries = fs::read_dir(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    for entry in entries {
        let entry = entry.map_err(|e| format!("{}: {e}", dir.display()))?;
        let path = entry.path();
        let ft = entry
            .file_type()
            .map_err(|e| format!("{}: {e}", path.display()))?;
        if ft.is_dir() {
            collect_files(&path, out)?;
        } else if ft.is_file() {
            out.push(path);
        }
    }
    Ok(())
}

/// Fast stat-based fingerprint over a list of files and directories.
pub fn stat_fingerprint(prefix: &str, roots: &[String]) -> Result<String, String> {
    let mut files: Vec<PathBuf> = Vec::new();
    let mut subdirs: Vec<PathBuf> = Vec::new();
    for root in roots {
        let p = Path::new(root);
        if p.is_file() {
            files.push(p.to_path_buf());
        } else if p.is_dir() {
            let entries = fs::read_dir(p).map_err(|e| format!("{}: {e}", p.display()))?;
            for entry in entries {
                let entry = entry.map_err(|e| format!("{}: {e}", p.display()))?;
                let path = entry.path();
                let ft = entry
                    .file_type()
                    .map_err(|e| format!("{}: {e}", path.display()))?;
                if ft.is_dir() {
                    subdirs.push(path);
                } else if ft.is_file() {
                    files.push(path);
                }
            }
        }
    }
    if subdirs.len() >= 8 {
        let per_dir: Vec<Vec<PathBuf>> = crate::par::try_map_indexed(&subdirs, 0, 2, |d| {
            let mut local = Vec::new();
            collect_files(d, &mut local)?;
            Ok::<_, String>(local)
        })?;
        for v in per_dir {
            files.extend(v);
        }
    } else {
        for d in &subdirs {
            collect_files(d, &mut files)?;
        }
    }
    files.sort_unstable_by(|a, b| {
        a.as_os_str()
            .as_encoded_bytes()
            .cmp(b.as_os_str().as_encoded_bytes())
    });
    let stats: Vec<(u128, u64)> = crate::par::try_map_indexed(&files, 0, 128, |p| -> Result<(u128, u64), String> {
        let meta = fs::metadata(p).map_err(|e| format!("{}: {e}", p.display()))?;
        let mtime_ns = meta
            .modified()
            .ok()
            .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
            .map_or(0u128, |d| d.as_nanos());
        Ok((mtime_ns, meta.len()))
    })?;
    let mut h1 = 0xcbf2_9ce4_8422_2325u64;
    let mut h2 = 0x8422_2325_cbf2_9ce4u64;
    fnv1a_update(&mut h1, prefix.as_bytes());
    fnv1a_update(&mut h2, prefix.as_bytes());
    for (p, &(mtime_ns, len)) in files.iter().zip(&stats) {
        let path_bytes = p.as_os_str().as_encoded_bytes();
        fnv1a_update(&mut h1, path_bytes);
        fnv1a_update(&mut h1, &mtime_ns.to_le_bytes());
        fnv1a_update(&mut h1, &len.to_le_bytes());
        fnv1a_update(&mut h2, &len.to_le_bytes());
        fnv1a_update(&mut h2, path_bytes);
        fnv1a_update(&mut h2, &mtime_ns.to_le_bytes());
    }
    Ok(format!("{h1:016x}{h2:016x}"))
}

/// Exact same digest as [`stat_fingerprint(prefix, &[dir])`], reusing already-stat'd direct
/// children `(filename, mtime_ns, size)` so callers that already read the directory's files do
/// not `stat()` thousands of files a second time.
pub fn stat_fingerprint_dir_with_known(
    prefix: &str,
    dir: &Path,
    known: &rustc_hash::FxHashMap<&str, (u128, u64)>,
) -> Result<String, String> {
    let mut entries_out: Vec<(PathBuf, u128, u64)> = Vec::with_capacity(known.len() + 8);
    let mut extra_files: Vec<PathBuf> = Vec::new();
    let mut subdirs: Vec<PathBuf> = Vec::new();
    let rd = fs::read_dir(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    for entry in rd {
        let entry = entry.map_err(|e| format!("{}: {e}", dir.display()))?;
        let path = entry.path();
        let ft = entry
            .file_type()
            .map_err(|e| format!("{}: {e}", path.display()))?;
        if ft.is_dir() {
            subdirs.push(path);
        } else if ft.is_file() {
            if let Some(name) = entry.file_name().to_str() {
                if let Some(&(mtime_ns, len)) = known.get(name) {
                    entries_out.push((path, mtime_ns, len));
                    continue;
                }
            }
            extra_files.push(path);
        }
    }
    for d in &subdirs {
        collect_files(d, &mut extra_files)?;
    }
    for p in extra_files {
        let meta = fs::metadata(&p).map_err(|e| format!("{}: {e}", p.display()))?;
        let mtime_ns = meta
            .modified()
            .ok()
            .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
            .map_or(0u128, |d| d.as_nanos());
        entries_out.push((p, mtime_ns, meta.len()));
    }
    entries_out.sort_unstable_by(|a, b| {
        a.0.as_os_str()
            .as_encoded_bytes()
            .cmp(b.0.as_os_str().as_encoded_bytes())
    });
    let mut h1 = 0xcbf2_9ce4_8422_2325u64;
    let mut h2 = 0x8422_2325_cbf2_9ce4u64;
    fnv1a_update(&mut h1, prefix.as_bytes());
    fnv1a_update(&mut h2, prefix.as_bytes());
    for (p, mtime_ns, len) in &entries_out {
        let path_bytes = p.as_os_str().as_encoded_bytes();
        fnv1a_update(&mut h1, path_bytes);
        fnv1a_update(&mut h1, &mtime_ns.to_le_bytes());
        fnv1a_update(&mut h1, &len.to_le_bytes());
        fnv1a_update(&mut h2, &len.to_le_bytes());
        fnv1a_update(&mut h2, path_bytes);
        fnv1a_update(&mut h2, &mtime_ns.to_le_bytes());
    }
    Ok(format!("{h1:016x}{h2:016x}"))
}

fn is_ident_char(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_' || b == b'.' || b == b'\''
}

fn is_ns_ident_char(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_' || b == b'.'
}

fn qualified_name(stack: &[(bool, Option<String>)], name: &str) -> String {
    if let Some(rest) = name.strip_prefix("_root_.") {
        return rest.to_string();
    }
    let mut out = String::new();
    for (is_ns, nm) in stack {
        if *is_ns {
            if let Some(seg) = nm {
                if !out.is_empty() {
                    out.push('.');
                }
                out.push_str(seg);
            }
        }
    }
    if !out.is_empty() {
        out.push('.');
    }
    out.push_str(name);
    out
}

fn skip_attrs(mut s: &str) -> &str {
    loop {
        if let Some(rest) = s.strip_prefix("@[") {
            if let Some(end) = rest.find(']') {
                s = rest[end + 1..].trim_start();
                continue;
            }
        }
        break;
    }
    s
}

fn strip_word<'a>(s: &'a str, word: &str) -> Option<&'a str> {
    let rest = s.strip_prefix(word)?;
    if rest.is_empty() || rest.as_bytes()[0].is_ascii_whitespace() {
        Some(rest.trim_start())
    } else {
        None
    }
}

fn parse_import(s: &str) -> Option<&str> {
    let mut cur = s;
    if let Some(r) = cur.strip_prefix("public ") {
        cur = r;
    }
    if let Some(r) = cur.strip_prefix("meta ") {
        cur = r;
    }
    cur = cur.strip_prefix("import")?;
    if let Some(r) = cur.strip_prefix(" all") {
        cur = r;
    }
    cur = cur.strip_prefix(' ')?;
    if !cur.starts_with("TopologyByExample.") {
        return None;
    }
    let bytes = cur.as_bytes();
    let mut end = "TopologyByExample.".len();
    while end < bytes.len() && is_ns_ident_char(bytes[end]) {
        end += 1;
    }
    if end > "TopologyByExample.".len() {
        Some(&cur[..end])
    } else {
        None
    }
}

fn find_sig_stop(joined: &str) -> Option<usize> {
    let bytes = joined.as_bytes();
    let mut i = 0;
    while i < bytes.len() {
        if bytes[i] == b':' && i + 1 < bytes.len() && bytes[i + 1] == b'=' {
            return Some(i);
        }
        if bytes[i..].starts_with(b"where") {
            let prev_ok = i == 0 || !is_word_char(bytes[i - 1]);
            let next_ok = i + 5 == bytes.len() || !is_word_char(bytes[i + 5]);
            if prev_ok && next_ok {
                return Some(i);
            }
        }
        i += 1;
    }
    None
}

fn is_word_char(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_'
}

fn normalize_ws(parts: &[&str]) -> String {
    let mut out = String::new();
    for part in parts {
        for tok in part.split_whitespace() {
            if !out.is_empty() {
                out.push(' ');
            }
            out.push_str(tok);
        }
    }
    out
}

struct ModuleScan {
    mod_name: String,
    decls: Vec<String>,
    imps: Vec<String>,
    has_inst: bool,
    sigs: Vec<(String, String)>,
}

fn scan_one_lean_module(base: &Path, mod_name: &str) -> Result<ModuleScan, String> {
    let mut path = base.to_path_buf();
    for seg in mod_name.split('.') {
        path.push(seg);
    }
    path.set_extension("lean");
    let text = fs::read_to_string(&path).map_err(|e| format!("{}: {e}", path.display()))?;
    let lines: Vec<&str> = text.lines().collect();
    let mut imps: FxHashSet<String> = FxHashSet::default();
    let mut decls: FxHashSet<String> = FxHashSet::default();
    let mut sigs: Vec<(String, String)> = Vec::new();
    let mut seen_sigs: FxHashSet<String> = FxHashSet::default();
    let mut stack: Vec<(bool, Option<String>)> = Vec::new();
    let mut mod_has_inst = false;

    for (idx, &raw_line) in lines.iter().enumerate() {
        let s = raw_line.trim();
        if s.is_empty() {
            continue;
        }
        let b0 = s.as_bytes()[0];
        if !matches!(
            b0,
            b'@' | b'p' | b'm' | b'i' | b'n' | b's' | b'e' | b'l' | b'u' | b'd' | b'a' | b't' | b'c' | b'o'
        ) {
            continue;
        }

        if let Some(imp) = parse_import(s) {
            imps.insert(imp.to_string());
            continue;
        }

        if let Some(rest) = strip_word(s, "namespace") {
            let bytes = rest.as_bytes();
            let mut end = 0;
            while end < bytes.len() && is_ns_ident_char(bytes[end]) {
                end += 1;
            }
            if end > 0 {
                for seg in rest[..end].split('.') {
                    stack.push((true, Some(seg.to_string())));
                }
                continue;
            }
        }

        // `section [name]` (with optional attrs / public / noncomputable)
        {
            let mut cur = skip_attrs(s);
            loop {
                if let Some(r) = strip_word(cur, "public") {
                    cur = r;
                } else if let Some(r) = strip_word(cur, "noncomputable") {
                    cur = r;
                } else {
                    break;
                }
            }
            if let Some(rest) = strip_word(cur, "section") {
                if rest.is_empty() {
                    stack.push((false, None));
                    continue;
                } else if rest.as_bytes().iter().all(|&b| is_ns_ident_char(b)) {
                    stack.push((false, Some(rest.to_string())));
                    continue;
                }
            }
        }

        // `end [name]`
        if let Some(rest) = strip_word(s, "end") {
            if rest.is_empty() || rest.as_bytes().iter().all(|&b| is_ns_ident_char(b)) {
                if !stack.is_empty() {
                    if rest.is_empty() {
                        stack.pop();
                    } else {
                        for seg in rest.split('.').rev() {
                            while let Some((_, nm)) = stack.pop() {
                                if nm.as_deref() == Some(seg) {
                                    break;
                                }
                            }
                        }
                    }
                }
                continue;
            }
        }

        // Declaration or instance
        let mut cur = skip_attrs(s);
        let mut has_local = false;
        let mut has_unsafe = false;
        loop {
            if let Some(r) = strip_word(cur, "public")
                .or_else(|| strip_word(cur, "private"))
                .or_else(|| strip_word(cur, "protected"))
                .or_else(|| strip_word(cur, "noncomputable"))
                .or_else(|| strip_word(cur, "scoped"))
            {
                cur = r;
            } else if let Some(r) = strip_word(cur, "local") {
                has_local = true;
                cur = r;
            } else if let Some(r) = strip_word(cur, "unsafe") {
                has_unsafe = true;
                cur = r;
            } else {
                break;
            }
        }

        // Match `def|abbrev|theorem|lemma|structure|inductive|class|opaque <name>`
        let decl_kw = [
            "def",
            "abbrev",
            "theorem",
            "lemma",
            "structure",
            "inductive",
            "class",
            "opaque",
        ]
        .iter()
        .find_map(|&kw| strip_word(cur, kw).map(|r| (kw, r)));

        if let Some((kw, rest)) = decl_kw {
            let bytes = rest.as_bytes();
            let mut end = 0;
            while end < bytes.len() && is_ident_char(bytes[end]) {
                end += 1;
            }
            if end > 0 {
                let name = &rest[..end];
                let full = qualified_name(&stack, name);
                decls.insert(full.clone());

                if (kw == "theorem" || kw == "lemma")
                    && !has_unsafe
                    && seen_sigs.insert(full.clone())
                {
                    let mut chunk: Vec<&str> = Vec::with_capacity(16);
                    chunk.push(&rest[end..]);
                    let mut joined = normalize_ws(&chunk);
                    if !joined.contains(" :=")
                        && !joined.ends_with(":=")
                        && !joined.contains(" where")
                    {
                        let limit = (idx + 16).min(lines.len());
                        for &next_line in &lines[idx + 1..limit] {
                            chunk.push(next_line);
                            joined = normalize_ws(&chunk);
                            if joined.contains(" :=")
                                || joined.ends_with(":=")
                                || joined.contains(" where")
                            {
                                break;
                            }
                        }
                    }
                    let sig = if let Some(pos) = find_sig_stop(&joined) {
                        joined[..pos].trim().to_string()
                    } else {
                        joined
                    };
                    sigs.push((full, sig));
                }
                continue;
            }
        }

        // Match `instance ...`
        if !has_unsafe {
            if let Some(after_inst) = cur.strip_prefix("instance") {
                let boundary = after_inst.is_empty()
                    || !is_word_char(after_inst.as_bytes()[0]);
                if boundary {
                    if has_local {
                        continue;
                    }
                    mod_has_inst = true;
                    let mut rest = after_inst.trim();
                    if let Some(after_p) = rest.strip_prefix("(priority") {
                        if let Some(close) = after_p.find(')') {
                            rest = after_p[close + 1..].trim_start();
                        }
                    }
                    let bytes = rest.as_bytes();
                    if !bytes.is_empty() && (bytes[0].is_ascii_alphabetic() || bytes[0] == b'_') {
                        let mut end = 1;
                        while end < bytes.len() && is_ident_char(bytes[end]) {
                            end += 1;
                        }
                        let iname = &rest[..end];
                        let next_ok = end == bytes.len() || !is_word_char(bytes[end]);
                        if next_ok && iname != "where" && iname != "by" {
                            let full = qualified_name(&stack, iname);
                            decls.insert(full);
                        }
                    }
                }
            }
        }
    }

    Ok(ModuleScan {
        mod_name: mod_name.to_string(),
        decls: decls.into_iter().collect(),
        imps: imps.into_iter().collect(),
        has_inst: mod_has_inst,
        sigs,
    })
}

/// Index all declarations, imports, instances, and theorem/lemma signatures across `modules`.
pub fn index_lean_modules(lean_dir: &str, modules: &[String]) -> Result<LeanIndexOutput, String> {
    let base = Path::new(lean_dir);
    let scanned = crate::par::try_map_indexed(modules, 0, 16, |mod_name| {
        scan_one_lean_module(base, mod_name)
    })?;
    let mut decl_to_mods: FxHashMap<String, FxHashSet<String>> = FxHashMap::default();
    let mut mod_imports: Vec<(String, Vec<String>)> = Vec::with_capacity(scanned.len());
    let mut has_instance: Vec<String> = Vec::new();
    let mut decl_sigs: Vec<(String, String, String)> = Vec::new();

    for m in scanned {
        for d in m.decls {
            decl_to_mods.entry(d).or_default().insert(m.mod_name.clone());
        }
        for (full, sig) in m.sigs {
            decl_sigs.push((m.mod_name.clone(), full, sig));
        }
        if m.has_inst {
            has_instance.push(m.mod_name.clone());
        }
        mod_imports.push((m.mod_name, m.imps));
    }

    let decl_vec = decl_to_mods
        .into_iter()
        .map(|(k, v)| (k, v.into_iter().collect()))
        .collect();

    Ok(LeanIndexOutput {
        decl_to_mods: decl_vec,
        mod_imports,
        has_instance,
        decl_sigs,
    })
}
