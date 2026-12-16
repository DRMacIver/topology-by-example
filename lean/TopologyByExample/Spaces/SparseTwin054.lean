/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PSpaces

/-!
# `TopologyByExample.Spaces.SparseTwin054`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.OmegaOneTailPoint
section _Consolidated_001

/-!
# A locally compact P-space that is not locally path connected

The witness is `ω₁` with the topology of upper sets, together with one extra point `∞` whose
neighbourhoods are the sets containing `∞` and an upper set containing a tail `[α, ω₁)`. The
principal upper sets `[α, ω₁)` and the sets `{∞} ∪ [α, ω₁)` are compact open neighbourhoods, and
countable intersections of open sets are open since countably many countable ordinals are
bounded. A path starting at `∞` is constant: the ordinals it meets on a countable dense subset of
the open set where it is not `∞` are bounded by some `β`, so the preimage of the open set
`{∞} ∪ (β, ω₁)` is the preimage of `∞`, which is therefore clopen. As `∞` is not isolated, the
space is not locally path connected.

The declarations are in the namespace `TopologyByExample.OmegaOneTailPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OmegaOneTailPoint

/-- The countable ordinals with an extra point `none`. -/
def TailSpace : Type := Option OmegaOne

namespace TailSpace

/-- Open sets: upper sets of ordinals, containing a tail if they contain `none`. -/
instance : TopologicalSpace TailSpace where
  IsOpen U := (∀ a b : OmegaOne, a ≤ b → some a ∈ U → some b ∈ U) ∧
    (none ∈ U → ∃ a : OmegaOne, ∀ b, a ≤ b → some b ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ mem_univ _, fun _ ↦ ⟨⊥, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a b hab h ↦ ⟨hU.1 a b hab h.1, hV.1 a b hab h.2⟩, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨c, hc⟩ := hV.2 h.2
    exact ⟨max a c, fun b hb ↦ ⟨ha b ((le_max_left _ _).trans hb),
      hc b ((le_max_right _ _).trans hb)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a b hab h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact mem_sUnion_of_mem ((hS U hUS).1 a b hab hU) hUS
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      obtain ⟨a, ha⟩ := (hS U hUS).2 hU
      exact ⟨a, fun b hb ↦ mem_sUnion_of_mem (ha b hb) hUS⟩

/-- The defining description of the open sets. -/
theorem isOpenIff {U : Set TailSpace} : IsOpen U ↔
    (∀ a b : OmegaOne, a ≤ b → some a ∈ U → some b ∈ U) ∧
      (none ∈ U → ∃ a : OmegaOne, ∀ b, a ≤ b → some b ∈ U) :=
  Iff.rfl

/-- The tail `[a, ω₁)`, with `none` added when `withNone` holds. -/
def tail (a : OmegaOne) (withNone : Prop) : Set TailSpace :=
  {x | x = none ∧ withNone ∨ ∃ b, a ≤ b ∧ x = some b}

/-- The tails are open. -/
theorem isOpenTail (a : OmegaOne) (p : Prop) : IsOpen (tail a p) := by
  refine ⟨fun c b hcb h ↦ ?_, fun _ ↦ ⟨a, fun b hb ↦ Or.inr ⟨b, hb, rfl⟩⟩⟩
  rcases h with ⟨h, -⟩ | ⟨d, hd, h⟩
  · cases h
  · cases h
    exact Or.inr ⟨b, hd.trans hcb, rfl⟩

/-- A tail is contained in every open set containing its points `none` (if present) and `a`. -/
theorem tailSubset {a : OmegaOne} {p : Prop} {U : Set TailSpace} (hU : IsOpen U)
    (ha : some a ∈ U) (hn : p → none ∈ U) : tail a p ⊆ U := by
  rintro _ (⟨rfl, hp⟩ | ⟨b, hb, rfl⟩)
  · exact hn hp
  · exact hU.1 a b hb ha

/-- The tails are compact. -/
theorem isCompactTail (a : OmegaOne) (p : Prop) : IsCompact (tail a p) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (Or.inr ⟨a, le_rfl, rfl⟩ : some a ∈ tail a p))
  by_cases hp : p
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hcover (Or.inl ⟨rfl, hp⟩ : (none : TailSpace) ∈ tail a p))
    refine ⟨{i, j}, ?_⟩
    rintro _ (⟨rfl, -⟩ | ⟨b, hb, rfl⟩)
    · exact mem_iUnion₂.2 ⟨j, by simp, hj⟩
    · exact mem_iUnion₂.2 ⟨i, by simp, (hU i).1 a b hb hi⟩
  · refine ⟨{i}, ?_⟩
    rintro _ (⟨rfl, hp'⟩ | ⟨b, hb, rfl⟩)
    · exact (hp hp').elim
    · exact mem_iUnion₂.2 ⟨i, by simp, (hU i).1 a b hb hi⟩

/-- The tails form compact open neighbourhood bases. -/
instance : LocallyCompactSpace TailSpace := by
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
  cases x with
  | none =>
    obtain ⟨a, ha⟩ := hU.2 hxU
    exact ⟨tail a True, (isOpenTail a True).mem_nhds (Or.inl ⟨rfl, trivial⟩),
      (tailSubset hU (ha a le_rfl) fun _ ↦ hxU).trans hUn, isCompactTail a True⟩
  | some a =>
    exact ⟨tail a False, (isOpenTail a False).mem_nhds (Or.inr ⟨a, le_rfl, rfl⟩),
      (tailSubset hU hxU False.elim).trans hUn, isCompactTail a False⟩

/-- Countably many countable ordinals are bounded, so the space is a P-space. -/
instance : PSpace TailSpace := by
  refine ⟨fun s ⟨T, hTo, hT, hsT⟩ ↦ ?_⟩
  subst hsT
  refine ⟨fun a b hab h t ht ↦ (hTo t ht).1 a b hab (h t ht), fun h ↦ ?_⟩
  choose! g hg using fun t (ht : t ∈ T) ↦ (hTo t ht).2 (h t ht)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hT.image g)
  exact ⟨β, fun b hb t ht ↦ hg t ht b ((hβ (mem_image_of_mem g ht)).trans hb)⟩

/-- A path starting at `none` stays at `none`. -/
theorem pathConst (γ : C(unitInterval, TailSpace)) (h0 : γ 0 = none) : γ 1 = none := by
  set P : Set unitInterval := γ ⁻¹' {none}
  set O : Set unitInterval := γ ⁻¹' ({none}ᶜ : Set TailSpace)
  have hO : IsOpen O := by
    refine (isOpenIff.2 ⟨fun a b _ _ h ↦ ?_, fun h ↦ (h rfl).elim⟩).preimage γ.continuous
    cases h
  have hPO : P = Oᶜ := by simp only [P, O, preimage_compl, compl_compl]
  obtain ⟨D, hD, hDO, hOD⟩ := exists_countable_dense_subset O
  have hC : {c : OmegaOne | ∃ d ∈ D, γ d = some c}.Countable := by
    refine ((hD.image γ).preimage (Option.some_injective _)).mono ?_
    rintro c ⟨d, hd, hdc⟩
    exact ⟨d, hd, hdc⟩
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hC
  obtain ⟨β', hβ'⟩ := exists_gt β
  have hPeq : P = γ ⁻¹' tail β' True := by
    ext t
    refine ⟨fun ht ↦ Or.inl ⟨ht, trivial⟩, ?_⟩
    rintro (⟨ht, -⟩ | ⟨b, hb, hγt⟩)
    · exact ht
    · exfalso
      have htO : t ∈ O := by
        change γ t ∈ ({none}ᶜ : Set TailSpace)
        rw [hγt]
        intro h
        cases h
      obtain ⟨d, hdV, hdD⟩ := mem_closure_iff.1 (hOD htO) _
        ((isOpenTail β' False).preimage γ.continuous) (Or.inr ⟨b, hb, hγt⟩)
      rcases hdV with ⟨-, hF⟩ | ⟨c, hc, hγd⟩
      · exact hF
      · exact (not_le.2 (hβ'.trans_le hc)) (hβ ⟨d, hdD, hγd⟩)
  have hclopen : IsClopen P :=
    ⟨hPO ▸ hO.isClosed_compl, hPeq ▸ (isOpenTail β' True).preimage γ.continuous⟩
  have h1 : (1 : unitInterval) ∈ P := hclopen.eq_univ ⟨0, h0⟩ ▸ mem_univ _
  exact h1

/-- The space is not locally path connected: the path component of `none` is `{none}`. -/
theorem notLocallyPathConnectedSpace : ¬ LocallyPathConnectedSpace TailSpace := by
  intro _
  obtain ⟨a, ha⟩ := (isOpenIff.1 (IsOpen.pathComponent (X := TailSpace) none)).2
    (mem_pathComponent_self (X := TailSpace) none)
  have hj : @Joined TailSpace _ none (some a) := ha a le_rfl
  have := pathConst hj.somePath.toContinuousMap hj.somePath.source
  have h := hj.somePath.target.symm.trans this
  cases h

end TailSpace

end TopologyByExample.OmegaOneTailPoint

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.OmegaOneTailSpace
section _Consolidated_002

/-!
# A Noetherian P-space that is not locally path connected

The space `TopologyByExample.OmegaOneTailSpace`.

The points are the countable ordinals `ω₁` together with an extra point `p`. A set is open when
its ordinal part is an upper set, and it contains some ordinal if it contains `p`.

* Every subset is compact (one open set containing the least ordinal of the subset contains all
  its ordinals), so the space is Noetherian.
* A countable intersection of open sets is open: if it contains `p`, each set contains an
  ordinal, and a common upper bound of these countably many ordinals lies in all of them.
* No path leaves `p`. The ordinal values of a path are countable: each value `a` is the least
  value on a basic open set of the unit interval mapped into `[a, ω₁)`. If `b` bounds them, then
  the preimage of `{p}` equals the preimage of the open set `{p} ∪ [b, ω₁)`, and `{p}` is closed,
  so the preimage of `p` is clopen and the path is constant. Every neighbourhood of `p` contains
  an ordinal, so no neighbourhood of `p` is path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The countable ordinals with an extra point. -/
inductive OmegaOneTailSpace : Type
  /-- The extra point. -/
  | p : OmegaOneTailSpace
  /-- A countable ordinal. -/
  | pt (a : OmegaOne) : OmegaOneTailSpace

namespace OmegaOneTailSpace

/-- Open sets have an upward-closed ordinal part, and contain an ordinal if they contain `p`. -/
instance instTopologicalSpace : TopologicalSpace OmegaOneTailSpace where
  IsOpen U := (∀ a b, a ≤ b → pt a ∈ U → pt b ∈ U) ∧ (p ∈ U → ∃ a, pt a ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ mem_univ _, fun _ ↦ ⟨⊥, mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a b hab h ↦ ⟨hU.1 a b hab h.1, hV.1 a b hab h.2⟩, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨max a b, hU.1 a _ (le_max_left a b) ha, hV.1 b _ (le_max_right a b) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a b hab ⟨U, hUS, hU⟩ ↦ ⟨U, hUS, (hS U hUS).1 a b hab hU⟩, fun ⟨U, hUS, hU⟩ ↦ ?_⟩
    obtain ⟨a, ha⟩ := (hS U hUS).2 hU
    exact ⟨a, U, hUS, ha⟩

theorem pSpace : PSpace OmegaOneTailSpace := by
  refine ⟨fun s ⟨T, hTo, hTc, hsT⟩ ↦ ?_⟩
  subst hsT
  refine ⟨fun a b hab h U hU ↦ (hTo U hU).1 a b hab (h U hU), fun h ↦ ?_⟩
  have hT : ∀ U : T, ∃ a, pt a ∈ (U : Set OmegaOneTailSpace) := fun U ↦
    (hTo U U.property).2 (h U U.property)
  choose f hf using hT
  have : Countable T := hTc.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  exact ⟨b, fun U hU ↦ (hTo U hU).1 _ b (hb ⟨⟨U, hU⟩, rfl⟩) (hf ⟨U, hU⟩)⟩

theorem isCompact (S : Set OmegaOneTailSpace) : IsCompact S := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have h1 : ∃ t : Finset ι, ∀ a, pt a ∈ S → pt a ∈ ⋃ i ∈ t, U i := by
    by_cases hO : ∃ a, pt a ∈ S
    · let a₀ := WellFoundedLT.min {a | pt a ∈ S} hO
      have ha₀ : pt a₀ ∈ S := wellFounded_lt.min_mem {a | pt a ∈ S} hO
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ha₀)
      exact ⟨{i}, fun a ha ↦ mem_biUnion (Finset.mem_singleton_self i)
        ((hU i).1 a₀ a (WellFoundedLT.min_le (s := {a | pt a ∈ S}) ha) hi)⟩
    · exact ⟨∅, fun a ha ↦ (hO ⟨a, ha⟩).elim⟩
  have h2 : ∃ t : Finset ι, p ∈ S → p ∈ ⋃ i ∈ t, U i := by
    by_cases hp : p ∈ S
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hp)
      exact ⟨{i}, fun _ ↦ mem_biUnion (Finset.mem_singleton_self i) hi⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  obtain ⟨t₁, ht₁⟩ := h1
  obtain ⟨t₂, ht₂⟩ := h2
  refine ⟨t₁ ∪ t₂, fun x hx ↦ ?_⟩
  have hsub : ∀ t : Finset ι, t ⊆ t₁ ∪ t₂ → ⋃ i ∈ t, U i ⊆ ⋃ i ∈ t₁ ∪ t₂, U i :=
    fun t ht ↦ biUnion_subset_biUnion_left fun i hi ↦ ht hi
  rcases x with _ | a
  · exact hsub t₂ Finset.subset_union_right (ht₂ hx)
  · exact hsub t₁ Finset.subset_union_left (ht₁ a hx)

instance : NoetherianSpace OmegaOneTailSpace := noetherianSpace_iff_isCompact.mpr isCompact

/-- The ordinals at least `a`. -/
def tail (a : OmegaOne) : Set OmegaOneTailSpace := {x | ∃ b, a ≤ b ∧ x = pt b}

theorem isOpen_tail (a : OmegaOne) : IsOpen (tail a) := by
  refine ⟨fun b c hbc ⟨d, had, hd⟩ ↦ ⟨c, ?_, rfl⟩, fun ⟨b, _, hb⟩ ↦ absurd hb (by simp)⟩
  cases hd
  exact had.trans hbc

/-- Every path starting at `p` stays at `p`. -/
theorem eq_p_of_continuous (γ : C(unitInterval, OmegaOneTailSpace)) (h0 : γ 0 = p)
    (t : unitInterval) :
    γ t = p := by
  classical
  let A : Set OmegaOne := {a | ∃ s, γ s = pt a}
  have hA : A.Countable := by
    have key : ∀ a ∈ A, ∃ B ∈ countableBasis unitInterval,
        (∃ s ∈ B, γ s = pt a) ∧ B ⊆ γ ⁻¹' tail a := by
      rintro a ⟨s, hs⟩
      obtain ⟨B, hB, hsB, hBsub⟩ := (isBasis_countableBasis unitInterval).exists_subset_of_mem_open
        (show s ∈ γ ⁻¹' tail a from ⟨a, le_rfl, hs⟩) ((isOpen_tail a).preimage γ.continuous)
      exact ⟨B, hB, ⟨s, hsB, hs⟩, hBsub⟩
    choose! B hB hBa hBsub using key
    refine MapsTo.countable_of_injOn (fun a ha ↦ hB a ha) (fun a ha a' ha' heq ↦ ?_)
      (countable_countableBasis unitInterval)
    obtain ⟨s, hs, hsa⟩ := hBa a ha
    obtain ⟨s', hs', hsa'⟩ := hBa a' ha'
    obtain ⟨c, hc, hc'⟩ := hBsub a' ha' (heq ▸ hs)
    obtain ⟨c', hc2, hc2'⟩ := hBsub a ha (heq ▸ hs')
    rw [hsa] at hc'
    rw [hsa'] at hc2'
    cases hc'
    cases hc2'
    exact le_antisymm hc2 hc
  obtain ⟨b₀, hb₀⟩ := OmegaOne.bddAbove_of_countable hA
  obtain ⟨b, hb⟩ := exists_gt b₀
  let O : Set OmegaOneTailSpace := insert p (tail b)
  have hO : IsOpen O := by
    refine ⟨fun c d hcd hc ↦ ?_, fun _ ↦ ⟨b, Or.inr ⟨b, le_rfl, rfl⟩⟩⟩
    rcases hc with hc | hc
    · exact absurd hc (by simp)
    · exact Or.inr ((isOpen_tail b).1 c d hcd hc)
  have hpre : γ ⁻¹' {p} = γ ⁻¹' O := by
    ext s
    simp only [mem_preimage, mem_singleton_iff]
    refine ⟨fun h ↦ Or.inl h, fun h ↦ ?_⟩
    rcases h with h | ⟨c, hc, hsc⟩
    · exact h
    · exact absurd (hb₀ ⟨s, hsc⟩) (not_le.mpr (hb.trans_le hc))
  have hclosed : IsClosed ({p} : Set OmegaOneTailSpace) := by
    refine ⟨⟨fun a b _ _ ↦ by simp, fun h ↦ absurd h (by simp)⟩⟩
  have hclopen : IsClopen (γ ⁻¹' {p}) :=
    ⟨hclosed.preimage γ.continuous, hpre ▸ hO.preimage γ.continuous⟩
  have := hclopen.eq_univ ⟨0, h0⟩
  exact (this ▸ mem_univ t : t ∈ γ ⁻¹' {p})

theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace OmegaOneTailSpace := by
  intro h
  obtain ⟨V, ⟨hV, hVpc⟩, -⟩ := (path_connected_basis p).mem_iff.mp univ_mem
  obtain ⟨O, hOV, hO, hpO⟩ := mem_nhds_iff.mp hV
  obtain ⟨a, ha⟩ := hO.2 hpO
  obtain ⟨γ⟩ := (hVpc.joinedIn p (mem_of_mem_nhds hV) (pt a) (hOV ha)).joined
  have := eq_p_of_continuous γ.toContinuousMap γ.source 1
  rw [Path.coe_toContinuousMap, γ.target] at this
  cases this

end OmegaOneTailSpace

end TopologyByExample

end
end _Consolidated_002
