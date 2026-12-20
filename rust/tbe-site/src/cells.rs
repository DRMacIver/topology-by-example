//! The cell table of a build: every value of a property on a space, in compact arrays, and the
//! markup the pages make of them, one item for a cell: the rows of a space's table of
//! properties, its list of facts and the sections of its proofs; the rows of a property's value
//! on every space; the spaces a secondary property's facts list; the values a theorem gives.
//!
//! The builder's `views.py` holds the reference implementation (`_SpaceCells`, `_column_rows`,
//! `_fact_spaces`, the `derived` of `theorem_view`): what is written here is, byte for byte, what
//! those join. The table knows the cells (value, status, how each is known, the theorem and
//! premises of a derived value's last step) and the fixed markup; whatever is made from the
//! model's words (a property's name and predicates, a space's link, the reason of a derived
//! value, the conditions of a step) is a *slot*, a string the builder supplies the first time a
//! page needs it ([`Table::missing`], asked where the view is made, in the builder's thread) and
//! that is read here where the page is rendered ([`Table::write`], in the renderer's threads).

use std::fmt::Write;
use std::sync::RwLock;

use rustc_hash::{FxHashMap, FxHashSet};

/// The values of a cell.
pub const TRUE: u8 = 0;
pub const FALSE: u8 = 1;
pub const INDEPENDENT: u8 = 2;
pub const UNKNOWN: u8 = 3;

/// The cell exists.
pub const PRESENT: u8 = 1;
/// Its status is `lean`.
pub const LEAN: u8 = 2;
/// An open cell that a recorded open problem asks.
pub const EXPLAINED: u8 = 4;
/// Shown for a member's example only.
pub const WITNESS_ONLY: u8 = 8;
/// It has cases under axioms.
pub const CASES: u8 = 16;
/// It has a derivation (asserted, or by a theorem).
pub const DERIVATION: u8 = 32;
/// Its derivation is an assertion (no theorem).
pub const ASSERTED: u8 = 64;
/// A premise of its last step is no cell of the table (no page shows the step): the table holds
/// none of its premises.
pub const PARTIAL: u8 = 128;

/// No theorem, no cell.
pub const NONE: u32 = u32::MAX;

/// How a value that has no reason is known (`Site.how_word`), as the number of its words among
/// the fixed ones.
pub const HOW_CASES: u32 = 0;
pub const HOW_FAMILY: u32 = 1;
pub const HOW_DIRECT: u32 = 2;
pub const HOW_OPEN: u32 = 3;
pub const HOW_UNKNOWN: u32 = 4;
/// The number of the fixed ways.
pub const HOW_FIXED: usize = 5;

/// The kinds of slot. Those from [`PROP_LINK`] on depend on the root of the page.
pub const PROP_NAME: u8 = 0;
pub const PRED_THIS: u8 = 1;
pub const PRED_BARE: u8 = 2;
pub const PRED_IT: u8 = 3;
pub const SPACE_NAME: u8 = 4;
pub const SPACE_FILTER: u8 = 5;
pub const PROP_LINK: u8 = 6;
pub const PRED_IT_LINKED: u8 = 7;
pub const PRED_INITIAL: u8 = 8;
pub const SPACE_LINK: u8 = 9;
pub const SPACE_PROOFS: u8 = 10;
pub const ARG_LINK: u8 = 11;
pub const STEP_HEAD: u8 = 12;
pub const ASKED: u8 = 13;
pub const CONDITIONS: u8 = 14;

/// A slot: its kind, the root of the page (0 for a kind that does not depend on it) and what it
/// is about (a property, space or theorem; then a truth value or a second record).
#[derive(Clone, Copy, PartialEq, Eq, Hash, Debug)]
pub struct Slot(pub u64);

