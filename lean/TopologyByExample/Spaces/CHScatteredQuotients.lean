/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CHScatteredPlane
public import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.SparseTwin002

/-!
# Quotients of the scattered refinement of the plane

Collapsing one vertical line yields a totally separated space without a clopen base.
Collapsing two lines separately gives a pair of points with no clopen separator.
Both quotients are scattered, Hausdorff and perfectly normal under CH.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.CHScattered

open Conj3ScatteredNormalZD

variable (h : 𝔠 = ℵ₁)

/-- A vertical line in the refined plane. -/
def line (r : ℝ) : Set (Space h) := {x | (toPlane h x).1 = r}

/-- Each vertical line is closed in the refinement. -/
theorem isClosed_line (r : ℝ) : IsClosed (line h r) :=
  isClosed_eq (continuous_fst.comp (continuous_toPlane h)) continuous_const

/-- Every vertical line is nonempty. -/
theorem nonempty_line (r : ℝ) : (line h r).Nonempty := by
  obtain ⟨p, hp⟩ := (toPlane_bijective h).surjective (r, 0)
  exact ⟨p, congrArg Prod.fst hp⟩

/-- The lines at zero and one are disjoint. -/
theorem disjoint_lines : Disjoint (line h 0) (line h 1) :=
  disjoint_left.mpr fun _ hx hy ↦ zero_ne_one (hx.symm.trans hy)

/-- The distinguished vertical lines have no clopen separator. -/
theorem no_separator : ¬ ∃ C, IsClopen C ∧ line h 0 ⊆ C ∧ Disjoint C (line h 1) :=
  no_clopen_between_lines _ (toPlane_bijective h) (fun _ hF ↦ countable_closure_sdiff_image h hF)

/-- Collapse the vertical line at zero. -/
abbrev Single := CollapseOne (Space h) (line h 0)

/-- Collapse each of the two distinguished vertical lines to a separate point. -/
abbrev Double := CollapseTwo (Space h) (line h 0) (line h 1)

namespace Single

instance instNonempty : Nonempty (Single h) := ⟨.pt⟩

instance instNontrivial : Nontrivial (Single h) := by
  obtain ⟨p, hp1⟩ := nonempty_line h 1
  have hp0 : p ∉ line h 0 := Set.disjoint_right.1 (disjoint_lines h) hp1
  exact ⟨⟨.pt, .of ⟨p, hp0⟩, by intro heq; cases heq⟩⟩

instance instT2Space : T2Space (Single h) :=
  t2Space_collapseOne (isClosed_line h 0) (nonempty_line h 0)

instance instPerfectlyNormalSpace : PerfectlyNormalSpace (Single h) :=
  perfectlyNormalSpace_collapseOne (isClosed_line h 0) (nonempty_line h 0)

instance instScatteredSpace : ScatteredSpace (Single h) :=
  scatteredSpace_collapseOne (isClosed_line h 0)

instance instTotallySeparatedSpace : TotallySeparatedSpace (Single h) :=
  totallySeparatedSpace_collapseOne (isClosed_line h 0)

/-- The collapsed line has no clopen neighbourhood missing the other line. -/
theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace (Single h) :=
  not_zeroDimensionalSpace_collapseOne (isClosed_line h 1) (disjoint_lines h) (no_separator h)

end Single

namespace Double

instance instNonempty : Nonempty (Double h) := ⟨.ptA⟩

instance instNontrivial : Nontrivial (Double h) :=
  ⟨⟨.ptA, .ptB, by intro heq; cases heq⟩⟩

instance instT2Space : T2Space (Double h) :=
  t2Space_collapseTwo (isClosed_line h 0) (isClosed_line h 1)
    (disjoint_lines h) (nonempty_line h 0) (nonempty_line h 1)

instance instPerfectlyNormalSpace : PerfectlyNormalSpace (Double h) :=
  perfectlyNormalSpace_collapseTwo (isClosed_line h 0) (isClosed_line h 1)
    (disjoint_lines h) (nonempty_line h 0) (nonempty_line h 1)

instance instScatteredSpace : ScatteredSpace (Double h) :=
  scatteredSpace_collapseTwo (isClosed_line h 0) (isClosed_line h 1)
    (disjoint_lines h) (nonempty_line h 0) (nonempty_line h 1)

/-- No clopen set separates the images of the two collapsed lines. -/
theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace (Double h) :=
  not_totallySeparatedSpace_collapseTwo (disjoint_lines h) (no_separator h)

end Double

end TopologyByExample.CHScattered
