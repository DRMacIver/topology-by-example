//! Reading the Markdown files of a content tree: front matter and body, in parallel.
//!
//! The Python reference reads one file at a time (`content.split_front_matter` of
//! `Path.read_text`): the text must start with a `---` line, the front matter runs to the next
//! `---` line and is parsed as YAML, and the body is the rest, stripped, with a line break.
//! This module does that for every `*.md` file under a directory, but only for the files where
//! nothing is in doubt: valid UTF-8 without a carriage return (Python's text mode translates
//! those), both `---` lines present, and a front matter that `yamlsubset` reads as a mapping.
//! Any other file is left out, and the caller reads it as before, so the errors are the
//! reference's own.

use std::fs;
use std::path::Path;
use std::sync::atomic::{AtomicUsize, Ordering};

use crate::yamlsubset::{self, Node};

/// Whether Python's `str.strip` removes the character (`str.isspace`): the characters of
/// bidirectional type WS, B or S and of category Zs. `tests/test_yaml_load.py` checks the list
/// against the running Python.
pub fn python_space(c: char) -> bool {
    matches!(
        c,
        '\u{9}'..='\u{d}'
            | '\u{1c}'..='\u{20}'
            | '\u{85}'
            | '\u{a0}'
            | '\u{1680}'
            | '\u{2000}'..='\u{200a}'
            | '\u{2028}'
            | '\u{2029}'
            | '\u{202f}'
            | '\u{205f}'
            | '\u{3000}'
    )
}

/// The front matter (a mapping) and the body of a file's text, or `None` for a text the
/// reference must read itself.
pub fn split(text: &str) -> Option<(Node, String)> {
    let bytes = text.as_bytes();
    if !bytes.starts_with(b"---\n") || memchr::memchr(b'\r', bytes).is_some() {
        return None;
    }
    // Python: `text.find("\n---\n", 3)`, so the opening line's own break may close an empty block
    let end = 3 + memchr::memmem::find(&bytes[3..], b"\n---\n")?;
    let front = if end > 4 { &text[4..end] } else { "" };
    let node = match yamlsubset::parse(front) {
        Ok(node @ Node::Map(_)) => node,
        _ => return None,
    };
    let rest = text[end + 5..].trim_matches(python_space);
    let body = if rest.is_empty() {
        "\n".to_string()
    } else {
        let mut s = String::with_capacity(rest.len() + 1);
        s.push_str(rest);
        s.push('\n');
        s
    };
    Some((node, body))
}

/// Result of [`read_tree_with_dirs`]: parsed front matter & bodies, per-directory sorted
/// `(all_names, dir_names)` matching Python's `content._scan`, and whether any symlink was seen.
pub struct TreeRead {
    pub files: Vec<(String, Node, String)>,
    pub dirs: Vec<(String, Vec<String>, Vec<String>)>,
    pub has_symlinks: bool,
}

fn collect_and_read_with_dirs(
    dir: &Path,
    dir_key: String,
    prefix: &str,
    files_out: &mut Vec<(String, Node, String)>,
    dirs_out: &mut Vec<(String, Vec<String>, Vec<String>)>,
    has_symlinks: &mut bool,
    buf: &mut Vec<u8>,
) {
    let Ok(entries) = fs::read_dir(dir) else { return };
    let mut all_names = Vec::new();
    let mut dir_names = Vec::new();
    let mut all_utf8 = true;
    for entry in entries.flatten() {
        let name = entry.file_name();
        let Some(name) = name.to_str() else {
            all_utf8 = false;
            continue;
        };
        let Ok(ty) = entry.file_type() else {
            all_utf8 = false;
            continue;
        };
        let is_sym = ty.is_symlink();
        if is_sym {
            *has_symlinks = true;
        }
        all_names.push(name.to_string());
        let mut path = String::with_capacity(prefix.len() + name.len());
        path.push_str(prefix);
        path.push_str(name);
        if ty.is_dir() {
            dir_names.push(name.to_string());
            let mut sub_pfx = String::with_capacity(path.len() + 1);
            sub_pfx.push_str(&path);
            sub_pfx.push('/');
            collect_and_read_with_dirs(
                &entry.path(),
                path,
                &sub_pfx,
                files_out,
                dirs_out,
                has_symlinks,
                buf,
            );
        } else if is_sym && entry.path().is_dir() {
            dir_names.push(name.to_string());
        } else if name.ends_with(".md") {
            if let Some(item) = read_with_buf(path, buf) {
                files_out.push(item);
            }
        }
    }
    if all_utf8 {
        all_names.sort();
        dir_names.sort();
        dirs_out.push((dir_key, all_names, dir_names));
    }
}

