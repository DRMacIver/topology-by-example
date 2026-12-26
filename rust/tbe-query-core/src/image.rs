//! Signed predicates on the image of **one** embedding.
//!
//! A missing flag means unknown. In particular, `~open` requires evidence. Inference
//! and Lean replay read the same rules for consequences, guards and composition.

use serde::{Deserialize, Serialize};

pub(crate) const MODULE: &str = "TopologyByExample.Theorems.SubspaceMaps";
pub(crate) const LEMMAS: &str = "TopologyByExample.SubspaceMaps";
pub(crate) const IMAGES_MODULE: &str = "TopologyByExample.Theorems.Subspaces.Images";
pub(crate) const SUBSPACES: &str = "TopologyByExample.Subspaces";

// Keep the boolean fields of the serialized KB, including closed/open/dense from older KBs,
// and give the parser and the proof rules a common way to iterate over signed predicates.
macro_rules! image_predicates {
    ($($name:literal => $yes:ident $pos:ident, $no:ident $neg:ident;)*) => {
        /// Qualifiers on an embedding `X ↪ Y`, equivalently on a copy of `X` in `Y`.
        #[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Default, Serialize, Deserialize)]
        #[serde(default)]
        pub struct EmbedQuals {
            $(pub $pos: bool, pub $neg: bool,)*
        }

        #[derive(Debug, Clone, Copy, PartialEq, Eq)]
        pub(crate) enum Image {
            Embedding,
            $($yes, $no,)*
        }

        impl Image {
            pub const PREDICATES: &'static [(&'static str, Self, Self)] = &[
                $(($name, Self::$yes, Self::$no),)*
            ];

            /// Accept the display name and its spelling in the serialized KB.
            pub fn parse(name: &str, negative: bool) -> Option<Self> {
                $(if name.eq_ignore_ascii_case($name) || name.eq_ignore_ascii_case(stringify!($pos)) {
                    return Some(if negative { Self::$no } else { Self::$yes });
                })*
                None
            }
        }

        impl EmbedQuals {
            pub const BARE: Self = Self { $($pos: false, $neg: false,)* };

            pub(crate) fn has(self, pred: Image) -> bool {
                match pred {
                    Image::Embedding => true,
                    $(Image::$yes => self.$pos, Image::$no => self.$neg,)*
                }
            }

            pub(crate) fn insert(&mut self, pred: Image) {
                match pred {
                    Image::Embedding => (),
                    $(Image::$yes => self.$pos = true, Image::$no => self.$neg = true,)*
                }
            }

            /// Combine facts only when they are known to concern the very same map.
            pub fn union(self, other: Self) -> Self {
                Self { $($pos: self.$pos || other.$pos, $neg: self.$neg || other.$neg,)* }
            }

            /// Explicit predicates common to two lists. Use `then` to compose embeddings.
            pub fn intersect(self, other: Self) -> Self {
                Self { $($pos: self.$pos && other.$pos, $neg: self.$neg && other.$neg,)* }
            }
        }
    };
}

image_predicates! {
    "closed" => Closed closed, NotClosed not_closed;
    "open" => Open open, NotOpen not_open;
    "dense" => Dense dense, NotDense not_dense;
    "nowhere-dense" => NowhereDense nowhere_dense, NotNowhereDense not_nowhere_dense;
    "locally-closed" => LocallyClosed locally_closed, NotLocallyClosed not_locally_closed;
    "compact-closure" => CompactClosure compact_closure, NotCompactClosure not_compact_closure;
    "proper" => Proper proper, Onto not_proper;
}

use Image::*;

impl EmbedQuals {
    pub const CLOSED: Self = Self {
        closed: true,
        ..Self::BARE
    };
    pub const OPEN: Self = Self {
        open: true,
        ..Self::BARE
    };
    pub const DENSE: Self = Self {
        dense: true,
        ..Self::BARE
    };
    pub const CLOPEN: Self = Self {
        closed: true,
        open: true,
        ..Self::BARE
    };
    pub const IDENTITY: Self = Self {
        dense: true,
        ..Self::CLOPEN
    };
    pub const EMPTY: Self = Self {
        nowhere_dense: true,
        compact_closure: true,
        ..Self::CLOPEN
    };

