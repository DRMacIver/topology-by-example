//! The index of the hand-written Lean library that the query data and the content tools look
//! declarations up in (`content_lean._hand_written_index`), held in Rust and kept from one
//! process to the next.
//!
//! Each module is scanned by [`crate::leanscan::index_lean_modules`] (its declarations, imports,
//! instances and theorem signatures), so what is indexed is exactly what that scan finds. The
//! scan of a module is a function of its file alone: a cache file keeps it by the file's
//! modification time and size, and only the modules whose file is new or changed are scanned
//! (on threads of this call's own, which end before it returns).

use crate::leanscan;
use rustc_hash::{FxHashMap, FxHashSet};
use std::fs;
use std::io::Write;
use std::path::{Path, PathBuf};
use std::time::UNIX_EPOCH;

const SPACES_PREFIX: &str = "TopologyByExample.Spaces.";

/// What one module's file says.
#[derive(Clone, Default, Debug, PartialEq, Eq)]
pub struct ModuleScan {
    /// The qualified names declared (sorted).
    pub decls: Vec<String>,
    /// The library modules imported (sorted).
    pub imports: Vec<String>,
    /// Does it declare an instance that is not local?
    pub has_instance: bool,
    /// For a `Spaces.*` module with an instance: does it give instances to a space declared
    /// elsewhere (it has `instance ` and, outside instance binders, no `TopologicalSpace `)?
    pub companion: bool,
    /// The signatures of its theorems and lemmas, by qualified name (sorted by name).
    pub sigs: Vec<(String, String)>,
}

/// `re.sub(r"\[[^\]]*TopologicalSpace[^\]]*\]", "", text)` has no `TopologicalSpace `.
fn no_topology_outside_binders(text: &str) -> bool {
    let bytes = text.as_bytes();
    let needle = b"TopologicalSpace";
    let mut rest: Vec<u8> = Vec::with_capacity(bytes.len());
    let mut i = 0;
    while i < bytes.len() {
        if bytes[i] == b'[' {
            if let Some(close) = memchr::memchr(b']', &bytes[i + 1..]) {
                let inner = &bytes[i + 1..i + 1 + close];
                if memchr::memmem::find(inner, needle).is_some() {
                    i += close + 2;
                    continue;
                }
            }
        }
        rest.push(bytes[i]);
        i += 1;
    }
    memchr::memmem::find(&rest, b"TopologicalSpace ").is_none()
}

fn module_path(lean_dir: &Path, module: &str) -> PathBuf {
    let mut path = lean_dir.to_path_buf();
    for seg in module.split('.') {
        path.push(seg);
    }
    path.set_extension("lean");
    path
}

/// Scan one module's file.
pub fn scan_module(lean_dir: &str, module: &str) -> Result<ModuleScan, String> {
    let out = leanscan::index_lean_modules(lean_dir, &[module.to_string()])?;
    let mut decls: Vec<String> = out.decl_to_mods.into_iter().map(|(k, _)| k).collect();
    decls.sort_unstable();
    let mut imports: Vec<String> = out.mod_imports.into_iter().flat_map(|(_, v)| v).collect();
    imports.sort_unstable();
    let has_instance = !out.has_instance.is_empty();
    let mut sigs: Vec<(String, String)> = out.decl_sigs.into_iter().map(|(_, d, s)| (d, s)).collect();
    sigs.sort_by(|a, b| a.0.cmp(&b.0));
    let mut companion = false;
    if has_instance && module.starts_with(SPACES_PREFIX) {
        let path = module_path(Path::new(lean_dir), module);
        let text = fs::read_to_string(&path).map_err(|e| format!("{}: {e}", path.display()))?;
        companion = text.contains("instance ") && no_topology_outside_binders(&text);
    }
    Ok(ModuleScan { decls, imports, has_instance, companion, sigs })
}

