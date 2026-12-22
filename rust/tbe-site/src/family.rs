//! Native parallel renderer for family pages (`family.html`).
//!
//! Renders each family page directly in Rust — header, results, comparison table,
//! family-level values, and every member space section via `space::write_space_body` —
//! writing and scanning pages in parallel while preserving exact excluded-link ordering.

use std::fmt::Write as _;
use std::path::Path;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::{Arc, Mutex};

use rustc_hash::{FxHashMap, FxHashSet};
use serde::Deserialize;
use tbe_kernels::htmlscan::Region;

use crate::cells;
use crate::direct::{
    assemble_page, clear_skip_math, take_body_buffer, vouch_safe_html, write_base_footer,
    write_escaped,
};
use crate::engine::{
    can_dedup_dir, ensure_parent_dirs_fds, page_dir, recycle, with_dir_dedup,
    write_and_scan_in_dir_fd, MathJax, NavCache, VouchedNav, Written,
};
use crate::examples;
use crate::mathtext::TexLint;
use crate::pages::MathJaxData;
use crate::space::{write_space_body, MemberExtra, PreVouched, SpaceRecord};
use crate::theorem::render_content_body;
use crate::{Host, RenderError};

/// Small JSON header for `FamilySite`.
#[derive(Deserialize)]
pub struct FamilyHead {
    pub site: serde_json::Value,
    pub mathjax: MathJaxData,
    pub legend_one_html: String,
    pub legend_many_html: String,
    pub default_cardinal_tail: String,
    pub axioms: FxHashMap<String, String>,
    #[serde(default)]
    pub content_url: FxHashMap<String, Option<String>>,
    pub valid_tex: Vec<String>,
}

pub struct FamilyResult {
    pub anchor: String,
    pub name_html: String,
    pub status_html: String,
    pub when_html: Option<String>,
    pub axioms: Vec<String>,
    pub see_lean_html: Option<String>,
    pub body: String,
    pub path: String,
    pub body_name: String,
    pub base_rel: String,
    pub used_in_html: String,
    pub references_html: String,
}

pub struct FamilyColumn {
    pub title: String,
    pub anchor: String,
    pub label_html: String,
}

pub struct FamilyValueItem {
    pub anchor: String,
    pub heading_html: String,
    pub status_html: String,
    pub restated_html: Option<String>,
    pub see_lean_html: Option<String>,
    pub body: String,
    pub path: String,
    pub body_name: String,
    pub base_rel: String,
    pub references_html: String,
}

pub struct FamilyValueGroup {
    pub heading_html: String,
    pub items: Vec<FamilyValueItem>,
}

pub struct FamilyMember {
    pub anchor: String,
    pub name_html: String,
    pub space: SpaceRecord,
    pub extra: MemberExtra,
}

pub struct FamilyRecord {
    pub id: String,
    pub page_path: String,
    pub title_text: String,
    pub name_html: String,
    pub aliases_html: Vec<String>,
    pub parameters_html: String,
    pub see_lean_html: Option<String>,
    pub body: String,
    pub path: String,
    pub body_name: String,
    pub base_rel: String,
    pub results: Vec<FamilyResult>,
    pub witness_only: bool,
    pub columns: Vec<FamilyColumn>,
    pub rows_html: String,
    pub value_count: Option<usize>,
    pub value_groups: Vec<FamilyValueGroup>,
    pub members: Vec<FamilyMember>,
    pub references_html: Vec<String>,
}

pub struct FamilySite {
    pub site_title: String,
    pub drafts: bool,
    pub site_json: serde_json::Value,
    pub mathjax: MathJax,
    pub legend_one_html: String,
    pub legend_many_html: String,
    pub default_cardinal_tail: String,
    pub cardinal_rows: Vec<String>,
    pub axioms: FxHashMap<String, String>,
    pub content_url: Arc<FxHashMap<String, Option<String>>>,
    pub valid_tex: FxHashSet<String>,
    pub cell_table: Arc<cells::Table>,
    pub cell_root: u8,
    pub example_table: Option<Arc<examples::Table>>,
    pub example_root: u8,
    pub families: Vec<FamilyRecord>,
}

