/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.WingOneTwo
public import TopologyByExample.Theorems.HigmanCores.WingThreeFour
public import TopologyByExample.Theorems.HigmanCores.WingFiveSix
public import TopologyByExample.Theorems.HigmanCores.WingSevenEight
public import TopologyByExample.Theorems.HigmanCores.WingNineTen
import Mathlib.Tactic.FinCases

/-!
# Fixed points on the eleven Higman orders

The fixed-point argument for a contracted cylinder diagram can use
either wing. Here all ten modified orders and the original order are
treated together.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

theorem wing_fixed (i : Fin 11) : OrderFixedPointProperty (wing i).Space := by
  fin_cases i
  · exact FirstWing.fixed
  · exact fixed_one
  · exact fixed_two
  · exact fixed_three
  · exact fixed_four
  · exact fixed_five
  · exact fixed_six
  · exact fixed_seven
  · exact fixed_eight
  · exact fixed_nine
  · exact fixed_ten

end TopologyByExample.FinitePoset.HigmanCores
