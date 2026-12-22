//! Native parallel renderer for standalone space pages (`space.html`, `sp.family is None`).
//!
//! Mirrors `theorem.rs` (`TheoremSite`): takes typed Rust space records directly from Python
//! without constructing per-space Python view dicts or MiniJinja `Value` maps, renders space,
//! result, and value Markdown bodies (with math, heading shifts, and relative links) in parallel
//! across threads, writes `CellTable` (`Rows`, `Facts`, `Proofs`) and `ExampleTable` (`Own`)
//! sections directly, writes and scans each page, and returns excluded links in deterministic
//! page order.

use std::fmt::Write as _;
use std::path::Path;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::{Arc, Mutex};

use rustc_hash::{FxHashMap, FxHashSet};
use serde::Deserialize;
use tbe_kernels::htmlscan::{vouch_block, Region, VouchedBlock};

use crate::cells::{self, Spec as CellSpec};
use crate::direct::{
    assemble_page, clear_skip_math, mark_direct_has_math, push_skip_math, take_body_buffer,
    vouch_safe_html, write_base_footer, write_escaped,
};
use crate::engine::{
    can_dedup_dir, ensure_parent_dirs_fds, has_math as html_has_math, page_dir, recycle,
    with_active_dedup, with_dir_dedup, write_and_scan_in_dir_fd, MathJax, NavCache, VouchedNav,
    Written,
};
use crate::examples::{self, List as ExampleList};
use crate::mathtext::TexLint;
use crate::pages::MathJaxData;
use crate::theorem::render_content_body;
use crate::{Host, RenderError};

/// Small JSON header for `SpaceSite`.
#[derive(Deserialize)]
pub struct SpaceHead {
    pub site: serde_json::Value,
    pub mathjax: MathJaxData,
    pub legend_html: String,
    pub default_cardinal_tail: String,
    pub axioms: FxHashMap<String, String>,
    #[serde(default)]
    pub content_url: FxHashMap<String, Option<String>>,
    pub valid_tex: Vec<String>,
}

pub struct SpaceCardinals {
    pub raw: bool,
    pub row_ids: Vec<u32>,
    /// `None` uses `SpaceSite::default_cardinal_tail`.
    pub tail: Option<String>,
}

pub struct SpaceResult {
    pub anchor: String,
    pub name_html: String,
    pub status_html: String,
    pub axioms: Vec<String>,
    pub see_lean_html: Option<String>,
    pub body: String,
    pub path: String,
    pub body_name: String,
    pub base_rel: String,
    pub used_in_html: String,
    pub references_html: String,
}

pub enum SpaceHow {
    None,
    /// Asserted non-family non-case value: `"      <p class=\"how\">Proved directly for this space.{lean}</p>\n"`.
    Direct { lean_href: Option<String> },
    /// Pre-rendered HTML for independent/case values (~145 total across the site).
    Custom(String),
}

pub struct SpaceValueBody {
    pub body: String,
    pub path: String,
    pub body_name: String,
    pub base_rel: String,
    pub refs_html: String,
}

pub struct SpaceOwnEntry {
    pub place: u32,
    pub how: SpaceHow,
    pub value_body: Option<SpaceValueBody>,
}

pub struct SpaceUseExample {
    pub part_html: String,
    pub count: usize,
    pub slice_html: String,
    pub study_idx: u32,
    pub examples: Vec<u32>,
}

pub struct SpaceUses {
    pub slices: Vec<String>,
    pub built: Vec<String>,
    pub examples: Vec<SpaceUseExample>,
}

pub struct SpaceRecord {
    pub id: String,
    pub page_path: String,
    pub space_idx: u32,
    pub title_text: String,
    pub name_html: String,
    pub aliases_html: Vec<String>,
    pub construction_html: Option<String>,
    pub requirements: Vec<String>,
    pub see_lean_html: Option<String>,
    pub body: String,
    pub path: String,
    pub body_name: String,
    pub base_rel: String,
    pub cardinals: Option<SpaceCardinals>,
    pub has_facts: bool,
    pub chars_html: Vec<String>,
    pub results: Vec<SpaceResult>,
    pub own: Vec<SpaceOwnEntry>,
    pub uses: Option<SpaceUses>,
    pub similar_html: Vec<String>,
    pub references_html: Vec<String>,
}