/// The index of a list of modules.
pub struct LeanIndex {
    pub modules: Vec<String>,
    pub scans: Vec<ModuleScan>,
    module_index: FxHashMap<String, u32>,
    decl_to_mods: FxHashMap<String, Vec<u32>>,
    /// The companion modules of a `Spaces.*` module (`space_ext_instances`).
    space_ext: FxHashMap<String, Vec<u32>>,
    /// How many modules were scanned afresh by [`LeanIndex::load`] (the rest came from its cache).
    pub scanned: usize,
}

// ----- the cache file

fn cache_magic() -> Vec<u8> {
    // (the scans kept are those of this scanner: its source is part of the file's first line)
    let mut h = 0xcbf2_9ce4_8422_2325u64;
    for src in [include_str!("leanscan.rs"), include_str!("kbindex.rs")] {
        for &b in src.as_bytes() {
            h ^= b as u64;
            h = h.wrapping_mul(0x0000_0100_0000_01b3);
        }
    }
    format!("tbx-lean-index 1 {h:016x}\n").into_bytes()
}

fn put_u32(out: &mut Vec<u8>, n: usize) {
    out.extend_from_slice(&(n as u32).to_le_bytes());
}

fn put_str(out: &mut Vec<u8>, s: &str) {
    put_u32(out, s.len());
    out.extend_from_slice(s.as_bytes());
}

struct Reader<'a> {
    data: &'a [u8],
    at: usize,
}

impl<'a> Reader<'a> {
    fn bytes(&mut self, n: usize) -> Option<&'a [u8]> {
        let end = self.at.checked_add(n)?;
        let got = self.data.get(self.at..end)?;
        self.at = end;
        Some(got)
    }
    fn u32(&mut self) -> Option<usize> {
        Some(u32::from_le_bytes(self.bytes(4)?.try_into().ok()?) as usize)
    }
    fn u64(&mut self) -> Option<u64> {
        Some(u64::from_le_bytes(self.bytes(8)?.try_into().ok()?))
    }
    fn str(&mut self) -> Option<&'a str> {
        let n = self.u32()?;
        std::str::from_utf8(self.bytes(n)?).ok()
    }
    fn string(&mut self) -> Option<String> {
        self.str().map(str::to_string)
    }
}

type Stat = (u64, u64); // modification time (ns), size

fn file_stat(path: &Path) -> Result<Stat, String> {
    let meta = fs::metadata(path).map_err(|e| format!("{}: {e}", path.display()))?;
    let mtime = meta
        .modified()
        .ok()
        .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
        .map_or(0u64, |d| d.as_nanos() as u64);
    Ok((mtime, meta.len()))
}

fn write_entry(out: &mut Vec<u8>, name: &str, stat: Stat, scan: &ModuleScan) {
    put_str(out, name);
    out.extend_from_slice(&stat.0.to_le_bytes());
    out.extend_from_slice(&stat.1.to_le_bytes());
    out.push(scan.has_instance as u8 | (scan.companion as u8) << 1);
    put_u32(out, scan.decls.len());
    for d in &scan.decls {
        put_str(out, d);
    }
    put_u32(out, scan.imports.len());
    for d in &scan.imports {
        put_str(out, d);
    }
    put_u32(out, scan.sigs.len());
    for (d, s) in &scan.sigs {
        put_str(out, d);
        put_str(out, s);
    }
}

/// The entries of a cache file, each as (name, stat, where its scan starts); `None` if the file
/// is not one of this scanner's or is cut short.
fn read_entries(data: &[u8]) -> Option<FxHashMap<&str, (Stat, usize)>> {
    let magic = cache_magic();
    if !data.starts_with(&magic) {
        return None;
    }
    let mut r = Reader { data, at: magic.len() };
    let n = r.u32()?;
    let mut out = FxHashMap::default();
    out.reserve(n);
    for _ in 0..n {
        let name = r.str()?;
        let stat = (r.u64()?, r.u64()?);
        let start = r.at;
        // (skipped here, read by `read_scan` for the modules that are wanted and unchanged)
        r.bytes(1)?;
        for _ in 0..r.u32()? {
            let len = r.u32()?;
            r.bytes(len)?;
        }
        for _ in 0..r.u32()? {
            let len = r.u32()?;
            r.bytes(len)?;
        }
        for _ in 0..r.u32()? {
            let len = r.u32()?;
            r.bytes(len)?;
            let len = r.u32()?;
            r.bytes(len)?;
        }
        out.insert(name, (stat, start));
    }
    Some(out)
}