fn collect_and_read_files_only(
    dir: &Path,
    prefix: &str,
    files_out: &mut Vec<(String, Node, String)>,
    buf: &mut Vec<u8>,
) {
    let Ok(entries) = fs::read_dir(dir) else { return };
    for entry in entries.flatten() {
        let name = entry.file_name();
        let Some(name) = name.to_str() else { continue };
        let Ok(ty) = entry.file_type() else { continue };
        if ty.is_dir() {
            let mut sub_prefix = String::with_capacity(prefix.len() + name.len() + 1);
            sub_prefix.push_str(prefix);
            sub_prefix.push_str(name);
            sub_prefix.push('/');
            collect_and_read_files_only(&entry.path(), &sub_prefix, files_out, buf);
        } else if name.ends_with(".md") && !(ty.is_symlink() && entry.path().is_dir()) {
            let mut path = String::with_capacity(prefix.len() + name.len());
            path.push_str(prefix);
            path.push_str(name);
            if let Some(item) = read_with_buf(path, buf) {
                files_out.push(item);
            }
        }
    }
}

fn collect_with_dirs(
    dir: &Path,
    dir_key: String,
    prefix: &str,
    out: &mut Vec<String>,
    dirs_out: &mut Vec<(String, Vec<String>, Vec<String>)>,
    has_symlinks: &mut bool,
) {
    let Ok(entries) = fs::read_dir(dir) else { return };
    let mut all_names = Vec::new();
    let mut dir_names = Vec::new();
    let mut all_utf8 = true;
    for entry in entries.flatten() {
        let name = entry.file_name();
        let Some(name) = name.to_str() else {
            all_utf8 = false;
            continue;
        };
        let Ok(ty) = entry.file_type() else {
            all_utf8 = false;
            continue;
        };
        let is_sym = ty.is_symlink();
        if is_sym {
            *has_symlinks = true;
        }
        all_names.push(name.to_string());
        let path = format!("{prefix}{name}");
        if ty.is_dir() {
            dir_names.push(name.to_string());
            collect_with_dirs(
                &entry.path(),
                path.clone(),
                &format!("{path}/"),
                out,
                dirs_out,
                has_symlinks,
            );
        } else {
            if is_sym && entry.path().is_dir() {
                dir_names.push(name.to_string());
            } else if name.ends_with(".md") {
                out.push(path); // (a link is read through; one to a directory fails to read)
            }
        }
    }
    if all_utf8 {
        all_names.sort();
        dir_names.sort();
        dirs_out.push((dir_key, all_names, dir_names));
    }
}

fn read_with_buf(path: String, buf: &mut Vec<u8>) -> Option<(String, Node, String)> {
    buf.clear();
    let mut f = fs::File::open(&path).ok()?;
    std::io::Read::read_to_end(&mut f, buf).ok()?;
    let text = std::str::from_utf8(buf).ok()?;
    let (node, body) = split(text)?;
    Some((path, node, body))
}

/// The most threads `read_tree` reads with, and the fewest files it starts them for.
const THREADS: usize = 8;
const FILES_FOR_THREADS: usize = 512;
/// How many files a thread takes at a time.
const BLOCK: usize = 64;