impl Slot {
    pub fn new(kind: u8, root: u8, a: u32, b: u32) -> Slot {
        let root = if kind >= PROP_LINK { root } else { 0 };
        Slot((kind as u64) << 56 | (root as u64) << 48 | (a as u64 & 0xff_ffff) << 24 | (b as u64 & 0xff_ffff))
    }
    pub fn kind(self) -> u8 {
        (self.0 >> 56) as u8
    }
    pub fn root(self) -> u8 {
        (self.0 >> 48) as u8
    }
    pub fn a(self) -> u32 {
        (self.0 >> 24) as u32 & 0xff_ffff
    }
    pub fn b(self) -> u32 {
        self.0 as u32 & 0xff_ffff
    }
}

/// A premise of a step: the space and the property it is about, and the value.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub struct Premise {
    pub space: u32,
    pub property: u32,
    pub value: bool,
}

#[derive(Clone, Copy, Default, Debug)]
pub struct Cell {
    pub value: u8,
    pub flags: u8,
    /// the theorem of the last step of a derived value
    pub theorem: u32,
    /// its premises, in [`Table::premises`]
    pub premises: (u32, u32),
}

impl Cell {
    fn has(&self, flag: u8) -> bool {
        self.flags & flag != 0
    }
}

pub struct Space {
    /// its id, escaped
    pub id: String,
    /// a member of a family: its sections are on the family's page, their ids prefixed
    pub member: bool,
}

/// The markup every item of a kind has.
pub struct Fixed {
    /// `Site.value_html` of true, false, independent, unknown
    pub values: [String; 4],
    /// the label of what is not formalised (a build with drafts)
    pub draft: String,
    /// the mark of a value shown for a member's example only
    pub witness_only: String,
}

/// What the builder has supplied so far.
#[derive(Default)]
pub struct Supplied {
    slots: FxHashMap<Slot, Box<str>>,
    /// how values are known: the text inside a sentence, and with a capital
    hows: Vec<[Box<str>; 2]>,
    /// for each cell, the number of how it is known, plus one (0: not asked yet)
    cell_how: Vec<u32>,
    /// the reasons that are the same for every space with the same step: by theorem and premises
    reasons: FxHashMap<Box<[u32]>, u32>,
    how_numbers: FxHashMap<Box<str>, u32>,
}

impl Supplied {
    /// How many texts of how values are known, and how many slots, are held.
    pub fn counts(&self) -> (usize, usize) {
        (self.hows.len(), self.slots.len())
    }
}

/// What a page needs that the builder has not supplied.
#[derive(Clone, Copy, PartialEq, Eq, Hash, Debug)]
pub enum Missing {
    Slot(Slot),
    /// the reason of the derived value of this cell
    Reason(u32),
}

pub struct Table {
    pub spaces: Vec<Space>,
    /// the ids of the properties, escaped: those of the tables, in their order, then the others
    pub properties: Vec<String>,
    /// how many of them the tables have
    pub main: usize,
    /// the spaces in the order of the lists
    pub space_order: Vec<u32>,
    /// the cell of each space and property (`space * properties.len() + property`)
    pub cells: Vec<Cell>,
    pub premises: Vec<Premise>,
    /// for each space, the secondary properties its Facts section lists, and those it shows a
    /// proof section for
    pub listed: Vec<Vec<u32>>,
    pub shown: Vec<Vec<u32>>,
    /// for each theorem: whether the reason of a step by it that is all about the space itself
    /// reads the same for every space, and whether it has side conditions
    pub theorem_own: Vec<bool>,
    pub theorem_conditions: Vec<bool>,
    /// the cells each theorem gives, in the order of the lists
    pub derived: Vec<Vec<u32>>,
    pub fixed: Fixed,
    pub drafts: bool,
    pub supplied: RwLock<Supplied>,
}

