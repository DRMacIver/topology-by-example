/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Region
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.UnitInterval

/-!
# Embedding the two coordinates in the interval

Use the ternary embedding on the horizontal Cantor space. Send the
vertical convergent sequence to the binary sequences with at most one
digit on, then use the same ternary embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

open scoped unitInterval OnePoint

/-- Read a binary sequence as a ternary expansion with digits zero and two. -/
def ternary (x : Bits) : I :=
  ⟨(cantorSetHomeomorphNatToBool.symm x).val,
    cantorSet_subset_unitInterval (cantorSetHomeomorphNatToBool.symm x).property⟩

theorem continuous_ternary : Continuous ternary :=
  (continuous_subtypeVal.comp cantorSetHomeomorphNatToBool.symm.continuous).subtype_mk _

theorem injective_ternary : Injective ternary := by
  intro x y h
  have he := congrArg (fun t : I ↦ t.val) h
  exact cantorSetHomeomorphNatToBool.symm.injective (Subtype.ext he)

/-- The characteristic sequence of a singleton or of the empty set. -/
def heights (z : Height) : Bits := fun n ↦ ({(n : Height)} : Set Height).boolIndicator z

theorem continuous_heights : Continuous heights :=
  continuous_pi fun n ↦ (continuous_boolIndicator_iff_isClopen _).mpr (height_clopen n)

theorem heights_eq {z : Height} {n : ℕ} : heights z n = true ↔ z = n :=
  (Set.mem_iff_boolIndicator _ _).symm

theorem injective_heights : Injective heights := by
  intro x y h
  have hm (n : ℕ) : x = n ↔ y = n := by rw [← heights_eq, ← heights_eq, h]
  by_cases hx : x = ∞
  · by_cases hy : y = ∞
    · exact hx.trans hy.symm
    obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.mp hy
    exact ((hm n).mpr hn.symm).trans hn
  obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.mp hx
  exact hn.symm.trans ((hm n).mp hn.symm).symm

end TopologyByExample.MichaelMaps
