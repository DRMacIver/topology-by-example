/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.GridProperties

/-!
# A dispersion point attached to an open set

Add a point to a totally disconnected space, giving it a least open
neighbourhood by adjoining a prescribed open set E. The new space is
connected when E meets every nonempty clopen set of the old space. It
retains local compactness, since the least neighbourhood is compact.
If a continuous real function is unbounded above and stays below one on E,
then its maximum with one extends continuously to the new point, so the
extension is not pseudocompact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

namespace DispersionExtension

variable {A : Type*}

/-- Adjoin a point whose least open neighbourhood contains precisely the old points of E. -/
inductive Space (E : Set A)
  /-- The extra point. -/
  | tip
  /-- An original point. -/
  | point (a : A)

open Space

variable [TopologicalSpace A] {E : Set A}

instance : TopologicalSpace (Space E) where
  IsOpen U := IsOpen (point ⁻¹' U) ∧ (tip ∈ U → E ⊆ point ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ subset_univ _⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1,
    fun h ↦ subset_inter (hu.2 h.1) (hv.2 h.2)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rintro ⟨U, hu, ht⟩
      exact ((h U hu).2 ht).trans (preimage_mono (subset_sUnion_of_mem hu))

/-- The original space embeds as an open subspace. -/
theorem embedding : IsOpenEmbedding (point : A → Space E) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ h ↦ point.inj h) fun U hu ↦ ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (fun _ _ h ↦ point.inj h)]
  · rintro ⟨a, _, h⟩
    cases h

/-- Local compactness is preserved when E is open. -/
theorem locallyCompact [LocallyCompactSpace A] (he : IsOpen E) :
    LocallyCompactSpace (Space E) := by
  refine ⟨fun x U hU ↦ ?_⟩
  cases x with
  | point a =>
    obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds (embedding.continuous.continuousAt hU)
    exact ⟨point '' K, embedding.isOpenMap.image_mem_nhds hk, image_subset_iff.mpr hs,
      hc.image embedding.continuous⟩
  | tip =>
    let V : Set (Space E) := insert tip (point '' E)
    have hv : IsOpen V := by
      have h : point ⁻¹' V = E := by ext a; simp [V]
      exact ⟨by rw [h]; exact he, fun _ ↦ h.symm.subset⟩
    have hs {W : Set (Space E)} (hw : IsOpen W) (ht : tip ∈ W) : V ⊆ W := by
      rintro _ (rfl | ⟨a, ha, rfl⟩)
      · exact ht
      · exact hw.2 ht ha
    obtain ⟨W, hw, ho, ht⟩ := mem_nhds_iff.mp hU
    refine ⟨V, hv.mem_nhds (mem_insert _ _), (hs ho ht).trans hw, ?_⟩
    refine isCompact_of_finite_subcover fun S ho hc ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert _ _))
    exact ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr
      ⟨i, Finset.mem_singleton_self i, hs (ho i) hi hy⟩⟩

/-- An unbounded continuous function below one on E witnesses nonpseudocompactness. -/
theorem not_pseudocompact {g : A → ℝ} (hg : Continuous g)
    (hu : ¬ BddAbove (range g)) (he : ∀ a ∈ E, g a < 1) :
    ¬ PseudocompactSpace (Space E) := by
  let f : Space E → ℝ
    | tip => 1
    | point a => max (g a) 1
  have hf : Continuous f := by
    refine continuous_def.mpr fun V hv ↦
      ⟨hv.preimage (hg.max continuous_const), fun ht a ha ↦ ?_⟩
    change max (g a) 1 ∈ V
    rw [max_eq_right (he a ha).le]
    exact ht
  intro h
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  apply hu
  refine ⟨b, ?_⟩
  rintro _ ⟨a, rfl⟩
  exact (le_max_left _ (1 : ℝ)).trans (hb (mem_range_self (point a)))

/-- If every nonempty clopen subset meets E, the extra point is a dispersion point. -/
theorem hasDispersionPoint [TotallyDisconnectedSpace A]
    (h : ∀ S : Set A, IsClopen S → S.Nonempty → (S ∩ E).Nonempty) :
    HasDispersionPoint (Space E) := by
  have hem {U : Set (Space E)} (hu : IsClopen U) (ht : tip ∉ U) : U = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro (_ | a) ha
    · exact ht ha
    · obtain ⟨x, hx, he⟩ := h _ (hu.preimage embedding.continuous) ⟨a, ha⟩
      exact hu.compl.2.2 ht he hx
  have : PreconnectedSpace (Space E) := by
    refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
    by_cases ht : tip ∈ U
    · exact Or.inr (eq_univ_of_forall fun x ↦ by_contra fun hx ↦
        eq_empty_iff_forall_notMem.mp (hem hu.compl (not_not.mpr ht)) x hx)
    · exact Or.inl (hem hu ht)
  have he : ({tip}ᶜ : Set (Space E)) = range point := by
    ext y
    cases y <;> simp
  exact ⟨⟨tip, he.symm ▸ embedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance⟩⟩

end DispersionExtension

end TopologyByExample