    pub fn is_bare(self) -> bool {
        self == Self::BARE
    }

    pub fn label(self) -> String {
        let clopen = self.open && self.closed;
        let mut parts = Vec::new();
        if clopen {
            parts.push("clopen".to_string());
        }
        for &(name, yes, no) in Image::PREDICATES {
            if self.has(yes) && !(clopen && matches!(yes, Open | Closed)) {
                parts.push(name.to_string());
            }
            if self.has(no) {
                parts.push(format!("~{name}"));
            }
        }
        parts.join(" ")
    }

    /// The fields requested in Lean, preserving the order of the original KB proofs.
    pub(crate) fn fields(self) -> impl Iterator<Item = Image> {
        [
            Closed,
            Open,
            Embedding,
            Dense,
            NowhereDense,
            LocallyClosed,
            CompactClosure,
            Proper,
            NotClosed,
            NotOpen,
            NotDense,
            NotNowhereDense,
            NotLocallyClosed,
            NotCompactClosure,
            Onto,
        ]
        .into_iter()
        .filter(move |&i| self.has(i) && (i != Embedding || !(self.open || self.closed)))
    }

    pub fn close(mut self) -> Self {
        loop {
            let old = self;
            for &(out, a, b, _) in INFER {
                if self.has(a) && self.has(b) {
                    self.insert(out);
                }
            }
            if self == old {
                return self;
            }
        }
    }

    pub fn entails(self, other: Self) -> bool {
        if other.is_bare() || self.union(other) == self {
            return true;
        }
        let q = self.close();
        q.union(other) == q
    }

    /// A conflicting pair among the consequences of the same map.
    pub(crate) fn conflict(self) -> Option<(Image, Image)> {
        let q = self.close();
        Image::PREDICATES
            .iter()
            .find_map(|&(_, a, b)| (q.has(a) && q.has(b)).then_some((a, b)))
    }

    /// What holds of `g ∘ f` given the qualifiers of `f` (self) and `g` (next).
    pub fn then(self, next: Self) -> Self {
        let (f, g) = (self.close(), next.close());
        let mut q = Self::BARE;
        for &(out, a, b, _) in COMPOSE {
            if f.has(a) && g.has(b) {
                q.insert(out);
            }
        }
        q.close()
    }

    /// Close under known facts of the endpoints, recording only guards actually used.
    /// Each successful pass adds at least one signed image predicate.
    pub(crate) fn with_guards(
        self,
        known: impl Fn(ImageGuard) -> bool,
        mut record: impl FnMut(usize),
    ) -> Self {
        let mut q = self.close();
        loop {
            let before = q;
            for (i, &(out, required, guards, _)) in GUARDED.iter().enumerate() {
                if !q.has(out)
                    && required.iter().all(|&r| q.has(r))
                    && guards.iter().all(|&g| known(g))
                {
                    q.insert(out);
                    q = q.close();
                    record(i);
                }
            }
            if q == before {
                return q;
            }
        }
    }
}

/// Result, two requirements, and a Lean proof from their proofs and the second embedding.
/// For INFER both requirements concern the same map. For COMPOSE they concern f then g.
pub(crate) type Rule = (Image, Image, Image, fn(&str, &str, &str) -> String);

