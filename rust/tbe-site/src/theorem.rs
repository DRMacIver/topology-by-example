//! Native parallel renderer for theorem pages (`theorem.html`).
//!
//! Mirrors `catalogue.rs` (`CatalogueSite`) and `lean.rs` (`LeanSite`): takes typed Rust theorem
//! records directly from Python without constructing per-theorem Python view dicts or MiniJinja
//! `Value` maps, renders statements, inline names, Markdown bodies (with math and relative links),
//! `CellTable::Derived`, and `ExampleTable::Theorem` lists directly in parallel threads, writes
//! each page, and returns its HTML scan plus any excluded links in deterministic theorem order.

use std::fmt::Write as _;
use std::path::Path;
use std::sync::atomic::{AtomicU64, AtomicUsize, Ordering};
use std::sync::{Arc, Mutex};

use rustc_hash::{FxHashMap, FxHashSet};
use serde::Deserialize;
use tbe_kernels::htmlscan::Region;
use tbe_kernels::md::{LINK_OPEN, LINK_SEP};

use crate::cells::{self, Spec as CellSpec};
use crate::direct::{
    assemble_page, clear_skip_math, is_clean_attr, mark_direct_has_math, push_skip_math,
    take_body_buffer, write_base_footer, write_escaped,
};
use crate::engine::{
    can_dedup_dir, dedup_want_href, ensure_parent_dirs_fds, page_dir, recycle,
    with_dir_dedup_shared, write_and_scan_in_dir_fd, MathJax, NavCache, VouchedNav, Written,
};
use crate::examples::{self, List as ExampleList};
use crate::mathtext::{extract_math, plain_tokens, restore_math_with, TexLint};
use crate::pages::MathJaxData;
use crate::reasons::{self, and_list, cap_html, Item, Lexicon, Words};
use crate::{Host, RenderError};

/// Grammatical forms of a property or condition for statement rendering.
#[derive(Deserialize, Clone)]
pub struct ThmWords {
    pub adjective: String,
    pub copular: [bool; 2],
    pub verb: [[String; 2]; 2],
    pub negative: [bool; 2],
}

impl From<ThmWords> for Words {
    fn from(w: ThmWords) -> Self {
        Words {
            adjective: w.adjective,
            copular: w.copular,
            verb: w.verb,
            negative: w.negative,
        }
    }
}

#[derive(Deserialize)]
pub struct ThmPropData {
    pub id: String,
    pub link_html: String,
    pub words_linked: ThmWords,
    pub words_plain: ThmWords,
}

#[derive(Deserialize)]
pub struct ThmCondData {
    pub id: String,
    pub words: ThmWords,
}

#[derive(Deserialize)]
pub struct ThmOpData {
    pub link_html: String,
    pub arity: usize,
    pub formula_html: String,
}

/// Small JSON header for `TheoremSite`.
#[derive(Deserialize)]
pub struct ThmHead {
    pub site: serde_json::Value,
    pub mathjax: MathJaxData,
    pub axioms: FxHashMap<String, String>,
    pub operators: FxHashMap<String, ThmOpData>,
    pub properties: Vec<ThmPropData>,
    pub conditions: Vec<ThmCondData>,
    pub slices: FxHashMap<String, String>,
    pub draft_html: FxHashMap<String, String>,
    /// Content-relative path (e.g. `properties/compact.md`, `spaces/foo/index.md`) ->
    /// `Some(output_page)` if listed, or `None` if excluded (recorded in `exclusions.links`).
    #[serde(default)]
    pub content_url: FxHashMap<String, Option<String>>,
    /// Already-linted TeX formulas from `render._VALID_TEX`.
    pub valid_tex: Vec<String>,
}

#[derive(Clone, Copy, PartialEq, Eq)]
pub enum ThmKind {
    Implication,
    Transfer,
    Characterisation,
    General,
}

pub struct ThmImpossible {
    pub slice_link: String,
    pub entries: Vec<String>,
}

pub struct ThmCitedGroup {
    pub heading: String,
    /// `(escaped_href, rendered_label_html)` pairs.
    pub places: Vec<(String, String)>,
}

pub struct ThmRecord {
    pub id: String,
    pub page_path: String,
    pub kind: ThmKind,
    pub path: String,
    /// Content-relative path (e.g. `"theorems/foo.md"`), recorded as source of excluded links.
    pub body_name: String,
    /// Content-relative parent directory (almost always `"theorems"`).
    pub base_rel: String,
    pub name_raw: String,
    pub title_text_override: Option<String>,
    pub name_html_override: Option<String>,
    pub body: String,
    pub status: String,
    pub axioms: Vec<String>,
    pub operator: Option<String>,
    pub concerns_props: Vec<String>,
    pub concerns_ops: Vec<String>,
    pub has_concerns_ops_raw: bool,
    pub see_lean_href: Option<String>,
    pub hypotheses: Vec<(u32, bool)>,
    pub conditions: Vec<(u8, u32)>,
    pub conclusion: Option<(u32, bool)>,
    pub rule: Option<String>,
    pub rule_property: Option<u32>,
    pub clauses: Vec<Vec<(u8, u32, bool)>>,
    pub statement_override: Option<String>,
    pub consequences_html: Option<String>,
    pub impossible: Vec<ThmImpossible>,
    pub cited: Vec<ThmCitedGroup>,
    pub references: Vec<String>,
    /// Index in `CellTable::derived`, if non-empty.
    pub derived_thm_idx: Option<u32>,
    /// Index in `ExampleTable::studies[k].by_theorem`, if present.
    pub example_thm_idx: Option<u32>,
}

pub struct TheoremSite {
    pub site_title: String,
    pub drafts: bool,
    pub site_json: serde_json::Value,
    pub mathjax: MathJax,
    pub axioms: FxHashMap<String, String>,
    pub operators: FxHashMap<String, ThmOpData>,
    pub prop_links: FxHashMap<String, String>,
    pub prop_words_linked: Vec<Words>,
    pub prop_words_plain: Vec<Words>,
    pub cond_words: Vec<Words>,
    pub slices: FxHashMap<String, String>,
    pub draft_html: FxHashMap<String, String>,
    pub content_url: Arc<FxHashMap<String, Option<String>>>,
    pub valid_tex: FxHashSet<String>,
    pub theorems: Vec<ThmRecord>,
    pub cell_table: Option<Arc<cells::Table>>,
    pub cell_root: u8,
    pub example_table: Option<Arc<examples::Table>>,
    pub example_studies: Vec<String>,
    pub example_root: u8,
}

struct StatementLex<'a> {
    props: &'a [Words],
    conds: &'a [Words],
}

