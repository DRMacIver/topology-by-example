/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterReflection
public import TopologyByExample.Theorems.DiamondScatteredQuotient

/-!
# Collapsing the distinguished fibres of the scattered space

Collapse the zero fibre for the totally separated example and both end fibres
separately for the example failing total separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Scatter

open Conj3ScatteredNormalZD

/-- The fibre of the real label. -/
def fibre (t : ℝ) : Set Space := {x | h x = t}

theorem isClosed_fibre (t : ℝ) : IsClosed (fibre t) :=
  isClosed_eq continuous_h continuous_const

theorem nonempty_fibre (t : ℝ) : (fibre t).Nonempty :=
  ⟨(Classical.arbitrary Rank, t, 0), rfl⟩

theorem disjoint_fibres : Disjoint (fibre 0) (fibre 1) :=
  disjoint_left.mpr fun _ h0 h1 ↦ zero_ne_one (Eq.trans (Eq.symm h0) h1)

theorem no_clopen :
    ¬ ∃ C : Set Space, IsClopen C ∧ fibre 0 ⊆ C ∧ Disjoint C (fibre 1) := by
  rintro ⟨C, hc, h0, h1⟩
  exact no_separator C hc.isOpen hc.isClosed.isOpen_compl h0 h1

/-- The single-fibre quotient. -/
abbrev Single := CollapseOne Space (fibre 0)

/-- The two-fibre quotient. -/
abbrev Double := CollapseTwo Space (fibre 0) (fibre 1)

namespace Single

instance : Nonempty Single := ⟨.pt⟩

instance : Nontrivial Single := by
  obtain ⟨x, hx⟩ := nonempty_fibre 1
  have h0 : x ∉ fibre 0 := disjoint_right.mp disjoint_fibres hx
  exact ⟨⟨.pt, .of ⟨x, h0⟩, by intro h; cases h⟩⟩

instance : T2Space Single :=
  t2Space_collapseOne (isClosed_fibre 0) (nonempty_fibre 0)

instance : PerfectlyNormalSpace Single :=
  perfectlyNormalSpace_collapseOne (isClosed_fibre 0) (nonempty_fibre 0)

instance : ScatteredSpace Single := scatteredSpace_collapseOne (isClosed_fibre 0)

instance : TotallySeparatedSpace Single := totallySeparatedSpace_collapseOne (isClosed_fibre 0)

theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace Single :=
  not_zeroDimensionalSpace_collapseOne (isClosed_fibre 1) disjoint_fibres no_clopen

end Single

namespace Double

instance : Nonempty Double := ⟨.ptA⟩

instance : Nontrivial Double := ⟨⟨.ptA, .ptB, by intro h; cases h⟩⟩

instance : T2Space Double :=
  t2Space_collapseTwo (isClosed_fibre 0) (isClosed_fibre 1)
    disjoint_fibres (nonempty_fibre 0) (nonempty_fibre 1)

instance : PerfectlyNormalSpace Double :=
  perfectlyNormalSpace_collapseTwo (isClosed_fibre 0) (isClosed_fibre 1)
    disjoint_fibres (nonempty_fibre 0) (nonempty_fibre 1)

instance : ScatteredSpace Double :=
  scatteredSpace_collapseTwo (isClosed_fibre 0) (isClosed_fibre 1)
    disjoint_fibres (nonempty_fibre 0) (nonempty_fibre 1)

theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace Double :=
  not_totallySeparatedSpace_collapseTwo disjoint_fibres no_clopen

end Double

end TopologyByExample.Scatter
