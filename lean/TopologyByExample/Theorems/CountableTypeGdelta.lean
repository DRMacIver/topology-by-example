/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.CompleteProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable type in Gδ subspaces

A compact set of countable character around a compact target can be
shrunk inside a prescribed Gδ containing that target. In a regular
Hausdorff ambient space this proves heredity to Gδ subspaces, and
applies in particular to Čech-complete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CountableTypeSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Shrink a compact witness inside a Gδ subspace, retaining a compact target. -/
theorem restrict_to_gδ [RegularSpace Y] [T2Space Y] {e : X → Y} (he : IsEmbedding e)
    (hg : IsGδ (range e)) {K : Set X} (hk : IsCompact K) {L : Set Y}
    (hs : e '' K ⊆ L) (hl : IsCompact L) (hb : (𝓝ˢ L).IsCountablyGenerated) :
    ∃ M : Set X, K ⊆ M ∧ IsCompact M ∧ (𝓝ˢ M).IsCountablyGenerated := by
  obtain ⟨G, ho, hge⟩ := isGδ_iff_eq_iInter_nat.mp hg
  obtain ⟨B, hbo, hbase⟩ := (hasBasis_nhdsSet L).exists_antitone_subbasis
  have hkg (n : ℕ) : e '' K ⊆ G n := by
    have h : e '' K ⊆ ⋂ i, G i := hge ▸ image_subset_range _ _
    exact h.trans (iInter_subset G n)
  let P := {V : Set Y // IsOpen V ∧ e '' K ⊆ V}
  have step (n : ℕ) (V : P) : ∃ W : P, closure W.val ⊆ V.val ∩ G n ∩ B n := by
    have hu := (V.property.1.inter (ho n)).inter (hbo n).1
    obtain ⟨W, hw, hsub, hwc⟩ := (hk.image he.continuous).exists_isOpen_closure_subset
      (hu.mem_nhdsSet.mpr (subset_inter (subset_inter V.property.2 (hkg n)) (hs.trans (hbo n).2)))
    exact ⟨⟨W, hw, hsub⟩, hwc⟩
  choose f hf using step
  let V (n : ℕ) : P := Nat.rec ⟨univ, isOpen_univ, subset_univ _⟩ f n
  let F (n : ℕ) := closure (V n).val
  have hstep (n : ℕ) : F (n + 1) ⊆ (V n).val ∩ G n ∩ B n := hf n (V n)
  have hanti : Antitone F := antitone_nat_of_succ_le fun n ↦
    ((hstep n).trans (inter_subset_left.trans inter_subset_left)).trans subset_closure
  let C := ⋂ n, F n
  have hcg (n : ℕ) : C ⊆ (V n).val ∩ G n ∩ B n := (iInter_subset F (n + 1)).trans (hstep n)
  have hcr : C ⊆ range e := by
    rw [hge]
    exact subset_iInter fun n ↦ (hcg n).trans (inter_subset_left.trans inter_subset_right)
  have hcl : C ⊆ L := by
    intro z hz
    by_contra hn
    have hu := isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr
      (show L ⊆ ({z} : Set Y)ᶜ from fun y hy h ↦ hn ((show y = z from h) ▸ hy))
    obtain ⟨n, -, hB⟩ := hbase.toHasBasis.mem_iff.mp hu
    exact hB (hcg n hz).2 rfl
  have hC : IsCompact C := hl.of_isClosed_subset (isClosed_iInter fun _ ↦ isClosed_closure) hcl
  have hb' : (𝓝ˢ (e ⁻¹' C)).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ e ⁻¹' (V n).val) := by
    refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
    · obtain ⟨A, ha, hca, hau⟩ := mem_nhdsSet_iff_exists.mp hu
      obtain ⟨O, hO, rfl⟩ := he.isInducing.isOpen_iff.mp ha
      have hco : C ⊆ O := by
        intro z hz
        obtain ⟨w, rfl⟩ := hcr hz
        exact hca (show w ∈ e ⁻¹' C from hz)
      let R (n : ℕ) := F n ∩ Oᶜ
      have hrc (n : ℕ) : IsClosed (R n) := isClosed_closure.inter hO.isClosed_compl
      have hd : Disjoint L (⋂ n, R n) := by
        refine disjoint_left.mpr fun z _ hz ↦ ?_
        exact (mem_iInter.mp hz 0).2 (hco (mem_iInter.mpr fun n ↦ (mem_iInter.mp hz n).1))
      have hra : Antitone R := fun i j hij ↦ inter_subset_inter_left _ (hanti hij)
      obtain ⟨n, hn⟩ := hl.elim_directed_family_closed R hrc hd hra.directed_ge
      obtain ⟨m, -, hm⟩ := hbase.toHasBasis.mem_iff.mp
        ((hrc n).isOpen_compl.mem_nhdsSet.mpr (disjoint_left.mp hn))
      refine ⟨max n (m + 1), trivial, fun z hz ↦ hau ?_⟩
      have hz' : e z ∈ F (max n (m + 1)) := subset_closure hz
      have hez := hstep m (hanti (le_max_right n _) hz')
      by_contra hno
      exact hm hez.2 ⟨hanti (le_max_left _ _) hz', hno⟩
    · rintro ⟨n, -, hs⟩
      refine mem_of_superset (((V n).property.1.preimage he.continuous).mem_nhdsSet.mpr ?_) hs
      exact preimage_mono ((hcg n).trans (inter_subset_left.trans inter_subset_left))
  exact ⟨_, image_subset_iff.mp (subset_iInter fun n ↦
      (V n).property.2.trans subset_closure),
    he.isInducing.isCompact_preimage' hC hcr, hb'.isCountablyGenerated⟩

/-- In regular Hausdorff spaces countable type passes to Gδ subspaces. -/
theorem gδ [RegularSpace Y] [T2Space Y] (h : CountableTypeSpace Y) {e : X → Y}
    (he : IsEmbedding e) (hg : IsGδ (range e)) : CountableTypeSpace X := by
  intro K hk
  obtain ⟨L, hs, hl, hb⟩ := h _ (hk.image he.continuous)
  exact restrict_to_gδ he hg hk hs hl hb

/-- Čech-complete spaces are of countable type. -/
theorem of_cechComplete [h : CechCompleteSpace X] : CountableTypeSpace X := by
  have := h.t35
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  exact of_compact.gδ he.isEmbedding (CechCompleteSpace.isGδ_range he)

end TopologyByExample.CountableTypeSpace