/// Like [`read_tree`], also returning each visited directory's sorted `(names, dirs)` (as Python's
/// `content._scan` gives) and whether any symbolic link appeared under `root`.
pub fn read_tree_with_dirs(root: &str) -> TreeRead {
    let prefix = match root {
        "" | "." => String::new(),
        r if r.ends_with('/') => r.to_string(),
        r => format!("{r}/"),
    };
    let root_key = match root {
        "" => ".".to_string(),
        "/" => "/".to_string(),
        r => r.trim_end_matches('/').to_string(),
    };
    let root_path = Path::new(if root.is_empty() { "." } else { root });
    let threads = std::thread::available_parallelism().map_or(1, |n| n.get()).min(THREADS);
    let mut top_dirs: Vec<(std::path::PathBuf, String, String)> = Vec::new();
    let mut paths = Vec::new();
    let mut dirs_out: Vec<(String, Vec<String>, Vec<String>)> = Vec::new();
    let mut has_symlinks = false;
    if let Ok(entries) = fs::read_dir(root_path) {
        let mut all_names = Vec::new();
        let mut dir_names = Vec::new();
        let mut all_utf8 = true;
        for entry in entries.flatten() {
            let name = entry.file_name();
            let Some(name) = name.to_str() else {
                all_utf8 = false;
                continue;
            };
            let Ok(ty) = entry.file_type() else {
                all_utf8 = false;
                continue;
            };
            let is_sym = ty.is_symlink();
            if is_sym {
                has_symlinks = true;
            }
            all_names.push(name.to_string());
            let path = format!("{prefix}{name}");
            if ty.is_dir() {
                dir_names.push(name.to_string());
                top_dirs.push((entry.path(), path.clone(), format!("{path}/")));
            } else if is_sym && entry.path().is_dir() {
                dir_names.push(name.to_string());
            } else if name.ends_with(".md") {
                paths.push(path);
            }
        }
        if all_utf8 {
            all_names.sort();
            dir_names.sort();
            dirs_out.push((root_key, all_names, dir_names));
        }
    }
    // Expand second-level directories (e.g. spaces/<2500 dirs>) into a parallel work queue when
    // walking a large tree with multiple threads.
    if threads >= 2 && !top_dirs.is_empty() {
        let mut sub_dirs: Vec<(std::path::PathBuf, String, String)> = Vec::new();
        for (d, dkey, pfx) in top_dirs {
            if let Ok(entries) = fs::read_dir(&d) {
                let mut all_names = Vec::new();
                let mut dir_names = Vec::new();
                let mut all_utf8 = true;
                for entry in entries.flatten() {
                    let name = entry.file_name();
                    let Some(name) = name.to_str() else {
                        all_utf8 = false;
                        continue;
                    };
                    let Ok(ty) = entry.file_type() else {
                        all_utf8 = false;
                        continue;
                    };
                    let is_sym = ty.is_symlink();
                    if is_sym {
                        has_symlinks = true;
                    }
                    all_names.push(name.to_string());
                    let path = format!("{pfx}{name}");
                    if ty.is_dir() {
                        dir_names.push(name.to_string());
                        sub_dirs.push((entry.path(), path.clone(), format!("{path}/")));
                    } else if is_sym && entry.path().is_dir() {
                        dir_names.push(name.to_string());
                    } else if name.ends_with(".md") {
                        paths.push(path);
                    }
                }
                if all_utf8 {
                    all_names.sort();
                    dir_names.sort();
                    dirs_out.push((dkey, all_names, dir_names));
                }
            }
        }
        if sub_dirs.len() >= 64 {
            let next_d = AtomicUsize::new(0);
            let next_p = AtomicUsize::new(0);
            let sub_ref = &sub_dirs;
            let paths_ref = &paths;
            let extra: Vec<(Vec<(String, Node, String)>, Vec<(String, Vec<String>, Vec<String>)>, bool)> =
                std::thread::scope(|scope| {
                    let handles: Vec<_> = (0..threads)
                        .map(|_| {
                            scope.spawn(|| {
                                let mut local_files = Vec::new();
                                let mut local_dirs = Vec::new();
                                let mut local_sym = false;
                                let mut buf = Vec::with_capacity(4096);
                                loop {
                                    let from = next_d.fetch_add(16, Ordering::Relaxed);
                                    if from >= sub_ref.len() {
                                        break;
                                    }
                                    let to = (from + 16).min(sub_ref.len());
                                    for (d, dkey, pfx) in &sub_ref[from..to] {
                                        collect_and_read_with_dirs(
                                            d,
                                            dkey.clone(),
                                            pfx,
                                            &mut local_files,
                                            &mut local_dirs,
                                            &mut local_sym,
                                            &mut buf,
                                        );
                                    }
                                }
                                loop {
                                    let from = next_p.fetch_add(BLOCK, Ordering::Relaxed);
                                    if from >= paths_ref.len() {
                                        break;
                                    }
                                    let to = (from + BLOCK).min(paths_ref.len());
                                    for p in &paths_ref[from..to] {
                                        if let Some(item) = read_with_buf(p.clone(), &mut buf) {
                                            local_files.push(item);
                                        }
                                    }
                                }
                                (local_files, local_dirs, local_sym)
                            })
                        })
                        .collect();
                    handles
                        .into_iter()
                        .map(|h| h.join().expect("dir walk does not panic"))
                        .collect()
                });
            let total_files: usize = extra.iter().map(|(f, _, _)| f.len()).sum();
            let mut files = Vec::with_capacity(total_files);
            for (v_files, v_dirs, v_sym) in extra {
                files.extend(v_files);
                dirs_out.extend(v_dirs);
                has_symlinks |= v_sym;
            }
            return TreeRead {
                files,
                dirs: dirs_out,
                has_symlinks,
            };
        } else {
            for (d, dkey, pfx) in sub_dirs {
                collect_with_dirs(&d, dkey, &pfx, &mut paths, &mut dirs_out, &mut has_symlinks);
            }
        }
    } else {
        for (d, dkey, pfx) in top_dirs {
            collect_with_dirs(&d, dkey, &pfx, &mut paths, &mut dirs_out, &mut has_symlinks);
        }
    }
    let files = read_paths(paths, threads);
    TreeRead {
        files,
        dirs: dirs_out,
        has_symlinks,
    }
}

