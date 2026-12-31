/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Letters
public import TopologyByExample.Spaces.Octagon.BridgeCover
public import TopologyByExample.Spaces.Octagon.Angles

/-!
# The five-sheeted circle covering for a permutation

Each semicircle has a copy labelled by every letter. Over the initial
vertex both copies have the given label. At the opposite vertex the
clockwise arc has its label changed by the inverse permutation, so
one positive turn applies the given permutation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters.Circle

open CWOctagon CWOctagon.Bridge CWOctagon.Parallel

/-- The ten lifted semicircles. -/
abbrev Edges := Σ _ : Letter, Labels Bool

/-- Forget the letter on a semicircle. -/
def arcs : C(Edges, Labels Bool) := collect fun _ ↦ .id _

/-- Forget the letter on a vertex. -/
def vertices : C(Letter, Unit) := .const _ ()

/-- Incidence of the semicircles with a family of labelled vertices. -/
def ends (r : Bool → Perm Letter) : C(Edges, Letter) :=
  ⟨fun z ↦ r z.2.1 z.1, continuous_of_discreteTopology⟩

theorem ends_lifts (r : Bool → Perm Letter) : Lifts (ends r) (pole Bool) vertices arcs where
  square _ := rfl
  lift s a _ := ⟨⟨(r a.1).symm s, a⟩, (r a.1).apply_symm_apply s, rfl⟩
  unique := by
    rintro ⟨s, i⟩ ⟨t, j⟩ h h'
    obtain rfl : i = j := h'
    exact congrArg (fun z ↦ Sigma.mk z i) ((r i.1).injective h)

variable (g : Perm Letter)

/-- Permutations at the far ends of the positive and negative arcs. -/
def endpoint (b : Bool) : Perm Letter := if b then g⁻¹ else 1

/-- Covering graph of the circle. -/
abbrev Cover := Bridge (ends fun _ ↦ 1) (ends (endpoint g))

/-- Projection to the two-edge graph. -/
def graph : C(Cover g, Loop) :=
  Bridge.map vertices vertices arcs (ends_lifts _).square (ends_lifts _).square

/-- Projection to the circle of angles. -/
def proj : C(Cover g, Turn) := angle.toContinuousMap.comp (graph g)

theorem covering : IsCoveringMap (proj g) := by
  have h : IsCoveringMap (graph g) :=
    map_covering (ends_lifts _) (ends_lifts _)
      (IsCoveringMap.of_discreteTopology vertices).isLocalHomeomorph
      (IsCoveringMap.of_discreteTopology vertices).isLocalHomeomorph
      (IsCoveringMap.of_discreteTopology arcs).isOpenMap
  exact isLocalHomeomorph_iff_isCoveringMap.mp (angle.isLocalHomeomorph.comp h.isLocalHomeomorph)

@[simp] theorem proj_left (s : Letter) : proj g (left s) = 0 := rfl

theorem fibre_zero (x : Cover g) (h : proj g x = 0) : ∃ s, left s = x := by
  have he : graph g x = left () := angle.injective h
  cases x with
  | left s => exact ⟨s, rfl⟩
  | right s => cases he
  | mid t s => rw [graph, map_mid] at he; cases he

/-- A semicircle starting on a given sheet. -/
def arc (s : Letter) (b : Bool) : C(I, Cover g) :=
  (tube _ _).comp ((ContinuousMap.id I).prodMk (.const _ ⟨s, b, ()⟩))

theorem arc_apply (s : Letter) (b : Bool) (t : I) :
    arc g s b t = line _ _ t ⟨s, b, ()⟩ := rfl

theorem proj_arc (s : Letter) (b : Bool) (t : I) :
    proj g (arc g s b t) = angle (edge Bool b t) := by
  rw [proj, ContinuousMap.comp_apply, graph, arc_apply, map_line]
  rfl

@[simp] theorem arc_zero (s : Letter) (b : Bool) : arc g s b 0 = left s := by
  rw [arc_apply, line_zero]
  rfl

@[simp] theorem arc_one (s : Letter) (b : Bool) : arc g s b 1 = right (endpoint g b s) := by
  rw [arc_apply, line_one]
  rfl

end TopologyByExample.FiveLetters.Circle