pub struct SpaceSite {
    pub site_title: String,
    pub drafts: bool,
    pub site_json: serde_json::Value,
    pub mathjax: MathJax,
    pub legend_html: String,
    pub default_cardinal_tail: String,
    pub cardinal_rows: Vec<String>,
    pub axioms: FxHashMap<String, String>,
    pub content_url: Arc<FxHashMap<String, Option<String>>>,
    pub valid_tex: FxHashSet<String>,
    pub cell_table: Arc<cells::Table>,
    pub cell_root: u8,
    pub example_table: Option<Arc<examples::Table>>,
    pub example_root: u8,
    pub spaces: Vec<SpaceRecord>,
}

pub(crate) struct PreVouched {
    html: String,
    vouched: Option<(usize, VouchedBlock)>, // (trimmed_end_len, block)
    has_math: bool,
}

impl PreVouched {
    pub(crate) fn new(html: String) -> Self {
        let trimmed = html.trim_end_matches('\n');
        let vouched = if !trimmed.is_empty() {
            vouch_block(trimmed).map(|vb| (trimmed.len(), vb))
        } else {
            None
        };
        let has_math = html_has_math(&html);
        Self { html, vouched, has_math }
    }

    #[inline]
    pub(crate) fn write_into(&self, out: &mut String, regions: &mut Vec<Region>) {
        let start = out.len();
        out.push_str(&self.html);
        if self.has_math {
            mark_direct_has_math();
        } else {
            push_skip_math(start, out.len());
        }
        if let Some((vlen, ref vb)) = self.vouched {
            let links = with_active_dedup(|dedup| match dedup {
                Some(d) => vb
                    .links
                    .iter()
                    .filter(|(h, _)| d.want_href(h))
                    .cloned()
                    .collect(),
                None => vb.links.clone(),
            });
            regions.push(Region {
                start,
                end: start + vlen,
                links,
                ids: vb.ids.clone(),
                landmarks: vb.landmarks.clone(),
                resources: Vec::new(),
                whole: true,
            });
        }
    }
}

/// Additional fields for a member space section inside a family page (`_space_body.html`).
pub struct MemberExtra {
    pub a_prefix: String,
    pub hypothesis_html: String,
    pub witness_only: bool,
    pub example_html: Option<String>,
    pub contrast: Vec<(String, String)>,
    pub siblings: bool,
}

