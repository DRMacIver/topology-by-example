//! Multi-space cardinal inequality calculus with proof trails.
//!
//! Generalizes `topology_by_example.cardinals` from a single space to arbitrary
//! multi-space graphs with symbolic cardinal/ordinal variables, arithmetic terms
//! (`κ⁺`, `2^κ`, `max`, `min`, `·`, `^`), relational monotonicity edges, and
//! bidirectional bridge exchange with the SAT solver.

use crate::ast::{CardExpr, CmpOp, EmbedQuals, MapQuals};
use crate::kb::{property_guard, KbIndex};
use crate::maps::MapDeriv;
use std::collections::{HashMap, HashSet, VecDeque};
use std::sync::Arc;

/// Interned cardinal node key.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum CardKey {
    Const(String),
    Nat(u64),
    Var(String),
    Func(usize, String), // (space_node_id, func_name)
    Succ(usize),
    Pow(usize, usize),
    Max(usize, usize),
    Min(usize, usize),
    Mul(usize, usize),
}

/// Self-contained cardinal term: a `CardKey` with its node references resolved, so that
/// proof emission can render it without the graph. Spaces are space node ids.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum CardTerm {
    Const(String),
    Nat(u64),
    Var(String),
    Func(usize, String),
    Succ(Box<CardTerm>),
    Pow(Box<CardTerm>, Box<CardTerm>),
    Max(Box<CardTerm>, Box<CardTerm>),
    Min(Box<CardTerm>, Box<CardTerm>),
    Mul(Box<CardTerm>, Box<CardTerm>),
}

/// Arithmetic laws of the cardinal calculus, each stated in terms of its arguments.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub enum ArithLaw {
    /// `[a]`: `a < a⁺`.
    LtSucc,
    /// `[a, b]`: `a ≤ max a b`.
    LeMaxLeft,
    /// `[a, b]`: `b ≤ max a b`.
    LeMaxRight,
    /// `[a, b]`: `min a b ≤ a`.
    MinLeLeft,
    /// `[a, b]`: `min a b ≤ b`.
    MinLeRight,
    /// `[a]`: `a < 2^a`.
    Cantor,
    /// `[s, a, k]` with `s = |A^k|` and `a = |A|`: `s = a^k`.
    MkPower,
    /// `[card A, |A|]`: the floored size is definitionally `max ℵ₀ |A|`.
    CardFloor,
    /// `[a, b, p, q]` with `p = 2^a` and `q = 2^b`: `a ≤ b → p ≤ q`.
    PowerMono,
    /// Monotonicity in the base at a fixed exponent, even at zero.
    PowerBaseMono,
    /// Joint weak monotonicity with a provably nonzero upper base.
    PowerBothMono,
    /// `[a]`: `a < ℵ₁ → a ≤ ℵ₀`.
    LtAlephOne,
    /// `[a, s, b]` with `s = a⁺`: `a < b → s ≤ b`.
    SuccLe,
    /// `[a, b, c]`: `a ≤ c → b ≤ c → max a b ≤ c`.
    MaxLe,
    /// `[a, b, c]`: `c ≤ a → c ≤ b → c ≤ min a b`.
    LeMin,
}

/// What a derived edge was inferred from.
#[derive(Debug, Clone)]
enum Premise {
    /// `a ≤ b`, or `a < b` if the flag is set, as already recorded in the graph.
    Path(usize, usize, bool),
    /// A fact that is not an edge (an asserted `≠`).
    Fact(CardReason),
}

/// A recorded edge to `to`. `stamp` is its insertion rank: the premises of a derived edge
/// are explained by older edges only, so explanations are never circular.
#[derive(Debug, Clone)]
struct Edge {
    to: usize,
    strict: bool,
    reason: CardReason,
    premises: Vec<Premise>,
    stamp: usize,
}

/// Justification for a single cardinal edge `u ≤ v` or `u < v`.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum CardReason {
    /// Built-in ZFC constant ordering (e.g. `0 < 1 < ... < aleph0 < aleph1 <= c < 2^c`).
    BuiltinOrder { desc: String, lean: String },
    /// Axiom-induced ordering (e.g. `CH => c <= aleph1`, `~CH => aleph1 < c`).
    AxiomOrder {
        axiom: String,
        desc: String,
        lean: String,
    },
    /// User/query assumption (`left op right`).
    QueryAssumption { desc: String },
    /// Direct computation from `cardinals.yaml` on a named space.
    SpaceComputation {
        space_id: String,
        desc: String,
        lean: String,
    },
    /// Binary property ↔ cardinal bridge (`BRIDGES`).
    Bridge {
        space_id: usize,
        space_name: Option<String>,
        property: String,
        positive: bool,
        /// The property under which the equivalence holds, if it is not general.
        domain: Option<String>,
        lean: String,
    },
    /// General ZFC cardinal inequality rule (`RULES`).
    GeneralRule {
        space_id: usize,
        /// Index in `cardinal_rules`; `None` for the bounds every space gets when interned.
        rule: Option<usize>,
        lean: String,
        guards: Vec<String>,
        desc: String,
    },
    /// Relational monotonicity (`X ↪ Y => w(X) <= w(Y)`, etc.).
    RelationalRule {
        source: usize,
        target: usize,
        relation: String,
        edge_embed_quals: EmbedQuals,
        edge_map_quals: MapQuals,
        req_embed_quals: EmbedQuals,
        func: String,
        direction: String,
        /// How the map follows from the given relations.
        deriv: Arc<MapDeriv>,
        guards: Vec<(String, String, bool)>,
        desc: String,
        lean: String,
        lean_module: String,
    },
    /// Arithmetic law (`κ < 2^κ`, `κ < κ⁺`, `a ≤ max(a, b)`, etc.) applied to `args`.
    Arithmetic {
        desc: String,
        law: ArithLaw,
        args: Vec<CardTerm>,
    },
    /// Parametric family cardinality identity (`|discrete-spaces(κ)| = κ`, etc.).
    FamilySize {
        space_id: usize,
        arg: CardExpr,
        desc: String,
    },
    /// For any space with `ℵ₀ < card(X)`, `card(X) ≤ |X|` (since `card(X) = max ℵ₀ |X|`).
    UncountableCardEqSize { space_id: usize },
    /// Combined `a ≤ b` and `a ≠ b` into `a < b`.
    NeqUpgrade { desc: String },
    /// Cardinal bound/identity for a topological construction (`X^κ`, `ℕ → X`, `X × Y`, `X ⊕ Y`).
    ConstructionBound {
        desc: String,
        lean_lines: Vec<String>,
        lean_module: String,
        /// The property values that the law assumes.
        guards: Vec<(usize, String, bool)>,
    },
}

impl CardReason {
    /// The conditions on spaces, such as `nonempty`, that this step relies on.
    pub fn conditions(&self) -> Vec<(usize, &'static str)> {
        let CardReason::RelationalRule { deriv, .. } = self else { return Vec::new() };
        deriv.guards().into_iter().filter(|g| g.is_condition).map(|g| (g.space, g.name)).collect()
    }

    /// The property values `(space, property, value)` that this step relies on.
    pub fn properties(&self) -> Vec<(usize, &str, bool)> {
        match self {
            CardReason::Bridge { space_id, property, positive, domain, .. } => {
                std::iter::once((*space_id, property.as_str(), *positive))
                    .chain(domain.iter().map(|d| (*space_id, d.as_str(), true)))
                    .collect()
            }
            CardReason::GeneralRule { space_id, guards, .. } => {
                guards.iter().map(|g| {
                    let (name, positive) = property_guard(g);
                    (*space_id, name, positive)
                }).collect()
            }
            CardReason::RelationalRule { source, target, guards, deriv, .. } => guards
                .iter()
                .map(|(role, prop, positive)| {
                    let sid = if role == "source" { *source } else { *target };
                    (sid, prop.as_str(), *positive)
                })
                .chain(deriv.guards().into_iter().filter(|g| !g.is_condition).map(|g| (g.space, g.name, g.positive)))
                .collect(),
            CardReason::ConstructionBound { guards, .. } => guards
                .iter()
                .map(|(sid, prop, positive)| (*sid, prop.as_str(), *positive))
                .collect(),
            CardReason::BuiltinOrder { .. }
            | CardReason::AxiomOrder { .. }
            | CardReason::QueryAssumption { .. }
            | CardReason::SpaceComputation { .. }
            | CardReason::Arithmetic { .. }
            | CardReason::FamilySize { .. }
            | CardReason::UncountableCardEqSize { .. }
            | CardReason::NeqUpgrade { .. } => Vec::new(),
        }
    }
}

#[derive(Debug, Clone)]
pub struct CardConflict {
    pub steps: Vec<CardReason>,
    pub summary: String,
}

/// Canonical space functions in index order. Only the first (size) can be finite.
/// The graph stores one dense row per space, including the internal floored card.
pub const CARD_FUNCS: &[&str] = &[
    "size",
    "card",
    "weight",
    "density",
    "cellularity",
    "lindelofDegree",
    "character",
    "piWeight",
    "networkWeight",
    "piCharacter",
    "pseudocharacter",
    "tightness",
    "spread",
    "extent",
    "hereditaryDensity",
    "hereditaryLindelof",
    "compactCoveringNumber",
    "compactCofinality",
    "omegaLindelofDegree",
    "kLindelofDegree",
    "kNetworkWeight",
    "weakLindelofDegree",
    "almostLindelofDegree",
    "openSetCount",
    "regularOpenCount",
    "clopenCount",
    "weakExtent",
    "starLindelofDegree",
    "closedPseudocharacter",
    "diagonalDegree",
    "regularDiagonalDegree",
    "gdeltaLindelofDegree",
    "almostHereditaryLindelof",
    "iWeight",
];

/// Functions on separated spaces enter the graph with guarded floor rules.
/// The corresponding countability equivalences have the indicated class argument.
pub(crate) fn domain_class(func: &str) -> Option<&'static str> {
    match func {
        "pseudocharacter" | "diagonalDegree" => Some("T1Space"),
        "regularDiagonalDegree" => Some("T25Space"),
        "iWeight" => Some("TopologyByExample.FunctionallyHausdorffSpace"),
        "closedPseudocharacter" => Some("T2Space"),
        _ => None,
    }
}

/// The index is resolved once when compiling symbols or interning a new key.
#[inline]
pub fn card_func_id(sym: &str) -> Option<u8> {
    CARD_FUNCS.iter().position(|&name| name == sym).map(|i| i as u8)
}