/// A part of a page made of the table.
pub enum Spec {
    /// the rows of the table of a space's properties
    Rows { space: u32 },
    /// the items of the list of a space's facts
    Facts { space: u32 },
    /// The sections of a space's proofs. `own`: for the sections the builder writes part of, by
    /// their place among the sections, how the value is known (its cases, or that it is proved
    /// directly) and the recorded proof.
    Proofs { space: u32, own: Vec<(u32, Option<String>, Option<String>)> },
    /// the rows of the table of a property's value on every space
    Column { property: u32 },
    /// the spaces whose facts give a secondary property this value
    FactSpaces { property: u32, value: bool },
    /// the values a theorem gives
    Derived { theorem: u32 },
}

/// Where the markup goes: written, or only looked through for what is missing.
pub trait Sink {
    fn text(&mut self, s: &str);
    fn slot(&mut self, slot: Slot);
    /// how the cell is known, with a capital or not
    fn how(&mut self, cell: u32, capital: bool);
}

struct Writer<'a, W: Write> {
    supplied: &'a Supplied,
    out: &'a mut W,
    result: std::fmt::Result,
}

impl<W: Write> Sink for Writer<'_, W> {
    fn text(&mut self, s: &str) {
        if self.result.is_ok() {
            self.result = self.out.write_str(s);
        }
    }
    fn slot(&mut self, slot: Slot) {
        if let Some(s) = self.supplied.slots.get(&slot) {
            self.text(s);
        }
    }
    fn how(&mut self, cell: u32, capital: bool) {
        let n = self.supplied.cell_how.get(cell as usize).copied().unwrap_or(0);
        if n > 0 {
            self.text(&self.supplied.hows[n as usize - 1][capital as usize]);
        }
    }
}

struct Needs<'a> {
    supplied: &'a Supplied,
    seen: FxHashSet<Missing>,
    missing: Vec<Missing>,
}

impl Sink for Needs<'_> {
    fn text(&mut self, _: &str) {}
    fn slot(&mut self, slot: Slot) {
        if !self.supplied.slots.contains_key(&slot) && self.seen.insert(Missing::Slot(slot)) {
            self.missing.push(Missing::Slot(slot));
        }
    }
    fn how(&mut self, cell: u32, _: bool) {
        if self.supplied.cell_how.get(cell as usize).copied().unwrap_or(0) == 0
            && self.seen.insert(Missing::Reason(cell))
        {
            self.missing.push(Missing::Reason(cell));
        }
    }
}

/// `markupsafe.escape` of a string.
pub fn escape(s: &str) -> String {
    let mut out = String::with_capacity(s.len());
    for c in s.chars() {
        match c {
            '&' => out.push_str("&amp;"),
            '<' => out.push_str("&lt;"),
            '>' => out.push_str("&gt;"),
            '\'' => out.push_str("&#39;"),
            '"' => out.push_str("&#34;"),
            c => out.push(c),
        }
    }
    out
}

impl Table {
    /// Start what the builder supplies: the fixed ways a value is known (`hows`: inside a
    /// sentence, and with a capital), which the cells without a reason have from the start
    /// (`cell_how`: the number of one, or [`NONE`] for a derived value, whose reason is asked for
    /// when a page shows it).
    pub fn start(&self, hows: Vec<[String; 2]>, cell_how: Vec<u32>) {
        let mut supplied = self.supplied.write().unwrap();
        supplied.hows = hows.into_iter().map(|[a, b]| [a.into(), b.into()]).collect();
        supplied.cell_how = cell_how.into_iter().map(|n| if n == NONE { 0 } else { n + 1 }).collect();
    }

    pub fn cell_index(&self, space: u32, property: u32) -> u32 {
        space * self.properties.len() as u32 + property
    }

    pub fn cell(&self, space: u32, property: u32) -> Cell {
        self.cells[self.cell_index(space, property) as usize]
    }

    /// The space and the property of a cell.
    pub fn cell_of(&self, cell: u32) -> (u32, u32) {
        let n = self.properties.len() as u32;
        (cell / n, cell % n)
    }

