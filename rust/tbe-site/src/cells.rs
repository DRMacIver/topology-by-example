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
use std::sync::atomic::Ordering;
use std::sync::RwLock;

use rustc_hash::{FxHashMap, FxHashSet};
use tbe_kernels::htmlscan::{vouch_inline, Region};

use crate::engine::{has_math, DirDedup};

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
pub const CONDITIONS_THM: u8 = 15;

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

type VouchedLinks = Option<Box<[(Box<str>, u32)]>>;

fn is_plain_attr(s: &str) -> bool {
    !s.bytes().any(|b| matches!(b, b'&' | b'<' | b'>' | b'"' | b'\r' | b'\n' | b'{' | b'%'))
}

fn vouch_links(s: &str) -> VouchedLinks {
    vouch_inline(s).map(|ls| ls.into_iter().map(|(h, o)| (h.into_boxed_str(), o)).collect())
}

fn vouch_slot(slot: Slot, s: &str) -> VouchedLinks {
    match slot.kind() {
        SPACE_PROOFS | SPACE_FILTER => {
            if is_plain_attr(s) {
                Some(Box::new([]))
            } else {
                None
            }
        }
        STEP_HEAD => {
            // STEP_HEAD opens `<ul class="premises">\n`, closed by `</ul>` in `proofs`.
            let mut closed = String::with_capacity(s.len() + 5);
            closed.push_str(s);
            closed.push_str("</ul>");
            vouch_links(&closed)
        }
        _ => vouch_links(s),
    }
}

struct SlotEntry {
    html: Box<str>,
    links: VouchedLinks,
    has_math: bool,
    all_dedup: bool,
}

struct HowEntry {
    html: [Box<str>; 2],
    links: [VouchedLinks; 2],
    has_math: [bool; 2],
    all_dedup: [bool; 2],
}

/// What the builder has supplied so far.
#[derive(Default)]
pub struct Supplied {
    slots: FxHashMap<Slot, u32>,
    slot_entries: Vec<SlotEntry>,
    /// Flat O(1) lookup tables (1-based index into `slot_entries`, 0 = absent) for high-frequency
    /// slots at roots 0 and 1 (and root-independent slots), avoiding millions of FxHashMap lookups.
    flat_prop_name: Vec<u32>,
    flat_pred_this: Vec<u32>,
    flat_pred_bare: Vec<u32>,
    flat_pred_it: Vec<u32>,
    flat_space_name: Vec<u32>,
    flat_space_filter: Vec<u32>,
    flat_prop_link: [Vec<u32>; 2],
    flat_pred_it_linked: [Vec<u32>; 2],
    flat_pred_initial: [Vec<u32>; 2],
    flat_space_link: [Vec<u32>; 2],
    flat_space_proofs: [Vec<u32>; 2],
    flat_arg_link: [Vec<u32>; 2],
    flat_step_head: [Vec<u32>; 2],
    prop_plain_attr: Vec<bool>,
    space_plain_attr: Vec<bool>,
    all_props_plain: bool,
    prop_p_id: Vec<Box<str>>,
    prop_ph_id: Vec<Box<str>>,
    /// how values are known: the text inside a sentence, and with a capital
    hows: Vec<HowEntry>,
    /// for each cell, the number of how it is known, plus one (0: not asked yet)
    cell_how: Vec<u32>,
    /// the reasons that are the same for every space with the same step: by theorem and premises
    reasons: FxHashMap<Box<[u32]>, u32>,
    how_numbers: FxHashMap<Box<str>, u32>,
    fixed_values_links: [VouchedLinks; 4],
    fixed_draft_links: VouchedLinks,
    fixed_witness_links: VouchedLinks,
    fixed_has_math: bool,
    any_math: bool,
}

impl Supplied {
    /// How many texts of how values are known, and how many slots, are held.
    pub fn counts(&self) -> (usize, usize) {
        (self.hows.len(), self.slots.len())
    }

    #[inline]
    fn flat_index(&self, slot: Slot) -> Option<u32> {
        let kind = slot.kind();
        let a = slot.a() as usize;
        let r = slot.root() as usize;
        let idx = match kind {
            PROP_NAME => self.flat_prop_name.get(a).copied(),
            PRED_THIS => self.flat_pred_this.get((a << 1) | (slot.b() as usize & 1)).copied(),
            PRED_BARE => self.flat_pred_bare.get((a << 1) | (slot.b() as usize & 1)).copied(),
            PRED_IT => self.flat_pred_it.get((a << 1) | (slot.b() as usize & 1)).copied(),
            SPACE_NAME => self.flat_space_name.get(a).copied(),
            SPACE_FILTER => self.flat_space_filter.get(a).copied(),
            PROP_LINK if r < 2 => self.flat_prop_link[r].get(a).copied(),
            PRED_IT_LINKED if r < 2 => self.flat_pred_it_linked[r].get(a).copied(),
            PRED_INITIAL if r < 2 => self.flat_pred_initial[r].get((a << 1) | (slot.b() as usize & 1)).copied(),
            SPACE_LINK if r < 2 => self.flat_space_link[r].get(a).copied(),
            SPACE_PROOFS if r < 2 => self.flat_space_proofs[r].get(a).copied(),
            ARG_LINK if r < 2 => self.flat_arg_link[r].get(a).copied(),
            STEP_HEAD if r < 2 => self.flat_step_head[r].get(a).copied(),
            _ => None,
        };
        idx
    }

    #[inline]
    fn get_slot_idx(&self, slot: Slot) -> Option<(u32, &SlotEntry)> {
        if let Some(i) = self.flat_index(slot) {
            return if i > 0 {
                let idx = i - 1;
                Some((idx, &self.slot_entries[idx as usize]))
            } else {
                None
            };
        }
        self.slots.get(&slot).map(|&i| {
            let idx = i - 1;
            (idx, &self.slot_entries[idx as usize])
        })
    }

    #[inline]
    fn get_slot(&self, slot: Slot) -> Option<&SlotEntry> {
        self.get_slot_idx(slot).map(|(_, e)| e)
    }

    #[inline]
    fn has_slot(&self, slot: Slot) -> bool {
        if let Some(i) = self.flat_index(slot) {
            return i > 0;
        }
        self.slots.contains_key(&slot)
    }

    fn set_flat(&mut self, slot: Slot, id1: u32) {
        let kind = slot.kind();
        let a = slot.a() as usize;
        let r = slot.root() as usize;
        let slot_mut = match kind {
            PROP_NAME => self.flat_prop_name.get_mut(a),
            PRED_THIS => self.flat_pred_this.get_mut((a << 1) | (slot.b() as usize & 1)),
            PRED_BARE => self.flat_pred_bare.get_mut((a << 1) | (slot.b() as usize & 1)),
            PRED_IT => self.flat_pred_it.get_mut((a << 1) | (slot.b() as usize & 1)),
            SPACE_NAME => self.flat_space_name.get_mut(a),
            SPACE_FILTER => self.flat_space_filter.get_mut(a),
            PROP_LINK if r < 2 => self.flat_prop_link[r].get_mut(a),
            PRED_IT_LINKED if r < 2 => self.flat_pred_it_linked[r].get_mut(a),
            PRED_INITIAL if r < 2 => self.flat_pred_initial[r].get_mut((a << 1) | (slot.b() as usize & 1)),
            SPACE_LINK if r < 2 => self.flat_space_link[r].get_mut(a),
            SPACE_PROOFS if r < 2 => self.flat_space_proofs[r].get_mut(a),
            ARG_LINK if r < 2 => self.flat_arg_link[r].get_mut(a),
            STEP_HEAD if r < 2 => self.flat_step_head[r].get_mut(a),
            _ => None,
        };
        if let Some(cell) = slot_mut {
            *cell = id1;
        }
    }
}

/// What the builder supplies for a missing cell reason in [`Table::supply_with_aliases`].
pub enum ReasonSupply {
    Known(u32),
    Alias(usize),
    New([String; 2], Option<Box<[u32]>>),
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
    /// reads the same for every space, and its side-condition mode (0: none, 1: by space+theorem,
    /// 2: by space+property for transfer theorems with `forward_lean`)
    pub theorem_own: Vec<bool>,
    pub theorem_conditions: Vec<u8>,
    /// the cells each theorem gives, in the order of the lists
    pub derived: Vec<Vec<u32>>,
    /// for each value (false = 0, true = 1) and each property, the spaces whose Facts section
    /// lists that property with that value, in `space_order`
    pub fact_spaces: [Vec<Vec<u32>>; 2],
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
    wrote_math: bool,
}

