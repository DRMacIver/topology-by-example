/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Small
public import TopologyByExample.Theorems.SplitLuzin.Generated
public import TopologyByExample.Theorems.BooleanLuzin.Dense
public import TopologyByExample.Theorems.BooleanLuzin.Powers
import TopologyByExample.Spaces.MichaelConcentration

/-!
# A dense Luzin subgroup with Rothberger finite powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

open BooleanTrace BooleanLuzin LuzinPair CoverGames

/-- The generic sequence itself has ω-Rothberger range. -/
theorem range_selection {x : OmegaOne → ℝ} (hx : TailGeneric x) :
    Wins .omega .one .sequence (range x) := by
  have h : HasOpenShadows (Subtype.val : range x → ℝ) := by
    intro U hu y hy
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    exact ⟨V, hv, subset_closure hy, Subset.rfl⟩
  refine Single.omega fun n ↦ single_of_generic hx Subtype.val_injective ?_ h n
  rintro _ ⟨y, rfl⟩
  exact y.property

/-- A generic sequence of reals generates an ω-Rothberger subgroup. -/
theorem group_selection {x : OmegaOne → ℝ} (hx : TailGeneric x) :
    Wins .omega .one .sequence (group x) := by
  have h := generated (f := (Subtype.val : range x → ℝ)) continuous_subtypeVal
    (range_selection hx)
  rwa [Subtype.range_coe] at h

/-- A dense additive subgroup of the real line with a Luzin underlying
set and the Rothberger property in every finite power. -/
structure Data where
  /-- The underlying group of labels. -/
  H : AddSubgroup ℝ
  /-- Genericity gives the Luzin property for the group itself. -/
  small : IsLuzinSet (H : Set ℝ)
  /-- Every ordinary open interval meets it uncountably. -/
  large : ∀ U : Set ℝ, IsOpen U → U.Nonempty → ¬ ((H : Set ℝ) ∩ U).Countable
  /-- The Rothberger selection principle for ω-covers. -/
  selection : Wins .omega .one .sequence H

/-- Under CH some additive subgroup of the real line is Luzin, meets every nonempty open
set uncountably, and is ω-Rothberger. -/
theorem exists_group (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty Data := by
  obtain ⟨x, hx, ht⟩ := exists_dense_generic ℝ hCH
  refine ⟨⟨group x, luzin hx, fun U ho hn hc ↦ ?_, group_selection hx⟩⟩
  obtain ⟨a, ha⟩ := MichaelModification.eventually_avoids hx (LuzinCH.isMeagre_of_countable hc)
  obtain ⟨b, hb, hm⟩ := ht U ho hn a
  exact ha b hb ⟨generator x b, hm⟩

end TopologyByExample.SplitLuzin
