/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallCircleEquivalences
public import TopologyByExample.Theorems.CirclePreimages

/-!
# The set of points with arbitrarily small circles

This set is closed. For normal Hausdorff spaces of dimension at
most one, every homotopy equivalence restricts to a homeomorphism
of the two closed sets, with the homotopy inverse inducing its
actual inverse. No local connectedness assumption is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology
open scoped ContinuousMap

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Points at which every neighbourhood contains an embedded circle. -/
def circleAccumulation (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U}

/-- The points with arbitrarily small circles form a closed set. -/
theorem isClosed_circleAccumulation : IsClosed (circleAccumulation X) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, hu, hn⟩ : ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U := by
    by_contra! h
    exact hx h
  exact Filter.mem_of_superset (eventually_eventually_nhds.mpr hu)
    (fun _ hy h ↦ h U hy hn)

variable [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]

/-- Maps with homotopy left inverses send points with arbitrarily
small circles to points with arbitrarily small circles. -/
theorem mapsTo_circleAccumulation_of_homotopic [WeakHausdorffSpace Y]
    {f : C(X, Y)} {g : C(Y, X)}
    (he : (g.comp f).Homotopic (ContinuousMap.id X)) :
    MapsTo f (circleAccumulation X) (circleAccumulation Y) :=
  fun _ hx _ hu hn ↦ hx _ (f.continuous.continuousAt.preimage_mem_nhds hu)
    (noSimpleClosedCurve_preimage_of_homotopic he hn)

/-- A homotopy retraction restricts to an embedding on the set of
points with arbitrarily small circles. -/
theorem isEmbedding_circleAccumulation_of_homotopic {f : C(X, Y)} {g : C(Y, X)}
    (he : (g.comp f).Homotopic (ContinuousMap.id X)) :
    IsEmbedding (fun x : circleAccumulation X ↦ f x) := by
  have h : (fun x : circleAccumulation X ↦ g (f x)) = Subtype.val :=
    funext fun x ↦ left_inv_at_of_small_circles x.property he
  apply IsEmbedding.of_comp (f.continuous.comp continuous_subtypeVal) g.continuous
  change IsEmbedding (fun x : circleAccumulation X ↦ g (f x))
  rw [h]
  exact IsEmbedding.subtypeVal

local instance weakOfHausdorff {Z : Type*} [TopologicalSpace Z] [T2Space Z] :
    WeakHausdorffSpace Z := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩

/-- Any homotopy equivalence of normal Hausdorff spaces of dimension
at most one induces a homeomorphism between the subspaces of points
with arbitrarily small circles. -/
def circleAccumulationHomeomorph [T2Space Y] [NormalSpace Y] [DimAtMostOneSpace Y]
    (e : X ≃ₕ Y) : circleAccumulation X ≃ₜ circleAccumulation Y where
  toFun x := ⟨e x, mapsTo_circleAccumulation_of_homotopic e.left_inv x.property⟩
  invFun y := ⟨e.symm y, mapsTo_circleAccumulation_of_homotopic e.right_inv y.property⟩
  left_inv x := Subtype.ext (left_inv_at_of_small_circles x.property e.left_inv)
  right_inv y := Subtype.ext (left_inv_at_of_small_circles y.property e.right_inv)
  continuous_toFun := (e.continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (e.symm.continuous.comp continuous_subtypeVal).subtype_mk _

end TopologyByExample