impl<'a> Lexicon for StatementLex<'a> {
    fn words(&self, condition: bool, id: u32) -> &Words {
        if condition {
            &self.conds[id as usize]
        } else {
            &self.props[id as usize]
        }
    }
    fn subject(&self, _subject: u32) -> &str {
        ""
    }
}

fn var_html(name: &str) -> String {
    format!("<span class=\"math\">\\({name}\\)</span>")
}

fn variables(arity: usize) -> Vec<String> {
    const NAMES: [&str; 4] = ["X", "Y", "Z", "W"];
    if arity <= NAMES.len() {
        NAMES[..arity].iter().map(|s| (*s).to_string()).collect()
    } else {
        (1..=arity).map(|i| format!("X{i}")).collect()
    }
}

fn role_subject(role: u8, result_html: &str, vars: &[String]) -> String {
    if role == 0 {
        result_html.to_string()
    } else {
        var_html(&vars[role as usize - 1])
    }
}

fn clauses_html(
    groups: &[(u8, Vec<Item>)],
    lex: &StatementLex<'_>,
    result_html: &str,
    vars: &[String],
) -> String {
    let mut merged: Vec<(Vec<u8>, &Vec<Item>)> = Vec::new();
    for (role, items) in groups {
        match merged.iter_mut().find(|(_, existing)| *existing == items) {
            Some((roles, _)) => roles.push(*role),
            None => merged.push((vec![*role], items)),
        }
    }
    let out: Vec<String> = merged
        .iter()
        .map(|(roles, items)| {
            let names: Vec<String> = roles
                .iter()
                .map(|&r| role_subject(r, result_html, vars))
                .collect();
            format!(
                "{} {}",
                and_list(&names),
                reasons::predicates(items, roles.len() > 1, lex)
            )
        })
        .collect();
    and_list(&out)
}

fn group_lits(lits: &[(u8, u32, bool)]) -> Vec<(u8, Vec<Item>)> {
    let mut out: Vec<(u8, Vec<Item>)> = Vec::new();
    for &(r, p, v) in lits {
        let item = Item {
            condition: false,
            id: p,
            value: v,
        };
        match out.iter_mut().find(|(role, _)| *role == r) {
            Some((_, items)) => items.push(item),
            None => out.push((r, vec![item])),
        }
    }
    out
}

/// Rust port of `Site._transfer_iff_html`.
fn transfer_iff_html(
    clauses: &[Vec<(u8, u32, bool)>],
    lex: &StatementLex<'_>,
    result_html: &str,
    vars: &[String],
) -> Option<String> {
    if clauses.len() < 2 {
        return None;
    }
    let mut cls: Vec<FxHashSet<(u8, u32, bool)>> = Vec::with_capacity(clauses.len());
    for cl in clauses {
        let set: FxHashSet<(u8, u32, bool)> = cl.iter().copied().collect();
        if set.len() != cl.len() {
            return None;
        }
        cls.push(set);
    }
    // Check all clauses distinct
    for i in 0..cls.len() {
        for j in (i + 1)..cls.len() {
            if cls[i] == cls[j] {
                return None;
            }
        }
    }
    // Every clause must have exactly one literal about result (role == 0)
    let mut res: Vec<(u8, u32, bool)> = Vec::with_capacity(clauses.len());
    for cl in &cls {
        let mut found = None;
        for &lit in cl {
            if lit.0 == 0 {
                if found.is_some() {
                    return None;
                }
                found = Some(lit);
            }
        }
        res.push(found?);
    }
    let pid = res[0].1;
    if res.iter().any(|lit| lit.1 != pid) {
        return None;
    }
    for sense in [true, false] {
        let ifs: Vec<usize> = res
            .iter()
            .enumerate()
            .filter_map(|(i, lit)| (lit.2 == sense).then_some(i))
            .collect();
        if ifs.len() != 1 {
            continue;
        }
        let if_idx = ifs[0];
        let mut back = cls[if_idx].clone();
        back.remove(&res[if_idx]);
        let mut fwd: Vec<FxHashSet<(u8, u32, bool)>> = Vec::with_capacity(cls.len() - 1);
        let mut first_fwd_idx = 0usize;
        for i in 0..cls.len() {
            if i != if_idx {
                if fwd.is_empty() {
                    first_fwd_idx = i;
                }
                let mut f = cls[i].clone();
                f.remove(&res[i]);
                fwd.push(f);
            }
        }
        let (common, concls): (FxHashSet<(u8, u32, bool)>, Vec<FxHashSet<(u8, u32, bool)>>) =
            if fwd.len() == 1 {
                let c0: FxHashSet<_> = fwd[0]
                    .iter()
                    .copied()
                    .filter(|&(r, p, v)| back.contains(&(r, p, !v)))
                    .collect();
                let comm: FxHashSet<_> = fwd[0].difference(&c0).copied().collect();
                (comm, vec![c0])
            } else {
                let mut comm = fwd[0].clone();
                for f in &fwd[1..] {
                    comm.retain(|x| f.contains(x));
                }
                let cs: Vec<FxHashSet<_>> = fwd
                    .iter()
                    .map(|f| f.difference(&comm).copied().collect())
                    .collect();
                (comm, cs)
            };
        if !concls.iter().all(|x| x.len() == 1) {
            continue;
        }
        let qs: Vec<(u8, u32, bool)> = concls.iter().map(|x| *x.iter().next().unwrap()).collect();
        let negs: FxHashSet<(u8, u32, bool)> = qs.iter().map(|&(r, p, v)| (r, p, !v)).collect();
        if negs.len() != qs.len()
            || !negs.is_subset(&back)
            || common.iter().any(|x| back.contains(x))
            || common.iter().any(|x| negs.contains(x))
        {
            continue;
        }
        let extra: FxHashSet<_> = back.difference(&negs).copied().collect();
        let q_lits: Vec<(u8, u32, bool)> = clauses[if_idx]
            .iter()
            .copied()
            .filter(|lit| negs.contains(lit))
            .map(|(r, p, v)| (r, p, !v))
            .collect();
        let p_item = [Item {
            condition: false,
            id: pid,
            value: sense,
        }];
        let p_html = format!(
            "{} {}",
            result_html,
            reasons::predicates(&p_item, false, lex)
        );
        let q_html = clauses_html(&group_lits(&q_lits), lex, result_html, vars);
        if common.is_empty() && extra.is_empty() {
            return Some(format!("{p_html} if and only if {q_html}."));
        }
        let fwd_order: Vec<(u8, u32, bool)> = clauses[first_fwd_idx]
            .iter()
            .copied()
            .filter(|lit| common.contains(lit))
            .map(|(r, p, v)| (r, p, !v))
            .collect();
        let extra_order: Vec<(u8, u32, bool)> = clauses[if_idx]
            .iter()
            .copied()
            .filter(|lit| extra.contains(lit))
            .map(|(r, p, v)| (r, p, !v))
            .collect();
        let mut if_lits = q_lits;
        if_lits.extend(extra_order);
        let if_hyp = clauses_html(&group_lits(&if_lits), lex, result_html, vars);
        let mut only_groups = group_lits(&fwd_order);
        only_groups.push((0, p_item.to_vec()));
        let only_hyp = clauses_html(&only_groups, lex, result_html, vars);
        return Some(format!(
            "If {if_hyp}, then {p_html}. Conversely, if {only_hyp}, then {q_html}."
        ));
    }
    None
}