    pub fn premises_of(&self, cell: &Cell) -> &[Premise] {
        &self.premises[cell.premises.0 as usize..(cell.premises.0 + cell.premises.1) as usize]
    }

    /// The properties a space has a proof section for, in the order of the sections.
    pub fn sections(&self, space: u32) -> impl Iterator<Item = u32> + '_ {
        (0..self.main as u32).chain(self.shown[space as usize].iter().copied())
    }

    /// What names the reason of a derived value among those that read the same for every space:
    /// the theorem of its last step and the premises, for a step all about the space itself by
    /// a theorem whose side conditions are the space's (`Site._reason_of`).
    pub fn reason_key(&self, cell: u32) -> Option<Box<[u32]>> {
        let (space, _) = self.cell_of(cell);
        let c = &self.cells[cell as usize];
        if c.theorem == NONE || !self.theorem_own[c.theorem as usize] {
            return None;
        }
        let premises = self.premises_of(c);
        if premises.iter().any(|x| x.space != space) {
            return None;
        }
        let mut key = Vec::with_capacity(premises.len() + 1);
        key.push(c.theorem);
        key.extend(premises.iter().map(|x| x.property << 1 | x.value as u32));
        Some(key.into())
    }

    /// The number of the reason known by `key`, if a page has asked for one.
    pub fn known_reason(&self, key: &[u32]) -> Option<u32> {
        self.supplied.read().unwrap().reasons.get(key).copied()
    }

    /// Record what the builder supplied: slots; reasons of cells, each a known one (its number)
    /// or its text (inside a sentence, and with a capital) and what names it for other spaces.
    pub fn supply(
        &self,
        slots: Vec<(Slot, String)>,
        reasons: Vec<(u32, Result<u32, ([String; 2], Option<Box<[u32]>>)>)>,
    ) {
        if slots.is_empty() && reasons.is_empty() {
            return;
        }
        let mut supplied = self.supplied.write().unwrap();
        let supplied = &mut *supplied;
        for (slot, s) in slots {
            supplied.slots.insert(slot, s.into());
        }
        for (cell, reason) in reasons {
            let n = match reason {
                Ok(n) => n,
                Err(([plain, capital], key)) => {
                    // (one text for every cell with these words)
                    let joined: Box<str> = format!("{plain}\u{0}{capital}").into();
                    let n = match supplied.how_numbers.get(&joined) {
                        Some(&n) => n,
                        None => {
                            let n = supplied.hows.len() as u32;
                            supplied.hows.push([plain.into(), capital.into()]);
                            supplied.how_numbers.insert(joined, n);
                            n
                        }
                    };
                    if let Some(key) = key {
                        supplied.reasons.insert(key, n);
                    }
                    n
                }
            };
            supplied.cell_how[cell as usize] = n + 1;
        }
    }

    /// What `spec` needs, on a page with this root, that the builder has not supplied yet, in
    /// the order the page shows it.
    pub fn missing(&self, spec: &Spec, root: u8) -> Vec<Missing> {
        let supplied = self.supplied.read().unwrap();
        let mut needs = Needs { supplied: &supplied, seen: Default::default(), missing: Vec::new() };
        self.emit(spec, root, &mut needs);
        needs.missing
    }

    /// The markup of `spec` on a page with this root (everything it needs supplied).
    pub fn write<W: Write>(&self, spec: &Spec, root: u8, out: &mut W) -> std::fmt::Result {
        let supplied = self.supplied.read().unwrap();
        let mut writer = Writer { supplied: &supplied, out, result: Ok(()) };
        self.emit(spec, root, &mut writer);
        writer.result
    }

    fn draft<S: Sink>(&self, cell: &Cell, sink: &mut S) {
        if self.drafts && !cell.has(LEAN) {
            sink.text(&self.fixed.draft);
        }
    }

    fn witness_only<S: Sink>(&self, cell: &Cell, sink: &mut S) {
        if cell.has(WITNESS_ONLY) {
            sink.text(&self.fixed.witness_only);
        }
    }

    /// The id of a property's section of a space's page.
    fn at<S: Sink>(&self, space: u32, property: u32, sink: &mut S) {
        let sp = &self.spaces[space as usize];
        if sp.member {
            sink.text("m-");
            sink.text(&sp.id);
            sink.text("-");
        }
        sink.text("p-");
        sink.text(&self.properties[property as usize]);
    }

    fn emit<S: Sink>(&self, spec: &Spec, root: u8, sink: &mut S) {
        match spec {
            Spec::Rows { space } => self.rows(*space, sink),
            Spec::Facts { space } => self.facts(*space, root, sink),
            Spec::Proofs { space, own } => self.proofs(*space, own, root, sink),
            Spec::Column { property } => self.column(*property, root, sink),
            Spec::FactSpaces { property, value } => self.fact_spaces(*property, *value, root, sink),
            Spec::Derived { theorem } => self.derived_items(*theorem, root, sink),
        }
    }

    /// `_SpaceCells.rows`.
    fn rows<S: Sink>(&self, space: u32, sink: &mut S) {
        for p in 0..self.main as u32 {
            let index = self.cell_index(space, p);
            let cell = &self.cells[index as usize];
            sink.text("      <tr><th scope=\"row\"><a href=\"#");
            self.at(space, p, sink);
            sink.text("\">");
            sink.slot(Slot::new(PROP_NAME, 0, p, 0));
            sink.text("</a></th>\n      <td>");
            sink.text(&self.fixed.values[cell.value as usize]);
            sink.text("</td>\n      <td>");
            if !cell.has(DERIVATION) && cell.value != INDEPENDENT && !cell.has(EXPLAINED) {
                sink.how(index, true);
            } else {
                sink.text("<a href=\"#");
                self.at(space, p, sink);
                sink.text("\">");
                sink.how(index, true);
                sink.text("</a>");
                if !cell.has(EXPLAINED) {
                    self.draft(cell, sink);
                }
            }
            sink.text("\n");
            self.witness_only(cell, sink);
            sink.text("</td></tr>\n");
        }
    }

    /// `_SpaceCells.facts`.
    fn facts<S: Sink>(&self, space: u32, root: u8, sink: &mut S) {
        for &p in &self.listed[space as usize] {
            let index = self.cell_index(space, p);
            let cell = &self.cells[index as usize];
            sink.text("    <li>");
            if cell.value == UNKNOWN {
                sink.text("Whether ");
                sink.slot(Slot::new(PRED_IT_LINKED, root, p, 0));
            } else {
                sink.slot(Slot::new(PRED_INITIAL, root, p, (cell.value != FALSE) as u32));
            }
            if cell.value == INDEPENDENT {
                sink.text(" (independent of ZFC)");
            }
            sink.text(" — <a href=\"#");
            self.at(space, p, sink);
            sink.text("\">");
            sink.how(index, false);
            sink.text("</a>");
            self.draft(cell, sink);
            self.witness_only(cell, sink);
            sink.text("</li>\n");
        }
    }

    /// `_SpaceCells.proofs`.
    fn proofs<S: Sink>(&self, space: u32, own: &[(u32, Option<String>, Option<String>)], root: u8, sink: &mut S) {
        let h = if self.spaces[space as usize].member { "h4" } else { "h3" };
        let mut own = own.iter().peekable();
        for (place, p) in self.sections(space).enumerate() {
            let index = self.cell_index(space, p);
            let cell = &self.cells[index as usize];
            let known = cell.value != UNKNOWN;
            let (how, body) = match own.peek() {
                Some((at, how, body)) if *at as usize == place => {
                    own.next();
                    (how.as_deref(), body.as_deref())
                }
                _ => (None, None),
            };
            // the start of the section (`_open`)
            sink.text("  <section class=\"cell-detail\" id=\"");
            self.at(space, p, sink);
            sink.text("\" aria-labelledby=\"");
            self.at(space, p, sink);
            sink.text("-h\">\n");
            if known {
                sink.text("<details class=\"derivation\"><summary>");
            }
            sink.text("    <");
            sink.text(h);
            sink.text(" id=\"");
            self.at(space, p, sink);
            sink.text("-h\">");
            sink.slot(Slot::new(PROP_LINK, root, p, 0));
            sink.text(": ");
            sink.text(&self.fixed.values[cell.value as usize]);
            sink.text(" ");
            self.draft(cell, sink);
            self.witness_only(cell, sink);
            sink.text("</");
            sink.text(h);
            sink.text(">\n");
            if known {
                sink.text("</summary>");
            }
            // how the value is known
            if let Some(how) = how {
                sink.text(how);
            } else if !cell.has(DERIVATION) {
                if cell.has(EXPLAINED) {
                    sink.slot(Slot::new(ASKED, root, space, p));
                } else {
                    sink.text("      <p class=\"how\">Currently unknown here. No verified value is recorded.</p>\n");
                }
            } else if !cell.has(ASSERTED) {
                self.step(space, index, cell, root, sink);
                sink.text("      </ul>\n");
            }
            if let Some(body) = body {
                sink.text(body);
            }
            sink.text(if known { "</details>  </section>\n" } else { "  </section>\n" });
        }
    }

    /// `_SpaceCells._step`: the last step of a derived value.
    fn step<S: Sink>(&self, space: u32, index: u32, cell: &Cell, root: u8, sink: &mut S) {
        sink.slot(Slot::new(STEP_HEAD, root, cell.theorem, 0));
        if self.theorem_conditions[cell.theorem as usize] {
            let (s, p) = self.cell_of(index);
            sink.slot(Slot::new(CONDITIONS, root, s, p));
        }
        let premises = self.premises_of(cell);
        for (k, x) in premises.iter().enumerate() {
            if premises[..k].contains(x) {
                continue; // (a premise is shown once)
            }
            let pc_index = self.cell_index(x.space, x.property);
            let pc = &self.cells[pc_index as usize];
            if x.space == space {
                sink.text("        <li><a href=\"#");
                self.at(space, x.property, sink);
                sink.text("\">");
                sink.slot(Slot::new(PRED_THIS, 0, x.property, x.value as u32));
            } else {
                sink.text("        <li>");
                sink.slot(Slot::new(ARG_LINK, root, x.space, 0));
                sink.text(" <a href=\"");
                sink.slot(Slot::new(SPACE_PROOFS, root, x.space, 0));
                sink.text(&self.properties[x.property as usize]);
                sink.text("\">");
                sink.slot(Slot::new(PRED_BARE, 0, x.property, x.value as u32));
            }
            sink.text("</a> ");
            self.draft(pc, sink);
            sink.text(" <span class=\"muted\">(");
            sink.how(pc_index, false);
            sink.text(")</span></li>\n");
        }
    }

    /// `views._column_rows`.
    fn column<S: Sink>(&self, property: u32, root: u8, sink: &mut S) {
        let id = &self.properties[property as usize];
        for &space in &self.space_order {
            let index = self.cell_index(space, property);
            let cell = &self.cells[index as usize];
            sink.text("      <tr data-filter=\"");
            sink.slot(Slot::new(SPACE_FILTER, 0, space, 0));
            sink.text("\"><th scope=\"row\"><a href=\"");
            sink.slot(Slot::new(SPACE_PROOFS, root, space, 0));
            sink.text(id);
            sink.text("\">");
            sink.slot(Slot::new(SPACE_NAME, 0, space, 0));
            sink.text("</a></th>\n      <td>");
            sink.text(&self.fixed.values[cell.value as usize]);
            if !cell.has(DERIVATION) && cell.value != INDEPENDENT && !cell.has(EXPLAINED) {
                sink.text("</td>\n      <td>");
                sink.how(index, true);
            } else {
                sink.text("</td>\n      <td><a href=\"");
                sink.slot(Slot::new(SPACE_PROOFS, root, space, 0));
                sink.text(id);
                sink.text("\">");
                sink.how(index, true);
                sink.text("</a>");
                if !cell.has(EXPLAINED) {
                    self.draft(cell, sink);
                }
            }
            sink.text("\n</td>\n      </tr>\n");
        }
    }

    /// The spaces whose Facts section lists `property` with `value`, in the order of the lists
    /// (`Site.spaces_with_fact`).
    pub fn spaces_with_fact(&self, property: u32, value: bool) -> impl Iterator<Item = u32> + '_ {
        let wanted = if value { TRUE } else { FALSE };
        self.space_order.iter().copied().filter(move |&s| {
            self.listed[s as usize].contains(&property) && self.cell(s, property).value == wanted
        })
    }

    /// `views._fact_spaces`.
    fn fact_spaces<S: Sink>(&self, property: u32, value: bool, root: u8, sink: &mut S) {
        let id = &self.properties[property as usize];
        for space in self.spaces_with_fact(property, value) {
            let index = self.cell_index(space, property);
            let cell = &self.cells[index as usize];
            sink.text("<li><a href=\"");
            sink.slot(Slot::new(SPACE_PROOFS, root, space, 0));
            sink.text(id);
            sink.text("\">");
            sink.slot(Slot::new(SPACE_NAME, 0, space, 0));
            sink.text("</a>");
            if value {
                sink.text(" <span class=\"muted\">(");
                sink.how(index, false);
                sink.text(")</span>");
            }
            self.draft(cell, sink);
            sink.text("</li>");
        }
    }

    /// The values a theorem gives (the `derived` of `views.theorem_view`).
    fn derived_items<S: Sink>(&self, theorem: u32, root: u8, sink: &mut S) {
        for &index in &self.derived[theorem as usize] {
            let (space, p) = self.cell_of(index);
            let cell = &self.cells[index as usize];
            sink.text("    <li>");
            sink.slot(Slot::new(SPACE_LINK, root, space, 0));
            sink.text(": <a href=\"");
            sink.slot(Slot::new(SPACE_PROOFS, root, space, 0));
            sink.text(&self.properties[p as usize]);
            sink.text("\">");
            sink.slot(Slot::new(PRED_IT, 0, p, (cell.value == TRUE) as u32));
            sink.text("</a> ");
            self.draft(cell, sink);
            sink.text("</li>\n");
        }
    }

    /// The cells each theorem gives: those of the tables and of the facts shown, by space and
    /// then by property, in the order of the lists (`Site._theorem_uses_index`). Set once the
    /// cells are.
    pub fn index_derived(&mut self, theorems: usize) {
        let n = self.properties.len() as u32;
        let mut rank = vec![0u32; self.spaces.len()];
        for (k, &s) in self.space_order.iter().enumerate() {
            rank[s as usize] = k as u32;
        }
        let mut derived: Vec<Vec<u32>> = vec![Vec::new(); theorems];
        for space in 0..self.spaces.len() as u32 {
            for p in self.sections(space) {
                let index = self.cell_index(space, p);
                let cell = &self.cells[index as usize];
                if cell.has(PRESENT) && cell.theorem != NONE {
                    derived[cell.theorem as usize].push(index);
                }
            }
        }
        for cells in &mut derived {
            cells.sort_by_key(|&index| (rank[(index / n) as usize], index % n));
        }
        self.derived = derived;
    }
}

