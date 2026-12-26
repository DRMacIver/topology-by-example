/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Projection
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Dense sets of nowhere-zero sections

On each closed piece with a fixed uniformly bounded complement, a
bounded section of a lower hemicontinuous field of infinite-dimensional
Banach subspaces can be perturbed to stay uniformly away from zero.
Extend the perturbation using Michael's theorem. The Baire theorem
allows us to satisfy countably many such requirements simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric Set
open scoped BoundedContinuousFunction

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : X → Submodule ℝ E}

/-- The bounded continuous sections of a field of subspaces. -/
def boundedSections (H : X → Submodule ℝ E) : Set (X →ᵇ E) :=
  {g | ∀ x, g x ∈ H x}

/-- An open requirement on the space of bounded sections. -/
def uniformlyNonzero (H : X → Submodule ℝ E) (s : Set X) : Set (boundedSections H) :=
  {g | ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ s, δ ≤ ‖g.val x‖}

theorem isClosed_boundedSections (hcl : ∀ x, IsClosed (H x : Set E)) :
    IsClosed (boundedSections H) := by
  have he : boundedSections H = ⋂ x, (fun g : X →ᵇ E ↦ g x) ⁻¹' (H x : Set E) := by
    ext g
    rw [mem_iInter]
    rfl
  rw [he]
  exact isClosed_iInter fun x ↦ (hcl x).preimage
    (BoundedContinuousFunction.lipschitz_eval_const x).continuous

theorem isOpen_uniformlyNonzero (H : X → Submodule ℝ E) (s : Set X) :
    IsOpen (uniformlyNonzero H s) := by
  rw [Metric.isOpen_iff]
  rintro g ⟨δ, hδ, hg⟩
  refine ⟨δ / 2, half_pos hδ, fun f hf ↦ ⟨δ / 2, half_pos hδ, fun x hx ↦ ?_⟩⟩
  have hd : dist (f.val x) (g.val x) < δ / 2 :=
    (BoundedContinuousFunction.dist_coe_le_dist x).trans_lt hf
  have he := (abs_lt.mp ((abs_norm_sub_norm_le _ _).trans_lt
    (by rwa [← dist_eq_norm] : ‖f.val x - g.val x‖ < δ / 2))).1
  linarith only [he, hg x hx]

variable [ParacompactSpace X] [T2Space X] [CompleteSpace E]

/-- One uniformly complemented closed piece gives a dense set of
sections uniformly separated from zero on it. -/
theorem dense_uniformlyNonzero (hH : LowerHemicontinuous fun x ↦ (H x : Set E))
    (hcl : ∀ x, IsClosed (H x : Set E)) (hi : ∀ x, ¬ FiniteDimensional ℝ (H x))
    {s : Set X} (hs : IsClosed s) {U : Submodule ℝ E} {C : ℝ}
    (hc : HasUniformComplement (fun x : s ↦ H x.val) U C) :
    Dense (uniformlyNonzero H s) := by
  refine Metric.dense_iff.mpr fun g ε hε ↦ ?_
  have he := half_pos hε
  obtain ⟨d, hd, hdH, hde, δ, hδ, hmin⟩ := hc.exists_small_perturbation
    (hH.comp continuous_subtypeVal) (fun x ↦ hcl x.val) (fun x ↦ hi x.val)
    (g.val.continuous.comp continuous_subtypeVal) (fun x ↦ g.property x.val) he
  obtain ⟨u, hu, huH, hue, hext⟩ := exists_bounded_selection_extension hH
    (fun x ↦ (H x).convex) hcl (fun x ↦ (H x).zero_mem) hs hd hdH he hde
  let v := BoundedContinuousFunction.ofNormedAddCommGroup u hu _ hue
  let f : boundedSections H :=
    ⟨g.val + v, fun x ↦ (H x).add_mem (g.property x) (huH x)⟩
  refine ⟨f, ?_, ⟨δ, hδ, fun x hx ↦ ?_⟩⟩
  · change dist (g.val + v) g.val < ε
    rw [dist_eq_norm, add_sub_cancel_left]
    exact (BoundedContinuousFunction.norm_ofNormedAddCommGroup_le hu he.le hue).trans_lt
      (half_lt_self hε)
  · change δ ≤ ‖g.val x + u x‖
    have hux : u x = d ⟨x, hx⟩ := hext ⟨x, hx⟩
    rw [hux]
    exact hmin ⟨x, hx⟩

/-- Countably many closed pieces with uniform complements can be
handled simultaneously, even if their union is not closed. -/
theorem dense_iInter_uniformlyNonzero {ι : Type*} [Countable ι]
    (hH : LowerHemicontinuous fun x ↦ (H x : Set E))
    (hcl : ∀ x, IsClosed (H x : Set E)) (hi : ∀ x, ¬ FiniteDimensional ℝ (H x))
    {s : ι → Set X} (hs : ∀ i, IsClosed (s i))
    (hc : ∀ i, ∃ U C, HasUniformComplement (fun x : s i ↦ H x.val) U C) :
    Dense (⋂ i, uniformlyNonzero H (s i)) := by
  let : CompleteSpace (boundedSections H) := (isClosed_boundedSections hcl).completeSpace_coe
  refine dense_iInter_of_isOpen (fun i ↦ isOpen_uniformlyNonzero H _) fun i ↦ ?_
  obtain ⟨_, _, h⟩ := hc i
  exact dense_uniformlyNonzero hH hcl hi (hs i) h

/-- Countable closed covers by uniformly complemented pieces give
nowhere-zero selections for fields of infinite-dimensional subspaces. -/
theorem exists_nonzero_selection_of_complements {ι : Type*} [Countable ι]
    (hH : LowerHemicontinuous fun x ↦ (H x : Set E))
    (hcl : ∀ x, IsClosed (H x : Set E)) (hi : ∀ x, ¬ FiniteDimensional ℝ (H x))
    {s : ι → Set X} (hs : ∀ i, IsClosed (s i))
    (hc : ∀ i, ∃ U C, HasUniformComplement (fun x : s i ↦ H x.val) U C)
    (hcover : ∀ x, ∃ i, x ∈ s i) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ H x ∧ g x ≠ 0 := by
  let : Nonempty (boundedSections H) := ⟨⟨0, fun x ↦ (H x).zero_mem⟩⟩
  obtain ⟨g, hg⟩ := (dense_iInter_uniformlyNonzero hH hcl hi hs hc).nonempty
  refine ⟨g.val, g.val.continuous, fun x ↦ ⟨g.property x, ?_⟩⟩
  obtain ⟨i, hxi⟩ := hcover x
  obtain ⟨δ, hδ, h⟩ := mem_iInter.mp hg i
  exact norm_pos_iff.mp (hδ.trans_le (h x hxi))

end TopologyByExample.Banach