/// A common upper bound in a rule is the maximum of two space functions.
fn max_func_ids(sym: &str) -> Option<(u8, u8)> {
    let (a, b) = sym.strip_prefix("max(")?.strip_suffix(')')?.split_once(',')?;
    Some((card_func_id(a)?, card_func_id(b)?))
}

/// The variable part of a cardinal bound. Powers in the rule table are
/// right-associative. Limit nesting even if handed an invalid external KB.
pub(crate) fn function_symbol(sym: &str) -> Option<CardSym> {
    let inner = sym.trim_start_matches("2^");
    let powers = (sym.len() - inner.len()) / 2;
    if powers > 2 {
        return None;
    }
    let mut result = if let Some((a, b)) = max_func_ids(inner) {
        CardSym::Max(a, b)
    } else {
        CardSym::Func(card_func_id(inner)?)
    };
    for _ in 0..powers {
        result = CardSym::TwoPow(Box::new(result));
    }
    Some(result)
}

/// Pre-compiled symbol reference for cardinal bridges and rules.
#[derive(Debug, Clone)]
pub enum CardSym {
    /// Standard space function (index into `CARD_FUNCS`).
    Func(u8),
    /// Maximum of two standard space functions.
    Max(u8, u8),
    /// Two raised to the value of an expression on the space.
    TwoPow(Box<CardSym>),
    /// Pre-interned constant node ID in `KbIndex::zfc_cardinal_graph`.
    Const(usize),
    /// Non-standard symbol (rare synthetic KB fallback).
    Other(String),
}

/// Incremental multi-space cardinal order graph.
///
/// Transitive reachability is tracked in a dense `u8` matrix (`0 = none`, `1 = ≤`, `2 = <`)
/// with zero heap allocations per update, while proof trails (`Vec<CardReason>`) are
/// reconstructed lazily on conflict or proof extraction via shortest-path BFS over `direct_edges`.
#[derive(Clone)]
pub struct CardinalGraph {
    nodes: Vec<CardKey>,
    index: HashMap<CardKey, usize>,
    reach: Vec<Vec<u8>>,
    direct_edges: Vec<Vec<Edge>>,
    /// Number of edges recorded so far (the next `Edge::stamp`).
    edge_count: usize,
    before: Vec<Vec<usize>>,
    after: Vec<Vec<usize>>,
    unequals: Vec<(usize, usize, CardReason)>,
    /// Fast O(1) lookup of standard `CardKey::Func(sid, CARD_FUNCS[fi])` node IDs (`usize::MAX` if absent).
    space_funcs: Vec<[usize; CARD_FUNCS.len()]>,
    /// Node IDs of `CardKey::Max` / `CardKey::Min` nodes so `close_powers_and_unequals` skips scanning all nodes.
    max_min_nodes: Vec<usize>,
    /// Pairs (κ, 2^κ), including the named powers among the constants.
    two_powers: Vec<(usize, usize)>,
    /// Explicit powers (base, exponent, value). The named powers of two use two_powers.
    powers: Vec<(usize, usize, usize)>,
    /// Pre-interned standard constant node IDs (populated by `seed_constants`).
    id_zero: usize,
    id_aleph0: usize,
    id_aleph1: usize,
    id_aleph2: usize,
    id_c: usize,
    id_succ_c: usize,
    id_power_one: usize,
    id_power: usize,
    id_double_power_one: usize,
    id_double_power: usize,
}

const STANDARD_NS: &str = "TopologyByExample.Cardinals.Standard.";
const CHAR_NS: &str = "TopologyByExample.CardinalCharacteristics.";

/// Proof trail under construction: deduplicated reasons, premises before conclusions.
#[derive(Default)]
struct Trail {
    steps: Vec<CardReason>,
    seen: HashSet<usize>,
}

impl Trail {
    fn push(&mut self, reason: &CardReason) {
        if !self.steps.contains(reason) {
            self.steps.push(reason.clone());
        }
    }
}

impl CardinalGraph {
    pub fn new_zfc() -> Self {
        let empty = HashSet::new();
        Self::new(&empty)
    }

    pub fn from_zfc_template(template: &Self, axioms: &HashSet<String>) -> Self {
        let mut g = template.clone();
        if !axioms.is_empty() {
            let _ = g.apply_axiom_edges(axioms);
        }
        g
    }

    pub fn new(axioms: &HashSet<String>) -> Self {
        let mut g = Self {
            nodes: Vec::new(),
            index: HashMap::new(),
            reach: Vec::new(),
            direct_edges: Vec::new(),
            edge_count: 0,
            before: Vec::new(),
            after: Vec::new(),
            unequals: Vec::new(),
            space_funcs: Vec::new(),
            max_min_nodes: Vec::new(),
            two_powers: Vec::new(),
            powers: Vec::new(),
            id_zero: 0,
            id_aleph0: 0,
            id_aleph1: 0,
            id_aleph2: 0,
            id_c: 0,
            id_succ_c: 0,
            id_power_one: 0,
            id_power: 0,
            id_double_power_one: 0,
            id_double_power: 0,
        };
        g.seed_constants(axioms);
        g
    }

    /// Look up an already-interned constant node ID by name (for compiling `CardSym`).
    pub fn lookup_const(&self, sym: &str) -> Option<usize> {
        let key = if sym == "zero" {
            CardKey::Nat(0)
        } else if sym == "one" {
            CardKey::Nat(1)
        } else if let Ok(n) = sym.parse::<u64>() {
            CardKey::Nat(n)
        } else {
            CardKey::Const(sym.to_string())
        };
        self.index.get(&key).copied()
    }

    #[inline]
    pub fn resolve_sym(&mut self, sid: usize, sym: &CardSym) -> usize {
        match sym {
            CardSym::Const(id) => *id,
            CardSym::Func(fi) => {
                if let Some(row) = self.space_funcs.get(sid) {
                    let id = row[*fi as usize];
                    if id != usize::MAX {
                        return id;
                    }
                }
                self.intern(CardKey::Func(sid, CARD_FUNCS[*fi as usize].to_string()))
            }
            CardSym::Max(a, b) => {
                let l = self.resolve_sym(sid, &CardSym::Func(*a));
                let r = self.resolve_sym(sid, &CardSym::Func(*b));
                self.intern(CardKey::Max(l, r))
            }
            CardSym::TwoPow(exp) => {
                let e = self.resolve_sym(sid, exp);
                let two = self.intern(CardKey::Nat(2));
                self.intern(CardKey::Pow(two, e))
            }
            CardSym::Other(s) => self.intern_space_symbol(sid, s),
        }
    }

    #[inline]
    pub fn lookup_sym(&self, sid: usize, sym: &CardSym) -> Option<usize> {
        match sym {
            CardSym::Const(id) => Some(*id),
            CardSym::Func(fi) => self
                .space_funcs
                .get(sid)
                .map(|row| row[*fi as usize])
                .filter(|&id| id != usize::MAX),
            CardSym::Max(a, b) => {
                let l = self.lookup_sym(sid, &CardSym::Func(*a))?;
                let r = self.lookup_sym(sid, &CardSym::Func(*b))?;
                self.index.get(&CardKey::Max(l, r)).copied()
            }
            CardSym::TwoPow(exp) => {
                let e = self.lookup_sym(sid, exp)?;
                let two = *self.index.get(&CardKey::Nat(2))?;
                self.index.get(&CardKey::Pow(two, e)).copied()
            }
            CardSym::Other(s) => self.lookup_const(s),
        }
    }

    pub fn intern(&mut self, key: CardKey) -> usize {
        // Normalize small integer constants to Nat(n) so `zero` == `0`, `one` == `1`, `2` == `2`.
        let key = match key {
            CardKey::Const(ref s) if s == "zero" => CardKey::Nat(0),
            CardKey::Const(ref s) if s == "one" => CardKey::Nat(1),
            CardKey::Const(ref s) => {
                if let Ok(n) = s.parse::<u64>() {
                    CardKey::Nat(n)
                } else {
                    key
                }
            }
            other => other,
        };
        if let Some(&id) = self.index.get(&key) {
            return id;
        }
        let id = self.nodes.len();
        if let CardKey::Func(sid, ref fname) = key {
            if let Some(fi) = card_func_id(fname) {
                if sid >= self.space_funcs.len() {
                    self.space_funcs.resize(sid + 1, [usize::MAX; CARD_FUNCS.len()]);
                }
                self.space_funcs[sid][fi as usize] = id;
            }
        } else if matches!(key, CardKey::Max(_, _) | CardKey::Min(_, _)) {
            self.max_min_nodes.push(id);
        }
        self.nodes.push(key.clone());
        self.index.insert(key.clone(), id);
        for row in &mut self.reach {
            row.push(0);
        }
        let mut new_row = vec![0u8; id + 1];
        new_row[id] = 1;
        self.reach.push(new_row);
        self.direct_edges.push(Vec::new());
        self.before.push(vec![id]);
        self.after.push(vec![id]);
        // Wire natural number ordering against existing Nat nodes and aleph0.
        if let CardKey::Nat(n) = key {
            let aleph0 = self.intern(CardKey::Const("aleph0".to_string()));
            let _ = self.add_edge(
                id,
                aleph0,
                true,
                CardReason::BuiltinOrder {
                    desc: format!("{n} < ℵ₀"),
                    lean: format!(
                        "(by exact_mod_cast Cardinal.natCast_lt_aleph0 (n := {n}) : ({n} : Cardinal.{{0}}) < Cardinal.aleph0)"
                    ),
                },
            );
            let existing_nats: Vec<(usize, u64)> = self
                .nodes
                .iter()
                .enumerate()
                .filter_map(|(i, k)| match k {
                    CardKey::Nat(m) if i != id => Some((i, *m)),
                    _ => None,
                })
                .collect();
            for (other_id, m) in existing_nats {
                if n < m {
                    let _ = self.add_edge(
                        id,
                        other_id,
                        true,
                        CardReason::BuiltinOrder {
                            desc: format!("{n} < {m}"),
                            lean: format!("(by norm_num : ({n} : Cardinal.{{0}}) < {m})"),
                        },
                    );
                } else if m < n {
                    let _ = self.add_edge(
                        other_id,
                        id,
                        true,
                        CardReason::BuiltinOrder {
                            desc: format!("{m} < {n}"),
                            lean: format!("(by norm_num : ({m} : Cardinal.{{0}}) < {n})"),
                        },
                    );
                }
            }
        }
        // Wire arithmetic node laws when interning compound nodes.
        match key {
            CardKey::Succ(inner) => {
                let _ = self.add_edge(
                    inner,
                    id,
                    true,
                    CardReason::Arithmetic {
                        desc: format!("{} < {}⁺", self.display_node(inner), self.display_node(inner)),
                        law: ArithLaw::LtSucc,
                        args: self.terms(&[inner]),
                    },
                );
            }
            CardKey::Max(a, b) => {
                let _ = self.add_edge(
                    a,
                    id,
                    false,
                    CardReason::Arithmetic {
                        desc: format!("{} ≤ max", self.display_node(a)),
                        law: ArithLaw::LeMaxLeft,
                        args: self.terms(&[a, b]),
                    },
                );
                let _ = self.add_edge(
                    b,
                    id,
                    false,
                    CardReason::Arithmetic {
                        desc: format!("{} ≤ max", self.display_node(b)),
                        law: ArithLaw::LeMaxRight,
                        args: self.terms(&[a, b]),
                    },
                );
            }
            CardKey::Min(a, b) => {
                let _ = self.add_edge(
                    id,
                    a,
                    false,
                    CardReason::Arithmetic {
                        desc: format!("min ≤ {}", self.display_node(a)),
                        law: ArithLaw::MinLeLeft,
                        args: self.terms(&[a, b]),
                    },
                );
                let _ = self.add_edge(
                    id,
                    b,
                    false,
                    CardReason::Arithmetic {
                        desc: format!("min ≤ {}", self.display_node(b)),
                        law: ArithLaw::MinLeRight,
                        args: self.terms(&[a, b]),
                    },
                );
            }
            CardKey::Pow(base, exp) => {
                self.powers.push((base, exp, id));
                let two = self.intern(CardKey::Nat(2));
                if base == two {
                    self.two_powers.push((exp, id));
                    let _ = self.add_edge(
                        exp,
                        id,
                        true,
                        CardReason::Arithmetic {
                            desc: format!("{} < 2^{}", self.display_node(exp), self.display_node(exp)),
                            law: ArithLaw::Cantor,
                            args: self.terms(&[exp]),
                        },
                    );
                }
            }
            _ => {}
        }
        id
    }

