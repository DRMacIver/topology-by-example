/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Paths
public import TopologyByExample.Wip.LiphamComplexity.Codes

/-!
# A necessary condition on the records of a family of cuts

Record the answer of a marked point only when its colour excludes it
from the remainder. Every compact family then admits finite paths
between opposite sides, avoiding any prescribed finite set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

namespace Paths

variable {Z : Type*} [TopologicalSpace Z]

/-- Partial answers to the cuts, defined on precisely the parameters for
which the mark must receive an answer. -/
structure Diagram (p : Z → Colouring) (b : Bool) where
  /-- One partial answer for every index. -/
  vertex : ℕ → Record Z
  /-- The left answer is open. -/
  open_left : ∀ i, IsOpen (vertex i).left
  /-- The right answer is open. -/
  open_right : ∀ i, IsOpen (vertex i).right
  /-- The sides of a cut are disjoint. -/
  disjoint : ∀ i, Disjoint (vertex i).left (vertex i).right
  /-- The answer is known exactly off the indicated colour. -/
  domain : ∀ i, (vertex i).left ∪ (vertex i).right = {z | p z i ≠ b}
  /-- Every compactum admits walks arbitrarily far out in the list. -/
  paths : ∀ K : Set Z, IsCompact K → ∀ F : Set ℕ, F.Finite →
    Walk vertex Fᶜ K ⟨univ, ∅⟩ ⟨∅, univ⟩

variable {X : Type*} [TopologicalSpace X] {d : ℕ → X}

/-- The finite path condition follows from connectedness off finite sets.
There is no assumption on quasicomponents. -/
theorem of_family (a : Frame d) {b : Bool} {p : Z → Colouring} (hp : Continuous p)
    (hd : Function.Injective d) (hdense : Dense (range d)ᶜ)
    (hx : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    {U V : Set (Z × X)} (hu : IsOpen U) (hv : IsOpen V)
    (ha : ∀ z, a.Allows b (p z) {x | (z, x) ∈ U} {x | (z, x) ∈ V}) :
    Nonempty (Diagram p b) := by
  have huv : Disjoint U V := by
    apply disjoint_left.mpr
    rintro ⟨z, x⟩ h h'
    exact disjoint_left.mp (ha z).2.2.1 (show x ∈ {x | (z, x) ∈ U} from h) h'
  let C (x : X) := {z | ∀ i, d i = x → p z i ≠ b}
  have he (i : ℕ) : C (d i) = {z | p z i ≠ b} := by
    ext z
    exact ⟨fun h ↦ h i rfl, fun h j hj ↦ hd hj ▸ (show p z i ≠ b from h)⟩
  have hall (x) (h : x ∉ range d) : C x = univ :=
    eq_univ_of_forall fun _ _ e ↦ (h ⟨_, e⟩).elim
  have hc (x : X) : IsClopen (C x) := by
    by_cases h : x ∈ range d
    · obtain ⟨i, rfl⟩ := h
      rw [he]
      exact (isClopen_discrete {b}ᶜ).preimage ((continuous_apply i).comp hp)
    · rw [hall _ h]
      exact isClopen_univ
  let w (x : X) : Record Z :=
    ⟨C x ∩ {z | (z, x) ∈ U}, C x ∩ {z | (z, x) ∈ V}⟩
  have hw (x : X) : (w x).left ∪ (w x).right = C x := by
    change C x ∩ _ ∪ C x ∩ _ = C x
    rw [← inter_union_distrib_left]
    refine inter_eq_self_of_subset_left fun z hz ↦ ?_
    by_contra hn
    obtain ⟨i, hi, hi'⟩ := (ha z).2.2.2 x hn
    exact hz i hi.symm hi'
  have hw' (x : X) : Disjoint (w x).left (w x).right :=
    disjoint_left.mpr fun z h h' ↦ disjoint_left.mp huv h.2 h'.2
  refine ⟨⟨w ∘ d, fun i ↦ (hc _).isOpen.inter (hu.preimage
    (continuous_id.prodMk continuous_const)), fun i ↦ (hc _).isOpen.inter
    (hv.preimage (continuous_id.prodMk continuous_const)), fun _ ↦ hw' _,
    fun i ↦ (hw _).trans (he i), fun K hk F hf ↦ ?_⟩⟩
  obtain ⟨x, hx', hl⟩ := hdense.exists_mem_open a.left_open a.left_ne
  obtain ⟨y, hy', hr⟩ := hdense.exists_mem_open a.right_open a.right_ne
  have hl' : w x = ⟨univ, ∅⟩ := by
    have h : (w x).left = univ := eq_univ_of_forall fun z ↦
      ⟨(hall x hx').symm.subset trivial, (ha z).1 hl⟩
    have h' : (w x).right = ∅ := eq_empty_iff_forall_notMem.mpr fun z hz ↦
      disjoint_left.mp (hw' x) (h.symm.subset (mem_univ z)) hz
    rw [← h, ← h']
  have hr' : w y = ⟨∅, univ⟩ := by
    have h : (w y).right = univ := eq_univ_of_forall fun z ↦
      ⟨(hall y hy').symm.subset trivial, (ha z).2.1 hr⟩
    have h' : (w y).left = ∅ := eq_empty_iff_forall_notMem.mpr fun z hz ↦
      disjoint_left.mp (hw' y) hz (h.symm.subset (mem_univ z))
    rw [← h, ← h']
  rw [← hl', ← hr']
  refine walk_of_preconnected (hx _ (hf.image d)) w
    (neighbours hk w (fun t ↦ by rw [hw]; exact (hc _).isClosed)
      hu hv huv (fun _ _ h ↦ h.2) (fun _ _ h ↦ h.2))
    (fun t ht ↦ ?_) (fun h ↦ hx' (image_subset_range _ _ h))
      (fun h ↦ hy' (image_subset_range _ _ h))
  by_cases h : t ∈ range d
  · obtain ⟨i, rfl⟩ := h
    exact .inr ⟨i, fun hi ↦ ht (mem_image_of_mem _ hi), rfl⟩
  · exact .inl (by rw [hw, hall t h]; exact subset_univ _)

end Paths
end TopologyByExample.LiphamComplexity
