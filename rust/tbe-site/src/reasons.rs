//! Why a derived value holds, in words, from the premises of the last step of its derivation
//! (`Site.reason` of the builder, with `_step_groups`, `clauses_html`, `predicates` and the lists
//! of `site/build.py`, which are the reference: "because it is separable but not second
//! countable", "because the Sorgenfrey line is not compact").
//!
//! What is made here is the grammar. The words are the builder's: the forms of a property or a
//! side condition ([`Words`]), a space as the subject of a clause, a theorem's name; and the
//! parts of the model the choice of clauses reads are handed over once ([`Model`]).

use rustc_hash::FxHashMap;

use crate::cells::{Table, ASSERTED, DERIVATION, INDEPENDENT, NONE, PARTIAL, PRESENT, TRUE};

/// The forms of a property or of a side condition, as markup (`content.Forms`).
#[derive(Clone, Debug, Default)]
pub struct Words {
    /// its adjective (empty where it has none: then no predicate is copular)
    pub adjective: String,
    /// whether the predicate of a subject that lacks it, and of one that has it, is "is (not)
    /// <adjective>" (`Forms.copular_for`)
    pub copular: [bool; 2],
    /// the predicate of a subject that lacks it or has it (first index), one subject or several
    pub verb: [[String; 2]; 2],
    /// whether the predicate of a subject that lacks it reads as a negation (has the word
    /// "not"), for one subject and for several
    pub negative: [bool; 2],
}

/// A literal about a subject: a property or a side condition, and its value.
#[derive(Clone, Copy, PartialEq, Eq, Hash, Debug)]
pub struct Item {
    pub condition: bool,
    /// the number of the property (the table's) or of the side condition (the model's)
    pub id: u32,
    pub value: bool,
}

/// A side condition of a theorem: whose it is (0: the space itself; k: its k-th argument) and
/// its number.
pub type Condition = (u8, u32);

pub struct Theorem {
    pub conditions: Vec<Condition>,
    /// For a transfer theorem whose forward clause needs no side condition (`forward_lean`, of
    /// rule `iff-all`): its operator, and that clause as (role, property, value); a property
    /// that is none of the table's is [`NONE`].
    pub forward: Option<(u32, Vec<(u8, u32, bool)>)>,
}

#[derive(Default)]
pub struct Space {
    /// the operator the space is built with, or [`NONE`]
    pub operator: u32,
    /// its arguments, as subjects
    pub args: Vec<u32>,
}

/// What the reasons read of the model. A *subject* is a space: one of the table's by its number
/// there, any other by a number from the table's count on.
pub struct Model {
    /// by the table's number of the theorem
    pub theorems: Vec<Theorem>,
    /// by the table's number of the space
    pub spaces: Vec<Space>,
    /// for each side condition, the literals that imply it (those about the table's properties)
    pub implied_by: Vec<Vec<(u32, bool)>>,
}

/// The premises of the last step of a derived value, by subject: the side conditions of its
/// theorem first, then its premises.
pub type Groups = Vec<(u32, Vec<Item>)>;