fn read_scan(data: &[u8], start: usize) -> Option<ModuleScan> {
    let mut r = Reader { data, at: start };
    let flags = r.bytes(1)?[0];
    let mut scan = ModuleScan {
        has_instance: flags & 1 != 0,
        companion: flags & 2 != 0,
        ..ModuleScan::default()
    };
    let n = r.u32()?;
    scan.decls.reserve(n);
    for _ in 0..n {
        scan.decls.push(r.string()?);
    }
    let n = r.u32()?;
    scan.imports.reserve(n);
    for _ in 0..n {
        scan.imports.push(r.string()?);
    }
    let n = r.u32()?;
    scan.sigs.reserve(n);
    for _ in 0..n {
        let d = r.string()?;
        scan.sigs.push((d, r.string()?));
    }
    Some(scan)
}

impl LeanIndex {
    /// The index of scans made already (one per module).
    pub fn from_scans(modules: Vec<String>, scans: Vec<ModuleScan>) -> Self {
        let mut module_index: FxHashMap<String, u32> = FxHashMap::default();
        for (i, m) in modules.iter().enumerate() {
            module_index.insert(m.clone(), i as u32);
        }
        let mut decl_to_mods: FxHashMap<String, Vec<u32>> = FxHashMap::default();
        decl_to_mods.reserve(scans.iter().map(|s| s.decls.len()).sum());
        for (i, scan) in scans.iter().enumerate() {
            for d in &scan.decls {
                match decl_to_mods.get_mut(d.as_str()) {
                    Some(v) => {
                        if v.last() != Some(&(i as u32)) {
                            v.push(i as u32)
                        }
                    }
                    None => {
                        decl_to_mods.insert(d.clone(), vec![i as u32]);
                    }
                }
            }
        }
        // Companion `Spaces.*` modules, by each space module they import (through space modules
        // only): `content_lean._hand_written_index`.
        let mut space_ext: FxHashMap<String, Vec<u32>> = FxHashMap::default();
        let no_imports: Vec<String> = Vec::new();
        for (i, scan) in scans.iter().enumerate() {
            if !(scan.has_instance && scan.companion && modules[i].starts_with(SPACES_PREFIX)) {
                continue;
            }
            let mut seen: FxHashSet<&str> = FxHashSet::default();
            seen.insert(modules[i].as_str());
            let mut pending: Vec<&str> = scan.imports.iter().map(String::as_str).collect();
            while let Some(imp) = pending.pop() {
                if seen.contains(imp) || !imp.starts_with(SPACES_PREFIX) {
                    continue;
                }
                seen.insert(imp);
                let ext = space_ext.entry(imp.to_string()).or_default();
                if !ext.contains(&(i as u32)) {
                    ext.push(i as u32);
                }
                let imports = module_index.get(imp).map_or(&no_imports, |&j| &scans[j as usize].imports);
                pending.extend(imports.iter().map(String::as_str));
            }
        }
        LeanIndex { modules, scans, module_index, decl_to_mods, space_ext, scanned: 0 }
    }

