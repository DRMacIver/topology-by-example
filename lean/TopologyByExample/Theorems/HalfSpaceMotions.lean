/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Theorems.PiCharts
import TopologyByExample.Theorems.AnnularExtension.Conjugate
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.SlhStabilizers
import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# Homeomorphisms supported in Euclidean charts

A positive-dimensional half-space chart contains an interior point admitting motions with
arbitrarily small support. This forces noncommutativity and nontrivial point stabilizers,
even when chart dimensions are allowed to vary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter Metric

namespace TopologyByExample.LocalModels

open CWComplexes

variable {X : Type*} [TopologicalSpace X]

private theorem positive_chart (h : Variable true X) (hd : ¬DiscreteTopology X) :
    ∃ (n : ℕ) (x : X), At x (Fin (n + 1) → ℝ) := by
  rw [discreteTopology_iff_isOpen_singleton] at hd
  obtain ⟨x, hx⟩ := not_forall.mp hd
  obtain ⟨n, hn⟩ := h.out x
  cases n with
  | zero =>
    obtain ⟨e, he⟩ := (show At x (Fin 0 → ℝ) from hn)
    have hs : e.source = {x} := Subset.antisymm
      (fun _ hy ↦ e.injOn hy he (Subsingleton.elim _ _)) (singleton_subset_iff.mpr he)
    exact (hx (hs ▸ e.open_source)).elim
  | succ n => exact ⟨n, exists_interior_chart hn⟩

variable [T2Space X]

/-- A point with a positive-dimensional Euclidean chart can be moved by a homeomorphism
supported in any prescribed neighbourhood. -/
theorem At.move {n : ℕ} {x : X} (hx : At x (Fin (n + 1) → ℝ))
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ f : X ≃ₜ X, f x ≠ x ∧ ∀ y, y ∉ U → f y = y := by
  obtain ⟨e, he⟩ := hx
  let E := Fin (n + 1) → ℝ
  let g : OpenPartialHomeomorph E X :=
    (Homeomorph.addRight (e x)).toOpenPartialHomeomorph.trans e.symm
  have h₀ : (0 : E) ∈ g.source := by
    change (0 : E) ∈ univ ∩ (fun z : E ↦ z + e x) ⁻¹' e.target
    simpa using e.map_source he
  have hg : g 0 = x := by
    change e.symm (0 + e x) = x
    rw [zero_add, e.left_inv he]
  have hn : g.source ∩ g ⁻¹' U ∈ 𝓝 (0 : E) :=
    inter_mem (g.open_source.mem_nhds h₀) ((g.continuousAt h₀).preimage_mem_nhds (hg.symm ▸ hu))
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp hn
  have hp := half_pos hr
  obtain ⟨a, ha⟩ := exists_norm_eq E hp.le
  have ha₀ : a ≠ 0 := norm_pos_iff.mp (ha.symm ▸ hp)
  have hmem : a ∈ closedBall (0 : E) r := by
    rw [mem_closedBall, dist_zero_right, ha]
    exact half_le_self hr.le
  obtain ⟨f, hf, hi⟩ := FixedPointIndex.CollarFill.exists_conjugate (h := g)
    (f := euclideanBallShift a hr ha.le) (isCompact_closedBall 0 r)
    (fun _ hy ↦ (hs hy).1) (fun z hz ↦ euclideanBallShift_eq_self a hr ha.le (by
      rw [mem_closedBall, dist_zero_right, not_le] at hz
      exact hz.le))
  refine ⟨f, ?_, fun y hy ↦ hi y ?_⟩
  · rw [← hg, hf 0 h₀, euclideanBallShift_zero]
    exact fun heq ↦ ha₀ (g.injOn (hs hmem).1 h₀ heq)
  · rintro ⟨z, hz, rfl⟩
    exact hy (hs hz).2

private theorem move_fix {n : ℕ} {x y : X} (hx : At x (Fin (n + 1) → ℝ)) (hxy : x ≠ y) :
    ∃ f : X ≃ₜ X, f x ≠ x ∧ f y = y := by
  obtain ⟨f, hf, hi⟩ := hx.move (isClosed_singleton.isOpen_compl.mem_nhds hxy)
  exact ⟨f, hf, hi y (by simp)⟩

/-- Commutativity rules out every positive-dimensional half-space chart. -/
theorem Variable.discrete_of_abelian (h : Variable true X) [AbelianHomeomorphismGroup X] :
    DiscreteTopology X := by
  by_contra hd
  obtain ⟨n, x, hx⟩ := positive_chart h hd
  obtain ⟨f, hf, -⟩ := hx.move univ_mem
  obtain ⟨g, hg, hfix⟩ := move_fix (hx.map f) hf
  apply hg
  simpa [hfix] using congrArg (fun e : X ≃ₜ X ↦ e x) (AbelianHomeomorphismGroup.out f g)

/-- Half-space charts give nontrivial point stabilizers once the space has three points. -/
theorem Variable.nontrivial_stabilizers (h : Variable true X) (h₃ : 3 ≤ Cardinal.mk X) :
    ∀ y : X, ∃ e : X ≃ₜ X, e y = y ∧ e ≠ Homeomorph.refl X := by
  by_cases hd : DiscreteTopology X
  · have := HomeoGroups.discrete_slh (X := X)
    exact SlhStabilizers.nontrivial_point_stabilizers h₃
  obtain ⟨n, x, hx⟩ := positive_chart h hd
  intro y
  obtain ⟨z, hz, hzy⟩ : ∃ z : X, At z (Fin (n + 1) → ℝ) ∧ z ≠ y := by
    by_cases hxy : x = y
    · obtain ⟨f, hf, -⟩ := hx.move univ_mem
      exact ⟨f x, hx.map f, hxy ▸ hf⟩
    · exact ⟨x, hx, hxy⟩
  obtain ⟨g, hg, hfix⟩ := move_fix hz hzy
  exact ⟨g, hfix, fun he ↦ hg (by rw [he]; rfl)⟩

end TopologyByExample.LocalModels