    pub fn display_node(&self, id: usize) -> String {
        match &self.nodes[id] {
            CardKey::Const(s) => match s.as_str() {
                "aleph0" => "ℵ₀".to_string(),
                "aleph1" => "ℵ₁".to_string(),
                "aleph2" => "ℵ₂".to_string(),
                "alephOmega" => "ℵ_ω".to_string(),
                "c" => "𝔠".to_string(),
                "bounding" => "𝔟".to_string(),
                "dominating" => "𝔡".to_string(),
                "splitting" => "𝔰".to_string(),
                "tower" => "𝔱".to_string(),
                "pseudoIntersection" => "𝔭".to_string(),
                "succC" => "𝔠⁺".to_string(),
                "powerOne" => "2^ℵ₁".to_string(),
                "power" => "2^𝔠".to_string(),
                "doublePowerOne" => "2^(2^ℵ₁)".to_string(),
                "doublePower" => "2^(2^𝔠)".to_string(),
                other => other.to_string(),
            },
            CardKey::Nat(n) => n.to_string(),
            CardKey::Var(v) => v.clone(),
            CardKey::Func(sid, f) => format!("{f}(S{sid})"),
            CardKey::Succ(a) => format!("({})⁺", self.display_node(*a)),
            CardKey::Pow(a, b) => format!("{}^{}", self.display_node(*a), self.display_node(*b)),
            CardKey::Max(a, b) => format!("max({}, {})", self.display_node(*a), self.display_node(*b)),
            CardKey::Min(a, b) => format!("min({}, {})", self.display_node(*a), self.display_node(*b)),
            CardKey::Mul(a, b) => format!("({} · {})", self.display_node(*a), self.display_node(*b)),
        }
    }

    fn seed_constants(&mut self, axioms: &HashSet<String>) {
        // Seed standard constants & orderings from cardinals.py.
        for n in [0u64, 1, 2, 3, 4, 8, 93] {
            self.intern(CardKey::Nat(n));
        }
        let strict_pairs = [
            (
                "aleph0",
                "aleph1",
                "(Cardinal.aleph0_lt_aleph_one.{0} : (Cardinal.aleph0 : Cardinal.{0}) < Cardinal.aleph 1)",
            ),
            (
                "aleph1",
                "aleph2",
                "(Cardinal.aleph_lt_aleph.{0}.mpr (by norm_num) : (Cardinal.aleph 1 : Cardinal.{0}) < Cardinal.aleph 2)",
            ),
            (
                "aleph2",
                "alephOmega",
                "(Cardinal.aleph_lt_aleph.{0}.mpr (Ordinal.nat_lt_omega0 2) : (Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.aleph Ordinal.omega0)",
            ),
            ("c", "succC", "Order.lt_succ (Cardinal.continuum : Cardinal.{0})"),
            (
                "aleph0",
                "c",
                "(Cardinal.aleph0_lt_continuum.{0} : (Cardinal.aleph0 : Cardinal.{0}) < Cardinal.continuum)",
            ),
            (
                "aleph1",
                "powerOne",
                "Cardinal.cantor (Cardinal.aleph 1 : Cardinal.{0})",
            ),
            (
                "c",
                "power",
                "Cardinal.cantor (Cardinal.continuum : Cardinal.{0})",
            ),
            (
                "powerOne",
                "doublePowerOne",
                "Cardinal.cantor ((2 : Cardinal.{0}) ^ Cardinal.aleph 1)",
            ),
            (
                "power",
                "doublePower",
                "Cardinal.cantor ((2 : Cardinal.{0}) ^ Cardinal.continuum)",
            ),
        ];
        for (a, b, lean) in strict_pairs {
            let u = self.intern(CardKey::Const(a.to_string()));
            let v = self.intern(CardKey::Const(b.to_string()));
            let _ = self.add_edge(
                u,
                v,
                true,
                CardReason::BuiltinOrder {
                    desc: format!("{} < {}", self.display_node(u), self.display_node(v)),
                    lean: lean.to_string(),
                },
            );
        }
        // aleph1 <= c
        {
            let u = self.intern(CardKey::Const("aleph1".to_string()));
            let v = self.intern(CardKey::Const("c".to_string()));
            let _ = self.add_edge(
                u,
                v,
                false,
                CardReason::BuiltinOrder {
                    desc: "ℵ₁ ≤ 𝔠".to_string(),
                    lean: "(Cardinal.aleph_one_le_continuum.{0} : (Cardinal.aleph 1 : Cardinal.{0}) ≤ Cardinal.continuum)".to_string(),
                },
            );
        }
        // Characteristic intervals from cardinals.py (put direct `dominating ≤ c` BEFORE `densityZeroCof`!)
        let intervals = [
            ("dominating", "aleph1", "c", format!("{CHAR_NS}aleph_one_le_boundingNumber.trans {CHAR_NS}boundingNumber_le_dominatingNumber"), format!("{CHAR_NS}dominatingNumber_le_continuum")),
            ("pseudoIntersection", "aleph1", "tower", format!("{CHAR_NS}aleph_one_le_pseudoIntersectionNumber"), format!("{CHAR_NS}pseudoIntersectionNumber_le_towerNumber")),
            ("tower", "aleph1", "bounding", format!("{CHAR_NS}aleph_one_le_pseudoIntersectionNumber.trans {CHAR_NS}pseudoIntersectionNumber_le_towerNumber"), format!("{CHAR_NS}towerNumber_le_boundingNumber")),
            ("bounding", "aleph1", "dominating", format!("{CHAR_NS}aleph_one_le_boundingNumber"), format!("{CHAR_NS}boundingNumber_le_dominatingNumber")),
            ("splitting", "tower", "dominating", format!("{CHAR_NS}towerNumber_le_splittingNumber"), format!("{CHAR_NS}splittingNumber_le_dominatingNumber")),
            ("boundingStar", "aleph1", "dominating", format!("{STANDARD_NS}aleph_one_le_boundingStar"), format!("{STANDARD_NS}boundingStar_le_dominatingNumber")),
            ("densityZeroCof", "dominating", "c", format!("{STANDARD_NS}dominating_le_densityZeroCof"), format!("{STANDARD_NS}densityZeroCof_le_continuum")),
            ("ordinalFanCof", "aleph1", "powerOne", format!("{STANDARD_NS}aleph_one_le_ordinalFanCof"), format!("{STANDARD_NS}ordinalFanCof_le_power_one")),
            ("cofContinuum", "aleph1", "c", format!("{STANDARD_NS}aleph_one_le_cofContinuum"), "Ordinal.cof_ord_le".to_string()),
            ("logPower", "aleph1", "c", format!("{STANDARD_NS}aleph_one_le_logPower"), format!("{STANDARD_NS}logPower_le_continuum")),
            ("sepCountable", "aleph1", "c", format!("{STANDARD_NS}aleph_one_le_sepCountable"), format!("{STANDARD_NS}sepCountable_le_continuum")),
            ("dominatingOne", "aleph2", "powerOne", format!("{STANDARD_NS}aleph_two_le_dominatingOne"), format!("{STANDARD_NS}dominatingOne_le_power_aleph_one")),
            ("hyperCharacter", "aleph1", "c", format!("{STANDARD_NS}aleph_one_le_hyperCharacter"), format!("{STANDARD_NS}hyperCharacter_le_continuum")),
            ("uniformCharacter", "aleph2", "powerOne", format!("{STANDARD_NS}aleph_two_le_uniformCharacter"), format!("{STANDARD_NS}uniformCharacter_le_powerOne")),
        ];
        for (k, lo, hi, lo_lean, hi_lean) in intervals {
            let kn = self.intern(CardKey::Const(k.to_string()));
            let lon = self.intern(CardKey::Const(lo.to_string()));
            let hin = self.intern(CardKey::Const(hi.to_string()));
            let _ = self.add_edge(
                lon,
                kn,
                false,
                CardReason::BuiltinOrder {
                    desc: format!("{lo} ≤ {k}"),
                    lean: lo_lean,
                },
            );
            let _ = self.add_edge(
                kn,
                hin,
                false,
                CardReason::BuiltinOrder {
                    desc: format!("{k} ≤ {hi}"),
                    lean: hi_lean,
                },
            );
        }
        // Together with the elementary direction already seeded above, p = t.
        let p = self.intern(CardKey::Const("pseudoIntersection".to_string()));
        let t = self.intern(CardKey::Const("tower".to_string()));
        self.add_edge(
            t,
            p,
            false,
            CardReason::BuiltinOrder {
                desc: "𝔱 ≤ 𝔭".to_string(),
                lean: format!("{CHAR_NS}pseudoIntersectionNumber_eq_towerNumber.ge"),
            },
        )
        .expect("the ZFC bounds on 𝔭 and 𝔱 are compatible");
        // Dominating real & uniform weight bounds
        {
            let c = self.intern(CardKey::Const("c".to_string()));
            let dr = self.intern(CardKey::Const("dominatingReal".to_string()));
            let pw = self.intern(CardKey::Const("power".to_string()));
            let uw = self.intern(CardKey::Const("uniformWeight".to_string()));
            let uc = self.intern(CardKey::Const("uniformCharacter".to_string()));
            let _ = self.add_edge(
                c,
                dr,
                true,
                CardReason::BuiltinOrder {
                    desc: "𝔠 < cof(ℕ^𝔠, ≤)".to_string(),
                    lean: format!("{STANDARD_NS}continuum_lt_dominatingReal"),
                },
            );
            let _ = self.add_edge(
                dr,
                pw,
                false,
                CardReason::BuiltinOrder {
                    desc: "cof(ℕ^𝔠, ≤) ≤ 2^𝔠".to_string(),
                    lean: format!("{STANDARD_NS}dominatingReal_le_power"),
                },
            );
            let _ = self.add_edge(
                c,
                uw,
                false,
                CardReason::BuiltinOrder {
                    desc: "𝔠 ≤ uniformWeight".to_string(),
                    lean: "le_max_left _ _".to_string(),
                },
            );
            let _ = self.add_edge(
                uc,
                uw,
                false,
                CardReason::BuiltinOrder {
                    desc: "χ(𝒱) ≤ uniformWeight".to_string(),
                    lean: "le_max_right _ _".to_string(),
                },
            );
        }

        // Cache pre-interned constant node IDs for O(1) access in closure & registration.
        self.id_zero = self.intern(CardKey::Nat(0));
        self.id_aleph0 = self.intern(CardKey::Const("aleph0".to_string()));
        self.id_aleph1 = self.intern(CardKey::Const("aleph1".to_string()));
        self.id_aleph2 = self.intern(CardKey::Const("aleph2".to_string()));
        self.id_c = self.intern(CardKey::Const("c".to_string()));
        self.id_succ_c = self.intern(CardKey::Const("succC".to_string()));
        self.id_power_one = self.intern(CardKey::Const("powerOne".to_string()));
        self.id_power = self.intern(CardKey::Const("power".to_string()));
        self.id_double_power_one = self.intern(CardKey::Const("doublePowerOne".to_string()));
        self.id_double_power = self.intern(CardKey::Const("doublePower".to_string()));
        self.two_powers.extend([
            (self.id_aleph0, self.id_c),
            (self.id_aleph1, self.id_power_one),
            (self.id_c, self.id_power),
            (self.id_power_one, self.id_double_power_one),
            (self.id_power, self.id_double_power),
        ]);

        // Axiom-induced cardinal relations.
        let _ = self.apply_axiom_edges(axioms);
    }