    /// Index `modules` of the library under `lean_dir`, taking from the file `cache` (if given)
    /// the scans of the files it has seen with the same time and size, and writing it again if
    /// it lacked any.
    pub fn load(lean_dir: &str, modules: Vec<String>, cache: Option<&Path>) -> Result<Self, String> {
        let base = Path::new(lean_dir);
        let data = cache.and_then(|p| fs::read(p).ok()).unwrap_or_default();
        let entries = read_entries(&data).unwrap_or_default();
        let mut stats: Vec<Stat> = Vec::with_capacity(modules.len());
        let mut scans: Vec<Option<ModuleScan>> = Vec::with_capacity(modules.len());
        let mut todo: Vec<usize> = Vec::new();
        for (i, m) in modules.iter().enumerate() {
            let stat = if cache.is_some() { file_stat(&module_path(base, m))? } else { (0, 0) };
            stats.push(stat);
            let kept = match entries.get(m.as_str()) {
                Some(&(s, start)) if s == stat => read_scan(&data, start),
                _ => None,
            };
            if kept.is_none() {
                todo.push(i);
            }
            scans.push(kept);
        }
        let scanned = todo.len();
        if !todo.is_empty() {
            let threads = std::thread::available_parallelism().map_or(1, |n| n.get()).min(8).min(todo.len().div_ceil(16)).max(1);
            let chunk = todo.len().div_ceil(threads);
            let modules_ref = &modules;
            let results: Vec<Result<Vec<(usize, ModuleScan)>, String>> = if threads == 1 {
                vec![todo.iter().map(|&i| scan_module(lean_dir, &modules_ref[i]).map(|s| (i, s))).collect()]
            } else {
                std::thread::scope(|scope| {
                    let handles: Vec<_> = todo
                        .chunks(chunk)
                        .map(|part| {
                            scope.spawn(move || {
                                part.iter()
                                    .map(|&i| scan_module(lean_dir, &modules_ref[i]).map(|s| (i, s)))
                                    .collect::<Result<Vec<_>, String>>()
                            })
                        })
                        .collect();
                    handles
                        .into_iter()
                        .map(|h| h.join().unwrap_or_else(|_| Err("a scanning thread failed".to_string())))
                        .collect()
                })
            };
            for part in results {
                for (i, scan) in part? {
                    scans[i] = Some(scan);
                }
            }
        }
        let scans: Vec<ModuleScan> = scans.into_iter().map(Option::unwrap_or_default).collect();
        if let (Some(path), true) = (cache, scanned > 0) {
            let mut out = cache_magic();
            put_u32(&mut out, modules.len());
            for ((m, stat), scan) in modules.iter().zip(&stats).zip(&scans) {
                write_entry(&mut out, m, *stat, scan);
            }
            // (a cache that cannot be written is only a slower next time)
            let _ = write_atomically(path, &out);
        }
        let mut index = Self::from_scans(modules, scans);
        index.scanned = scanned;
        Ok(index)
    }

    /// The modules declaring `decl`, in the order of the module list.
    pub fn mods(&self, decl: &str) -> Option<impl Iterator<Item = &str>> {
        self.decl_to_mods.get(decl).map(|v| v.iter().map(|&i| self.modules[i as usize].as_str()))
    }

    /// The signature of the theorem or lemma `decl` of `module`.
    pub fn sig(&self, module: &str, decl: &str) -> Option<&str> {
        let scan = &self.scans[*self.module_index.get(module)? as usize];
        let at = scan.sigs.binary_search_by(|(d, _)| d.as_str().cmp(decl)).ok()?;
        Some(scan.sigs[at].1.as_str())
    }

    /// The companion modules of each space module, as module names.
    pub fn space_ext(&self) -> Vec<(&str, Vec<&str>)> {
        self.space_ext
            .iter()
            .map(|(k, v)| (k.as_str(), v.iter().map(|&i| self.modules[i as usize].as_str()).collect()))
            .collect()
    }