fn transfer_html(
    t: &ThmRecord,
    op: &ThmOpData,
    lex: &StatementLex<'_>,
    conditions: Option<&[(u8, Vec<Item>)]>,
) -> String {
    let vars = variables(op.arity);
    let result = &op.formula_html;
    if let Some(rule) = &t.rule {
        let pid = t.rule_property.expect("rule_property present for rule");
        let item = [Item {
            condition: false,
            id: pid,
            value: true,
        }];
        let one = reasons::predicates(&item, false, lex);
        let many = reasons::predicates(&item, true, lex);
        let arg_vars: Vec<String> = vars.iter().map(|v| var_html(v)).collect();
        let args = and_list(&arg_vars);
        let both = if op.arity == 2 {
            "both "
        } else if op.arity > 2 {
            "all of "
        } else {
            ""
        };
        if rule == "iff-all" {
            return if op.arity > 1 {
                format!("{result} {one} if and only if {both}{args} {many}.")
            } else {
                format!("{result} {one} if and only if {args} {one}.")
            };
        }
        return if op.arity > 1 {
            format!("If {both}{args} {many}, then {result} {one}.")
        } else {
            format!("If {args} {one}, then {result} {one}.")
        };
    }

    if conditions.is_none() {
        if let Some(iff) = transfer_iff_html(&t.clauses, lex, result, &vars) {
            return iff;
        }
    }

    let mut parts: Vec<String> = Vec::with_capacity(t.clauses.len());
    for cl in &t.clauses {
        let mut neg: Vec<(u8, u32)> = Vec::new();
        let mut pos: Vec<(u8, u32)> = Vec::new();
        let mut n_result = 0usize;
        for &(r, p, v) in cl {
            if r == 0 {
                n_result += 1;
            }
            if v {
                pos.push((r, p));
            } else {
                neg.push((r, p));
            }
        }
        let mut hyps: Vec<(u8, Vec<Item>)> = Vec::new();
        let mut push_hyp = |r: u8, item: Item| match hyps.iter_mut().find(|(role, _)| *role == r) {
            Some((_, items)) => items.push(item),
            None => hyps.push((r, vec![item])),
        };
        let concl: Vec<(u8, u32, bool)>;
        if cl.len() > 1 && n_result == 1 && cl.last().is_some_and(|&(r, _, v)| r == 0 && !v) {
            for &(r, p, v) in &cl[..cl.len() - 1] {
                push_hyp(
                    r,
                    Item {
                        condition: false,
                        id: p,
                        value: !v,
                    },
                );
            }
            let last = cl[cl.len() - 1];
            concl = vec![(0, last.1, false)];
        } else if pos.is_empty() && neg.len() == 1 {
            concl = vec![(neg[0].0, neg[0].1, false)];
        } else {
            for &(r, p) in &neg {
                push_hyp(
                    r,
                    Item {
                        condition: false,
                        id: p,
                        value: true,
                    },
                );
            }
            concl = pos.into_iter().map(|(r, p)| (r, p, true)).collect();
        }
        if let Some(conds) = conditions {
            for (r, items) in conds {
                for &item in items {
                    push_hyp(*r, item);
                }
            }
        }
        let hyp = clauses_html(&hyps, lex, result, &vars);
        let con_parts: Vec<String> = concl
            .iter()
            .map(|&(r, p, v)| {
                let item = [Item {
                    condition: false,
                    id: p,
                    value: v,
                }];
                format!(
                    "{} {}",
                    role_subject(r, result, &vars),
                    reasons::predicates(&item, false, lex)
                )
            })
            .collect();
        let con = con_parts.join(" or ");
        if !hyps.is_empty() && !concl.is_empty() {
            parts.push(format!("If {hyp}, then {con}."));
        } else if !concl.is_empty() {
            parts.push(format!("{}.", cap_html(&con)));
        } else {
            parts.push(format!("It is never the case that {hyp}."));
        }
    }
    parts.join(" ")
}

fn posix_normpath_rel(base_rel: &str, href: &str) -> Option<String> {
    // Reject absolute URLs, scheme URLs, protocol-relative URLs, fragments, or absolute paths.
    if href.is_empty() || href.starts_with('/') || href.starts_with('#') || href.contains('#') {
        return None;
    }
    // Check scheme `^[a-z][a-z0-9+.-]*:`
    if let Some(colon) = href.find(':') {
        let prefix = &href[..colon];
        if let Some(first) = prefix.bytes().next() {
            if first.is_ascii_lowercase()
                && prefix
                    .bytes()
                    .all(|b| b.is_ascii_lowercase() || b.is_ascii_digit() || matches!(b, b'+' | b'.' | b'-'))
            {
                return None;
            }
        }
    }
    let mut stack: Vec<&str> = Vec::with_capacity(8);
    if !base_rel.is_empty() && base_rel != "." {
        for seg in base_rel.split('/') {
            if !seg.is_empty() && seg != "." {
                stack.push(seg);
            }
        }
    }
    for seg in href.split('/') {
        match seg {
            "" | "." => {}
            ".." => {
                stack.pop()?;
            }
            s => stack.push(s),
        }
    }
    if stack.is_empty() {
        return None;
    }
    Some(stack.join("/"))
}

fn is_abs_url(href: &str) -> bool {
    if href.starts_with("//") {
        return true;
    }
    if let Some(colon) = href.find(':') {
        let prefix = &href[..colon];
        if let Some(first) = prefix.bytes().next() {
            return first.is_ascii_lowercase()
                && prefix
                    .bytes()
                    .all(|b| b.is_ascii_lowercase() || b.is_ascii_digit() || matches!(b, b'+' | b'.' | b'-'));
        }
    }
    false
}

pub(crate) fn escape_attr_into(out: &mut String, s: &str) {
    for ch in s.chars() {
        match ch {
            '&' => out.push_str("&amp;"),
            '<' => out.push_str("&lt;"),
            '>' => out.push_str("&gt;"),
            '"' => out.push_str("&quot;"),
            c => out.push(c),
        }
    }
}

