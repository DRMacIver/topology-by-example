/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.SparseTwin062

/-!
# D-spaces inside symmetrizable spaces

Run the selection from `VanDouwenDSpace.of_symmetrizable` on the subspace,
but test openness on the union of the lifted ambient neighbourhoods.
This avoids assuming the induced topology is symmetrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {e : Y → X}

/-- Every space embedding in a symmetrizable space is a D-space. -/
theorem dSpace_of_symmetrizable [h : Develop.Symmetrizable X] (he : IsEmbedding e) :
    VanDouwenDSpace Y := by
  classical
  have : T1Space X := Develop.t1
  obtain ⟨B, -, symm, anti, -, test⟩ := h.out
  intro N hn
  choose V hv trace using fun y ↦ he.isOpen_iff.mp (hn y).2
  have mem (y : Y) : e y ∈ V y := show y ∈ e ⁻¹' V y by rw [trace]; exact (hn y).1
  choose m hm using fun y ↦ (test _).mp (hv y) (e y) (mem y)
  obtain ⟨ord, hw⟩ := exists_wellFoundedLT Y
  let f : Y → ℕ ×ₗ Y := fun y ↦ toLex (m y, y)
  have hf : Function.Injective f := fun _ _ eq ↦ (Prod.mk.inj (toLex.injective eq)).2
  let r (y z : Y) := f y < f z
  have wf : WellFounded r := InvImage.wf f wellFounded_lt
  let D := {y | wf.fix (C := fun _ ↦ Prop)
    (fun z g ↦ ∀ w, ∀ h : r w z, g w h → e z ∉ V w) y}
  have hd (z : Y) : z ∈ D ↔ ∀ y, r y z → y ∈ D → e z ∉ V y := by
    unfold D
    simp only [mem_ofPred_eq]
    rw [WellFounded.fix_eq]
  let G := ⋃ y ∈ D, V y
  have cov (z : Y) : e z ∈ G := by
    by_contra h
    have hz : z ∈ D := (hd z).mpr fun y _ hy hx ↦ h (mem_iUnion₂.mpr ⟨y, hy, hx⟩)
    exact h (mem_iUnion₂.mpr ⟨z, hz, mem z⟩)
  have closed (A : Set Y) (hA : A ⊆ D) : IsClosed A := by
    suffices ho : IsOpen (G \ e '' A) by
      have hpre := ho.preimage he.continuous
      rwa [preimage_sdiff, preimage_image_eq _ he.injective,
        show e ⁻¹' G = univ from eq_univ_of_forall cov, sdiff_eq, univ_inter,
        isOpen_compl_iff] at hpre
    rw [test]
    intro x hx
    obtain ⟨w, hw, hxw⟩ := mem_iUnion₂.mp hx.1
    obtain ⟨y, ⟨hy, hxy⟩, hfirst⟩ := wf.has_min {y ∈ D | x ∈ V y} ⟨w, hw, hxw⟩
    have ht := (hv y).sdiff ((finite_singleton (e y)).subset
      (inter_subset_left (s := {e y}) (t := e '' A))).isClosed
    obtain ⟨k, hk⟩ := (test _).mp ht x ⟨hxy, fun h ↦ hx.2 h.2⟩
    refine ⟨max k (m y), ?_⟩
    intro u hu
    have hut := hk (anti x (le_max_left _ _) hu)
    refine ⟨mem_iUnion₂.mpr ⟨y, hy, hut.1⟩, ?_⟩
    rintro ⟨z, hz, rfl⟩
    rcases lt_trichotomy (f z) (f y) with hlt | heq | hgt
    · have hmz : m z ≤ m y := (Prod.Lex.lt_iff'.mp hlt).1
      have hb := anti (e z) (hmz.trans (le_max_right k (m y))) (symm _ _ _ hu)
      exact hfirst z ⟨hA hz, hm z hb⟩ hlt
    · exact hut.2 ⟨congrArg e (hf heq), mem_image_of_mem _ hz⟩
    exact (hd z).mp (hA hz) y hgt hy hut.1
  refine ⟨D, closed D subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun A hA ↦ ⟨A, closed A hA, inter_eq_self_of_subset_left hA⟩), eq_univ_of_forall ?_⟩
  intro z
  obtain ⟨y, hy, hz⟩ := mem_iUnion₂.mp (cov z)
  exact mem_iUnion₂.mpr ⟨y, hy, (trace y) ▸ (show z ∈ e ⁻¹' V y from hz)⟩

end TopologyByExample.Subspaces
