//! Parallel content fingerprinting and versioned binary snapshot persistence.

use std::collections::BTreeMap;
use std::fs;
use std::path::{Path, PathBuf};

use rayon::prelude::*;
use serde::{Deserialize, Serialize};
use walkdir::WalkDir;

use crate::table::StudyTable;

pub const SNAPSHOT_MAGIC: &[u8; 8] = b"TBEROWS\0";
pub const SNAPSHOT_VERSION: u32 = 1;

/// Space profile stored for ad-hoc property-set projection in Rust (Phase 5).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SpaceProfile {
    pub name: String,
    /// Sorted indices of properties known to be true (status == lean).
    pub pos_props: Vec<u32>,
    /// Sorted indices of properties known to be false (status == lean).
    pub neg_props: Vec<u32>,
}

/// Compiled canonical implication theory & space library for ad-hoc property projection.
#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct TheoryData {
    /// All canonical property IDs (indices `0..properties.len()`).
    pub properties: Vec<String>,
    /// Side-condition IDs (mapped to SAT variables right after properties).
    pub conditions: Vec<String>,
    /// ZFC Lean implication clauses (signed 1-based SAT literals).
    pub zfc_clauses: Vec<Vec<i32>>,
    /// Jointly consistent axiom contexts (sorted axiom literal lists).
    pub axiom_contexts: Vec<Vec<String>>,
    /// Conditional Lean implication clauses: `(ctx_id, theorem_id, clause_lits)`.
    pub cond_clauses: Vec<(u32, String, Vec<i32>)>,
    /// ZFC spaces (named spaces + study ZFC recipes).
    pub zfc_spaces: Vec<SpaceProfile>,
    /// Conditional spaces/recipes keyed by `ctx_id`.
    pub cond_spaces: Vec<(u32, SpaceProfile)>,
}

/// Complete compiled snapshot cached on disk under `work/rows-index/snapshot.bin`.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Snapshot {
    pub content_fingerprint: String,
    pub studies: BTreeMap<String, StudyTable>,
    pub theory: TheoryData,
}

impl Snapshot {
    pub fn to_bytes(&self) -> Result<Vec<u8>, String> {
        let mut out = Vec::new();
        out.extend_from_slice(SNAPSHOT_MAGIC);
        out.extend_from_slice(&SNAPSHOT_VERSION.to_le_bytes());
        bincode::serialize_into(&mut out, self).map_err(|e| format!("snapshot encode error: {e}"))?;
        Ok(out)
    }

    pub fn from_bytes(bytes: &[u8]) -> Result<Self, String> {
        if bytes.len() < 12 || &bytes[0..8] != SNAPSHOT_MAGIC {
            return Err("invalid snapshot magic".into());
        }
        let ver = u32::from_le_bytes([bytes[8], bytes[9], bytes[10], bytes[11]]);
        if ver != SNAPSHOT_VERSION {
            return Err(format!(
                "snapshot version mismatch: found {ver}, expected {SNAPSHOT_VERSION}"
            ));
        }
        bincode::deserialize(&bytes[12..]).map_err(|e| format!("snapshot decode error: {e}"))
    }

    pub fn save_file(&self, path: &Path) -> Result<(), String> {
        if let Some(parent) = path.parent() {
            fs::create_dir_all(parent)
                .map_err(|e| format!("cannot create cache dir {}: {e}", parent.display()))?;
        }
        let bytes = self.to_bytes()?;
        let tmp = path.with_extension(format!("bin.tmp.{}", std::process::id()));
        fs::write(&tmp, &bytes).map_err(|e| format!("cannot write {}: {e}", tmp.display()))?;
        fs::rename(&tmp, path).map_err(|e| format!("cannot rename {}: {e}", path.display()))?;
        Ok(())
    }

    pub fn load_file(path: &Path) -> Result<Self, String> {
        let bytes = fs::read(path).map_err(|e| format!("cannot read {}: {e}", path.display()))?;
        Self::from_bytes(&bytes)
    }
}

