/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.cofinite_pseudo_intersection: the whole of ω as a pseudo-intersection of the cofinite sets

The example concerns the family of cofinite subsets of ω, that is, the sets `y ⊆ ω` whose complement in
ω is finite. In Lean the family `cofiniteFamily` is a `Set (Set ℕ)` and ω is `Set.univ`. The claims are
three: the family consists of infinite subsets of ω (the book's `[ω]^ω`); the whole of ω is a
pseudo-intersection of the family; and the intersection of all members of the family is empty. The
second claim is stated together with the first, because the glossary's pseudo-intersection does not itself
require the family to lie in `[ω]^ω`, while the book's definition does.

`cofiniteFamily` is a construction used only by this example and is marked `LOCAL DEF`. No claim of the
item is deferred, and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 9.S.cofinite_pseudo_intersection. The family of cofinite subsets of ω: the sets `y ⊆ ω`
whose complement `ω \ y` is finite. -/
def cofiniteFamily : Set (Set ℕ) :=
  {y : Set ℕ | (Set.univ \ y).Finite}

/-- Halbeisen 9.S.cofinite_pseudo_intersection. The family of cofinite subsets of ω consists of infinite
subsets of ω, and ω itself is a pseudo-intersection of it: ω is infinite and almost contained in every
cofinite set. -/
theorem univ_isPseudoIntersection_cofiniteFamily :
    cofiniteFamily ⊆ infSubsets (Set.univ : Set ℕ) ∧
      IsPseudoIntersection cofiniteFamily Set.univ := by
  refine ⟨fun x hx => ?_, Set.infinite_univ, fun x hx => hx⟩
  have hcofin : (Set.univ \ x).Finite := hx
  have hinf : x.Infinite := by
    intro hfin
    have h : x ∪ (Set.univ \ x) = Set.univ := Set.union_sdiff_cancel (Set.subset_univ x)
    exact Set.infinite_univ (h ▸ hfin.union hcofin)
  exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ x, hinf⟩

/-- Halbeisen 9.S.cofinite_pseudo_intersection. The intersection of all cofinite subsets of ω is empty:
every natural number is excluded by some cofinite set. -/
theorem sInter_cofiniteFamily : ⋂₀ cofiniteFamily = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  intro n hn
  have hmem : Set.univ \ {n} ∈ cofiniteFamily := by
    show (Set.univ \ (Set.univ \ {n})).Finite
    simp
  exact (Set.mem_sInter.1 hn _ hmem).2 rfl

end Halbeisen
