/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle012
import all TopologyByExample.Spaces.LeafBundle012
public import TopologyByExample.Theorems.RadialMore

/-!
# Doubling along a subset with closed traces on compact Hausdorff images

Each copy tests closedness. An open gluing locus makes the copy maps open,
and a gluing locus with closed traces preserves weak Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.EvaluationGlue

variable {B : Type} (S : Set B)

instance [Nontrivial B] : Nontrivial (Double S) :=
  (show Surjective (Double.base (S := S)) from fun x ↦ ⟨copy S false x, rfl⟩).nontrivial

private theorem copy_trace (i j : Bool) (A : Set B) :
    copy S j ⁻¹' (copy S i '' A) = if j = i then A else A ∩ S := by
  ext x
  suffices h : copy S j x ∈ copy S i '' A ↔ x ∈ A ∧ (j = i ∨ x ∈ S) by
    rw [mem_preimage, h]
    split <;> simp_all only [true_or, and_true, false_or, mem_inter_iff]
  constructor
  · rintro ⟨y, hy, he⟩
    have h : y = x := congrArg Double.base he
    exact ⟨h ▸ hy, (copied S j i).mp ⟨y, he⟩⟩
  rintro ⟨hx, h⟩
  obtain ⟨y, he⟩ := (copied S j i).mpr h
  have h' : y = x := congrArg Double.base he
  exact ⟨y, h'.symm ▸ hx, he⟩

variable [TopologicalSpace B]

/-- Closed trace on every compact Hausdorff image suffices to preserve weak Hausdorffness. -/
theorem glued_weak_of_closed [WeakHausdorffSpace B]
    (hS : ∀ (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K]
      (g : K → B), Continuous g → IsClosed (range g ∩ S)) :
    WeakHausdorffSpace (Double S) := by
  constructor
  intro K _ _ _ f hf
  let g := Double.base ∘ f
  have hg : Continuous g := (base_cont S).comp hf
  apply (closed_iff S).mpr
  intro i
  have hc : IsClosed (copy S i '' range g) := by
    apply (closed_iff S).mpr
    intro j
    rw [copy_trace]
    split
    · exact WeakHausdorffSpace.isClosed_range hg
    exact hS K g hg
  have he : copy S i ⁻¹' range f = g '' (f ⁻¹' (copy S i '' range g)) := by
    ext x
    constructor
    · rintro ⟨k, hk⟩
      have h : g k = x := congrArg Double.base hk
      exact ⟨k, ⟨x, ⟨k, h⟩, hk.symm⟩, h⟩
    rintro ⟨k, ⟨y, _, hy⟩, rfl⟩
    have h : y = g k := congrArg Double.base hy
    exact ⟨k, hy.symm.trans (congrArg (copy S i) h)⟩
  rw [he]
  exact WeakHausdorffSpace.isClosedMap hg _ (hc.preimage hf)

/-- Gluing over an open set preserves countable tightness. -/
theorem tight [CountablyTightSpace B] (h : IsOpen S) : CountablyTightSpace (Double S) := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  let i := x.side
  have he : copy S i x.base = x := by
    refine Double.ext rfl ?_
    by_cases hs : x.base ∈ S
    · simpa only [copy, hs, ↓reduceIte, Bool.false_eq] using (x.common hs).symm
    simp only [copy, hs, ↓reduceIte, i]
  have ho : IsOpenMap (copy S i) := by
    intro U hu j
    rw [copy_trace]
    split
    · exact hu
    exact hu.inter h
  have hc : x.base ∈ closure (copy S i ⁻¹' A) :=
    ho.preimage_closure_subset_closure_preimage (show copy S i x.base ∈ closure A by rwa [he])
  obtain ⟨C, hs, hC, hy⟩ := CountablyTightSpace.out _ _ hc
  refine ⟨copy S i '' C, image_subset_iff.mpr hs, hC.image _, ?_⟩
  exact image_closure_subset_closure_image (copy_cont S i) ⟨x.base, hy, he⟩

/-- Pseudoradiality passes to a double with an arbitrary gluing locus. -/
theorem pseudo [RadialMore.Pseudo B] : RadialMore.Pseudo (Double S) := by
  refine ⟨fun A h ↦ (closed_iff S).mpr fun i ↦ ?_⟩
  exact RadialMore.Pseudo.out _ (h.preimage (copy_cont S i))

end TopologyByExample.EvaluationGlue