    /// The modules a Lean expression needs (`query_kb._make_mod_resolver`): `extra`, the modules
    /// declaring each `TopologyByExample.*` name of `text` (or its longest declared prefix) and
    /// each dotted name, and their companion modules; sorted. `None` where the text has a
    /// character before a name whose being a word character Python must decide.
    pub fn resolve(&self, text: &str, extra: &[&str]) -> Option<Vec<String>> {
        let mut selected: FxHashSet<u32> = FxHashSet::default();
        let mut other: FxHashSet<&str> = FxHashSet::default(); // modules of `extra` not indexed
        for &m in extra {
            if m.is_empty() {
                continue;
            }
            match self.module_index.get(m) {
                Some(&i) => {
                    selected.insert(i);
                }
                None => {
                    other.insert(m);
                }
            }
        }
        let bytes = text.as_bytes();
        // `TopologyByExample(?:\.[A-Za-z0-9_']+)+`
        const HEAD: &[u8] = b"TopologyByExample";
        let mut from = 0;
        while let Some(hit) = memchr::memmem::find(&bytes[from..], HEAD) {
            let start = from + hit;
            let mut end = start + HEAD.len();
            let mut dots: Vec<usize> = Vec::new(); // where each part after the first ends
            loop {
                if end < bytes.len() && bytes[end] == b'.' && end + 1 < bytes.len() && is_part(bytes[end + 1]) {
                    let mut j = end + 1;
                    while j < bytes.len() && is_part(bytes[j]) {
                        j += 1;
                    }
                    end = j;
                    dots.push(end);
                } else {
                    break;
                }
            }
            if dots.is_empty() {
                from = start + 1;
                continue;
            }
            for &stop in dots.iter().rev() {
                if let Some(v) = self.decl_to_mods.get(&text[start..stop]) {
                    selected.extend(v.iter().copied());
                    break;
                }
            }
            from = end;
        }
        // `\b[A-Za-z_][A-Za-z0-9_']*(?:\.[A-Za-z_][A-Za-z0-9_']+)+`
        let mut i = 0;
        while i < bytes.len() {
            let b = bytes[i];
            if !(b.is_ascii_alphabetic() || b == b'_') {
                i += 1;
                continue;
            }
            let mut unsure = false;
            if i > 0 {
                let prev = bytes[i - 1];
                if prev.is_ascii_alphanumeric() || prev == b'_' {
                    i += 1;
                    continue;
                }
                if prev >= 0x80 {
                    // (not a word character for Python's `\b` if it is not alphanumeric here;
                    // of one that is, Python's tables decide)
                    unsure = text[..i].chars().next_back().is_some_and(char::is_alphanumeric);
                }
            }
            let mut end = i + 1;
            while end < bytes.len() && is_part(bytes[end]) {
                end += 1;
            }
            let mut groups = 0;
            while end + 2 < bytes.len()
                && bytes[end] == b'.'
                && (bytes[end + 1].is_ascii_alphabetic() || bytes[end + 1] == b'_')
                && is_part(bytes[end + 2])
            {
                let mut j = end + 2;
                while j < bytes.len() && is_part(bytes[j]) {
                    j += 1;
                }
                end = j;
                groups += 1;
            }
            if groups == 0 {
                i += 1;
                continue;
            }
            if unsure {
                return None;
            }
            if let Some(v) = self.decl_to_mods.get(&text[i..end]) {
                selected.extend(v.iter().copied());
            }
            i = end;
        }
        let mut names: Vec<&str> = other.into_iter().collect();
        let mut more: Vec<u32> = Vec::new();
        for &i in &selected {
            if let Some(ext) = self.space_ext.get(self.modules[i as usize].as_str()) {
                more.extend(ext.iter().copied());
            }
        }
        for name in names.clone() {
            if let Some(ext) = self.space_ext.get(name) {
                more.extend(ext.iter().copied());
            }
        }
        selected.extend(more);
        names.extend(selected.iter().map(|&i| self.modules[i as usize].as_str()));
        names.sort_unstable();
        names.dedup();
        Some(names.into_iter().map(str::to_string).collect())
    }
}

fn is_part(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_' || b == b'\''
}