    /// Seed axiom-induced cardinal edges for `axioms` (can be called incrementally when new axioms are assumed).
    pub fn apply_axiom_edges(&mut self, axioms: &HashSet<String>) -> Result<(), CardConflict> {
        if axioms.contains("ch") {
            let c = self.intern(CardKey::Const("c".to_string()));
            let a1 = self.intern(CardKey::Const("aleph1".to_string()));
            self.add_edge(
                c,
                a1,
                false,
                CardReason::AxiomOrder {
                    axiom: "ch".to_string(),
                    desc: "CH gives 𝔠 = ℵ₁".to_string(),
                    lean: "le_of_eq h_ch".to_string(),
                },
            )?;
        }
        if axioms.contains("~ch") {
            let a1 = self.intern(CardKey::Const("aleph1".to_string()));
            let c = self.intern(CardKey::Const("c".to_string()));
            self.add_edge(
                a1,
                c,
                true,
                CardReason::AxiomOrder {
                    axiom: "~ch".to_string(),
                    desc: "¬CH gives ℵ₁ < 𝔠".to_string(),
                    lean: "lt_of_le_of_ne Cardinal.aleph_one_le_continuum (Ne.symm h_not_ch)".to_string(),
                },
            )?;
        }
        if axioms.contains("continuum-aleph-two") {
            let c = self.intern(CardKey::Const("c".to_string()));
            let a2 = self.intern(CardKey::Const("aleph2".to_string()));
            self.add_edge(
                c,
                a2,
                false,
                CardReason::AxiomOrder {
                    axiom: "continuum-aleph-two".to_string(),
                    desc: "𝔠 = ℵ₂".to_string(),
                    lean: "le_of_eq h_c_eq_a2".to_string(),
                },
            )?;
            self.add_edge(
                a2,
                c,
                false,
                CardReason::AxiomOrder {
                    axiom: "continuum-aleph-two".to_string(),
                    desc: "ℵ₂ = 𝔠".to_string(),
                    lean: "ge_of_eq h_c_eq_a2".to_string(),
                },
            )?;
        }
        if axioms.contains("continuum-above-aleph-two") {
            let a2 = self.intern(CardKey::Const("aleph2".to_string()));
            let c = self.intern(CardKey::Const("c".to_string()));
            self.add_edge(
                a2,
                c,
                true,
                CardReason::AxiomOrder {
                    axiom: "continuum-above-aleph-two".to_string(),
                    desc: "ℵ₂ < 𝔠".to_string(),
                    lean: "h_c_gt_a2".to_string(),
                },
            )?;
        }
        if axioms.contains("continuum-at-least-aleph-omega") {
            let aw = self.intern(CardKey::Const("alephOmega".to_string()));
            let c = self.intern(CardKey::Const("c".to_string()));
            self.add_edge(
                aw,
                c,
                false,
                CardReason::AxiomOrder {
                    axiom: "continuum-at-least-aleph-omega".to_string(),
                    desc: "ℵ_ω ≤ 𝔠".to_string(),
                    lean: "h_aw_le_c".to_string(),
                },
            )?;
        }
        if axioms.contains("~continuum-at-least-aleph-omega") {
            let c = self.intern(CardKey::Const("c".to_string()));
            let aw = self.intern(CardKey::Const("alephOmega".to_string()));
            self.add_edge(
                c,
                aw,
                true,
                CardReason::AxiomOrder {
                    axiom: "~continuum-at-least-aleph-omega".to_string(),
                    desc: "𝔠 < ℵ_ω".to_string(),
                    lean: "lt_of_not_ge h_not_aw_le_c".to_string(),
                },
            )?;
        }
        if axioms.contains("continuum-power-aleph-one") {
            let c = self.intern(CardKey::Const("c".to_string()));
            let p1 = self.intern(CardKey::Const("powerOne".to_string()));
            self.add_edge(
                p1,
                c,
                false,
                CardReason::AxiomOrder {
                    axiom: "continuum-power-aleph-one".to_string(),
                    desc: "2^ℵ₁ = 𝔠".to_string(),
                    lean: "le_of_eq h_p1_eq_c".to_string(),
                },
            )?;
            self.add_edge(
                c,
                p1,
                false,
                CardReason::AxiomOrder {
                    axiom: "continuum-power-aleph-one".to_string(),
                    desc: "𝔠 = 2^ℵ₁".to_string(),
                    lean: "ge_of_eq h_p1_eq_c".to_string(),
                },
            )?;
        }
        if axioms.contains("power-continuum-at-least-aleph-omega") {
            let aw = self.intern(CardKey::Const("alephOmega".to_string()));
            let pw = self.intern(CardKey::Const("power".to_string()));
            self.add_edge(
                aw,
                pw,
                false,
                CardReason::AxiomOrder {
                    axiom: "power-continuum-at-least-aleph-omega".to_string(),
                    desc: "ℵ_ω ≤ 2^𝔠".to_string(),
                    lean: "h_aw_le_pw".to_string(),
                },
            )?;
        }
        let char_eq_aleph1 = [
            ("bounding-number-aleph-one", "bounding", "𝔟 = ℵ₁", "ℵ₁ < 𝔟"),
            ("splitting-number-aleph-one", "splitting", "𝔰 = ℵ₁", "ℵ₁ < 𝔰"),
            ("tower-number-aleph-one", "tower", "𝔱 = ℵ₁", "ℵ₁ < 𝔱"),
        ];
        for (ax, ck, desc_pos, desc_neg) in char_eq_aleph1 {
            if axioms.contains(ax) {
                let x = self.intern(CardKey::Const(ck.to_string()));
                let a1 = self.intern(CardKey::Const("aleph1".to_string()));
                self.add_edge(
                    x,
                    a1,
                    false,
                    CardReason::AxiomOrder {
                        axiom: ax.to_string(),
                        desc: desc_pos.to_string(),
                        lean: "le_of_eq h_char_eq_a1".to_string(),
                    },
                )?;
            }
            if axioms.contains(&format!("~{ax}")) {
                let a1 = self.intern(CardKey::Const("aleph1".to_string()));
                let x = self.intern(CardKey::Const(ck.to_string()));
                self.add_edge(
                    a1,
                    x,
                    true,
                    CardReason::AxiomOrder {
                        axiom: format!("~{ax}"),
                        desc: desc_neg.to_string(),
                        lean: "lt_of_le_of_ne _ (Ne.symm h_char_ne_a1)".to_string(),
                    },
                )?;
            }
        }
        let char_eq_c = [
            ("tower-number-continuum", "tower", "𝔱 = 𝔠", "𝔱 < 𝔠"),
            (
                "pseudo-intersection-number-continuum",
                "pseudoIntersection",
                "𝔭 = 𝔠",
                "𝔭 < 𝔠",
            ),
        ];
        for (ax, ck, desc_pos, desc_neg) in char_eq_c {
            if axioms.contains(ax) {
                let c = self.intern(CardKey::Const("c".to_string()));
                let x = self.intern(CardKey::Const(ck.to_string()));
                self.add_edge(
                    c,
                    x,
                    false,
                    CardReason::AxiomOrder {
                        axiom: ax.to_string(),
                        desc: desc_pos.to_string(),
                        lean: "ge_of_eq h_char_eq_c".to_string(),
                    },
                )?;
            }
            if axioms.contains(&format!("~{ax}")) {
                let x = self.intern(CardKey::Const(ck.to_string()));
                let c = self.intern(CardKey::Const("c".to_string()));
                self.add_edge(
                    x,
                    c,
                    true,
                    CardReason::AxiomOrder {
                        axiom: format!("~{ax}"),
                        desc: desc_neg.to_string(),
                        lean: "lt_of_le_of_ne _ h_char_ne_c".to_string(),
                    },
                )?;
            }
        }
        // Monotonicity of 2^x on fixed pairs (`POWERS` in cardinals.py)
        self.close_powers_and_unequals()?;
        Ok(())
    }

