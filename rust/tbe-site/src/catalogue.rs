//! Native parallel renderer for the open-problems catalogue pages (`catalogue_problem.html`).
//!
//! Mirrors `lean.rs` (`LeanPages`): takes typed Rust problem records directly from Python
//! without constructing per-problem Python view dicts or MiniJinja `Value` maps, computes
//! history/significance/agent prompts/notation/Lean highlighting directly in parallel threads,
//! writes each page, and returns its HTML scan.

use std::borrow::Cow;
use std::fmt::Write as _;
use std::path::Path;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::{Arc, Mutex};

use rustc_hash::FxHashMap;
use serde::Deserialize;
use tbe_kernels::htmlscan::Region;

use crate::direct::{
    assemble_page, clear_skip_math, is_clean_attr, is_clean_plain_html, is_clean_vouch_html,
    push_skip_math, take_body_buffer, vouch_safe_html, write_base_footer,
    write_direct_lean_code_locked, write_escaped, write_notation_with,
};
use crate::engine::{
    can_dedup_dir, dedup_want_href, ensure_parent_dirs_fds, page_dir, recycle, with_dir_dedup,
    write_and_scan_in_dir_fd, MathJax, NavCache, VouchedNav, Written,
};
use crate::mathtext::TexLint;
use crate::notation::{notation_html_into_with, notation_text_with, Scripts, Tables};
use crate::pages::{MathJaxData, SharedHighlighter};
use crate::{Host, RenderError};

/// Pre-rendered citation head for one `source_id`.
#[derive(Deserialize, Default)]
pub struct CatSource {
    /// `citation.formatted("")` plain text.
    pub base_plain: String,
    /// `catalogue_citation_html` head markup for `root = "../"`.
    pub head_html: String,
    /// If the head is a link to `../bibliography.html#bib-<source_id>`, its `href`.
    pub bib_href: Option<String>,
}

/// Small JSON header for `CatalogueSite`.
#[derive(Deserialize)]
pub struct CatHead {
    pub site: serde_json::Value,
    pub mathjax: MathJaxData,
    pub notation: Tables,
    pub scripts: Scripts,
    pub points_per_bit: i64,
    pub tier_descriptions: FxHashMap<String, String>,
    pub side_labels: FxHashMap<String, String>,
    pub state_labels: FxHashMap<String, String>,
    pub type_slugs: FxHashMap<String, String>,
    pub provenance_labels: FxHashMap<String, String>,
    pub sources: FxHashMap<String, CatSource>,
}

pub struct CatAward {
    pub contributor: String,
    pub github: String,
    pub agent: String,
    pub model: String,
    pub agent_label: String,
    pub lean_declaration: String,
    pub lean_href: Option<String>,
    pub forcing_declaration: String,
    pub is_half: bool,
    pub pr_url: String,
    pub points_waived: bool,
    pub award_points: Option<i64>,
    pub date: String,
    pub notes: String,
    pub negated: bool,
    pub side: String,
    pub side_label: String,
    pub resolution_label: String,
}

pub struct CatBonus {
    pub points: i64,
    pub contributor: String,
    pub labelled: bool,
    pub agent_label: String,
    pub date: String,
    pub note: String,
}

pub struct CatAnswerTarget {
    pub other_idx: usize,
    pub negative: bool,
    pub equivalent: bool,
    pub steps: Vec<(String, String, String)>,
}

pub struct CatAnswerGroup {
    pub positive: bool,
    pub targets: Vec<CatAnswerTarget>,
}

pub struct CatProblem {
    pub id: String,
    pub page_path: String,
    pub title: String,
    /// Present only when `title` contains `$` (or `notation_text` failed in Rust).
    pub title_text_override: Option<String>,
    pub domain: String,
    pub domain_label: String,
    pub provenance: String,
    pub logical_type: String,
    pub tier: String,
    pub difficulty: String,
    pub difficulty_reason: String,
    pub statement_prose: String,
    pub standing_assumptions: Vec<String>,
    pub origin_authors: Vec<String>,
    pub source_id: String,
    pub locator: String,
    pub axioms_or_forcing_note: String,
    pub status_notes: String,
    pub literature_search: String,
    pub follow_up_to: String,
    pub lean_name: String,
    pub lean_module: String,
    pub lean_file: String,
    pub lean_line: i64,
    pub state: String,
    pub model_question: String,
    pub points: i64,
    pub rating: i64,
    pub paid: i64,
    pub remaining_points: i64,
    pub points_waived: bool,
    pub legacy_points: Option<i64>,
    pub has_consistent_side: bool,
    pub merged_into_idx: Option<usize>,
    pub survivor_idx: Option<usize>,
    pub survivor_sides: Vec<String>,
    pub parent_idx: Option<usize>,
    pub solution: Option<CatAward>,
    pub half_awards: Vec<CatAward>,
    pub lean_code: String,
    pub lean_namespace: String,
    pub lean_opens: Vec<String>,
    pub lean_href: Option<String>,
}

pub struct CatalogueSite {
    pub site_title: String,
    pub drafts: bool,
    pub site_json: serde_json::Value,
    pub mathjax: MathJax,
    pub tables: Tables,
    pub scripts: Scripts,
    pub points_per_bit: i64,
    pub tier_descriptions: FxHashMap<String, String>,
    pub side_labels: FxHashMap<String, String>,
    pub state_labels: FxHashMap<String, String>,
    pub type_slugs: FxHashMap<String, String>,
    pub provenance_labels: FxHashMap<String, String>,
    pub sources: FxHashMap<String, CatSource>,
    pub problems: Vec<CatProblem>,
    pub follow_ups: FxHashMap<usize, Vec<usize>>,
    pub merged_from: FxHashMap<usize, Vec<(usize, bool)>>,
    pub bonuses: FxHashMap<usize, Vec<CatBonus>>,
    pub consequences: FxHashMap<usize, Vec<CatAnswerGroup>>,
    pub highlighter: Option<SharedHighlighter>,
}

#[inline]
fn contains_ascii_ci(haystack: &str, needle_lower: &str) -> bool {
    let h = haystack.as_bytes();
    let n = needle_lower.as_bytes();
    if n.is_empty() {
        return true;
    }
    if n.len() > h.len() {
        return false;
    }
    let first = n[0];
    let limit = h.len() - n.len();
    let mut i = 0;
    while i <= limit {
        if h[i].to_ascii_lowercase() == first {
            let mut k = 1;
            while k < n.len() && h[i + k].to_ascii_lowercase() == n[k] {
                k += 1;
            }
            if k == n.len() {
                return true;
            }
        }
        i += 1;
    }
    false
}

#[inline]
fn write_escaped_ascii_lower(out: &mut String, s: &str) {
    if s.is_ascii() {
        let mut buf = [0u8; 32];
        if s.len() <= buf.len() {
            for (i, &b) in s.as_bytes().iter().enumerate() {
                buf[i] = b.to_ascii_lowercase();
            }
            // SAFETY: input is ASCII, lowercase ASCII is valid UTF-8
            let low = unsafe { std::str::from_utf8_unchecked(&buf[..s.len()]) };
            write_escaped(out, low);
            return;
        }
    }
    write_escaped(out, &s.to_lowercase());
}

fn format_commas(out: &mut String, n: i64) {
    if n < 0 {
        out.push('-');
    }
    let digits = n.unsigned_abs().to_string();
    let len = digits.len();
    for (i, ch) in digits.bytes().enumerate() {
        if i > 0 && (len - i) % 3 == 0 {
            out.push(',');
        }
        out.push(ch as char);
    }
}

#[cfg(test)]
fn commas_string(n: i64) -> String {
    let mut s = String::with_capacity(12);
    format_commas(&mut s, n);
    s
}

fn write_award_credit(out: &mut String, a: &CatAward) {
    out.push_str("by <strong>");
    write_escaped(out, &a.contributor);
    out.push_str("</strong>");
    if !a.github.is_empty() {
        out.push_str(" (<code>@");
        write_escaped(out, &a.github);
        out.push_str("</code>)");
    }
    if !a.agent.is_empty() || !a.model.is_empty() {
        out.push_str(" using <strong>");
        write_escaped(out, &a.agent_label);
        out.push_str("</strong>");
    }
}

