//! Abstract syntax tree for the Topological Space Query Language.
//!
//! Supports arbitrary first-order quantifier alternation (`exists` / `forall`)
//! over topological spaces, cardinals, and ordinals, qualified relational
//! predicates (`embeds`, `contains`, `image of`, `surjects onto`, `~=`),
//! cardinal comparisons, family membership, named/parametrized spaces,
//! operator constructions, and set-theoretic axiom contexts.

use serde::{Deserialize, Serialize};
use std::fmt;

/// Sort of a quantified variable.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum Sort {
    Space,
    Card,
    Ord,
    Nat,
    Family,
}

impl fmt::Display for Sort {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Sort::Space => write!(f, "space"),
            Sort::Card => write!(f, "card"),
            Sort::Ord => write!(f, "ord"),
            Sort::Nat => write!(f, "nat"),
            Sort::Family => write!(f, "family"),
        }
    }
}

/// Quantifier kind.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum Quantifier {
    Exists,
    Forall,
}

impl Quantifier {
    pub fn dual(self) -> Self {
        match self {
            Quantifier::Exists => Quantifier::Forall,
            Quantifier::Forall => Quantifier::Exists,
        }
    }
}

/// Signed axiom literal (e.g. `ch` or `~ch`).
#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
pub struct AxiomLit {
    pub id: String,
    pub positive: bool,
}

impl fmt::Display for AxiomLit {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        if self.positive {
            write!(f, "{}", self.id)
        } else {
            write!(f, "~{}", self.id)
        }
    }
}

/// Bitflag qualifiers on an embedding `X ↪ Y` (equivalently `Y contains X`).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Default, Serialize, Deserialize)]
pub struct EmbedQuals {
    pub closed: bool,
    pub open: bool,
    pub dense: bool,
}

impl EmbedQuals {
    pub const BARE: Self = Self {
        closed: false,
        open: false,
        dense: false,
    };
    pub const CLOSED: Self = Self {
        closed: true,
        open: false,
        dense: false,
    };
    pub const OPEN: Self = Self {
        closed: false,
        open: true,
        dense: false,
    };
    pub const DENSE: Self = Self {
        closed: false,
        open: false,
        dense: true,
    };
    pub const CLOPEN: Self = Self {
        closed: true,
        open: true,
        dense: false,
    };

    /// Does `self` entail `other` (i.e. `self` is at least as strong as `other`)?
    pub fn entails(self, other: Self) -> bool {
        (!other.closed || self.closed)
            && (!other.open || self.open)
            && (!other.dense || self.dense)
    }

    pub fn union(self, other: Self) -> Self {
        Self {
            closed: self.closed || other.closed,
            open: self.open || other.open,
            dense: self.dense || other.dense,
        }
    }

    pub fn intersect(self, other: Self) -> Self {
        Self {
            closed: self.closed && other.closed,
            open: self.open && other.open,
            dense: self.dense && other.dense,
        }
    }

    pub fn is_bare(self) -> bool {
        !self.closed && !self.open && !self.dense
    }

    pub fn label(self) -> String {
        let mut parts = Vec::new();
        if self.closed && self.open {
            parts.push("clopen");
        } else {
            if self.closed {
                parts.push("closed");
            }
            if self.open {
                parts.push("open");
            }
        }
        if self.dense {
            parts.push("dense");
        }
        parts.join(" ")
    }
}

/// Bitflag qualifiers on a continuous surjection `X ↠ Y` (equivalently `Y is image of X`).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Default, Serialize, Deserialize)]
pub struct MapQuals {
    #[serde(default)]
    pub open: bool,
    #[serde(default)]
    pub closed: bool,
    #[serde(default)]
    pub quotient: bool,
    #[serde(default)]
    pub perfect: bool,
    #[serde(default)]
    pub proper: bool,
    #[serde(default)]
    pub monotone: bool,
    #[serde(default)]
    pub cell_like: bool,
    #[serde(default)]
    pub light: bool,
    #[serde(default)]
    pub finite_to_one: bool,
}

impl MapQuals {
    pub const CONTINUOUS: Self = Self {
        open: false,
        closed: false,
        quotient: false,
        perfect: false,
        proper: false,
        monotone: false,
        cell_like: false,
        light: false,
        finite_to_one: false,
    };