    /// The term denoted by node `id`.
    pub fn term(&self, id: usize) -> CardTerm {
        let sub = |i: &usize| Box::new(self.term(*i));
        match &self.nodes[id] {
            CardKey::Const(c) => CardTerm::Const(c.clone()),
            CardKey::Nat(n) => CardTerm::Nat(*n),
            CardKey::Var(v) => CardTerm::Var(v.clone()),
            CardKey::Func(sid, f) => CardTerm::Func(*sid, f.clone()),
            CardKey::Succ(a) => CardTerm::Succ(sub(a)),
            CardKey::Pow(a, b) => CardTerm::Pow(sub(a), sub(b)),
            CardKey::Max(a, b) => CardTerm::Max(sub(a), sub(b)),
            CardKey::Min(a, b) => CardTerm::Min(sub(a), sub(b)),
            CardKey::Mul(a, b) => CardTerm::Mul(sub(a), sub(b)),
        }
    }

    pub fn terms(&self, ids: &[usize]) -> Vec<CardTerm> {
        ids.iter().map(|&i| self.term(i)).collect()
    }

    /// Add edge `a ≤ b` (or `a < b` if `strict`). Returns `Err(CardConflict)` if this creates a strict cycle.
    pub fn add_edge(
        &mut self,
        a: usize,
        b: usize,
        strict: bool,
        reason: CardReason,
    ) -> Result<bool, CardConflict> {
        self.add_derived_edge(a, b, strict, reason, Vec::new())
    }

    /// `add_edge` for an edge inferred from `premises`, which join its proof trail.
    fn add_derived_edge(
        &mut self,
        a: usize,
        b: usize,
        strict: bool,
        reason: CardReason,
        premises: Vec<Premise>,
    ) -> Result<bool, CardConflict> {
        let want: u8 = if strict { 2 } else { 1 };
        if self.reach[a][b] >= want {
            return Ok(false);
        }
        let edge = Edge { to: b, strict, reason, premises, stamp: self.edge_count };
        let rev = self.reach[b][a];
        if rev >= 1 && (strict || rev == 2) {
            let mut trail = Trail::default();
            self.explain_path(b, a, !strict, edge.stamp, &mut trail);
            self.explain_edge(&edge, &mut trail);
            return Err(CardConflict {
                summary: format!(
                    "contradictory cardinal inequality involving {} and {}",
                    self.display_node(a),
                    self.display_node(b)
                ),
                steps: trail.steps,
            });
        }
        self.direct_edges[a].push(edge);
        self.edge_count += 1;
        let mut changed = false;
        let before_a: Vec<(usize, bool)> = self.before[a]
            .iter()
            .map(|&x| (x, self.reach[x][a] == 2))
            .collect();
        let after_b: Vec<(usize, bool)> = self.after[b]
            .iter()
            .map(|&y| (y, self.reach[b][y] == 2))
            .collect();
        for (x, sx) in before_a {
            for &(y, sy) in &after_b {
                let stronger: u8 = if strict || sx || sy { 2 } else { 1 };
                let prev = self.reach[x][y];
                if prev == 0 {
                    self.reach[x][y] = stronger;
                    self.before[y].push(x);
                    self.after[x].push(y);
                    changed = true;
                } else if stronger > prev {
                    self.reach[x][y] = stronger;
                    changed = true;
                }
            }
        }
        Ok(changed)
    }

    /// Shortest-path 2-state BFS over the `direct_edges` older than `before` from `src` to `dst`.
    /// When `require_strict` is true, requires at least one strict (`<`) edge on the path.
    fn find_path(
        &self,
        src: usize,
        dst: usize,
        require_strict: bool,
        before: usize,
    ) -> Option<Vec<&Edge>> {
        if src == dst && !require_strict {
            return Some(Vec::new());
        }
        let n = self.nodes.len();
        let mut visited = vec![[false; 2]; n];
        let mut parent: Vec<[Option<(usize, usize, usize)>; 2]> = vec![[None; 2]; n];
        let mut queue: VecDeque<(usize, usize)> = VecDeque::new();
        visited[src][0] = true;
        queue.push_back((src, 0));

        let mut target_state: Option<(usize, usize)> = None;
        while let Some((u, st)) = queue.pop_front() {
            for (eidx, edge) in self.direct_edges[u].iter().enumerate() {
                if edge.stamp >= before {
                    break;
                }
                let v = edge.to;
                let nst = if st == 1 || edge.strict { 1 } else { 0 };
                if !visited[v][nst] {
                    visited[v][nst] = true;
                    parent[v][nst] = Some((u, st, eidx));
                    if v == dst && (!require_strict || nst == 1) {
                        target_state = Some((v, nst));
                        break;
                    }
                    queue.push_back((v, nst));
                }
            }
            if target_state.is_some() {
                break;
            }
        }

        let (mut cur_v, mut cur_st) = target_state?;
        let mut path: Vec<&Edge> = Vec::new();
        while let Some((pv, pst, eidx)) = parent[cur_v][cur_st] {
            path.push(&self.direct_edges[pv][eidx]);
            cur_v = pv;
            cur_st = pst;
        }
        path.reverse();
        Some(path)
    }

    /// Append to `trail` the reasons behind `src ≤ dst` (`<` if `strict`), using edges older than `before`.
    fn explain_path(&self, src: usize, dst: usize, strict: bool, before: usize, trail: &mut Trail) {
        for edge in self.find_path(src, dst, strict, before).unwrap_or_default() {
            self.explain_edge(edge, trail);
        }
    }

    /// Append to `trail` the premises of `edge`, recursively, and then its own reason.
    fn explain_edge(&self, edge: &Edge, trail: &mut Trail) {
        if !trail.seen.insert(edge.stamp) {
            return;
        }
        for premise in &edge.premises {
            match premise {
                Premise::Path(a, b, strict) => {
                    self.explain_path(*a, *b, *strict, edge.stamp, trail);
                }
                Premise::Fact(reason) => trail.push(reason),
            }
        }
        trail.push(&edge.reason);
    }

    /// The conflict between `a = b`, as derived in the graph, and the asserted `a ≠ b`.
    fn unequal_conflict(&self, a: usize, b: usize, reason: &CardReason) -> CardConflict {
        let mut trail = Trail::default();
        self.explain_path(a, b, self.is_lt(a, b), usize::MAX, &mut trail);
        self.explain_path(b, a, self.is_lt(b, a), usize::MAX, &mut trail);
        trail.push(reason);
        CardConflict {
            summary: format!(
                "{} = {} contradicts {} != {}",
                self.display_node(a),
                self.display_node(b),
                self.display_node(a),
                self.display_node(b)
            ),
            steps: trail.steps,
        }
    }

    pub fn add_cmp(
        &mut self,
        a: usize,
        op: CmpOp,
        b: usize,
        reason: CardReason,
    ) -> Result<(), CardConflict> {
        match op {
            CmpOp::Le => {
                self.add_edge(a, b, false, reason)?;
            }
            CmpOp::Lt => {
                self.add_edge(a, b, true, reason)?;
            }
            CmpOp::Ge => {
                self.add_edge(b, a, false, reason)?;
            }
            CmpOp::Gt => {
                self.add_edge(b, a, true, reason)?;
            }
            CmpOp::Eq => {
                self.add_edge(a, b, false, reason.clone())?;
                self.add_edge(b, a, false, reason)?;
            }
            CmpOp::Ne => {
                if self.is_equal(a, b) {
                    return Err(self.unequal_conflict(a, b, &reason));
                }
                self.unequals.push((a, b, reason));
            }
        }
        Ok(())
    }

