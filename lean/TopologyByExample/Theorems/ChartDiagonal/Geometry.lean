/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Charts
public import TopologyByExample.Theorems.NormalSurface.Surface

/-!
# The underlying three-manifold

Every lifted strip is a copy of three-dimensional Euclidean space.
Any two points lie in a common strip, so the whole space is Hausdorff
and path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface SpecialAronszajn

namespace Atlas

-- The topology on the labels comes from the chosen plan.
set_option linter.concreteInstances false
variable [t : TopologicalSpace Point] {e : Plan} (ht : t = e.space)
variable (A : Atlas e) [u : TopologicalSpace (Total Point)]
  (hu : u = (A.bundle ht).space)

include hu

/-- A chart onto all of three-dimensional Euclidean space. -/
def euclidean (i : Stage) : (A.bundle ht).over i ≃ₜ (Fin 3 → ℝ) :=
  ((A.bundle ht).trivialize hu i).trans
    (((e.plane ht i).prodCongr (Homeomorph.funUnique (Fin 1) ℝ).symm).trans
      (Fin.appendHomeomorph 2 1))

omit hu u in
theorem pair (p q : Total Point) :
    ∃ i, p ∈ (A.bundle ht).over i ∧ q ∈ (A.bundle ht).over i := by
  let i := e.rank p.base.x
  let j := e.rank q.base.x
  exact ⟨max i j, (e.extendsOfLE (le_max_left _ _)).sub (e.covers p.base),
    (e.extendsOfLE (le_max_right _ _)).sub (e.covers q.base)⟩

theorem paths : PathConnectedSpace (Total Point) := by
  refine ⟨⟨⟨⟨0, 0⟩, 0⟩⟩, fun p q ↦ ?_⟩
  obtain ⟨i, hp, hq⟩ := A.pair ht p q
  let x : (A.bundle ht).over i := ⟨p, hp⟩
  let y : (A.bundle ht).over i := ⟨q, hq⟩
  let φ := A.euclidean ht hu i
  have h := (PathConnectedSpace.joined (φ x) (φ y)).map φ.symm.continuous
  rw [φ.symm_apply_apply, φ.symm_apply_apply] at h
  exact h.map continuous_subtypeVal

theorem hausdorff : T2Space (Total Point) := by
  constructor
  intro p q hpq
  obtain ⟨i, hp, hq⟩ := A.pair ht p q
  let x : (A.bundle ht).over i := ⟨p, hp⟩
  let y : (A.bundle ht).over i := ⟨q, hq⟩
  have : T2Space ((A.bundle ht).over i) := (A.euclidean ht hu i).isEmbedding.t2Space
  have hne : x ≠ y := fun h ↦ hpq (congrArg Subtype.val h)
  obtain ⟨U, V, hU, hV, hu', hv', hd⟩ := t2_separation hne
  have h := ((A.bundle ht).open_over hu i).isOpenMap_subtypeVal
  exact ⟨_, _, h _ hU, h _ hV, mem_image_of_mem _ hu', mem_image_of_mem _ hv',
    disjoint_image_of_injective Subtype.val_injective hd⟩

end Atlas

end TopologyByExample.ChartDiagonal