    /// Close qualifiers under the built-in lattice:
    /// - `perfect => proper => closed => quotient`
    /// - `open => quotient`
    /// - `cell_like => monotone`
    ///
    /// Finite fibres need not be totally disconnected (two indiscrete points mapped to one point),
    /// so `finite_to_one` does not give `light`.
    pub fn close(mut self) -> Self {
        if self.perfect {
            self.proper = true;
            self.closed = true;
        }
        if self.proper {
            self.closed = true;
        }
        if self.open || self.closed {
            self.quotient = true;
        }
        if self.cell_like {
            self.monotone = true;
        }
        self
    }

    pub fn entails(self, other: Self) -> bool {
        let a = self.close();
        let b = other.close();
        (!b.open || a.open)
            && (!b.closed || a.closed)
            && (!b.quotient || a.quotient)
            && (!b.perfect || a.perfect)
            && (!b.proper || a.proper)
            && (!b.monotone || a.monotone)
            && (!b.cell_like || a.cell_like)
            && (!b.light || a.light)
            && (!b.finite_to_one || a.finite_to_one)
    }

    pub fn union(self, other: Self) -> Self {
        Self {
            open: self.open || other.open,
            closed: self.closed || other.closed,
            quotient: self.quotient || other.quotient,
            perfect: self.perfect || other.perfect,
            proper: self.proper || other.proper,
            monotone: self.monotone || other.monotone,
            cell_like: self.cell_like || other.cell_like,
            light: self.light || other.light,
            finite_to_one: self.finite_to_one || other.finite_to_one,
        }
        .close()
    }

    /// Qualifiers guaranteed for the composite `g ∘ f` of a surjection `f` (`self`) followed by a
    /// surjection `g` (`next`).
    ///
    /// Connected or compact fibres do not compose on their own: the fibre of `g ∘ f` over `z` is
    /// the `f`-preimage of `g ⁻¹' {z}`, and a merely continuous `f` may pull a connected (compact)
    /// set back to one that is not.
    /// - If `f` is open or closed with connected fibres, its restriction over any set is a quotient
    ///   map with connected fibres, so preimages of connected sets are connected.
    /// - If `f` is closed with compact fibres, preimages of compact sets are compact.
    /// - If `g` is injective, the fibres of `g ∘ f` are those of `f`.
    pub fn then(self, next: Self) -> Self {
        let (f, g) = (self.close(), next.close());
        // A fibre that is both connected and totally disconnected is a point.
        let g_injective = g.monotone && g.light;
        Self {
            open: f.open && g.open,
            closed: f.closed && g.closed,
            quotient: f.quotient && g.quotient,
            perfect: f.perfect && g.perfect,
            proper: f.proper && g.proper,
            monotone: f.monotone && (g_injective || (g.monotone && (f.open || f.closed))),
            cell_like: f.cell_like && (g_injective || (g.cell_like && f.closed)),
            light: f.light && g.light,
            finite_to_one: f.finite_to_one && g.finite_to_one,
        }
        .close()
    }

    /// The open, closed and quotient qualifiers visible in the emitted Lean form of `self`
    /// (`proof::map_quals_lean`), which states a condition on fibres in place of the others.
    pub fn stated_topological(self) -> Self {
        let q = self.close();
        let basic = if q.perfect || q.proper {
            Self { closed: true, ..Self::CONTINUOUS }
        } else if q.cell_like || q.monotone || q.finite_to_one || q.light {
            Self::CONTINUOUS
        } else {
            Self { open: q.open, closed: q.closed, quotient: q.quotient, ..Self::CONTINUOUS }
        };
        basic.close()
    }

    pub fn label(self) -> String {
        let mut parts = Vec::new();
        if self.perfect {
            parts.push("perfect");
        } else {
            if self.proper {
                parts.push("proper");
            }
            if self.open {
                parts.push("open");
            }
            if self.closed && !self.proper {
                parts.push("closed");
            }
            if self.quotient && !self.open && !self.closed && !self.proper {
                parts.push("quotient");
            }
        }
        if self.cell_like {
            parts.push("cell-like");
        } else if self.monotone {
            parts.push("monotone");
        }
        if self.finite_to_one {
            parts.push("finite-to-one");
        }
        if self.light {
            parts.push("light");
        }
        if parts.is_empty() {
            "continuous".to_string()
        } else {
            parts.join(" ")
        }
    }
}

/// Cardinal / ordinal comparison operators.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum CmpOp {
    Eq,
    Ne,
    Lt,
    Le,
    Gt,
    Ge,
}

