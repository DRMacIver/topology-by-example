/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphWalk

/-!
# Perturbing one edge of a constrained loop

Even if one edge changes arbitrarily, the values at a marked exit
determine all the remaining exits. Along the complementary arc one can
propagate the coordinates in either direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.JonesGraph

open Arrows

namespace Loop

variable {n : ℕ} {F : Type} [Arrows F] (c : Loop n F)

/-- Replace the transformations, retaining the same signs and connectors. -/
def useEdges (e : Edge n → F) : Loop n F := { c with edge := e }

variable {c} {u z w : Edge n → ℝ} {e : Edge n → F}

theorem Fits.edge (h : c.Fits z) {i : Edge n}
    (he : run (e i) (c.input z i) = run (c.edge i) (c.input z i)) :
    run (travel (c.sign i) (e i)) (c.incoming z i) = z i :=
  (travel_iff _ _ _ _).mpr (he.trans (h i))

theorem Fits.exits_eq (h : c.Fits z) (h' : (c.useEdges e).Fits w) (k : Edge n)
    (he : ∀ i, i ≠ k → run (e i) (c.input z i) = run (c.edge i) (c.input z i))
    {j : Edge n} (hj : z j = w j) : z = w := by
  apply funext
  refine all_edges (P := fun i ↦ z i = w i) k (fun i hi ↦ ?_) hj
  have hw : run (travel (c.sign i) (e i)) (c.incoming w i) = w i := fits_iff.mp h' i
  rw [← h.edge (he i hi), ← hw, (Arrows.injective _).eq_iff, incoming, incoming,
    (Arrows.injective _).eq_iff]

theorem Joined.replace (h : c.Joined u)
    (he : ∀ i, run (e i) (u i) = run (c.edge i) (u i)) : (c.useEdges e).Joined u := by
  have hz : (c.useEdges e).exits u = c.exits u := funext fun i ↦
    congrArg (exit (c.sign i) (u i)) (he i)
  intro i
  rw [hz]
  exact (h i).trans (congrArg (entry (c.sign i) (u i)) (he i).symm)

theorem Joined.agree (h : c.Joined u) (h' : (c.useEdges e).Joined w) (k : Edge n)
    (he : ∀ i, i ≠ k → run (e i) (u i) = run (c.edge i) (u i))
    {j : Edge n} (hj : j ≠ k) (hw : u j = w j) :
    run (e k) (u k) = run (c.edge k) (u k) := by
  have hz : c.exits u = (c.useEdges e).exits w := by
    apply h.fits.exits_eq h'.fits k _ (j := j)
    · rw [exits, exits, ← hw]
      exact congrArg (exit (c.sign j) (u j)) (he j hj).symm
    rw [h.input]
    exact he
  rw [← h.input]
  exact ((show (c.useEdges e).Fits (c.exits u) from hz.symm ▸ h'.fits) k).trans
    (h.fits k).symm

theorem Joined.unique (h : c.Joined u) (h' : c.Joined w)
    {j : Edge n} (hj : u j = w j) : u = w := by
  have hz : c.exits u = c.exits w := by
    refine h.fits.exits_eq (e := c.edge) h'.fits j (fun _ _ ↦ rfl) (j := j) ?_
    simp only [exits, hj]
  rw [← h.input, hz, h'.input]

end Loop

end TopologyByExample.JonesGraph
