/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PSpaces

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
