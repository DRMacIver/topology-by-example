/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Cover
public import TopologyByExample.Theorems.DiamondCovers.CardinalArithmetic

/-!
# Small open refinements in submetacompact spaces

The diagonal argument bounds every discrete family of nonempty closed
sets by ℵ₁. Induction on the order of a refinement transfers this bound
to an open cover. The same argument works for any infinite bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

open DiamondMetaLindelof

/-- An infinite bound on discrete closed families bounds open refinements. -/
theorem refinement_of_bound [SubmetacompactSpace X] {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ)
    (bound : ∀ {I : Type u} {C : I → Set X}, (∀ i, IsClosed (C i)) →
      (∀ i, (C i).Nonempty) → DiamondMetaLindelof.IsDiscreteFamily C → #I ≤ κ)
    {A : Set (Set X)} (ha : ∀ a ∈ A, IsOpen a) (hu : ⋃₀ A = Set.univ) :
    ∃ B, OpenRefinement A B ∧ #B ≤ κ := by
  refine refinement_of_expansions (P := fun B ↦ #B ≤ κ) (by simp) ?_ ?_ ?_ ha hu
  · intro B D hb hd
    exact (mk_union_le _ _).trans (add_le_of_le hk hb hd)
  · intro B hb
    have h := mk_iUnion_le_lift B
    simp only [lift_uzero, mk_nat, lift_aleph0] at h
    exact h.trans (mul_le_of_le hk hk (ciSup_le' hb))
  · intro I C G hc hn hC ho hG
    exact ⟨G, fun i ↦ ⟨ho i, hG i, Subset.rfl⟩, mk_range_le.trans (bound hc hn hC)⟩

/-- Under diamond a dense sequence of length ω₁ gives the needed cardinal bound. -/
theorem small_refinement [CountablyParacompactSpace X] [SubmetacompactSpace X]
    (h : DiamondForStationarySystems) {d : Stage → X} (hd : DenseRange d)
    {A : Set (Set X)} (ha : ∀ a ∈ A, IsOpen a) (hu : ⋃₀ A = Set.univ) :
    ∃ B, OpenRefinement A B ∧ #B ≤ ℵ₁ := by
  refine refinement_of_bound aleph0_lt_aleph_one.le ?_ ha hu
  intro I C hc hn hC
  have h₂ := (gch h _ aleph0_lt_aleph_one.le).le
  obtain ⟨e⟩ := nonempty_embedding_stage h₂ hd hc hn hC
  have he := lift_mk_le'.mpr (show Nonempty (I ↪ Stage) from ⟨e⟩)
  simpa [stages] using he

/-- Regroup a sequence of refinements by a containing member of the original
cover. At each point the regrouped family has countable order at some level. -/
theorem regroup [hm : SubmetacompactSpace X] {v : Stage → Set X}
    (ho : ∀ i, IsOpen (v i)) (hc : ∀ x, ∃ i, x ∈ v i) :
    ∃ U : ℕ → Stage → Set X, (∀ n i, IsOpen (U n i)) ∧ (∀ n i, U n i ⊆ v i) ∧
      (∀ n x, ∃ i, x ∈ U n i) ∧ ∀ x, ∃ n, {i | x ∈ U n i}.Countable := by
  have h : ⋃₀ range v = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := hc x
    exact ⟨v i, mem_range_self _, hi⟩
  obtain ⟨V, hV, hp⟩ := hm.refineCover (range v) (by rintro _ ⟨i, rfl⟩; exact ho i) h
  have : Infinite Stage := aleph0_le_mk_iff.mp (stages.symm ▸ aleph0_lt_aleph_one.le)
  have chooseIndex (n : ℕ) (W : Set X) : ∃ i, W ∈ V n → W ⊆ v i := by
    by_cases hW : W ∈ V n
    · obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hV n).refines W hW
      exact ⟨i, fun _ ↦ hi⟩
    exact ⟨Classical.arbitrary _, fun hw ↦ (hW hw).elim⟩
  choose r hr using chooseIndex
  let U (n : ℕ) (i : Stage) := ⋃ W ∈ {W ∈ V n | r n W = i}, W
  refine ⟨U, fun n _ ↦ isOpen_biUnion fun W hw ↦ (hV n).isOpen W hw.1,
    fun n i ↦ iUnion₂_subset fun W hw ↦ ?_, fun n x ↦ ?_, fun x ↦ ?_⟩
  · exact hw.2 ▸ hr n W hw.1
  · obtain ⟨W, hw, hx⟩ := Refinements.member (hV n).cover x
    exact ⟨r n W, mem_iUnion₂.mpr ⟨W, ⟨hw, rfl⟩, hx⟩⟩
  · obtain ⟨n, hn⟩ := hp x
    refine ⟨n, (hn.countable.image (r n)).mono fun i hi ↦ ?_⟩
    obtain ⟨W, hw, hx⟩ := mem_iUnion₂.mp hi
    exact ⟨W, ⟨hw.1, hx⟩, hw.2⟩

end TopologyByExample.DiamondCovers
