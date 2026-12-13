/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Model

/-!
# Convergence and clopen cuts in the labeled extension

Convergence of the base point controls the lengths of the vectors. To
control their directions, one only needs eventual agreement of the labels
at indices whose limiting length is nonzero. The clopen sheets detect this
agreement and also allow relatively clopen cuts to be lifted.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

namespace Supports

variable {X C : Type} [TopologicalSpace X] [TopologicalSpace C]
  (s : Supports X) (B : Set C)

/-- Convergence in the original coordinates, with discrete convergence
of each label active at the limit, gives convergence in the extension. -/
theorem tendsto_model {I : Type} {f : I → s.model B} {l : Filter I} {y : s.model B}
    (hp : Tendsto (s.base B ∘ f) l (𝓝 (s.base B y)))
    (hz : ∀ n, Tendsto (s.label B n ∘ f) l (𝓝 (s.label B n y)))
    (ha : ∀ n, s.base B y ∈ s.U n → ∀ᶠ i in l, s.label B n (f i) = s.label B n y) :
    Tendsto f l (𝓝 y) := by
  classical
  have hz' : Tendsto (fun i ↦ (f i).val.2.1) l (𝓝 y.val.2.1) := tendsto_pi_nhds.mpr hz
  refine tendsto_subtype_rng.mpr (hp.prodMk_nhds (hz'.prodMk_nhds ?_))
  change Tendsto (fun i ↦ (f i).val.2.2) l (𝓝 y.val.2.2)
  refine tendsto_pi_nhds.mpr fun n ↦ ?_
  have hd : Tendsto (fun i ↦ s.d n (s.base B (f i))) l (𝓝 (s.d n (s.base B y))) :=
    ((s.cont n).tendsto _).comp hp
  rw [s.vector_eq B n y]
  by_cases h : s.base B y ∈ s.U n
  · have his := (lp.isometry_single (E := fun _ : C ↦ ℝ) (p := 1) (s.label B n y)).continuous
    refine ((his.tendsto _).comp hd).congr' ?_
    filter_upwards [ha n h] with i hi
    rw [s.vector_eq B n (f i), hi]
    rfl
  · have he : s.d n (s.base B y) = 0 := by
      by_contra he
      exact h ((s.nz _ _).mp he)
    rw [he, lp.single_zero, tendsto_zero_iff_norm_tendsto_zero]
    rw [he] at hd
    have hdn := hd.norm
    rw [norm_zero] at hdn
    refine hdn.congr' (Eventually.of_forall fun i ↦ ?_)
    change _ = ‖(f i).val.2.2 n‖
    rw [s.vector_eq B n (f i), lp.norm_single zero_lt_one]

/-- The projection and the clopen sets together detect convergence. -/
theorem relative [T1Space C] [ZeroDimensionalSpace C] : RelativeClopens (s.base B) := by
  intro I f l y h hp
  refine s.tendsto_model B hp (fun n ↦ (h.comp (s.continuous_label B n)).tendsto) ?_
  intro n hy
  have hc : s.label B n y ∉ B := (y.property.1 n).1 hy
  exact (h _ (s.sheet_clopen B n hc) ⟨hy, rfl⟩).mono fun _ hi ↦ hi.2

/-- A relatively clopen part of a support lifts to a union of clopens. -/
theorem cut [T1Space C] (n : ℕ) (V W : Set X) (hv : IsOpen V) (hw : IsOpen W)
    (hd : Disjoint V W) (hu : V ∪ W = s.U n) (y : s.model B) (hy : s.base B y ∈ V) :
    ∃ S, IsClopen S ∧ y ∈ S ∧ S ⊆ s.base B ⁻¹' V := by
  have hyu : s.base B y ∈ s.U n := hu ▸ (show s.base B y ∈ V ∪ W from .inl hy)
  have hc : s.label B n y ∉ B := (y.property.1 n).1 hyu
  let T := {u : s.model B | s.base B u ∈ s.U n ∧ s.label B n u = s.label B n y}
  have ht : IsClopen T := s.sheet_clopen B n hc
  refine ⟨T ∩ s.base B ⁻¹' V, ⟨?_, ht.isOpen.inter (hv.preimage (s.continuous_base B))⟩,
    ⟨⟨hyu, rfl⟩, hy⟩, inter_subset_right⟩
  have he : T ∩ s.base B ⁻¹' V = T ∩ s.base B ⁻¹' Wᶜ := by
    refine Subset.antisymm (fun _ h ↦ ⟨h.1, disjoint_left.mp hd h.2⟩) fun u h ↦ ⟨h.1, ?_⟩
    have ha : s.base B u ∈ s.U n := h.1.1
    rw [← hu] at ha
    exact ha.resolve_right h.2
  rw [he]
  exact ht.isClosed.inter (hw.isClosed_compl.preimage (s.continuous_base B))

end Supports

end TopologyByExample.OpenProblems.DimensionGap
