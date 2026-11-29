/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# The lexicographically ordered unit square

The lexicographically ordered unit square is `[0, 1] × [0, 1]` with the lexicographic order,
`(a, b) < (c, d)` iff `a < c`, or `a = c` and `b < d`, and the order topology. It is compact,
connected, first countable and Hausdorff, but not separable: the vertical open segments
`{x} × (0, 1)` are uncountably many pairwise disjoint nonempty open sets. In particular it is
not second countable and not metrizable.

We represent it as `unitInterval ×ₗ unitInterval`, Mathlib's lexicographic product of two copies
of `unitInterval`, with the topology `Preorder.topology` and an `OrderTopology` instance (the same
setup as Mathlib's `Counterexamples/SeparableNotSecondCountable.lean` uses for `ℝ ×ₗ Bool`).
Mathlib already gives `Lex (unitInterval × unitInterval)` its linear order and bounded order, and
no topology, so the order topology can be put on it without a diamond; every topological fact is
then a fact about the order topology, and Mathlib's results on order topologies apply directly.
(The factors carry their usual subspace topology, which is their order topology; it is used only
to obtain countable cofinal sequences in `unitInterval`.)

Compactness comes from Mathlib's instance `compactSpace_of_completeLinearOrder` once we show that
a lexicographic product of complete linear orders is a complete linear order.

## Main definitions

* `TopologyByExample.LexicographicSquare`: the type `unitInterval ×ₗ unitInterval`, with the
  order topology.

## Main statements

General results about lexicographic products `α ×ₗ β` of linear orders:

* `TopologyByExample.ProdLex.instCompleteLinearOrder`: the lexicographic product of two complete
  linear orders is a complete linear order. Hence, with the order topology, it is compact.
* `TopologyByExample.ProdLex.firstCountableTopology`: the lexicographic product of two densely
  ordered first-countable linear orders, the second bounded, is first countable in its order
  topology.
* `TopologyByExample.ProdLex.not_countableChainCondition`,
  `TopologyByExample.ProdLex.not_separableSpace`: if `α` is uncountable and `β` has a nonempty
  open interval, then `α ×ₗ β` does not satisfy the countable chain condition, and so is not
  separable, in its order topology.
* `TopologyByExample.firstCountableTopology_of_countable_cofinal`: a linear order with the order
  topology is first countable if every `Set.Iio a` has a countable cofinal subset and every
  `Set.Ioi a` has a countable coinitial subset.

The lexicographic square:

* `TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology`
* `TopologyByExample.LexicographicSquare.instFirstCountableTopology`
* `TopologyByExample.LexicographicSquare.not_countableChainCondition`
* `TopologyByExample.LexicographicSquare.not_separableSpace`
* `TopologyByExample.LexicographicSquare.instCompactSpace`
* `TopologyByExample.LexicographicSquare.instLindelofSpace`
* `TopologyByExample.LexicographicSquare.instT2Space`
* `TopologyByExample.LexicographicSquare.instConnectedSpace`
* `TopologyByExample.LexicographicSquare.not_secondCountableTopology`
* `TopologyByExample.LexicographicSquare.not_metrizableSpace`

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 48.

## Tags

lexicographic order, order topology, unit square, separable, first countable, compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-! ### Countable cofinal sets and first countability of order topologies -/

section FirstCountable

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α]

/-- A linear order with the order topology is first countable if each `Set.Iio a` has a
countable cofinal subset and each `Set.Ioi a` has a countable coinitial subset. -/
theorem firstCountableTopology_of_countable_cofinal
    (hl : ∀ a : α, ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c)
    (hr : ∀ a : α, ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b) :
    FirstCountableTopology α where
  nhds_generated_countable a := by
    obtain ⟨s, hsa, hsc, hs⟩ := hl a
    obtain ⟨t, hta, htc, ht⟩ := hr a
    have h₁ : ⨅ b ∈ Iio a, 𝓟 (Ioi b) = ⨅ c ∈ Ioi '' s, 𝓟 c := by
      rw [iInf_image]
      refine le_antisymm (le_iInf₂ fun c hc ↦ iInf₂_le c (hsa hc)) (le_iInf₂ fun b hb ↦ ?_)
      obtain ⟨c, hc, hbc⟩ := hs b hb
      exact iInf₂_le_of_le c hc (principal_mono.2 (Ioi_subset_Ioi hbc))
    have h₂ : ⨅ b ∈ Ioi a, 𝓟 (Iio b) = ⨅ c ∈ Iio '' t, 𝓟 c := by
      rw [iInf_image]
      refine le_antisymm (le_iInf₂ fun c hc ↦ iInf₂_le c (hta hc)) (le_iInf₂ fun b hb ↦ ?_)
      obtain ⟨c, hc, hcb⟩ := ht b hb
      exact iInf₂_le_of_le c hc (principal_mono.2 (Iio_subset_Iio hcb))
    have := isCountablyGenerated_biInf_principal (hsc.image Ioi)
    have := isCountablyGenerated_biInf_principal (htc.image Iio)
    rw [nhds_eq_order, h₁, h₂]
    infer_instance