/// Write `_space_body.html` for either a standalone space (`member = None`) or a family member
/// (`member = Some(&MemberExtra)`).
#[allow(clippy::too_many_arguments)]
pub(crate) fn write_space_body(
    out: &mut String,
    regions: &mut Vec<Region>,
    excluded: &mut Vec<(String, String)>,
    sp: &SpaceRecord,
    member: Option<&MemberExtra>,
    vouched_rows: &[PreVouched],
    vouched_legend: &PreVouched,
    vouched_tail: &PreVouched,
    axioms: &FxHashMap<String, String>,
    content_url: &FxHashMap<String, Option<String>>,
    valid_tex: &FxHashSet<String>,
    cell_table: &cells::Table,
    cell_root: u8,
    example_table: Option<&examples::Table>,
    example_root: u8,
    tex_lint: &TexLint,
    host: &dyn Host,
) -> Result<(), RenderError> {
    let root = "../";
    let is_member = member.is_some();
    let a = member.map_or("", |m| m.a_prefix.as_str());
    let h2 = if is_member { "h3" } else { "h2" };
    let h3 = if is_member { "h4" } else { "h3" };
    let body_shift = if is_member { 1 } else { 0 };
    let sub_shift = if is_member { 3 } else { 2 };

    let write_row_table = |out: &mut String, regions: &mut Vec<Region>| -> Result<(), RenderError> {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, a);
        out.push_str("row-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, a);
        out.push_str("row-h\">Properties</");
        out.push_str(h2);
        out.push_str(">\n  ");
        vouched_legend.write_into(out, regions);
        out.push_str("\n  <div class=\"table-scroll\" role=\"region\" aria-labelledby=\"");
        write_escaped(out, a);
        out.push_str("row-cap\" tabindex=\"0\">\n  <table class=\"detail\">\n    <caption id=\"");
        write_escaped(out, a);
        out.push_str("row-cap\" class=\"sr-only\">");
        out.push_str(&sp.name_html);
        out.push_str(": every property, its value, and how it is known: proved directly");
        if is_member {
            out.push_str(" or for the family");
        }
        out.push_str(
            ", or the reason it follows from other values</caption>\n    \
             <thead><tr><th scope=\"col\">Property</th><th scope=\"col\">Value</th><th scope=\"col\">How</th></tr></thead>\n    <tbody>\n",
        );
        let before = out.len();
        let wrote_math = crate::engine::with_active_dedup(|mut dedup| {
            if !is_member {
                if let Some(d) = dedup.as_deref_mut() {
                    d.in_standalone_space = true;
                }
            }
            cell_table.write_noting_dedup(
                &CellSpec::Rows { space: sp.space_idx },
                cell_root,
                out,
                regions,
                dedup,
            )
        })
        .map_err(|e| RenderError::Site(e.to_string()))?;
        if wrote_math {
            mark_direct_has_math();
        } else {
            push_skip_math(before, out.len());
        }
        out.push_str("    </tbody>\n  </table>\n  </div>\n</section>\n");
        Ok(())
    };

    // Aliases
    if !sp.aliases_html.is_empty() {
        out.push_str("<p class=\"aliases\">Also: ");
        for (i, x) in sp.aliases_html.iter().enumerate() {
            if i > 0 {
                out.push_str("; ");
            }
            out.push_str(x);
        }
        out.push_str("</p>");
    }

    // facts_dl
    if is_member || sp.construction_html.is_some() || !sp.requirements.is_empty() {
        out.push_str("<dl class=\"facts\">\n");
        if let Some(m) = member {
            out.push_str("<div><dt>Stands for every space of the family such that</dt><dd>");
            out.push_str(&m.hypothesis_html);
            if m.witness_only {
                out.push_str(" (except where a value is marked as shown for this example only)");
            }
            out.push_str("</dd></div>\n");
            if let Some(ref ex_html) = m.example_html {
                out.push_str("<div><dt>Example</dt><dd>");
                out.push_str(ex_html);
                out.push_str("</dd></div>");
            }
        }
        if let Some(ref c_html) = sp.construction_html {
            out.push_str("<div><dt>Construction</dt><dd>");
            out.push_str(c_html);
            out.push_str("</dd></div>");
        }
        if !sp.requirements.is_empty() {
            out.push_str("<div><dt>Assumes</dt><dd>");
            for (i, aid) in sp.requirements.iter().enumerate() {
                if i > 0 {
                    out.push_str(", ");
                }
                if let Some(a_html) = axioms.get(aid) {
                    out.push_str(a_html);
                } else {
                    write_escaped(out, aid);
                }
            }
            out.push_str("</dd></div>");
        }
        out.push_str("</dl>\n");
    }

    // see_lean
    if let Some(ref sl) = sp.see_lean_html {
        out.push_str("<p class=\"see-lean-line\">");
        out.push_str(sl);
        out.push_str("</p>");
    }

    // Member contrast + row_table before prose
    if let Some(m) = member {
        if !m.contrast.is_empty() {
            out.push_str("<p class=\"member-contrast\">");
            for (i, (other, pred)) in m.contrast.iter().enumerate() {
                if i > 0 {
                    out.push(' ');
                }
                out.push_str("Unlike ");
                out.push_str(other);
                out.push_str(", it ");
                out.push_str(pred);
                out.push('.');
            }
            out.push_str("</p>");
        }
        write_row_table(out, regions)?;
        out.push('\n');
    }

    // Body (rendered FIRST for exact excluded-link ordering)
    out.push('\n');
    let prose_start = out.len();
    out.push_str("<div class=\"prose\">\n");
    let (body_html, body_ex) = render_content_body(
        &sp.body,
        &sp.path,
        &sp.body_name,
        &sp.base_rel,
        root,
        body_shift,
        content_url,
        valid_tex,
        tex_lint,
        host,
    )?;
    for pair in body_ex {
        if !excluded.contains(&pair) {
            excluded.push(pair);
        }
    }
    out.push_str(&body_html);
    out.push_str("\n</div>");
    if let Some(reg) = vouch_safe_html(out, prose_start, out.len()) {
        regions.push(reg);
    }
    out.push_str("\n\n");

    // Cardinals
    if let Some(ref card) = sp.cardinals {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, a);
        out.push_str("cardinals\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, a);
        out.push_str("cardinals\">Cardinal functions</");
        out.push_str(h2);
        out.push_str(
            ">\n  <p>Cardinality counts the points. The other functions have a minimum value of ℵ₀.\n  \
             <a href=\"../cardinals/index.html\">Compare spaces</a> · \
             <a href=\"../cardinals/index.html#symbols\">Symbols</a> · \
             <a href=\"../cardinals/index.html#finite\">Finite spaces without the minimum</a></p>\n  \
             <div class=\"table-scroll\" tabindex=\"0\" role=\"region\" aria-labelledby=\"",
        );
        write_escaped(out, a);
        out.push_str(
            "cardinals\">\n  <table class=\"detail cardinal-values\">\n    \
             <thead><tr><th scope=\"col\">Function</th><th scope=\"col\">Value or bounds</th>\n",
        );
        if card.raw {
            out.push_str("<th scope=\"col\">Without the minimum");
            if is_member {
                out.push_str("<br><small>Example only</small>");
            }
            out.push_str("</th>");
        }
        out.push_str("      <th scope=\"col\">Justification</th></tr></thead>\n    <tbody>\n");
        for &rid in &card.row_ids {
            if let Some(row) = vouched_rows.get(rid as usize) {
                row.write_into(out, regions);
            }
        }
        out.push_str("    </tbody>\n  </table>\n  </div>\n");
        match &card.tail {
            Some(t) => out.push_str(t),
            None => vouched_tail.write_into(out, regions),
        }
        out.push_str("</section>");
    }

    // Facts
    if sp.has_facts {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, a);
        out.push_str("facts-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, a);
        out.push_str("facts-h\">Facts</");
        out.push_str(h2);
        out.push_str(">\n  <ul class=\"facts-list\">\n");
        let before = out.len();
        let wrote_math = crate::engine::with_active_dedup(|mut dedup| {
            if !is_member {
                if let Some(d) = dedup.as_deref_mut() {
                    d.in_standalone_space = true;
                }
            }
            cell_table.write_noting_dedup(
                &CellSpec::Facts { space: sp.space_idx },
                cell_root,
                out,
                regions,
                dedup,
            )
        })
        .map_err(|e| RenderError::Site(e.to_string()))?;
        if wrote_math {
            mark_direct_has_math();
        } else {
            push_skip_math(before, out.len());
        }
        out.push_str("  </ul>\n</section>\n");
    }
    out.push('\n');

    // Characterisations
    if !sp.chars_html.is_empty() {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, a);
        out.push_str("characterisations-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, a);
        out.push_str("characterisations-h\">Characterisations</");
        out.push_str(h2);
        out.push_str(">\n  <ul>");
        for x in &sp.chars_html {
            out.push_str("<li>");
            out.push_str(x);
            out.push_str("</li>");
        }
        out.push_str("</ul>\n</section>\n");
    }
    out.push('\n');

    // Results (rendered SECOND for exact excluded-link ordering)
    if !sp.results.is_empty() {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, a);
        out.push_str("results-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, a);
        out.push_str("results-h\">Results</");
        out.push_str(h2);
        out.push_str(">\n");
        for r in &sp.results {
            out.push_str("  <section class=\"result-detail\" id=\"");
            write_escaped(out, &r.anchor);
            out.push_str("\" aria-labelledby=\"");
            write_escaped(out, &r.anchor);
            out.push_str("-h\">\n    <");
            out.push_str(h3);
            out.push_str(" id=\"");
            write_escaped(out, &r.anchor);
            out.push_str("-h\">");
            out.push_str(&r.name_html);
            out.push(' ');
            out.push_str(&r.status_html);
            out.push_str("</");
            out.push_str(h3);
            out.push_str(">\n");
            if !r.axioms.is_empty() {
                out.push_str("<p class=\"how\">Assumes ");
                for (i, aid) in r.axioms.iter().enumerate() {
                    if i > 0 {
                        out.push_str(" and ");
                    }
                    if let Some(a_html) = axioms.get(aid) {
                        out.push_str(a_html);
                    } else {
                        write_escaped(out, aid);
                    }
                }
                out.push_str(".</p>");
            }
            if let Some(ref sl) = r.see_lean_html {
                out.push_str("<p class=\"how\">");
                out.push_str(sl);
                out.push_str("</p>");
            }
            out.push_str("    <div class=\"prose\">");
            let (r_body, r_ex) = render_content_body(
                &r.body,
                &r.path,
                &r.body_name,
                &r.base_rel,
                root,
                sub_shift,
                content_url,
                valid_tex,
                tex_lint,
                host,
            )?;
            for pair in r_ex {
                if !excluded.contains(&pair) {
                    excluded.push(pair);
                }
            }
            out.push_str(&r_body);
            out.push_str("</div>\n    ");
            out.push_str(&r.used_in_html);
            out.push_str("\n    ");
            out.push_str(&r.references_html);
            out.push_str("\n  </section>\n");
        }
        out.push_str("</section>\n");
    }
    out.push('\n');

    // Standalone row_table
    if !is_member {
        write_row_table(out, regions)?;
        out.push('\n');
    } else {
        out.push('\n');
    }

    // Proofs (rendered THIRD for exact excluded-link ordering)
    out.push_str("<section aria-labelledby=\"");
    write_escaped(out, a);
    out.push_str("details-h\">\n  <");
    out.push_str(h2);
    out.push_str(" id=\"");
    write_escaped(out, a);
    out.push_str("details-h\">Proofs</");
    out.push_str(h2);
    out.push_str(">\n");
    {
        let mut own_rendered: Vec<(u32, Option<String>, Option<String>)> =
            Vec::with_capacity(sp.own.len());
        for entry in &sp.own {
            let how = match &entry.how {
                SpaceHow::None => None,
                SpaceHow::Direct { lean_href: None } => {
                    Some("      <p class=\"how\">Proved directly for this space.</p>\n".to_string())
                }
                SpaceHow::Direct { lean_href: Some(href) } => {
                    let mut s = String::with_capacity(110 + href.len());
                    s.push_str(
                        "      <p class=\"how\">Proved directly for this space. <a class=\"see-lean\" href=\"",
                    );
                    write_escaped(&mut s, href);
                    s.push_str("\">See it in Lean</a></p>\n");
                    Some(s)
                }
                SpaceHow::Custom(s) => Some(s.clone()),
            };
            let body = match &entry.value_body {
                None => None,
                Some(vb) => {
                    let (rendered, v_ex) = render_content_body(
                        &vb.body,
                        &vb.path,
                        &vb.body_name,
                        &vb.base_rel,
                        root,
                        sub_shift,
                        content_url,
                        valid_tex,
                        tex_lint,
                        host,
                    )?;
                    for pair in v_ex {
                        if !excluded.contains(&pair) {
                            excluded.push(pair);
                        }
                    }
                    let mut s = String::with_capacity(rendered.len() + vb.refs_html.len() + 36);
                    s.push_str("      <div class=\"prose\">");
                    s.push_str(&rendered);
                    s.push_str("</div>\n      ");
                    s.push_str(&vb.refs_html);
                    s.push('\n');
                    Some(s)
                }
            };
            if how.is_some() || body.is_some() {
                own_rendered.push((entry.place, how, body));
            }
        }
        let before = out.len();
        let wrote_math = crate::engine::with_active_dedup(|dedup| {
            cell_table.write_noting_dedup(
                &CellSpec::Proofs {
                    space: sp.space_idx,
                    own: own_rendered,
                },
                cell_root,
                out,
                regions,
                dedup,
            )
        })
        .map_err(|e| RenderError::Site(e.to_string()))?;
        if wrote_math {
            mark_direct_has_math();
        } else {
            push_skip_math(before, out.len());
        }
    }
    out.push_str("</section>\n\n");

    // Uses
    if let Some(ref u) = sp.uses {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, a);
        out.push_str("uses-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, a);
        out.push_str("uses-h\">Where it is used</");
        out.push_str(h2);
        out.push_str(">\n");
        if !u.slices.is_empty() {
            out.push_str("<p>One of the basic examples in ");
            let n = u.slices.len();
            for (i, x) in u.slices.iter().enumerate() {
                if i > 0 {
                    out.push_str(if i + 1 == n { ", and " } else { ", " });
                }
                out.push_str(x);
            }
            out.push_str(", from which the examples for the other combinations are built.</p>");
        }
        if !u.built.is_empty() {
            out.push_str("<p>Spaces built from it: ");
            for (i, x) in u.built.iter().enumerate() {
                if i > 0 {
                    out.push_str(", ");
                }
                out.push_str(x);
            }
            out.push_str(".</p>");
        }
        if let Some(et) = example_table {
            for ex in &u.examples {
                out.push_str("  <p>A ");
                out.push_str(&ex.part_html);
                let _ = write!(out, " of the example for {} of the combinations that occur in ", ex.count);
                out.push_str(&ex.slice_html);
                let _ = write!(
                    out,
                    ":</p>\n  <details class=\"uses-list\"><summary>The {} example{}</summary>\n  <ul>",
                    ex.count,
                    if ex.count != 1 { "s" } else { "" }
                );
                let before = out.len();
                let mut runs = Vec::new();
                let wrote_math = crate::engine::with_active_dedup(|dedup| {
                    et.write_noting_dedup(
                        ex.study_idx,
                        example_root,
                        &ExampleList::Own(ex.examples.clone()),
                        out,
                        &mut runs,
                        dedup,
                    )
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
                    resources: Vec::new(),
                    whole: true,
                }));
                out.push_str("</ul>\n  </details>\n");
            }
        }
        out.push_str("</section>\n");
    }

    // Similar
    if !sp.similar_html.is_empty() {
        let sim_start = out.len();
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, a);
        out.push_str("similar-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, a);
        out.push_str("similar-h\">Spaces most like this one</");
        out.push_str(h2);
        out.push_str(">\n  <p>The spaces whose values in the table above differ from this space’s in the fewest properties");
        if member.is_some_and(|m| m.siblings) {
            out.push_str(" (the other spaces of its family are compared above)");
        }
        out.push_str(".</p>\n  <ul class=\"similar\">");
        for x in &sp.similar_html {
            out.push_str("<li>");
            out.push_str(x);
            out.push_str(".</li>");
        }
        out.push_str("</ul>\n</section>");
        if let Some(reg) = vouch_safe_html(out, sim_start, out.len()) {
            regions.push(reg);
        }
        out.push('\n');
    }

    // References
    if !sp.references_html.is_empty() {
        let refs_start = out.len();
        out.push_str("<section class=\"references\" aria-labelledby=\"");
        write_escaped(out, a);
        out.push_str("refs-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, a);
        out.push_str("refs-h\">References</");
        out.push_str(h2);
        out.push_str(">\n  <ul class=\"refs\">");
        for x in &sp.references_html {
            out.push_str("<li>");
            out.push_str(x);
            out.push_str("</li>");
        }
        out.push_str("</ul>\n</section>");
        if let Some(reg) = vouch_safe_html(out, refs_start, out.len()) {
            regions.push(reg);
        }
        out.push('\n');
    }
    Ok(())
}