fn should_skip_relpath(rel: &str) -> bool {
    // Skip gitignored generated manifests, lock files, and temp files so refreshing manifests
    // does not cause spurious fingerprint churn.
    if rel.starts_with("certificates/") {
        if rel.ends_with("/manifest.json")
            || rel.ends_with(".lock")
            || rel.contains("/.manifest-")
        {
            return true;
        }
    }
    false
}

/// Compute a fast deterministic BLAKE3 fingerprint over `(relpath, size, mtime_ns)` for all
/// canonical files in `content_dir` (takes ~15 ms across ~5,800 files).
pub fn fingerprint_content(content_dir: &Path) -> Result<String, String> {
    use std::time::UNIX_EPOCH;

    if !content_dir.is_dir() {
        return Err(format!(
            "content directory does not exist: {}",
            content_dir.display()
        ));
    }
    let mut entries: Vec<(String, u64, u128)> = Vec::new();
    for entry in WalkDir::new(content_dir).follow_links(false) {
        let entry = entry.map_err(|e| format!("walkdir error: {e}"))?;
        if !entry.file_type().is_file() {
            continue;
        }
        let rel = entry
            .path()
            .strip_prefix(content_dir)
            .map_err(|e| format!("strip_prefix error: {e}"))?
            .to_string_lossy()
            .replace('\\', "/");
        if should_skip_relpath(&rel) {
            continue;
        }
        let meta = entry
            .metadata()
            .map_err(|e| format!("metadata error on {}: {e}", entry.path().display()))?;
        let mtime_ns = meta
            .modified()
            .ok()
            .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
            .map(|d| d.as_nanos())
            .unwrap_or(0);
        entries.push((rel, meta.len(), mtime_ns));
    }
    entries.sort_by(|a, b| a.0.cmp(&b.0));

    let mut hasher = blake3::Hasher::new();
    hasher.update(&SNAPSHOT_VERSION.to_le_bytes());
    for (rel, len, mtime_ns) in entries {
        hasher.update(&(rel.len() as u64).to_le_bytes());
        hasher.update(rel.as_bytes());
        hasher.update(&len.to_le_bytes());
        hasher.update(&mtime_ns.to_le_bytes());
    }
    Ok(hasher.finalize().to_hex().to_string())
}

/// Compute a strict byte-level parallel BLAKE3 fingerprint over all canonical files in `content_dir`.
pub fn fingerprint_content_strict(content_dir: &Path) -> Result<String, String> {
    if !content_dir.is_dir() {
        return Err(format!(
            "content directory does not exist: {}",
            content_dir.display()
        ));
    }
    let mut files: Vec<(String, PathBuf)> = Vec::new();
    for entry in WalkDir::new(content_dir).follow_links(false) {
        let entry = entry.map_err(|e| format!("walkdir error: {e}"))?;
        if !entry.file_type().is_file() {
            continue;
        }
        let rel = entry
            .path()
            .strip_prefix(content_dir)
            .map_err(|e| format!("strip_prefix error: {e}"))?
            .to_string_lossy()
            .replace('\\', "/");
        if should_skip_relpath(&rel) {
            continue;
        }
        files.push((rel, entry.into_path()));
    }
    files.sort_by(|a, b| a.0.cmp(&b.0));

    let hashed: Result<Vec<(String, [u8; 32])>, String> = files
        .into_par_iter()
        .map(|(rel, path)| {
            let data =
                fs::read(&path).map_err(|e| format!("failed to read {}: {e}", path.display()))?;
            let h = blake3::hash(&data);
            Ok((rel, *h.as_bytes()))
        })
        .collect();
    let hashed = hashed?;

    let mut hasher = blake3::Hasher::new();
    hasher.update(&SNAPSHOT_VERSION.to_le_bytes());
    for (rel, digest) in hashed {
        hasher.update(&(rel.len() as u64).to_le_bytes());
        hasher.update(rel.as_bytes());
        hasher.update(&digest);
    }
    Ok(hasher.finalize().to_hex().to_string())
}
