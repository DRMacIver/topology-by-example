//! Content fingerprints of directory trees, for the build caches.
//!
//! A tree's digest is the BLAKE3 hash of the sorted list of its files' relative paths and
//! content hashes, so it is the same in any checkout with the same files, whatever their
//! timestamps. Reading every file on every build would cost a second or so; a *stat cache*
//! (path, size and modification time to content hash) lets an unchanged file be skipped.

use std::collections::HashMap;
use std::fs;
use std::io::{BufRead, Write};
use std::path::{Path, PathBuf};
use std::time::UNIX_EPOCH;

use rayon::prelude::*;

/// Which files of a tree count.
#[derive(Clone, Debug, Default)]
pub struct Filter {
    /// directory names never entered (at any depth)
    pub exclude_dirs: Vec<String>,
    /// if not empty: only files with one of these extensions (without the dot; the empty
    /// string for files with none)
    pub extensions: Vec<String>,
}

fn collect(dir: &Path, filter: &Filter, out: &mut Vec<PathBuf>) -> Result<(), String> {
    let entries = fs::read_dir(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    for entry in entries {
        let entry = entry.map_err(|e| format!("{}: {e}", dir.display()))?;
        let name = entry.file_name();
        let name_str = name.to_string_lossy();
        let ty = entry.file_type().map_err(|e| format!("{}: {e}", dir.display()))?;
        let path = entry.path();
        // follow symbolic links to files (not to directories: the trees have none of their own)
        let (is_dir, is_file) = if ty.is_symlink() {
            (false, path.is_file())
        } else {
            (ty.is_dir(), ty.is_file())
        };
        if is_dir {
            if name_str.starts_with('.') || filter.exclude_dirs.iter().any(|d| *d == name_str) {
                continue;
            }
            collect(&path, filter, out)?;
        } else if is_file {
            if name_str.starts_with('.') {
                continue;
            }
            if !filter.extensions.is_empty() {
                let ext = path
                    .extension()
                    .map(|e| e.to_string_lossy().into_owned())
                    .unwrap_or_default();
                if !filter.extensions.contains(&ext) {
                    continue;
                }
            }
            out.push(path);
        }
    }
    Ok(())
}

/// The stat cache: per absolute path, (size, mtime in ns, content hash as hex).
#[derive(Default)]
pub struct StatCache {
    entries: HashMap<String, (u64, u128, String)>,
    dirty: bool,
}

impl StatCache {
    /// Read a cache file (a missing or damaged file is an empty cache).
    pub fn load(path: &Path) -> Self {
        let mut entries = HashMap::new();
        if let Ok(f) = fs::File::open(path) {
            for line in std::io::BufReader::new(f).lines().map_while(Result::ok) {
                let mut parts = line.splitn(4, '\t');
                if let (Some(hash), Some(size), Some(mtime), Some(p)) =
                    (parts.next(), parts.next(), parts.next(), parts.next())
                {
                    if let (Ok(size), Ok(mtime)) = (size.parse(), mtime.parse()) {
                        entries.insert(p.to_string(), (size, mtime, hash.to_string()));
                    }
                }
            }
        }
        Self { entries, dirty: false }
    }

    /// Write the cache if it changed (atomically; failures are ignored: it is only a cache).
    pub fn save(&self, path: &Path) {
        if !self.dirty {
            return;
        }
        if let Some(dir) = path.parent() {
            let _ = fs::create_dir_all(dir);
        }
        let tmp = path.with_extension(format!("tmp{}", std::process::id()));
        let write = || -> std::io::Result<()> {
            let mut f = std::io::BufWriter::new(fs::File::create(&tmp)?);
            let mut keys: Vec<&String> = self.entries.keys().collect();
            keys.sort();
            for k in keys {
                let (size, mtime, hash) = &self.entries[k];
                writeln!(f, "{hash}\t{size}\t{mtime}\t{k}")?;
            }
            f.flush()
        };
        if write().is_ok() {
            let _ = fs::rename(&tmp, path);
        } else {
            let _ = fs::remove_file(&tmp);
        }
    }
}

fn stat(path: &Path) -> Result<(u64, u128), String> {
    let meta = fs::metadata(path).map_err(|e| format!("{}: {e}", path.display()))?;
    let mtime = meta
        .modified()
        .ok()
        .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
        .map_or(0, |d| d.as_nanos());
    Ok((meta.len(), mtime))
}

/// The content hashes of the files of `root` (a directory, or a single file), sorted by path
/// relative to `root` (`/`-separated; a single file's is empty). A missing root has none.
pub fn tree_files(
    root: &Path,
    filter: &Filter,
    cache: &mut StatCache,
) -> Result<Vec<(String, String)>, String> {
    let mut files = Vec::new();
    if root.is_dir() {
        collect(root, filter, &mut files)?;
    } else if root.is_file() {
        files.push(root.to_path_buf());
    }
    let stats: Vec<(u64, u128)> = files.iter().map(|p| stat(p)).collect::<Result<_, _>>()?;
    // the files whose hash the cache does not have
    let todo: Vec<usize> = (0..files.len())
        .filter(|&i| {
            let key = files[i].to_string_lossy();
            !matches!(cache.entries.get(key.as_ref()), Some((s, m, _)) if (*s, *m) == stats[i])
        })
        .collect();
    let hashed: Vec<Result<String, String>> = todo
        .par_iter()
        .map(|&i| {
            let data = fs::read(&files[i]).map_err(|e| format!("{}: {e}", files[i].display()))?;
            Ok(blake3::hash(&data).to_hex().to_string())
        })
        .collect();
    for (&i, h) in todo.iter().zip(hashed) {
        let (size, mtime) = stats[i];
        cache.entries.insert(files[i].to_string_lossy().into_owned(), (size, mtime, h?));
        cache.dirty = true;
    }
    let mut out: Vec<(String, String)> = files
        .iter()
        .map(|p| {
            let rel = p.strip_prefix(root).unwrap_or(Path::new(""));
            let rel = rel
                .components()
                .map(|c| c.as_os_str().to_string_lossy())
                .collect::<Vec<_>>()
                .join("/");
            (rel, cache.entries[p.to_string_lossy().as_ref()].2.clone())
        })
        .collect();
    out.sort();
    Ok(out)
}

/// The digest of a tree: of its files' relative paths and content hashes.
pub fn tree_digest(root: &Path, filter: &Filter, cache: &mut StatCache) -> Result<String, String> {
    let mut h = blake3::Hasher::new();
    if !root.exists() {
        h.update(b"MISSING");
    }
    for (rel, hash) in tree_files(root, filter, cache)? {
        h.update(rel.as_bytes());
        h.update(b"\0");
        h.update(hash.as_bytes());
        h.update(b"\n");
    }
    Ok(h.finalize().to_hex()[..32].to_string())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn tmp(name: &str) -> PathBuf {
        let d = std::env::temp_dir().join(format!("tbe-fp-{name}-{}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(&d).unwrap();
        d
    }

    #[test]
    fn digest_follows_content_not_timestamps() {
        let d = tmp("content");
        fs::create_dir_all(d.join("a/sub")).unwrap();
        fs::write(d.join("a/x.txt"), "one").unwrap();
        fs::write(d.join("a/sub/y.md"), "two").unwrap();
        fs::create_dir_all(d.join("a/__pycache__")).unwrap();
        fs::write(d.join("a/__pycache__/z.pyc"), "ignored").unwrap();
        let filter = Filter { exclude_dirs: vec!["__pycache__".into()], extensions: vec![] };
        let mut cache = StatCache::default();
        let first = tree_digest(&d.join("a"), &filter, &mut cache).unwrap();
        // a copy elsewhere, written later, has the same digest
        fs::create_dir_all(d.join("b/sub")).unwrap();
        fs::write(d.join("b/sub/y.md"), "two").unwrap();
        fs::write(d.join("b/x.txt"), "one").unwrap();
        assert_eq!(tree_digest(&d.join("b"), &filter, &mut cache).unwrap(), first);
        // changed content, a new file and a renamed file each change it
        fs::write(d.join("b/x.txt"), "ONE").unwrap();
        let changed = tree_digest(&d.join("b"), &filter, &mut StatCache::default()).unwrap();
        assert_ne!(changed, first);
        fs::write(d.join("b/x.txt"), "one").unwrap();
        fs::write(d.join("b/new.txt"), "").unwrap();
        assert_ne!(tree_digest(&d.join("b"), &filter, &mut StatCache::default()).unwrap(), first);
        fs::remove_file(d.join("b/new.txt")).unwrap();
        fs::rename(d.join("b/x.txt"), d.join("b/w.txt")).unwrap();
        assert_ne!(tree_digest(&d.join("b"), &filter, &mut StatCache::default()).unwrap(), first);
        // the extension filter
        let only_md = Filter { exclude_dirs: vec![], extensions: vec!["md".into()] };
        assert_eq!(tree_files(&d.join("a"), &only_md, &mut cache).unwrap().len(), 1);
        // a missing tree has a digest of its own
        assert_ne!(tree_digest(&d.join("none"), &filter, &mut cache).unwrap(), first);
        fs::remove_dir_all(&d).unwrap();
    }

    #[test]
    fn stat_cache_round_trips() {
        let d = tmp("cache");
        fs::write(d.join("f.txt"), "data").unwrap();
        let mut cache = StatCache::default();
        let filter = Filter::default();
        let digest = tree_digest(&d.join("f.txt"), &filter, &mut cache).unwrap();
        let file = d.join("stat.tsv");
        cache.save(&file);
        let mut again = StatCache::load(&file);
        assert_eq!(again.entries.len(), 1);
        assert_eq!(tree_digest(&d.join("f.txt"), &filter, &mut again).unwrap(), digest);
        assert!(!again.dirty);
        fs::remove_dir_all(&d).unwrap();
    }
}
