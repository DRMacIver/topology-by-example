//! Sparse L2 logistic-regression solve-probability scorer over exact ZFC-closure binary tags.
//!
//! JSON schema produced by tools/frontier_calibration.py:
//!   - `numeric_features`: `["n:ar", "n:cs", "n:cp", "n:cn"]`
//!   - `numeric_means` / `numeric_stds`: standardization parameters
//!   - `pool_digest`: required for profile features (`w:*` in either head)
//!   - `strict_solve`: `{ intercept, weights }` with keys `r:+p`, `r:-p`, `c:+p`, `c:-p`, `n:*`
//!   - `verified_solve`: optional `{ intercept, weights }` with the same feature schema

use crate::bitset::{lit_code, LitBits};
use crate::pool::BuiltPool;
use crate::screen::ScreenedTriple;
use crate::support::{Features, Support, NAMES};
use serde::{Deserialize, Serialize};
use std::collections::HashMap;
use std::fs;
use std::path::Path;

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct LinearHead {
    pub intercept: f64,
    pub weights: HashMap<String, f64>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SolveProbabilityModel {
    #[serde(default)]
    pub kb_fingerprint: Option<String>,
    #[serde(default)]
    pub pool_digest: Option<String>,
    /// After a vocabulary expansion, count consequences only on the
    /// predicates used to fit the three numeric closure features.
    #[serde(default)]
    pub count_properties: Option<Vec<String>>,
    #[serde(default)]
    pub numeric_features: Vec<String>,
    #[serde(default)]
    pub numeric_means: Vec<f64>,
    #[serde(default)]
    pub numeric_stds: Vec<f64>,
    pub strict_solve: LinearHead,
    #[serde(default)]
    pub verified_solve: Option<LinearHead>,
}

#[derive(Debug, Clone)]
struct CompiledHead {
    intercept: f64,
    raw_w: Vec<f64>,
    cl_w: Vec<f64>,
    w_ar: f64,
    w_cs: f64,
    w_cp: f64,
    w_cn: f64,
    witness: Features,
}

/// Fast compiled scorer indexed directly by `tbe-frontier` literal codes.
#[derive(Debug, Clone)]
pub struct CompiledScorer {
    count_mask: LitBits,
    support: Option<Support>,
    mean_ar: f64,
    std_ar: f64,
    mean_cs: f64,
    std_cs: f64,
    mean_cp: f64,
    std_cp: f64,
    mean_cn: f64,
    std_cn: f64,
    strict: CompiledHead,
    verified: Option<CompiledHead>,
}

#[inline]
fn sigmoid(x: f64) -> f64 {
    if x >= 0.0 {
        let z = (-x).exp();
        1.0 / (1.0 + z)
    } else {
        let z = x.exp();
        z / (1.0 + z)
    }
}

#[inline]
fn count_pos_neg(bits: &LitBits, mask: &LitBits) -> (u32, u32) {
    const EVEN_MASK: u64 = 0x5555_5555_5555_5555;
    const ODD_MASK: u64 = 0xaaaa_aaaa_aaaa_aaaa;
    let mut pos = 0u32;
    let mut neg = 0u32;
    for (&word, &keep) in bits.words.iter().zip(&mask.words) {
        let w = word & keep;
        pos += (w & EVEN_MASK).count_ones();
        neg += (w & ODD_MASK).count_ones();
    }
    (pos, neg)
}

fn compile_head(
    head: &LinearHead,
    prop_idx: &HashMap<&str, usize>,
    n_lits: usize,
) -> Result<CompiledHead, String> {
    let mut raw_w = vec![0.0f64; n_lits];
    let mut cl_w = vec![0.0f64; n_lits];
    let mut w_ar = 0.0f64;
    let mut w_cs = 0.0f64;
    let mut w_cp = 0.0f64;
    let mut w_cn = 0.0f64;
    let mut witness = [0.; NAMES.len()];

    for (k, &w) in &head.weights {
        match k.as_str() {
            "n:ar" => w_ar = w,
            "n:cs" => w_cs = w,
            "n:cp" => w_cp = w,
            "n:cn" => w_cn = w,
            _ => {
                if let Some(i) = NAMES.iter().position(|&name| name == k) {
                    witness[i] = w;
                    continue;
                }
                let (target, rest) = if let Some(t) = k.strip_prefix("r:") {
                    (&mut raw_w, t)
                } else if let Some(t) = k.strip_prefix("c:") {
                    (&mut cl_w, t)
                } else {
                    return Err(format!("unknown model feature {k}"));
                };
                let name = rest
                    .strip_prefix(['+', '-'])
                    .ok_or_else(|| format!("unsigned feature {k}"))?;
                let &pi = prop_idx
                    .get(name)
                    .ok_or_else(|| format!("unknown model property {name}"))?;
                target[lit_code(pi, rest.starts_with('+')) as usize] = w;
            }
        }
    }
    Ok(CompiledHead {
        intercept: head.intercept,
        raw_w,
        cl_w,
        w_ar,
        w_cs,
        w_cp,
        w_cn,
        witness,
    })
}

impl CompiledScorer {
    pub fn from_json_file(path: &Path, pool: &BuiltPool) -> Result<Self, String> {
        let text = fs::read_to_string(path)
            .map_err(|e| format!("failed to read model json {}: {e}", path.display()))?;
        let model: SolveProbabilityModel = serde_json::from_str(&text)
            .map_err(|e| format!("failed to parse model json {}: {e}", path.display()))?;
        if model
            .kb_fingerprint
            .as_deref()
            .is_some_and(|fp| fp != pool.kb_fingerprint)
        {
            return Err("model was trained on a different knowledge base".into());
        }
        Self::compile_with_pool(&model, &pool.prop_ids, Some(pool))
    }

    /// Compile a model that depends only on the signed query and its closure.
    pub fn compile(model: &SolveProbabilityModel, prop_ids: &[String]) -> Result<Self, String> {
        Self::compile_with_pool(model, prop_ids, None)
    }

    fn compile_with_pool(
        model: &SolveProbabilityModel,
        prop_ids: &[String],
        pool: Option<&BuiltPool>,
    ) -> Result<Self, String> {
        if model.numeric_features.len() != model.numeric_means.len()
            || model.numeric_features.len() != model.numeric_stds.len()
            || model
                .numeric_stds
                .iter()
                .any(|&s| !s.is_finite() || s <= 0.0)
        {
            return Err("invalid numeric standardization in model".into());
        }
        let prop_idx: HashMap<&str, usize> = prop_ids
            .iter()
            .enumerate()
            .map(|(i, p)| (p.as_str(), i))
            .collect();
        let n_lits = 2 * prop_ids.len();
        let mut count_mask = LitBits::new(n_lits);
        let names = model.count_properties.as_deref().unwrap_or(prop_ids);
        if names.is_empty() {
            return Err("empty model count vocabulary".into());
        }
        for name in names {
            let &i = prop_idx
                .get(name.as_str())
                .ok_or_else(|| format!("unknown count property {name}"))?;
            if count_mask.has(2 * i) {
                return Err(format!("duplicate count property {name}"));
            }
            count_mask.set(2 * i);
            count_mask.set(2 * i + 1);
        }

        let mut mean_ar = 0.0;
        let mut std_ar = 1.0;
        let mut mean_cs = 0.0;
        let mut std_cs = 1.0;
        let mut mean_cp = 0.0;
        let mut std_cp = 1.0;
        let mut mean_cn = 0.0;
        let mut std_cn = 1.0;

        for (i, name) in model.numeric_features.iter().enumerate() {
            if model.numeric_features[..i].contains(name) {
                return Err(format!("duplicate numeric feature {name}"));
            }
            let m = model.numeric_means[i];
            let s = model.numeric_stds[i];
            match name.as_str() {
                "n:ar" => {
                    mean_ar = m;
                    std_ar = s;
                }
                "n:cs" => {
                    mean_cs = m;
                    std_cs = s;
                }
                "n:cp" => {
                    mean_cp = m;
                    std_cp = s;
                }
                "n:cn" => {
                    mean_cn = m;
                    std_cn = s;
                }
                _ => return Err(format!("unknown numeric feature {name}")),
            }
        }

        let strict = compile_head(&model.strict_solve, &prop_idx, n_lits)?;
        let verified = model
            .verified_solve
            .as_ref()
            .map(|h| compile_head(h, &prop_idx, n_lits))
            .transpose()?;

        let uses_profiles = std::iter::once(&model.strict_solve)
            .chain(&model.verified_solve)
            .any(|head| head.weights.keys().any(|name| name.starts_with("w:")));
        let support = if uses_profiles || model.pool_digest.is_some() {
            let pool = pool.ok_or("profile features require a pool")?;
            if model.pool_digest.as_deref() != Some(&pool.digest()) {
                return Err("profile features require the original pool digest".into());
            }
            Some(Support::new(pool))
        } else {
            None
        };
        Ok(Self {
            count_mask,
            support,
            mean_ar,
            std_ar,
            mean_cs,
            std_cs,
            mean_cp,
            std_cp,
            mean_cn,
            std_cn,
            strict,
            verified,
        })
    }

    #[inline]
    fn eval_head(&self, head: &CompiledHead, lits: &[u16], closure: &LitBits) -> f64 {
        let mut z = head.intercept;
        for &lc in lits {
            if let Some(&w) = head.raw_w.get(lc as usize) {
                z += w;
            }
        }
        for lit in closure.iter_ones() {
            if let Some(&w) = head.cl_w.get(lit) {
                z += w;
            }
        }
        let ar = lits.len() as f64;
        let (cp_u, cn_u) = count_pos_neg(closure, &self.count_mask);
        let cp = cp_u as f64;
        let cn = cn_u as f64;
        let cs = cp + cn;
        z += head.w_ar * ((ar - self.mean_ar) / self.std_ar);
        z += head.w_cs * ((cs - self.mean_cs) / self.std_cs);
        z += head.w_cp * ((cp - self.mean_cp) / self.std_cp);
        z += head.w_cn * ((cn - self.mean_cn) / self.std_cn);
        if let Some(support) = &self.support {
            for (weight, value) in head.witness.iter().zip(support.features(lits)) {
                z += weight * value;
            }
        }
        sigmoid(z)
    }

    #[inline]
    pub fn p_strict_solve(&self, t: &ScreenedTriple) -> f64 {
        self.eval_head(&self.strict, &t.lits, &t.closure)
    }

    /// Rank a mined gap before running the operator and query screens.
    pub fn p_unsolved(&self, lits: &[u16], closure: &LitBits) -> f64 {
        1.0 - self.eval_head(&self.strict, lits, closure)
    }

    #[inline]
    pub fn p_strict_unsolved(&self, t: &ScreenedTriple) -> f64 {
        1.0 - self.p_strict_solve(t)
    }

    #[inline]
    pub fn p_ver_unres(&self, t: &ScreenedTriple) -> Option<f64> {
        self.verified
            .as_ref()
            .map(|h| 1.0 - self.eval_head(h, &t.lits, &t.closure))
    }

    pub fn score_all(&self, triples: &[ScreenedTriple]) -> (Vec<f64>, Option<Vec<f64>>) {
        let strict: Vec<f64> = triples.iter().map(|t| self.p_strict_unsolved(t)).collect();
        let ver = if self.verified.is_some() {
            Some(
                triples
                    .iter()
                    .map(|t| self.p_ver_unres(t).unwrap_or(0.0))
                    .collect(),
            )
        } else {
            None
        };
        (strict, ver)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn scorer_evaluates_raw_closure_and_numeric_features() {
        let prop_ids = vec!["a".to_string(), "b".to_string(), "c".to_string()];
        let mut weights = HashMap::new();
        weights.insert("r:+a".to_string(), -0.5);
        weights.insert("r:-b".to_string(), 0.25);
        weights.insert("c:+c".to_string(), -1.0);
        weights.insert("n:ar".to_string(), 0.4);
        weights.insert("n:cs".to_string(), 0.2);
        weights.insert("n:cp".to_string(), -0.1);
        weights.insert("n:cn".to_string(), 0.3);
        let mut model = SolveProbabilityModel {
            kb_fingerprint: None,
            pool_digest: None,
            count_properties: None,
            numeric_features: vec![
                "n:ar".to_string(),
                "n:cs".to_string(),
                "n:cp".to_string(),
                "n:cn".to_string(),
            ],
            numeric_means: vec![2.0, 3.0, 2.0, 1.0],
            numeric_stds: vec![1.0, 1.0, 1.0, 1.0],
            strict_solve: LinearHead {
                intercept: 1.0,
                weights,
            },
            verified_solve: None,
        };
        let scorer = CompiledScorer::compile(&model, &prop_ids).unwrap();
        assert!(CompiledScorer::compile(&model, &prop_ids[..2]).is_err());
        // Add one positive and one negative consequence on new predicates,
        // with the original three predicates now at different indices.
        let expanded = ["d", "a", "b", "e", "c"].map(String::from);
        model.count_properties = Some(prop_ids.clone());
        let transferred = CompiledScorer::compile(&model, &expanded).unwrap();
        let mut expanded_closure = LitBits::new(10);
        for lit in [0, 2, 5, 7, 8] {
            expanded_closure.set(lit);
        }
        let transferred_score = transferred.p_unsolved(&[2, 5], &expanded_closure);
        model.count_properties = Some(vec!["a".into(), "a".into()]);
        assert!(CompiledScorer::compile(&model, &expanded).is_err());
        model.count_properties = Some(vec!["missing".into()]);
        assert!(CompiledScorer::compile(&model, &expanded).is_err());
        model.count_properties = None;
        model.numeric_stds.pop();
        assert!(CompiledScorer::compile(&model, &prop_ids).is_err());
        let mut closure = LitBits::new(6);
        closure.set(lit_code(0, true) as usize); // +a
        closure.set(lit_code(1, false) as usize); // -b
        closure.set(lit_code(2, true) as usize); // +c
        let triple = ScreenedTriple {
            lits: vec![lit_code(0, true), lit_code(1, false)],
            closure,
            cond_bits: 0,
            op_contradiction: false,
            op_contradiction_op: None,
            max_compat_cov: -1,
            max_compat_named_cov: -1,
            compat_named_1miss: 0,
            compat_any_1miss: 0,
            compat_named_2miss: 0,
            near_witness_count: 0,
            narrow_near: Vec::new(),
            min_subset_witnesses: 0,
        };
        // z = 1.0 - 0.5 + 0.25 - 1.0 + 0 = -0.25
        let expected_solve = 1.0 / (1.0 + (0.25f64).exp());
        let got_unsol = scorer.p_strict_unsolved(&triple);
        assert_eq!(transferred_score, got_unsol);
        assert!((got_unsol - (1.0 - expected_solve)).abs() < 1e-12);
        assert!(scorer.p_ver_unres(&triple).is_none());
    }
}
