/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ForkTools
public import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.OrderMore
import TopologyByExample.Theorems.Disconnectedness

/-!
# A contractible space with a nondiscrete open subspace of tips

For each point of a Fortissimo space, adjoin a point to which both the corresponding
tip and a single common centre specialise. The two copies carry the Fortissimo
topology, allowing the contraction to move all tips to their corresponding edges
continuously.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A star with a Fortissimo space of tips and one edge for each tip. -/
inductive ForkTips
  /-- The centre of the star. -/
  | centre
  /-- A tip of the star. -/
  | tip (t : Fortissimo ℝ)
  /-- An edge from the centre to a tip. -/
  | edge (t : Fortissimo ℝ)

namespace ForkTips

instance : TopologicalSpace ForkTips where
  IsOpen U := IsOpen (tip ⁻¹' U) ∧ IsOpen (edge ⁻¹' U) ∧
    ∀ t, edge t ∈ U → centre ∈ U ∧ tip t ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ ⟨trivial, trivial⟩⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, h.2.1.inter k.2.1, fun t ht ↦
    ⟨⟨(h.2.2 t ht.1).1, (k.2.2 t ht.2).1⟩, ⟨(h.2.2 t ht.1).2, (k.2.2 t ht.2).2⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1
    rintro t ⟨U, hU, ht⟩
    obtain ⟨hc, hv⟩ := (hS U hU).2.2 t ht
    exact ⟨⟨U, hU, hc⟩, ⟨U, hU, hv⟩⟩

/-- An open set has open traces and must contain both endpoints of each edge it meets. -/
theorem isOpen_iff {U : Set ForkTips} :
    IsOpen U ↔ IsOpen (tip ⁻¹' U) ∧ IsOpen (edge ⁻¹' U) ∧
      ∀ t, edge t ∈ U → centre ∈ U ∧ tip t ∈ U := Iff.rfl

instance : PSpace ForkTips where
  isOpen_of_isGδ U hU := by
    have : PSpace (Fortissimo ℝ) := Fortissimo.p_space
    obtain ⟨V, hV, rfl⟩ := hU.eq_iInter_nat
    refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
    · rw [preimage_iInter]
      exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_iff.mp (hV n)).1
    · rw [preimage_iInter]
      exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_iff.mp (hV n)).2.1
    intro t ht
    have hn (n : ℕ) := (isOpen_iff.mp (hV n)).2.2 t (mem_iInter.mp ht n)
    exact ⟨mem_iInter.mpr fun n ↦ (hn n).1, mem_iInter.mpr fun n ↦ (hn n).2⟩

/-- The original Fortissimo space embeds openly as the tips of the star. -/
theorem isOpenEmbedding_tip : IsOpenEmbedding tip := by
  have hi : Function.Injective tip := fun _ _ ↦ tip.inj
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1, hi, fun U hU ↦
      isOpen_iff.mpr ⟨?_, ?_, ?_⟩⟩
  · rwa [preimage_image_eq _ hi]
  · simp [preimage]
  rintro _ ⟨_, _, h⟩
  cases h

/-- An uncountable family of isolated tips violates the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set ForkTips), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  apply not_countableChainCondition_of_isOpenEmbedding isOpenEmbedding_tip
  exact not_ccc_of_disjoint_opens (fun t : ℝ ↦ {(t : Fortissimo ℝ)})
    Fortissimo.isOpen_singleton_some (fun _ ↦ singleton_nonempty _)
    (fun _ _ h ↦ disjoint_singleton.mpr fun e ↦ h (Fortissimo.some_injective e))

/-- Local connectedness would make the tips discrete. -/
theorem not_locallyConnected : ¬ LocallyConnectedSpace ForkTips := by
  intro h
  have := isOpenEmbedding_tip.locallyConnectedSpace
  have : AlmostDiscreteSpace (Fortissimo ℝ) := Fortissimo.almostDiscreteSpace
  have := discreteTopology_of_locallyConnectedSpace (X := Fortissimo ℝ)
  exact Fortissimo.not_isOpen_singleton_point (X := ℝ) (isOpen_discrete _)