    pub fn close_powers_and_unequals(&mut self) -> Result<bool, CardConflict> {
        let mut any_changed = false;
        let succs = [
            (self.id_aleph0, self.id_aleph1, "aleph0", "aleph1"),
            (self.id_aleph1, self.id_aleph2, "aleph1", "aleph2"),
            (self.id_c, self.id_succ_c, "c", "succC"),
        ];
        let one = self.id_aleph1;
        let zero = self.id_aleph0;
        let mut scratch: Vec<usize> = Vec::new();
        loop {
            let mut changed = false;
            if !self.unequals.is_empty() {
                let unequals = self.unequals.clone();
                for (a, b, reason) in unequals {
                    if self.is_equal(a, b) {
                        return Err(self.unequal_conflict(a, b, &reason));
                    }
                    if self.is_le(a, b) && !self.is_lt(a, b) {
                        if self.add_derived_edge(
                            a,
                            b,
                            true,
                            CardReason::NeqUpgrade {
                                desc: format!("{} ≤ {} and ≠ gives <", self.display_node(a), self.display_node(b)),
                            },
                            vec![Premise::Path(a, b, false), Premise::Fact(reason)],
                        )? {
                            changed = true;
                        }
                    } else if self.is_le(b, a) && !self.is_lt(b, a) {
                        if self.add_derived_edge(
                            b,
                            a,
                            true,
                            CardReason::NeqUpgrade {
                                desc: format!("{} ≤ {} and ≠ gives <", self.display_node(b), self.display_node(a)),
                            },
                            vec![Premise::Path(b, a, false), Premise::Fact(reason)],
                        )? {
                            changed = true;
                        }
                    }
                }
            }

            // Monotonicity of 2^x over known power pairs
            for i in 0..self.two_powers.len() {
                let (u1, v1) = self.two_powers[i];
                for j in 0..self.two_powers.len() {
                    let (u2, v2) = self.two_powers[j];
                    if v1 != v2 && self.is_le(u1, u2) && !self.is_le(v1, v2) {
                        let label = |n| match &self.nodes[n] {
                            CardKey::Const(name) => name.clone(),
                            _ => self.display_node(n),
                        };
                        let a1 = label(u1);
                        let a2 = label(u2);
                        if self.add_derived_edge(
                            v1,
                            v2,
                            false,
                            CardReason::Arithmetic {
                                desc: format!("2^{a1} ≤ 2^{a2} from {a1} ≤ {a2}"),
                                law: ArithLaw::PowerMono,
                                args: self.terms(&[u1, u2, v1, v2]),
                            },
                            vec![Premise::Path(u1, u2, false)],
                        )? {
                            changed = true;
                        }
                    }
                }
            }

            for i in 0..self.powers.len() {
                let (a, k, p) = self.powers[i];
                for j in 0..self.powers.len() {
                    let (b, l, q) = self.powers[j];
                    if self.is_le(p, q) || !self.is_le(a, b) || !self.is_le(k, l) {
                        continue;
                    }
                    let mut premises = vec![Premise::Path(a, b, false)];
                    let law = if k == l {
                        ArithLaw::PowerBaseMono
                    } else if self.is_lt(self.id_zero, b) {
                        premises.push(Premise::Path(k, l, false));
                        premises.push(Premise::Path(self.id_zero, b, true));
                        ArithLaw::PowerBothMono
                    } else {
                        // In particular 0^0 = 1 but 0^1 = 0.
                        continue;
                    };
                    changed |= self.add_derived_edge(
                        p,
                        q,
                        false,
                        CardReason::Arithmetic {
                            desc: format!(
                                "{} ≤ {} by monotonicity of cardinal powers",
                                self.display_node(p), self.display_node(q),
                            ),
                            law,
                            args: self.terms(&[a, b, k, l, p, q]),
                        },
                        premises,
                    )?;
                }
            }

            // A strict upper bound by the first uncountable cardinal gives
            // the countable bound used by the weight and density bridges.
            scratch.clear();
            for &x in &self.before[one] {
                if self.is_lt(x, one) && !self.is_le(x, zero) {
                    scratch.push(x);
                }
            }
            for &x in &scratch {
                changed |= self.add_derived_edge(x, zero, false, CardReason::Arithmetic {
                    desc: format!("{} < ℵ₁ implies {} ≤ ℵ₀", self.display_node(x), self.display_node(x)),
                    law: ArithLaw::LtAlephOne,
                    args: self.terms(&[x]),
                },
                vec![Premise::Path(x, one, true)],
)?;
            }

            // Successor law: if x < y then x⁺ ≤ y (for fixed successors)
            for &(na, ns, a, s) in &succs {
                scratch.clear();
                for &y in &self.after[na] {
                    if y != ns && self.is_lt(na, y) && !self.is_le(ns, y) {
                        scratch.push(y);
                    }
                }
                for &y in &scratch {
                    if self.add_derived_edge(
                        ns,
                        y,
                        false,
                        CardReason::Arithmetic {
                            desc: format!("{a} < {} ⇒ {s} ≤ {}", self.display_node(y), self.display_node(y)),
                            law: ArithLaw::SuccLe,
                            args: self.terms(&[na, ns, y]),
                        },
                        vec![Premise::Path(na, y, true)],
                    )? {
                        changed = true;
                    }
                }
            }

            // Universal properties of `max` and `min`:
            // `a ≤ c ∧ b ≤ c ⇒ max(a, b) ≤ c` and `c ≤ a ∧ c ≤ b ⇒ c ≤ min(a, b)`.
            if !self.max_min_nodes.is_empty() {
                let mm_len = self.max_min_nodes.len();
                for idx in 0..mm_len {
                    let m = self.max_min_nodes[idx];
                    match self.nodes[m] {
                        CardKey::Max(a, b) => {
                            scratch.clear();
                            for &c in &self.after[a] {
                                if c != m && self.is_le(b, c) && !self.is_le(m, c) {
                                    scratch.push(c);
                                }
                            }
                            for &c in &scratch {
                                if self.add_derived_edge(
                                    m,
                                    c,
                                    false,
                                    CardReason::Arithmetic {
                                        desc: format!(
                                            "{} ≤ {}",
                                            self.display_node(m),
                                            self.display_node(c)
                                        ),
                                        law: ArithLaw::MaxLe,
                                        args: self.terms(&[a, b, c]),
                                    },
                                    vec![Premise::Path(a, c, false), Premise::Path(b, c, false)],
                                )? {
                                    changed = true;
                                }
                            }
                        }
                        CardKey::Min(a, b) => {
                            scratch.clear();
                            for &c in &self.before[a] {
                                if c != m && self.is_le(c, b) && !self.is_le(c, m) {
                                    scratch.push(c);
                                }
                            }
                            for &c in &scratch {
                                if self.add_derived_edge(
                                    c,
                                    m,
                                    false,
                                    CardReason::Arithmetic {
                                        desc: format!(
                                            "{} ≤ {}",
                                            self.display_node(c),
                                            self.display_node(m)
                                        ),
                                        law: ArithLaw::LeMin,
                                        args: self.terms(&[a, b, c]),
                                    },
                                    vec![Premise::Path(c, a, false), Premise::Path(c, b, false)],
                                )? {
                                    changed = true;
                                }
                            }
                        }
                        _ => {}
                    }
                }
            }

            if !changed {
                break;
            }
            any_changed = true;
        }
        Ok(any_changed)
    }

    #[inline]
    pub fn is_le(&self, a: usize, b: usize) -> bool {
        self.reach[a][b] >= 1
    }

    #[inline]
    pub fn is_lt(&self, a: usize, b: usize) -> bool {
        self.reach[a][b] == 2
    }

    #[inline]
    pub fn is_equal(&self, a: usize, b: usize) -> bool {
        self.is_le(a, b) && self.is_le(b, a)
    }

    pub fn is_ne(&self, a: usize, b: usize) -> bool {
        self.is_lt(a, b)
            || self.is_lt(b, a)
            || self
                .unequals
                .iter()
                .any(|&(x, y, _)| (x == a && y == b) || (x == b && y == a))
    }

    /// Evaluate whether `a op b` is definitively `Some(true)`, `Some(false)`, or `None` (unknown).
    pub fn check_cmp(&self, a: usize, op: CmpOp, b: usize) -> Option<bool> {
        match op {
            CmpOp::Eq => {
                if self.is_equal(a, b) {
                    Some(true)
                } else if self.is_ne(a, b) {
                    Some(false)
                } else {
                    None
                }
            }
            CmpOp::Ne => self.check_cmp(a, CmpOp::Eq, b).map(|v| !v),
            CmpOp::Le => {
                if self.is_le(a, b) {
                    Some(true)
                } else if self.is_lt(b, a) {
                    Some(false)
                } else {
                    None
                }
            }
            CmpOp::Lt => {
                if self.is_lt(a, b) {
                    Some(true)
                } else if self.is_le(b, a) {
                    Some(false)
                } else {
                    None
                }
            }
            CmpOp::Ge => self.check_cmp(b, CmpOp::Le, a),
            CmpOp::Gt => self.check_cmp(b, CmpOp::Lt, a),
        }
    }

    /// The steps that settle `a op b`, whichever value `check_cmp` gives it.
    pub fn explain_cmp(&self, a: usize, op: CmpOp, b: usize) -> Vec<CardReason> {
        let mut trail = Trail::default();
        let mut explain = |x, y, strict| self.explain_path(x, y, strict, usize::MAX, &mut trail);
        match op {
            CmpOp::Eq | CmpOp::Ne => {
                if self.is_equal(a, b) {
                    explain(a, b, false);
                    explain(b, a, false);
                } else if self.is_lt(a, b) {
                    explain(a, b, true);
                } else if self.is_lt(b, a) {
                    explain(b, a, true);
                } else if let Some((_, _, reason)) =
                    self.unequals.iter().find(|&&(x, y, _)| (x, y) == (a, b) || (x, y) == (b, a))
                {
                    trail.push(reason);
                }
            }
            CmpOp::Le if self.is_le(a, b) => explain(a, b, false),
            CmpOp::Le => explain(b, a, true),
            CmpOp::Lt if self.is_lt(a, b) => explain(a, b, true),
            CmpOp::Lt => explain(b, a, false),
            CmpOp::Ge => return self.explain_cmp(b, CmpOp::Le, a),
            CmpOp::Gt => return self.explain_cmp(b, CmpOp::Lt, a),
        }
        trail.steps
    }

    /// Seed the standard floor edges for a newly registered space `sid`.
    pub fn register_space(&mut self, sid: usize) {
        let zero = self.intern(CardKey::Nat(0));
        let aleph0 = self.intern(CardKey::Const("aleph0".to_string()));
        let size = self.intern(CardKey::Func(sid, "size".to_string()));
        let card = self.intern(CardKey::Func(sid, "card".to_string()));
        let _ = self.add_edge(
            zero,
            size,
            false,
            CardReason::BuiltinOrder {
                desc: "0 ≤ |X|".to_string(),
                lean: "Cardinal.zero_le _".to_string(),
            },
        );
        let _ = self.add_edge(
            size,
            card,
            false,
            CardReason::GeneralRule {
                space_id: sid,
                rule: None,
                desc: "|X| ≤ max(ℵ₀, |X|)".to_string(),
                lean: "TopologyByExample.Cardinals.mk_le_card".to_string(),
                guards: Vec::new(),
            },
        );
        // The other direction is already supplied by the two lower bounds.
        let floor = self.intern(CardKey::Max(aleph0, size));
        let _ = self.add_edge(
            card,
            floor,
            false,
            CardReason::Arithmetic {
                desc: "card(X) = max(ℵ₀, |X|)".to_string(),
                law: ArithLaw::CardFloor,
                args: self.terms(&[card, size]),
            },
        );
        for &f in &CARD_FUNCS[1..] {
            if domain_class(f).is_some() {
                continue;
            }
            let fn_node = self.intern(CardKey::Func(sid, f.to_string()));
            let _ = self.add_edge(
                aleph0,
                fn_node,
                false,
                CardReason::GeneralRule {
                    space_id: sid,
                    rule: None,
                    desc: format!("ℵ₀ ≤ {f}"),
                    lean: format!("TopologyByExample.Cardinals.aleph0_le_{f}"),
                    guards: Vec::new(),
                },
            );
        }
    }

    /// Intern a `CardExpr` using a resolver closure mapping `SpaceExpr` to `space_node_id`.
    pub fn intern_expr<F>(&mut self, expr: &CardExpr, resolve_space: &mut F) -> usize
    where
        F: FnMut(&crate::ast::SpaceExpr) -> usize,
    {
        match expr {
            CardExpr::Const { id } => self.intern(CardKey::Const(id.clone())),
            CardExpr::Nat { value } => self.intern(CardKey::Nat(*value)),
            CardExpr::Var { name } => self.intern(CardKey::Var(name.clone())),
            CardExpr::Func { func, space } => {
                let sid = resolve_space(space);
                self.intern(CardKey::Func(sid, func.clone()))
            }
            CardExpr::Succ { inner } => {
                let a = self.intern_expr(inner, resolve_space);
                self.intern(CardKey::Succ(a))
            }
            CardExpr::Pow { base, exp } => {
                let a = self.intern_expr(base, resolve_space);
                let b = self.intern_expr(exp, resolve_space);
                self.intern(CardKey::Pow(a, b))
            }
            CardExpr::Max { left, right } => {
                let a = self.intern_expr(left, resolve_space);
                let b = self.intern_expr(right, resolve_space);
                self.intern(CardKey::Max(a, b))
            }
            CardExpr::Min { left, right } => {
                let a = self.intern_expr(left, resolve_space);
                let b = self.intern_expr(right, resolve_space);
                self.intern(CardKey::Min(a, b))
            }
            CardExpr::Mul { left, right } => {
                let a = self.intern_expr(left, resolve_space);
                let b = self.intern_expr(right, resolve_space);
                self.intern(CardKey::Mul(a, b))
            }
        }
    }

