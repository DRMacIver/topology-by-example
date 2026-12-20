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

use std::sync::{Arc, RwLock};

use rustc_hash::FxHashMap;

/// A study: for each theorem (by its number), the examples that use it, in the study's order.
#[derive(Default)]
pub struct Study {
    pub by_theorem: FxHashMap<u32, Vec<u32>>,
    /// the number of its examples
    pub len: usize,
}

/// The items supplied for a study's examples on pages at one depth, by example.
type Items = Vec<Option<Box<str>>>;

pub struct Table {
    pub studies: Vec<Study>,
    /// by (study, root)
    supplied: RwLock<FxHashMap<(u32, u8), Items>>,
}

/// Which examples of a study a list has.
pub enum List {
    /// those a theorem is used in
    Theorem(u32),
    /// the builder's own choice
    Own(Vec<u32>),
}

impl Table {
    /// `uses`: for each study, the numbers of the theorems each of its examples uses.
    pub fn new(uses: Vec<Vec<Vec<u32>>>) -> Table {
        let studies = uses
            .into_iter()
            .map(|examples| {
                let mut by_theorem: FxHashMap<u32, Vec<u32>> = FxHashMap::default();
                for (k, theorems) in examples.iter().enumerate() {
                    for &t in theorems {
                        by_theorem.entry(t).or_default().push(k as u32);
                    }
                }
                Study { by_theorem, len: examples.len() }
            })
            .collect();
        Table { studies, supplied: RwLock::default() }
    }

    /// The examples of a list.
    pub fn examples<'a>(&'a self, study: u32, list: &'a List) -> &'a [u32] {
        match list {
            List::Theorem(t) => self.studies[study as usize].by_theorem.get(t).map_or(&[], Vec::as_slice),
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
            held[k as usize] = Some(item.into());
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
            f.write_str(items[k as usize].as_deref().ok_or(std::fmt::Error)?)?;
        }
        Ok(())
    }
}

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

    #[test]
    fn lists_by_theorem_and_own() {
        // two examples of one study: the first uses theorems 0 and 2, the second theorem 2
        let table = Table::new(vec![vec![vec![0, 2], vec![2]]]);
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
