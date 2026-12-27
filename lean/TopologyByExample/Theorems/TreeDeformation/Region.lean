/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Confinement
public import TopologyByExample.Theorems.TreeDeformation.Levels
import Mathlib.Tactic.Linarith

/-!
# A closed region defined by the two potentials

Take all negative levels and include the level-zero points on the outer side
whose tracks are confined near the cut or within its closed inner side and
whose images are inside. The extra part allows steps that return across
a boundary with unit jump.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

open scoped unitInterval

namespace Motion

variable {X : Type*} [MetricSpace X]

/-- Data of a cut with a short-arc bound for boundary points of S. -/
structure Cut (M : Motion X) (S : Set X) where
  /-- Centre of the small cutting region. -/
  p : X
  /-- The open inner side of the cut. -/
  U : Set X
  /-- The inner side is open. -/
  open_inner : IsOpen U
  /-- The levels on the two sides. -/
  L : Levels U M.f
  /-- The boundary lies close to the centre. -/
  near : ∀ x ∈ Uᶜ ∩ closure U, dist x p < M.δ
  /-- The controlled track condition at the boundary. -/
  bound : ∀ x ∈ S, x ∈ Uᶜ ∩ closure U → M.f x ∈ U → M.arc x ⊆ M.region p U

namespace Cut

variable {M : Motion X} {S : Set X} (C : M.Cut S)

/-- The part at level zero, including all unit-jump points of S at that level. -/
def special (x : X) : Prop :=
  (x ∉ C.U ∧ C.L.a x = 0) ∧
    M.arc x ⊆ M.region C.p C.U ∧ M.f x ∈ closure C.U

/-- The closed region that will be preserved by all short steps starting in S. -/
def trap : Set X :=
  {x | (x ∉ C.U ∧ C.L.a x < 0) ∨
    (x ∈ closure C.U ∧ C.L.b x < 0) ∨ C.special x}

lemma trap_closed [CompactSpace X] (h : Split X) : IsClosed C.trap := by
  have h₁ := C.L.out_cont.preimage_isClosed_of_isClosed C.open_inner.isClosed_compl
    (isClosed_discrete (Iio 0))
  have h₂ := C.L.in_cont.preimage_isClosed_of_isClosed isClosed_closure
    (isClosed_discrete (Iio 0))
  have h₃ := C.L.out_cont.preimage_isClosed_of_isClosed C.open_inner.isClosed_compl
    (isClosed_singleton (x := 0))
  have h₄ := M.closed_tracks h (M.region_closed C.p C.U)
  exact h₁.union (h₂.union (h₃.inter (h₄.inter (isClosed_closure.preimage M.cont))))

lemma special_near {x : X} (hx : C.special x) : dist x C.p ≤ 2 * M.δ := by
  rcases hx.2.1 (M.start_mem x) with h | h
  · linarith [C.near x ⟨hx.1.1, h⟩, M.pos]
  · exact h

lemma off_boundary {x : X} (hx : dist x C.p ≤ 12 * M.δ) :
    M.f x ∉ C.Uᶜ ∩ closure C.U :=
  image_off C.near hx

lemma image_inside {x : X} (hx : C.special x) : M.f x ∈ C.U := by
  by_contra hf
  exact C.off_boundary (by linarith [C.special_near hx, M.pos] : dist x C.p ≤ 12 * M.δ)
    ⟨hf, hx.2.2⟩

/-- For a step starting sufficiently near the cut, the image of the whole step
stays on one side of the boundary. -/
lemma one_side {x : X} {t : I} (ht : M.Short x t)
    {y : X} (hy : y ∈ M.before x t) (hyp : dist y C.p ≤ 2 * M.δ)
    (hfy : M.f y ∈ C.U) : M.f '' M.before x t ⊆ C.U := by
  refine stay ((M.before_preconnected _ _).image _ M.cont.continuousOn)
    C.open_inner (mem_image_of_mem _ hy) hfy (Set.disjoint_left.mpr ?_)
  rintro _ ⟨z, hz, rfl⟩
  apply C.off_boundary
  linarith [ht.dist_le hz hy, dist_triangle z y C.p]

end Cut
end Motion

end TopologyByExample.TreeDeformation
