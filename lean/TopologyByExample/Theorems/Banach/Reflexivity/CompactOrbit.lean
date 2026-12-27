/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.DFJPAction
import TopologyByExample.Theorems.Banach.Reflexivity.Krein
import TopologyByExample.Theorems.Banach.Reflexivity.Barycenter

/-!
# Reflexive representations from relatively weakly compact orbits

An isometric action on a Banach space with a relatively weakly compact
embedded orbit gives a reflexive representation embedding. Krein's
theorem supplies the invariant weakly compact disk and equivariant
interpolation supplies the reflexive space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Banach.StrongLinearAction

universe u

variable {G : Type*} [Group G] [TopologicalSpace G]
  {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (π : StrongLinearAction G E)

/-- The closed absolutely convex hull of an orbit is invariant. -/
theorem mapsTo_closedAbsConvexHull_orbit (x : E) (g : G) :
    MapsTo (π.act g) (closedAbsConvexHull ℝ (range fun k ↦ π.act k x))
      (closedAbsConvexHull ℝ (range fun k ↦ π.act k x)) := by
  let S := range fun k ↦ π.act k x
  have ha : AbsConvex ℝ (closedAbsConvexHull ℝ S) := absConvex_convexClosedHull
  refine closedAbsConvexHull_min (t := π.act g ⁻¹' closedAbsConvexHull ℝ S) ?_
    ⟨?_, ha.2.linear_preimage (π.act g).toLinearMap⟩
    (isClosed_closedAbsConvexHull.preimage (π.act g).continuous)
  · rintro _ ⟨k, rfl⟩
    exact subset_closedAbsConvexHull ⟨g * k, π.mul_act g k x⟩
  · refine balanced_iff_smul_mem.mpr fun a ha' y hy ↦ ?_
    rw [mem_preimage, map_smul]
    exact ha.1.smul_mem ha' hy

/-- A relatively weakly compact embedded orbit gives a reflexive
representation with an embedded orbit. -/
theorem exists_reflexive_orbit [CompleteSpace E] {x : E}
    (hc : IsCompact (closure (toWeakSpace ℝ E '' range fun g ↦ π.act g x)))
    (he : IsEmbedding fun g ↦ π.act g x) :
    ∃ (V : Type u) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V)
      (σ : StrongLinearAction G V) (v : V), IsReflexive V ∧ IsEmbedding (fun g ↦ σ.act g v) := by
  let S := range fun g ↦ π.act g x
  have ha : AbsConvex ℝ (closedAbsConvexHull ℝ S) := absConvex_convexClosedHull
  have hw := isCompact_weak_closedAbsConvexHull hc
  let W : BoundedDisk E :=
    { carrier := closedAbsConvexHull ℝ S
      zero_mem := ha.1.zero_mem ((range_nonempty _).mono subset_closedAbsConvexHull)
      balanced := ha.1
      convex := ha.2
      bounded := isBounded_of_isCompact_weak_closure (hw.isClosed.closure_eq.symm ▸ hw) }
  have hp : ∀ g, MapsTo (π.act g) W.carrier W.carrier := π.mapsTo_closedAbsConvexHull_orbit x
  have hx : x ∈ W.carrier := subset_closedAbsConvexHull ⟨1, π.one_act x⟩
  exact ⟨W.Interpolation, inferInstance, inferInstance, π.interpolate hp, W.embed ⟨x, hx⟩,
    W.isReflexive_interpolation hw, π.isEmbedding_interpolate_orbit hp hx he⟩

/-- An embedded orbit suffices for an embedding in the strong operator topology. -/
theorem isEmbedding_of_orbit {x : E} (h : IsEmbedding fun g ↦ π.act g x) :
    IsEmbedding (fun g ↦ (π.act g : E → E)) :=
  IsEmbedding.of_comp (continuous_pi π.continuous_act) (continuous_apply x) h

end TopologyByExample.Banach.StrongLinearAction