impl SpaceSite {
    #[allow(clippy::too_many_arguments)]
    fn render_one(
        &self,
        sp: &SpaceRecord,
        nav: &VouchedNav,
        vouched_rows: &[PreVouched],
        vouched_legend: &PreVouched,
        vouched_tail: &PreVouched,
        tex_lint: &TexLint,
        host: &dyn Host,
    ) -> Result<(String, usize, Vec<Region>, Vec<(String, String)>), RenderError> {
        clear_skip_math();
        let root = "../";
        let (mut out, body_start) = take_body_buffer(32768, nav, &self.site_title);
        let mut regions = Vec::new();
        let mut excluded: Vec<(String, String)> = Vec::new();

        // Breadcrumb + <h1>
        out.push_str("<nav class=\"crumbs\" aria-label=\"Breadcrumb\"><a href=\"");
        out.push_str(root);
        out.push_str("index.html\">Home</a><span class=\"crumb-sep\" aria-hidden=\"true\"> › </span><a href=\"");
        out.push_str(root);
        out.push_str("spaces/index.html\">Spaces</a></nav>\n\n<h1>");
        out.push_str(&sp.name_html);
        out.push_str("</h1>\n");

        write_space_body(
            &mut out,
            &mut regions,
            &mut excluded,
            sp,
            None,
            vouched_rows,
            vouched_legend,
            vouched_tail,
            &self.axioms,
            &self.content_url,
            &self.valid_tex,
            &self.cell_table,
            self.cell_root,
            self.example_table.as_deref(),
            self.example_root,
            tex_lint,
            host,
        )?;

        write_base_footer(&mut out, &mut regions, root);
        let (html, has_math, regions) = assemble_page(
            out,
            body_start,
            regions,
            &self.site_title,
            self.drafts,
            root,
            nav,
            &self.mathjax,
            |o| write_escaped(o, &sp.title_text),
        );
        Ok((html, has_math, regions, excluded))
    }

