//! Native parallel renderer for property pages (`property.html`).
//!
//! Mirrors `space.rs` (`SpaceSite`) and `theorem.rs` (`TheoremSite`): takes typed Rust property
//! records directly from Python without constructing per-property Python view dicts or MiniJinja
//! `Value` maps, renders property Markdown bodies (with math and relative links) in parallel across
//! threads, writes `CellTable` (`Column` for main properties, `FactSpaces` for secondary
//! properties) directly with vouched scan regions, writes and scans each page, and returns excluded
//! links in deterministic page order.

use std::fmt::Write as _;
use std::path::Path;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::{Arc, Mutex};

use rustc_hash::{FxHashMap, FxHashSet};
use serde::Deserialize;
use tbe_kernels::htmlscan::{vouch_block, vouch_inline, Region, VouchedBlock};

use crate::cells::{self, Spec as CellSpec};
use crate::direct::{
    assemble_page, clear_skip_math, mark_direct_has_math, push_skip_math, take_body_buffer,
    vouch_safe_html, write_base_footer, write_escaped,
};
use crate::engine::{
    ensure_parent_dirs_fds, has_math as html_has_math, page_dir, recycle, with_active_dedup,
    write_and_scan_in_dir_fd, MathJax, NavCache, VouchedNav, Written,
};
use crate::mathtext::TexLint;
use crate::pages::MathJaxData;
use crate::theorem::render_content_body;
use crate::{Host, RenderError};

/// Small JSON header for `PropertySite`.
#[derive(Deserialize)]
pub struct PropertyHead {
    pub site: serde_json::Value,
    pub mathjax: MathJaxData,
    pub filter_theorems_html: String,
    pub filter_col_html: String,
    #[serde(default)]
    pub content_url: FxHashMap<String, Option<String>>,
    pub valid_tex: Vec<String>,
}

pub struct PropertyDiagram {
    pub key: String,
    pub node: String,
    pub label: String,
}

pub struct PropertyExample {
    pub predicate_html: String,
    pub total: usize,
    pub spaces_html: Vec<String>,
    pub more: usize,
}

pub enum TheoremGroupPiece {
    Item(u32),
    Raw(String),
}

pub struct PropertyTheorems {
    pub count: usize,
    pub pieces: Vec<TheoremGroupPiece>,
}

pub struct PropertyRecord {
    pub id: String,
    pub page_path: String,
    pub prop_idx: u32,
    pub is_main: bool,
    pub title_text: String,
    pub name_html: String,
    pub diagrams: Vec<PropertyDiagram>,
    pub aliases_html: Vec<String>,
    pub see_lean_html: Option<String>,
    pub body: String,
    pub path: String,
    pub body_name: String,
    pub base_rel: String,
    pub examples: Vec<PropertyExample>,
    pub theorems: Option<PropertyTheorems>,
    pub slices_html: Vec<String>,
    pub has_true: bool,
    pub has_predicate_html: Option<String>,
    pub has_false: bool,
    pub lacks_predicate_html: Option<String>,
    pub references_html: Vec<String>,
}

pub struct PropertySite {
    pub site_title: String,
    pub drafts: bool,
    pub site_json: serde_json::Value,
    pub mathjax: MathJax,
    pub filter_theorems_html: String,
    pub filter_col_html: String,
    pub theorem_items: Vec<String>,
    pub content_url: Arc<FxHashMap<String, Option<String>>>,
    pub valid_tex: FxHashSet<String>,
    pub cell_table: Arc<cells::Table>,
    pub cell_root: u8,
    pub properties: Vec<PropertyRecord>,
}

struct PreVouched {
    html: String,
    vouched: Option<(usize, VouchedBlock)>,
    has_math: bool,
}