impl Model {
    /// `Site._step_theorem_conditions`: the side conditions the clause of the step needs.
    fn step_conditions<'a>(&'a self, table: &Table, cell: u32) -> &'a [Condition] {
        let (space, property) = table.cell_of(cell);
        let c = &table.cells[cell as usize];
        let t = &self.theorems[c.theorem as usize];
        let Some((operator, clause)) = &t.forward else {
            return &t.conditions;
        };
        let sp = &self.spaces[space as usize];
        if sp.operator != *operator || sp.operator == NONE {
            return &t.conditions;
        }
        // the clause the step's premises (negated) and its conclusion make up
        let mut step: Vec<(u32, u32, bool)> =
            table.premises_of(c).iter().map(|x| (x.space, x.property, !x.value)).collect();
        step.push((space, property, c.value == TRUE));
        step.sort_unstable();
        step.dedup();
        let mut forward = Vec::with_capacity(clause.len());
        for &(role, q, v) in clause {
            let subject = match role {
                0 => space,
                k => match sp.args.get(k as usize - 1) {
                    Some(&a) => a,
                    None => return &t.conditions, // (a role the space has no argument for)
                },
            };
            forward.push((subject, q, v));
        }
        forward.sort_unstable();
        forward.dedup();
        if forward == step {
            &[]
        } else {
            &t.conditions
        }
    }

    /// `Site._step_groups` of a cell; `None` where the table does not hold what the builder
    /// reads (no derived value, a premise that is no cell of the table, an argument the space
    /// does not have): the builder words those itself.
    pub fn groups(&self, table: &Table, cell: u32) -> Option<Groups> {
        let (space, _) = table.cell_of(cell);
        let c = table.cells.get(cell as usize)?;
        if c.flags & PRESENT == 0
            || c.flags & DERIVATION == 0
            || c.flags & (ASSERTED | PARTIAL) != 0
            || c.theorem == NONE
            || c.value == INDEPENDENT
            || c.theorem as usize >= self.theorems.len()
            || space as usize >= self.spaces.len()
        {
            return None;
        }
        // the premises, by subject in the order of their first, each once
        let mut order: Vec<u32> = Vec::new();
        let mut premises: FxHashMap<u32, Vec<Item>> = FxHashMap::default();
        for x in table.premises_of(c) {
            let item = Item { condition: false, id: x.property, value: x.value };
            let of = premises.entry(x.space).or_insert_with(|| {
                order.push(x.space);
                Vec::new()
            });
            if !of.contains(&item) {
                of.push(item);
            }
        }
        // a side condition is left out where a premise about the same space implies it
        let mut conditions: Vec<(u32, Vec<Item>)> = Vec::new();
        let sp = &self.spaces[space as usize];
        for &(role, cid) in self.step_conditions(table, cell) {
            let subject = match role {
                0 => space,
                k => *sp.args.get(k as usize - 1)?,
            };
            let implied = premises.get(&subject).is_some_and(|items| {
                self.implied_by[cid as usize].iter().any(|&(q, v)| items.iter().any(|i| i.id == q && i.value == v))
            });
            if implied {
                continue;
            }
            let item = Item { condition: true, id: cid, value: true };
            match conditions.iter_mut().find(|(s, _)| *s == subject) {
                Some((_, items)) => {
                    if !items.contains(&item) {
                        items.push(item);
                    }
                }
                None => conditions.push((subject, vec![item])),
            }
        }
        let mut groups: Groups = Vec::new();
        for s in order {
            let mut items = match conditions.iter().position(|(c, _)| *c == s) {
                Some(k) => std::mem::take(&mut conditions[k].1),
                None => Vec::new(),
            };
            items.extend(premises.remove(&s).unwrap_or_default());
            groups.push((s, items));
        }
        // (the subjects that have side conditions only, which were not taken above)
        groups.extend(conditions.into_iter().filter(|(_, items)| !items.is_empty()));
        Some(groups)
    }
}

/// The builder's words, where the grammar reads them.
pub trait Lexicon {
    fn words(&self, condition: bool, id: u32) -> &Words;
    /// a space as the subject of a clause (`Site.arg_subject`)
    fn subject(&self, subject: u32) -> &str;
}

/// `_and_list`: "A", "A and B", "A, B and C".
pub fn and_list(items: &[String]) -> String {
    match items {
        [] => String::new(),
        [a] => a.clone(),
        [a, b] => format!("{a} and {b}"),
        [first @ .., last] => format!("{} and {last}", first.join(", ")),
    }
}

/// `_not_list`: "not A", "neither A nor B", "not A, B or C".
pub fn not_list(items: &[String]) -> String {
    match items {
        [a] => format!("not {a}"),
        [a, b] => format!("neither {a} nor {b}"),
        [first @ .., last] => format!("not {} or {last}", first.join(", ")),
        [] => "not  or ".to_string(), // (never asked: the reference would fail)
    }
}