    /// Resolve a cardinal token from `cardinals.yaml` (`size`, `weight`, `aleph0`, `c`, `"2"`, etc.)
    /// in the context of a single space `sid`.
    pub fn intern_space_symbol(&mut self, sid: usize, sym: &str) -> usize {
        if sym == "alephOmegaSucc" {
            let omega = self.intern(CardKey::Const("alephOmega".to_string()));
            return self.intern(CardKey::Succ(omega));
        }
        if let Ok(n) = sym.parse::<u64>() {
            return self.intern(CardKey::Nat(n));
        }
        if let Some(func) = function_symbol(sym) {
            self.resolve_sym(sid, &func)
        } else {
            self.intern(CardKey::Const(sym.to_string()))
        }
    }

    /// Apply all KB cardinal rules (`RULES`) whose property guards and weak-inequality `needs` hold on `sid`,
    /// plus `aleph0 < card => card = size`, using bitset property membership and pre-compiled symbols.
    pub fn propagate_space_rules_bits(
        &mut self,
        sid: usize,
        kb: &KbIndex,
        known_true_bits: &[u64],
        known_false_bits: &[u64],
    ) -> Result<bool, CardConflict> {
        #[inline]
        fn has_bit(bits: &[u64], pi: usize) -> bool {
            (bits[pi / 64] >> (pi % 64)) & 1 != 0
        }
        let mut any = false;
        let a0 = self.id_aleph0;
        let card = self.resolve_sym(sid, &CardSym::Func(1));
        let size = self.resolve_sym(sid, &CardSym::Func(0));
        loop {
            let mut changed = false;
            for (ri, cr) in kb.compiled_cardinal_rules.iter().enumerate() {
                if !cr.valid {
                    continue;
                }
                if !cr.guard_pis.iter().all(|&(pi, positive)| {
                    has_bit(if positive { known_true_bits } else { known_false_bits }, pi)
                }) {
                    continue;
                }
                let nl = self.resolve_sym(sid, &cr.left);
                let nr = self.resolve_sym(sid, &cr.right);
                if self.is_le(nl, nr) {
                    continue;
                }
                let premises: Option<Vec<Premise>> = cr
                    .needs
                    .iter()
                    .map(|(a, b)| {
                        let (na, nb) = (self.lookup_sym(sid, a)?, self.lookup_sym(sid, b)?);
                        self.is_le(na, nb).then_some(Premise::Path(na, nb, false))
                    })
                    .collect();
                let Some(premises) = premises else {
                    continue;
                };
                let rule = &kb.kb.cardinal_rules[ri];
                if self.add_derived_edge(
                    nl,
                    nr,
                    false,
                    CardReason::GeneralRule {
                        space_id: sid,
                        rule: Some(ri),
                        lean: rule.lean.clone(),
                        guards: rule.guards.clone(),
                        desc: format!("{} ≤ {}", rule.left, rule.right),
                    },
                    premises,
                )? {
                    changed = true;
                }
            }
            // If ℵ₀ < card(sid), then card(sid) ≤ size(sid).
            if self.is_lt(a0, card) && !self.is_le(card, size) {
                if self.add_derived_edge(
                    card,
                    size,
                    false,
                    CardReason::UncountableCardEqSize { space_id: sid },
                    vec![Premise::Path(a0, card, true)],
                )? {
                    changed = true;
                }
            }
            if self.close_powers_and_unequals()? {
                changed = true;
            }
            if !changed {
                break;
            }
            any = true;
        }
        Ok(any)
    }

    /// Infer binary properties on `sid` implied by the current cardinal graph via `BRIDGES`
    /// using bitset property membership and pre-compiled symbols.
    /// Returns `(bridge_idx, prop_idx, val)`.
    pub fn implied_bridges_bits(
        &self,
        sid: usize,
        kb: &KbIndex,
        known_true_bits: &[u64],
    ) -> Vec<(usize, usize, bool)> {
        #[inline]
        fn has_bit(bits: &[u64], pi: usize) -> bool {
            (bits[pi / 64] >> (pi % 64)) & 1 != 0
        }
        let mut out = Vec::new();
        for (bi, cb) in kb.compiled_cardinal_bridges.iter().enumerate() {
            let Some(prop_pi) = cb.prop_pi else { continue };
            if let Some(dom_pi) = cb.domain_pi {
                if !has_bit(known_true_bits, dom_pi) {
                    continue;
                }
            } else if cb.has_unknown_domain {
                continue;
            }
            let (Some(nl), Some(nr)) = (
                self.lookup_sym(sid, &cb.left),
                self.lookup_sym(sid, &cb.right),
            ) else {
                continue;
            };
            if let Some(val) = self.check_cmp(nl, cb.op, nr) {
                out.push((bi, prop_pi, val));
            }
        }
        out
    }

    /// Apply all KB cardinal rules (`RULES`) whose property guards and weak-inequality `needs` hold on `sid`,
    /// plus `aleph0 < card => card = size`.
    pub fn propagate_space_rules(
        &mut self,
        sid: usize,
        kb: &KbIndex,
        known_true_props: &HashSet<String>,
    ) -> Result<bool, CardConflict> {
        let mut any = false;
        loop {
            let mut changed = false;
            for (ri, rule) in kb.kb.cardinal_rules.iter().enumerate() {
                if !rule.guards.iter().all(|g| known_true_props.contains(g)) {
                    continue;
                }
                let premises: Option<Vec<Premise>> = rule
                    .needs
                    .iter()
                    .map(|(a, b)| {
                        let na = self.intern_space_symbol(sid, a);
                        let nb = self.intern_space_symbol(sid, b);
                        self.is_le(na, nb).then_some(Premise::Path(na, nb, false))
                    })
                    .collect();
                let Some(premises) = premises else {
                    continue;
                };
                let nl = self.intern_space_symbol(sid, &rule.left);
                let nr = self.intern_space_symbol(sid, &rule.right);
                if self.add_derived_edge(
                    nl,
                    nr,
                    false,
                    CardReason::GeneralRule {
                        space_id: sid,
                        rule: Some(ri),
                        lean: rule.lean.clone(),
                        guards: rule.guards.clone(),
                        desc: format!("{} ≤ {}", rule.left, rule.right),
                    },
                    premises,
                )? {
                    changed = true;
                }
            }
            // If ℵ₀ < card(sid), then card(sid) ≤ size(sid).
            let a0 = self.intern(CardKey::Const("aleph0".to_string()));
            let card = self.intern(CardKey::Func(sid, "card".to_string()));
            let size = self.intern(CardKey::Func(sid, "size".to_string()));
            if self.is_lt(a0, card) && !self.is_le(card, size) {
                if self.add_derived_edge(
                    card,
                    size,
                    false,
                    CardReason::UncountableCardEqSize { space_id: sid },
                    vec![Premise::Path(a0, card, true)],
                )? {
                    changed = true;
                }
            }
            if self.close_powers_and_unequals()? {
                changed = true;
            }
            if !changed {
                break;
            }
            any = true;
        }
        Ok(any)
    }

    /// Infer binary properties on `sid` implied by the current cardinal graph via `BRIDGES`.
    pub fn implied_bridges(
        &mut self,
        sid: usize,
        kb: &KbIndex,
        known_true_props: &HashSet<String>,
    ) -> Vec<(String, bool, String)> {
        let mut out = Vec::new();
        for b in &kb.kb.cardinal_bridges {
            if let Some(ref dom) = b.domain {
                if !known_true_props.contains(dom) {
                    continue;
                }
            }
            let nl = self.intern_space_symbol(sid, &b.left);
            let nr = self.intern_space_symbol(sid, &b.right);
            let op = match b.op.as_str() {
                "=" => CmpOp::Eq,
                "<=" | "≤" => CmpOp::Le,
                "<" => CmpOp::Lt,
                _ => continue,
            };
            if let Some(val) = self.check_cmp(nl, op, nr) {
                out.push((b.property.clone(), val, b.lean.clone()));
            }
        }
        out
    }
}

fn flip_cmp(op: CmpOp) -> CmpOp {
    match op {
        CmpOp::Eq => CmpOp::Eq,
        CmpOp::Ne => CmpOp::Ne,
        CmpOp::Lt => CmpOp::Gt,
        CmpOp::Le => CmpOp::Ge,
        CmpOp::Gt => CmpOp::Lt,
        CmpOp::Ge => CmpOp::Le,
    }
}

fn card_expr_symbol_for_var(var: &str, expr: &CardExpr) -> Option<String> {
    match expr {
        CardExpr::Func { func, space } => {
            if matches!(space.as_ref(), crate::ast::SpaceExpr::Var { name } if name == var) {
                Some(func.clone())
            } else {
                None
            }
        }
        CardExpr::Const { id } => Some(match id.as_str() {
            "0" | "zero" => "zero".to_string(),
            "1" | "one" => "one".to_string(),
            other => other.to_string(),
        }),
        CardExpr::Nat { value } => Some(match *value {
            0 => "zero".to_string(),
            1 => "one".to_string(),
            n => n.to_string(),
        }),
        CardExpr::Pow { base, exp } => {
            let b = card_expr_symbol_for_var(var, base)?;
            let e = card_expr_symbol_for_var(var, exp)?;
            if b == "2" {
                match e.as_str() {
                    "aleph0" => Some("c".to_string()),
                    "aleph1" => Some("powerOne".to_string()),
                    "c" => Some("power".to_string()),
                    "power" => Some("doublePower".to_string()),
                    _ => None,
                }
            } else {
                None
            }
        }
        _ => None,
    }
}