fn plain_title_fast(name: &str) -> String {
    let trimmed = name.trim();
    if !trimmed.contains('\t') && !trimmed.contains("  ") {
        return trimmed.to_string();
    }
    let mut out = String::with_capacity(trimmed.len());
    let mut in_ws = false;
    for ch in trimmed.chars() {
        if ch == ' ' || ch == '\t' {
            if !in_ws {
                out.push(' ');
                in_ws = true;
            }
        } else {
            out.push(ch);
            in_ws = false;
        }
    }
    out
}

/// Shared content Markdown body renderer for `TheoremSite` and `SpaceSite`.
///
/// Renders `body` with `tbe_kernels::md::convert_links(..., shift)`, resolves relative links via
/// `content_url`, lints & restores math spans, and falls back to `host.content_body` for anything
/// outside the native subset. Excluded links record `(body_name, rel)` matching `Site.body`.
#[allow(clippy::too_many_arguments)]
pub(crate) fn render_content_body(
    body: &str,
    path: &str,
    body_name: &str,
    base_rel: &str,
    root: &str,
    shift: usize,
    content_url: &FxHashMap<String, Option<String>>,
    valid_tex: &FxHashSet<String>,
    tex_lint: &TexLint,
    host: &dyn Host,
) -> Result<(String, Vec<(String, String)>), RenderError> {
    if body.trim().is_empty() {
        return Ok((String::new(), Vec::new()));
    }
    let (stripped, spans) = if body.contains('$') {
        extract_math(body, path)?
    } else {
        (body.to_string(), Vec::new())
    };
    let Some(mut html) = tbe_kernels::md::convert_links(&stripped, shift) else {
        return host
            .content_body(body, path, root, shift)
            .map_err(RenderError::Host);
    };
    let mut excluded: Vec<(String, String)> = Vec::new();
    if html.contains(LINK_OPEN) {
        let mut out = String::with_capacity(html.len() + 64);
        let mut rest = html.as_str();
        let mut fallback = false;
        while let Some(at) = rest.find(LINK_OPEN) {
            out.push_str(&rest[..at]);
            let link = &rest[at + 1..];
            let (Some(sep), Some(end)) = (link.find(LINK_SEP), link.find(LINK_OPEN)) else {
                fallback = true;
                break;
            };
            if sep == 0 || end < sep || !link[end + 1..].starts_with(LINK_SEP) {
                fallback = true;
                break;
            }
            let (target, inner) = (&link[..sep], &link[sep + 1..end]);
            if is_abs_url(target) {
                out.push_str("<a href=\"");
                escape_attr_into(&mut out, target);
                out.push_str("\">");
                out.push_str(inner);
                out.push_str("</a>");
            } else if let Some(rel) = posix_normpath_rel(base_rel, target) {
                match content_url.get(&rel) {
                    Some(Some(page)) => {
                        out.push_str("<a href=\"");
                        escape_attr_into(&mut out, root);
                        escape_attr_into(&mut out, page);
                        out.push_str("\">");
                        out.push_str(inner);
                        out.push_str("</a>");
                    }
                    Some(None) => {
                        let pair = (body_name.to_string(), rel);
                        if !excluded.contains(&pair) {
                            excluded.push(pair);
                        }
                        out.push_str("<span class=\"excluded-ref\">");
                        out.push_str(inner);
                        out.push_str("</span>");
                    }
                    None => {
                        fallback = true;
                        break;
                    }
                }
            } else {
                fallback = true;
                break;
            }
            rest = &link[end + 2..];
        }
        if fallback {
            return host
                .content_body(body, path, root, shift)
                .map_err(RenderError::Host);
        }
        out.push_str(rest);
        html = out;
    }
    if spans.is_empty() && !html.contains("@@TBXMATH") {
        return Ok((html, excluded));
    }
    if !plain_tokens(&html, spans.len()) {
        return host
            .content_body(body, path, root, shift)
            .map_err(RenderError::Host);
    }
    let mut lint_fn = |latex: &str| -> Result<(), RenderError> {
        if valid_tex.contains(latex) {
            return Ok(());
        }
        tex_lint.check(latex, path, host)
    };
    match restore_math_with(&html, &spans, path, &mut lint_fn) {
        Ok(out) => Ok((out, excluded)),
        Err(_) => host
            .content_body(body, path, root, shift)
            .map_err(RenderError::Host),
    }
}

impl TheoremSite {
    fn statement_html(&self, t: &ThmRecord) -> Option<String> {
        if let Some(ov) = &t.statement_override {
            return Some(ov.clone());
        }
        match t.kind {
            ThmKind::General => None,
            ThmKind::Characterisation => None, // always provided via statement_override
            ThmKind::Implication => {
                let lex = StatementLex {
                    props: &self.prop_words_linked,
                    conds: &self.cond_words,
                };
                let mut hyps: Vec<Item> = Vec::with_capacity(t.conditions.len() + t.hypotheses.len());
                for &(_, cid) in &t.conditions {
                    hyps.push(Item {
                        condition: true,
                        id: cid,
                        value: true,
                    });
                }
                for &(pid, val) in &t.hypotheses {
                    hyps.push(Item {
                        condition: false,
                        id: pid,
                        value: val,
                    });
                }
                let hyp_str = reasons::predicates(&hyps, false, &lex);
                match t.conclusion {
                    None => Some(format!("No space {hyp_str}.")),
                    Some((pid, val)) => {
                        let concl = [Item {
                            condition: false,
                            id: pid,
                            value: val,
                        }];
                        Some(format!(
                            "If <span class=\"math\">\\(X\\)</span> {hyp_str}, then it {}.",
                            reasons::predicates(&concl, false, &lex)
                        ))
                    }
                }
            }
            ThmKind::Transfer => {
                let op_id = t.operator.as_deref()?;
                let op = self.operators.get(op_id)?;
                let lex_linked = StatementLex {
                    props: &self.prop_words_linked,
                    conds: &self.cond_words,
                };
                let mut by_role: Vec<(u8, Vec<Item>)> = Vec::new();
                for &(role, cid) in &t.conditions {
                    let item = Item {
                        condition: true,
                        id: cid,
                        value: true,
                    };
                    match by_role.iter_mut().find(|(r, _)| *r == role) {
                        Some((_, items)) => items.push(item),
                        None => by_role.push((role, vec![item])),
                    }
                }
                if t.rule.is_none() && t.clauses.len() == 1 {
                    return Some(transfer_html(t, op, &lex_linked, Some(&by_role)));
                }
                let body = transfer_html(t, op, &lex_linked, None);
                if t.conditions.is_empty() {
                    return Some(body);
                }
                let lex_plain = StatementLex {
                    props: &self.prop_words_plain,
                    conds: &self.cond_words,
                };
                let vars = variables(op.arity);
                let conds = clauses_html(&by_role, &lex_plain, &op.formula_html, &vars);
                Some(format!("Assume that {conds}. {body}"))
            }
        }
    }