fn collect_files_only(dir: &Path, prefix: &str, out: &mut Vec<String>) {
    let Ok(entries) = fs::read_dir(dir) else { return };
    for entry in entries.flatten() {
        let name = entry.file_name();
        let Some(name) = name.to_str() else { continue };
        let Ok(ty) = entry.file_type() else { continue };
        if ty.is_dir() {
            let mut sub_prefix = String::with_capacity(prefix.len() + name.len() + 1);
            sub_prefix.push_str(prefix);
            sub_prefix.push_str(name);
            sub_prefix.push('/');
            collect_files_only(&entry.path(), &sub_prefix, out);
        } else if name.ends_with(".md") && !(ty.is_symlink() && entry.path().is_dir()) {
            let mut path = String::with_capacity(prefix.len() + name.len());
            path.push_str(prefix);
            path.push_str(name);
            out.push(path);
        }
    }
}

fn read_paths(paths: Vec<String>, threads: usize) -> Vec<(String, Node, String)> {
    if threads < 2 || paths.len() < FILES_FOR_THREADS {
        let mut buf = Vec::with_capacity(4096);
        paths.into_iter().filter_map(|p| read_with_buf(p, &mut buf)).collect()
    } else {
        let next = AtomicUsize::new(0);
        let paths = &paths;
        std::thread::scope(|scope| {
            let workers: Vec<_> = (0..threads)
                .map(|_| {
                    scope.spawn(|| {
                        let mut out = Vec::new();
                        let mut buf = Vec::with_capacity(4096);
                        loop {
                            let from = next.fetch_add(BLOCK, Ordering::Relaxed);
                            if from >= paths.len() {
                                return out;
                            }
                            let to = (from + BLOCK).min(paths.len());
                            out.extend(
                                paths[from..to]
                                    .iter()
                                    .cloned()
                                    .filter_map(|p| read_with_buf(p, &mut buf)),
                            );
                        }
                    })
                })
                .collect();
            workers.into_iter().flat_map(|w| w.join().expect("a reader does not panic")).collect()
        })
    }
}