impl FamilySite {
    #[allow(clippy::too_many_arguments)]
    fn render_one(
        &self,
        fam: &FamilyRecord,
        nav: &VouchedNav,
        vouched_rows: &[PreVouched],
        vouched_legend_one: &PreVouched,
        vouched_legend_many: &PreVouched,
        vouched_tail: &PreVouched,
        tex_lint: &TexLint,
        host: &dyn Host,
    ) -> Result<(String, usize, Vec<Region>, Vec<(String, String)>), RenderError> {
        clear_skip_math();
        let root = "../";
        let one = fam.members.len() == 1;
        let legend = if one { vouched_legend_one } else { vouched_legend_many };
        let (mut out, body_start) = take_body_buffer(65536, nav, &self.site_title);
        let mut regions = Vec::new();
        let mut excluded: Vec<(String, String)> = Vec::new();

        // Breadcrumb + <h1>
        out.push_str("<nav class=\"crumbs\" aria-label=\"Breadcrumb\"><a href=\"");
        out.push_str(root);
        out.push_str("index.html\">Home</a><span class=\"crumb-sep\" aria-hidden=\"true\"> › </span><a href=\"");
        out.push_str(root);
        out.push_str("spaces/index.html\">Spaces</a></nav>\n\n<h1>");
        out.push_str(&fam.name_html);
        out.push_str("</h1>\n");

        // Aliases
        if !fam.aliases_html.is_empty() {
            out.push_str("<p class=\"aliases\">Also: ");
            for (i, a) in fam.aliases_html.iter().enumerate() {
                if i > 0 {
                    out.push_str("; ");
                }
                out.push_str(a);
            }
            out.push_str("</p>");
        }

        // Facts <dl>
        out.push_str("<dl class=\"facts\">\n  <div><dt>One space for each choice of</dt><dd>");
        out.push_str(&fam.parameters_html);
        out.push_str("</dd></div>\n  <div><dt>In the grid</dt><dd>");
        for (i, m) in fam.members.iter().enumerate() {
            if i > 0 {
                out.push_str("; ");
            }
            out.push_str("<a href=\"#");
            write_escaped(&mut out, &m.anchor);
            out.push_str("\">");
            out.push_str(&m.name_html);
            out.push_str("</a>");
        }
        out.push_str("</dd></div>\n</dl>\n");

        // see_lean
        if let Some(ref sl) = fam.see_lean_html {
            out.push_str("<p class=\"see-lean-line\">");
            out.push_str(sl);
            out.push_str("</p>");
        }

        // Body (rendered FIRST for exact excluded-link ordering)
        out.push_str("\n<div class=\"prose\">\n");
        let (body_html, body_ex) = render_content_body(
            &fam.body,
            &fam.path,
            &fam.body_name,
            &fam.base_rel,
            root,
            0,
            &self.content_url,
            &self.valid_tex,
            tex_lint,
            host,
        )?;
        for pair in body_ex {
            if !excluded.contains(&pair) {
                excluded.push(pair);
            }
        }
        out.push_str(&body_html);
        out.push_str("\n</div>\n\n");

        // On this page nav
        out.push_str("<nav class=\"page-contents\" aria-label=\"On this page\">\n  <h2 class=\"page-contents-h\">On this page</h2>\n  <ul>\n");
        if !fam.results.is_empty() {
            let _ = write!(
                out,
                "<li><a href=\"#results-h\">Results</a> <span class=\"group-count\">{}</span></li>",
                fam.results.len()
            );
        }
        out.push_str("    <li><a href=\"#members-h\">The ");
        out.push_str(if one { "space" } else { "spaces" });
        out.push_str(" of the family in the grid</a></li>\n");
        if let Some(vc) = fam.value_count {
            let _ = write!(
                out,
                "<li><a href=\"#values-h\">Proved for the whole family</a> <span class=\"group-count\">{}</span></li>",
                vc
            );
        }
        for m in &fam.members {
            out.push_str("<li><a href=\"#");
            write_escaped(&mut out, &m.anchor);
            out.push_str("\">");
            out.push_str(&m.name_html);
            out.push_str("</a></li>");
        }
        out.push_str("  </ul>\n</nav>\n\n");

        // Results (rendered SECOND for exact excluded-link ordering)
        if !fam.results.is_empty() {
            out.push_str("<section aria-labelledby=\"results-h\">\n  <h2 id=\"results-h\">Results</h2>\n");
            for r in &fam.results {
                out.push_str("  <section class=\"result-detail\" id=\"");
                write_escaped(&mut out, &r.anchor);
                out.push_str("\" aria-labelledby=\"");
                write_escaped(&mut out, &r.anchor);
                out.push_str("-h\">\n    <h3 id=\"");
                write_escaped(&mut out, &r.anchor);
                out.push_str("-h\">");
                out.push_str(&r.name_html);
                out.push(' ');
                out.push_str(&r.status_html);
                out.push_str("</h3>\n");
                if let Some(ref w) = r.when_html {
                    out.push_str("<p class=\"how\">When ");
                    out.push_str(w);
                    out.push_str(".</p>");
                }
                if !r.axioms.is_empty() {
                    out.push_str("<p class=\"how\">Assumes ");
                    for (i, aid) in r.axioms.iter().enumerate() {
                        if i > 0 {
                            out.push_str(" and ");
                        }
                        if let Some(a_html) = self.axioms.get(aid) {
                            out.push_str(a_html);
                        } else {
                            write_escaped(&mut out, aid);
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
                    2,
                    &self.content_url,
                    &self.valid_tex,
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

        // Members comparison table
        out.push_str("<section aria-labelledby=\"members-h\">\n  <h2 id=\"members-h\">The ");
        out.push_str(if one { "space" } else { "spaces" });
        out.push_str(" of the family in the grid</h2>\n");
        if one {
            out.push_str("  <p>The grid has one space for this family. It stands for every space of the family that satisfies its condition, and the values below hold for all of them");
            if fam.witness_only {
                out.push_str(", except those marked as shown for the example only");
            }
            out.push_str(". The column is headed by an example of those spaces; the section below names them and states the condition.</p>\n");
        } else {
            out.push_str("  <p>Each of these stands for every space of the family that satisfies its condition, and the values below hold for all of them");
            if fam.witness_only {
                out.push_str(", except those marked as shown for the example only");
            }
            out.push_str(". Each column is headed by an example of the spaces it stands for; its section below names them and states its condition. Rows where they differ are marked.</p>\n");
        }
        out.push_str("  ");
        legend.write_into(&mut out, &mut regions);
        out.push_str("\n  <div class=\"table-scroll\" role=\"region\" aria-labelledby=\"members-cap\" tabindex=\"0\">\n  <table class=\"detail family-members\">\n    <caption id=\"members-cap\">");
        out.push_str(&fam.name_html);
        out.push_str(": the value of every property for ");
        out.push_str(if one { "its space" } else { "each of its spaces" });
        out.push_str(" in the grid</caption>\n    <thead><tr><th scope=\"col\">Property</th>");
        for col in &fam.columns {
            out.push_str("<th scope=\"col\" title=\"");
            write_escaped(&mut out, &col.title);
            out.push_str("\"><a href=\"#");
            write_escaped(&mut out, &col.anchor);
            out.push_str("\">");
            out.push_str(&col.label_html);
            out.push_str("</a></th>");
        }
        out.push_str("</tr></thead>\n    ");
        let tbody_start = out.len();
        out.push_str("<tbody>\n");
        out.push_str(&fam.rows_html);
        out.push_str("    </tbody>");
        if let Some(reg) = vouch_safe_html(&out, tbody_start, out.len()) {
            regions.push(reg);
        }
        out.push_str("\n  </table>\n  </div>\n</section>\n\n");

        // Proved for the whole family (value groups; rendered THIRD for excluded-link order)
        if fam.value_count.is_some() {
            out.push_str("<section aria-labelledby=\"values-h\">\n  <h2 id=\"values-h\">Proved for the whole family</h2>\n  <p>Each of these holds for every space of the family, or for every one that satisfies the condition stated; ");
            out.push_str(if one {
                "the space above takes its values"
            } else {
                "the spaces above take their values"
            });
            out.push_str(" from here.</p>\n");
            for (gi, g) in fam.value_groups.iter().enumerate() {
                let idx = gi + 1;
                let _ = write!(
                    out,
                    "  <section aria-labelledby=\"values-{idx}-h\">\n  <h3 id=\"values-{idx}-h\">"
                );
                out.push_str(&g.heading_html);
                out.push_str("</h3>\n");
                for x in &g.items {
                    out.push_str("  ");
                    let cd_start = out.len();
                    out.push_str("<section class=\"cell-detail\" id=\"");
                    write_escaped(&mut out, &x.anchor);
                    out.push_str("\" aria-labelledby=\"");
                    write_escaped(&mut out, &x.anchor);
                    out.push_str("-h\">\n    <h4 id=\"");
                    write_escaped(&mut out, &x.anchor);
                    out.push_str("-h\">");
                    out.push_str(&x.heading_html);
                    out.push(' ');
                    out.push_str(&x.status_html);
                    out.push_str("</h4>\n");
                    if let Some(ref rest) = x.restated_html {
                        out.push_str("<p class=\"how\">");
                        out.push_str(rest);
                        out.push_str("</p>");
                    }
                    if let Some(ref sl) = x.see_lean_html {
                        out.push_str("<p class=\"how\">");
                        out.push_str(sl);
                        out.push_str("</p>");
                    }
                    out.push_str("    <div class=\"prose\">");
                    let (v_body, v_ex) = render_content_body(
                        &x.body,
                        &x.path,
                        &x.body_name,
                        &x.base_rel,
                        root,
                        3,
                        &self.content_url,
                        &self.valid_tex,
                        tex_lint,
                        host,
                    )?;
                    for pair in v_ex {
                        if !excluded.contains(&pair) {
                            excluded.push(pair);
                        }
                    }
                    out.push_str(&v_body);
                    out.push_str("</div>\n    ");
                    out.push_str(&x.references_html);
                    out.push_str("\n  </section>");
                    if let Some(reg) = vouch_safe_html(&out, cd_start, out.len()) {
                        regions.push(reg);
                    }
                    out.push('\n');
                }
                out.push_str("  </section>\n");
            }
            out.push_str("</section>\n");
        }
        out.push('\n');

        // Member sections (rendered FOURTH for exact excluded-link ordering)
        for m in &fam.members {
            out.push_str("<section class=\"member\" id=\"");
            write_escaped(&mut out, &m.anchor);
            out.push_str("\" aria-labelledby=\"");
            write_escaped(&mut out, &m.anchor);
            out.push_str("-h\">\n  <h2 id=\"");
            write_escaped(&mut out, &m.anchor);
            out.push_str("-h\">");
            out.push_str(&m.name_html);
            out.push_str("</h2>\n");
            write_space_body(
                &mut out,
                &mut regions,
                &mut excluded,
                &m.space,
                Some(&m.extra),
                vouched_rows,
                legend,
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
            out.push_str("</section>\n");
        }

        // References
        if !fam.references_html.is_empty() {
            let refs_start = out.len();
            out.push_str("<section class=\"references\" aria-labelledby=\"refs-h\">\n  <h2 id=\"refs-h\">References</h2>\n  <ul class=\"refs\">");
            for r in &fam.references_html {
                out.push_str("<li>");
                out.push_str(r);
                out.push_str("</li>");
            }
            out.push_str("</ul>\n</section>");
            if let Some(reg) = vouch_safe_html(&out, refs_start, out.len()) {
                regions.push(reg);
            }
            out.push('\n');
        }
        out.push('\n');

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
            |o| write_escaped(o, &fam.title_text),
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
        let total = self.families.len();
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
        let dir_fds = ensure_parent_dirs_fds(out, self.families.iter().map(|f| f.page_path.as_str()))?;
        let first_path = &self.families[0].page_path;
        let nav = nav_cache
            .get_or_render_arc(&env, &site_val, "../", first_path)
            .map_err(|e| RenderError::Site(format!("{first_path}: {e}")))?
            .0;

        let vouched_rows: Vec<PreVouched> = self
            .cardinal_rows
            .iter()
            .map(|r| PreVouched::new(r.clone()))
            .collect();
        let vouched_legend_one = PreVouched::new(self.legend_one_html.clone());
        let vouched_legend_many = PreVouched::new(self.legend_many_html.clone());
        let vouched_tail = PreVouched::new(self.default_cardinal_tail.clone());
        let tex_lint = TexLint::default();

        // LPT order: largest families (most members) first so threads balance tightly.
        let mut order: Vec<usize> = (0..total).collect();
        order.sort_by(|&a, &b| self.families[b].members.len().cmp(&self.families[a].members.len()));

        let render_idx = |i: usize| -> Result<(Written, Vec<(String, String)>), RenderError> {
            let fam = &self.families[i];
            let dir = can_dedup_dir(&fam.page_path, compact_links, check_scan)
                .then(|| page_dir(&fam.page_path));
            with_dir_dedup(dir, || {
                let (buf, buf_start, mut regions, excluded) = self.render_one(
                    fam,
                    &nav,
                    &vouched_rows,
                    &vouched_legend_one,
                    &vouched_legend_many,
                    &vouched_tail,
                    &tex_lint,
                    host,
                )?;
                let w = write_and_scan_in_dir_fd(
                    &dir_fds,
                    out,
                    &fam.page_path,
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
        let threads = if total < 4 {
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
        let order_ref = &order;
        let parts: Vec<Vec<(usize, Written, Vec<(String, String)>)>> = std::thread::scope(|s| {
            let handles: Vec<_> = (0..threads)
                .map(|_| {
                    s.spawn(|| {
                        let mut local = Vec::new();
                        loop {
                            if error.lock().unwrap().is_some() {
                                return local;
                            }
                            let pos = next.fetch_add(1, Ordering::Relaxed);
                            if pos >= total {
                                return local;
                            }
                            let i = order_ref[pos];
                            match render_idx(i) {
                                Ok((w, ex)) => local.push((i, w, ex)),
                                Err(e) => {
                                    error.lock().unwrap().get_or_insert(e);
                                    return local;
                                }
                            }
                        }
                    })
                })
                .collect();
            handles
                .into_iter()
                .map(|h| h.join().expect("family worker does not panic"))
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