/// `Site._predicates` without links: several literals of one subject as one predicate.
pub fn predicates(items: &[Item], plural: bool, lexicon: &dyn Lexicon) -> String {
    let cop = if plural { "are" } else { "is" };
    let words = |x: &Item| lexicon.words(x.condition, x.id);
    let copular = |x: &Item| words(x).copular[x.value as usize];
    let pos: Vec<&Item> = items.iter().filter(|x| x.value).collect();
    let neg: Vec<&Item> = items.iter().filter(|x| !x.value).collect();
    let adjectives = |xs: &[&Item]| -> Vec<String> { xs.iter().map(|x| words(x).adjective.clone()).collect() };
    let full = |xs: &[&Item], value: bool| -> Vec<String> {
        xs.iter().filter(|x| !copular(x)).map(|x| words(x).verb[value as usize][plural as usize].clone()).collect()
    };
    let (mut pos_parts, mut neg_parts) = (Vec::new(), Vec::new());
    let cp: Vec<&Item> = pos.iter().copied().filter(|x| copular(x)).collect();
    if !cp.is_empty() {
        pos_parts.push(format!("{cop} {}", and_list(&adjectives(&cp))));
    }
    pos_parts.extend(full(&pos, true));
    let cn: Vec<&Item> = neg.iter().copied().filter(|x| copular(x)).collect();
    if !cn.is_empty() {
        // "is A but not B": the positives share the verb
        let shared = !cp.is_empty() && cp.len() == pos.len();
        let list = not_list(&adjectives(&cn));
        neg_parts.push(if shared { list } else { format!("{cop} {list}") });
    }
    neg_parts.extend(full(&neg, false));
    if !pos_parts.is_empty() && !neg_parts.is_empty() {
        let reads_negative =
            !cn.is_empty() || neg.iter().any(|x| !copular(x) && words(x).negative[plural as usize]);
        let joiner = if reads_negative && pos.iter().any(|x| !x.condition) { "but" } else { "and" };
        return format!("{} {joiner} {}", and_list(&pos_parts), and_list(&neg_parts));
    }
    and_list(if pos_parts.is_empty() { &neg_parts } else { &pos_parts })
}

/// `Site.clauses_html` of the groups of a step of `space`: subjects with the same literals share
/// a plural clause, and the space itself is "it".
pub fn clauses(groups: &Groups, space: u32, lexicon: &dyn Lexicon) -> String {
    let mut merged: Vec<(Vec<u32>, &Vec<Item>)> = Vec::new();
    for (subject, items) in groups {
        match merged.iter_mut().find(|(_, of)| *of == items) {
            Some((subjects, _)) => subjects.push(*subject),
            None => merged.push((vec![*subject], items)),
        }
    }
    let out: Vec<String> = merged
        .iter()
        .map(|(subjects, items)| {
            let names: Vec<String> = subjects
                .iter()
                .map(|&s| if s == space { "it".to_string() } else { lexicon.subject(s).to_string() })
                .collect();
            format!("{} {}", and_list(&names), predicates(items, subjects.len() > 1, lexicon))
        })
        .collect();
    and_list(&out)
}

/// `Site._reason`: the reason of a step of `space` by the theorem named `theorem`.
pub fn reason(groups: &Groups, space: u32, theorem: &str, lexicon: &dyn Lexicon) -> String {
    if groups.is_empty() {
        return format!("by the theorem “{theorem}”");
    }
    let clauses = clauses(groups, space, lexicon);
    if groups.iter().all(|(_, items)| items.iter().all(|x| x.condition)) {
        // only side conditions: name the theorem
        return format!("by the theorem “{theorem}”, since {clauses}");
    }
    format!("because {clauses}")
}