variable [DenselyOrdered α] [FirstCountableTopology α]

/-- In a densely ordered first-countable linear order, each `Set.Iio a` has a countable cofinal
subset. -/
theorem exists_countable_cofinal_Iio (a : α) :
    ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c := by
  by_cases h : ∃ y, y < a
  · obtain ⟨y, hy⟩ := h
    obtain ⟨u, -, hu, hlim⟩ := exists_seq_strictMono_tendsto' hy
    refine ⟨range u, range_subset_iff.2 fun n ↦ (hu n).2, countable_range u, fun b hb ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hlim.eventually (Ioi_mem_nhds hb)).exists
    exact ⟨u n, mem_range_self n, hn.le⟩
  · push Not at h
    exact ⟨∅, empty_subset _, countable_empty, fun b hb ↦ absurd hb (not_lt.2 (h b))⟩

/-- In a densely ordered first-countable linear order, each `Set.Ioi a` has a countable coinitial
subset. -/
theorem exists_countable_coinitial_Ioi (a : α) :
    ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b := by
  by_cases h : ∃ y, a < y
  · obtain ⟨y, hy⟩ := h
    obtain ⟨u, -, hu, hlim⟩ := exists_seq_strictAnti_tendsto' hy
    refine ⟨range u, range_subset_iff.2 fun n ↦ (hu n).1, countable_range u, fun b hb ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hlim.eventually (Iio_mem_nhds hb)).exists
    exact ⟨u n, mem_range_self n, hn.le⟩
  · push Not at h
    exact ⟨∅, empty_subset _, countable_empty, fun b hb ↦ absurd hb (not_lt.2 (h b))⟩

end FirstCountable

/-! ### Lexicographic products -/

namespace ProdLex

open Prod.Lex

section Complete

variable {α β : Type*} [CompleteLinearOrder α] [CompleteLinearOrder β]

/-- The supremum of a set `s` in a lexicographic product: its first coordinate is the supremum
`a` of the first coordinates of `s`, and its second coordinate is the supremum of the second
coordinates of the points of `s` with first coordinate `a` (which is `⊥` if there are none). -/
noncomputable instance instSupSet : SupSet (α ×ₗ β) where
  sSup s :=
    let a := sSup ((fun p ↦ (ofLex p).1) '' s)
    toLex (a, sSup {b | toLex (a, b) ∈ s})

/-- The infimum of a set `s` in a lexicographic product: its first coordinate is the infimum
`a` of the first coordinates of `s`, and its second coordinate is the infimum of the second
coordinates of the points of `s` with first coordinate `a` (which is `⊤` if there are none). -/
noncomputable instance instInfSet : InfSet (α ×ₗ β) where
  sInf s :=
    let a := sInf ((fun p ↦ (ofLex p).1) '' s)
    toLex (a, sInf {b | toLex (a, b) ∈ s})

/-- Unfolding lemma for the supremum in a lexicographic product. -/
theorem sSup_def (s : Set (α ×ₗ β)) :
    sSup s = toLex (sSup ((fun p ↦ (ofLex p).1) '' s),
      sSup {b | toLex (sSup ((fun p ↦ (ofLex p).1) '' s), b) ∈ s}) :=
  rfl

/-- Unfolding lemma for the infimum in a lexicographic product. -/
theorem sInf_def (s : Set (α ×ₗ β)) :
    sInf s = toLex (sInf ((fun p ↦ (ofLex p).1) '' s),
      sInf {b | toLex (sInf ((fun p ↦ (ofLex p).1) '' s), b) ∈ s}) :=
  rfl

