/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Data.Set.Card

/-!
# Extension of finite open shrinkings of bounded multiplicity

Extend each member from a closed subset to the ambient normal
space. Shrinking once more allows control of multiplicity
on a neighborhood by testing membership in the closures.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.CellLike

open Set

namespace Inverse

variable {X ι : Type*} [TopologicalSpace X] [Finite ι]

theorem open_multiplicity {V : ι → Set X} (hc : ∀ i, IsClosed (V i)) (m : ℕ) :
    IsOpen {x | {i | x ∈ V i}.ncard ≤ m} := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  let s := {i | x ∈ V i}
  refine ⟨⋂ i ∈ sᶜ, (V i)ᶜ, ?_, (toFinite _).isOpen_biInter (fun i _ ↦ (hc i).isOpen_compl),
    mem_iInter₂.mpr fun _ hi ↦ hi⟩
  intro y hy
  refine (ncard_le_ncard (t := s) ?_ (toFinite _)).trans hx
  intro i hi
  exact by_contra fun hn ↦ mem_iInter₂.mp hy i hn hi

theorem extend_shrinking [NormalSpace X] {S : Set X} (hs : IsClosed S)
    (U : ι → Set X) (hu : ∀ i, IsOpen (U i)) (V : ι → Set S)
    (ho : ∀ i, IsOpen (V i)) (hr : ∀ i, V i ⊆ Subtype.val ⁻¹' U i)
    (hv : ⋃ i, V i = univ) {m : ℕ} (hn : ∀ x, {i | x ∈ V i}.ncard ≤ m) :
    ∃ (W : ι → Set X) (O : Set X), (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧
      IsOpen O ∧ S ⊆ O ∧ O ⊆ ⋃ i, W i ∧ ∀ x ∈ O, {i | x ∈ W i}.ncard ≤ m := by
  choose A ha ea using fun i ↦ isOpen_induced_iff.mp (ho i)
  have h : S ⊆ ⋃ i, A i ∩ U i := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show (⟨x, hx⟩ : S) ∈ ⋃ i, V i by rw [hv]; trivial)
    refine mem_iUnion.mpr ⟨i, ?_, hr i hi⟩
    rw [← ea i] at hi
    exact hi
  obtain ⟨W, hw, hw', hw''⟩ := exists_subset_iUnion_closure_subset hs
    (fun i ↦ (ha i).inter (hu i)) (fun _ _ ↦ toFinite _) h
  let O := {x | {i | x ∈ closure (W i)}.ncard ≤ m}
  have hO : IsOpen O := open_multiplicity (fun i ↦ isClosed_closure) _
  refine ⟨W, (⋃ i, W i) ∩ O, hw', fun i _ hi ↦ (hw'' i (subset_closure hi)).2,
    (isOpen_iUnion hw').inter hO, fun x hx ↦ ⟨hw hx, ?_⟩, inter_subset_left,
    fun x hx ↦ (ncard_le_ncard (t := {i | x ∈ closure (W i)})
      (fun _ h ↦ subset_closure h) (toFinite _)).trans hx.2⟩
  refine (ncard_le_ncard ?_ (toFinite _)).trans (hn ⟨x, hx⟩)
  intro i hi
  change (⟨x, hx⟩ : S) ∈ V i
  rw [← ea i]
  exact (hw'' i hi).1

end Inverse

end TopologyByExample.CellLike
