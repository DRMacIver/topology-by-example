/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralChains

/-!
# Carriers of integral chains

The triangle boundary takes supported chains to supported
chains. A cone has the same property when the apex belongs
to the carrier.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.CellLike

namespace ChainData

open IntegerArray

variable {P : Type} {s : Finset P} {o i j k : P}

/-- Both endpoints lie in a given set. -/
def PairIn (s : Finset P) (x : P × P) : Prop := x.1 ∈ s ∧ x.2 ∈ s

/-- All three vertices lie in a given set. -/
def TripleIn (s : Finset P) (x : P × P × P) : Prop := x.1 ∈ s ∧ x.2.1 ∈ s ∧ x.2.2 ∈ s

theorem edge_within (hi : i ∈ s) (hj : j ∈ s) : Within (PairIn s) (edge i j) := by
  unfold edge
  split
  · exact fun _ h ↦ (h rfl).elim
  · exact within_atom ⟨hi, hj⟩

theorem rim_within (hi : i ∈ s) (hj : j ∈ s) (hk : k ∈ s) :
    Within (PairIn s) (rim i j k) :=
  ((edge_within hj hk).sub (edge_within hi hk)).add (edge_within hi hj)

theorem fan_within (ho : o ∈ s) (hi : i ∈ s) (hj : j ∈ s) :
    Within (TripleIn s) (fan o i j) := by
  unfold fan
  split
  · exact fun _ h ↦ (h rfl).elim
  · exact within_atom ⟨ho, hi, hj⟩

variable [Fintype P]

theorem boundary_within {x : Triangles P} (h : Within (TripleIn s) x) :
    Within (PairIn s) (boundary x) := by
  refine h.map boundary ?_
  rintro ⟨i, j, k⟩ ⟨hi, hj, hk⟩
  rw [boundary_atom]
  exact rim_within hi hj hk

theorem cone_within {x : Edges P} (h : Within (PairIn s) x) (ho : o ∈ s) :
    Within (TripleIn s) (cone o x) := by
  refine h.map (cone o) ?_
  rintro ⟨i, j⟩ ⟨hi, hj⟩
  rw [cone_atom]
  exact fan_within ho hi hj

/-- Project arbitrary triangle chains onto cycles supported on a given set. -/
def supportedCycle (s : Finset P) (o : P) : Triangles P →+ Triangles P :=
  (AddMonoidHom.id _ - (cone o).comp boundary).comp (cut (TripleIn s))

theorem supportedCycle_apply (s : Finset P) (o : P) (x : Triangles P) :
    supportedCycle s o x = cut (TripleIn s) x - cone o (boundary (cut (TripleIn s) x)) := rfl

theorem supportedCycle_within (ho : o ∈ s) (x : Triangles P) :
    Within (TripleIn s) (supportedCycle s o x) :=
  (within_cut _ x).sub (cone_within (boundary_within (within_cut _ _)) ho)

theorem supportedCycle_boundary (s : Finset P) (o : P) (x : Triangles P) :
    boundary (supportedCycle s o x) = 0 := by
  rw [supportedCycle_apply, map_sub, boundary_cone, sub_self]

end ChainData

end TopologyByExample.CellLike