impl<W: Write> Sink for Writer<'_, W> {
    fn text(&mut self, s: &str) {
        if self.result.is_ok() {
            self.result = self.out.write_str(s);
        }
    }
    fn slot(&mut self, slot: Slot) {
        if let Some(entry) = self.supplied.get_slot(slot) {
            self.wrote_math |= entry.has_math;
            self.text(&entry.html);
        }
    }
    fn how(&mut self, cell: u32, capital: bool) {
        let n = self.supplied.cell_how.get(cell as usize).copied().unwrap_or(0);
        if n > 0 {
            let entry = &self.supplied.hows[n as usize - 1];
            self.wrote_math |= entry.has_math[capital as usize];
            self.text(&entry.html[capital as usize]);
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
        if !self.supplied.has_slot(slot) && self.seen.insert(Missing::Slot(slot)) {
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
        let fixed_math = self.fixed.values.iter().any(|s| has_math(s))
            || has_math(&self.fixed.draft)
            || has_math(&self.fixed.witness_only);
        supplied.fixed_has_math = fixed_math;
        let mut any_math = fixed_math;
        supplied.hows = hows
            .into_iter()
            .map(|[a, b]| {
                let ma = has_math(&a);
                let mb = has_math(&b);
                any_math |= ma || mb;
                let la = vouch_links(&a);
                let lb = vouch_links(&b);
                let da = la.as_ref().is_some_and(|ls| {
                    ls.iter().all(|(h, _)| !h.is_empty() && !h.starts_with('#') && !h.starts_with('?'))
                });
                let db = lb.as_ref().is_some_and(|ls| {
                    ls.iter().all(|(h, _)| !h.is_empty() && !h.starts_with('#') && !h.starts_with('?'))
                });
                HowEntry {
                    html: [a.into(), b.into()],
                    links: [la, lb],
                    has_math: [ma, mb],
                    all_dedup: [da, db],
                }
            })
            .collect();
        supplied.any_math = any_math;
        supplied.cell_how = cell_how.into_iter().map(|n| if n == NONE { 0 } else { n + 1 }).collect();
        let np = self.properties.len();
        let ns = self.spaces.len();
        supplied.flat_prop_name = vec![0; np];
        supplied.flat_pred_this = vec![0; np * 2];
        supplied.flat_pred_bare = vec![0; np * 2];
        supplied.flat_pred_it = vec![0; np * 2];
        supplied.flat_space_name = vec![0; ns];
        supplied.flat_space_filter = vec![0; ns];
        supplied.flat_prop_link = [vec![0; np], vec![0; np]];
        supplied.flat_pred_it_linked = [vec![0; np], vec![0; np]];
        supplied.flat_pred_initial = [vec![0; np * 2], vec![0; np * 2]];
        supplied.flat_space_link = [vec![0; ns], vec![0; ns]];
        let nt = self.theorem_own.len();
        supplied.flat_space_proofs = [vec![0; ns], vec![0; ns]];
        supplied.flat_arg_link = [vec![0; ns], vec![0; ns]];
        supplied.flat_step_head = [vec![0; nt], vec![0; nt]];
        supplied.prop_plain_attr = self.properties.iter().map(|p| is_plain_attr(p)).collect();
        supplied.space_plain_attr = self.spaces.iter().map(|s| is_plain_attr(&s.id)).collect();
        supplied.all_props_plain = supplied.prop_plain_attr.iter().all(|&b| b);
        supplied.prop_p_id = self.properties.iter().map(|p| format!("p-{p}").into_boxed_str()).collect();
        supplied.prop_ph_id = self.properties.iter().map(|p| format!("p-{p}-h").into_boxed_str()).collect();
        supplied.fixed_values_links = std::array::from_fn(|i| vouch_links(&self.fixed.values[i]));
        supplied.fixed_draft_links = vouch_links(&self.fixed.draft);
        supplied.fixed_witness_links = vouch_links(&self.fixed.witness_only);
    }

    /// Whether any fixed string, supplied slot, or supplied reason contains a MathJax class marker.
    #[inline]
    pub fn has_math(&self) -> bool {
        self.supplied.read().unwrap().any_math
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

    /// Record what the builder supplied: slots; reasons of cells, each a known one (its number),
    /// a reference to an earlier entry in this same `reasons` slice (`Ok(Err(idx))`), or its text
    /// (inside a sentence, and with a capital) and what names it for other spaces.
    pub fn supply(
        &self,
        slots: Vec<(Slot, String)>,
        reasons: Vec<(u32, Result<u32, ([String; 2], Option<Box<[u32]>>)>)>,
    ) {
        self.supply_with_aliases(
            slots,
            reasons
                .into_iter()
                .map(|(c, r)| {
                    (
                        c,
                        match r {
                            Ok(n) => ReasonSupply::Known(n),
                            Err((words, key)) => ReasonSupply::New(words, key),
                        },
                    )
                })
                .collect(),
        );
    }

    pub fn supply_with_aliases(&self, slots: Vec<(Slot, String)>, reasons: Vec<(u32, ReasonSupply)>) {
        if slots.is_empty() && reasons.is_empty() {
            return;
        }
        let mut supplied = self.supplied.write().unwrap();
        let supplied = &mut *supplied;
        for (slot, s) in slots {
            let sm = has_math(&s);
            if sm && !supplied.any_math {
                supplied.any_math = true;
            }
            let v = vouch_slot(slot, &s);
            let all_dedup = v.as_ref().is_some_and(|ls| {
                ls.iter()
                    .all(|(h, _)| !h.is_empty() && !h.starts_with('#') && !h.starts_with('?'))
            });
            let entry = SlotEntry {
                html: s.into(),
                links: v,
                has_math: sm,
                all_dedup,
            };
            if let Some(&existing) = supplied.slots.get(&slot) {
                supplied.slot_entries[existing as usize - 1] = entry;
            } else {
                let id1 = (supplied.slot_entries.len() + 1) as u32;
                supplied.slot_entries.push(entry);
                supplied.slots.insert(slot, id1);
                supplied.set_flat(slot, id1);
            }
        }
        let mut assigned: Vec<u32> = Vec::with_capacity(reasons.len());
        for (cell, reason) in reasons {
            let n = match reason {
                ReasonSupply::Known(n) => n,
                ReasonSupply::Alias(idx) => assigned[idx],
                ReasonSupply::New([plain, capital], key) => {
                    // (one text for every cell with these words)
                    let joined: Box<str> = format!("{plain}\u{0}{capital}").into();
                    let n = match supplied.how_numbers.get(&joined) {
                        Some(&n) => n,
                        None => {
                            let mp = has_math(&plain);
                            let mc = has_math(&capital);
                            if (mp || mc) && !supplied.any_math {
                                supplied.any_math = true;
                            }
                            let n = supplied.hows.len() as u32;
                            let lp = vouch_links(&plain);
                            let lc = vouch_links(&capital);
                            let dp = lp.as_ref().is_some_and(|ls| {
                                ls.iter().all(|(h, _)| !h.is_empty() && !h.starts_with('#') && !h.starts_with('?'))
                            });
                            let dc = lc.as_ref().is_some_and(|ls| {
                                ls.iter().all(|(h, _)| !h.is_empty() && !h.starts_with('#') && !h.starts_with('?'))
                            });
                            supplied.hows.push(HowEntry {
                                html: [plain.into(), capital.into()],
                                links: [lp, lc],
                                has_math: [mp, mc],
                                all_dedup: [dp, dc],
                            });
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
            assigned.push(n);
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

    /// What every spec in `specs` needs, on a page with this root, deduplicated in one pass
    /// under a single read lock.
    pub fn missing_batch(&self, specs: &[Spec], root: u8) -> Vec<Missing> {
        let supplied = self.supplied.read().unwrap();
        let threads = tbe_kernels::par::thread_count(specs.len(), 8, 256);
        if threads <= 1 {
            let mut needs = Needs { supplied: &supplied, seen: Default::default(), missing: Vec::new() };
            for spec in specs {
                self.emit(spec, root, &mut needs);
            }
            return needs.missing;
        }
        let supplied_ref = &*supplied;
        let chunk_size = specs.len().div_ceil(threads);
        let parts: Vec<Vec<Missing>> = std::thread::scope(|s| {
            let handles: Vec<_> = specs
                .chunks(chunk_size)
                .map(|chunk| {
                    s.spawn(move || {
                        let mut needs = Needs {
                            supplied: supplied_ref,
                            seen: Default::default(),
                            missing: Vec::new(),
                        };
                        for spec in chunk {
                            self.emit(spec, root, &mut needs);
                        }
                        needs.missing
                    })
                })
                .collect();
            handles
                .into_iter()
                .map(|h| h.join().expect("missing_batch worker does not panic"))
                .collect()
        });
        let total: usize = parts.iter().map(Vec::len).sum();
        let mut seen: FxHashSet<Missing> = FxHashSet::with_capacity_and_hasher(total, Default::default());
        let mut out = Vec::with_capacity(total);
        for part in parts {
            for m in part {
                if seen.insert(m) {
                    out.push(m);
                }
            }
        }
        out
    }

    /// The markup of `spec` on a page with this root (everything it needs supplied).
    pub fn write<W: Write>(&self, spec: &Spec, root: u8, out: &mut W) -> std::fmt::Result {
        self.write_returning_math(spec, root, out).map(|_| ())
    }

    /// Like [`Table::write`], returning whether any emitted fixed string, slot, reason, or
    /// custom proof snippet contained a MathJax marker.
    pub fn write_returning_math<W: Write>(&self, spec: &Spec, root: u8, out: &mut W) -> Result<bool, std::fmt::Error> {
        let supplied = self.supplied.read().unwrap();
        let mut wrote_math = supplied.fixed_has_math;
        if let Spec::Proofs { own, .. } = spec {
            for (_, how, body) in own {
                if how.as_deref().is_some_and(has_math) || body.as_deref().is_some_and(has_math) {
                    wrote_math = true;
                    break;
                }
            }
        }
        let mut writer = Writer { supplied: &supplied, out, result: Ok(()), wrote_math };
        self.emit(spec, root, &mut writer);
        writer.result.map(|()| writer.wrote_math)
    }

    /// [`Table::write`] into `out` (which is empty), noting in `regions` each vouched stretch
    /// (starting at `<`, ending right after `>`) whose scan may be spared by `htmlscan::scan_with`.
    pub fn write_noting(
        &self,
        spec: &Spec,
        root: u8,
        out: &mut String,
        regions: &mut Vec<Region>,
    ) -> Result<bool, std::fmt::Error> {
        self.write_noting_dedup(spec, root, out, regions, None)
    }

    /// Like [`Table::write_noting`], skipping already-seen links per directory when `dedup` is `Some`.
    /// Returns whether any emitted fixed string, slot, or reason contained a MathJax marker.
    pub fn write_noting_dedup(
        &self,
        spec: &Spec,
        root: u8,
        out: &mut String,
        regions: &mut Vec<Region>,
        dedup: Option<&mut DirDedup>,
    ) -> Result<bool, std::fmt::Error> {
        let supplied = self.supplied.read().unwrap();
        let mut wrote_math = supplied.fixed_has_math;
        if let Spec::Proofs { own, .. } = spec {
            if !wrote_math {
                for (_, how, body) in own {
                    if how.as_deref().is_some_and(has_math) || body.as_deref().is_some_and(has_math) {
                        wrote_math = true;
                        break;
                    }
                }
            }
        }
        let mut n = Noter {
            table: self,
            table_ptr: self as *const Self as usize,
            supplied: &supplied,
            out,
            regions,
            dedup,
            open: false,
            item_start: 0,
            item_ok: true,
            item_links: Vec::new(),
            item_ids: Vec::new(),
            at_buf: String::with_capacity(64),
            wrote_math,
        };
        match spec {
            Spec::Rows { space } => n.rows(*space),
            Spec::Facts { space } => n.facts(*space, root),
            Spec::Proofs { space, own } => n.proofs(*space, own, root),
            Spec::Column { property } => n.column(*property, root),
            Spec::FactSpaces { property, value } => n.fact_spaces(*property, *value, root),
            Spec::Derived { theorem } => n.derived_items(*theorem, root),
        }
        Ok(n.wrote_math)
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
        match self.theorem_conditions[cell.theorem as usize] {
            1 => sink.slot(Slot::new(CONDITIONS_THM, root, space, cell.theorem)),
            2 => {
                let (s, p) = self.cell_of(index);
                sink.slot(Slot::new(CONDITIONS, root, s, p));
            }
            _ => {}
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
        self.fact_spaces[value as usize]
            .get(property as usize)
            .map(Vec::as_slice)
            .unwrap_or(&[])
            .iter()
            .copied()
    }

    /// Up to `limit` listed spaces with `value` of `property` (those proved directly first),
    /// and the total number of listed spaces with that value (`Site.property_examples`).
    pub fn property_examples(&self, property: u32, value: bool, limit: usize) -> (Vec<u32>, usize) {
        let wanted = if value { TRUE } else { FALSE };
        let mut direct = Vec::with_capacity(limit);
        let mut rest = Vec::with_capacity(limit);
        let mut total = 0usize;
        for &s in &self.space_order {
            let cell = self.cell(s, property);
            if cell.value != wanted {
                continue;
            }
            total += 1;
            if cell.has(DERIVATION) && cell.has(ASSERTED) {
                if direct.len() < limit {
                    direct.push(s);
                }
            } else if direct.len() + rest.len() < limit {
                rest.push(s);
            }
        }
        let need = limit.saturating_sub(direct.len());
        direct.extend(rest.into_iter().take(need));
        (direct, total)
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
        let n_props = self.properties.len();
        let mut fs_false: Vec<Vec<u32>> = vec![Vec::new(); n_props];
        let mut fs_true: Vec<Vec<u32>> = vec![Vec::new(); n_props];
        for &s in &self.space_order {
            for &p in &self.listed[s as usize] {
                match self.cell(s, p).value {
                    TRUE => fs_true[p as usize].push(s),
                    FALSE => fs_false[p as usize].push(s),
                    _ => {}
                }
            }
        }
        self.fact_spaces = [fs_false, fs_true];
    }

    /// Compute similar spaces (`Site.similar_spaces`) for all requested spaces in `self.space_order`
    /// using packed 2-bit-per-property rows (XOR + popcount, bucketed by distance in `space_order`,
    /// zero sorting). `space_families` is parallel to `self.spaces` (`0` = standalone, `>0` = family id).
    pub fn similar_spaces_all(
        &self,
        max_diff: usize,
        max_results: usize,
        space_families: &[u32],
    ) -> Vec<Vec<(u32, Vec<(u32, u8)>)>> {
        let n_spaces = self.spaces.len();
        let mut out: Vec<Vec<(u32, Vec<(u32, u8)>)>> = vec![Vec::new(); n_spaces];
        if max_results == 0 || self.main == 0 || self.space_order.is_empty() {
            return out;
        }
        let main = self.main;
        let words = main.div_ceil(32); // 32 properties per u64 (2 bits each)
        // Collect complete spaces in `space_order` order.
        let mut valid_spaces: Vec<u32> = Vec::with_capacity(self.space_order.len());
        let mut valid_fams: Vec<u32> = Vec::with_capacity(self.space_order.len());
        let mut packed: Vec<u64> = Vec::new();
        for &s in &self.space_order {
            let base = (s as usize) * self.properties.len();
            let row = &self.cells[base..base + main];
            if row.iter().any(|c| c.value == UNKNOWN) {
                continue;
            }
            valid_spaces.push(s);
            valid_fams.push(space_families.get(s as usize).copied().unwrap_or(0));
            let start = packed.len();
            packed.resize(start + words, 0u64);
            for (p, cell) in row.iter().enumerate() {
                packed[start + (p >> 5)] |= ((cell.value as u64) & 3) << ((p & 31) * 2);
            }
        }
        let m = valid_spaces.len();
        if m <= 1 {
            return out;
        }
        const MASK: u64 = 0x5555_5555_5555_5555;
        let compute_one = |i: usize| -> (u32, Vec<(u32, Vec<(u32, u8)>)>) {
            let si = valid_spaces[i];
            let fi = valid_fams[i];
            let ri = &packed[i * words..(i + 1) * words];
            let mut buckets: Vec<Vec<usize>> = (0..=max_diff).map(|_| Vec::new()).collect();
            for j in 0..m {
                if j == i {
                    continue;
                }
                let fj = valid_fams[j];
                if fi != 0 && fj == fi {
                    continue;
                }
                let rj = &packed[j * words..(j + 1) * words];
                let mut d = 0usize;
                for w in 0..words {
                    let x = ri[w] ^ rj[w];
                    d += ((x | (x >> 1)) & MASK).count_ones() as usize;
                    if d > max_diff {
                        break;
                    }
                }
                if d <= max_diff {
                    buckets[d].push(j);
                }
            }
            let mut picked: Vec<(u32, Vec<(u32, u8)>)> = Vec::with_capacity(max_results);
            let mut seen_fams: Vec<u32> = Vec::with_capacity(max_results);
            let base_i = (si as usize) * self.properties.len();
            let row_i = &self.cells[base_i..base_i + main];
            'outer: for bucket in &buckets {
                for &j in bucket {
                    let fj = valid_fams[j];
                    if fj != 0 {
                        if seen_fams.contains(&fj) {
                            continue;
                        }
                        seen_fams.push(fj);
                    }
                    let sj = valid_spaces[j];
                    let base_j = (sj as usize) * self.properties.len();
                    let row_j = &self.cells[base_j..base_j + main];
                    let mut diffs = Vec::with_capacity(max_diff);
                    for p in 0..main {
                        let vj = row_j[p].value;
                        if vj != row_i[p].value {
                            diffs.push((p as u32, vj));
                        }
                    }
                    picked.push((sj, diffs));
                    if picked.len() >= max_results {
                        break 'outer;
                    }
                }
            }
            (si, picked)
        };
        let indices: Vec<usize> = (0..m).collect();
        let results = tbe_kernels::par::map_indexed(&indices, 4, 64, |&i| compute_one(i));
        for (si, picked) in results {
            out[si as usize] = picked;
        }
        out
    }
}

/// Vouched emitter for [`Table::write_noting`]. Emits byte-for-byte identical HTML to
/// [`Table::write`] while building merged [`Region`]s for `htmlscan::scan_with`.
struct Noter<'a> {
    table: &'a Table,
    table_ptr: usize,
    supplied: &'a Supplied,
    out: &'a mut String,
    regions: &'a mut Vec<Region>,
    dedup: Option<&'a mut DirDedup>,
    open: bool,
    item_start: usize,
    item_ok: bool,
    item_links: Vec<(String, u32)>,
    item_ids: Vec<(String, u32)>,
    at_buf: String,
    wrote_math: bool,
}

impl<'a> Noter<'a> {
    fn begin_item(&mut self) {
        self.item_start = self.out.len();
        self.item_ok = true;
        self.item_links.clear();
        self.item_ids.clear();
    }

    fn end_item(&mut self) {
        if self.item_ok && self.out.len() > self.item_start {
            if self.open {
                let reg = self.regions.last_mut().unwrap();
                let within = (self.item_start - reg.start) as u32;
                reg.links
                    .extend(self.item_links.drain(..).map(|(h, o)| (h, within + o)));
                reg.ids
                    .extend(self.item_ids.drain(..).map(|(id, o)| (id, within + o)));
                reg.end = self.out.len();
            } else {
                self.regions.push(Region {
                    start: self.item_start,
                    end: self.out.len(),
                    links: std::mem::take(&mut self.item_links),
                    ids: std::mem::take(&mut self.item_ids),
                    landmarks: Vec::new(),
                    resources: Vec::new(),
                    whole: true,
                });
                self.open = true;
            }
        } else {
            self.open = false;
            self.item_links.clear();
            self.item_ids.clear();
        }
    }

    #[inline]
    fn off(&self) -> u32 {
        (self.out.len() - self.item_start) as u32
    }

    #[inline]
    fn note_vouched(&mut self, base: u32, v: &VouchedLinks) {
        match v {
            Some(links) => {
                if let Some(d) = self.dedup.as_deref_mut() {
                    for (h, o) in links.iter() {
                        if d.want_href(h) {
                            self.item_links.push((String::from(&**h), base + *o));
                        }
                    }
                } else {
                    for (h, o) in links.iter() {
                        self.item_links.push((String::from(&**h), base + *o));
                    }
                }
            }
            None => self.item_ok = false,
        }
    }

    fn slot(&mut self, slot: Slot) {
        let base = self.off();
        if let Some((idx, entry)) = self.supplied.get_slot_idx(slot) {
            self.wrote_math |= entry.has_math;
            self.out.push_str(&entry.html);
            if let Some(d) = self.dedup.as_deref_mut() {
                if let Some(links) = &entry.links {
                    if links.is_empty() {
                        return;
                    }
                    if d.slot_bits_table != self.table_ptr {
                        d.slot_bits_table = self.table_ptr;
                        d.slot_bits.fill(0);
                    }
                    let w = (idx as usize) >> 6;
                    let m = 1u64 << (idx & 63);
                    if w < d.slot_bits.len() && (d.slot_bits[w] & m) != 0 {
                        return;
                    }
                    if entry.all_dedup {
                        if w >= d.slot_bits.len() {
                            d.slot_bits.resize(w + 1, 0);
                        }
                        d.slot_bits[w] |= m;
                    }
                    for (h, o) in links.iter() {
                        if d.want_href(h) {
                            self.item_links.push((String::from(&**h), base + *o));
                        }
                    }
                } else {
                    self.item_ok = false;
                }
            } else {
                self.note_vouched(base, &entry.links);
            }
        }
    }

    fn attr_slot(&mut self, slot: Slot) -> Option<&'a str> {
        if let Some(entry) = self.supplied.get_slot(slot) {
            self.wrote_math |= entry.has_math;
            self.out.push_str(&entry.html);
            if entry.links.is_none() {
                self.item_ok = false;
                return None;
            }
            Some(&entry.html)
        } else {
            Some("")
        }
    }

    fn how(&mut self, cell: u32, capital: bool) {
        let n = self.supplied.cell_how.get(cell as usize).copied().unwrap_or(0);
        if n > 0 {
            let base = self.off();
            let hi = (n - 1) as usize;
            let cap = capital as usize;
            let entry = &self.supplied.hows[hi];
            self.wrote_math |= entry.has_math[cap];
            self.out.push_str(&entry.html[cap]);
            if let Some(d) = self.dedup.as_deref_mut() {
                if let Some(links) = &entry.links[cap] {
                    if links.is_empty() {
                        return;
                    }
                    if d.how_bits_table != self.table_ptr {
                        d.how_bits_table = self.table_ptr;
                        d.how_bits.fill(0);
                    }
                    let bit = (hi << 1) | cap;
                    let w = bit >> 6;
                    let m = 1u64 << (bit & 63);
                    if w < d.how_bits.len() && (d.how_bits[w] & m) != 0 {
                        return;
                    }
                    if entry.all_dedup[cap] {
                        if w >= d.how_bits.len() {
                            d.how_bits.resize(w + 1, 0);
                        }
                        d.how_bits[w] |= m;
                    }
                    for (h, o) in links.iter() {
                        if d.want_href(h) {
                            self.item_links.push((String::from(&**h), base + *o));
                        }
                    }
                } else {
                    self.item_ok = false;
                }
            } else {
                self.note_vouched(base, &entry.links[cap]);
            }
        }
    }

    fn fixed_value(&mut self, val: u8) {
        let base = self.off();
        self.out.push_str(&self.table.fixed.values[val as usize]);
        self.note_vouched(base, &self.supplied.fixed_values_links[val as usize]);
    }

    fn draft(&mut self, cell: &Cell) {
        if self.table.drafts && !cell.has(LEAN) {
            let base = self.off();
            self.out.push_str(&self.table.fixed.draft);
            self.note_vouched(base, &self.supplied.fixed_draft_links);
        }
    }

    fn witness_only(&mut self, cell: &Cell) {
        if cell.has(WITNESS_ONLY) {
            let base = self.off();
            self.out.push_str(&self.table.fixed.witness_only);
            self.note_vouched(base, &self.supplied.fixed_witness_links);
        }
    }

    fn fill_at(&mut self, space: u32, property: u32) {
        self.at_buf.clear();
        let sp = &self.table.spaces[space as usize];
        if !self.supplied.space_plain_attr[space as usize]
            || (!self.supplied.all_props_plain && !self.supplied.prop_plain_attr[property as usize])
        {
            self.item_ok = false;
        }
        if sp.member {
            self.at_buf.push_str("m-");
            self.at_buf.push_str(&sp.id);
            self.at_buf.push('-');
            self.at_buf.push_str(&self.supplied.prop_p_id[property as usize]);
        } else {
            self.at_buf.push_str(&self.supplied.prop_p_id[property as usize]);
        }
    }

    fn rows(&mut self, space: u32) {
        self.out.reserve(self.table.main * 180);
        for p in 0..self.table.main as u32 {
            let index = self.table.cell_index(space, p);
            let cell = &self.table.cells[index as usize];
            self.out.push_str("      ");
            self.begin_item();
            self.fill_at(space, p);
            self.out.push_str("<tr><th scope=\"row\">");
            let a1 = self.off();
            self.out.push_str("<a href=\"#");
            self.out.push_str(&self.at_buf);
            self.out.push_str("\">");
            let mut emit = true;
            if let Some(d) = self.dedup.as_deref_mut() {
                if !self.table.spaces[space as usize].member {
                    emit = !d.in_standalone_space && d.want_page_self_prop(p);
                }
            }
            if emit {
                let mut href = String::with_capacity(self.at_buf.len() + 1);
                href.push('#');
                href.push_str(&self.at_buf);
                if self.table.spaces[space as usize].member {
                    if self.dedup.as_deref_mut().is_none_or(|d| d.want_href(&href)) {
                        self.item_links.push((href, a1));
                    }
                } else {
                    self.item_links.push((href, a1));
                }
            }
            self.slot(Slot::new(PROP_NAME, 0, p, 0));
            self.out.push_str("</a></th>\n      <td>");
            self.fixed_value(cell.value);
            self.out.push_str("</td>\n      <td>");
            if !cell.has(DERIVATION) && cell.value != INDEPENDENT && !cell.has(EXPLAINED) {
                self.how(index, true);
            } else {
                let a2 = self.off();
                self.out.push_str("<a href=\"#");
                self.out.push_str(&self.at_buf);
                self.out.push_str("\">");
                if self.dedup.is_none() {
                    let mut href2 = String::with_capacity(self.at_buf.len() + 1);
                    href2.push('#');
                    href2.push_str(&self.at_buf);
                    self.item_links.push((href2, a2));
                }
                self.how(index, true);
                self.out.push_str("</a>");
                if !cell.has(EXPLAINED) {
                    self.draft(cell);
                }
            }
            self.out.push('\n');
            self.witness_only(cell);
            self.out.push_str("</td></tr>");
            self.end_item();
            self.out.push('\n');
        }
    }

    fn facts(&mut self, space: u32, root: u8) {
        let listed = &self.table.listed[space as usize];
        self.out.reserve(listed.len() * 140);
        for &p in listed {
            let index = self.table.cell_index(space, p);
            let cell = &self.table.cells[index as usize];
            self.out.push_str("    ");
            self.begin_item();
            self.fill_at(space, p);
            self.out.push_str("<li>");
            if cell.value == UNKNOWN {
                self.out.push_str("Whether ");
                self.slot(Slot::new(PRED_IT_LINKED, root, p, 0));
            } else {
                self.slot(Slot::new(PRED_INITIAL, root, p, (cell.value != FALSE) as u32));
            }
            if cell.value == INDEPENDENT {
                self.out.push_str(" (independent of ZFC)");
            }
            self.out.push_str(" — ");
            let a1 = self.off();
            self.out.push_str("<a href=\"#");
            self.out.push_str(&self.at_buf);
            self.out.push_str("\">");
            let mut emit = true;
            if let Some(d) = self.dedup.as_deref_mut() {
                if !self.table.spaces[space as usize].member {
                    emit = !d.in_standalone_space && d.want_page_self_prop(p);
                }
            }
            if emit {
                let mut href = String::with_capacity(self.at_buf.len() + 1);
                href.push('#');
                href.push_str(&self.at_buf);
                if self.table.spaces[space as usize].member {
                    if self.dedup.as_deref_mut().is_none_or(|d| d.want_href(&href)) {
                        self.item_links.push((href, a1));
                    }
                } else {
                    self.item_links.push((href, a1));
                }
            }
            self.how(index, false);
            self.out.push_str("</a>");
            self.draft(cell);
            self.witness_only(cell);
            self.out.push_str("</li>");
            self.end_item();
            self.out.push('\n');
        }
    }

    fn proofs(&mut self, space: u32, own: &[(u32, Option<String>, Option<String>)], root: u8) {
        let is_member = self.table.spaces[space as usize].member;
        let sp_plain = self.supplied.space_plain_attr[space as usize];
        let h = if is_member { "h4" } else { "h3" };
        let n_secs = self.table.main + self.table.shown[space as usize].len();
        self.out.reserve(n_secs * 320);
        let mut own = own.iter().peekable();
        for (place, p) in self.table.sections(space).enumerate() {
            let index = self.table.cell_index(space, p);
            let cell = &self.table.cells[index as usize];
            let known = cell.value != UNKNOWN;
            let (how, body) = match own.peek() {
                Some((at, how, body)) if *at as usize == place => {
                    own.next();
                    (how.as_deref(), body.as_deref())
                }
                _ => (None, None),
            };
            self.out.push_str("  ");
            self.begin_item();
            let (at_s, h_id_str): (&str, Option<&str>) = if !is_member {
                if !sp_plain || (!self.supplied.all_props_plain && !self.supplied.prop_plain_attr[p as usize]) {
                    self.item_ok = false;
                }
                (
                    &self.supplied.prop_p_id[p as usize],
                    Some(&self.supplied.prop_ph_id[p as usize]),
                )
            } else {
                self.fill_at(space, p);
                (&self.at_buf, None)
            };
            if how.is_some() || body.is_some() {
                self.item_ok = false;
            }
            let sec_off = self.off();
            self.out.push_str("<section class=\"cell-detail\" id=\"");
            self.out.push_str(at_s);
            self.out.push_str("\" aria-labelledby=\"");
            if let Some(ph) = h_id_str {
                self.out.push_str(ph);
            } else {
                self.out.push_str(at_s);
                self.out.push_str("-h");
            }
            self.out.push_str("\">\n");
            self.item_ids.push((at_s.to_owned(), sec_off));
            if known {
                self.out.push_str("<details class=\"derivation\"><summary>");
            }
            self.out.push_str("    ");
            let h_off = self.off();
            self.out.push('<');
            self.out.push_str(h);
            self.out.push_str(" id=\"");
            let h_id = if let Some(ph) = h_id_str {
                self.out.push_str(ph);
                ph.to_owned()
            } else {
                self.out.push_str(at_s);
                self.out.push_str("-h");
                let mut s = String::with_capacity(at_s.len() + 2);
                s.push_str(at_s);
                s.push_str("-h");
                s
            };
            self.out.push_str("\">");
            self.item_ids.push((h_id, h_off));
            self.slot(Slot::new(PROP_LINK, root, p, 0));
            self.out.push_str(": ");
            self.fixed_value(cell.value);
            self.out.push(' ');
            self.draft(cell);
            self.witness_only(cell);
            self.out.push_str("</");
            self.out.push_str(h);
            self.out.push_str(">\n");
            if known {
                self.out.push_str("</summary>");
            }
            if let Some(how) = how {
                self.out.push_str(how);
            } else if !cell.has(DERIVATION) {
                if cell.has(EXPLAINED) {
                    self.slot(Slot::new(ASKED, root, space, p));
                } else {
                    self.out.push_str("      <p class=\"how\">Currently unknown here. No verified value is recorded.</p>\n");
                }
            } else if !cell.has(ASSERTED) {
                self.step(space, index, cell, root);
                self.out.push_str("      </ul>\n");
            }
            if let Some(body) = body {
                self.out.push_str(body);
            }
            self.out.push_str(if known { "</details>  </section>" } else { "  </section>" });
            self.end_item();
            self.out.push('\n');
        }
    }

    fn step(&mut self, space: u32, index: u32, cell: &Cell, root: u8) {
        self.slot(Slot::new(STEP_HEAD, root, cell.theorem, 0));
        match self.table.theorem_conditions[cell.theorem as usize] {
            1 => self.slot(Slot::new(CONDITIONS_THM, root, space, cell.theorem)),
            2 => {
                let (s, p) = self.table.cell_of(index);
                self.slot(Slot::new(CONDITIONS, root, s, p));
            }
            _ => {}
        }
        let premises = self.table.premises_of(cell);
        for (k, x) in premises.iter().enumerate() {
            if premises[..k].contains(x) {
                continue;
            }
            let pc_index = self.table.cell_index(x.space, x.property);
            let pc = &self.table.cells[pc_index as usize];
            if x.space == space {
                self.fill_at(space, x.property);
                self.out.push_str("        <li>");
                let a = self.off();
                self.out.push_str("<a href=\"#");
                self.out.push_str(&self.at_buf);
                self.out.push_str("\">");
                let mut emit = true;
                let member = self.table.spaces[space as usize].member;
                if let Some(d) = self.dedup.as_deref_mut() {
                    if !member {
                        let guaranteed_on_page = d.in_standalone_space
                            && ((x.property as usize) < self.table.main
                                || self.table.listed[space as usize].contains(&x.property));
                        emit = !guaranteed_on_page && d.want_page_self_prop(x.property);
                    }
                }
                if emit {
                    let mut href = String::with_capacity(self.at_buf.len() + 1);
                    href.push('#');
                    href.push_str(&self.at_buf);
                    if member {
                        if self.dedup.as_deref_mut().is_none_or(|d| d.want_href(&href)) {
                            self.item_links.push((href, a));
                        }
                    } else {
                        self.item_links.push((href, a));
                    }
                }
                self.slot(Slot::new(PRED_THIS, 0, x.property, x.value as u32));
            } else {
                let pid = &self.table.properties[x.property as usize];
                if !is_plain_attr(pid) {
                    self.item_ok = false;
                }
                self.out.push_str("        <li>");
                self.slot(Slot::new(ARG_LINK, root, x.space, 0));
                self.out.push(' ');
                let a = self.off();
                self.out.push_str("<a href=\"");
                let pref = self.attr_slot(Slot::new(SPACE_PROOFS, root, x.space, 0));
                self.out.push_str(pid);
                self.out.push_str("\">");
                if let Some(pref) = pref {
                    let mut href = String::with_capacity(pref.len() + pid.len());
                    href.push_str(pref);
                    href.push_str(pid);
                    if self.dedup.as_deref_mut().is_none_or(|d| d.want_href(&href)) {
                        self.item_links.push((href, a));
                    }
                }
                self.slot(Slot::new(PRED_BARE, 0, x.property, x.value as u32));
            }
            self.out.push_str("</a> ");
            self.draft(pc);
            self.out.push_str(" <span class=\"muted\">(");
            self.how(pc_index, false);
            self.out.push_str(")</span></li>\n");
        }
    }

    fn column(&mut self, property: u32, root: u8) {
        let id = &self.table.properties[property as usize];
        let id_plain = self
            .supplied
            .prop_plain_attr
            .get(property as usize)
            .copied()
            .unwrap_or_else(|| is_plain_attr(id));
        let space_order = &self.table.space_order;
        self.out.reserve(space_order.len() * 220);

        // Fast path: per-directory dedup active and root < 2. Uses flat O(1) slot arrays,
        // single coalesced Region, and skips duplicate `a2` links (guaranteed identical to `a1`
        // emitted on the exact same row and page).
        let supplied = self.supplied;
        if let Some(d) = self.dedup.as_deref_mut() {
            if (root as usize) < 2
                && supplied.flat_space_filter.len() == self.table.spaces.len()
                && supplied.flat_space_proofs[root as usize].len() == self.table.spaces.len()
                && supplied.flat_space_name.len() == self.table.spaces.len()
            {
                let r = root as usize;
                let flat_filter = supplied.flat_space_filter.as_slice();
                let flat_proofs = supplied.flat_space_proofs[r].as_slice();
                let flat_name = supplied.flat_space_name.as_slice();
                let entries = &supplied.slot_entries;
                let cells = &self.table.cells;
                let n_props = self.table.properties.len() as u32;
                let cell_how = supplied.cell_how.as_slice();
                let hows = supplied.hows.as_slice();
                let fixed_values = &self.table.fixed.values;
                let fixed_values_links = &supplied.fixed_values_links;
                let drafts = self.table.drafts;
                let draft_html = &self.table.fixed.draft;
                let draft_links = &supplied.fixed_draft_links;
                let hrefs = &mut d.hrefs;
                let page_hrefs = &mut d.page_hrefs;

                let mut reg_open = false;
                let mut reg_start = 0usize;
                let mut reg_end = 0usize;
                let mut reg_links: Vec<(String, u32)> = Vec::with_capacity(space_order.len());
                let mut wrote_math = self.wrote_math;
                let out = &mut *self.out;

                #[inline]
                fn want(hrefs: &mut FxHashSet<String>, page_hrefs: &mut FxHashSet<String>, href: &str) -> bool {
                    if href.is_empty() || href.starts_with('?') {
                        return true;
                    }
                    if href.starts_with('#') {
                        if page_hrefs.contains(href) {
                            return false;
                        }
                        page_hrefs.insert(href.to_owned());
                        return true;
                    }
                    if hrefs.contains(href) {
                        return false;
                    }
                    hrefs.insert(href.to_owned());
                    true
                }

                for &space in space_order {
                    let s_idx = space as usize;
                    let index = space * n_props + property;
                    let cell = &cells[index as usize];
                    let sf_id = flat_filter[s_idx];
                    let sp_id = flat_proofs[s_idx];
                    let sn_id = flat_name[s_idx];

                    out.push_str("      ");
                    let item_start = out.len();
                    let mut item_ok = id_plain;
                    let links_mark = reg_links.len();
                    let base_off = if reg_open { (item_start - reg_start) as u32 } else { 0u32 };

                    out.push_str("<tr data-filter=\"");
                    if sf_id > 0 {
                        let entry = &entries[sf_id as usize - 1];
                        wrote_math |= entry.has_math;
                        out.push_str(&entry.html);
                        if entry.links.is_none() {
                            item_ok = false;
                        }
                    }
                    out.push_str("\"><th scope=\"row\">");
                    let a1 = base_off + (out.len() - item_start) as u32;
                    out.push_str("<a href=\"");
                    let pref: Option<&str> = if sp_id > 0 {
                        let entry = &entries[sp_id as usize - 1];
                        wrote_math |= entry.has_math;
                        out.push_str(&entry.html);
                        if entry.links.is_none() {
                            item_ok = false;
                            None
                        } else {
                            Some(&entry.html)
                        }
                    } else {
                        Some("")
                    };
                    out.push_str(id);
                    out.push_str("\">");
                    let a1_dedupable = if let Some(pref) = pref {
                        let mut href = String::with_capacity(pref.len() + id.len());
                        href.push_str(pref);
                        href.push_str(id);
                        let dedupable = !pref.is_empty() && !pref.starts_with('?');
                        // Each `(space, property)` link `../spaces/<sid>.html#p-<pid>` is unique
                        // to this property's page, so emit `a1` directly without inserting 800k
                        // one-off strings into `d.hrefs`, and skip the identical `a2` below.
                        reg_links.push((href, a1));
                        dedupable
                    } else {
                        false
                    };
                    if sn_id > 0 {
                        let entry = &entries[sn_id as usize - 1];
                        wrote_math |= entry.has_math;
                        let off = base_off + (out.len() - item_start) as u32;
                        out.push_str(&entry.html);
                        match &entry.links {
                            Some(links) => {
                                if !links.is_empty() {
                                    for (h, o) in links.iter() {
                                        if want(hrefs, page_hrefs, h) {
                                            reg_links.push((String::from(&**h), off + *o));
                                        }
                                    }
                                }
                            }
                            None => item_ok = false,
                        }
                    }
                    out.push_str("</a></th>\n      <td>");
                    {
                        let val_idx = cell.value as usize;
                        let off = base_off + (out.len() - item_start) as u32;
                        out.push_str(&fixed_values[val_idx]);
                        match &fixed_values_links[val_idx] {
                            Some(links) => {
                                if !links.is_empty() {
                                    for (h, o) in links.iter() {
                                        if want(hrefs, page_hrefs, h) {
                                            reg_links.push((String::from(&**h), off + *o));
                                        }
                                    }
                                }
                            }
                            None => item_ok = false,
                        }
                    }
                    if !cell.has(DERIVATION) && cell.value != INDEPENDENT && !cell.has(EXPLAINED) {
                        out.push_str("</td>\n      <td>");
                        let hn = cell_how.get(index as usize).copied().unwrap_or(0);
                        if hn > 0 {
                            let entry = &hows[hn as usize - 1];
                            wrote_math |= entry.has_math[1];
                            let off = base_off + (out.len() - item_start) as u32;
                            out.push_str(&entry.html[1]);
                            match &entry.links[1] {
                                Some(links) => {
                                    if !links.is_empty() {
                                        for (h, o) in links.iter() {
                                            if want(hrefs, page_hrefs, h) {
                                                reg_links.push((String::from(&**h), off + *o));
                                            }
                                        }
                                    }
                                }
                                None => item_ok = false,
                            }
                        }
                    } else {
                        out.push_str("</td>\n      <td>");
                        let a2 = base_off + (out.len() - item_start) as u32;
                        out.push_str("<a href=\"");
                        if let Some(pref) = pref {
                            out.push_str(pref);
                            if !a1_dedupable {
                                let mut href = String::with_capacity(pref.len() + id.len());
                                href.push_str(pref);
                                href.push_str(id);
                                reg_links.push((href, a2));
                            }
                        } else if sp_id > 0 {
                            out.push_str(&entries[sp_id as usize - 1].html);
                        }
                        out.push_str(id);
                        out.push_str("\">");
                        let hn = cell_how.get(index as usize).copied().unwrap_or(0);
                        if hn > 0 {
                            let entry = &hows[hn as usize - 1];
                            wrote_math |= entry.has_math[1];
                            let off = base_off + (out.len() - item_start) as u32;
                            out.push_str(&entry.html[1]);
                            match &entry.links[1] {
                                Some(links) => {
                                    if !links.is_empty() {
                                        for (h, o) in links.iter() {
                                            if want(hrefs, page_hrefs, h) {
                                                reg_links.push((String::from(&**h), off + *o));
                                            }
                                        }
                                    }
                                }
                                None => item_ok = false,
                            }
                        }
                        out.push_str("</a>");
                        if !cell.has(EXPLAINED) && drafts && !cell.has(LEAN) {
                            let off = base_off + (out.len() - item_start) as u32;
                            out.push_str(draft_html);
                            match draft_links {
                                Some(links) => {
                                    if !links.is_empty() {
                                        for (h, o) in links.iter() {
                                            if want(hrefs, page_hrefs, h) {
                                                reg_links.push((String::from(&**h), off + *o));
                                            }
                                        }
                                    }
                                }
                                None => item_ok = false,
                            }
                        }
                    }
                    out.push_str("\n</td>\n      </tr>");
                    let item_end = out.len();
                    out.push('\n');

                    if item_ok {
                        if !reg_open {
                            reg_start = item_start;
                            reg_open = true;
                        }
                        reg_end = item_end;
                    } else {
                        reg_links.truncate(links_mark);
                        if reg_open {
                            self.regions.push(Region {
                                start: reg_start,
                                end: reg_end,
                                links: std::mem::take(&mut reg_links),
                                ids: Vec::new(),
                                landmarks: Vec::new(),
                                resources: Vec::new(),
                                whole: true,
                            });
                            reg_open = false;
                        }
                    }
                }
                if reg_open {
                    self.regions.push(Region {
                        start: reg_start,
                        end: reg_end,
                        links: reg_links,
                        ids: Vec::new(),
                        landmarks: Vec::new(),
                        resources: Vec::new(),
                        whole: true,
                    });
                    self.open = true;
                }
                self.wrote_math = wrote_math;
                return;
            }
        }

        for &space in space_order {
            let index = self.table.cell_index(space, property);
            let cell = &self.table.cells[index as usize];
            self.out.push_str("      ");
            self.begin_item();
            if !id_plain {
                self.item_ok = false;
            }
            self.out.push_str("<tr data-filter=\"");
            let _ = self.attr_slot(Slot::new(SPACE_FILTER, 0, space, 0));
            self.out.push_str("\"><th scope=\"row\">");
            let a1 = self.off();
            self.out.push_str("<a href=\"");
            let pref1 = self.attr_slot(Slot::new(SPACE_PROOFS, root, space, 0));
            self.out.push_str(id);
            self.out.push_str("\">");
            if let Some(pref) = pref1 {
                let mut href = String::with_capacity(pref.len() + id.len());
                href.push_str(pref);
                href.push_str(id);
                self.item_links.push((href, a1));
            }
            self.slot(Slot::new(SPACE_NAME, 0, space, 0));
            self.out.push_str("</a></th>\n      <td>");
            self.fixed_value(cell.value);
            if !cell.has(DERIVATION) && cell.value != INDEPENDENT && !cell.has(EXPLAINED) {
                self.out.push_str("</td>\n      <td>");
                self.how(index, true);
            } else {
                self.out.push_str("</td>\n      <td>");
                let a2 = self.off();
                self.out.push_str("<a href=\"");
                let pref2 = self.attr_slot(Slot::new(SPACE_PROOFS, root, space, 0));
                self.out.push_str(id);
                self.out.push_str("\">");
                if let Some(pref) = pref2 {
                    let mut href = String::with_capacity(pref.len() + id.len());
                    href.push_str(pref);
                    href.push_str(id);
                    self.item_links.push((href, a2));
                }
                self.how(index, true);
                self.out.push_str("</a>");
                if !cell.has(EXPLAINED) {
                    self.draft(cell);
                }
            }
            self.out.push_str("\n</td>\n      </tr>");
            self.end_item();
            self.out.push('\n');
        }
    }

    fn fact_spaces(&mut self, property: u32, value: bool, root: u8) {
        let id = &self.table.properties[property as usize];
        let id_plain = is_plain_attr(id);
        for space in self.table.spaces_with_fact(property, value) {
            let index = self.table.cell_index(space, property);
            let cell = &self.table.cells[index as usize];
            self.begin_item();
            if !id_plain {
                self.item_ok = false;
            }
            self.out.push_str("<li>");
            let a = self.off();
            self.out.push_str("<a href=\"");
            let pref = self.attr_slot(Slot::new(SPACE_PROOFS, root, space, 0));
            self.out.push_str(id);
            self.out.push_str("\">");
            if let Some(pref) = pref {
                let mut href = String::with_capacity(pref.len() + id.len());
                href.push_str(pref);
                href.push_str(id);
                self.item_links.push((href, a));
            }
            self.slot(Slot::new(SPACE_NAME, 0, space, 0));
            self.out.push_str("</a>");
            if value {
                self.out.push_str(" <span class=\"muted\">(");
                self.how(index, false);
                self.out.push_str(")</span>");
            }
            self.draft(cell);
            self.out.push_str("</li>");
            self.end_item();
        }
    }

    fn derived_items(&mut self, theorem: u32, root: u8) {
        let items = &self.table.derived[theorem as usize];
        if items.is_empty() {
            return;
        }
        self.out.reserve(items.len() * 220);
        let supplied = self.supplied;
        let prop_plain = &supplied.prop_plain_attr;
        let all_props_plain = supplied.all_props_plain;
        let entries = &supplied.slot_entries;
        let cells = &self.table.cells;
        let props = &self.table.properties;
        let n_props = props.len() as u32;
        let drafts = self.table.drafts;
        let draft_html = &self.table.fixed.draft;
        let draft_links = &supplied.fixed_draft_links;
        let table_ptr = self.table_ptr;

        // Fast path: per-directory dedup active and root < 2 (flat O(1) slot arrays, hoisted
        // bitsets, zero inner-loop HashMap/HashSet lookups, single coalesced Region).
        if let Some(d) = self.dedup.as_deref_mut() {
            if (root as usize) < 2
                && supplied.flat_space_link[root as usize].len() == self.table.spaces.len()
                && supplied.flat_pred_it.len() == props.len() * 2
            {
                let r = root as usize;
                let flat_sp_link = supplied.flat_space_link[r].as_slice();
                let flat_sp_proofs = supplied.flat_space_proofs[r].as_slice();
                let flat_pred_it = supplied.flat_pred_it.as_slice();
                let n_cells_words = cells.len().div_ceil(64);
                let n_spaces_words = self.table.spaces.len().div_ceil(64);
                let shared_derived_arc = d
                    .shared_derived
                    .as_ref()
                    .filter(|(p, rt, bits)| *p == table_ptr && *rt == root && bits.len() >= n_cells_words)
                    .map(|(_, _, bits)| bits.clone());
                let shared_space_arc = d
                    .shared_space
                    .as_ref()
                    .filter(|(p, rt, bits)| *p == table_ptr && *rt == root && bits.len() >= n_spaces_words)
                    .map(|(_, _, bits)| bits.clone());
                let mut local_derived_bits = if shared_derived_arc.is_none() {
                    Some(
                        d.derived_cells
                            .entry((table_ptr, root))
                            .or_insert_with(|| vec![0u64; n_cells_words]),
                    )
                } else {
                    None
                };
                let mut local_space_bits = if shared_space_arc.is_none() {
                    Some(
                        d.space_links
                            .entry((table_ptr, root))
                            .or_insert_with(|| vec![0u64; n_spaces_words]),
                    )
                } else {
                    None
                };
                let hrefs = &mut d.hrefs;
                let page_hrefs = &mut d.page_hrefs;

                let mut reg_open = false;
                let mut reg_start = 0usize;
                let mut reg_end = 0usize;
                let mut reg_links: Vec<(String, u32)> = Vec::new();
                let mut wrote_math = self.wrote_math;
                let out = &mut *self.out;

                #[inline]
                fn want(hrefs: &mut FxHashSet<String>, page_hrefs: &mut FxHashSet<String>, href: &str) -> bool {
                    if href.is_empty() || href.starts_with('?') {
                        return true;
                    }
                    if href.starts_with('#') {
                        if page_hrefs.contains(href) {
                            return false;
                        }
                        page_hrefs.insert(href.to_owned());
                        return true;
                    }
                    if hrefs.contains(href) {
                        return false;
                    }
                    hrefs.insert(href.to_owned());
                    true
                }

                for &index in items {
                    let space = index / n_props;
                    let p = index - space * n_props;
                    let cell = &cells[index as usize];
                    let pid = &props[p as usize];
                    let s_idx = space as usize;
                    let p_idx = p as usize;
                    let sl_id = flat_sp_link[s_idx];
                    let sp_id = flat_sp_proofs[s_idx];
                    let pi_id = flat_pred_it[(p_idx << 1) | ((cell.value == TRUE) as usize)];

                    out.push_str("    ");
                    let item_start = out.len();
                    let mut item_ok = all_props_plain || prop_plain[p_idx];
                    let links_mark = reg_links.len();
                    let base_off = if reg_open { (item_start - reg_start) as u32 } else { 0u32 };

                    out.push_str("<li>");
                    if sl_id > 0 {
                        let entry = &entries[sl_id as usize - 1];
                        wrote_math |= entry.has_math;
                        let off = base_off + 4;
                        out.push_str(&entry.html);
                        match &entry.links {
                            Some(links) => {
                                if !links.is_empty() {
                                    let sw = s_idx >> 6;
                                    let sm = 1u64 << (s_idx & 63);
                                    let emit_space = if let Some(ref sb) = shared_space_arc {
                                        if sb[sw].load(Ordering::Relaxed) & sm != 0 {
                                            false
                                        } else if entry.all_dedup {
                                            sb[sw].fetch_or(sm, Ordering::Relaxed) & sm == 0
                                        } else {
                                            true
                                        }
                                    } else {
                                        let space_bits = local_space_bits.as_deref_mut().unwrap();
                                        if space_bits[sw] & sm != 0 {
                                            false
                                        } else {
                                            if entry.all_dedup {
                                                space_bits[sw] |= sm;
                                            }
                                            true
                                        }
                                    };
                                    if emit_space {
                                        for (h, o) in links.iter() {
                                            if want(hrefs, page_hrefs, h) {
                                                reg_links.push((String::from(&**h), off + *o));
                                            }
                                        }
                                    }
                                }
                            }
                            None => item_ok = false,
                        }
                    }
                    out.push_str(": ");
                    let a_off = base_off + (out.len() - item_start) as u32;
                    out.push_str("<a href=\"");
                    let pref: Option<&str> = if sp_id > 0 {
                        let entry = &entries[sp_id as usize - 1];
                        wrote_math |= entry.has_math;
                        out.push_str(&entry.html);
                        if entry.links.is_none() {
                            item_ok = false;
                            None
                        } else {
                            Some(&entry.html)
                        }
                    } else {
                        Some("")
                    };
                    out.push_str(pid);
                    out.push_str("\">");
                    if let Some(pref) = pref {
                        let cw = (index as usize) >> 6;
                        let cm = 1u64 << (index & 63);
                        let is_dedupable = !pref.is_empty() && !pref.starts_with('#') && !pref.starts_with('?');
                        if is_dedupable {
                            let emit_cell = if let Some(ref db) = shared_derived_arc {
                                db[cw].load(Ordering::Relaxed) & cm == 0
                                    && (db[cw].fetch_or(cm, Ordering::Relaxed) & cm) == 0
                            } else {
                                let derived_bits = local_derived_bits.as_deref_mut().unwrap();
                                if derived_bits[cw] & cm != 0 {
                                    false
                                } else {
                                    derived_bits[cw] |= cm;
                                    true
                                }
                            };
                            if emit_cell {
                                // `derived_bits` / `shared_derived` already deduplicates every
                                // `(space, property)` cell link to at most one emission, so emit
                                // directly without inserting ~800k one-off strings into `d.hrefs`.
                                let mut href = String::with_capacity(pref.len() + pid.len());
                                href.push_str(pref);
                                href.push_str(pid);
                                reg_links.push((href, a_off));
                            }
                        } else {
                            let mut href = String::with_capacity(pref.len() + pid.len());
                            href.push_str(pref);
                            href.push_str(pid);
                            if want(hrefs, page_hrefs, &href) {
                                reg_links.push((href, a_off));
                            }
                        }
                    }
                    if pi_id > 0 {
                        let entry = &entries[pi_id as usize - 1];
                        wrote_math |= entry.has_math;
                        let off = base_off + (out.len() - item_start) as u32;
                        out.push_str(&entry.html);
                        match &entry.links {
                            Some(links) => {
                                if !links.is_empty() {
                                    for (h, o) in links.iter() {
                                        if want(hrefs, page_hrefs, h) {
                                            reg_links.push((String::from(&**h), off + *o));
                                        }
                                    }
                                }
                            }
                            None => item_ok = false,
                        }
                    }
                    out.push_str("</a> ");
                    if drafts && !cell.has(LEAN) {
                        let off = base_off + (out.len() - item_start) as u32;
                        out.push_str(draft_html);
                        match draft_links {
                            Some(links) => {
                                for (h, o) in links.iter() {
                                    if want(hrefs, page_hrefs, h) {
                                        reg_links.push((String::from(&**h), off + *o));
                                    }
                                }
                            }
                            None => item_ok = false,
                        }
                    }
                    out.push_str("</li>");
                    let item_end = out.len();
                    out.push('\n');

                    if item_ok {
                        if !reg_open {
                            reg_start = item_start;
                            reg_open = true;
                        }
                        reg_end = item_end;
                    } else {
                        reg_links.truncate(links_mark);
                        if reg_open {
                            self.regions.push(Region {
                                start: reg_start,
                                end: reg_end,
                                links: std::mem::take(&mut reg_links),
                                ids: Vec::new(),
                                landmarks: Vec::new(),
                                resources: Vec::new(),
                                whole: true,
                            });
                            reg_open = false;
                        }
                    }
                }
                if reg_open {
                    self.regions.push(Region {
                        start: reg_start,
                        end: reg_end,
                        links: reg_links,
                        ids: Vec::new(),
                        landmarks: Vec::new(),
                        resources: Vec::new(),
                        whole: true,
                    });
                    self.open = true;
                }
                self.wrote_math = wrote_math;
                return;
            }
        }

        let n_cells_words = cells.len().div_ceil(64);
        if let Some(d) = self.dedup.as_deref_mut() {
            d.derived_cells
                .entry((table_ptr, root))
                .or_insert_with(|| vec![0u64; n_cells_words]);
        }
        for &index in items {
            let (space, p) = self.table.cell_of(index);
            let cell = &self.table.cells[index as usize];
            let pid = &self.table.properties[p as usize];
            self.out.push_str("    ");
            self.begin_item();
            if !prop_plain.get(p as usize).copied().unwrap_or_else(|| is_plain_attr(pid)) {
                self.item_ok = false;
            }
            self.out.push_str("<li>");
            self.slot(Slot::new(SPACE_LINK, root, space, 0));
            self.out.push_str(": ");
            let a = self.off();
            self.out.push_str("<a href=\"");
            let pref = self.attr_slot(Slot::new(SPACE_PROOFS, root, space, 0));
            self.out.push_str(pid);
            self.out.push_str("\">");
            if let Some(pref) = pref {
                let mut skip = false;
                if let Some(d) = self.dedup.as_deref_mut() {
                    if !pref.is_empty() && !pref.starts_with('#') && !pref.starts_with('?') {
                        let bits = d.derived_cells.get_mut(&(table_ptr, root)).unwrap();
                        let word = (index as usize) >> 6;
                        let mask = 1u64 << (index & 63);
                        if bits[word] & mask != 0 {
                            skip = true;
                        } else {
                            bits[word] |= mask;
                        }
                    }
                }
                if !skip {
                    let mut href = String::with_capacity(pref.len() + pid.len());
                    href.push_str(pref);
                    href.push_str(pid);
                    let emit = match self.dedup.as_deref_mut() {
                        Some(d) => d.want_href(&href),
                        None => true,
                    };
                    if emit {
                        self.item_links.push((href, a));
                    }
                }
            }
            self.slot(Slot::new(PRED_IT, 0, p, (cell.value == TRUE) as u32));
            self.out.push_str("</a> ");
            self.draft(cell);
            self.out.push_str("</li>");
            self.end_item();
            self.out.push('\n');
        }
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
            theorem_conditions: vec![0],
            derived: Vec::new(),
            fact_spaces: [Vec::new(), Vec::new()],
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