pub(crate) const INFER: &[Rule] = &[
    (LocallyClosed, Closed, Embedding, |h, _, _| {
        format!("{h}.isClosed_range.isLocallyClosed")
    }),
    (LocallyClosed, Open, Embedding, |h, _, _| {
        format!("{h}.isOpen_range.isLocallyClosed")
    }),
    (Onto, Closed, Dense, |c, d, _| {
        format!("{LEMMAS}.surjective_of_closed_dense {c} {d}")
    }),
    (Closed, Onto, Embedding, |s, e, _| {
        format!("{LEMMAS}.closed_of_surjective {e} {s}")
    }),
    (Open, Onto, Embedding, |s, e, _| {
        format!("{e}.isOpenEmbedding_of_surjective {s}")
    }),
    (Dense, Onto, Embedding, |s, _, _| format!("{s}.denseRange")),
    (Open, LocallyClosed, Dense, |l, d, e| {
        format!("{LEMMAS}.open_of_locallyClosed_dense {e} {l} {d}")
    }),
    (NotClosed, NotLocallyClosed, Embedding, |l, _, _| {
        format!("fun h => {l} (IsClosed.isLocallyClosed h)")
    }),
    (NotOpen, NotLocallyClosed, Embedding, |l, _, _| {
        format!("fun h => {l} (IsOpen.isLocallyClosed h)")
    }),
    (NotLocallyClosed, NotOpen, Dense, |o, d, e| {
        format!("fun h => {o} ({LEMMAS}.open_of_locallyClosed_dense {e} h {d}).isOpen_range")
    }),
    (NotDense, NotOpen, LocallyClosed, |o, l, e| {
        format!("fun h => {o} ({LEMMAS}.open_of_locallyClosed_dense {e} {l} h).isOpen_range")
    }),
    (Proper, NotClosed, Embedding, |c, e, _| {
        format!("fun h => {c} ({LEMMAS}.closed_of_surjective {e} h).isClosed_range")
    }),
    (Proper, NotOpen, Embedding, |o, e, _| {
        format!("fun h => {o} ({e}.isOpenEmbedding_of_surjective h).isOpen_range")
    }),
    (Proper, NotDense, Embedding, |d, _, _| {
        format!("fun h => {d} (Function.Surjective.denseRange h)")
    }),
    (NotDense, Closed, Proper, |c, p, _| {
        format!("fun h => {p} ({LEMMAS}.surjective_of_closed_dense {c} h)")
    }),
    (NotClosed, Dense, Proper, |d, p, e| {
        format!("fun h => {p} ({LEMMAS}.surjective_of_closed_dense ⟨{e}, h⟩ {d})")
    }),
    // The empty set is the only open nowhere dense set. If it is also dense, the
    // ambient space is empty. These assertions do not assume either space nonempty.
    (Closed, Open, NowhereDense, |o, n, _| {
        format!("⟨{o}.isEmbedding, ({LEMMAS}.closed_compactClosure_of_open_nowhereDense {o}.isOpen_range {n}).1⟩")
    }),
    (CompactClosure, Open, NowhereDense, |o, n, _| {
        format!("({LEMMAS}.closed_compactClosure_of_open_nowhereDense {o}.isOpen_range {n}).2")
    }),
    (NotOpen, NotClosed, NowhereDense, |c, n, _| {
        format!("fun h => {c} ({LEMMAS}.closed_compactClosure_of_open_nowhereDense h {n}).1")
    }),
    (NotNowhereDense, NotClosed, Open, |c, o, _| {
        format!("fun h => {c} ({LEMMAS}.closed_compactClosure_of_open_nowhereDense {o}.isOpen_range h).1")
    }),
    (NotOpen, NotCompactClosure, NowhereDense, |k, n, _| {
        format!("fun h => {k} ({LEMMAS}.closed_compactClosure_of_open_nowhereDense h {n}).2")
    }),
    (NotNowhereDense, NotCompactClosure, Open, |k, o, _| {
        format!("fun h => {k} ({LEMMAS}.closed_compactClosure_of_open_nowhereDense {o}.isOpen_range h).2")
    }),
    (NotNowhereDense, NotCompactClosure, Dense, |k, d, _| {
        format!("fun h => {k} (by haveI := {LEMMAS}.isEmpty_of_dense_nowhereDense {d} h; exact (Set.toFinite _).isCompact)")
    }),
    (Onto, Dense, NowhereDense, |d, n, _| {
        format!("by haveI := {LEMMAS}.isEmpty_of_dense_nowhereDense {d} {n}; exact fun y => isEmptyElim y")
    }),
    (NotDense, Proper, NowhereDense, |p, n, _| {
        format!("fun d => {p} (by haveI := {LEMMAS}.isEmpty_of_dense_nowhereDense d {n}; exact fun y => isEmptyElim y)")
    }),
    (NotNowhereDense, Proper, Dense, |p, d, _| {
        format!("fun n => {p} (by haveI := {LEMMAS}.isEmpty_of_dense_nowhereDense {d} n; exact fun y => isEmptyElim y)")
    }),
];