private theorem isLUB_sSup' (s : Set (α ×ₗ β)) : IsLUB s (sSup s) := by
  set a := sSup ((fun p ↦ (ofLex p).1) '' s) with ha
  rw [sSup_def, ← ha]
  refine ⟨fun e he ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective e
    have hxa : x ≤ a := le_sSup ⟨_, he, rfl⟩
    rcases hxa.lt_or_eq with hxa | rfl
    · exact toLex_le_toLex.2 (Or.inl hxa)
    · exact toLex_le_toLex.2 (Or.inr ⟨rfl, le_sSup he⟩)
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective u
    have hax : a ≤ x := sSup_le <| by
      rintro _ ⟨e, he, rfl⟩
      exact monotone_fst _ _ (hu he)
    rcases hax.lt_or_eq with hax | rfl
    · exact toLex_le_toLex.2 (Or.inl hax)
    · refine toLex_le_toLex.2 (Or.inr ⟨rfl, sSup_le fun b hb ↦ ?_⟩)
      rcases toLex_le_toLex.1 (hu hb) with h | ⟨-, h⟩
      · exact absurd h (lt_irrefl _)
      · exact h

private theorem isGLB_sInf' (s : Set (α ×ₗ β)) : IsGLB s (sInf s) := by
  set a := sInf ((fun p ↦ (ofLex p).1) '' s) with ha
  rw [sInf_def, ← ha]
  refine ⟨fun e he ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective e
    have hax : a ≤ x := sInf_le ⟨_, he, rfl⟩
    rcases hax.lt_or_eq with hax | rfl
    · exact toLex_le_toLex.2 (Or.inl hax)
    · exact toLex_le_toLex.2 (Or.inr ⟨rfl, sInf_le he⟩)
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective u
    have hxa : x ≤ a := le_sInf <| by
      rintro _ ⟨e, he, rfl⟩
      exact monotone_fst _ _ (hu he)
    rcases hxa.lt_or_eq with hxa | rfl
    · exact toLex_le_toLex.2 (Or.inl hxa)
    · refine toLex_le_toLex.2 (Or.inr ⟨rfl, le_sInf fun b hb ↦ ?_⟩)
      rcases toLex_le_toLex.1 (hu hb) with h | ⟨-, h⟩
      · exact absurd h (lt_irrefl _)
      · exact h

/-- The lexicographic product of two complete linear orders is a complete lattice. -/
noncomputable instance instCompleteLattice : CompleteLattice (α ×ₗ β) where
  isLUB_sSup s := by exact isLUB_sSup' s
  isGLB_sInf s := by exact isGLB_sInf' s

/-- The lexicographic product of two complete linear orders is a complete linear order. -/
noncomputable instance instCompleteLinearOrder : CompleteLinearOrder (α ×ₗ β) where
  __ := Prod.Lex.instLinearOrder α β
  __ := instCompleteLattice
  __ := LinearOrder.toBiheytingAlgebra _

end Complete

section Cofinal

variable {α β : Type*} [LinearOrder α] [LinearOrder β]