impl CmpOp {
    pub fn negate(self) -> Self {
        match self {
            CmpOp::Eq => CmpOp::Ne,
            CmpOp::Ne => CmpOp::Eq,
            CmpOp::Lt => CmpOp::Ge,
            CmpOp::Le => CmpOp::Gt,
            CmpOp::Gt => CmpOp::Le,
            CmpOp::Ge => CmpOp::Lt,
        }
    }

    pub fn symbol(self) -> &'static str {
        match self {
            CmpOp::Eq => "=",
            CmpOp::Ne => "!=",
            CmpOp::Lt => "<",
            CmpOp::Le => "<=",
            CmpOp::Gt => ">",
            CmpOp::Ge => ">=",
        }
    }
}

/// Cardinal / ordinal term expression.
#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum CardExpr {
    /// Named cardinal constant (e.g. `aleph0`, `aleph1`, `c`, `power`, `zero`, `one`, ...).
    Const { id: String },
    /// Literal natural number (e.g. `0`, `1`, `2`, `5`).
    Nat { value: u64 },
    /// Quantified cardinal or ordinal variable.
    Var { name: String },
    /// Cardinal function applied to a space term (e.g. `weight(X)`, `size(X)`).
    Func { func: String, space: Box<SpaceExpr> },
    /// Cardinal successor `κ⁺`.
    Succ { inner: Box<CardExpr> },
    /// Cardinal exponentiation `a^b`.
    Pow { base: Box<CardExpr>, exp: Box<CardExpr> },
    /// Maximum of two cardinals.
    Max {
        left: Box<CardExpr>,
        right: Box<CardExpr>,
    },
    /// Minimum of two cardinals.
    Min {
        left: Box<CardExpr>,
        right: Box<CardExpr>,
    },
    /// Cardinal multiplication `a * b`.
    Mul {
        left: Box<CardExpr>,
        right: Box<CardExpr>,
    },
}

impl fmt::Display for CardExpr {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            CardExpr::Const { id } => write!(f, "{id}"),
            CardExpr::Nat { value } => write!(f, "{value}"),
            CardExpr::Var { name } => write!(f, "{name}"),
            CardExpr::Func { func, space } => {
                if func == "size" {
                    write!(f, "|{space}|")
                } else {
                    write!(f, "{func}({space})")
                }
            }
            CardExpr::Succ { inner } => write!(f, "{inner}+"),
            CardExpr::Pow { base, exp } => write!(f, "{base}^{exp}"),
            CardExpr::Max { left, right } => write!(f, "max({left}, {right})"),
            CardExpr::Min { left, right } => write!(f, "min({left}, {right})"),
            CardExpr::Mul { left, right } => write!(f, "({left} * {right})"),
        }
    }
}

/// Natural-number / extended-integer invariant expression (`dim`, `ind`, `Ind`, `so`).
#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum NatExpr {
    /// Bound `nat` variable (e.g. `n`, `m`).
    Var { name: String },
    /// Literal natural number (e.g. `0`, `1`, `2`).
    Lit { value: u64 },
    /// Infinite / unbounded value (`inf`).
    Inf,
    /// Invariant applied to a space: `"dim"` (covering), `"ind"` (small inductive),
    /// `"Ind"` (large inductive), `"so"` (sequential order).
    Func { func: String, space: Box<SpaceExpr> },
    /// Sum `a + b` (e.g. `dim(x) + dim(y)`).
    Add {
        left: Box<NatExpr>,
        right: Box<NatExpr>,
    },
    Max {
        left: Box<NatExpr>,
        right: Box<NatExpr>,
    },
    Min {
        left: Box<NatExpr>,
        right: Box<NatExpr>,
    },
}

impl fmt::Display for NatExpr {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            NatExpr::Var { name } => write!(f, "{name}"),
            NatExpr::Lit { value } => write!(f, "{value}"),
            NatExpr::Inf => write!(f, "inf"),
            NatExpr::Func { func, space } => write!(f, "{func}({space})"),
            NatExpr::Add { left, right } => write!(f, "({left} + {right})"),
            NatExpr::Max { left, right } => write!(f, "max({left}, {right})"),
            NatExpr::Min { left, right } => write!(f, "min({left}, {right})"),
        }
    }
}