/// Every `*.md` file under `root` that `split` reads: `(path, front matter, body)`, the path
/// being `root`, a slash and the names below it (as `pathlib` writes it), in no particular
/// order. Directories that are symbolic links are not entered.
///
/// A large tree is read by a few threads that live only for the call (not a thread pool: the
/// Python process may fork afterwards, and a forked process has none of a pool's threads).
pub fn read_tree(root: &str) -> Vec<(String, Node, String)> {
    let prefix = match root {
        "" | "." => String::new(),
        r if r.ends_with('/') => r.to_string(),
        r => format!("{r}/"),
    };
    let root_path = Path::new(if root.is_empty() { "." } else { root });
    let threads = std::thread::available_parallelism().map_or(1, |n| n.get()).min(THREADS);
    let mut top_dirs: Vec<(std::path::PathBuf, String)> = Vec::new();
    let mut paths = Vec::new();
    if let Ok(entries) = fs::read_dir(root_path) {
        for entry in entries.flatten() {
            let name = entry.file_name();
            let Some(name) = name.to_str() else { continue };
            let Ok(ty) = entry.file_type() else { continue };
            if ty.is_dir() {
                top_dirs.push((entry.path(), format!("{prefix}{name}/")));
            } else if name.ends_with(".md") && !(ty.is_symlink() && entry.path().is_dir()) {
                paths.push(format!("{prefix}{name}"));
            }
        }
    }
    if threads >= 2 && !top_dirs.is_empty() {
        let mut sub_dirs: Vec<(std::path::PathBuf, String)> = Vec::new();
        for (d, pfx) in top_dirs {
            if let Ok(entries) = fs::read_dir(&d) {
                for entry in entries.flatten() {
                    let name = entry.file_name();
                    let Some(name) = name.to_str() else { continue };
                    let Ok(ty) = entry.file_type() else { continue };
                    if ty.is_dir() {
                        sub_dirs.push((entry.path(), format!("{pfx}{name}/")));
                    } else if name.ends_with(".md") && !(ty.is_symlink() && entry.path().is_dir()) {
                        paths.push(format!("{pfx}{name}"));
                    }
                }
            }
        }
        if sub_dirs.len() >= 64 {
            let next_d = AtomicUsize::new(0);
            let next_p = AtomicUsize::new(0);
            let sub_ref = &sub_dirs;
            let paths_ref = &paths;
            let extra: Vec<Vec<(String, Node, String)>> = std::thread::scope(|scope| {
                let handles: Vec<_> = (0..threads)
                    .map(|_| {
                        scope.spawn(|| {
                            let mut local_files = Vec::new();
                            let mut buf = Vec::with_capacity(4096);
                            loop {
                                let from = next_d.fetch_add(16, Ordering::Relaxed);
                                if from >= sub_ref.len() {
                                    break;
                                }
                                let to = (from + 16).min(sub_ref.len());
                                for (d, pfx) in &sub_ref[from..to] {
                                    collect_and_read_files_only(d, pfx, &mut local_files, &mut buf);
                                }
                            }
                            loop {
                                let from = next_p.fetch_add(BLOCK, Ordering::Relaxed);
                                if from >= paths_ref.len() {
                                    break;
                                }
                                let to = (from + BLOCK).min(paths_ref.len());
                                for p in &paths_ref[from..to] {
                                    if let Some(item) = read_with_buf(p.clone(), &mut buf) {
                                        local_files.push(item);
                                    }
                                }
                            }
                            local_files
                        })
                    })
                    .collect();
                handles.into_iter().map(|h| h.join().expect("dir walk does not panic")).collect()
            });
            let total_files: usize = extra.iter().map(Vec::len).sum();
            let mut out = Vec::with_capacity(total_files);
            for v in extra {
                out.extend(v);
            }
            return out;
        } else {
            for (d, pfx) in sub_dirs {
                collect_files_only(&d, &pfx, &mut paths);
            }
        }
    } else {
        for (d, pfx) in top_dirs {
            collect_files_only(&d, &pfx, &mut paths);
        }
    }
    read_paths(paths, threads)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn splits() {
        let (node, body) = split("---\nname: A\n---\n\n  Body. \u{1f}\u{3000}\n").expect("plain");
        assert_eq!(node, Node::Map(vec![(Node::Str("name".into()), Node::Str("A".into()))]));
        assert_eq!(body, "Body.\n");
        assert_eq!(split("---\na: 1\n---\n").expect("no body").1, "\n");
        assert_eq!(split("---\na: 1\n---\n---\n").expect("a rule in the body").1, "---\n");
    }

    #[test]
    fn declines() {
        for text in [
            "",
            "name: A\n",
            "\u{feff}---\na: 1\n---\n",
            "---\na: 1\n",
            "---\na: 1\n---",
            "---\r\na: 1\r\n---\r\n",
            "---\na: 1\n---\nbody\r\n",
            "---\n- a\n---\n",
            "---\n---\n",
            "---\n\n---\n",
            "---\na: [1\n---\n",
            "---\na:\t1\n---\n",
        ] {
            assert!(split(text).is_none(), "{text:?}");
        }
    }
}