impl PreVouched {
    fn new(html: String) -> Self {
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
    fn write_into(&self, out: &mut String, regions: &mut Vec<Region>) {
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

struct PreVouchedItem {
    html: String,
    trimmed_len: usize,
    links: Option<Box<[(Box<str>, u32)]>>,
    has_math: bool,
}

impl PreVouchedItem {
    fn new(html: String) -> Self {
        let trimmed = html.trim_end_matches('\n');
        let links = if trimmed.starts_with('<') && trimmed.ends_with('>') {
            vouch_inline(trimmed)
                .map(|ls| ls.into_iter().map(|(h, o)| (h.into_boxed_str(), o)).collect())
        } else {
            None
        };
        let trimmed_len = trimmed.len();
        let has_math = html_has_math(&html);
        Self {
            html,
            trimmed_len,
            links,
            has_math,
        }
    }
}

impl PropertySite {
    #[allow(clippy::too_many_arguments)]
    fn render_one(
        &self,
        p: &PropertyRecord,
        nav: &VouchedNav,
        vouched_filter_thm: &PreVouched,
        vouched_filter_col: &PreVouched,
        vouched_thm_items: &[PreVouchedItem],
        tex_lint: &TexLint,
        host: &dyn Host,
    ) -> Result<(String, usize, Vec<Region>, Vec<(String, String)>), RenderError> {
        clear_skip_math();
        let root = "../";
        let cap = if p.is_main { 262_144 } else { 16_384 };
        let (mut out, body_start) = take_body_buffer(cap, nav, &self.site_title);
        let mut regions = Vec::new();
        let mut excluded: Vec<(String, String)> = Vec::new();

        // Breadcrumb + <h1>
        out.push_str("<nav class=\"crumbs\" aria-label=\"Breadcrumb\"><a href=\"");
        out.push_str(root);
        out.push_str("index.html\">Home</a><span class=\"crumb-sep\" aria-hidden=\"true\"> › </span><a href=\"");
        out.push_str(root);
        out.push_str("properties/index.html\">Properties</a></nav>\n\n<h1>");
        out.push_str(&p.name_html);
        out.push_str("</h1>\n");

        // Implication diagrams
        if !p.diagrams.is_empty() {
            out.push_str("<p class=\"diagram-link\">Implication diagrams · ");
            let last = p.diagrams.len() - 1;
            for (i, d) in p.diagrams.iter().enumerate() {
                out.push_str("<a href=\"");
                out.push_str(root);
                out.push_str("implications/index.html#dag-properties-");
                write_escaped(&mut out, &d.key);
                out.push_str("-node-");
                write_escaped(&mut out, &d.node);
                out.push_str("\">");
                write_escaped(&mut out, &d.label);
                out.push_str("</a>");
                if i == last {
                    out.push_str("</p>");
                } else {
                    out.push_str(" · ");
                }
            }
        }

        // Aliases
        if !p.aliases_html.is_empty() {
            out.push_str("<p class=\"aliases\">Also: ");
            for (i, a) in p.aliases_html.iter().enumerate() {
                if i > 0 {
                    out.push_str("; ");
                }
                out.push_str(a);
            }
            out.push_str("</p>");
        }

        // See it in Lean
        if let Some(ref sl) = p.see_lean_html {
            out.push_str("<p class=\"see-lean-line\">");
            out.push_str(sl);
            out.push_str("</p>");
        }

        // Body prose
        out.push('\n');
        let prose_start = out.len();
        out.push_str("<div class=\"prose\">\n");
        let (body_html, body_ex) = render_content_body(
            &p.body,
            &p.path,
            &p.body_name,
            &p.base_rel,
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
        out.push_str("\n</div>");
        if let Some(reg) = vouch_safe_html(&out, prose_start, out.len()) {
            regions.push(reg);
        }
        out.push_str("\n\n");

        // Examples (main properties only)
        if p.is_main {
            out.push_str("<section aria-labelledby=\"ex-h\">\n  <h2 id=\"ex-h\">Examples</h2>\n");
            for x in &p.examples {
                out.push_str("  <p class=\"examples\"><span class=\"examples-label\">Spaces that ");
                out.push_str(&x.predicate_html);
                let _ = write!(out, "</span> ({})", x.total);
                if !x.spaces_html.is_empty() {
                    out.push_str(": ");
                    for (i, s) in x.spaces_html.iter().enumerate() {
                        if i > 0 {
                            out.push_str("; ");
                        }
                        out.push_str(s);
                    }
                    if x.more > 0 {
                        let _ = write!(
                            out,
                            "; and {} more, <a href=\"#col-h\">in the table below</a>",
                            x.more
                        );
                    }
                    out.push('.');
                } else {
                    out.push_str(": none here yet.");
                }
                out.push_str("</p>\n");
            }
            out.push_str("</section>\n");
        }
        out.push('\n');

        // Theorems
        if let Some(ref thm) = p.theorems {
            let _ = write!(
                out,
                "<section aria-labelledby=\"thm-h\">\n  <h2 id=\"thm-h\">Theorems <span class=\"group-count\">{}</span></h2>\n",
                thm.count
            );
            if thm.count > 8 {
                vouched_filter_thm.write_into(&mut out, &mut regions);
            }
            out.push_str("  <div id=\"prop-theorems\">");
            let mut run_open = false;
            let mut run_start = 0usize;
            let mut run_end = 0usize;
            let mut run_links: Vec<(String, u32)> = Vec::new();
            let flush_run = |regions: &mut Vec<Region>,
                             run_open: &mut bool,
                             run_start: usize,
                             run_end: usize,
                             run_links: &mut Vec<(String, u32)>| {
                if *run_open {
                    regions.push(Region {
                        start: run_start,
                        end: run_end,
                        links: std::mem::take(run_links),
                        ids: Vec::new(),
                        landmarks: Vec::new(),
                        resources: Vec::new(),
                        whole: true,
                    });
                    *run_open = false;
                }
            };
            for piece in &thm.pieces {
                match piece {
                    TheoremGroupPiece::Item(idx) => {
                        if let Some(item) = vouched_thm_items.get(*idx as usize) {
                            let item_start = out.len();
                            out.push_str(&item.html);
                            if item.has_math {
                                mark_direct_has_math();
                            } else {
                                push_skip_math(item_start, out.len());
                            }
                            if let Some(ref ls) = item.links {
                                if !run_open {
                                    run_start = item_start;
                                    run_open = true;
                                }
                                let delta = (item_start - run_start) as u32;
                                with_active_dedup(|mut dedup| {
                                    for (h, o) in ls.iter() {
                                        let keep = match dedup.as_deref_mut() {
                                            Some(d) => d.want_href(h),
                                            None => true,
                                        };
                                        if keep {
                                            run_links.push((String::from(&**h), delta + *o));
                                        }
                                    }
                                });
                                run_end = item_start + item.trimmed_len;
                            } else {
                                flush_run(&mut regions, &mut run_open, run_start, run_end, &mut run_links);
                            }
                        }
                    }
                    TheoremGroupPiece::Raw(s) => {
                        flush_run(&mut regions, &mut run_open, run_start, run_end, &mut run_links);
                        out.push_str(s);
                    }
                }
            }
            flush_run(&mut regions, &mut run_open, run_start, run_end, &mut run_links);
            out.push_str("</div>\n</section>\n");
        }
        out.push('\n');

        // Every space (main) or Spaces (secondary)
        if p.is_main {
            out.push_str("<section aria-labelledby=\"col-h\">\n  <h2 id=\"col-h\">Every space</h2>\n  ");
            vouched_filter_col.write_into(&mut out, &mut regions);
            out.push_str(
                "\n  <div class=\"table-scroll\" id=\"col-table\" role=\"region\" aria-labelledby=\"col-cap\" tabindex=\"0\">\n  \
                 <table class=\"detail\">\n    \
                 <caption id=\"col-cap\" class=\"sr-only\">",
            );
            out.push_str(&p.name_html);
            out.push_str(
                ": its value on every space, and how it is known</caption>\n    \
                 <thead><tr><th scope=\"col\">Space</th><th scope=\"col\">Value</th><th scope=\"col\">How</th></tr></thead>\n    \
                 <tbody>\n",
            );
            let before = out.len();
            let wrote_math = with_active_dedup(|dedup| {
                self.cell_table.write_noting_dedup(
                    &CellSpec::Column { property: p.prop_idx },
                    self.cell_root,
                    &mut out,
                    &mut regions,
                    dedup,
                )
            })
            .map_err(|e| RenderError::Site(e.to_string()))?;
            if wrote_math {
                mark_direct_has_math();
            } else {
                push_skip_math(before, out.len());
            }
            out.push_str("    </tbody>\n  </table>\n  </div>\n</section>\n\n");

            if !p.slices_html.is_empty() {
                out.push_str("<section aria-labelledby=\"sl-h\"><h2 id=\"sl-h\">Studied with</h2>\n<ul>");
                for s in &p.slices_html {
                    out.push_str("<li>");
                    out.push_str(s);
                    out.push_str("</li>");
                }
                out.push_str("</ul></section>\n");
            }
        } else {
            out.push_str(
                "<section aria-labelledby=\"spaces-h\">\n  <h2 id=\"spaces-h\">Spaces</h2>\n  \
                 <p>This property is used in proofs along the way; it is not one of the properties of the systematic tables, so\n  \
                 only the spaces for which a proof needs it are listed.</p>\n",
            );
            if p.has_true {
                out.push_str("  <h3>Spaces that ");
                if let Some(ref pred) = p.has_predicate_html {
                    out.push_str(pred);
                }
                out.push_str("</h3>\n  <ul>");
                let before = out.len();
                let wrote_math = with_active_dedup(|dedup| {
                    self.cell_table.write_noting_dedup(
                        &CellSpec::FactSpaces {
                            property: p.prop_idx,
                            value: true,
                        },
                        self.cell_root,
                        &mut out,
                        &mut regions,
                        dedup,
                    )
                })
                .map_err(|e| RenderError::Site(e.to_string()))?;
                if wrote_math {
                    mark_direct_has_math();
                } else {
                    push_skip_math(before, out.len());
                }
                out.push_str("</ul>\n");
            }
            if p.has_false {
                out.push_str("  <h3>Spaces that ");
                if let Some(ref pred) = p.lacks_predicate_html {
                    out.push_str(pred);
                }
                out.push_str("</h3>\n  <ul>");
                let before = out.len();
                let wrote_math = with_active_dedup(|dedup| {
                    self.cell_table.write_noting_dedup(
                        &CellSpec::FactSpaces {
                            property: p.prop_idx,
                            value: false,
                        },
                        self.cell_root,
                        &mut out,
                        &mut regions,
                        dedup,
                    )
                })
                .map_err(|e| RenderError::Site(e.to_string()))?;
                if wrote_math {
                    mark_direct_has_math();
                } else {
                    push_skip_math(before, out.len());
                }
                out.push_str("</ul>\n");
            }
            if !p.has_true && !p.has_false {
                out.push_str("<p>None yet.</p>");
            }
            out.push_str("</section>\n");
        }

        // References
        if !p.references_html.is_empty() {
            out.push_str(
                "<section class=\"references\" aria-labelledby=\"refs-h\">\n  \
                 <h2 id=\"refs-h\">References</h2>\n  <ul class=\"refs\">",
            );
            for r in &p.references_html {
                out.push_str("<li>");
                out.push_str(r);
                out.push_str("</li>");
            }
            out.push_str("</ul>\n</section>\n");
        }
        out.push('\n');

        write_base_footer(&mut out, &mut regions, root);
        let (buf, buf_start, regions) = assemble_page(
            out,
            body_start,
            regions,
            &self.site_title,
            self.drafts,
            root,
            nav,
            &self.mathjax,
            |o| write_escaped(o, &p.title_text),
        );
        Ok((buf, buf_start, regions, excluded))
    }

    #[allow(clippy::too_many_arguments)]
    pub fn render(
        self,
        templates: &Path,
        out_dir: &Path,
        resources: bool,
        host: &dyn Host,
        check_scan: bool,
        compact_links: u8,
        max_threads: usize,
    ) -> Result<(Vec<Written>, Vec<(String, String)>), RenderError> {
        let count = self.properties.len();
        if count == 0 {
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
        let dir_fds =
            ensure_parent_dirs_fds(out_dir, self.properties.iter().map(|p| p.page_path.as_str()))?;
        let first_path = &self.properties[0].page_path;
        let nav = nav_cache
            .get_or_render_arc(&env, &site_val, "../", first_path)
            .map_err(|e| RenderError::Site(format!("{first_path}: {e}")))?
            .0;

        let vouched_filter_thm = PreVouched::new(self.filter_theorems_html.clone());
        let vouched_filter_col = PreVouched::new(self.filter_col_html.clone());
        let vouched_thm_items: Vec<PreVouchedItem> = self
            .theorem_items
            .iter()
            .map(|s| PreVouchedItem::new(s.clone()))
            .collect();
        let tex_lint = TexLint::default();

        let render_item = |i: usize| -> Result<(Written, Vec<(String, String)>), RenderError> {
            let p = &self.properties[i];
            let dir = crate::engine::can_dedup_dir(&p.page_path, compact_links, check_scan)
                .then(|| page_dir(&p.page_path));
            crate::engine::with_dir_dedup(dir, || {
                let (buf, buf_start, mut regions, excl) = self.render_one(
                    p,
                    &nav,
                    &vouched_filter_thm,
                    &vouched_filter_col,
                    &vouched_thm_items,
                    &tex_lint,
                    host,
                )?;
                let written = write_and_scan_in_dir_fd(
                    &dir_fds,
                    out_dir,
                    &p.page_path,
                    &buf[buf_start..],
                    resources,
                    host,
                    &mut regions,
                    check_scan,
                )?;
                recycle(buf);
                Ok((written, excl))
            })
        };

        let cap = if max_threads == 0 { 4 } else { max_threads };
        let threads = if count < 16 {
            1
        } else {
            std::thread::available_parallelism()
                .map_or(1, |n| n.get())
                .min(cap)
                .min(count)
        };

        if threads <= 1 {
            let mut written = Vec::with_capacity(count);
            let mut all_excl: Vec<(String, String)> = Vec::new();
            for i in 0..count {
                let (w, ex) = render_item(i)?;
                written.push(w);
                for pair in ex {
                    if !all_excl.contains(&pair) {
                        all_excl.push(pair);
                    }
                }
            }
            return Ok((written, all_excl));
        }

        let next = AtomicUsize::new(0);
        let failed: Mutex<Option<RenderError>> = Mutex::new(None);
        let parts: Vec<Vec<(usize, Written, Vec<(String, String)>)>> = std::thread::scope(|scope| {
            let mut handles = Vec::with_capacity(threads);
            for _ in 0..threads {
                let next = &next;
                let failed = &failed;
                let render_item = &render_item;
                handles.push(scope.spawn(move || {
                    let mut local = Vec::new();
                    loop {
                        if failed.lock().unwrap().is_some() {
                            break;
                        }
                        let i = next.fetch_add(1, Ordering::Relaxed);
                        if i >= count {
                            break;
                        }
                        match render_item(i) {
                            Ok((w, ex)) => local.push((i, w, ex)),
                            Err(e) => {
                                let mut g = failed.lock().unwrap();
                                if g.is_none() {
                                    *g = Some(e);
                                }
                                break;
                            }
                        }
                    }
                    local
                }));
            }
            handles.into_iter().map(|h| h.join().unwrap()).collect()
        });
        if let Some(e) = failed.into_inner().unwrap() {
            return Err(e);
        }
        let mut flat: Vec<(usize, Written, Vec<(String, String)>)> =
            parts.into_iter().flatten().collect();
        flat.sort_by_key(|(i, _, _)| *i);
        let mut written = Vec::with_capacity(count);
        let mut all_excl: Vec<(String, String)> = Vec::new();
        for (_, w, ex) in flat {
            written.push(w);
            for pair in ex {
                if !all_excl.contains(&pair) {
                    all_excl.push(pair);
                }
            }
        }
        Ok((written, all_excl))
    }
}
