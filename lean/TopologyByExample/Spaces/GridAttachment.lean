/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointAttachment
public import TopologyByExample.Spaces.RationalGrid
public import TopologyByExample.Spaces.WeakComb

/-!
# Countable attachments of rational grids

Joining a sequence of grids to a central grid at a single point or along a
convergent sequence gives two meagre examples with different convergence properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter TopologicalSpace

namespace TopologyByExample.GridAttachment

local notation "G" => RationalGrid.Space false

/-- The horizontal axis of a rational grid. -/
def axis (t : ℝ) : G := ⟨(t,0),Or.inl (Or.inr ⟨0,Rat.cast_zero⟩)⟩

/-- The origin. -/
def o : G := axis 0

theorem continuous_axis : Continuous axis := by unfold axis; fun_prop

theorem axis_ne {t : ℝ} (h : t ≠ 0) : axis t ≠ o := fun e ↦
  h (congrArg (fun z : G ↦ z.val.1) e)

/-- A sequence of distinct points approaching the origin. -/
def marks (n : ℕ) : G := axis (WeakComb.mark n)

theorem marks_ne (n : ℕ) : marks n ≠ o := axis_ne (WeakComb.mark_pos n).ne'

theorem marks_tendsto : Tendsto marks atTop (𝓝 o) :=
  (continuous_axis.tendsto 0).comp (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
/-- Use the marked points on the horizontal axis. -/
abbrev seed : PointAttachment.Seed where
  carrier := G
  origin := o
  seq := marks
  ne := marks_ne
  lim := marks_tendsto

/-- Copies attached at the terms of a convergent sequence. -/
abbrev Comb := PointAttachment.Comb seed

/-- Copies attached at a single point. -/
abbrev Bouquet := PointAttachment.Bouquet seed

theorem comb_not_frechet : ¬ FrechetUrysohnSpace Comb := PointAttachment.comb_not_frechet

theorem bouquet_frechet : FrechetUrysohnSpace Bouquet := PointAttachment.bouquet_frechet

theorem bouquet_not_first : ¬ FirstCountableTopology Bouquet := PointAttachment.bouquet_not_first

theorem meagre {m : ℕ → seed.carrier} :
    IsMeagre (univ : Set (PointAttachment.Space (seed := seed) m)) :=
  PointAttachment.meagre (seed := seed) (RationalGrid.meagre false)

end TopologyByExample.GridAttachment
