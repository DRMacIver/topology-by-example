//! Fork-safe scoped parallelism.
//!
//! Python callers (such as `site/build.py` and `tools/finite_poset_constructions.py`) call
//! `os.fork()` after invoking Rust kernels. Persistent thread pools (such as `rayon`'s global
//! pool) leave threads alive across `fork()`, which causes CPython warnings and deadlocks in
//! forked children. Every function here spawns scoped threads that join before returning,
//! leaving the process strictly single-threaded afterwards.

use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};

/// Number of worker threads to spawn for `n` items, capped by `max_threads` (0 = all CPUs).
#[inline]
pub fn thread_count(n: usize, max_threads: usize, min_items: usize) -> usize {
    if n < min_items || n <= 1 {
        return 1;
    }
    let avail = std::thread::available_parallelism().map_or(1, |c| c.get());
    let cap = if max_threads == 0 { avail } else { avail.min(max_threads) };
    cap.min(n).max(1)
}

/// Apply `f` to every element of `items` in parallel, preserving order.
pub fn map_indexed<T, U, F>(items: &[T], max_threads: usize, min_items: usize, f: F) -> Vec<U>
where
    T: Sync,
    U: Send,
    F: Fn(&T) -> U + Sync,
{
    let n = items.len();
    let threads = thread_count(n, max_threads, min_items);
    if threads <= 1 {
        return items.iter().map(f).collect();
    }
    let chunk = (n / (threads * 8)).clamp(1, 32);
    let next = AtomicUsize::new(0);
    let mut parts: Vec<Vec<(usize, U)>> = std::thread::scope(|scope| {
        let handles: Vec<_> = (0..threads)
            .map(|_| {
                scope.spawn(|| {
                    let mut local = Vec::new();
                    loop {
                        let start = next.fetch_add(chunk, Ordering::Relaxed);
                        if start >= n {
                            break;
                        }
                        let end = (start + chunk).min(n);
                        for i in start..end {
                            local.push((i, f(&items[i])));
                        }
                    }
                    local
                })
            })
            .collect();
        handles.into_iter().map(|h| h.join().expect("worker thread panicked")).collect()
    });
    let mut slots: Vec<Option<U>> = (0..n).map(|_| None).collect();
    for part in parts.drain(..) {
        for (i, v) in part {
            slots[i] = Some(v);
        }
    }
    slots.into_iter().map(|o| o.unwrap()).collect()
}

/// Fallible version of [`map_indexed`]: stops scheduling new chunks on first error and returns
/// the earliest error in index order (matching `rayon`'s deterministic error propagation).
pub fn try_map_indexed<T, U, E, F>(
    items: &[T],
    max_threads: usize,
    min_items: usize,
    f: F,
) -> Result<Vec<U>, E>
where
    T: Sync,
    U: Send,
    E: Send,
    F: Fn(&T) -> Result<U, E> + Sync,
{
    let n = items.len();
    let threads = thread_count(n, max_threads, min_items);
    if threads <= 1 {
        return items.iter().map(f).collect();
    }
    let chunk = (n / (threads * 8)).clamp(1, 32);
    let next = AtomicUsize::new(0);
    let failed = AtomicBool::new(false);
    let parts: Vec<Vec<(usize, Result<U, E>)>> = std::thread::scope(|scope| {
        let handles: Vec<_> = (0..threads)
            .map(|_| {
                scope.spawn(|| {
                    let mut local = Vec::new();
                    loop {
                        if failed.load(Ordering::Relaxed) {
                            break;
                        }
                        let start = next.fetch_add(chunk, Ordering::Relaxed);
                        if start >= n {
                            break;
                        }
                        let end = (start + chunk).min(n);
                        for i in start..end {
                            if failed.load(Ordering::Relaxed) {
                                break;
                            }
                            let res = f(&items[i]);
                            if res.is_err() {
                                failed.store(true, Ordering::Relaxed);
                                local.push((i, res));
                                break;
                            }
                            local.push((i, res));
                        }
                    }
                    local
                })
            })
            .collect();
        handles.into_iter().map(|h| h.join().expect("worker thread panicked")).collect()
    });
    let mut slots: Vec<Option<U>> = (0..n).map(|_| None).collect();
    let mut first_err: Option<(usize, E)> = None;
    for part in parts {
        for (i, r) in part {
            match r {
                Ok(v) => slots[i] = Some(v),
                Err(e) => {
                    if first_err.as_ref().is_none_or(|(idx, _)| i < *idx) {
                        first_err = Some((i, e));
                    }
                }
            }
        }
    }
    if let Some((_, e)) = first_err {
        return Err(e);
    }
    Ok(slots.into_iter().map(|o| o.unwrap()).collect())
}