    fn render_inline_name(
        &self,
        t: &ThmRecord,
        host: &dyn Host,
    ) -> Result<String, RenderError> {
        if let Some(ov) = &t.name_html_override {
            return Ok(ov.clone());
        }
        // Fast path: plain text with no math, markdown syntax, HTML special chars, or leading/trailing whitespace.
        let raw = t.name_raw.as_str();
        if !raw.is_empty()
            && !raw.bytes().any(|b| {
                matches!(
                    b,
                    b'$' | b'*' | b'_' | b'`' | b'[' | b']' | b'<' | b'>' | b'&' | b'\\' | b'\n' | b'\r' | b'#' | b'~'
                )
            })
            && !raw.starts_with(|c: char| c.is_whitespace())
            && !raw.ends_with(|c: char| c.is_whitespace())
        {
            return Ok(raw.to_string());
        }
        let place = format!("theorem {}", t.id);
        let (stripped, spans) = if t.name_raw.contains('$') {
            extract_math(&t.name_raw, &place)?
        } else {
            (t.name_raw.clone(), Vec::new())
        };
        let html = match tbe_kernels::md::convert(&stripped, 0) {
            Some(h) => h,
            None => host.markdown(&stripped).map_err(RenderError::Host)?,
        };
        let trimmed = html.trim();
        let inner = trimmed
            .strip_prefix("<p>")
            .and_then(|s| s.strip_suffix("</p>"))
            .unwrap_or(trimmed);
        if spans.is_empty() && !inner.contains("@@TBXMATH") {
            return Ok(inner.to_string());
        }
        let mut lint_fn = |latex: &str| -> Result<(), RenderError> {
            if self.valid_tex.contains(latex) || tbe_kernels::texlint::plain_tex(latex) {
                return Ok(());
            }
            host.lint_tex(latex, &place).map_err(RenderError::Host)
        };
        restore_math_with(inner, &spans, &place, &mut lint_fn)
    }

    fn render_body(
        &self,
        t: &ThmRecord,
        root: &str,
        tex_lint: &TexLint,
        host: &dyn Host,
    ) -> Result<(String, Vec<(String, String)>), RenderError> {
        render_content_body(
            &t.body,
            &t.path,
            &t.body_name,
            &t.base_rel,
            root,
            0,
            &self.content_url,
            &self.valid_tex,
            tex_lint,
            host,
        )
    }

