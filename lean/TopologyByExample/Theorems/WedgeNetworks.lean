/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WedgeOfCopiesTransfers
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.NetworkPairs
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Networks and exact cardinalities of wedges of copies

To keep each layer locally finite at the vertex, restrict to closed
sets in the complement of the base point. When the base point is Gδ,
a countable collection of these restrictions suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.WedgeOfCopies

open Copies

universe u

variable {X L : Type u} [TopologicalSpace X] [Nontrivial X] [Nonempty L]

/-- A wedge has a given infinite cardinality exactly when it is the larger of
the cardinalities of the factors. -/
theorem mk_eq_iff {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) :
    #(WedgeOfCopies X L) = κ ↔ #X ≤ κ ∧ #L ≤ κ ∧ (#X = κ ∨ #L = κ) := by
  constructor
  · intro h
    obtain ⟨hx, hy⟩ := (mk_le_iff hk).mp h.le
    refine ⟨hx, hy, or_iff_not_imp_left.mpr fun h₁ ↦ ?_⟩
    by_contra h₂
    exact h.not_lt ((mk_le_prod X L).trans_lt
      (mul_lt_of_lt hk (hx.lt_of_ne h₁) (hy.lt_of_ne h₂)))
  rintro ⟨hx, hy, h⟩
  exact ((mk_le_iff hk).mpr ⟨hx, hy⟩).antisymm
    (h.elim (fun e ↦ e ▸ mk_le_of_nontrivial.1) fun e ↦ e ▸ mk_le_of_nontrivial.2)

section Networks

variable {Y M : Type*} [TopologicalSpace Y] [TopologicalSpace M] [Nontrivial Y] [Nonempty M]

/-- The network restricts to a copy and a nonvertex fibre. -/
theorem sigmaLocallyFiniteNetwork_factors (ht : T1Space Y)
    (h : SigmaLocallyFiniteNetwork (WedgeOfCopies Y M)) :
    SigmaLocallyFiniteNetwork Y ∧ SigmaLocallyFiniteNetwork M := by
  unfold WedgeOfCopies at h
  rw [base_eq] at h
  obtain ⟨y, hy⟩ := exists_ne (basePoint Y)
  have hc := isEmbedding_slice (x₀ := basePoint Y) (Classical.arbitrary M)
  have hf := isClosedEmbedding_fibre (L := M) hy
  exact ⟨SigmaLocallyFiniteNetwork.of_isInducing hc.isInducing,
    SigmaLocallyFiniteNetwork.of_isInducing hf.isEmbedding.isInducing⟩

/-- The D-space property passes to closed copies and nonvertex fibres. -/
theorem dSpace_factors (ht : T1Space Y) (hu : T1Space M)
    (h : VanDouwenDSpace (WedgeOfCopies Y M)) : VanDouwenDSpace Y ∧ VanDouwenDSpace M := by
  unfold WedgeOfCopies at h
  rw [base_eq] at h
  obtain ⟨y, hy⟩ := exists_ne (basePoint Y)
  exact ⟨h.of_closedEmbedding (isClosedEmbedding_slice (Classical.arbitrary M)),
    h.of_closedEmbedding (isClosedEmbedding_fibre hy)⟩

omit [Nonempty M] in
/-- The images of layers restricted to the complement of a tube are locally finite. -/
theorem sigmaLocallyFiniteNetwork (hg : ∀ y : Y, IsGδ ({y} : Set Y))
    (h : SigmaLocallyFiniteNetwork Y) (k : SigmaLocallyFiniteNetwork M) :
    SigmaLocallyFiniteNetwork (WedgeOfCopies Y M) := by
  unfold WedgeOfCopies
  rw [base_eq]
  have := t1Space_of_gdeltaPoints hg
  let a := basePoint Y
  have : SigmaLocallyFiniteNetwork (Y × M) := NetworkPairs.prod
  have : SigmaLocallyFiniteNetwork (Off a M) :=
    SigmaLocallyFiniteNetwork.of_isInducing IsEmbedding.subtypeVal.isInducing
  obtain ⟨B, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := Off a M)
  obtain ⟨V, hv, he⟩ := (hg a).eq_iInter_nat
  let D (m : ℕ) := {p : Off a M | p.val.1 ∉ V m}
  let P : Set (Copies {a} M) := proj a ⁻¹' {a}
  let C (n : ℕ) := insert P ((fun b ↦ of '' (b ∩ D n.unpair.2)) '' B n.unpair.1)
  refine ⟨C, ?_, ?_⟩
  · intro z U ho hz
    rcases vertex_or z with hz' | ⟨p, rfl⟩
    · exact ⟨P, mem_iUnion.mpr ⟨0, .inl rfl⟩, hz', fun w hw ↦ eq_of_proj hz' hw ▸ hz⟩
    obtain ⟨b, hb, hp, hs⟩ := hn p _ (ho.preimage isOpenEmbedding_of.continuous) hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    obtain ⟨m, hm⟩ := not_forall.mp (show ¬∀ m, p.val.1 ∈ V m from fun e ↦
      p.property (show p.val.1 ∈ ({a} : Set Y) by rw [he]; exact mem_iInter.mpr e))
    refine ⟨of '' (b ∩ D m), mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩,
      mem_image_of_mem _ ⟨hp, hm⟩, image_subset_iff.mpr (inter_subset_left.trans hs)⟩
    unfold C
    rw [Nat.unpair_pair]
    exact .inr ⟨b, hn, rfl⟩
  intro n
  refine locallyFinite_subtype_iff.mpr fun z ↦ ?_
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · have ht : IsOpen (proj a ⁻¹' V n.unpair.2 : Set (Copies {a} M)) :=
      (hv _).preimage continuous_proj
    have hz' : proj a z ∈ V n.unpair.2 := by
      rw [hz]
      exact mem_iInter.mp (he ▸ mem_singleton a) _
    refine ⟨_, ht.mem_nhds hz', (finite_singleton P).subset ?_⟩
    rintro s ⟨rfl | ⟨b, hb, rfl⟩, w, hw, hw'⟩
    · rfl
    obtain ⟨q, hq, rfl⟩ := hw
    exact absurd hw' hq.2
  obtain ⟨W, hW, hWf⟩ := locallyFinite_subtype_iff.mp (hf n.unpair.1) p
  refine ⟨_, isOpenEmbedding_of.image_mem_nhds.mpr hW,
    ((hWf.image fun b ↦ of '' (b ∩ D n.unpair.2)).insert P).subset ?_⟩
  rintro s ⟨rfl | ⟨b, hb, rfl⟩, w, hw, hw'⟩
  · exact .inl rfl
  obtain ⟨q, hq, rfl⟩ := hw
  exact .inr ⟨b, ⟨hb, q, hq.1, of_injective.mem_set_image.mp hw'⟩, rfl⟩

end Networks

end TopologyByExample.WedgeOfCopies
