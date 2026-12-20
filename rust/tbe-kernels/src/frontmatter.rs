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

fn collect(dir: &Path, prefix: &str, out: &mut Vec<String>) {
    let Ok(entries) = fs::read_dir(dir) else { return };
    for entry in entries.flatten() {
        let name = entry.file_name();
        let Some(name) = name.to_str() else { continue };
        let Ok(ty) = entry.file_type() else { continue };
        let path = format!("{prefix}{name}");
        if ty.is_dir() {
            collect(&entry.path(), &format!("{path}/"), out);
        } else if name.ends_with(".md") {
            out.push(path); // (a link is read through; one to a directory fails to read)
        }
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
            let path = format!("{prefix}{name}");
            if ty.is_dir() {
                top_dirs.push((entry.path(), format!("{path}/")));
            } else if name.ends_with(".md") {
                paths.push(path);
            }
        }
    }
    // Expand second-level directories (e.g. spaces/<2500 dirs>) into a parallel work queue when
    // walking a large tree with multiple threads.
    if threads >= 2 && !top_dirs.is_empty() {
        let mut sub_dirs: Vec<(std::path::PathBuf, String)> = Vec::new();
        for (d, pfx) in top_dirs {
            if let Ok(entries) = fs::read_dir(&d) {
                for entry in entries.flatten() {
                    let name = entry.file_name();
                    let Some(name) = name.to_str() else { continue };
                    let Ok(ty) = entry.file_type() else { continue };
                    let path = format!("{pfx}{name}");
                    if ty.is_dir() {
                        sub_dirs.push((entry.path(), format!("{path}/")));
                    } else if name.ends_with(".md") {
                        paths.push(path);
                    }
                }
            }
        }
        if sub_dirs.len() >= 64 {
            let next_d = AtomicUsize::new(0);
            let sub_ref = &sub_dirs;
            let extra: Vec<Vec<String>> = std::thread::scope(|scope| {
                let handles: Vec<_> = (0..threads)
                    .map(|_| {
                        scope.spawn(|| {
                            let mut local = Vec::new();
                            loop {
                                let from = next_d.fetch_add(32, Ordering::Relaxed);
                                if from >= sub_ref.len() {
                                    return local;
                                }
                                let to = (from + 32).min(sub_ref.len());
                                for (d, pfx) in &sub_ref[from..to] {
                                    collect(d, pfx, &mut local);
                                }
                            }
                        })
                    })
                    .collect();
                handles.into_iter().map(|h| h.join().expect("dir walk does not panic")).collect()
            });
            for v in extra {
                paths.extend(v);
            }
        } else {
            for (d, pfx) in &sub_dirs {
                collect(d, pfx, &mut paths);
            }
        }
    } else {
        for (d, pfx) in &top_dirs {
            collect(d, pfx, &mut paths);
        }
    }
    if threads < 2 || paths.len() < FILES_FOR_THREADS {
        let mut buf = Vec::with_capacity(4096);
        return paths.into_iter().filter_map(|p| read_with_buf(p, &mut buf)).collect();
    }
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
                        out.extend(paths[from..to].iter().cloned().filter_map(|p| read_with_buf(p, &mut buf)));
                    }
                })
            })
            .collect();
        workers.into_iter().flat_map(|w| w.join().expect("a reader does not panic")).collect()
    })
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
