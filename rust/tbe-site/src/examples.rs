//! The lists of a study's examples that a theorem or a space is used in: on a theorem's page, for
//! each study, the examples whose properties the theorem works out (a few thousand examples, each
//! using a few hundred theorems: millions of pairs); on a space's page, the examples built of it.
//!
//! The builder hands over, once, which theorems each example uses ([`Table::new`] indexes them by
//! theorem). A view holds a [`Markup`], "the examples of study S that theorem T is used in" or a
//! list of the builder's own, and the renderer writes it where the page prints it. An item (the
//! example's expression, linked to its place on the study's page) is the builder's string,
//! supplied the first time a page at that depth needs it ([`Table::missing`],
//! [`Table::supply`]).

use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::{Arc, RwLock};

use rustc_hash::FxHashMap;

use crate::engine::{has_math, DirDedup};

/// The examples of a study that use a theorem: those its page lists, and how many there are.
#[derive(Default)]
pub struct Uses {
    /// the first [`THEOREM_LIMIT`], in the study's order (all of them, for every theorem, are tens
    /// of millions of numbers that no page shows)
    pub listed: Vec<u32>,
    pub count: usize,
}

/// A study: for each theorem (by its number), the examples that use it.
#[derive(Default)]
pub struct Study {
    pub by_theorem: FxHashMap<u32, Uses>,
    /// the number of its examples
    pub len: usize,
}

impl Study {
    /// Add the study's next example, which uses `theorems` (each named once).
    pub fn push(&mut self, theorems: impl IntoIterator<Item = u32>) {
        for t in theorems {
            let uses = self.by_theorem.entry(t).or_default();
            if uses.listed.len() < THEOREM_LIMIT {
                uses.listed.push(self.len as u32);
            }
            uses.count += 1;
        }
        self.len += 1;
    }
}

/// The items supplied for a study's examples on pages at one depth, by example.
type Items = Vec<Option<Item>>;

/// An item, with the links a scan of it finds where it may be passed over by the scan of a page
/// it is printed in (`htmlscan::vouch`).
#[derive(Clone)]
struct Item {
    html: Box<str>,
    links: Option<Box<[(Box<str>, u32)]>>,
    /// True when `links` is `Some` and every link can be deduplicated per directory.
    dedup_safe: bool,
    has_math: bool,
}

pub struct Table {
    pub studies: Vec<Study>,
    /// by (study, root)
    supplied: RwLock<FxHashMap<(u32, u8), Items>>,
    /// Whether any supplied item contains a MathJax `class="math"` marker.
    any_math: AtomicBool,
}

/// The most examples of one study that a theorem's page lists. A theorem can be used in tens of
/// thousands, and listing them all on every such page took the site past the 10 GB that GitHub
/// Pages accepts; the study's own page has every example. (``views.EXAMPLE_LIMIT``.)
pub const THEOREM_LIMIT: usize = 100;

/// Which examples of a study a list has.
pub enum List {
    /// the first [`THEOREM_LIMIT`] of those a theorem is used in
    Theorem(u32),
    /// the builder's own choice
    Own(Vec<u32>),
}

impl Table {
    pub fn new(studies: Vec<Study>) -> Table {
        Table { studies, supplied: RwLock::default(), any_math: AtomicBool::new(false) }
    }

    /// Whether any supplied item in this table contains a MathJax class marker.
    #[inline]
    pub fn has_math(&self) -> bool {
        self.any_math.load(Ordering::Relaxed)
    }

    /// The examples of a list.
    pub fn examples<'a>(&'a self, study: u32, list: &'a List) -> &'a [u32] {
        match list {
            List::Theorem(t) => self.studies[study as usize]
                .by_theorem
                .get(t)
                .map_or(&[], |uses| &uses.listed),
            List::Own(xs) => xs,
        }
    }

