/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ErdosInfinityFixed

/-!
# Dense branches of the complete Erdős dispersion space

Let `Y` be a `T₁` space and `p` a point of `Y` whose complement is totally disconnected. A
continuous map from the complete Erdős dispersion space to `Y` that moves the point at infinity off
`p` is constant (`CompleteErdosInfinity.constant_of_moves_point`). So if copies of that space
through `p` fill a dense part of `Y`, a continuous self-map of `Y` that moves `p` is constant on a
dense set, hence constant, and fixes its value.

* `fixedPointProperty_of_dense_branches`: continuous maps `b i` from the complete Erdős dispersion
  space to `Y` sending infinity to `p`, whose ranges together with `p` are dense, give `Y` the
  fixed-point property.
* `branch`, `continuous_branch`: a continuous map from complete Erdős space to a metric space
  extends continuously to the point at infinity, with value `q`, when the distance from the image
  of `x` to `q` is at most `(1 + ‖x‖)⁻¹`.
* `fixedPointProperty_of_dense_maps`: the same criterion stated for such maps of complete Erdős
  space itself.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample.CompleteErdosInfinity

variable {Y : Type*} [TopologicalSpace Y] {p : Y}

/-- Continuous branches through a dispersion point whose ranges, with that point, are dense give
the fixed-point property. -/
theorem fixedPointProperty_of_dense_branches [T1Space Y]
    (ht : IsTotallyDisconnected ({p}ᶜ : Set Y)) {ι : Type*} (b : ι → CompleteErdosInfinity → Y)
    (hc : ∀ i, Continuous (b i)) (hp : ∀ i, b i point = p)
    (hd : Dense (insert p (⋃ i, range (b i)))) : FixedPointProperty Y := by
  constructor
  intro f hf
  by_cases he : f p = p
  · exact ⟨p, he⟩
  refine ⟨f p, ?_⟩
  have hsub : insert p (⋃ i, range (b i)) ⊆ f ⁻¹' {f p} := by
    rintro _ (rfl | ⟨_, ⟨i, rfl⟩, x, rfl⟩)
    · rfl
    · have h := constant_of_moves_point ht (hf.comp (hc i))
        (by rwa [Function.comp_apply, hp]) x
      rwa [Function.comp_apply, Function.comp_apply, hp] at h
  exact closure_minimal hsub (isClosed_singleton.preimage hf) (hd (f p))

section Branch

variable {X : Type*}

open scoped Classical in
/-- The map of the complete Erdős dispersion space that follows `g` on complete Erdős space and
sends the point at infinity to `q`. -/
def branch (q : X) (g : CompleteErdosSpace → X) (z : CompleteErdosInfinity) : X :=
  if hz : z = point then q else g (punctureRecover ⟨z, hz⟩)

theorem branch_point (q : X) (g : CompleteErdosSpace → X) : branch q g point = q :=
  dite_eq_left rfl

theorem branch_ofErdos (q : X) (g : CompleteErdosSpace → X) (x : CompleteErdosSpace) :
    branch q g (ofErdos x) = g x := by
  rw [branch, dite_eq_right (ofErdos_ne_point x)]
  congr 1
  exact ofErdos_injective (ofErdos_punctureRecover _)

/-- A continuous map of complete Erdős space whose values approach `q` as the norm grows extends
continuously to the point at infinity. -/
theorem continuous_branch [PseudoMetricSpace X] {q : X} {g : CompleteErdosSpace → X}
    (hg : Continuous g) (hd : ∀ x, dist (g x) q ≤ (1 + ‖x.val‖)⁻¹) :
    Continuous (branch q g) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · rw [Metric.continuousAt_iff]
    intro ε hε
    refine ⟨ε, hε, fun {z'} hz' ↦ ?_⟩
    rw [branch_point]
    obtain rfl | ⟨y, rfl⟩ := eq_point_or_mem_range z'
    · rwa [branch_point, dist_self]
    · rw [branch_ofErdos]
      rw [dist_ofErdos_point] at hz'
      exact (hd y).trans_lt hz'
  · have hcont : ContinuousOn (branch q g) ({point}ᶜ : Set CompleteErdosInfinity) := by
      rw [continuousOn_iff_continuous_domRestrict]
      have heq : ({point}ᶜ : Set CompleteErdosInfinity).domRestrict (branch q g) =
          g ∘ punctureRecover := by
        funext w
        exact dite_eq_right w.property
      rw [heq]
      exact hg.comp continuous_punctureRecover
    exact hcont.continuousAt (isOpen_compl_singleton.mem_nhds (ofErdos_ne_point x))

/-- Continuous maps of complete Erdős space into a metric space, approaching a dispersion point `p`
as the norm grows, whose ranges together with `p` are dense, give the fixed-point property. -/
theorem fixedPointProperty_of_dense_maps [MetricSpace X] {p : X}
    (ht : IsTotallyDisconnected ({p}ᶜ : Set X)) {ι : Type*} (g : ι → CompleteErdosSpace → X)
    (hc : ∀ i, Continuous (g i)) (hd : ∀ i x, dist (g i x) p ≤ (1 + ‖x.val‖)⁻¹)
    (hD : Dense (insert p (⋃ i, range (g i)))) : FixedPointProperty X := by
  refine fixedPointProperty_of_dense_branches ht (fun i ↦ branch p (g i))
    (fun i ↦ continuous_branch (hc i) (hd i)) (fun i ↦ branch_point _ _) (hD.mono ?_)
  refine insert_subset_insert (iUnion_mono fun i ↦ ?_)
  rintro _ ⟨x, rfl⟩
  exact ⟨ofErdos x, branch_ofErdos _ _ x⟩

end Branch

end TopologyByExample.CompleteErdosInfinity