    #[allow(clippy::too_many_arguments)]
    pub fn render(
        self,
        templates: &Path,
        out: &Path,
        resources: bool,
        host: &dyn Host,
        check_scan: bool,
        compact_links: u8,
        max_threads: usize,
    ) -> Result<(Vec<Written>, Vec<(String, String)>), RenderError> {
        let total = self.spaces.len();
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
        let dir_fds = ensure_parent_dirs_fds(out, self.spaces.iter().map(|s| s.page_path.as_str()))?;
        let first_path = &self.spaces[0].page_path;
        let nav = nav_cache
            .get_or_render_arc(&env, &site_val, "../", first_path)
            .map_err(|e| RenderError::Site(format!("{first_path}: {e}")))?
            .0;

        let vouched_rows: Vec<PreVouched> = self
            .cardinal_rows
            .iter()
            .map(|r| PreVouched::new(r.clone()))
            .collect();
        let vouched_legend = PreVouched::new(self.legend_html.clone());
        let vouched_tail = PreVouched::new(self.default_cardinal_tail.clone());
        let tex_lint = TexLint::default();

        let render_idx = |i: usize| -> Result<(Written, Vec<(String, String)>), RenderError> {
            let sp = &self.spaces[i];
            let dir = can_dedup_dir(&sp.page_path, compact_links, check_scan)
                .then(|| page_dir(&sp.page_path));
            with_dir_dedup(dir, || {
                let (buf, buf_start, mut regions, excluded) = self.render_one(
                    sp,
                    &nav,
                    &vouched_rows,
                    &vouched_legend,
                    &vouched_tail,
                    &tex_lint,
                    host,
                )?;
                let w = write_and_scan_in_dir_fd(
                    &dir_fds,
                    out,
                    &sp.page_path,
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

        let cap = if max_threads == 0 { 4 } else { max_threads };
        let threads = if total < 64 {
            1
        } else {
            std::thread::available_parallelism()
                .map_or(1, |n| n.get())
                .min(cap)
                .min(total)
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

        let next = AtomicUsize::new(0);
        let error: Mutex<Option<RenderError>> = Mutex::new(None);
        let parts: Vec<Vec<(usize, Written, Vec<(String, String)>)>> = std::thread::scope(|s| {
            let handles: Vec<_> = (0..threads)
                .map(|_| {
                    s.spawn(|| {
                        let mut local = Vec::new();
                        let chunk = 16usize;
                        loop {
                            if error.lock().unwrap().is_some() {
                                return local;
                            }
                            let start = next.fetch_add(chunk, Ordering::Relaxed);
                            if start >= total {
                                return local;
                            }
                            let end = (start + chunk).min(total);
                            for i in start..end {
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
                .map(|h| h.join().expect("space worker does not panic"))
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