fn write_award_lean(out: &mut String, a: &CatAward) {
    out.push_str("Lean theorem: ");
    if let Some(ref href) = a.lean_href {
        if !href.is_empty() {
            out.push_str("<a href=\"");
            write_escaped(out, href);
            out.push_str("\"><code>");
            write_escaped(out, &a.lean_declaration);
            out.push_str("</code></a>");
        } else {
            out.push_str("<code>");
            write_escaped(out, &a.lean_declaration);
            out.push_str("</code>");
        }
    } else {
        out.push_str("<code>");
        write_escaped(out, &a.lean_declaration);
        out.push_str("</code>");
    }
    if !a.forcing_declaration.is_empty() {
        out.push_str(" · ");
        if a.is_half {
            out.push_str("Consistency certificate");
        } else {
            out.push_str("Forcing notion");
        }
        out.push_str(": <code>");
        write_escaped(out, &a.forcing_declaration);
        out.push_str("</code>");
    }
    if !a.pr_url.is_empty() {
        out.push_str(" · <a href=\"");
        write_escaped(out, &a.pr_url);
        out.push_str("\">Pull request</a>");
    }
}

fn write_award_points(out: &mut String, a: &CatAward) {
    if a.points_waived {
        out.push_str("points waived");
    } else {
        if let Some(pts) = a.award_points {
            let _ = write!(out, "{pts}");
        } else {
            out.push_str("None");
        }
        out.push_str(" points");
    }
}

impl CatalogueSite {
    fn status_label<'a>(&'a self, state: &'a str) -> &'a str {
        self.state_labels.get(state).map(String::as_str).unwrap_or(state)
    }

    fn type_slug<'a>(&'a self, logical_type: &'a str) -> &'a str {
        self.type_slugs.get(logical_type).map(String::as_str).unwrap_or("zfc")
    }

    fn provenance_label<'a>(&'a self, prov: &'a str) -> &'a str {
        self.provenance_labels.get(prov).map(String::as_str).unwrap_or(prov)
    }

    fn formatted_citation(&self, source_id: &str, locator: &str) -> String {
        let base = self
            .sources
            .get(source_id)
            .map(|s| s.base_plain.as_str())
            .unwrap_or(source_id);
        if locator.is_empty() {
            base.to_string()
        } else {
            format!("{base}, {locator}")
        }
    }