pub(crate) const COMPOSE: &[Rule] = &[
    (Closed, Closed, Closed, |a, b, _| format!("{b}.comp {a}")),
    (Open, Open, Open, |a, b, _| format!("{b}.comp {a}")),
    (Dense, Dense, Dense, |a, b, e| {
        format!("{b}.comp {a} {e}.continuous")
    }),
    (LocallyClosed, LocallyClosed, LocallyClosed, |a, b, e| {
        format!("{LEMMAS}.locallyClosed_comp {a} {e} {b}")
    }),
    (NowhereDense, NowhereDense, Embedding, |a, b, _| {
        format!("{LEMMAS}.nowhereDense_comp {a} {b}")
    }),
    (NowhereDense, Embedding, NowhereDense, |_, b, _| {
        format!("IsNowhereDense.mono (Set.range_comp_subset_range _ _) {b}")
    }),
    (Proper, Proper, Embedding, |a, b, _| {
        format!("fun h => {a} (Function.Surjective.of_comp_left h {b}.injective)")
    }),
    (Proper, Embedding, Proper, |_, b, _| {
        format!("fun h => {b} (Function.Surjective.of_comp h)")
    }),
    (CompactClosure, Embedding, CompactClosure, |_, b, _| {
        format!("{LEMMAS}.compactClosure_comp _ {b}")
    }),
    (CompactClosure, CompactClosure, Closed, |a, b, _| {
        format!("({LEMMAS}.compactClosure_comp_iff _ {b}).mpr {a}")
    }),
    (NotCompactClosure, NotCompactClosure, Closed, |a, b, _| {
        format!("mt ({LEMMAS}.compactClosure_comp_iff _ {b}).mp {a}")
    }),
    (NotNowhereDense, NotNowhereDense, Open, |a, b, _| {
        format!("{LEMMAS}.not_nowhereDense_comp {a} {b}")
    }),
    (NotNowhereDense, NotNowhereDense, Dense, |a, b, e| {
        format!("{LEMMAS}.not_nowhereDense_comp_of_dense {a} {e} {b}")
    }),
    (NotDense, NotDense, Embedding, |a, b, _| {
        format!("{LEMMAS}.not_dense_comp {a} {b}")
    }),
    (NotDense, Embedding, NotDense, |_, b, _| {
        format!("fun h => {b} (Dense.mono (Set.range_comp_subset_range _ _) h)")
    }),
    (NotClosed, NotClosed, Embedding, |a, b, _| {
        format!("fun h => {a} (by rw [← {LEMMAS}.preimage_range_comp _ {b}]; exact IsClosed.preimage {b}.continuous h)")
    }),
    (NotOpen, NotOpen, Embedding, |a, b, _| {
        format!("fun h => {a} (by rw [← {LEMMAS}.preimage_range_comp _ {b}]; exact IsOpen.preimage {b}.continuous h)")
    }),
    (NotLocallyClosed, NotLocallyClosed, Embedding, |a, b, _| {
        format!("fun h => {a} (by rw [← {LEMMAS}.preimage_range_comp _ {b}]; exact IsLocallyClosed.preimage h {b}.continuous)")
    }),
    // A surjective first factor leaves the second image unchanged.
    (NotClosed, Onto, NotClosed, |a, b, _| {
        format!("by rw [{a}.range_comp]; exact {b}")
    }),
    (NotOpen, Onto, NotOpen, |a, b, _| {
        format!("by rw [{a}.range_comp]; exact {b}")
    }),
    (NotLocallyClosed, Onto, NotLocallyClosed, |a, b, _| {
        format!("by rw [{a}.range_comp]; exact {b}")
    }),
    // A dense first factor leaves the closure of the second image unchanged.
    (NotNowhereDense, Dense, NotNowhereDense, |a, b, e| {
        format!("by rw [IsNowhereDense, {LEMMAS}.closure_range_comp_of_dense {a} {e}.continuous]; exact {b}")
    }),
    (NotCompactClosure, Dense, NotCompactClosure, |a, b, e| {
        format!("by rw [{LEMMAS}.closure_range_comp_of_dense {a} {e}.continuous]; exact {b}")
    }),
];