/// Space term expression (surface or desugared).
#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum SpaceExpr {
    /// Bound space variable (e.g. `X`, `Y`).
    Var { name: String },
    /// Named canonical space (e.g. `sorgenfrey-line`, `real-line`, `stone-cech-naturals`).
    Named { id: String },
    /// Parametrized family instance (e.g. `discrete(aleph_1)`, `ordinal(omega_1)`).
    Family { family: String, args: Vec<CardExpr> },
    /// Operator construction (e.g. `product(A, B)`, `sum(A, B)`, `one-point-compactification(A)`).
    Op { op: String, args: Vec<SpaceExpr> },
    /// General power construction `A^κ`.
    Power {
        base: Box<SpaceExpr>,
        exp: Box<CardExpr>,
    },
    /// Arbitrary Tychonoff product of an indexed family variable `prod(f)` (`∀ i, f i`).
    IndexedProd { family: String },
}

impl fmt::Display for SpaceExpr {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            SpaceExpr::Var { name } => write!(f, "{name}"),
            SpaceExpr::Named { id } => write!(f, "{id}"),
            SpaceExpr::Family { family, args } => {
                write!(f, "{family}(")?;
                for (i, a) in args.iter().enumerate() {
                    if i > 0 {
                        write!(f, ", ")?;
                    }
                    write!(f, "{a}")?;
                }
                write!(f, ")")
            }
            SpaceExpr::Op { op, args } => match (op.as_str(), args.as_slice()) {
                ("product", [a, b]) => write!(f, "({a} × {b})"),
                ("sum", [a, b]) => write!(f, "({a} + {b})"),
                _ => {
                    write!(f, "{op}(")?;
                    for (i, a) in args.iter().enumerate() {
                        if i > 0 {
                            write!(f, ", ")?;
                        }
                        write!(f, "{a}")?;
                    }
                    write!(f, ")")
                }
            },
            SpaceExpr::Power { base, exp } => write!(f, "({base})^{exp}"),
            SpaceExpr::IndexedProd { family } => write!(f, "prod({family})"),
        }
    }
}

/// Atomic predicate.
#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum Atom {
    /// Binary topological property `prop(space)`.
    Prop { prop: String, space: SpaceExpr },
    /// Side condition (e.g. `nonempty(space)`).
    Cond { cond: String, space: SpaceExpr },
    /// Family membership `space in family` (optionally with family condition tags).
    InFamily {
        space: SpaceExpr,
        family: String,
        conditions: Vec<String>,
    },
    /// Qualified embedding `source ↪ target` (covers `embeds in` and `contains`).
    Embeds {
        source: SpaceExpr,
        target: SpaceExpr,
        quals: EmbedQuals,
    },
    /// Qualified continuous surjection `source ↠ target` (covers `image of` and `surjects onto`).
    Surjects {
        source: SpaceExpr,
        target: SpaceExpr,
        quals: MapQuals,
    },
    /// Homeomorphism `left ≅ right`.
    Homeo { left: SpaceExpr, right: SpaceExpr },
    /// Cardinal / ordinal comparison `left op right`.
    CardCmp {
        left: CardExpr,
        op: CmpOp,
        right: CardExpr,
    },
    /// Natural-number / dimension / sequential-order comparison `left op right`.
    NatCmp {
        left: NatExpr,
        op: CmpOp,
        right: NatExpr,
    },
    /// Set-theoretic model axiom proposition (0-ary, e.g. `ch`, `diamond`, `pfa`).
    Axiom { id: String },
}

impl fmt::Display for Atom {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Atom::Prop { prop, space } => write!(f, "{prop}({space})"),
            Atom::Cond { cond, space } => write!(f, "{cond}({space})"),
            Atom::InFamily {
                space,
                family,
                conditions,
            } => {
                if conditions.is_empty() {
                    write!(f, "{space} in {family}")
                } else {
                    write!(f, "{space} in {family}({})", conditions.join(", "))
                }
            }
            Atom::Embeds {
                source,
                target,
                quals,
            } => {
                let q = quals.label();
                if q.is_empty() {
                    write!(f, "{source} embeds in {target}")
                } else {
                    write!(f, "{source} embeds {q} in {target}")
                }
            }
            Atom::Surjects {
                source,
                target,
                quals,
            } => {
                write!(f, "{target} is {} image of {source}", quals.label())
            }
            Atom::Homeo { left, right } => write!(f, "{left} ~= {right}"),
            Atom::CardCmp { left, op, right } => write!(f, "{left} {} {right}", op.symbol()),
            Atom::NatCmp { left, op, right } => write!(f, "{left} {} {right}", op.symbol()),
            Atom::Axiom { id } => write!(f, "{id}"),
        }
    }
}