    /// The examples of `list` whose items the builder has not supplied for pages at `root`,
    /// each once, in the list's order.
    pub fn missing(&self, study: u32, root: u8, list: &List) -> Vec<u32> {
        let supplied = self.supplied.read().unwrap();
        let items = supplied.get(&(study, root));
        let mut seen = vec![false; self.studies[study as usize].len];
        let mut out = Vec::new();
        for &k in self.examples(study, list) {
            let known = items.is_some_and(|xs| xs[k as usize].is_some());
            if !known && !std::mem::replace(&mut seen[k as usize], true) {
                out.push(k);
            }
        }
        out
    }

    pub fn supply(&self, study: u32, root: u8, items: impl IntoIterator<Item = (u32, String)>) {
        let mut supplied = self.supplied.write().unwrap();
        let held = supplied
            .entry((study, root))
            .or_insert_with(|| vec![None; self.studies[study as usize].len]);
        for (k, item) in items {
            let item_math = has_math(&item);
            if item_math && !self.any_math.load(Ordering::Relaxed) {
                self.any_math.store(true, Ordering::Relaxed);
            }
            let links: Option<Box<[(Box<str>, u32)]>> =
                if item.starts_with('<') && item.ends_with('>') {
                    tbe_kernels::htmlscan::vouch_inline(&item)
                } else {
                    None
                }
                .map(|links| links.into_iter().map(|(href, at)| (href.into(), at)).collect());
            let dedup_safe = links.as_ref().is_some_and(|ls| {
                ls.iter()
                    .all(|(h, _)| !h.is_empty() && !h.starts_with('#') && !h.starts_with('?'))
            });
            held[k as usize] = Some(Item { html: item.into(), links, dedup_safe, has_math: item_math });
        }
    }

    /// The items of a list, one after another.
    pub fn write(&self, study: u32, root: u8, list: &List, f: &mut impl std::fmt::Write) -> std::fmt::Result {
        let supplied = self.supplied.read().unwrap();
        let examples = self.examples(study, list);
        if examples.is_empty() {
            return Ok(());
        }
        let items = supplied.get(&(study, root)).ok_or(std::fmt::Error)?;
        for &k in examples {
            f.write_str(&items[k as usize].as_ref().ok_or(std::fmt::Error)?.html)?;
        }
        Ok(())
    }

    /// [`Table::write`] in `out` (which is empty), noting in `runs` each stretch of it made of
    /// items whose scan may be spared: where it begins and ends, and the links of its items
    /// (each with the offset of its line in the stretch).
    pub fn write_noting(
        &self,
        study: u32,
        root: u8,
        list: &List,
        out: &mut String,
        runs: &mut Vec<Run>,
    ) -> Result<bool, std::fmt::Error> {
        self.write_noting_dedup(study, root, list, out, runs, None)
    }

    /// Like [`Table::write_noting`], skipping already-seen links per directory when `dedup` is `Some`.
    /// Returns whether any written item contained a MathJax marker.
    pub fn write_noting_dedup(
        &self,
        study: u32,
        root: u8,
        list: &List,
        out: &mut String,
        runs: &mut Vec<Run>,
        mut dedup: Option<&mut DirDedup>,
    ) -> Result<bool, std::fmt::Error> {
        let supplied = self.supplied.read().unwrap();
        let examples = self.examples(study, list);
        if examples.is_empty() {
            return Ok(false);
        }
        let items = supplied.get(&(study, root)).ok_or(std::fmt::Error)?;
        let table_ptr = self as *const Self as usize;
        let study_len = self.studies[study as usize].len;
        let mut open = false;
        let mut wrote_math = false;
        out.reserve(examples.len() * 140);
        if let Some(d) = dedup.as_deref_mut() {
            let seen = d
                .example_items
                .entry((table_ptr, study, root))
                .or_insert_with(|| vec![false; study_len]);
            let hrefs = &mut d.hrefs;
            for &k in examples {
                let item = items[k as usize].as_ref().ok_or(std::fmt::Error)?;
                wrote_math |= item.has_math;
                let at = out.len();
                out.push_str(&item.html);
                match &item.links {
                    Some(found) => {
                        if !open {
                            runs.push((at, at, Vec::new()));
                        }
                        let run = runs.last_mut().unwrap();
                        if item.dedup_safe {
                            let slot = &mut seen[k as usize];
                            if !*slot {
                                *slot = true;
                                let within = (at - run.0) as u32;
                                for (href, offset) in found.iter() {
                                    if !hrefs.contains(&**href) {
                                        let owned = String::from(&**href);
                                        hrefs.insert(owned.clone());
                                        run.2.push((owned, within + offset));
                                    }
                                }
                            }
                        } else {
                            let within = (at - run.0) as u32;
                            run.2.extend(found.iter().map(|(href, offset)| (String::from(&**href), within + offset)));
                        }
                        run.1 = out.len();
                        open = true;
                    }
                    None => open = false,
                }
            }
            return Ok(wrote_math);
        }
        for &k in examples {
            let item = items[k as usize].as_ref().ok_or(std::fmt::Error)?;
            wrote_math |= item.has_math;
            let at = out.len();
            out.push_str(&item.html);
            match &item.links {
                Some(found) => {
                    if !open {
                        runs.push((at, at, Vec::new()));
                    }
                    let run = runs.last_mut().unwrap();
                    let within = (at - run.0) as u32;
                    run.2.extend(found.iter().map(|(href, offset)| (String::from(&**href), within + offset)));
                    run.1 = out.len();
                    open = true;
                }
                None => open = false,
            }
        }
        Ok(wrote_math)
    }
}