/// A guard is about a space, so it can strengthen every embedding with the given endpoints.
#[derive(Debug, Copy, Clone, PartialEq, Eq, Hash)]
pub enum ImageGuard {
    EmptySource,
    EmptyTarget,
    NonemptySource,
    NonemptyTarget,
    CompactSource,
    CompactTarget,
    NoncompactSource,
    NoncompactTarget,
    Source(&'static str),
    Target(&'static str),
}

impl ImageGuard {
    pub(crate) fn property(self, source: usize, target: usize) -> (usize, &'static str, bool) {
        match self {
            Self::EmptySource => (source, "empty-space-property", true),
            Self::EmptyTarget => (target, "empty-space-property", true),
            Self::NonemptySource => (source, "empty-space-property", false),
            Self::NonemptyTarget => (target, "empty-space-property", false),
            Self::CompactSource => (source, "compact", true),
            Self::CompactTarget => (target, "compact", true),
            Self::NoncompactSource => (source, "compact", false),
            Self::NoncompactTarget => (target, "compact", false),
            Self::Source(p) => (source, p, true),
            Self::Target(p) => (target, p, true),
        }
    }
}

use ImageGuard::*;

/// Result, requirements on one map, endpoint guards, and a Lean term built from
/// the image proofs, the space proofs and the underlying embedding, in that order.
pub(crate) type GuardedRule = (
    Image,
    &'static [Image],
    &'static [ImageGuard],
    fn(&str, &str, &str) -> String,
);

pub(crate) const GUARDED: &[GuardedRule] = &[
    (Closed, &[Embedding], &[EmptySource], |e, _, _| {
        format!("⟨{e}, by rw [Set.range_eq_empty]; exact isClosed_empty⟩")
    }),
    (Open, &[Embedding], &[EmptySource], |_, _, _| {
        "Topology.IsOpenEmbedding.of_isEmpty _".to_string()
    }),
    (NowhereDense, &[Embedding], &[EmptySource], |_, _, _| {
        "by rw [Set.range_eq_empty]; exact isNowhereDense_empty".to_string()
    }),
    (CompactClosure, &[Embedding], &[EmptySource], |_, _, _| {
        "by rw [Set.range_eq_empty, closure_empty]; exact isCompact_empty".to_string()
    }),
    (Onto, &[Embedding], &[EmptyTarget], |_, _, _| {
        "fun y => isEmptyElim y".to_string()
    }),
    (NotNowhereDense, &[Open], &[NonemptySource], |o, h, _| {
        format!("fun hn => {h} ({LEMMAS}.isEmpty_of_open_nowhereDense {o} hn)")
    }),
    (NotOpen, &[NowhereDense], &[NonemptySource], |n, h, e| {
        format!("fun ho => {h} ({LEMMAS}.isEmpty_of_open_nowhereDense ⟨{e}, ho⟩ {n})")
    }),
    (NotNowhereDense, &[Dense], &[NonemptyTarget], |d, h, _| {
        format!("fun hn => {h} ({LEMMAS}.isEmpty_of_dense_nowhereDense {d} hn)")
    }),
    (NotDense, &[NowhereDense], &[NonemptyTarget], |n, h, _| {
        format!("fun hd => {h} ({LEMMAS}.isEmpty_of_dense_nowhereDense hd {n})")
    }),
    (CompactClosure, &[Closed], &[CompactSource], |c, h, _| {
        format!("({LEMMAS}.compactClosure_iff_closed {c}).mpr {h}")
    }),
    (CompactClosure, &[Embedding], &[CompactTarget], |_, _, _| {
        "isClosed_closure.isCompact".to_string()
    }),
    (
        NotCompactClosure,
        &[Closed],
        &[NoncompactSource],
        |c, h, _| format!("mt ({LEMMAS}.compactClosure_iff_closed {c}).mp {h}"),
    ),
    (
        NotCompactClosure,
        &[Dense],
        &[NoncompactTarget],
        |d, h, _| format!("mt ({LEMMAS}.compactClosure_iff_dense {d}).mp {h}"),
    ),
    (
        NotClosed,
        &[CompactClosure],
        &[NoncompactSource],
        |k, h, e| format!("fun hc => {h} (({LEMMAS}.compactClosure_iff_closed ⟨{e}, hc⟩).mp {k})"),
    ),
    (
        NotClosed,
        &[NotCompactClosure],
        &[CompactSource],
        |k, h, e| format!("fun hc => {k} (({LEMMAS}.compactClosure_iff_closed ⟨{e}, hc⟩).mpr {h})"),
    ),
    (
        NotDense,
        &[CompactClosure],
        &[NoncompactTarget],
        |k, h, _| format!("fun hd => {h} (({LEMMAS}.compactClosure_iff_dense hd).mp {k})"),
    ),
    (Open, &[Embedding], &[Target("discrete")], |e, _, _| {
        format!("⟨{e}, isOpen_discrete _⟩")
    }),
    (Closed, &[Embedding], &[Target("discrete")], |e, _, _| {
        format!("⟨{e}, isClosed_discrete _⟩")
    }),
    (
        Closed,
        &[Embedding],
        &[Source("finite"), Target("t1")],
        |e, _, _| format!("⟨{e}, (Set.finite_range _).isClosed⟩"),
    ),
    (
        Closed,
        &[Embedding],
        &[Source("countable"), Target("countable-sets-closed")],
        |e, _, _| {
            format!("⟨{e}, TopologyByExample.CountableSetsClosed.out _ (Set.countable_range _)⟩")
        },
    ),
    (
        Closed,
        &[Embedding],
        &[CompactSource, Target("kc-space")],
        |e, h, _| format!("{SUBSPACES}.Images.compactKC {e} {h}"),
    ),
    (
        Closed,
        &[Embedding],
        &[Source("countably-compact"), Target("strongly-kc")],
        |e, h, _| format!("{SUBSPACES}.Images.countablyCompact {e} {h}"),
    ),
    (
        Closed,
        &[Embedding],
        &[CompactSource, Source("t2"), Target("weak-hausdorff")],
        |e, h, _| format!("{SUBSPACES}.Images.compactWeakHausdorff {e} {h}"),
    ),
    (
        CompactClosure,
        &[Embedding],
        &[CompactSource, Target("r1")],
        |e, h, _| format!("{SUBSPACES}.Images.compactClosure {e} {h}"),
    ),
    (
        LocallyClosed,
        &[Embedding],
        &[Source("discrete"), Target("t-d")],
        |e, h, _| format!("{SUBSPACES}.Images.discrete {e} {h}"),
    ),
    (
        LocallyClosed,
        &[Embedding],
        &[Source("weakly-locally-compact"), Target("kc-space")],
        |e, h, _| format!("{SUBSPACES}.Images.weaklyLocallyCompact {e} {h}"),
    ),
    (
        NowhereDense,
        &[Proper],
        &[Source("discrete"), Target("connected"), Target("t1")],
        |p, h, e| format!("{SUBSPACES}.Images.properDiscrete {e} {p} {h}"),
    ),
    (
        Onto,
        &[Open, Closed],
        &[NonemptySource, Target("connected")],
        |oc, h, _| format!("{SUBSPACES}.Images.clopen {oc} {h}"),
    ),
    (
        Onto,
        &[Embedding],
        &[NonemptySource, Target("subsingleton")],
        |_, h, _| format!("{SUBSPACES}.Images.onto {h}"),
    ),
    (
        NowhereDense,
        &[Closed, Proper],
        &[Source("discrete"), Target("connected")],
        |cp, h, _| format!("{SUBSPACES}.Images.closedDiscrete {cp} {h}"),
    ),
    (
        NowhereDense,
        &[LocallyClosed, NotOpen],
        &[Source("subsingleton")],
        |lo, h, _| format!("{SUBSPACES}.Images.singleNowhere {lo} {h}"),
    ),
    (
        Open,
        &[LocallyClosed, NotNowhereDense],
        &[Source("subsingleton")],
        |ln, h, e| format!("{SUBSPACES}.Images.singleOpen {e} {ln} {h}"),
    ),
    (
        Dense,
        &[Embedding],
        &[NonemptySource, Target("indiscrete")],
        |_, h, _| format!("{SUBSPACES}.Images.indiscrete {h}"),
    ),
    (
        Dense,
        &[NotNowhereDense],
        &[Target("hyperconnected")],
        |n, _, _| format!("{SUBSPACES}.dense_of_somewhereDense {n}"),
    ),
    (
        Closed,
        &[Open],
        &[Target("partition-topology")],
        |o, _, e| {
            format!("⟨{e}, TopologyByExample.PartitionTopologySpace.closed _ {o}.isOpen_range⟩")
        },
    ),
    (
        Open,
        &[Closed],
        &[Target("partition-topology")],
        |c, _, e| format!("⟨{e}, {SUBSPACES}.open_of_partition {c}.isClosed_range⟩"),
    ),
    (Closed, &[NotOpen], &[Target("door")], |o, _, e| {
        format!("⟨{e}, (TopologyByExample.DoorSpace.out _).resolve_left {o}⟩")
    }),
    (Open, &[NotClosed], &[Target("door")], |c, _, e| {
        format!("⟨{e}, (TopologyByExample.DoorSpace.out _).resolve_right {c}⟩")
    }),
    (LocallyClosed, &[Embedding], &[Target("door")], |_, _, _| {
        "Or.elim (TopologyByExample.DoorSpace.out _) IsOpen.isLocallyClosed IsClosed.isLocallyClosed".into()
    }),
];

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn old_qualifiers_are_partial_information() {
        let q: EmbedQuals =
            serde_json::from_str(r#"{"closed":false,"open":true,"dense":false}"#).unwrap();
        assert_eq!(q, EmbedQuals::OPEN);
        assert!(!q.close().not_closed);
        assert!(!q.close().not_dense);
        assert_eq!(
            serde_json::from_str::<EmbedQuals>("{}").unwrap(),
            EmbedQuals::BARE
        );
    }

    #[test]
    fn signed_qualifier_laws() {
        // Full patterns allowed by the elementary topological constraints,
        // independently of the Horn rules in INFER. These are also the 24
        // projections of the constructed examples in notes/subspaces/core.md.
        let patterns: Vec<_> = (0..1 << 7)
            .map(|mask| {
                let mut q = EmbedQuals::BARE;
                for (i, &(_, yes, no)) in Image::PREDICATES.iter().enumerate() {
                    q.insert(if mask & (1 << i) != 0 { yes } else { no });
                }
                q
            })
            .filter(|q| {
                q.not_proper == (q.closed && q.dense)
                    && (!(q.open || q.closed) || q.locally_closed)
                    && (!(q.dense && q.locally_closed) || q.open)
                    && (!(q.open && q.nowhere_dense) || (q.closed && q.compact_closure))
                    && (!(q.dense && q.nowhere_dense) || q.not_proper)
            })
            .collect();
        assert_eq!(patterns.len(), 24);
        for mut code in 0..3usize.pow(7) {
            let mut q = EmbedQuals::BARE;
            for &(_, yes, no) in Image::PREDICATES {
                match code % 3 {
                    1 => q.insert(yes),
                    2 => q.insert(no),
                    _ => (),
                }
                code /= 3;
            }
            let json = serde_json::to_string(&q).unwrap();
            assert_eq!(serde_json::from_str::<EmbedQuals>(&json).unwrap(), q);
            assert_eq!(q.close().close(), q.close());
            assert!(q.close().entails(q));
            assert!(q.then(EmbedQuals::IDENTITY).entails(q));
            assert!(EmbedQuals::IDENTITY.then(q).entails(q));

            // Every partial assignment either contains a detectable conflict
            // or closes to exactly the common signs of its completions.
            let forced = patterns.iter().copied().filter(|p| p.union(q) == *p)
                .reduce(EmbedQuals::intersect);
            assert_eq!(q.conflict().is_some(), forced.is_none(), "{q:?}");
            if let Some(forced) = forced {
                assert_eq!(q.close(), forced, "{q:?}");
            }
        }
    }

    // Every topology on a finite set is the topology of upper sets of a preorder.
    // Compute each image predicate directly for A ⊆ B ⊆ C, including empty spaces.
    fn image_of(a: u8, b: u8, up: &[u8; 3]) -> EmbedQuals {
        let select = |s: u8, predicate: &dyn Fn(u8) -> bool| {
            (0..3)
                .filter(|&i| (s & (1 << i)) != 0 && predicate(up[i]))
                .fold(0, |v, i| v | (1 << i))
        };
        let closure = select(b, &|u| u & a != 0);
        let interior = |s, ambient| select(s, &|u| u & ambient & !s == 0);
        let mut q = EmbedQuals::BARE;
        for (yes, no, value) in [
            (Open, NotOpen, interior(a, b) == a),
            (Closed, NotClosed, closure == a),
            (Dense, NotDense, closure == b),
            (LocallyClosed, NotLocallyClosed, interior(a, closure) == a),
            (NowhereDense, NotNowhereDense, interior(closure, b) == 0),
            (Proper, Onto, a != b),
            (CompactClosure, NotCompactClosure, true),
        ] {
            q.insert(if value { yes } else { no });
        }
        q
    }

    #[test]
    fn consequences_and_composition_on_all_three_point_spaces() {
        let mut count = 0;
        for code in 0u16..512 {
            let up = [0, 3, 6].map(|k| ((code >> k) & 7) as u8);
            if !(0..3).all(|i| {
                up[i] & (1 << i) != 0
                    && (0..3).all(|j| up[i] & (1 << j) == 0 || up[j] & !up[i] == 0)
            }) {
                continue;
            }
            count += 1;
            for c in 0u8..8 {
                for b in (0..8).filter(|&b| b & !c == 0) {
                    for a in (0..8).filter(|&a| a & !b == 0) {
                        let q = image_of(a, b, &up);
                        let subsets =
                            || (0..8).filter(|&s| s & !b == 0).map(|s| image_of(s, b, &up));
                        let discrete = |s: u8| {
                            (0..3).all(|i| {
                                let x = 1 << i;
                                s & x == 0 || up[i] & s == x
                            })
                        };
                        let known = |guard| match guard {
                            EmptySource => a == 0,
                            EmptyTarget => b == 0,
                            NonemptySource => a != 0,
                            NonemptyTarget => b != 0,
                            CompactSource | CompactTarget => true,
                            NoncompactSource | NoncompactTarget => false,
                            Source(
                                "countable"
                                | "finite"
                                | "countably-compact"
                                | "weakly-locally-compact",
                            ) => true,
                            Source("discrete" | "t2") => discrete(a),
                            Source("subsingleton") => a.count_ones() <= 1,
                            Target("subsingleton") => b.count_ones() <= 1,
                            Target(
                                "discrete"
                                | "t1"
                                | "countable-sets-closed"
                                | "kc-space"
                                | "strongly-kc"
                                | "weak-hausdorff",
                            ) => discrete(b),
                            Target("t-d") => {
                                (0..3).all(|i| image_of(b & (1 << i), b, &up).locally_closed)
                            }
                            Target("partition-topology" | "r1") => {
                                subsets().all(|s| !s.open || s.closed)
                            }
                            Target("indiscrete") => {
                                subsets().all(|s| !s.open || !s.proper || s.nowhere_dense)
                            }
                            Target("door") => subsets().all(|s| s.open || s.closed),
                            Target("hyperconnected") => {
                                subsets().all(|s| !s.open || s.dense || s.nowhere_dense)
                            }
                            Target("connected") => subsets()
                                .all(|s| !s.open || !s.closed || !s.proper || s.nowhere_dense),
                            _ => panic!("unhandled finite guard {guard:?}"),
                        };
                        assert_eq!(q.with_guards(known, |_| ()), q);
                        let comp = q.then(image_of(b, c, &up));
                        assert!(image_of(a, c, &up).entails(comp), "{a} ⊆ {b} ⊆ {c}, {up:?}");
                    }
                }
            }
        }
        assert_eq!(count, 29);
    }
}