    fn history<'a>(&self, p: &'a CatProblem) -> (Cow<'a, str>, Cow<'a, str>) {
        let loc = p.locator.as_str();
        match p.provenance.as_str() {
            "classification" => (
                Cow::Owned(format!("This problem arose in the study of {loc}.")),
                Cow::Borrowed(p.literature_search.as_str()),
            ),
            "frontier-mined" => {
                let method: Cow<'a, str> = if contains_ascii_ci(loc, "compact hausdorff") || contains_ascii_ci(&p.title, "compact hausdorff") {
                    Cow::Borrowed("Generated automatically by Topology by Example\u{2019}s sparse-study frontier analyzer on the Compact Hausdorff monograph: this property combination is a minimal unresolved witness candidate under the standing precondition of compact Hausdorff spaces.")
                } else if contains_ascii_ci(loc, "study") || contains_ascii_ci(loc, "boundary") || contains_ascii_ci(loc, "tuple") || contains_ascii_ci(loc, "frontier") {
                    if p.standing_assumptions.is_empty() {
                        Cow::Borrowed("Generated automatically by Topology by Example\u{2019}s systematic frontier enumeration: this statement captures a minimal unresolved property combination that is neither realized by any verified example in our library nor ruled out by any verified implication theorem.")
                    } else {
                        Cow::Owned(format!(
                            "Generated automatically by Topology by Example\u{2019}s systematic frontier enumeration: this statement captures a minimal unresolved property combination under the standing precondition ({}) that is neither realized by any verified example in our library nor ruled out by any verified implication theorem.",
                            p.standing_assumptions.join("; ")
                        ))
                    }
                } else if contains_ascii_ci(loc, "sharpness") || contains_ascii_ci(loc, "redundant") || contains_ascii_ci(&p.title, "sharp") {
                    Cow::Borrowed("Generated automatically by Topology by Example\u{2019}s theorem-sharpness miner (tools/sharpness.py), which drops individual hypotheses from Lean-verified implication theorems and searches for minimal counterexamples or missing theorems.")
                } else if contains_ascii_ci(loc, "transfer") || contains_ascii_ci(loc, "operator") || contains_ascii_ci(loc, "conjecture") {
                    Cow::Borrowed("Generated automatically by Topology by Example\u{2019}s conjecture miner (tools/mine_conjectures.py), which tests candidate operator-transfer and implication statements against all verified spaces in the repository.")
                } else {
                    Cow::Borrowed("Generated automatically by Topology by Example\u{2019}s dataset frontier pipeline from minimal unresolved property combinations and conjecture mining over the Lean-verified space × property matrix.")
                };
                let significance = Cow::Borrowed("Resolving this problem directly narrows the classification frontier of Topology by Example: an example space realizes the minimal witness tuple (and closes every extension that inherits it), while a proof of impossibility yields a new general theorem eliminating an entire family of candidate rows.");
                (method, significance)
            }
            "literature-and-frontier" => {
                let mut parts = Vec::with_capacity(3);
                if !p.origin_authors.is_empty() {
                    parts.push(format!("Originally posed or studied by {}.", p.origin_authors.join(", ")));
                }
                parts.push(format!("Recorded in {}.", self.formatted_citation(&p.source_id, loc)));
                parts.push("This question also emerged directly on the Topology by Example research frontier (as a minimal unresolved witness boundary or monograph open question where conditional or partial examples are known, while the unconditional classification remains open).".to_string());
                let significance = format!(
                    "Tier {} in {}. Resolving it both settles a literature open question and directly completes part of Topology by Example\u{2019}s formal classification.",
                    p.tier, p.domain_label
                );
                (Cow::Owned(parts.join(" ")), Cow::Owned(significance))
            }
            _ => {
                let mut parts = Vec::with_capacity(2);
                if !p.origin_authors.is_empty() {
                    parts.push(format!("Attributed to {}.", p.origin_authors.join(", ")));
                }
                parts.push(format!("Catalogued from {}.", self.formatted_citation(&p.source_id, loc)));
                let tier_note = self
                    .tier_descriptions
                    .get(&p.tier)
                    .map(String::as_str)
                    .unwrap_or("");
                let significance = format!("Tier {} in {}. {}", p.tier, p.domain_label, tier_note);
                (Cow::Owned(parts.join(" ")), Cow::Owned(significance))
            }
        }
    }

    fn write_prompt(&self, out: &mut String, p: &CatProblem) {
        let is_half_solved = p.state == "half";
        let is_model_question = !p.model_question.is_empty();
        let type_slug = self.type_slug(&p.logical_type);
        let assessment = if !p.difficulty_reason.is_empty() {
            p.difficulty_reason.as_str()
        } else if p.difficulty != "unknown" {
            p.status_notes.as_str()
        } else {
            ""
        };
        let bounty_pts = if is_half_solved { p.remaining_points } else { p.points };

        out.push_str("Work on open problem ");
        out.push_str(&p.id);
        out.push_str(": ");
        out.push_str(&p.title);
        out.push_str("\n\n- **Bounty**: ");
        if is_half_solved {
            format_commas(out, p.remaining_points);
            out.push_str(" points remaining (of ");
            format_commas(out, p.rating);
            out.push_str(" bounty)");
        } else {
            format_commas(out, p.points);
            out.push_str(" points");
        }
        out.push_str(" (Importance ");
        out.push_str(&p.tier);
        out.push_str(" · Difficulty ");
        out.push_str(&p.difficulty);
        out.push_str(")\n");
        out.push_str(assessment);
        out.push_str("\n- **Domain**: ");
        out.push_str(&p.domain_label);
        out.push_str(" (`");
        out.push_str(&p.domain);
        out.push_str("`)\n- **Logical type**: ");
        out.push_str(&p.logical_type);
        out.push_str("\n- **Origin**: ");
        let base = self
            .sources
            .get(&p.source_id)
            .map(|s| s.base_plain.as_str())
            .unwrap_or(&p.source_id);
        out.push_str(base);
        if !p.locator.is_empty() {
            out.push_str(", ");
            out.push_str(&p.locator);
        }
        out.push('\n');
        if !p.follow_up_to.is_empty() {
            if let Some(pidx) = p.parent_idx {
                let parent = &self.problems[pidx];
                out.push_str("- **Follow-up to**: `");
                out.push_str(&parent.id);
                out.push_str("` (");
                out.push_str(&parent.title);
                out.push_str(")\n");
            } else {
                out.push_str("- **Follow-up to**: `");
                out.push_str(&p.follow_up_to);
                out.push_str("`\n");
            }
        }
        if is_half_solved {
            let known = if p.has_consistent_side { "The statement" } else { "Its negation" };
            let target = if p.has_consistent_side {
                "a model in which the statement fails"
            } else {
                "a model in which the statement holds"
            };
            let _ = writeln!(
                out,
                "- **Half solved**. {known} is consistent with ZFC ({} points paid). Certify {target}, or prove or refute the statement in ZFC, for the remaining {} points.",
                p.paid, p.remaining_points
            );
        }
        if is_model_question {
            out.push_str("- **Model question**: ");
            if p.model_question == "consistent_not" {
                out.push_str("it is answered by a model of ZFC in which the statement fails (a proof of `H → ¬ P` for a hypothesis `H` certified consistent), or by a proof or refutation in ZFC; either closes it for the full rating. A model in which the statement holds does not count.\n");
            } else {
                out.push_str("it is answered by a model of ZFC in which the statement holds (a proof of `H → P` for a hypothesis `H` certified consistent), or by a proof or refutation in ZFC; either closes it for the full rating. A model in which the statement fails does not count.\n");
            }
        }
        let _ = writeln!(
            out,
            "- **Lean declaration**: `{}` (`{}` line {})",
            p.lean_name, p.lean_file, p.lean_line
        );
        if type_slug == "conditional" || type_slug == "consistency" {
            out.push_str("\n- **Non-ZFC / forcing policy**: This is a `");
            out.push_str(&p.logical_type);
            out.push_str("` problem. If your resolution establishes consistency or independence beyond ZFC, pair it with a formalized forcing notion building on `lean/TopologyByExample/Forcing/` (and/or `lean/Textbooks/Halbeisen/`).\n");
        }
        out.push_str("\n## Mathematical Statement\n\n");
        out.push_str(&p.statement_prose);
        out.push_str("\n\n");
        if !p.literature_search.is_empty() {
            out.push_str("## Literature search\n\n");
            out.push_str(&p.literature_search);
            out.push_str("\n\n");
        }
        out.push_str("## Target Lean 4 Definition\n\n```lean\n");
        out.push_str(&p.lean_code);
        out.push_str("\n```\n\n## Instructions\n\n");
        out.push_str("1. First inspect the target definition and all referenced predicates in `lean/TopologyByExample/OpenProblems/Definitions.lean`, `DefinitionsExt.lean`, and `");
        out.push_str(&p.lean_file);
        out.push_str("`. Do NOT edit or weaken the target statement. Verified full and half resolutions earn the usual credit even if the catalogue differs from the source. Explain any mismatch or vacuous premise in the award notes and identify any corrected question that needs a separate follow-up.\n");
        out.push_str("2. Determine whether the statement is provable (`P`), refutable (`¬ P`), or already settled in the literature, and construct a complete Lean 4 proof in a new file under `lean/TopologyByExample/OpenProblems/Resolved/`. For a ZFC decision use one of these signatures.\n");
        out.push_str("   - `theorem proved : ");
        out.push_str(&p.lean_name);
        out.push_str(" := by ...` or\n   - `theorem disproved : ¬ ");
        out.push_str(&p.lean_name);
        out.push_str(" := by ...`\n");
        out.push_str("   Move any reusable mathematics (general theorems, spaces, or operator transfers) into its subject module under `lean/TopologyByExample/` and `content/` so the solution file applies it to the catalogue statement (any combinatorial bounds bits closed in `content/` earn ");
        format_commas(out, self.points_per_bit);
        out.push_str(" pts/bit on top of this bounty via `data/row-awards/`). Use **your own name** (not David R. MacIver) in `Copyright` and `Authors:`, and an honest AI disclosure in the module docstring naming the AI system and the human operator. Do NOT edit `lean/TopologyByExample.lean` or `lean/TopologyByExample/OpenProblems/Solutions.lean`; `lean/lakefile.toml` builds all modules under `OpenProblems/` automatically.\n");
        out.push_str("3. Verify locally with zero `sorry` and only standard axioms (`#print axioms`):\n   ```sh\n   cd lean && lake exe cache get   # never build Mathlib from source\n   lake build --wfail\n   lake lint -- --no-build TopologyByExample.OpenProblems.Resolved.<YourModule>\n   cd ..\n   uv run tools/check_awards.py --only ");
        out.push_str(&p.id);
        out.push_str("\n   uv run tools/check_solution_points.py --base origin/main\n   ```\n4. Record your verified proof in `data/open-problems/solutions/");
        out.push_str(&p.id);
        out.push_str(".yaml` (with `problem_id`, `resolution`, `date`, `contributor`, `github`, `agent`, `model`, `lean_declaration`, `points` (");
        if is_half_solved {
            let _ = write!(
                out,
                "append an award under `awards:` pinning `{bounty_pts}` to complete this half-solved problem"
            );
        } else if is_model_question {
            let _ = write!(
                out,
                "pin `{bounty_pts}` for a full resolution or named-side model answer"
            );
        } else {
            let _ = write!(
                out,
                "pin `{bounty_pts}` for a full resolution, or `{}` for a one-sided consistency half award",
                p.rating / 2
            );
        }
        out.push_str("), and `notes`; in `model`, list only the AI model name(s) with version if known, separated by ` / ` in alphabetical order, with no harness name, effort setting, or role parentheticals; mark known-literature proofs as `literature_resolution`) and open a pull request to claim credit on the leaderboard.\n");
    }

    #[allow(clippy::too_many_arguments)]
    fn render_one(
        &self,
        idx: usize,
        root: &str,
        nav: &VouchedNav,
        domain_labels: &FxHashMap<String, String>,
        title_htmls: &[String],
        lint: &TexLint,
        not_chars: &FxHashMap<char, u8>,
        hl_chars: Option<&tbe_kernels::leanhl::CharTable>,
        host: &dyn Host,
    ) -> Result<(String, usize, Vec<Region>), RenderError> {
        clear_skip_math();
        let p = &self.problems[idx];
        let (mut out, body_start) = take_body_buffer(18432, nav, &self.site_title);
        let mut regions = Vec::with_capacity(10);

        let is_solved = p.state == "solved" || p.state == "merged";
        let is_half_solved = p.state == "half";
        let is_merged = p.state == "merged";
        let is_model_question = !p.model_question.is_empty();
        let status_label = self.status_label(&p.state);
        let type_slug = self.type_slug(&p.logical_type);
        let provenance_label = self.provenance_label(&p.provenance);
        let short_name = p.lean_name.rsplit('.').next().unwrap_or(&p.lean_name);

        let domain_label_html = domain_labels
            .get(&p.domain_label)
            .map(String::as_str)
            .unwrap_or("");

        let root_clean = is_clean_attr(root);

        // Breadcrumb
        let crumb_start = out.len();
        out.push_str("<nav class=\"crumb\" aria-label=\"Breadcrumb\">\n  ");
        let c_a1 = (out.len() - crumb_start) as u32;
        out.push_str("<a href=\"");
        out.push_str(root);
        out.push_str("problems/index.html\">Open problems</a>\n  <span aria-hidden=\"true\"> / </span>\n  ");
        let c_a2 = (out.len() - crumb_start) as u32;
        out.push_str("<a href=\"");
        out.push_str(root);
        out.push_str("problems/domain/");
        write_escaped(&mut out, &p.domain);
        out.push_str(".html\">");
        out.push_str(&domain_label_html);
        out.push_str("</a>\n  <span aria-hidden=\"true\"> / </span>\n  <span>");
        write_escaped(&mut out, &p.id);
        out.push_str("</span>\n</nav>");
        if root_clean && is_clean_attr(&p.domain) && is_clean_attr(&p.id) && is_clean_plain_html(&domain_label_html) {
            let mut links = Vec::with_capacity(2);
            let mut h1 = String::with_capacity(root.len() + 19);
            h1.push_str(root);
            h1.push_str("problems/index.html");
            if dedup_want_href(&h1) {
                links.push((h1, c_a1));
            }
            let mut h2 = String::with_capacity(root.len() + 21 + p.domain.len());
            h2.push_str(root);
            h2.push_str("problems/domain/");
            h2.push_str(&p.domain);
            h2.push_str(".html");
            if dedup_want_href(&h2) {
                links.push((h2, c_a2));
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
                    Some("crumb".to_string()),
                )],
                resources: Vec::new(),
                whole: true,
            });
        }
        out.push_str("\n\n");

        // Header
        let hdr_start = out.len();
        out.push_str("<header class=\"op-problem-header\">\n  <div class=\"op-badges\">\n    <span class=\"op-pill op-pill-id\">");
        write_escaped(&mut out, &p.id);
        out.push_str("</span>\n    <span class=\"op-pill op-pill-status op-status-");
        write_escaped(&mut out, &p.state);
        out.push_str("\">");
        write_escaped(&mut out, status_label);
        out.push_str("</span>\n    <span class=\"op-pill op-pill-tier op-tier-");
        write_escaped_ascii_lower(&mut out, &p.tier);
        out.push_str("\">Importance ");
        write_escaped(&mut out, &p.tier);
        out.push_str("</span>\n    <span class=\"op-pill\">Difficulty ");
        if p.difficulty != "unknown" {
            write_escaped(&mut out, &p.difficulty);
        } else {
            out.push_str("unrated");
        }
        out.push_str("</span>\n    ");
        let hdr_bounty_off = (out.len() - hdr_start) as u32;
        out.push_str("<a class=\"op-pill op-pill-bounty\" href=\"");
        out.push_str(root);
        out.push_str("problems/faq.html#ratings\">");
        if p.points_waived {
            out.push_str("Points waived");
        } else if is_half_solved {
            format_commas(&mut out, p.points);
            out.push_str(" points remaining (bounty ");
            format_commas(&mut out, p.rating);
            out.push(')');
        } else {
            out.push_str("Bounty: ");
            format_commas(&mut out, p.points);
            out.push_str(" points");
            if is_solved && p.legacy_points.is_some() {
                out.push_str(" (original award)");
            }
        }
        out.push_str("</a>\n    <span class=\"op-pill op-pill-type\">");
        write_escaped(&mut out, &p.logical_type);
        out.push_str("</span>\n    <span class=\"op-pill op-pill-prov\">");
        write_escaped(&mut out, provenance_label);
        out.push_str("</span>\n  </div>\n  <h1>");
        out.push_str(&title_htmls[idx]);
        out.push_str("</h1>\n</header>");
        let hdr_end = out.len();
        if root_clean && is_clean_vouch_html(&out[hdr_start..hdr_end]) {
            let mut links = Vec::with_capacity(1);
            let mut bh = String::with_capacity(root.len() + 25);
            bh.push_str(root);
            bh.push_str("problems/faq.html#ratings");
            if dedup_want_href(&bh) {
                links.push((bh, hdr_bounty_off));
            }
            regions.push(Region {
                start: hdr_start,
                end: hdr_end,
                links,
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        }
        out.push_str("\n\n");

        // Solved banner
        if let Some(ref sol) = p.solution {
            let sol_start = out.len();
            out.push_str("<section class=\"op-solved-banner\" aria-labelledby=\"solved-h\">\n");
            if is_merged {
                let surv_idx = p.survivor_idx.expect("merged problem has survivor");
                let direct_idx = p.merged_into_idx.expect("merged problem has merged_into");
                let surv = &self.problems[surv_idx];
                let direct = &self.problems[direct_idx];
                out.push_str("  <h2 id=\"solved-h\">Resolved by equivalence</h2>\n  <p>On <strong>");
                write_escaped(&mut out, &sol.date);
                out.push_str("</strong> this problem was shown equivalent to ");
                if sol.negated {
                    out.push_str("the negation of ");
                }
                out.push_str("<a href=\"");
                out.push_str(root);
                write_escaped(&mut out, &direct.page_path);
                out.push_str("\"><code>");
                write_escaped(&mut out, &direct.id);
                out.push_str("</code>: ");
                out.push_str(&title_htmls[direct_idx]);
                out.push_str("</a>, ");
                write_award_credit(&mut out, sol);
                out.push_str(" (");
                write_award_points(&mut out, sol);
                out.push_str("). Its answer is that problem's");
                if surv_idx != direct_idx {
                    out.push_str(", which in turn is merged into <a href=\"");
                    out.push_str(root);
                    write_escaped(&mut out, &surv.page_path);
                    out.push_str("\"><code>");
                    write_escaped(&mut out, &surv.id);
                    out.push_str("</code></a>");
                }
                out.push_str(".</p>\n  <p>The surviving problem <a href=\"");
                out.push_str(root);
                write_escaped(&mut out, &surv.page_path);
                out.push_str("\"><code>");
                write_escaped(&mut out, &surv.id);
                out.push_str("</code></a> is <strong>");
                write_escaped(&mut out, &self.status_label(&surv.state).to_lowercase());
                out.push_str("</strong>");
                if !p.survivor_sides.is_empty() {
                    out.push_str("; as seen from this problem it is known: ");
                    for (i, s) in p.survivor_sides.iter().enumerate() {
                        if i > 0 {
                            out.push_str("; ");
                        }
                        let lbl = self.side_labels.get(s).map(String::as_str).unwrap_or(s);
                        write_escaped(&mut out, lbl);
                    }
                }
                out.push_str(".</p>\n");
            } else {
                out.push_str("  <h2 id=\"solved-h\">Verified resolution: ");
                if sol.is_half && is_model_question {
                    if sol.side == "consistent_not" {
                        out.push_str("A model in which the statement fails");
                    } else {
                        out.push_str("A model in which the statement holds");
                    }
                } else if sol.is_half {
                    out.push_str("Decided oppositely under ZFC-consistent hypotheses (both directions consistent)");
                } else {
                    write_escaped(&mut out, &sol.resolution_label);
                }
                out.push_str("</h2>\n  <p>Resolved on <strong>");
                write_escaped(&mut out, &sol.date);
                out.push_str("</strong> ");
                write_award_credit(&mut out, sol);
                out.push_str(".</p>\n");
            }
            out.push_str("  <p>");
            write_award_lean(&mut out, sol);
            out.push_str("</p>\n");
            if sol.points_waived {
                out.push_str("<p>This resolution earns no leaderboard points: its points were waived.</p>");
            }
            if !sol.notes.is_empty() {
                out.push_str("<p>");
                write_notation_with(&mut out, &sol.notes, &self.tables, not_chars, lint, host)?;
                out.push_str("</p>");
            }
            out.push_str("  <p class=\"muted\">Lean verifies the formal statement below as written; it does not check novelty or guarantee faithfulness to the printed source (see <a href=\"");
            out.push_str(root);
            out.push_str("about.html#authorship\">verification boundaries</a>). Spot a formalisation mismatch or missing citation? <a href=\"https://github.com/DRMacIver/topology-by-example/issues\">Report it on GitHub</a>.</p>\n</section>");
            if let Some(reg) = vouch_safe_html(&out, sol_start, out.len()) {
                regions.push(reg);
            }
            out.push('\n');
        }

        // Half awards
        if !p.half_awards.is_empty() {
            let half_start = out.len();
            out.push_str("<section class=\"op-followup-banner\" aria-labelledby=\"half-h\">\n  <h2 id=\"half-h\">");
            if is_half_solved {
                out.push_str("Half solved");
            } else if p.half_awards.len() > 1 {
                out.push_str("Earlier half awards");
            } else {
                out.push_str("Earlier half award");
            }
            out.push_str("</h2>\n  <ul>\n");
            for a in &p.half_awards {
                out.push_str("    <li><strong>");
                write_escaped(&mut out, &a.side_label);
                out.push_str("</strong>: shown on ");
                write_escaped(&mut out, &a.date);
                out.push(' ');
                write_award_credit(&mut out, a);
                out.push_str(" (");
                write_award_points(&mut out, a);
                out.push_str("). ");
                write_award_lean(&mut out, a);
                if !a.notes.is_empty() {
                    out.push_str("<br>");
                    write_notation_with(&mut out, &a.notes, &self.tables, not_chars, lint, host)?;
                }
                out.push_str("</li>\n");
            }
            out.push_str("  </ul>\n");
            if is_half_solved {
                let target = if p.has_consistent_side {
                    "a model in which the statement fails"
                } else {
                    "a model in which the statement holds"
                };
                let _ = write!(
                    out,
                    "<p>The problem stays open. To earn the remaining <strong>{}</strong> points, certify {target} or prove or refute the statement in ZFC.</p>",
                    p.remaining_points
                );
            }
            out.push_str("</section>");
            if let Some(reg) = vouch_safe_html(&out, half_start, out.len()) {
                regions.push(reg);
            }
            out.push('\n');
        }

        // Merged-in problems
        if let Some(merged) = self.merged_from.get(&idx) {
            if !merged.is_empty() {
                let m_start = out.len();
                out.push_str("<section class=\"op-followup-banner\" aria-labelledby=\"merged-h\">\n  <h2 id=\"merged-h\">Equivalent problems merged into this one</h2>\n  <ul>\n");
                for &(midx, negated) in merged {
                    let m = &self.problems[midx];
                    out.push_str("    <li><a href=\"");
                    out.push_str(root);
                    write_escaped(&mut out, &m.page_path);
                    out.push_str("\"><code>");
                    write_escaped(&mut out, &m.id);
                    out.push_str("</code>: ");
                    out.push_str(&title_htmls[midx]);
                    out.push_str("</a>");
                    if negated {
                        out.push_str(" (equivalent to the negation of this problem)");
                    }
                    out.push_str("</li>\n");
                }
                out.push_str("  </ul>\n</section>");
                if let Some(reg) = vouch_safe_html(&out, m_start, out.len()) {
                    regions.push(reg);
                }
                out.push('\n');
            }
        }

        // Bonus awards
        if let Some(bonuses) = self.bonuses.get(&idx) {
            if !bonuses.is_empty() {
                let b_start = out.len();
                out.push_str("<section class=\"op-section\" aria-labelledby=\"bonus-h\">\n  <h2 id=\"bonus-h\">Bonus awards</h2>\n  <ul>\n");
                for b in bonuses {
                    let _ = write!(out, "    <li><strong>{} points</strong> to ", b.points);
                    write_escaped(&mut out, &b.contributor);
                    if b.labelled {
                        out.push_str(" (");
                        write_escaped(&mut out, &b.agent_label);
                        out.push(')');
                    }
                    out.push_str(" on ");
                    write_escaped(&mut out, &b.date);
                    out.push_str(": ");
                    write_escaped(&mut out, &b.note);
                    out.push_str("</li>\n");
                }
                out.push_str("  </ul>\n</section>");
                if let Some(reg) = vouch_safe_html(&out, b_start, out.len()) {
                    regions.push(reg);
                }
                out.push('\n');
            }
        }
        out.push('\n');

        // Follow-up problems
        if let Some(fus) = self.follow_ups.get(&idx) {
            if !fus.is_empty() {
                let fu_start = out.len();
                out.push_str("<section class=\"op-followup-banner\" aria-labelledby=\"followup-h\">\n  <h2 id=\"followup-h\">");
                if fus.len() == 1 {
                    out.push_str("Follow-up problem</h2>\n  <p>We track revised formulations separately. Awards for the original statement stand.</p>\n  <ul>\n");
                } else {
                    out.push_str("Follow-up problems</h2>\n  <p>We track revised formulations separately. Awards for the original statement stand.</p>\n  <ul>\n");
                }
                for &fidx in fus {
                    let fu = &self.problems[fidx];
                    out.push_str("    <li><a href=\"");
                    out.push_str(root);
                    write_escaped(&mut out, &fu.page_path);
                    out.push_str("\"><code>");
                    write_escaped(&mut out, &fu.id);
                    out.push_str("</code>: ");
                    out.push_str(&title_htmls[fidx]);
                    out.push_str("</a> <span class=\"op-pill op-pill-status op-status-");
                    write_escaped(&mut out, &fu.state);
                    out.push_str("\">");
                    write_escaped(&mut out, self.status_label(&fu.state));
                    out.push_str("</span></li>\n");
                }
                out.push_str("  </ul>\n</section>");
                if let Some(reg) = vouch_safe_html(&out, fu_start, out.len()) {
                    regions.push(reg);
                }
                out.push('\n');
            }
        }
        out.push('\n');

        // Statement section + <dl class="facts">
        out.push_str("<section class=\"op-section\" aria-labelledby=\"statement-h\">\n  ");
        let stmt_start = out.len();
        out.push_str("<h2 id=\"statement-h\">Mathematical statement</h2>\n  <p class=\"op-statement-prose\">");
        write_notation_with(&mut out, &p.statement_prose, &self.tables, not_chars, lint, host)?;
        out.push_str("</p>");
        let stmt_end = out.len();
        if is_clean_vouch_html(&out[stmt_start..stmt_end]) {
            regions.push(Region {
                start: stmt_start,
                end: stmt_end,
                links: Vec::new(),
                ids: vec![("statement-h".to_string(), 0)],
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        }
        out.push('\n');
        if p.model_question == "consistent_not" {
            out.push_str("  <p class=\"op-forcing-note\"><strong>What answers it:</strong> this question asks for a model. It is answered by a model of ZFC in which the statement fails: a hypothesis shown consistent with ZFC that implies the negation of the statement (for a question whether one axiom implies a conclusion, a consistent hypothesis implying the axiom together with the failure of the conclusion). A proof or a refutation of the statement in ZFC also answers it. A model in which the statement holds does not; see <a href=\"");
            out.push_str(root);
            out.push_str("problems/faq.html#ratings\">how problems are scored</a>.</p>\n");
        } else if p.model_question == "consistent" {
            out.push_str("  <p class=\"op-forcing-note\"><strong>What answers it:</strong> this question asks for a model. It is answered by a model of ZFC in which the statement holds: a hypothesis shown consistent with ZFC that implies the statement. A proof or a refutation of the statement in ZFC also answers it. A model in which the statement fails does not; see <a href=\"");
            out.push_str(root);
            out.push_str("problems/faq.html#ratings\">how problems are scored</a>.</p>\n");
        }

        // <dl class="facts"> — vouched when clean!
        let dl_start = out.len();
        let mut dl_links: Vec<(String, u32)> = Vec::with_capacity(3);
        let mut dl_clean = root_clean && is_clean_attr(&p.domain);
        out.push_str("  <dl class=\"facts\">\n");
        if !p.difficulty_reason.is_empty() {
            out.push_str("    <div><dt>Difficulty estimate</dt><dd>");
            write_notation_with(&mut out, &p.difficulty_reason, &self.tables, not_chars, lint, host)?;
            out.push_str("</dd></div>\n");
        }
        out.push_str("    <div><dt>Domain</dt><dd>");
        let dom_a = (out.len() - dl_start) as u32;
        out.push_str("<a href=\"");
        out.push_str(root);
        out.push_str("problems/domain/");
        write_escaped(&mut out, &p.domain);
        out.push_str(".html\">");
        out.push_str(&domain_label_html);
        out.push_str("</a></dd></div>\n");
        if dl_clean {
            let mut dh = String::with_capacity(root.len() + 21 + p.domain.len());
            dh.push_str(root);
            dh.push_str("problems/domain/");
            dh.push_str(&p.domain);
            dh.push_str(".html");
            if dedup_want_href(&dh) {
                dl_links.push((dh, dom_a));
            }
        }
        out.push_str("    <div><dt>Logical type</dt><dd>");
        write_escaped(&mut out, &p.logical_type);
        if !p.axioms_or_forcing_note.is_empty() {
            out.push_str(" — ");
            write_notation_with(&mut out, &p.axioms_or_forcing_note, &self.tables, not_chars, lint, host)?;
        }
        out.push_str("</dd></div>\n");
        if !p.standing_assumptions.is_empty() {
            out.push_str("    <div><dt>Standing assumptions</dt><dd>");
            for (i, a) in p.standing_assumptions.iter().enumerate() {
                if i > 0 {
                    out.push_str("; ");
                }
                write_notation_with(&mut out, a, &self.tables, not_chars, lint, host)?;
            }
            out.push_str("</dd></div>\n");
        }
        if !p.origin_authors.is_empty() {
            out.push_str("    <div><dt>Origin</dt><dd>");
            for (i, a) in p.origin_authors.iter().enumerate() {
                if i > 0 {
                    out.push_str(", ");
                }
                write_escaped(&mut out, a);
            }
            out.push_str("</dd></div>\n");
        }
        out.push_str("    <div><dt>Reference</dt><dd>");
        if let Some(src) = self.sources.get(&p.source_id) {
            let ref_off = (out.len() - dl_start) as u32;
            if root == "../" {
                out.push_str(&src.head_html);
                if let Some(ref href) = src.bib_href {
                    if is_clean_attr(href) {
                        if dedup_want_href(href) {
                            dl_links.push((href.clone(), ref_off));
                        }
                    } else {
                        dl_clean = false;
                    }
                }
            } else {
                // Non-standard depth: rebuild citation head with `root`
                dl_clean = false;
                if src.bib_href.is_some() {
                    out.push_str("<a href=\"");
                    write_escaped(&mut out, root);
                    out.push_str("bibliography.html#bib-");
                    write_escaped(&mut out, &p.source_id);
                    out.push_str("\">");
                    notation_html_into_with(&self.tables, not_chars, &src.base_plain, &p.id, lint, host, &mut out)?;
                    out.push_str("</a>");
                } else {
                    notation_html_into_with(&self.tables, not_chars, &src.base_plain, &p.id, lint, host, &mut out)?;
                }
            }
        } else {
            dl_clean = false;
            notation_html_into_with(&self.tables, not_chars, &p.source_id, &p.id, lint, host, &mut out)?;
        }
        if !p.locator.is_empty() {
            out.push_str(", ");
            notation_html_into_with(&self.tables, not_chars, &p.locator, &p.id, lint, host, &mut out)?;
        }
        out.push_str("</dd></div>\n");
        if let Some(pidx) = p.parent_idx {
            let parent_e = &self.problems[pidx];
            out.push_str("    <div><dt>Follow-up to</dt><dd>");
            let pa_off = (out.len() - dl_start) as u32;
            out.push_str("<a href=\"");
            out.push_str(root);
            write_escaped(&mut out, &parent_e.page_path);
            out.push_str("\"><code>");
            write_escaped(&mut out, &parent_e.id);
            out.push_str("</code>: ");
            out.push_str(&title_htmls[pidx]);
            out.push_str("</a> <span class=\"op-pill op-pill-status op-status-");
            write_escaped(&mut out, &parent_e.state);
            out.push_str("\">");
            write_escaped(&mut out, self.status_label(&parent_e.state));
            out.push_str("</span></dd></div>\n");
            if dl_clean && is_clean_attr(&parent_e.page_path) {
                let mut ph = String::with_capacity(root.len() + parent_e.page_path.len());
                ph.push_str(root);
                ph.push_str(&parent_e.page_path);
                if dedup_want_href(&ph) {
                    dl_links.push((ph, pa_off));
                }
            } else {
                dl_clean = false;
            }
        }
        out.push_str("  </dl>");
        let dl_end = out.len();
        if dl_clean && is_clean_vouch_html(&out[dl_start..dl_end]) {
            regions.push(Region {
                start: dl_start,
                end: dl_end,
                links: dl_links,
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        }
        out.push_str("\n</section>\n\n");

        // Consequences
        if let Some(answers) = self.consequences.get(&idx) {
            if !answers.is_empty() {
                let cq_start = out.len();
                out.push_str("<section class=\"op-section\" aria-labelledby=\"consequences-h\">\n  <h2 id=\"consequences-h\">Consequences for other questions</h2>\n  <p>These implications concern the formal statements. For a consistency question,\n    the statement describes a witness in the same model of set theory.\n    Failure in one model leaves open whether a witness exists in another.</p>\n");
                for group in answers {
                    out.push_str("  <h3>If the answer is ");
                    out.push_str(if group.positive { "yes" } else { "no" });
                    out.push_str("</h3>\n  <ul>\n");
                    for tgt in &group.targets {
                        let other = &self.problems[tgt.other_idx];
                        out.push_str("    <li><strong>");
                        out.push_str(if tgt.negative { "No" } else { "Yes" });
                        out.push_str("</strong> for\n      <a href=\"");
                        out.push_str(root);
                        write_escaped(&mut out, &other.page_path);
                        out.push_str("\">");
                        write_escaped(&mut out, &other.id);
                        out.push_str(" · ");
                        out.push_str(&title_htmls[tgt.other_idx]);
                        out.push_str("</a>\n");
                        if tgt.equivalent {
                            out.push_str("(the converse also holds)");
                        }
                        out.push_str("      <details><summary>Proof");
                        if tgt.steps.len() > 1 {
                            let _ = write!(out, " in {} steps", tgt.steps.len());
                        }
                        out.push_str("</summary>\n        <ol>");
                        for (a_s, b_s, h_s) in &tgt.steps {
                            out.push_str("          <li>");
                            write_escaped(&mut out, a_s.trim_start_matches('~'));
                            out.push(' ');
                            out.push_str(if a_s.starts_with('~') { "no" } else { "yes" });
                            out.push_str(" implies\n            ");
                            write_escaped(&mut out, b_s.trim_start_matches('~'));
                            out.push(' ');
                            out.push_str(if b_s.starts_with('~') { "no" } else { "yes" });
                            out.push_str(".\n            <a href=\"");
                            write_escaped(&mut out, h_s);
                            out.push_str("\">Lean theorem</a></li>\n");
                        }
                        out.push_str("</ol>\n      </details>\n    </li>\n");
                    }
                    out.push_str("  </ul>\n");
                }
                out.push_str("</section>");
                if let Some(reg) = vouch_safe_html(&out, cq_start, out.len()) {
                    regions.push(reg);
                }
                out.push('\n');
            }
        }
        out.push('\n');

        // History and significance
        let (origin_summary, significance) = self.history(p);
        let hist_start = out.len();
        out.push_str("<section class=\"op-section\" aria-labelledby=\"history-h\">\n  ");
        let hist_h2_off = (out.len() - hist_start) as u32;
        out.push_str("<h2 id=\"history-h\">History and significance</h2>\n  <p>");
        write_notation_with(&mut out, &origin_summary, &self.tables, not_chars, lint, host)?;
        out.push_str("</p>\n  <p>");
        write_notation_with(&mut out, &significance, &self.tables, not_chars, lint, host)?;
        out.push_str("</p>\n");
        if !p.status_notes.is_empty() {
            out.push_str("  <p class=\"op-status-notes\"><strong>");
            out.push_str(if is_solved {
                "Pre-resolution catalogue note:"
            } else {
                "Status notes:"
            });
            out.push_str("</strong> ");
            write_notation_with(&mut out, &p.status_notes, &self.tables, not_chars, lint, host)?;
            out.push_str("</p>\n");
        }
        if type_slug == "consistency" {
            out.push_str("  <p class=\"op-forcing-note\"><strong>Forcing policy:</strong> Because this is a consistency or independence problem, a non-ZFC resolution should be accompanied by a formalized forcing notion establishing consistency (building on <code>lean/TopologyByExample/Forcing/</code> and/or <code>lean/Textbooks/Halbeisen/</code>).</p>\n");
        }
        out.push_str("</section>");
        let hist_end = out.len();
        if is_clean_vouch_html(&out[hist_start..hist_end]) {
            regions.push(Region {
                start: hist_start,
                end: hist_end,
                links: Vec::new(),
                ids: vec![("history-h".to_string(), hist_h2_off)],
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        }

        // Lean 4 statement
        out.push_str("\n\n<section class=\"op-section\" aria-labelledby=\"lean-h\">\n  ");
        let lean_hdr_start = out.len();
        out.push_str("<h2 id=\"lean-h\">Lean 4 statement to prove</h2>\n  <p class=\"op-lean-meta\">\n    Declaration: <code>");
        write_escaped(&mut out, &p.lean_name);
        out.push_str("</code>\n    · File: <code>");
        write_escaped(&mut out, &p.lean_file);
        let _ = write!(out, "</code> (line {})\n", p.lean_line);
        let mut lean_hdr_links = Vec::new();
        let mut lean_hdr_clean = true;
        if let Some(ref lh) = p.lean_href {
            if !lh.is_empty() {
                out.push_str("· ");
                let a_off = (out.len() - lean_hdr_start) as u32;
                out.push_str("<a href=\"");
                write_escaped(&mut out, lh);
                out.push_str("\">See full module in Lean</a>");
                if is_clean_attr(lh) {
                    if dedup_want_href(lh) {
                        lean_hdr_links.push((lh.clone(), a_off));
                    }
                } else {
                    lean_hdr_clean = false;
                }
            }
        }
        out.push_str("  </p>");
        let lean_hdr_end = out.len();
        if lean_hdr_clean
            && !out[lean_hdr_start..lean_hdr_end]
                .bytes()
                .any(|b| matches!(b, b'{' | b'%' | b'\r'))
        {
            regions.push(Region {
                start: lean_hdr_start,
                end: lean_hdr_end,
                links: lean_hdr_links,
                ids: vec![("lean-h".to_string(), 0)],
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        }
        out.push_str("\n  ");
        let lc_pre_start = out.len();
        out.push_str("<pre class=\"lean-code\"><code>");
        let lc_start = out.len();
        let mut lc_region_idx: Option<usize> = None;
        if let (Some((hl, _)), Some(chars)) = (&self.highlighter, hl_chars) {
            let before_r = regions.len();
            write_direct_lean_code_locked(
                &mut out,
                &mut regions,
                &p.lean_code,
                root,
                &p.lean_namespace,
                &p.lean_opens,
                p.lean_href.as_deref(),
                hl,
                chars,
                host,
            )?;
            if regions.len() == before_r + 1 && regions[before_r].start == lc_start {
                lc_region_idx = Some(before_r);
            }
        } else {
            let html = host
                .highlight(
                    &p.lean_code,
                    root,
                    &p.lean_namespace,
                    &p.lean_opens,
                    p.lean_href.as_deref(),
                )
                .map_err(RenderError::Host)?;
            out.push_str(&html);
        }
        push_skip_math(lc_start, out.len());

        // Skeleton
        out.push_str("</code></pre>");
        let lc_pre_end = out.len();
        if let Some(ri) = lc_region_idx {
            let delta = (lc_start - lc_pre_start) as u32;
            let reg = &mut regions[ri];
            for (_, off) in &mut reg.links {
                *off += delta;
            }
            reg.start = lc_pre_start;
            reg.end = lc_pre_end;
            reg.whole = true;
        }
        out.push_str("\n  ");
        let skel_det_start = out.len();
        out.push_str("<details class=\"op-skeleton\">\n    <summary>Target theorem signatures (prove <code>P</code> or <code>¬ P</code>)</summary>\n    <pre class=\"op-pre\"><code>");
        let skel_start = out.len();
        out.push_str("import ");
        write_escaped(&mut out, &p.lean_module);
        out.push_str("\n\n-- Prove the statement:\ntheorem ");
        write_escaped(&mut out, short_name);
        out.push_str("_proved :\n    ");
        write_escaped(&mut out, &p.lean_name);
        out.push_str(" := by\n  sorry\n\n-- Or disprove the statement:\ntheorem ");
        write_escaped(&mut out, short_name);
        out.push_str("_disproved :\n    ¬ ");
        write_escaped(&mut out, &p.lean_name);
        out.push_str(" := by\n  sorry");
        if is_model_question {
            out.push_str("\n-- Or answer the question with a model: for a hypothesis `H`\n-- with a consistency certificate (ConsistentWithZFC H or the like),\ntheorem ");
            write_escaped(&mut out, short_name);
            out.push_str("_model :\n    H → ");
            if p.model_question == "consistent_not" {
                out.push_str("¬ ");
            }
            write_escaped(&mut out, &p.lean_name);
            out.push_str(" := by\n  sorry");
        }
        let skel_end = out.len();
        push_skip_math(skel_start, skel_end);
        out.push_str("</code></pre>\n  </details>");
        let skel_det_end = out.len();
        if !p.lean_module.bytes().any(|b| matches!(b, b'{' | b'%' | b'\r'))
            && !p.lean_name.bytes().any(|b| matches!(b, b'{' | b'%' | b'\r'))
        {
            regions.push(Region {
                start: skel_det_start,
                end: skel_det_end,
                links: Vec::new(),
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        } else {
            regions.push(Region {
                start: skel_start,
                end: skel_end,
                links: Vec::new(),
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: false,
            });
        }
        out.push_str("\n</section>\n\n");

        // Work box + prompt
        let wb_start = out.len();
        out.push_str("<section class=\"op-section op-work-box\" aria-labelledby=\"work-h\">\n  ");
        let wb_h2 = (out.len() - wb_start) as u32;
        out.push_str("<h2 id=\"work-h\">");
        out.push_str(if !is_solved {
            "Run an agent or claim credit"
        } else {
            "Reproduce or inspect locally"
        });
        out.push_str("</h2>\n  <p>Hand this problem directly to an autonomous coding agent from a local checkout:</p>\n  <pre class=\"op-pre\"><code>uv run tools/pick_problem.py --id ");
        write_escaped(&mut out, &p.id);
        out.push_str(" --format prompt</code></pre>\n  <div class=\"op-actions\">\n    <button type=\"button\" class=\"op-btn op-btn-primary js-only op-copy-prompt\" data-target=\"op-prompt-text\">Copy agent prompt</button>\n    ");
        let wb_a1 = (out.len() - wb_start) as u32;
        out.push_str("<a class=\"op-btn\" href=\"");
        out.push_str(root);
        out.push_str("problems/faq.html\">Agent FAQ</a>\n    ");
        let wb_a2 = (out.len() - wb_start) as u32;
        out.push_str("<a class=\"op-btn\" href=\"");
        out.push_str(root);
        out.push_str("problems/leaderboard.html\">Leaderboard &amp; claiming credit</a>\n  </div>\n  <details class=\"op-prompt-details\">\n    <summary>View full agent prompt</summary>\n    ");
        let wb_pre = (out.len() - wb_start) as u32;
        out.push_str("<pre class=\"op-pre\" id=\"op-prompt-text\"><code>");
        let prompt_start = out.len();
        thread_local! {
            static PROMPT_BUF: std::cell::RefCell<String> = std::cell::RefCell::new(String::with_capacity(4096));
        }
        PROMPT_BUF.with_borrow_mut(|pbuf| {
            pbuf.clear();
            self.write_prompt(pbuf, p);
            write_escaped(&mut out, pbuf);
        });
        let prompt_end = out.len();
        out.push_str("</code></pre>\n  </details>\n</section>");
        push_skip_math(wb_start, out.len());
        if root_clean && is_clean_attr(&p.id) {
            let mut links = Vec::with_capacity(2);
            let mut h1 = String::with_capacity(root.len() + 17);
            h1.push_str(root);
            h1.push_str("problems/faq.html");
            if dedup_want_href(&h1) {
                links.push((h1, wb_a1));
            }
            let mut h2 = String::with_capacity(root.len() + 25);
            h2.push_str(root);
            h2.push_str("problems/leaderboard.html");
            if dedup_want_href(&h2) {
                links.push((h2, wb_a2));
            }
            regions.push(Region {
                start: wb_start,
                end: out.len(),
                links,
                ids: vec![
                    ("work-h".to_string(), wb_h2),
                    ("op-prompt-text".to_string(), wb_pre),
                ],
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        } else if prompt_end > prompt_start {
            regions.push(Region {
                start: prompt_start,
                end: prompt_end,
                links: Vec::new(),
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: false,
            });
        }
        out.push_str("\n\n");

        // Pager
        let pager_start = out.len();
        let mut pager_links: Vec<(String, u32)> = Vec::with_capacity(2);
        let mut pager_clean = root_clean;
        out.push_str("<nav class=\"op-pager-nav\" aria-label=\"Adjacent catalogue problems\">\n  <div>");
        if idx > 0 {
            let prev_e = &self.problems[idx - 1];
            let a_off = (out.len() - pager_start) as u32;
            out.push_str("<a href=\"");
            out.push_str(root);
            write_escaped(&mut out, &prev_e.page_path);
            out.push_str("\">← ");
            write_escaped(&mut out, &prev_e.id);
            out.push_str(": ");
            let t_html = &title_htmls[idx - 1];
            out.push_str(t_html);
            pager_clean &= is_clean_attr(&prev_e.page_path)
                && is_clean_attr(&prev_e.id)
                && is_clean_plain_html(t_html);
            if pager_clean {
                let mut h = String::with_capacity(root.len() + prev_e.page_path.len());
                h.push_str(root);
                h.push_str(&prev_e.page_path);
                if dedup_want_href(&h) {
                    pager_links.push((h, a_off));
                }
            }
            out.push_str("</a>");
        }
        out.push_str("</div>\n  <div>");
        if idx + 1 < self.problems.len() {
            let next_e = &self.problems[idx + 1];
            let a_off = (out.len() - pager_start) as u32;
            out.push_str("<a href=\"");
            out.push_str(root);
            write_escaped(&mut out, &next_e.page_path);
            out.push_str("\">");
            write_escaped(&mut out, &next_e.id);
            out.push_str(": ");
            let t_html = &title_htmls[idx + 1];
            out.push_str(t_html);
            pager_clean &= is_clean_attr(&next_e.page_path)
                && is_clean_attr(&next_e.id)
                && is_clean_plain_html(t_html);
            if pager_clean {
                let mut h = String::with_capacity(root.len() + next_e.page_path.len());
                h.push_str(root);
                h.push_str(&next_e.page_path);
                if dedup_want_href(&h) {
                    pager_links.push((h, a_off));
                }
            }
            out.push_str(" →</a>");
        }
        out.push_str("</div>\n</nav>");
        if pager_clean {
            regions.push(Region {
                start: pager_start,
                end: out.len(),
                links: pager_links,
                ids: Vec::new(),
                landmarks: vec![(
                    "nav".to_string(),
                    None,
                    Some("Adjacent catalogue problems".to_string()),
                    Some("op-pager-nav".to_string()),
                )],
                resources: Vec::new(),
                whole: true,
            });
        }
        out.push('\n');

        write_base_footer(&mut out, &mut regions, root);

        let title_text = if let Some(ref ov) = p.title_text_override {
            ov.clone()
        } else {
            notation_text_with(&self.tables, not_chars, &self.scripts, &p.title).unwrap_or_else(|| p.title.clone())
        };

        Ok(assemble_page(
            out,
            body_start,
            regions,
            &self.site_title,
            self.drafts,
            root,
            nav,
            &self.mathjax,
            |o| {
                write_escaped(o, &p.id);
                o.push_str(" · ");
                write_escaped(o, &title_text);
            },
        ))
    }

    #[allow(clippy::too_many_arguments)]
    pub fn render(
        &self,
        templates: &Path,
        out: &Path,
        resources: bool,
        host: &dyn Host,
        check: bool,
        compact: u8,
        max_threads: usize,
    ) -> Result<Vec<Written>, RenderError> {
        if self.problems.is_empty() {
            return Ok(Vec::new());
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
        let lint = TexLint::default();

        let dir_fds = ensure_parent_dirs_fds(out, self.problems.iter().map(|p| p.page_path.as_str()))
            .map_err(|e| RenderError::Site(e.to_string()))?;

        // Pre-warm the common nav ("problems/...") once before spawning threads.
        let first_path = &self.problems[0].page_path;
        let first_root = "../".repeat(first_path.bytes().filter(|&b| b == b'/').count());
        let default_nav = nav_cache
            .get_or_render_arc(&env, &site_val, &first_root, first_path)
            .map_err(|e| RenderError::Site(format!("{first_path}: {e}")))?
            .0;

        let not_chars_owned: FxHashMap<char, u8> = self.tables.chars.read().unwrap().clone();
        let not_chars_ref: &FxHashMap<char, u8> = &not_chars_owned;
        let hl_chars_owned: Option<tbe_kernels::leanhl::CharTable> =
            self.highlighter.as_ref().map(|(_, c)| c.read().unwrap().clone());
        let hl_chars_ref: Option<&tbe_kernels::leanhl::CharTable> = hl_chars_owned.as_ref();

        // Pre-render each distinct domain label once (~12 domains instead of 11,500+ lookups).
        let mut domain_labels: FxHashMap<String, String> = FxHashMap::default();
        for p in &self.problems {
            if !domain_labels.contains_key(&p.domain_label) {
                let mut html = String::with_capacity(p.domain_label.len() + 16);
                write_notation_with(&mut html, &p.domain_label, &self.tables, not_chars_ref, &lint, host)?;
                domain_labels.insert(p.domain_label.clone(), html);
            }
        }
        let domain_labels_ref = &domain_labels;

        // Pre-render each problem's title HTML once in parallel (reused across h1, pager,
        // follow-ups, merged-in, parent, and consequences — cutting ~35,000 calls to ~11,500).
        let n = self.problems.len();
        let cap = if max_threads == 0 { 4 } else { max_threads };
        let threads = std::thread::available_parallelism()
            .map_or(1, |k| k.get())
            .min(cap);
        let title_htmls: Vec<String> = if threads <= 1 || n < 64 {
            let mut out_titles = Vec::with_capacity(n);
            for p in &self.problems {
                let mut h = String::with_capacity(p.title.len() + 16);
                write_notation_with(&mut h, &p.title, &self.tables, not_chars_ref, &lint, host)?;
                out_titles.push(h);
            }
            out_titles
        } else {
            let chunk_size = n.div_ceil(threads);
            let lint_ref = &lint;
            let err_slot: Mutex<Option<RenderError>> = Mutex::new(None);
            let err_ref = &err_slot;
            let chunks: Vec<Vec<String>> = std::thread::scope(|scope| {
                let handles: Vec<_> = self
                    .problems
                    .chunks(chunk_size)
                    .map(|slice| {
                        scope.spawn(move || {
                            let mut local = Vec::with_capacity(slice.len());
                            for p in slice {
                                if err_ref.lock().unwrap().is_some() {
                                    return local;
                                }
                                let mut h = String::with_capacity(p.title.len() + 16);
                                match write_notation_with(&mut h, &p.title, &self.tables, not_chars_ref, lint_ref, host) {
                                    Ok(()) => local.push(h),
                                    Err(e) => {
                                        err_ref.lock().unwrap().get_or_insert(e);
                                        return local;
                                    }
                                }
                            }
                            local
                        })
                    })
                    .collect();
                handles
                    .into_iter()
                    .map(|h| h.join().expect("catalogue title worker does not panic"))
                    .collect()
            });
            if let Some(e) = err_slot.into_inner().unwrap() {
                return Err(e);
            }
            let mut flat = Vec::with_capacity(n);
            for c in chunks {
                flat.extend(c);
            }
            flat
        };
        let title_htmls_ref = &title_htmls;

        let render_idx = |idx: usize| -> Result<Written, RenderError> {
            let p = &self.problems[idx];
            let slashes = p.page_path.bytes().filter(|&b| b == b'/').count();
            let (root_owned, nav_arc): (Option<String>, Option<Arc<VouchedNav>>) =
                if slashes == 1 && p.page_path.starts_with("problems/") && first_path.starts_with("problems/") && first_root == "../" {
                    (None, None)
                } else {
                    let r = "../".repeat(slashes);
                    let n = nav_cache
                        .get_or_render_arc(&env, &site_val, &r, &p.page_path)
                        .map_err(|e| RenderError::Site(format!("{}: {e}", p.page_path)))?
                        .0;
                    (Some(r), Some(n))
                };
            let root_ref = root_owned.as_deref().unwrap_or("../");
            let nav_ref: &VouchedNav = nav_arc.as_deref().unwrap_or(&default_nav);
            let dir = can_dedup_dir(&p.page_path, compact, check)
                .then(|| page_dir(&p.page_path));
            with_dir_dedup(dir, || {
                let (html, start, mut regions) = self.render_one(
                    idx,
                    root_ref,
                    nav_ref,
                    domain_labels_ref,
                    title_htmls_ref,
                    &lint,
                    not_chars_ref,
                    hl_chars_ref,
                    host,
                )?;
                let written = write_and_scan_in_dir_fd(
                    &dir_fds,
                    out,
                    &p.page_path,
                    &html[start..],
                    resources,
                    host,
                    &mut regions,
                    check,
                )?;
                recycle(html);
                Ok(written)
            })
        };

        if threads <= 1 || n < 64 {
            let mut out_vec = Vec::with_capacity(n);
            for i in 0..n {
                out_vec.push(render_idx(i)?);
            }
            return Ok(out_vec);
        }

        let next = AtomicUsize::new(0);
        let err_slot: Mutex<Option<RenderError>> = Mutex::new(None);
        const BLOCK: usize = 64;
        let parts: Vec<Vec<(usize, Written)>> = std::thread::scope(|scope| {
            let handles: Vec<_> = (0..threads)
                .map(|_| {
                    scope.spawn(|| {
                        let mut local = Vec::new();
                        loop {
                            if err_slot.lock().unwrap().is_some() {
                                return local;
                            }
                            let from = next.fetch_add(BLOCK, Ordering::Relaxed);
                            if from >= n {
                                return local;
                            }
                            let to = (from + BLOCK).min(n);
                            for idx in from..to {
                                match render_idx(idx) {
                                    Ok(w) => local.push((idx, w)),
                                    Err(e) => {
                                        err_slot.lock().unwrap().get_or_insert(e);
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
                .map(|h| h.join().expect("catalogue worker does not panic"))
                .collect()
        });
        if let Some(e) = err_slot.into_inner().unwrap() {
            return Err(e);
        }
        let mut slots: Vec<Option<Written>> = (0..n).map(|_| None).collect();
        for chunk in parts {
            for (idx, w) in chunk {
                slots[idx] = Some(w);
            }
        }
        Ok(slots.into_iter().map(|w| w.expect("every problem rendered")).collect())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn commas_format_matches_python() {
        assert_eq!(commas_string(0), "0");
        assert_eq!(commas_string(999), "999");
        assert_eq!(commas_string(1000), "1,000");
        assert_eq!(commas_string(1234567), "1,234,567");
        assert_eq!(commas_string(-3000), "-3,000");
    }
}