fn write_atomically(path: &Path, data: &[u8]) -> std::io::Result<()> {
    if let Some(parent) = path.parent() {
        fs::create_dir_all(parent)?;
    }
    let mut tmp = path.as_os_str().to_owned();
    tmp.push(format!(".{}.tmp", std::process::id()));
    let tmp = PathBuf::from(tmp);
    let mut f = fs::File::create(&tmp)?;
    f.write_all(data)?;
    drop(f);
    fs::rename(&tmp, path)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn index() -> LeanIndex {
        let modules: Vec<String> = ["TopologyByExample.Spaces.A", "TopologyByExample.Spaces.AExtra", "TopologyByExample.Theorems.T"]
            .iter()
            .map(|s| s.to_string())
            .collect();
        let scans = vec![
            ModuleScan { decls: vec!["TopologyByExample.A".into(), "TopologyByExample.A.compact".into()], ..Default::default() },
            ModuleScan {
                decls: vec!["TopologyByExample.A.extra".into()],
                imports: vec!["TopologyByExample.Spaces.A".into()],
                has_instance: true,
                companion: true,
                sigs: vec![],
            },
            ModuleScan {
                decls: vec!["Foo.bar".into(), "TopologyByExample.thm".into()],
                sigs: vec![("TopologyByExample.thm".into(), "(X : Type) : P X".into())],
                ..Default::default()
            },
        ];
        LeanIndex::from_scans(modules, scans)
    }

    #[test]
    fn resolves_names_prefixes_and_companions() {
        let ix = index();
        // the longest declared prefix of a library name; the companion of its module
        assert_eq!(
            ix.resolve("TopologyByExample.A.compact.trans x", &[]).unwrap(),
            vec!["TopologyByExample.Spaces.A", "TopologyByExample.Spaces.AExtra"]
        );
        // a dotted name, a part of one letter (not a name of the pattern), extra modules
        assert_eq!(ix.resolve("(Foo.bar a.b)", &["", "Mathlib.X"]).unwrap(), vec!["Mathlib.X", "TopologyByExample.Theorems.T"]);
        assert_eq!(ix.resolve("xFoo.bar Foo.bar' ⟨Foo.barx⟩", &[]).unwrap(), Vec::<String>::new());
        assert_eq!(ix.resolve("⟨Foo.bar⟩ TopologyByExample", &[]).unwrap(), vec!["TopologyByExample.Theorems.T"]);
        // a letter of another script before a name: Python decides
        assert!(ix.resolve("αFoo.bar", &[]).is_none());
        assert_eq!(ix.sig("TopologyByExample.Theorems.T", "TopologyByExample.thm"), Some("(X : Type) : P X"));
        assert_eq!(ix.sig("TopologyByExample.Theorems.T", "Foo.bar"), None);
    }

    #[test]
    fn binders_do_not_count_as_a_topology() {
        assert!(no_topology_outside_binders("instance [TopologicalSpace X] : Foo X"));
        assert!(!no_topology_outside_binders("instance : TopologicalSpace X := [a]"));
        assert!(!no_topology_outside_binders("[a] TopologicalSpace X"));
        assert!(no_topology_outside_binders("[a [TopologicalSpace X] b"));
    }

    #[test]
    fn cache_round_trip() {
        let scan = ModuleScan {
            decls: vec!["A.b".into()],
            imports: vec!["TopologyByExample.Spaces.A".into()],
            has_instance: true,
            companion: false,
            sigs: vec![("A.b".into(), "(x : ℕ) : x = x".into())],
        };
        let mut out = cache_magic();
        put_u32(&mut out, 1);
        write_entry(&mut out, "M", (7, 9), &scan);
        let entries = read_entries(&out).unwrap();
        let (stat, start) = entries["M"];
        assert_eq!(stat, (7, 9));
        assert_eq!(read_scan(&out, start).unwrap(), scan);
        assert!(read_entries(&out[..out.len() - 1]).is_none());
    }
}