/// First-order formula over topological spaces and cardinals.
#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(tag = "kind", content = "data", rename_all = "snake_case")]
pub enum Formula {
    True,
    False,
    Atom(Atom),
    Not(Box<Formula>),
    And(Vec<Formula>),
    Or(Vec<Formula>),
    Implies(Box<Formula>, Box<Formula>),
    Iff(Box<Formula>, Box<Formula>),
    Quant {
        quant: Quantifier,
        var: String,
        sort: Sort,
        body: Box<Formula>,
    },
    /// Bounded quantifier over the members of an indexed family: `forall(x in f, body)` / `exists(x in f, body)`.
    MemberQuant {
        quant: Quantifier,
        var: String,
        family: String,
        body: Box<Formula>,
    },
}

impl Formula {
    pub fn and(items: Vec<Formula>) -> Formula {
        let mut flat = Vec::new();
        for item in items {
            match item {
                Formula::True => {}
                Formula::False => return Formula::False,
                Formula::And(sub) => flat.extend(sub),
                other => flat.push(other),
            }
        }
        match flat.len() {
            0 => Formula::True,
            1 => flat.pop().unwrap(),
            _ => Formula::And(flat),
        }
    }

    pub fn or(items: Vec<Formula>) -> Formula {
        let mut flat = Vec::new();
        for item in items {
            match item {
                Formula::False => {}
                Formula::True => return Formula::True,
                Formula::Or(sub) => flat.extend(sub),
                other => flat.push(other),
            }
        }
        match flat.len() {
            0 => Formula::False,
            1 => flat.pop().unwrap(),
            _ => Formula::Or(flat),
        }
    }

    /// Convert to Negation Normal Form (pushing `Not` down to `Atom`s, expanding `Implies`/`Iff`).
    pub fn to_nnf(&self) -> Formula {
        self.to_nnf_pol(true)
    }

    /// Negate and convert directly to Negation Normal Form.
    pub fn negate_nnf(&self) -> Formula {
        self.to_nnf_pol(false)
    }

    fn to_nnf_pol(&self, pos: bool) -> Formula {
        match self {
            Formula::True => {
                if pos {
                    Formula::True
                } else {
                    Formula::False
                }
            }
            Formula::False => {
                if pos {
                    Formula::False
                } else {
                    Formula::True
                }
            }
            Formula::Atom(a) => {
                if pos {
                    Formula::Atom(a.clone())
                } else if let Atom::CardCmp { left, op, right } = a {
                    Formula::Atom(Atom::CardCmp {
                        left: left.clone(),
                        op: op.negate(),
                        right: right.clone(),
                    })
                } else if let Atom::NatCmp { left, op, right } = a {
                    Formula::Atom(Atom::NatCmp {
                        left: left.clone(),
                        op: op.negate(),
                        right: right.clone(),
                    })
                } else {
                    Formula::Not(Box::new(Formula::Atom(a.clone())))
                }
            }
            Formula::Not(inner) => inner.to_nnf_pol(!pos),
            Formula::And(items) => {
                let mapped: Vec<_> = items.iter().map(|f| f.to_nnf_pol(pos)).collect();
                if pos {
                    Formula::And(mapped)
                } else {
                    Formula::Or(mapped)
                }
            }
            Formula::Or(items) => {
                let mapped: Vec<_> = items.iter().map(|f| f.to_nnf_pol(pos)).collect();
                if pos {
                    Formula::Or(mapped)
                } else {
                    Formula::And(mapped)
                }
            }
            Formula::Implies(a, b) => {
                if pos {
                    Formula::Or(vec![a.to_nnf_pol(false), b.to_nnf_pol(true)])
                } else {
                    Formula::And(vec![a.to_nnf_pol(true), b.to_nnf_pol(false)])
                }
            }
            Formula::Iff(a, b) => {
                if pos {
                    Formula::And(vec![
                        Formula::Or(vec![a.to_nnf_pol(false), b.to_nnf_pol(true)]),
                        Formula::Or(vec![b.to_nnf_pol(false), a.to_nnf_pol(true)]),
                    ])
                } else {
                    Formula::Or(vec![
                        Formula::And(vec![a.to_nnf_pol(true), b.to_nnf_pol(false)]),
                        Formula::And(vec![b.to_nnf_pol(true), a.to_nnf_pol(false)]),
                    ])
                }
            }
            Formula::Quant {
                quant,
                var,
                sort,
                body,
            } => Formula::Quant {
                quant: if pos { *quant } else { quant.dual() },
                var: var.clone(),
                sort: *sort,
                body: Box::new(body.to_nnf_pol(pos)),
            },
            Formula::MemberQuant {
                quant,
                var,
                family,
                body,
            } => Formula::MemberQuant {
                quant: if pos { *quant } else { quant.dual() },
                var: var.clone(),
                family: family.clone(),
                body: Box::new(body.to_nnf_pol(pos)),
            },
        }
    }