    fn render_one(
        &self,
        t: &ThmRecord,
        nav: &VouchedNav,
        tex_lint: &TexLint,
        host: &dyn Host,
    ) -> Result<(String, usize, Vec<Region>, Vec<(String, String)>), RenderError> {
        clear_skip_math();
        let depth = t.page_path.bytes().filter(|&b| b == b'/').count();
        let root_owned;
        let root: &str = match depth {
            1 => "../",
            0 => "",
            2 => "../../",
            n => {
                root_owned = "../".repeat(n);
                &root_owned
            }
        };
        let derived_est = match (t.derived_thm_idx, &self.cell_table) {
            (Some(idx), Some(ct)) => ct.derived.get(idx as usize).map_or(0, |v| v.len() * 220),
            _ => 0,
        };
        let example_est = match (t.example_thm_idx, &self.example_table) {
            (Some(idx), Some(et)) => et
                .studies
                .iter()
                .map(|st| st.by_theorem.get(&idx).map_or(0, |v| v.len() * 140))
                .sum(),
            _ => 0,
        };
        let est_cap = 4096 + t.body.len() * 2 + derived_est + example_est;
        let (mut out, body_start) = take_body_buffer(est_cap, nav, &self.site_title);
        let mut regions: Vec<Region> = Vec::new();

        let crumb_start = out.len();
        out.push_str("<nav class=\"crumbs\" aria-label=\"Breadcrumb\">");
        let a1 = (out.len() - crumb_start) as u32;
        out.push_str("<a href=\"");
        out.push_str(root);
        out.push_str("index.html\">Home</a><span class=\"crumb-sep\" aria-hidden=\"true\"> › </span>");
        let a2 = (out.len() - crumb_start) as u32;
        out.push_str("<a href=\"");
        out.push_str(root);
        out.push_str("theorems/index.html\">Theorems</a></nav>");
        if is_clean_attr(root) {
            let mut h1 = String::with_capacity(root.len() + 10);
            h1.push_str(root);
            h1.push_str("index.html");
            let mut h2 = String::with_capacity(root.len() + 19);
            h2.push_str(root);
            h2.push_str("theorems/index.html");
            let mut links = Vec::with_capacity(2);
            if dedup_want_href(&h1) {
                links.push((h1, a1));
            }
            if dedup_want_href(&h2) {
                links.push((h2, a2));
            }
            regions.push(Region {
                start: crumb_start,
                end: out.len(),
                links,
                ids: Vec::new(),
                landmarks: vec![(
                    "nav".to_string(),
                    None,
                    Some("Breadcrumb".to_string()),
                    Some("crumbs".to_string()),
                )],
                whole: true,
            });
        }

        let name_html = self.render_inline_name(t, host)?;
        out.push_str("\n\n");
        let h1_start = out.len();
        out.push_str("<h1>");
        out.push_str(&name_html);
        out.push_str("</h1>");
        if !name_html
            .bytes()
            .any(|b| matches!(b, b'<' | b'>' | b'&' | b'{' | b'%' | b'\r' | b'\\' | b'$'))
        {
            regions.push(Region {
                start: h1_start,
                end: out.len(),
                links: Vec::new(),
                ids: Vec::new(),
                landmarks: Vec::new(),
                whole: true,
            });
            push_skip_math(h1_start, out.len());
        }
        out.push_str("\n\n");

        if let Some(stmt) = self.statement_html(t) {
            out.push_str("<p class=\"statement\">");
            out.push_str(&stmt);
            out.push_str("</p>");
        }
        if let Some(href) = &t.see_lean_href {
            let sl_start = out.len();
            out.push_str("<p class=\"see-lean-line\">");
            let a_off = (out.len() - sl_start) as u32;
            out.push_str("<a class=\"see-lean\" href=\"");
            write_escaped(&mut out, href);
            out.push_str("\">See it in Lean</a></p>");
            if is_clean_attr(href) {
                let mut links = Vec::with_capacity(1);
                if dedup_want_href(href) {
                    links.push((href.clone(), a_off));
                }
                regions.push(Region {
                    start: sl_start,
                    end: out.len(),
                    links,
                    ids: Vec::new(),
                    landmarks: Vec::new(),
                    whole: true,
                });
                push_skip_math(sl_start, out.len());
            }
        }
        out.push('\n');
        let facts_start = out.len();
        let plain_zfc_facts = t.status == "lean"
            && t.axioms.is_empty()
            && t.kind != ThmKind::Transfer
            && !(t.kind == ThmKind::General && (!t.concerns_props.is_empty() || t.has_concerns_ops_raw));
        let prose_start;
        if plain_zfc_facts {
            out.push_str("<dl class=\"facts\">\n  <div><dt>Axioms</dt><dd>ZFC only</dd></div>\n</dl>");
            regions.push(Region {
                start: facts_start,
                end: out.len(),
                links: Vec::new(),
                ids: Vec::new(),
                landmarks: Vec::new(),
                whole: true,
            });
            push_skip_math(facts_start, out.len());
            out.push_str("\n\n");
            prose_start = out.len();
            out.push_str("<div class=\"prose\">\n");
        } else {
        out.push_str("<dl class=\"facts\">\n");
        if t.status != "lean" {
            if let Some(d) = self.draft_html.get(&t.status) {
                out.push_str("<div><dt>Status</dt><dd>");
                out.push_str(d);
                out.push_str("</dd></div>");
            }
        }
        out.push_str("  <div><dt>Axioms</dt><dd>");
        if !t.axioms.is_empty() {
            out.push_str("assumes ");
            for (i, a) in t.axioms.iter().enumerate() {
                if i > 0 {
                    out.push_str(", ");
                }
                if let Some(h) = self.axioms.get(a) {
                    out.push_str(h);
                } else {
                    write_escaped(&mut out, a);
                }
            }
            out.push_str(" beyond ZFC");
        } else {
            out.push_str("ZFC only");
        }
        out.push_str("</dd></div>\n");
        if t.kind == ThmKind::Transfer {
            if let Some(op_id) = &t.operator {
                if let Some(op) = self.operators.get(op_id) {
                    out.push_str("<div><dt>Construction</dt><dd>");
                    out.push_str(&op.link_html);
                    out.push_str("</dd></div>");
                }
            }
        }
        if t.kind == ThmKind::General && (!t.concerns_props.is_empty() || t.has_concerns_ops_raw) {
            out.push_str("<div><dt>Concerns</dt><dd>");
            for (i, p) in t.concerns_props.iter().enumerate() {
                if let Some(link) = self.prop_links.get(p) {
                    out.push_str(link);
                }
                if i + 1 < t.concerns_props.len() || t.has_concerns_ops_raw {
                    out.push_str(", ");
                }
            }
            for (i, o) in t.concerns_ops.iter().enumerate() {
                if let Some(op) = self.operators.get(o) {
                    out.push_str(&op.link_html);
                }
                if i + 1 < t.concerns_ops.len() {
                    out.push_str(", ");
                }
            }
            out.push_str("</dd></div>");
        }
        out.push_str("</dl>\n\n");
        prose_start = out.len();
        out.push_str("<div class=\"prose\">\n");
        }
        let (body_html, excluded) = self.render_body(t, root, tex_lint, host)?;
        out.push_str(&body_html);
        out.push_str("\n</div>");
        let prose_end = out.len();
        if !body_html.bytes().any(|b| matches!(b, b'{' | b'%' | b'\r'))
            && !body_html.contains("<a ")
            && !body_html.contains("<a>")
            && !body_html.contains("id=")
            && !body_html.contains("<nav")
            && !body_html.contains("<main")
            && !body_html.contains("<script")
            && !body_html.contains("<style")
            && !body_html.contains("<img")
            && !body_html.contains("<link")
            && !body_html.contains("src=")
            && !body_html.contains("<!--")
        {
            // Fast path: when body_html came from Markdown without links/ids/landmarks/scripts/raw tags,
            // verify balanced standard inline/block tags or vouch if no `<` outside clean tags.
            // Specifically check it contains no raw `<` other than known balanced markdown tags.
            let mut simple = true;
            let bytes = body_html.as_bytes();
            let mut k = 0;
            let mut depth: Vec<&[u8]> = Vec::new();
            while let Some(rel) = memchr::memchr(b'<', &bytes[k..]) {
                let p = k + rel;
                let Some(gt_rel) = memchr::memchr(b'>', &bytes[p + 1..]) else {
                    simple = false;
                    break;
                };
                let tag_body = &bytes[p + 1..p + 1 + gt_rel];
                if let Some(name) = tag_body.strip_prefix(b"/") {
                    if depth.pop() != Some(name) {
                        simple = false;
                        break;
                    }
                } else {
                    let name_end = tag_body.iter().position(|&b| b == b' ').unwrap_or(tag_body.len());
                    let name = &tag_body[..name_end];
                    if matches!(
                        name,
                        b"p" | b"ul" | b"ol" | b"li" | b"em" | b"strong" | b"code" | b"span"
                            | b"h2" | b"h3" | b"h4" | b"h5" | b"h6" | b"blockquote" | b"pre"
                    ) && !tag_body.ends_with(b"/")
                    {
                        depth.push(name);
                    } else {
                        simple = false;
                        break;
                    }
                }
                k = p + 2 + gt_rel;
            }
            if simple && depth.is_empty() {
                regions.push(Region {
                    start: prose_start,
                    end: prose_end,
                    links: Vec::new(),
                    ids: Vec::new(),
                    landmarks: Vec::new(),
                    whole: true,
                });
            }
        }
        out.push_str("\n\n");

        if let Some(conseq) = &t.consequences_html {
            out.push_str("<section aria-labelledby=\"consequences-h\">\n  <h2 id=\"consequences-h\">Consequences</h2>\n  ");
            out.push_str(conseq);
            out.push_str("\n</section>\n");
        }
        out.push('\n');

        let has_derived = t.derived_thm_idx.is_some() && self.cell_table.is_some();
        let witnessed_studies: Vec<(u32, usize)> = match (t.example_thm_idx, &self.example_table) {
            (Some(et_idx), Some(et)) => et
                .studies
                .iter()
                .enumerate()
                .filter_map(|(k, st)| st.by_theorem.get(&et_idx).map(|xs| (k as u32, xs.len())))
                .collect(),
            _ => Vec::new(),
        };
        let has_uses = !t.impossible.is_empty()
            || has_derived
            || !witnessed_studies.is_empty()
            || !t.cited.is_empty();
        if has_uses {
            out.push_str("<section aria-labelledby=\"uses-h\">\n  <h2 id=\"uses-h\">Where it is used</h2>\n");
            for u in &t.impossible {
                out.push_str("  <h3>Combinations it rules out</h3>\n  <p>In ");
                out.push_str(&u.slice_link);
                out.push_str(", no space is:</p>\n  <ul>");
                for e in &u.entries {
                    out.push_str("<li>");
                    out.push_str(e);
                    out.push_str("</li>");
                }
                out.push_str("</ul>\n");
            }
            if let (Some(et_idx), Some(et)) = (t.example_thm_idx, &self.example_table) {
                for &(study_idx, count) in &witnessed_studies {
                    let sid = &self.example_studies[study_idx as usize];
                    let slice_link = self.slices.get(sid).map(String::as_str).unwrap_or("");
                    out.push_str("  <h3>Examples it describes</h3>\n  <p>Used to work out the properties of the example for ");
                    let _ = write!(out, "{count}");
                    out.push_str(" of the combinations that occur in ");
                    out.push_str(slice_link);
                    out.push_str(":</p>\n  <details class=\"uses-list\"><summary>The ");
                    let _ = write!(out, "{count}");
                    out.push_str(" example");
                    if count != 1 {
                        out.push('s');
                    }
                    out.push_str("</summary>\n  <ul>");
                    let before = out.len();
                    let mut runs = Vec::new();
                    let list = ExampleList::Theorem(et_idx);
                    let wrote_math = crate::engine::with_active_dedup(|dedup| {
                        et.write_noting_dedup(study_idx, self.example_root, &list, &mut out, &mut runs, dedup)
                    })
                    .map_err(|e| RenderError::Site(e.to_string()))?;
                    if wrote_math {
                        mark_direct_has_math();
                    } else {
                        push_skip_math(before, out.len());
                    }
                    regions.extend(runs.into_iter().map(|(start, end, links)| Region {
                        start,
                        end,
                        links,
                        ids: Vec::new(),
                        landmarks: Vec::new(),
                        whole: true,
                    }));
                    out.push_str("</ul>\n  </details>\n");
                }
            }
            if let (Some(ct_idx), Some(ct)) = (t.derived_thm_idx, &self.cell_table) {
                out.push_str("  <h3>Properties of spaces it gives</h3>\n  <ul>\n");
                let before = out.len();
                let spec = CellSpec::Derived { theorem: ct_idx };
                let wrote_math = crate::engine::with_active_dedup(|dedup| {
                    ct.write_noting_dedup(&spec, self.cell_root, &mut out, &mut regions, dedup)
                })
                .map_err(|e| RenderError::Site(e.to_string()))?;
                if wrote_math {
                    mark_direct_has_math();
                } else {
                    push_skip_math(before, out.len());
                }
                out.push_str("  </ul>\n");
            }
            out.push_str("  ");
            for g in &t.cited {
                let cit_start = out.len();
                out.push_str("<h3>");
                write_escaped(&mut out, &g.heading);
                out.push_str("</h3>\n<ul class=\"citations\">");
                let mut cit_clean = is_clean_attr(root)
                    && !g.heading.bytes().any(|b| matches!(b, b'{' | b'%' | b'\r'));
                let mut cit_links: Vec<(String, u32)> = Vec::with_capacity(g.places.len());
                for (href, label) in &g.places {
                    out.push_str("<li>");
                    let a_off = (out.len() - cit_start) as u32;
                    out.push_str("<a href=\"");
                    out.push_str(root);
                    out.push_str(href);
                    out.push_str("\">");
                    out.push_str(label);
                    out.push_str("</a></li>");
                    if cit_clean {
                        if is_clean_attr(href)
                            && !label.bytes().any(|b| matches!(b, b'<' | b'>' | b'{' | b'%' | b'\r'))
                        {
                            let mut full = String::with_capacity(root.len() + href.len());
                            full.push_str(root);
                            full.push_str(href);
                            if dedup_want_href(&full) {
                                cit_links.push((full, a_off));
                            }
                        } else {
                            cit_clean = false;
                        }
                    }
                }
                out.push_str("</ul>");
                if cit_clean {
                    regions.push(Region {
                        start: cit_start,
                        end: out.len(),
                        links: cit_links,
                        ids: Vec::new(),
                        landmarks: Vec::new(),
                        whole: true,
                    });
                }
                out.push('\n');
            }
            out.push_str("\n</section>\n");
        }

        if !t.references.is_empty() {
            out.push_str("<section class=\"references\" aria-labelledby=\"refs-h\">\n  <h2 id=\"refs-h\">References</h2>\n  <ul class=\"refs\">");
            for r in &t.references {
                out.push_str("<li>");
                out.push_str(r);
                out.push_str("</li>");
            }
            out.push_str("</ul>\n</section>\n");
        }
        out.push('\n');
        write_base_footer(&mut out, &mut regions, root);

        let title_owned;
        let title_text: &str = match &t.title_text_override {
            Some(ov) => ov.as_str(),
            None => {
                title_owned = plain_title_fast(&t.name_raw);
                &title_owned
            }
        };
        let (buf, start, final_regions) = assemble_page(
            out,
            body_start,
            regions,
            &self.site_title,
            self.drafts,
            root,
            nav,
            &self.mathjax,
            |o| write_escaped(o, title_text),
        );
        Ok((buf, start, final_regions, excluded))
    }

