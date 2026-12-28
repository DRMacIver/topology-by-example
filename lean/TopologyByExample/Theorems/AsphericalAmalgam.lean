/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalUnion
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.DoubleAspherical
import TopologyByExample.Theorems.FundamentalSections
import TopologyByExample.Theorems.VanKampen.Binary
import Mathlib.GroupTheory.PushoutI

/-!
# Asphericity of a union with injective overlap

Van Kampen and the normal form theorem for amalgamated free products
give the injectivity assumptions in Whitehead's union theorem. We retain
the two injections so the result applies to successive gluings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function Topology

namespace TopologyByExample.AsphericalUnion

open VanKampen

variable {X : Type} [TopologicalSpace X] {U V : Set X}

/-- Injectivity on loops at one point of a path-connected space suffices. -/
theorem injective_all_basepoints {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y]
    {f : C(Y, X)} {y : Y} (hy : Injective (FundamentalGroup.map f y)) (z : Y) :
    Injective (FundamentalGroup.map f z) := by
  let p := PathConnectedSpace.somePath z y
  obtain ⟨e, he⟩ := FundamentalSections.transport f p
  intro a b hab
  apply (FundamentalGroup.fundamentalGroupMulEquivOfPath p).injective
  apply hy
  rw [he, he, hab]

variable [PathConnectedSpace U] [PathConnectedSpace V]
  [PathConnectedSpace (U ∩ V : Set X)]

/-- If both inclusions of the intersection inject on fundamental groups,
the inclusions of the two open sets into their union do too. -/
theorem injective_of_amalgam (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    (iU : ∀ x, Injective (FundamentalGroup.map (mvInclUVToU U V) x))
    (iV : ∀ x, Injective (FundamentalGroup.map (mvInclUVToV U V) x)) :
    (∀ x, Injective (FundamentalGroup.map (mvInclUToX U) x)) ∧
    (∀ x, Injective (FundamentalGroup.map (mvInclVToX V) x)) := by
  let r : (U ∩ V : Set X) := Classical.arbitrary _
  let W (i : Bool) := bif i then V else U
  have ho (i) : IsOpen (W i) := by cases i <;> assumption
  have hm (i) : r.val ∈ W i := by
    cases i
    · exact r.property.1
    · exact r.property.2
  have hp (i) : IsPathConnected (W i) := by
    rw [isPathConnected_iff_pathConnectedSpace]
    cases i <;> assumption
  have hi : IsPathConnected (U ∩ V) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  obtain ⟨e, he⟩ := VanKampen.pushout ho hUV hm hp hi
  have hφ (i) : Injective (overlapMap W hm i) := by
    cases i
    · exact iU r
    · exact iV r
  have hj (i) : Injective (VanKampen.inclusion (hm i)) := by
    intro a b hab
    apply Monoid.PushoutI.of_injective hφ i
    rw [← he]
    exact congrArg e hab
  exact ⟨injective_all_basepoints (y := ⟨r, r.property.1⟩) (hj false),
    injective_all_basepoints (y := ⟨r, r.property.2⟩) (hj true)⟩

/-- **Whitehead's union theorem for an amalgam.** The intersection need only
inject on fundamental groups into each piece. -/
theorem asphericalSpace_of_amalgam [LocallyPathConnectedSpace X]
    (hs : AsphericalCW.Semilocal X) (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : ∀ x, Injective (FundamentalGroup.map (mvInclUVToU U V) x))
    (iV : ∀ x, Injective (FundamentalGroup.map (mvInclUVToV U V) x)) :
    AsphericalSpace X ∧
    (∀ x, Injective (FundamentalGroup.map (mvInclUToX U) x)) ∧
    (∀ x, Injective (FundamentalGroup.map (mvInclVToX V) x)) := by
  obtain ⟨jU, jV⟩ := injective_of_amalgam hU hV hUV iU iV
  refine ⟨asphericalSpace_of_semilocal hs hU hV hUV
    (piOneInjective_of_injectiveProjection (.id X) jU)
    (piOneInjective_of_injectiveProjection (.id X) jV)
    (piOneInjective_of_injectiveProjection (.id X) ?_), jU, jV⟩
  change ∀ x, Injective (FundamentalGroup.map ((mvInclUToX U).comp (mvInclUVToU U V)) x)
  intro x a b hab
  rw [FundamentalSections.map_comp, FundamentalSections.map_comp] at hab
  exact iU x (jU _ hab)

end TopologyByExample.AsphericalUnion
