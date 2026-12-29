/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFlatDisjunction
import Mathlib.Topology.MetricSpace.Thickening
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating two finite unions by small ambient motions

Keeping the two ambient coordinates as parameters makes separation
stable under the earlier perturbations of a finite construction.
Each new perturbation preserves a positive gap already obtained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance

variable {X : Type} [MetricSpace X] {A B C : Set X}

/-- Arbitrarily small separation in every pair of ambient coordinates. -/
def SeparablePair (A B : Set X) : Prop :=
  ∀ (e f : X ≃ₜ X), ∀ {O : Set X}, IsOpen O → e '' A ∩ f '' B ⊆ O →
    ∀ {ε : ℝ}, 0 < ε → ∃ H ∈ Isotopy.supportedIn O,
      (∀ t x, dist (H.map t x) x < ε) ∧ Disjoint (H.map 1 '' (e '' A)) (f '' B)

theorem SeparablePair.empty : SeparablePair (∅ : Set X) B := by
  intro e f O ho hs ε hε
  exact ⟨.refl X, Isotopy.refl_mem_supportedIn O, fun _ x ↦ (dist_self x).trans_lt hε,
    by simp⟩

theorem SeparablePair.symm (h : SeparablePair A B) : SeparablePair B A := by
  intro e f O ho hs ε hε
  obtain ⟨H,hH,hd,ha⟩ := h f e ho (by rwa [inter_comm]) hε
  refine ⟨H.inverse,Isotopy.inverse_mem_supportedIn hH, fun t x ↦ ?_,disjoint_left.mpr ?_⟩
  · have ht := hd t ((H.map t).symm x)
    rwa [Homeomorph.apply_symm_apply, dist_comm] at ht
  rintro _ ⟨y,hy,rfl⟩ hz
  exact disjoint_left.mp ha ⟨_,hz,(H.map 1).apply_symm_apply y⟩ hy

theorem SeparablePair.union (h : SeparablePair A C) (h' : SeparablePair B C)
    (ha : IsCompact A) (hc : IsCompact C) : SeparablePair (A ∪ B) C := by
  intro e f O ho hs ε hε
  rw [image_union] at hs ⊢
  obtain ⟨H,hH,hd,hsep⟩ := h e f ho
    (fun _ hx ↦ hs ⟨Or.inl hx.1,hx.2⟩) (half_pos hε)
  have ha' := (ha.image e.continuous).image (H.map 1).continuous
  obtain ⟨δ,hδ,hgap⟩ := ha'.exists_cthickening_subset_open
    (hc.image f.continuous).isClosed.isOpen_compl (disjoint_left.mp hsep)
  have hs' : (e.trans (H.map 1)) '' B ∩ f '' C ⊆ O := by
    rintro _ ⟨⟨x,hx,rfl⟩,hy⟩
    by_contra hn
    have he : H.map 1 (e x) = e x := (H.map 1).injective (hH 1 _ hn)
    exact hn (hs ⟨Or.inr ⟨_,hx,he.symm⟩,hy⟩)
  obtain ⟨G,hG,hgd,hg⟩ := h' (e.trans (H.map 1)) f ho hs' (lt_min hδ (half_pos hε))
  refine ⟨H.trans G,Isotopy.trans_mem_supportedIn hH hG,fun t x ↦ ?_,disjoint_left.mpr ?_⟩
  · exact (dist_triangle _ (H.map t x) _).trans_lt
      ((add_lt_add (lt_min_iff.mp (hgd t _)).2 (hd t x)).trans_eq (add_halves ε))
  rintro _ ⟨y,hy,rfl⟩ hz
  rcases hy with h | ⟨x,hx,rfl⟩
  · exact hgap (mem_cthickening_of_dist_le _ _ _ _ (mem_image_of_mem _ h)
      (lt_min_iff.mp (hgd 1 (H.map 1 y))).1.le) hz
  exact disjoint_left.mp hg ⟨_,⟨_,hx,rfl⟩,rfl⟩ hz

theorem SeparablePair.biUnion {ι : Type*} {s : Set ι} {T : ι → Set X}
    (hs : s.Finite) (hc : IsCompact C) (ht : ∀ i ∈ s, IsCompact (T i))
    (h : ∀ i ∈ s, SeparablePair (T i) C) : SeparablePair (⋃ i ∈ s, T i) C := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simpa using (empty (B := C))
  | @insert i s _ _ ih =>
    rw [biUnion_insert]
    exact (h i (mem_insert _ _)).union
      (ih (fun j hj ↦ ht j (mem_insert_of_mem _ hj)) (fun j hj ↦ h j (mem_insert_of_mem _ hj)))
      (ht i (mem_insert _ _)) hc

assert_standard_axioms SeparablePair.biUnion

end TopologyByExample.FixedPointIndex.ArcAvoidance
