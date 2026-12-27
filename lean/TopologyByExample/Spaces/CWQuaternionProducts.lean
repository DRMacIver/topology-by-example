/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWQuaternionSum
public import TopologyByExample.Theorems.LefschetzCompression
public import TopologyByExample.Spaces.CWDihedralCells
public import TopologyByExample.Spaces.CWDihedralRational
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Two finite fundamental groups for the eight-manifold construction

Multiplication by the real projective plane and by the dihedral bundle
gives two manifolds with nontrivial finite fundamental groups and a
fixed-point-free self-map. All their homeomorphisms have fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWConnectedSum.Quaternionic

open CWComplexes CWManifolds

attribute [local instance] isCompact cw simplyConnected
  RealProjectivePlane.compactSpace realProjectivePlane_cwComplexSpace
  realProjectivePlane_rationallyAcyclic CWDihedral.cw CWDihedral.compact CWDihedral.rational

/-- Multiplication by a rationally acyclic compact CW complex preserves
the fixed-point conclusion for homeomorphisms. -/
theorem product_fixed (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] : HomeomorphismFixedPointProperty (M × Y) :=
  homeomorphismFixedPoint_prod_of_odd_euler (euler ℚ) odd_one (homology ℚ).rank_le

/-- The second factor contributes a cyclic group of order two. -/
theorem plane_fixed : HomeomorphismFixedPointProperty (M × RealProjectivePlane) :=
  product_fixed _

theorem plane_noFixedPoint : ¬FixedPointProperty (M × RealProjectivePlane) :=
  PolishSpaces.prod_not_fixedPointProperty_of_left noFixedPoint

/-- The second factor contributes a dihedral group of order eight. -/
theorem dihedral_fixed : HomeomorphismFixedPointProperty (M × CWDihedral.B) :=
  product_fixed _

theorem dihedral_noFixedPoint : ¬FixedPointProperty (M × CWDihedral.B) :=
  PolishSpaces.prod_not_fixedPointProperty_of_left noFixedPoint

end TopologyByExample.CWConnectedSum.Quaternionic