/-- The space is not locally path connected. -/
theorem not_locallyPathConnected : ¬ LocallyPathConnectedSpace ForkTips :=
  fun _ ↦ not_locallyConnected inferInstance

private theorem centre_edge (t : Fortissimo ℝ) : centre ⤳ edge t :=
  specializes_iff_forall_open.mpr fun _ h ht ↦ ((isOpen_iff.mp h).2.2 t ht).1

private theorem tip_edge (t : Fortissimo ℝ) : tip t ⤳ edge t :=
  specializes_iff_forall_open.mpr fun _ h ht ↦ ((isOpen_iff.mp h).2.2 t ht).2

private theorem from_edge {t : Fortissimo ℝ} {y : ForkTips} (h : edge t ⤳ y) : y = edge t := by
  have hc : IsClosed ({edge t} : Set ForkTips) := by
    rw [← isOpen_compl_iff, isOpen_iff]
    suffices IsOpen {x | x ≠ t} by simpa [preimage] using this
    exact isClosed_singleton.isOpen_compl
  exact h.mem_closed hc rfl

private theorem from_tip {t : Fortissimo ℝ} {y : ForkTips} (h : tip t ⤳ y) :
    y = tip t ∨ y = edge t := by
  have hc : IsClosed ({tip t, edge t} : Set ForkTips) := by
    rw [← isOpen_compl_iff, isOpen_iff]
    suffices IsOpen {x | x ≠ t} by simpa [preimage] using this
    exact isClosed_singleton.isOpen_compl
  exact h.mem_closed hc (mem_insert _ _)

private theorem to_tip {t : Fortissimo ℝ} {y : ForkTips} (h : y ⤳ tip t) : y = tip t := by
  obtain ⟨s, rfl⟩ := h.mem_open isOpenEmbedding_tip.isOpen_range (mem_range_self t)
  rcases from_tip h with he | he
  · exact he.symm
  · cases he

instance : AnticompactSpace ForkTips := by
  apply anticompactSpace_of_finite_specializations
  rintro (_ | t | t)
  · refine (finite_singleton centre).subset fun y (h : y ⤳ centre) ↦ ?_
    cases y with
    | centre => rfl
    | tip s => simpa using from_tip h
    | edge s => simpa using from_edge h
  · exact (finite_singleton (tip t)).subset fun _ h ↦ to_tip h
  · refine (((finite_singleton (edge t)).insert (tip t)).insert centre).subset ?_
    rintro (_ | s | s) h
    · exact mem_insert _ _
    · rcases from_tip h with he | he
      · cases he
      · cases he
        simp
    · cases from_edge h
      simp

instance : FixedPointProperty ForkTips where
  out f hf := by
    cases hc : f centre with
    | centre => exact ⟨centre, hc⟩
    | tip t =>
      have he := (centre_edge t).map hf
      rw [hc] at he
      rcases from_tip he with he | he
      · have ht := (tip_edge t).map hf
        rw [he] at ht
        exact ⟨tip t, to_tip ht⟩
      · exact ⟨edge t, he⟩
    | edge t =>
      have he := (centre_edge t).map hf
      rw [hc] at he
      exact ⟨edge t, from_edge he⟩

private def retract : ForkTips → ForkTips
  | centre => centre
  | tip t | edge t => edge t

instance : ContractibleSpace ForkTips := by
  refine contractibleSpace_of_common_specialization centre retract ?_ ?_ ?_
  · refine continuous_def.mpr fun U hU ↦ ?_
    obtain ⟨_, he, hc⟩ := isOpen_iff.mp hU
    exact isOpen_iff.mpr ⟨he, he, fun t ht ↦ ⟨(hc t ht).1, ht⟩⟩
  · rintro (_ | t | t)
    · exact specializes_rfl
    · exact tip_edge t
    · exact specializes_rfl
  · rintro (_ | t | t)
    · exact specializes_rfl
    · exact centre_edge t
    · exact centre_edge t

end ForkTips

end TopologyByExample