/// `_cap_html`: the first Latin letter of markup in upper case, after any tags it starts with.
pub fn cap_html(text: &str) -> String {
    let b = text.as_bytes();
    let mut i = 0;
    while b.get(i) == Some(&b'<') {
        // `<[^>]+>`
        match text[i + 1..].find('>') {
            Some(k) if k > 0 => i += k + 2,
            _ => break,
        }
    }
    match b.get(i) {
        Some(c) if c.is_ascii_lowercase() => {
            let mut out = String::with_capacity(text.len());
            out.push_str(&text[..i]);
            out.push(c.to_ascii_uppercase() as char);
            out.push_str(&text[i + 1..]);
            out
        }
        _ => text.to_string(),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    struct Lex(Vec<Words>);

    impl Lexicon for Lex {
        fn words(&self, _: bool, id: u32) -> &Words {
            &self.0[id as usize]
        }
        fn subject(&self, s: u32) -> &str {
            ["X", "Y", "Z"][s as usize]
        }
    }

    fn adjective(a: &str) -> Words {
        Words {
            adjective: a.into(),
            copular: [true, true],
            verb: [[format!("is not {a}"), format!("are not {a}")], [format!("is {a}"), format!("are {a}")]],
            negative: [true, true],
        }
    }

    fn lex() -> Lex {
        let mut extent = adjective("");
        extent.copular = [false, false];
        extent.verb = [
            ["does not have countable extent".into(), "do not have countable extent".into()],
            ["has countable extent".into(), "have countable extent".into()],
        ];
        let mut nonempty = adjective("nonempty");
        nonempty.copular = [false, true];
        nonempty.verb[0] = ["is empty".into(), "are empty".into()];
        nonempty.negative = [false, false];
        Lex(vec![adjective("separable"), adjective("compact"), adjective("metrizable"), extent, nonempty])
    }

    fn item(id: u32, value: bool) -> Item {
        Item { condition: id == 4, id, value }
    }

    #[test]
    fn predicates_share_the_verb() {
        let l = lex();
        let p = |items: &[Item], plural| predicates(items, plural, &l);
        assert_eq!(p(&[item(0, true)], false), "is separable");
        assert_eq!(p(&[item(0, true), item(2, true)], true), "are separable and metrizable");
        assert_eq!(p(&[item(0, true), item(1, false)], false), "is separable but not compact");
        assert_eq!(
            p(&[item(0, true), item(1, false), item(2, false)], false),
            "is separable but neither compact nor metrizable"
        );
        assert_eq!(
            p(&[item(0, false), item(1, false), item(2, false)], false),
            "is not separable, compact or metrizable"
        );
        assert_eq!(p(&[item(0, true), item(3, false)], false), "is separable but does not have countable extent");
        assert_eq!(p(&[item(3, true), item(1, false)], false), "has countable extent but is not compact");
        assert_eq!(p(&[item(4, true), item(1, false)], false), "is nonempty and not compact");
        assert_eq!(p(&[item(0, true), item(4, false)], false), "is separable and is empty");
    }

    #[test]
    fn clauses_and_reasons() {
        let l = lex();
        let groups: Groups = vec![(1, vec![item(4, true)]), (2, vec![item(4, true)]), (0, vec![item(0, true)])];
        assert_eq!(clauses(&groups, 0, &l), "Y and Z are nonempty and it is separable");
        assert_eq!(reason(&groups, 0, "T", &l), "because Y and Z are nonempty and it is separable");
        assert_eq!(reason(&groups[..2].to_vec(), 0, "T", &l), "by the theorem “T”, since Y and Z are nonempty");
        assert_eq!(reason(&Vec::new(), 0, "T", &l), "by the theorem “T”");
    }

    #[test]
    fn capitals() {
        assert_eq!(cap_html("because it"), "Because it");
        assert_eq!(cap_html("<a href=\"x\"><b>by</b></a>"), "<a href=\"x\"><b>By</b></a>");
        assert_eq!(cap_html("σ-compact"), "σ-compact");
        assert_eq!(cap_html("<>x"), "<>x");
        assert_eq!(cap_html("<i>"), "<i>");
        assert_eq!(cap_html(""), "");
    }
}
