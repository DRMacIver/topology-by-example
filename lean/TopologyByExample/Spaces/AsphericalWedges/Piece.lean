/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameWedgeHSpace
public import TopologyByExample.Theorems.WedgePositiveHomology
public import TopologyByExample.Theorems.WedgeAspherical
import TopologyByExample.Theorems.CWHopf

/-!
# Iterating aspherical fixed-point wedges

Keep the integer Euler characteristic and the two homological tests
with each wedge summand. Wedges subtract one from the sum of Euler
characteristics and take conjunctions of the two tests. Asphericity
follows from the open cover at the common vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.AsphericalWedges

open CWComplexes CWFrame.Wedge

/-- A path-connected compact aspherical CW complex with fixed points, a chosen
vertex, and specified Euler characteristic and integral homology properties. -/
structure Piece (m : ℤ) (a t : Bool) where
  /-- The based space with its contracting neighbourhood and finite orbit data. -/
  b : Based
  /-- All points can be joined by paths. -/
  path : PathConnectedSpace b.X
  /-- All higher homotopy groups vanish. -/
  asph : AsphericalSpace b.X
  /-- Every continuous self-map fixes a point. -/
  fixed : FixedPointProperty b.X
  /-- Euler characteristic. -/
  euler : HasEuler b.X m
  /-- First integral homology. -/
  first : TrivialFirstHomologySpace b.X ↔ a
  /-- Absence of integral homology torsion. -/
  free : TorsionFreeHomologySpace b.X ↔ t

namespace Piece

variable {m n : ℤ} {a t c d : Bool} (u : Piece m a t) (v : Piece n c d)

attribute [local instance] Piece.path Piece.asph

/-- Form a wedge at the two distinguished vertices. -/
def join : Piece (m + n - 1) (a && c) (t && d) where
  b := u.b.join v.b
  path := WedgeAt.pathConnectedSpace_of_summands
  asph := by
    have := (u.b.join v.b).cw
    have : LocallyPathConnectedSpace (WedgeAt u.b.X v.b.X u.b.pt v.b.pt) :=
      cw_locallyPathConnected (X := (u.b.join v.b).X)
    exact WedgeAt.aspherical_of_contractions (AsphericalCW.cw_semilocal (u.b.join v.b).X)
      u.b.opened v.b.opened u.b.mem v.b.mem u.b.contraction v.b.contraction u.asph v.asph
  fixed := u.b.join_fpp v.b u.fixed v.fixed
  euler := u.b.join_euler v.b u.euler v.euler
  first := by
    refine (WedgeAt.trivialFirstHomology_iff_of_contractions u.b.opened v.b.opened u.b.mem
      v.b.mem u.b.contraction v.b.contraction).trans ?_
    rw [u.first, v.first, Bool.and_eq_true]
  free := by
    refine (WedgeAt.torsionFreeHomology_iff_of_contractions u.b.opened v.b.opened u.b.mem
      v.b.mem u.b.contraction v.b.contraction).trans ?_
    rw [u.free, v.free, Bool.and_eq_true]

/-- A non-unit Euler characteristic excludes rational acyclicity. -/
theorem not_rational (hm : m ≠ 1) : ¬RationallyAcyclicSpace u.b.X := by
  intro _
  exact hm (u.euler.unique HasEulerOver.of_acyclic)

/-- Either a non-unit Euler characteristic or homology torsion suffices
to certify that a piece has at least two distinct points. -/
theorem nontrivial (hm : m ≠ 1 ∨ t = false) : Nontrivial u.b.X := by
  by_contra hn
  have := not_nontrivial_iff_subsingleton.mp hn
  rcases hm with hm | rfl
  · have : ContractibleSpace u.b.X := nonempty_subsingleton_contractible
    exact u.not_rational hm contractible_rationallyAcyclic
  · exact Bool.false_ne_true (u.free.mp subsingleton_torsionFreeHomology)

/-- A wedge of two nondegenerate pieces has a cut point. -/
theorem join_nonhomogeneous (hu : m ≠ 1 ∨ t = false) (hv : n ≠ 1 ∨ d = false) :
    ¬HomogeneousSpace (u.join v).b.X := by
  have := u.nontrivial hu
  have := v.nontrivial hv
  have : PathConnectedSpace (u.b.join v.b).X := (u.join v).path
  exact u.b.join_nonhomogeneous v.b inferInstance

/-- The Hopf obstruction rules out a multiplication with homotopy unit. -/
theorem noH (hm : m ≠ 1) (hz : m ≠ 0) : ¬AdmitsHSpaceStructure u.b.X := by
  intro _
  have := u.b.cw
  exact hz ((HasEulerOver.zero_iff u.euler).mp
    (cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero (u.not_rational hm)))

/-- The first summand retains the obstruction after each attachment. -/
theorem join_noH (hu : ¬AdmitsHSpaceStructure u.b.X) :
    ¬AdmitsHSpaceStructure (u.join v).b.X :=
  u.b.join_noH v.b v.path hu

end Piece

end TopologyByExample.AsphericalWedges