/-- If every `Set.Iio a` in `α` and every `Set.Iio b` in `β` has a countable cofinal subset, and
`β` has a top element, then every `Set.Iio p` in `α ×ₗ β` has a countable cofinal subset. -/
theorem exists_countable_cofinal_Iio [OrderTop β]
    (hα : ∀ a : α, ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c)
    (hβ : ∀ a : β, ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c) (p : α ×ₗ β) :
    ∃ s ⊆ Iio p, s.Countable ∧ ∀ q < p, ∃ c ∈ s, q ≤ c := by
  obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
  by_cases ht : ∃ t', t' < t
  · obtain ⟨t', ht'⟩ := ht
    obtain ⟨s, hst, hsc, hs⟩ := hβ t
    obtain ⟨c₀, hc₀, -⟩ := hs t' ht'
    refine ⟨(fun u ↦ toLex (x, u)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst hu⟩)
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hyx | ⟨rfl, hvt⟩
      · exact ⟨_, mem_image_of_mem _ hc₀, toLex_le_toLex.2 (Or.inl hyx)⟩
      · obtain ⟨c, hc, hvc⟩ := hs v hvt
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex.2 (Or.inr ⟨rfl, hvc⟩)⟩
  · push Not at ht
    obtain ⟨s, hsx, hsc, hs⟩ := hα x
    refine ⟨(fun y ↦ toLex (y, ⊤)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact toLex_lt_toLex.2 (Or.inl (hsx hy))
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hyx | ⟨-, hvt⟩
      · obtain ⟨c, hc, hyc⟩ := hs y hyx
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex'.2 ⟨hyc, fun _ ↦ le_top⟩⟩
      · exact absurd hvt (not_lt.2 (ht v))

/-- If every `Set.Ioi a` in `α` and every `Set.Ioi b` in `β` has a countable coinitial subset,
and `β` has a bottom element, then every `Set.Ioi p` in `α ×ₗ β` has a countable coinitial
subset. -/
theorem exists_countable_coinitial_Ioi [OrderBot β]
    (hα : ∀ a : α, ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b)
    (hβ : ∀ a : β, ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b) (p : α ×ₗ β) :
    ∃ s ⊆ Ioi p, s.Countable ∧ ∀ q > p, ∃ c ∈ s, c ≤ q := by
  obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
  by_cases ht : ∃ t', t < t'
  · obtain ⟨t', ht'⟩ := ht
    obtain ⟨s, hst, hsc, hs⟩ := hβ t
    obtain ⟨c₀, hc₀, -⟩ := hs t' ht'
    refine ⟨(fun u ↦ toLex (x, u)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst hu⟩)
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hxy | ⟨rfl, htv⟩
      · exact ⟨_, mem_image_of_mem _ hc₀, toLex_le_toLex.2 (Or.inl hxy)⟩
      · obtain ⟨c, hc, hcv⟩ := hs v htv
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex.2 (Or.inr ⟨rfl, hcv⟩)⟩
  · push Not at ht
    obtain ⟨s, hsx, hsc, hs⟩ := hα x
    refine ⟨(fun y ↦ toLex (y, ⊥)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact toLex_lt_toLex.2 (Or.inl (hsx hy))
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hxy | ⟨-, htv⟩
      · obtain ⟨c, hc, hcy⟩ := hs y hxy
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex'.2 ⟨hcy, fun _ ↦ bot_le⟩⟩
      · exact absurd htv (not_lt.2 (ht v))

end Cofinal

variable {α β : Type*} [LinearOrder α] [LinearOrder β]

/-- The lexicographic product `α ×ₗ β` of two densely ordered first-countable linear orders, with
`β` bounded, is first countable in its order topology. -/
theorem firstCountableTopology [TopologicalSpace α] [OrderTopology α] [DenselyOrdered α]
    [FirstCountableTopology α] [TopologicalSpace β] [OrderTopology β] [DenselyOrdered β]
    [FirstCountableTopology β] [BoundedOrder β] [TopologicalSpace (α ×ₗ β)]
    [OrderTopology (α ×ₗ β)] : FirstCountableTopology (α ×ₗ β) :=
  firstCountableTopology_of_countable_cofinal
    (exists_countable_cofinal_Iio TopologyByExample.exists_countable_cofinal_Iio
      TopologyByExample.exists_countable_cofinal_Iio)
    (exists_countable_coinitial_Ioi TopologyByExample.exists_countable_coinitial_Ioi
      TopologyByExample.exists_countable_coinitial_Ioi)

/-- The open interval from `(x, a)` to `(x, c)` in `α ×ₗ β` lies in the
fibre over `x`. -/
theorem fst_eq_of_mem_Ioo {x : α} {a c : β} {z : α ×ₗ β}
    (hz : z ∈ Ioo (toLex (x, a)) (toLex (x, c))) : (ofLex z).1 = x :=
  le_antisymm (monotone_fst _ _ hz.2.le) (monotone_fst _ _ hz.1.le)

/-- If `α` is uncountable and `β` has a nonempty open interval `(a, c)`, then the lexicographic
product `α ×ₗ β` does not satisfy the countable chain condition in its order topology: the open
intervals from `(x, a)` to `(x, c)`, `x : α`, are uncountably many pairwise disjoint nonempty open
sets. -/
theorem not_countableChainCondition [Uncountable α] [TopologicalSpace (α ×ₗ β)]
    [OrderTopology (α ×ₗ β)] {a b c : β} (hab : a < b) (hbc : b < c) :
    ¬∀ S : Set (Set (α ×ₗ β)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  set f : α → Set (α ×ₗ β) := fun x ↦ Ioo (toLex (x, a)) (toLex (x, c))
  have hne (x : α) : (f x).Nonempty :=
    ⟨toLex (x, b), toLex_lt_toLex.2 (Or.inr ⟨rfl, hab⟩), toLex_lt_toLex.2 (Or.inr ⟨rfl, hbc⟩)⟩
  have hdisj {x y : α} (hxy : x ≠ y) : Disjoint (f x) (f y) :=
    Set.disjoint_left.2 fun z hzx hzy ↦
      hxy ((fst_eq_of_mem_Ioo hzx).symm.trans (fst_eq_of_mem_Ioo hzy))
  have hinj : Function.Injective f := fun x y hxy ↦ by
    by_contra hxy'
    obtain ⟨z, hz⟩ := hne x
    exact Set.disjoint_left.1 (hdisj hxy') hz (hxy ▸ hz)
  have hc := h (range f) (by rintro _ ⟨x, rfl⟩; exact ⟨isOpen_Ioo, hne x⟩) <| by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
    exact hdisj fun h ↦ hxy (h ▸ rfl)
  have := hc.preimage_of_injOn hinj.injOn
  rw [preimage_range] at this
  exact not_countable_univ this

/-- If `α` is uncountable and `β` has a nonempty open interval `(a, c)`, then the lexicographic
product `α ×ₗ β` is not separable in its order topology, since it does not satisfy the countable
chain condition. -/
theorem not_separableSpace [Uncountable α] [TopologicalSpace (α ×ₗ β)] [OrderTopology (α ×ₗ β)]
    {a b c : β} (hab : a < b) (hbc : b < c) : ¬SeparableSpace (α ×ₗ β) := fun _ ↦
  not_countableChainCondition hab hbc (countableChainCondition_of_separableSpace (X := α ×ₗ β))

end ProdLex

/-! ### The lexicographically ordered unit square -/

/-- The unit interval is uncountable. -/
instance instUncountableUnitInterval : Uncountable unitInterval := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
  exact Cardinal.aleph0_lt_continuum

/-- The lexicographically ordered unit square: `[0, 1] × [0, 1]` with the lexicographic order
and (via `TopologyByExample.LexicographicSquare.instTopologicalSpace`) its order topology. -/
abbrev LexicographicSquare : Type := unitInterval ×ₗ unitInterval

namespace LexicographicSquare

/-- The lexicographic square carries the order topology. -/
instance instTopologicalSpace : TopologicalSpace LexicographicSquare := Preorder.topology _

/-- The topology of the lexicographic square is its order topology. -/
instance instOrderTopology : OrderTopology LexicographicSquare := ⟨rfl⟩

/-- The lexicographic square is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology LexicographicSquare :=
  ProdLex.firstCountableTopology

/-- The lexicographic square is the order topology of a complete linear order. -/
theorem exists_completeLinearOrder_orderTopology :
    ∃ o : CompleteLinearOrder LexicographicSquare, letI := o; OrderTopology LexicographicSquare :=
  ⟨ProdLex.instCompleteLinearOrder, instOrderTopology⟩

/-- The lexicographic square does not satisfy the countable chain condition: the vertical open
segments `{x} × (0, 1)` are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨b, hb₀, hb₁⟩ := exists_between (show (0 : unitInterval) < 1 from zero_lt_one)
  exact ProdLex.not_countableChainCondition hb₀ hb₁

/-- The lexicographic square is not separable: the vertical open segments `{x} × (0, 1)` are
uncountably many pairwise disjoint nonempty open sets. -/
theorem not_separableSpace : ¬SeparableSpace LexicographicSquare := fun _ ↦
  not_countableChainCondition countableChainCondition_of_separableSpace

/-- The lexicographic square is compact, being a complete linear order with the order topology. -/
instance instCompactSpace : CompactSpace LexicographicSquare := inferInstance

/-- The lexicographic square is Lindelöf, being compact. -/
instance instLindelofSpace : LindelofSpace LexicographicSquare := inferInstance

/-- The lexicographic square is Hausdorff, as is every order topology. -/
instance instT2Space : T2Space LexicographicSquare := inferInstance

/-- The lexicographic square is connected, being a densely ordered complete linear order with the
order topology. -/
instance instConnectedSpace : ConnectedSpace LexicographicSquare where
  toNonempty := inferInstance

/-- The lexicographic square is not second countable, since it is not separable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology LexicographicSquare :=
  fun _ ↦ not_separableSpace inferInstance

/-- The lexicographic square is not metrizable: a compact metrizable space is second countable. -/
theorem not_metrizableSpace : ¬MetrizableSpace LexicographicSquare :=
  fun _ ↦ not_secondCountableTopology inferInstance

end LexicographicSquare

end TopologyByExample
