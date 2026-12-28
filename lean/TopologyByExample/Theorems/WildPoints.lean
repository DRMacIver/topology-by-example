/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CircleAccumulation
public import TopologyByExample.Theorems.SmallCircleLoops

/-!
# Small circles and wild points of curves

For locally path connected curves the closed set of points with
circles in every neighbourhood consists precisely of the wild
points, where semilocal simple connectivity fails. A space with
semilocal simple connectivity away from a set of prescribed size
therefore cannot homotopy dominate a curve with more wild points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- No point with arbitrarily small circles can lie in the image
of an open embedding whose domain has no simple closed curve. -/
theorem disjoint_circleAccumulation_range {f : Y → X} (hf : IsOpenEmbedding f)
    (h : NoSimpleClosedCurve Y) : Disjoint (circleAccumulation X) (range f) := by
  rw [disjoint_left]
  rintro x hx hfx
  let e := hf.isEmbedding.toHomeomorph
  exact hx _ (hf.isOpen_range.mem_nhds hfx) fun g hg ↦
    h (e.symm.toContinuousMap.comp g) (e.symm.injective.comp hg)

/-- For a Hausdorff space, failure of semilocal simple connectivity
requires a point with arbitrarily small circles. -/
theorem circleAccumulation_nonempty_of_not_semiSimple [T2Space X]
    (h : ¬LocalHomotopy.SemiSimple X) : (circleAccumulation X).Nonempty := by
  by_contra hn
  apply h
  apply LocalHomotopy.semiSimple_of_local_no_circle
  intro x
  by_contra! hx
  exact hn ⟨x, hx⟩

variable [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]

/-- A homotopy left inverse is impossible if the source has at least
two points with arbitrarily small circles and the target at most one. -/
theorem not_homotopic_id_of_subsingleton_circleAccumulation [WeakHausdorffSpace Y]
    (hx : (circleAccumulation X).Nontrivial) (hy : (circleAccumulation Y).Subsingleton)
    (f : C(X, Y)) (g : C(Y, X)) : ¬(g.comp f).Homotopic (ContinuousMap.id X) := by
  rintro h
  obtain ⟨a, ha, b, hb, hab⟩ := hx
  have hf := mapsTo_circleAccumulation_of_homotopic h
  apply hab
  exact (left_inv_at_of_small_circles ha h).symm.trans
    ((congrArg g (hy (hf ha) (hf hb))).trans (left_inv_at_of_small_circles hb h))

/-- In a locally path connected normal Hausdorff space of dimension
at most one, a point has arbitrarily small circles if and only if
it is wild. The essential loops can be based at the point itself. -/
theorem mem_circleAccumulation_iff [LocallyPathConnectedSpace X] {x : X} :
    x ∈ circleAccumulation X ↔
      ∀ U ∈ 𝓝 x, ∃ p : Path x x, (∀ t, p t ∈ U) ∧ ¬p.Homotopic (Path.refl x) := by
  refine ⟨fun hx _ hu ↦ exists_essential_loop_of_small_circles hx hu, ?_⟩
  intro h U hu hn
  obtain ⟨p, hp, he⟩ := h U hu
  have hs := range_subset_iff.mpr hp
  exact he (LocalHomotopy.loop_contracts_of_no_circle p fun e h ↦
    hn ((ContinuousMap.inclusion hs).comp e) ((inclusion_injective hs).comp h))

end TopologyByExample