/// The markup of a part of a page, for the template that prints it.
pub struct Markup {
    pub table: std::sync::Arc<Table>,
    pub spec: Spec,
    pub root: u8,
}

impl std::fmt::Debug for Markup {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str("<markup of cells>")
    }
}

impl minijinja::value::Object for Markup {
    fn is_true(self: &std::sync::Arc<Self>) -> bool {
        true
    }

    fn render(self: &std::sync::Arc<Self>, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        self.table.write(&self.spec, self.root, f)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn table() -> Table {
        let cells = vec![
            // space 0: p (derived from q), q (asserted)
            Cell { value: TRUE, flags: PRESENT | LEAN | DERIVATION, theorem: 0, premises: (0, 2) },
            Cell { value: FALSE, flags: PRESENT | DERIVATION | ASSERTED, theorem: NONE, premises: (0, 0) },
        ];
        let mut t = Table {
            spaces: vec![Space { id: "s".into(), member: false }],
            properties: vec!["p".into(), "q".into()],
            main: 1,
            space_order: vec![0],
            cells,
            premises: vec![Premise { space: 0, property: 1, value: false }; 2],
            listed: vec![vec![1]],
            shown: vec![vec![1]],
            theorem_own: vec![true],
            theorem_conditions: vec![false],
            derived: Vec::new(),
            fixed: Fixed {
                values: ["T".into(), "F".into(), "I".into(), "U".into()],
                draft: "<draft>".into(),
                witness_only: String::new(),
            },
            drafts: true,
            supplied: Default::default(),
        };
        t.index_derived(1);
        t.start(vec![["directly".into(), "Directly".into()]], vec![NONE, 0]);
        t
    }

    #[test]
    fn missing_then_written() {
        let t = table();
        let spec = Spec::Proofs { space: 0, own: vec![(1, Some("<how>".into()), Some("<body>".into()))] };
        let missing = t.missing(&spec, 0);
        assert_eq!(
            missing,
            vec![
                Missing::Slot(Slot::new(PROP_LINK, 0, 0, 0)),
                Missing::Slot(Slot::new(STEP_HEAD, 0, 0, 0)),
                Missing::Slot(Slot::new(PRED_THIS, 0, 1, 0)),
                Missing::Slot(Slot::new(PROP_LINK, 0, 1, 0)),
            ]
        );
        assert_eq!(t.reason_key(0).as_deref(), Some(&[0u32, 2, 2][..]));
        t.supply(
            vec![
                (Slot::new(PROP_LINK, 0, 0, 0), "P".into()),
                (Slot::new(PROP_LINK, 0, 1, 0), "Q".into()),
                (Slot::new(STEP_HEAD, 0, 0, 0), "<step>".into()),
                (Slot::new(PRED_THIS, 0, 1, 0), "is not q".into()),
            ],
            vec![(0, Err((["because".into(), "Because".into()], t.reason_key(0))))],
        );
        assert!(t.missing(&spec, 0).is_empty());
        assert_eq!(t.known_reason(&[0, 2, 2]), Some(1));
        let mut out = String::new();
        t.write(&spec, 0, &mut out).unwrap();
        assert_eq!(
            out,
            "  <section class=\"cell-detail\" id=\"p-p\" aria-labelledby=\"p-p-h\">\n\
             <details class=\"derivation\"><summary>    <h3 id=\"p-p-h\">P: T </h3>\n</summary>\
             <step>        <li><a href=\"#p-q\">is not q</a> <draft> <span class=\"muted\">(directly)</span></li>\n\
             \x20     </ul>\n</details>  </section>\n\
             \x20 <section class=\"cell-detail\" id=\"p-q\" aria-labelledby=\"p-q-h\">\n\
             <details class=\"derivation\"><summary>    <h3 id=\"p-q-h\">Q: F <draft></h3>\n</summary>\
             <how><body></details>  </section>\n"
        );
        let mut out = String::new();
        t.write(&Spec::Derived { theorem: 0 }, 0, &mut out).unwrap();
        assert_eq!(out, "    <li>: <a href=\"p\"></a> </li>\n");
    }

    #[test]
    fn escapes_as_markupsafe() {
        assert_eq!(escape("a<b>&'\"é"), "a&lt;b&gt;&amp;&#39;&#34;é");
    }
}