/// Fallible parallel map taking ownership of each item (consumes `items`, dropping each item on
/// the worker thread that processes it).
pub fn try_map_owned<T, U, E, F>(
    items: Vec<T>,
    max_threads: usize,
    min_items: usize,
    f: F,
) -> Result<Vec<U>, E>
where
    T: Send,
    U: Send,
    E: Send,
    F: Fn(T) -> Result<U, E> + Sync,
{
    let n = items.len();
    let threads = thread_count(n, max_threads, min_items);
    if threads <= 1 {
        return items.into_iter().map(f).collect();
    }
    let mut wrapped: Vec<std::sync::Mutex<Option<T>>> =
        items.into_iter().map(|x| std::sync::Mutex::new(Some(x))).collect();
    let chunk = (n / (threads * 8)).clamp(1, 16);
    let next = AtomicUsize::new(0);
    let failed = AtomicBool::new(false);
    let parts: Vec<Vec<(usize, Result<U, E>)>> = std::thread::scope(|scope| {
        let wrapped_ref = &wrapped;
        let handles: Vec<_> = (0..threads)
            .map(|_| {
                scope.spawn(|| {
                    let mut local = Vec::new();
                    loop {
                        if failed.load(Ordering::Relaxed) {
                            break;
                        }
                        let start = next.fetch_add(chunk, Ordering::Relaxed);
                        if start >= n {
                            break;
                        }
                        let end = (start + chunk).min(n);
                        for i in start..end {
                            if failed.load(Ordering::Relaxed) {
                                break;
                            }
                            let item = wrapped_ref[i].lock().unwrap().take().unwrap();
                            let res = f(item);
                            if res.is_err() {
                                failed.store(true, Ordering::Relaxed);
                                local.push((i, res));
                                break;
                            }
                            local.push((i, res));
                        }
                    }
                    local
                })
            })
            .collect();
        handles.into_iter().map(|h| h.join().expect("worker thread panicked")).collect()
    });
    wrapped.clear();
    let mut slots: Vec<Option<U>> = (0..n).map(|_| None).collect();
    let mut first_err: Option<(usize, E)> = None;
    for part in parts {
        for (i, r) in part {
            match r {
                Ok(v) => slots[i] = Some(v),
                Err(e) => {
                    if first_err.as_ref().is_none_or(|(idx, _)| i < *idx) {
                        first_err = Some((i, e));
                    }
                }
            }
        }
    }
    if let Some((_, e)) = first_err {
        return Err(e);
    }
    Ok(slots.into_iter().map(|o| o.unwrap()).collect())
}

/// Recursively copy directory `src` to `dst` (which must not exist) using fork-safe scoped threads
/// and `std::fs::copy` (leveraging APFS clonefile on macOS and `copy_file_range` on Linux).
pub fn copy_tree(src: &std::path::Path, dst: &std::path::Path) -> Result<(), String> {
    let mut dirs: Vec<std::path::PathBuf> = Vec::new();
    let mut files: Vec<(std::path::PathBuf, std::path::PathBuf)> = Vec::new();
    fn walk(
        s: &std::path::Path,
        d: &std::path::Path,
        dirs: &mut Vec<std::path::PathBuf>,
        files: &mut Vec<(std::path::PathBuf, std::path::PathBuf)>,
    ) -> Result<(), String> {
        dirs.push(d.to_path_buf());
        let entries = std::fs::read_dir(s).map_err(|e| format!("{}: {e}", s.display()))?;
        for entry in entries {
            let entry = entry.map_err(|e| format!("{}: {e}", s.display()))?;
            let ty = entry.file_type().map_err(|e| format!("{}: {e}", entry.path().display()))?;
            let sp = entry.path();
            let dp = d.join(entry.file_name());
            if ty.is_dir() {
                walk(&sp, &dp, dirs, files)?;
            } else {
                files.push((sp, dp));
            }
        }
        Ok(())
    }
    walk(src, dst, &mut dirs, &mut files)?;
    for d in &dirs {
        std::fs::create_dir_all(d).map_err(|e| format!("{}: {e}", d.display()))?;
    }
    try_map_indexed(&files, 0, 16, |(sp, dp)| {
        let is_vendor = sp
            .components()
            .any(|c| c.as_os_str() == std::ffi::OsStr::new("vendor"));
        if is_vendor && std::fs::hard_link(sp, dp).is_ok() {
            return Ok(());
        }
        std::fs::copy(sp, dp)
            .map(|_| ())
            .map_err(|e| format!("{} -> {}: {e}", sp.display(), dp.display()))
    })?;
    Ok(())
}
