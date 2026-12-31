/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.AssemblyChain
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.AssemblyOrbits
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.BlockSaturated
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Plain
public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Count

/-!
# Torsion-free homology of a surface extension

Projection to components reduces saturation on the total orbit
space to saturation over the base with ordinary coefficients and
with the first homology of the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz Dual.Extension

variable {G T : Type} [Group G] [Group T] {t : Signature} [Infinite t.W] (R : Resolution G)
  {p : T →* G} {q : T →* t.D} {r : G →* t.D} {L : Surface t} (F : Monodromy p q r L.K)
  (h : ∀ g, p g = 1 → AtCorner (q g) → g = 1) (hf : ∀ i, Finite (Orbits G (R.B i)))

include F hf

theorem down_total (h₀ : ∀ i, Saturated (differential R (1 : Rep G ℤ) i))
    (h₁ : ∀ i, Saturated (differential R (L.action.comp r) i)) (n) :
    Down (total R p q h) (n + 1) := by
  let _ : ∀ i, MulAction T (B R t i) := diagonal R p q
  have : ∀ i, Finite (Orbits G (H R i)) := finite_row R hf
  intro m hm x y he
  change Ch (B R t (n + 1)) at x
  change Ch (B R t (n + 2)) at y
  change descend T (d R t (n + 1) y) = m • descend T x at he
  rw [← map_smul, ← assemble_equal R F, assemble_boundary, map_smul] at he
  obtain ⟨w, hw⟩ := border_saturated R r L h₀ h₁ n m hm _ _ he
  obtain ⟨z, hz⟩ := assemble_onto R r L _ w
  refine ⟨z, (assemble_equal R F _ _ _).mp ?_⟩
  change assemble R r L (n + 1) (d R t (n + 1) z) = _
  rw [assemble_boundary, hz, hw]

include h in
theorem torsion_free_total {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] [AsphericalSpace X] [AsphericalSpace Y]
    (x : X) (iso : G ≃* FundamentalGroup X x) (y : Y) (e : T ≃* FundamentalGroup Y y)
    (hx : TorsionFreeHomologySpace X)
    (h₁ : ∀ i, Saturated (differential R (L.action.comp r) i)) :
    TorsionFreeHomologySpace Y := by
  apply free_of_down (total R p q h) y e
  exact down_total R F h hf (fun i ↦ plain_saturated R i (down_of_free R x iso hx i)) h₁

assert_standard_axioms torsion_free_total

end TopologyByExample.TriangleGroups.Dual.Twisted