    /// Does this formula contain any quantifiers?
    pub fn has_quantifiers(&self) -> bool {
        match self {
            Formula::Quant { .. } | Formula::MemberQuant { .. } => true,
            Formula::Not(f) => f.has_quantifiers(),
            Formula::And(fs) | Formula::Or(fs) => fs.iter().any(|f| f.has_quantifiers()),
            Formula::Implies(a, b) | Formula::Iff(a, b) => {
                a.has_quantifiers() || b.has_quantifiers()
            }
            Formula::True | Formula::False | Formula::Atom(_) => false,
        }
    }
}

impl fmt::Display for Formula {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Formula::True => write!(f, "true"),
            Formula::False => write!(f, "false"),
            Formula::Atom(a) => write!(f, "{a}"),
            Formula::Not(inner) => match inner.as_ref() {
                Formula::Atom(Atom::Prop { prop, space }) => write!(f, "~{prop}({space})"),
                Formula::Atom(_) => write!(f, "~({inner})"),
                _ => write!(f, "~({inner})"),
            },
            Formula::And(items) => {
                for (i, item) in items.iter().enumerate() {
                    if i > 0 {
                        write!(f, " & ")?;
                    }
                    match item {
                        Formula::Or(_) | Formula::Implies(_, _) | Formula::Iff(_, _) | Formula::Quant { .. } => {
                            write!(f, "({item})")?
                        }
                        _ => write!(f, "{item}")?,
                    }
                }
                Ok(())
            }
            Formula::Or(items) => {
                for (i, item) in items.iter().enumerate() {
                    if i > 0 {
                        write!(f, " | ")?;
                    }
                    match item {
                        Formula::Implies(_, _) | Formula::Iff(_, _) | Formula::Quant { .. } => {
                            write!(f, "({item})")?
                        }
                        _ => write!(f, "{item}")?,
                    }
                }
                Ok(())
            }
            Formula::Implies(a, b) => write!(f, "({a} -> {b})"),
            Formula::Iff(a, b) => write!(f, "({a} <-> {b})"),
            Formula::Quant {
                quant,
                var,
                sort,
                body,
            } => {
                let kw = match quant {
                    Quantifier::Exists => "exists",
                    Quantifier::Forall => "forall",
                };
                // Collapse consecutive quantifiers of the same kind for readability: exists(x, y, body)
                let mut vars = vec![(var.as_str(), *sort)];
                let mut cur = body.as_ref();
                while let Formula::Quant {
                    quant: q2,
                    var: v2,
                    sort: s2,
                    body: b2,
                } = cur
                {
                    if q2 == quant {
                        vars.push((v2.as_str(), *s2));
                        cur = b2.as_ref();
                    } else {
                        break;
                    }
                }
                write!(f, "{kw}(")?;
                for (v, s) in vars {
                    if s == Sort::Space {
                        write!(f, "{v}, ")?;
                    } else {
                        write!(f, "{s} {v}, ")?;
                    }
                }
                write!(f, "{cur})")
            }
            Formula::MemberQuant {
                quant,
                var,
                family,
                body,
            } => {
                let kw = match quant {
                    Quantifier::Exists => "exists",
                    Quantifier::Forall => "forall",
                };
                write!(f, "{kw}({var} in {family}, {body})")
            }
        }
    }
}

/// Top-level parsed and desugared query.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Query {
    pub axioms: Vec<AxiomLit>,
    #[serde(default)]
    pub card_assumptions: Vec<(CardExpr, CmpOp, CardExpr)>,
    pub formula: Formula,
}

impl fmt::Display for Query {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        if !self.axioms.is_empty() || !self.card_assumptions.is_empty() {
            write!(f, "assuming ")?;
            let mut first = true;
            for a in &self.axioms {
                if !first {
                    write!(f, ", ")?;
                }
                first = false;
                write!(f, "{a}")?;
            }
            for (l, op, r) in &self.card_assumptions {
                if !first {
                    write!(f, ", ")?;
                }
                first = false;
                write!(f, "{l} {} {r}", op.symbol())?;
            }
            write!(f, ": ")?;
        }
        write!(f, "{}", self.formula)
    }
}