    /// Render, write, and scan all theorem pages in parallel threads.
    /// Returns `(written_pages, excluded_links)` in deterministic theorem order.
    #[allow(clippy::too_many_arguments)]
    pub fn render(
        &self,
        templates: &Path,
        out: &Path,
        resources: bool,
        host: &dyn Host,
        check_scan: bool,
        compact_links: u8,
        max_threads: usize,
    ) -> Result<(Vec<Written>, Vec<(String, String)>), RenderError> {
        let total = self.theorems.len();
        if total == 0 {
            return Ok((Vec::new(), Vec::new()));
        }
        let env = crate::engine::environment_arc(templates.to_path_buf());
        let site_val = crate::pages::value(&self.site_json, &Default::default());
        let nav_items: Vec<(&str, &str, bool, Vec<&str>)> = self
            .site_json
            .get("nav_groups")
            .and_then(|v| v.as_array())
            .into_iter()
            .flatten()
            .filter_map(|g| g.as_array()?.get(1)?.as_array())
            .flatten()
            .filter_map(|item| {
                let path = item.get("path")?.as_str()?;
                let section = item.get("section")?.as_str()?;
                let children: Vec<&str> = item
                    .get("children")
                    .and_then(|c| c.as_array())
                    .into_iter()
                    .flatten()
                    .filter_map(|pair| pair.as_array()?.first()?.as_str())
                    .collect();
                Some((path, section, !children.is_empty(), children))
            })
            .collect();
        let nav_cache = NavCache::from_items(nav_items.into_iter());
        let dir_fds = ensure_parent_dirs_fds(out, self.theorems.iter().map(|t| t.page_path.as_str()))?;
        let first_path = &self.theorems[0].page_path;
        let first_root = "../".repeat(first_path.bytes().filter(|&b| b == b'/').count());
        let default_nav = nav_cache
            .get_or_render_arc(&env, &site_val, &first_root, first_path)
            .map_err(|e| RenderError::Site(format!("{first_path}: {e}")))?
            .0;
        let tex_lint = TexLint::default();
        let cap = if max_threads == 0 { 4 } else { max_threads };
        let threads = if total < 64 {
            1
        } else {
            std::thread::available_parallelism()
                .map_or(1, |n| n.get())
                .min(cap)
                .min(total)
        };
        let (shared_derived, shared_space) = if compact_links == 2 && !check_scan && threads > 1 {
            if let Some(ref ct) = self.cell_table {
                let ct_ptr = Arc::as_ptr(ct) as usize;
                let d_bits: Arc<Vec<AtomicU64>> = Arc::new(
                    (0..ct.cells.len().div_ceil(64))
                        .map(|_| AtomicU64::new(0))
                        .collect(),
                );
                let s_bits: Arc<Vec<AtomicU64>> = Arc::new(
                    (0..ct.spaces.len().div_ceil(64))
                        .map(|_| AtomicU64::new(0))
                        .collect(),
                );
                (
                    Some((ct_ptr, self.cell_root, d_bits)),
                    Some((ct_ptr, self.cell_root, s_bits)),
                )
            } else {
                (None, None)
            }
        } else {
            (None, None)
        };

        let render_idx = |i: usize| -> Result<(Written, Vec<(String, String)>), RenderError> {
            let t = &self.theorems[i];
            let slashes = t.page_path.bytes().filter(|&b| b == b'/').count();
            let nav_arc: Option<Arc<VouchedNav>> = if slashes == 1
                && t.page_path.starts_with("theorems/")
                && first_path.starts_with("theorems/")
                && first_root == "../"
            {
                None
            } else {
                let r = "../".repeat(slashes);
                Some(
                    nav_cache
                        .get_or_render_arc(&env, &site_val, &r, &t.page_path)
                        .map_err(|e| RenderError::Site(format!("{}: {e}", t.page_path)))?
                        .0,
                )
            };
            let nav_ref: &VouchedNav = nav_arc.as_deref().unwrap_or(&default_nav);
            let dir = can_dedup_dir(&t.page_path, compact_links, check_scan)
                .then(|| page_dir(&t.page_path));
            let (sd, ss) = if dir == Some("theorems") {
                (shared_derived.clone(), shared_space.clone())
            } else {
                (None, None)
            };
            with_dir_dedup_shared(dir, sd, ss, || {
                let (buf, buf_start, mut regions, excluded) = self.render_one(t, nav_ref, &tex_lint, host)?;
                let w = write_and_scan_in_dir_fd(
                    &dir_fds,
                    out,
                    &t.page_path,
                    &buf[buf_start..],
                    resources,
                    host,
                    &mut regions,
                    check_scan,
                )?;
                recycle(buf);
                Ok((w, excluded))
            })
        };

        if threads <= 1 {
            let mut out_written = Vec::with_capacity(total);
            let mut out_excluded = Vec::new();
            for i in 0..total {
                let (w, ex) = render_idx(i)?;
                out_written.push(w);
                for pair in ex {
                    if !out_excluded.contains(&pair) {
                        out_excluded.push(pair);
                    }
                }
            }
            return Ok((out_written, out_excluded));
        }

        // Schedule heaviest theorems first (LPT) by exact derived-cell + example + body weight.
        let mut order: Vec<usize> = (0..total).collect();
        order.sort_unstable_by_key(|&i| {
            let t = &self.theorems[i];
            let derived_n = match (t.derived_thm_idx, &self.cell_table) {
                (Some(idx), Some(ct)) => ct.derived.get(idx as usize).map_or(0, Vec::len),
                _ => 0,
            };
            let example_n: usize = match (t.example_thm_idx, &self.example_table) {
                (Some(idx), Some(et)) => et
                    .studies
                    .iter()
                    .map(|st| st.by_theorem.get(&idx).map_or(0, Vec::len))
                    .sum(),
                _ => 0,
            };
            let weight = derived_n * 320 + example_n * 120 + t.body.len() + t.cited.len() * 64;
            std::cmp::Reverse(weight)
        });
        let order_ref = &order;
        let next = AtomicUsize::new(0);
        let error: Mutex<Option<RenderError>> = Mutex::new(None);
        let parts: Vec<Vec<(usize, Written, Vec<(String, String)>)>> = std::thread::scope(|s| {
            let handles: Vec<_> = (0..threads)
                .map(|_| {
                    s.spawn(|| {
                        let mut local = Vec::new();
                        loop {
                            if error.lock().unwrap().is_some() {
                                return local;
                            }
                            let cur = next.load(Ordering::Relaxed);
                            let chunk = if cur < 64 { 1usize } else { 16usize };
                            let start = next.fetch_add(chunk, Ordering::Relaxed);
                            if start >= total {
                                return local;
                            }
                            let end = (start + chunk).min(total);
                            for pos in start..end {
                                let i = order_ref[pos];
                                match render_idx(i) {
                                    Ok((w, ex)) => local.push((i, w, ex)),
                                    Err(e) => {
                                        error.lock().unwrap().get_or_insert(e);
                                        return local;
                                    }
                                }
                            }
                        }
                    })
                })
                .collect();
            handles
                .into_iter()
                .map(|h| h.join().expect("theorem worker does not panic"))
                .collect()
        });

        if let Some(e) = error.into_inner().unwrap() {
            return Err(e);
        }
        let mut results: Vec<(usize, Written, Vec<(String, String)>)> = Vec::with_capacity(total);
        for chunk in parts {
            results.extend(chunk);
        }
        results.sort_unstable_by_key(|(i, _, _)| *i);
        let mut out_written = Vec::with_capacity(results.len());
        let mut out_excluded = Vec::new();
        for (_, w, ex) in results {
            out_written.push(w);
            for pair in ex {
                if !out_excluded.contains(&pair) {
                    out_excluded.push(pair);
                }
            }
        }
        Ok((out_written, out_excluded))
    }
}