/// A stretch of a list: its start, its end, and its links.
pub type Run = (usize, usize, Vec<(String, u32)>);

/// The markup of a list of examples, for the template that prints it. True where it has an item.
pub struct Markup {
    pub table: Arc<Table>,
    pub study: u32,
    pub root: u8,
    pub list: List,
}

impl std::fmt::Debug for Markup {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str("<markup of examples>")
    }
}

impl minijinja::value::Object for Markup {
    fn is_true(self: &Arc<Self>) -> bool {
        !self.table.examples(self.study, &self.list).is_empty()
    }

    fn render(self: &Arc<Self>, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        self.table.write(self.study, self.root, &self.list, f)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The table of one study, whose examples use these theorems.
    fn table(examples: &[Vec<u32>]) -> Table {
        let mut study = Study::default();
        examples.iter().for_each(|theorems| study.push(theorems.iter().copied()));
        Table::new(vec![study])
    }

    #[test]
    fn theorem_list_is_limited() {
        let n = THEOREM_LIMIT + 5;
        let table = table(&vec![vec![0]; n]);
        assert_eq!(table.studies[0].by_theorem[&0].count, n);
        let listed: Vec<u32> = (0..THEOREM_LIMIT as u32).collect();
        assert_eq!(table.examples(0, &List::Theorem(0)), listed);
        assert_eq!(table.missing(0, 0, &List::Theorem(0)), listed);
        let own: Vec<u32> = (0..n as u32).collect();
        assert_eq!(table.examples(0, &List::Own(own.clone())), own);
    }

    #[test]
    fn lists_by_theorem_and_own() {
        // two examples of one study: the first uses theorems 0 and 2, the second theorem 2
        let table = table(&[vec![0, 2], vec![2]]);
        let by = List::Theorem(2);
        assert_eq!(table.examples(0, &by), &[0, 1]);
        assert_eq!(table.examples(0, &List::Theorem(1)), &[] as &[u32]);
        assert_eq!(table.missing(0, 0, &by), vec![0, 1]);
        let mut out = String::new();
        assert!(table.write(0, 0, &by, &mut out).is_err());
        table.supply(0, 0, [(0, "<li>a</li>".to_string()), (1, "<li>b</li>".to_string())]);
        assert!(table.missing(0, 0, &by).is_empty());
        assert_eq!(table.missing(0, 1, &List::Own(vec![1, 1])), vec![1]);
        let mut out = String::new();
        table.write(0, 0, &by, &mut out).unwrap();
        table.write(0, 0, &List::Own(vec![1, 0, 1]), &mut out).unwrap();
        assert_eq!(out, "<li>a</li><li>b</li><li>b</li><li>a</li><li>b</li>");
    }
}