/// If `left op right` on variable `var` is ZFC-equivalent to a single binary property literal
/// via an unconditional `CardinalBridgeDef` in `kb` (e.g. `size(x) >= aleph_0 <-> ~finite(x)`,
/// `w(x) <= aleph_0 <-> second-countable(x)`, `|x| > aleph_0 <-> ~countable(x)`), return
/// `Some((prop_idx, positive))`.
pub fn card_cmp_to_exact_prop_lit(
    var: &str,
    left: &CardExpr,
    op: CmpOp,
    right: &CardExpr,
    kb: &KbIndex,
) -> Option<(usize, bool)> {
    let l = card_expr_symbol_for_var(var, left)?;
    let r = card_expr_symbol_for_var(var, right)?;

    let check_dir = |lhs: &str, cmp: CmpOp, rhs: &str| -> Option<(usize, bool)> {
        for b in &kb.kb.cardinal_bridges {
            if b.domain.as_deref().is_some_and(|d| !d.is_empty()) {
                continue;
            }
            let Some(&pi) = kb.prop_idx.get(&b.property) else {
                continue;
            };
            // Standard cardinal invariants floored at `aleph0` (`weight = aleph0`, `density = aleph0`, ...):
            // since `f(X) >= aleph0` holds unconditionally, `f = aleph0`, `f <= aleph0`, `f < aleph1`
            // are all ZFC-equivalent to the property, and `f != aleph0`, `f > aleph0`, `f >= aleph1`
            // are all ZFC-equivalent to its negation.
            if b.op == "=" && b.right == "aleph0" && b.left != "size" && b.left != "card" {
                if lhs == b.left {
                    if (rhs == "aleph0" && matches!(cmp, CmpOp::Eq | CmpOp::Le))
                        || (rhs == "aleph1" && cmp == CmpOp::Lt)
                    {
                        return Some((pi, true));
                    }
                    if (rhs == "aleph0" && matches!(cmp, CmpOp::Ne | CmpOp::Gt))
                        || (rhs == "aleph1" && cmp == CmpOp::Ge)
                    {
                        return Some((pi, false));
                    }
                }
            }
            // Special discrete cardinal thresholds on `size`:
            if b.left == "size" && lhs == "size" {
                if b.op == "=" && b.right == "zero" {
                    if (rhs == "zero" && matches!(cmp, CmpOp::Eq | CmpOp::Le))
                        || (rhs == "one" && cmp == CmpOp::Lt)
                    {
                        return Some((pi, true));
                    }
                    if (rhs == "zero" && matches!(cmp, CmpOp::Ne | CmpOp::Gt))
                        || (rhs == "one" && cmp == CmpOp::Ge)
                    {
                        return Some((pi, false));
                    }
                }
                if b.op == "<=" && b.right == "one" {
                    if (rhs == "one" && cmp == CmpOp::Le) || (rhs == "2" && cmp == CmpOp::Lt) {
                        return Some((pi, true));
                    }
                    if (rhs == "one" && cmp == CmpOp::Gt) || (rhs == "2" && cmp == CmpOp::Ge) {
                        return Some((pi, false));
                    }
                }
                if b.op == "<=" && b.right == "aleph0" {
                    if (rhs == "aleph0" && cmp == CmpOp::Le) || (rhs == "aleph1" && cmp == CmpOp::Lt)
                    {
                        return Some((pi, true));
                    }
                    if (rhs == "aleph0" && cmp == CmpOp::Gt) || (rhs == "aleph1" && cmp == CmpOp::Ge)
                    {
                        return Some((pi, false));
                    }
                }
            }
            // Exact general bridge match (positive or exact negation):
            if lhs == b.left && rhs == b.right {
                match (b.op.as_str(), cmp) {
                    ("=", CmpOp::Eq) | ("<=" | "≤", CmpOp::Le) | ("<", CmpOp::Lt) => {
                        return Some((pi, true));
                    }
                    ("=", CmpOp::Ne) | ("<=" | "≤", CmpOp::Gt) | ("<", CmpOp::Ge) => {
                        return Some((pi, false));
                    }
                    _ => {}
                }
            }
        }
        None
    };

    check_dir(&l, op, &r).or_else(|| check_dir(&r, flip_cmp(op), &l))
}

#[cfg(test)]
mod tests {
    use super::*;

    fn assume(desc: &str) -> CardReason {
        CardReason::QueryAssumption { desc: desc.to_string() }
    }

    fn position(steps: &[CardReason], wanted: &str) -> usize {
        steps
            .iter()
            .position(|s| {
                matches!(s, CardReason::QueryAssumption { desc }
                    | CardReason::BuiltinOrder { desc, .. }
                    | CardReason::Arithmetic { desc, .. }
                    | CardReason::NeqUpgrade { desc } if desc == wanted)
            })
            .unwrap_or_else(|| panic!("no step `{wanted}` in {steps:#?}"))
    }

    #[test]
    fn neither_strict_order_between_p_and_t_is_possible() {
        for (lo, hi) in [("tower", "pseudoIntersection"), ("pseudoIntersection", "tower")] {
            let mut g = CardinalGraph::new_zfc();
            let l = g.intern_space_symbol(0, lo);
            let h = g.intern_space_symbol(0, hi);
            let proof = g.add_edge(l, h, true, assume("strict inequality")).unwrap_err();
            if lo == "pseudoIntersection" {
                assert!(proof.steps.iter().any(|r| matches!(r,
                    CardReason::BuiltinOrder { lean, .. }
                        if lean.ends_with("pseudoIntersectionNumber_eq_towerNumber.ge")
                )));
            }
        }
    }

    #[test]
    fn scale_space_size_is_the_successor_of_aleph_omega() {
        let mut g = CardinalGraph::new_zfc();
        let omega = g.intern_space_symbol(0, "alephOmega");
        let size = g.intern_space_symbol(0, "alephOmegaSucc");
        assert_eq!(size, g.intern(CardKey::Succ(omega)));
        assert!(g.add_edge(size, omega, false, assume("size ≤ ℵω")).is_err());
    }

    #[test]
    fn power_monotonicity_is_explained_by_its_premise() {
        let mut g = CardinalGraph::new_zfc();
        g.close_powers_and_unequals().unwrap();
        let d = g.intern(CardKey::Var("d".to_string()));
        g.add_edge(g.id_power, d, false, assume("2^c ≤ d")).unwrap();
        let steps = g.add_edge(d, g.id_aleph1, false, assume("d ≤ ℵ₁")).unwrap_err().steps;
        let mono = position(&steps, "2^aleph1 ≤ 2^c from aleph1 ≤ c");
        assert!(position(&steps, "ℵ₁ ≤ 𝔠") < mono);
        let CardReason::Arithmetic { law, args, .. } = &steps[mono] else { unreachable!() };
        assert_eq!(*law, ArithLaw::PowerMono);
        assert_eq!(args.len(), 4);
    }

    #[test]
    fn powers_of_functions_use_weak_monotonicity_and_keep_the_exponent() {
        let mut g = CardinalGraph::new_zfc();
        let d = g.intern_space_symbol(0, "density");
        let power = g.intern_space_symbol(0, "2^density");
        let twice = g.intern_space_symbol(0, "2^2^density");
        let k = g.intern(CardKey::Var("k".into()));
        let two = g.intern(CardKey::Nat(2));
        let upper = g.intern(CardKey::Pow(two, k));
        g.add_edge(d, k, true, assume("d < k")).unwrap();
        g.close_powers_and_unequals().unwrap();
        assert!(g.is_le(power, upper));
        assert!(!g.is_lt(power, upper));
        assert!(!g.is_le(upper, power));
        assert!(g.is_lt(power, twice));
        assert_eq!(g.lookup_sym(0, &function_symbol("2^density").unwrap()), Some(power));
        assert!(function_symbol("2^notAnInvariant").is_none());
        let steps = g.add_edge(upper, power, true, assume("2^k < 2^d")).unwrap_err().steps;
        assert!(steps.iter().any(|step| matches!(step,
            CardReason::Arithmetic { law: ArithLaw::PowerMono, .. })));
        assert!(steps.iter().any(|step| matches!(step,
            CardReason::QueryAssumption { desc } if desc == "d < k")));
    }

    #[test]
    fn positive_base_is_required_to_increase_an_exponent() {
        let mut g = CardinalGraph::new_zfc();
        let a = g.intern(CardKey::Var("a".into()));
        let b = g.intern(CardKey::Var("b".into()));
        let k = g.intern(CardKey::Var("k".into()));
        let l = g.intern(CardKey::Var("l".into()));
        let z = g.id_zero;
        let one = g.intern(CardKey::Nat(1));
        let zz = g.intern(CardKey::Pow(z, z));
        let zo = g.intern(CardKey::Pow(z, one));
        let ak = g.intern(CardKey::Pow(a, k));
        let bk = g.intern(CardKey::Pow(b, k));
        let bl = g.intern(CardKey::Pow(b, l));
        g.add_edge(a, b, false, assume("a ≤ b")).unwrap();
        g.add_edge(k, l, false, assume("k ≤ l")).unwrap();
        g.close_powers_and_unequals().unwrap();
        assert!(g.is_le(ak, bk));
        assert!(!g.is_le(ak, bl));
        assert!(!g.is_le(zz, zo));
        g.add_edge(z, b, true, assume("0 < b")).unwrap();
        g.close_powers_and_unequals().unwrap();
        assert!(g.is_le(ak, bl));
        assert!(!g.is_lt(ak, bl));
        let steps = g.add_edge(bl, ak, true, assume("b^l < a^k")).unwrap_err().steps;
        for fact in ["a ≤ b", "k ≤ l", "0 < b"] {
            assert!(steps.iter().any(|step| matches!(step,
                CardReason::QueryAssumption { desc } if desc == fact)));
        }
        assert!(steps.iter().any(|step| matches!(step,
            CardReason::Arithmetic { law: ArithLaw::PowerBothMono, .. })));
    }

    #[test]
    fn strictness_from_inequality_is_explained_by_both_facts() {
        let mut g = CardinalGraph::new_zfc();
        let (x, y) = (g.intern(CardKey::Var("x".into())), g.intern(CardKey::Var("y".into())));
        g.add_edge(x, y, false, assume("x ≤ y")).unwrap();
        g.add_cmp(x, CmpOp::Ne, y, assume("x ≠ y")).unwrap();
        g.close_powers_and_unequals().unwrap();
        let steps = g.add_edge(y, x, false, assume("y ≤ x")).unwrap_err().steps;
        let lt = position(&steps, "x ≤ y and ≠ gives <");
        assert!(position(&steps, "x ≤ y") < lt);
        assert!(position(&steps, "x ≠ y") < lt);
    }
}
