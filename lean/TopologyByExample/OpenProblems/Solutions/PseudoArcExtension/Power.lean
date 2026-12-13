/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.Ambient
public import TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.Approximation
public import TopologyByExample.OpenProblems.Solutions.PseudoArcExtension.Cube
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.Spaces.HilbertCube
import Mathlib.Analysis.Complex.Tietze

/-!
# Fixed points in countable powers of arc-like continua

Embed the continuum in the Hilbert cube and extend the maps by Tietze. Although there
need be no paths between distinct points in the continuum, every open neighbourhood
of the embedded continuum contains paths joining them. Applying the coincidence
theorem on the cube along these paths gives a coincidence in all coordinates at once.
Compactness brings the coincidence back to the countable power of the continuum.
Interval maps with small fibers then give approximate fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set Topology TopologicalSpace

noncomputable section

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]

private theorem locallyPathConnected_cube : LocallyPathConnectedSpace (ℕ → unitInterval) := by
  have hp : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  exact Pi.locallyPathConnectedSpace_iff.mpr (.inr
    ⟨fun _ ↦ (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace,
      finite_empty.subset fun _ h ↦ h hp⟩)

/-- The countable power of an interval surjection on a metric continuum has a coincidence
point with every continuous map from the same product to the Hilbert cube. -/
theorem power_coincidence (φ : C(X, unitInterval)) (hφ : Function.Surjective φ)
    (v : C(ℕ → X, ℕ → unitInterval)) : ∃ x, (fun i ↦ φ (x i)) = v x := by
  let := locallyPathConnected_cube
  obtain ⟨e, he⟩ := HilbertCube.exists_isEmbedding X
  have hclosed := he.continuous.isClosedEmbedding he.injective
  let E (x : ℕ → X) (i : ℕ) := e (x i)
  have hE : IsClosedEmbedding E :=
    (continuous_pi fun i ↦ he.continuous.comp (continuous_apply i)).isClosedEmbedding
      fun _ _ h ↦ funext fun i ↦ he.injective (congrFun h i)
  obtain ⟨G, hG⟩ := φ.exists_extension' hclosed
  obtain ⟨H, hH⟩ := v.exists_extension' hE
  let U (y : ℕ → ℕ → unitInterval) (i : ℕ) := G (y i)
  have hU : Continuous U := continuous_pi fun i ↦ G.continuous.comp (continuous_apply i)
  suffices ∃ y, U y = H y ∧ ∀ i, y i ∈ range e by
    obtain ⟨y, hy, hyr⟩ := this
    choose x hx using hyr
    have heq : E x = y := funext hx
    subst y
    refine ⟨x, ?_⟩
    rw [← show H (E x) = v x from congrFun hH x, ← hy]
    exact funext fun i ↦ (congrFun hG (x i)).symm
  refine product_adherence hclosed.isClosed_range (isClosed_eq hU H.continuous) ?_
  intro V hV heV
  obtain ⟨a, ha⟩ := hφ 0
  obtain ⟨b, hb⟩ := hφ 1
  obtain ⟨γ, hγa, hγb, hγV⟩ := nearby_path (isPreconnected_range he.continuous)
    hV heV (mem_range_self a) (mem_range_self b)
  let Γ (t : ℕ → unitInterval) (i : ℕ) := γ (t i)
  have hΓ : Continuous Γ := continuous_pi fun i ↦ γ.continuous.comp (continuous_apply i)
  obtain ⟨t, ht⟩ := cube_coincidence (U ∘ Γ) (H ∘ Γ) (hU.comp hΓ) (H.continuous.comp hΓ)
    (fun x i hi ↦ by
      change G (γ (x i)) = 0
      rw [hi, hγa]
      exact (congrFun hG a).trans ha)
    (fun x i hi ↦ by
      change G (γ (x i)) = 1
      rw [hi, hγb]
      exact (congrFun hG b).trans hb)
  exact ⟨Γ t, ht, fun i ↦ hγV (t i)⟩

/-- The countable power of an arc-like metric continuum has the fixed-point property. -/
theorem fixedPointProperty_power
    (harc : ∀ ε : ℝ, 0 < ε → ∃ φ : C(X, unitInterval), Function.Surjective φ ∧
      ∀ x y, φ x = φ y → dist x y < ε) : FixedPointProperty (ℕ → X) := by
  constructor
  intro f hf
  apply fixed_of_approx hf
  intro ε hε
  obtain ⟨φ, hφ, hsmall⟩ := harc ε hε
  let v : C(ℕ → X, ℕ → unitInterval) :=
    ⟨fun x i ↦ φ (f x i), continuous_pi fun i ↦
      φ.continuous.comp ((continuous_apply i).comp hf)⟩
  obtain ⟨x, hx⟩ := power_coincidence φ hφ v
  exact ⟨x, fun i ↦ hsmall _ _ (congrFun hx i)⟩

/-- TBE-OP-5587. Every continuous self-map of the countable power of the pseudo-arc has a
fixed point. -/
theorem countablePower_fixedPointProperty :
    FrontierMined.PartialMatchCountablePowerPseudoArcHasFixedPointProperty :=
  fixedPointProperty_power PseudoArcConstruction.arc_like

end

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
