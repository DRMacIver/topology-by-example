/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Clusters
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Right-separated sequences satisfy the block condition

Take a cluster point of the cluster tuples of the individual blocks.
It misses every prescribed closed neighbourhood. Countable tightness
bounds the blocks needed to approximate it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Set CompactHausdorff

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [CountablyTightSpace X] {R : ZFSet.{0}} {n : ℕ}

/-- Countably many of the cluster tuples suffice to approximate a tail limit. -/
private theorem bounded_tuples (x : OmegaOne → X) (z : OmegaOne → Fin n → X)
    (ht : ∀ a j, z a j ∈ closure (x '' Ici a)) (b : OmegaOne → OmegaOne) :
    ∃ ξ, ∃ y ∈ closure (z '' {a | b a < ξ}), ∀ d j, y j ∈ closure (x '' Ioi d) := by
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun d ↦ closure (z '' Ioi d))
    (fun d e ↦ ⟨max d e, closure_mono (image_mono (Ioi_subset_Ioi (le_max_left _ _))),
      closure_mono (image_mono (Ioi_subset_Ioi (le_max_right _ _)))⟩)
    (fun d ↦ ((nonempty_Ioi (a := d)).image _).closure)
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  have : CountablyTightSpace (Fin n → X) := pi_fin_countablyTight_of_compact_t2 n
  have hc : y ∈ closure (range z) := closure_mono (image_subset_range _ _) (mem_iInter.mp hy ⊥)
  obtain ⟨C, hC, hcount, hcy⟩ := CountablyTightSpace.out _ _ hc
  choose! f hf using fun c (hc : c ∈ C) ↦ hC hc
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hcount.image (b ∘ f))
  obtain ⟨ξ, hξ⟩ := exists_gt δ
  refine ⟨ξ, y, closure_mono ?_ hcy, fun d j ↦ ?_⟩
  · exact fun c hc ↦ ⟨f c, (hδ (mem_image_of_mem _ hc)).trans_lt hξ, hf c hc⟩
  · refine closure_minimal ?_ isClosed_closure
      (image_closure_subset_closure_image (continuous_apply j)
        (mem_image_of_mem _ (mem_iInter.mp hy d)))
    rintro _ ⟨_, ⟨a, hda, rfl⟩, rfl⟩
    exact closure_mono (image_mono (Ici_subset_Ioi.mpr hda)) (ht a j)

/-- Shrinking the separating neighbourhoods gives a relation with the block property. -/
theorem blocks_of_right (x : OmegaOne → X) (U V : OmegaOne → Set X)
    (ho : ∀ i, IsOpen (U i)) (hs : ∀ i j, i < j → x j ∉ U i)
    (hc : ∀ i, closure (V i) ⊆ U i)
    (hr : ∀ i j, ZFSet.pair (idx i) (idx j) ∈ R → x i ∈ V j) :
    Blocks ambient R := by
  intro k hk C _ hC
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  have h (a : OmegaOne) : ∃ b : OmegaOne, ∃ D, ZFSet.pair (idx b) D ∈ C ∧
      Block ambient (zfNat m) (idx a) (idx b) D := by
    obtain ⟨β, hβ, D, -, hp, hd⟩ := hC _ (ords.mem a)
    obtain ⟨b, rfl⟩ := (ords.mem_iff _).mp hβ
    exact ⟨b, D, hp, hd⟩
  choose b D hpair hblock using h
  choose z ht hd using fun a ↦ cluster x (hblock a)
  obtain ⟨ξ, y, hy, htail⟩ := bounded_tuples x z ht b
  refine ⟨_, ords.mem ξ, fun F hF ↦ ?_⟩
  let S := ords.preim F
  have hS : S.Finite := finite_indices.mp (by
    rw [ords.subsetCode_preim ((mem_finSubsetsIn (mem_univ W)).mp hF).2.1]
    exact hF)
  let G := ⋂ i ∈ S, ⋂ j : Fin m, (fun v : Fin m → X ↦ v j) ⁻¹' (closure (V i))ᶜ
  have hg : IsOpen G := hS.isOpen_biInter fun i _ ↦ isOpen_iInter_of_finite fun j ↦
    isClosed_closure.isOpen_compl.preimage (continuous_apply j)
  have hgy : y ∈ G := by
    refine mem_iInter₂.mpr fun i _ ↦ mem_iInter.mpr fun j hh ↦ ?_
    exact closure_minimal (t := (U i)ᶜ) (image_subset_iff.mpr fun a ha ↦ hs i a ha)
      (ho i).isClosed_compl (htail i j) (hc i hh)
  obtain ⟨_, hg', a, ha, rfl⟩ := mem_closure_iff.mp hy G hg hgy
  refine ⟨_, lt_iff.mpr ha, D a, mem_univ _, hpair a, fun A hA ↦ ?_⟩
  obtain ⟨s, hsa, v, hv, hvs⟩ := hd a G hg hg' A hA
  refine ⟨s, hsa, fun i hi j hj _ hij ↦ ?_⟩
  obtain ⟨d, rfl, l, hl⟩ := hvs i hi
  obtain ⟨e, rfl⟩ := (ords.mem_iff _).mp (((mem_finSubsetsIn (mem_univ W)).mp hF).2.1 hj)
  have hh : v l ∉ closure (V e) := mem_iInter.mp (mem_iInter₂.mp hv e hj) l
  exact hh (hl.symm ▸ subset_closure (hr d e hij))

end TopologyByExample.Forcing.LabelCovers
