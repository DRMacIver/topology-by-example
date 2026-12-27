/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallCircleMaps
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Homotopy.Equiv
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Homotopy equivalences in the presence of small circles

For a normal Hausdorff space of dimension at most one with a
circle in each nonempty open set, homotopy domination gives an
actual retract. Between two such spaces homotopy equivalences are
homeomorphisms. The compact-open homeomorphism group is totally
separated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology
open scoped ContinuousMap

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]

/-- A homotopy left inverse gives a genuine left inverse at every
point that has circles in all neighbourhoods. -/
theorem left_inv_at_of_small_circles {x : X}
    (hx : ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U) {f : C(X, Y)} {g : C(Y, X)}
    (he : (g.comp f).Homotopic (ContinuousMap.id X)) : g (f x) = x :=
  (eq_at_of_homotopic_of_small_circles hx injective_id he.symm).symm

/-- Every homotopy retraction onto a space with small circles
in every neighbourhood is a retraction. -/
theorem leftInverse_of_homotopic_of_small_circles
    (hx : ∀ x : X, ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U)
    {f : C(X, Y)} {g : C(Y, X)} (he : (g.comp f).Homotopic (ContinuousMap.id X)) :
    LeftInverse g f :=
  fun x ↦ left_inv_at_of_small_circles (hx x) he

/-- Every homotopy equivalence of two such spaces is a homeomorphism
with its given homotopy inverse as inverse. -/
def homeomorphOfSmallCircles [T2Space Y] [NormalSpace Y] [DimAtMostOneSpace Y]
    (hx : ∀ x : X, ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U)
    (hy : ∀ y : Y, ∀ V ∈ 𝓝 y, ¬NoSimpleClosedCurve V)
    (e : X ≃ₕ Y) : X ≃ₜ Y where
  toFun := e
  invFun := e.symm
  left_inv := leftInverse_of_homotopic_of_small_circles hx e.left_inv
  right_inv := leftInverse_of_homotopic_of_small_circles hy e.right_inv
  continuous_toFun := e.continuous
  continuous_invFun := e.symm.continuous

/-- In dimension at most one, small circles everywhere give total
separation of the homeomorphism group in the compact-open topology. -/
theorem totallySeparatedSpace_homeomorphs_of_small_circles
    (h : ∀ x : X, ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U) :
    let := compactOpenHomeoTopology X
    TotallySeparatedSpace (X ≃ₜ X) := by
  let := compactOpenHomeoTopology X
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro f g hne
  obtain ⟨x, hx⟩ := not_forall.mp (mt Homeomorph.ext hne)
  obtain ⟨S, hs, hf, hg⟩ := exists_isClopen_of_small_circles (h x)
    (f := f.toContinuousMap) (g := g.toContinuousMap) f.injective hx
  exact ⟨Homeomorph.toContinuousMap ⁻¹' S, hs.preimage continuous_induced_dom, hf, hg⟩

end TopologyByExample
