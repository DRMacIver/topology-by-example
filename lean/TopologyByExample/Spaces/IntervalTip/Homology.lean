/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTip.Equiv
public import TopologyByExample.Spaces.ClosedLongRayHomology
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# Homotopy invariants of the long ray with an interval at its tip

The closed long ray is a deformation retract. This transfers the homological
and homotopical properties without any assumption on local path connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.IntervalTip

/-- The retraction induces isomorphisms on the higher homotopy groups. -/
theorem aspherical : AsphericalSpace Space :=
  (CWComplexes.asphericalSpace_iff_of_homotopyEquiv equiv).mpr ClosedLongRay.aspherical

/-- Each based fundamental group is finite. -/
theorem finite_fundamental : FiniteFundamentalGroupSpace Space :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mpr
    ClosedLongRay.finite_fundamental

/-- The whole integral homology is finitely generated. -/
theorem fg_homology : FinitelyGeneratedHomologySpace Space :=
  (CWComplexes.finitelyGeneratedHomologySpace_iff_of_homotopyEquiv equiv).mpr
    ClosedLongRay.fg_homology

end TopologyByExample.IntervalTip
