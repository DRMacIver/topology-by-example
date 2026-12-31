/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.Gaps
public import TopologyByExample.Forcing.FreeTower.Parts
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Definability.Choice

/-!
# Bounding the first image vertices above each cut

For an embedded relation with only countable antichains, the first vertices
above a cut pull back to an antichain. One function bounds all these sets
of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open FreeBranches FreePoset FreeTower

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {W S T e β y : ZFSet.{u}}

local notation "O" => aleph1In V

/-- The vertex is above the cut and has no predecessor strictly above the cut. -/
def First (W T β y : ZFSet.{u}) : Prop :=
  β ∈ y ∧ ∀ z ∈ W, β ∈ z → ZFSet.pair z y ∉ T

/-- A bound for all first vertices of the image at each cut. -/
def Controls (W T e f : ZFSet.{u}) : Prop :=
  ∀ β ∈ W, ∀ y ∈ ran e, First W T β y → y ∈ apply f β

private theorem bound_first (hs : Thin V S) (ha : BoundedAnti V S) (ht : T ∈ V)
    (he : e ∈ V) (h : Embeds V S e T) (hb : β ∈ O) :
    ∃ γ ∈ O, ∀ y ∈ ran e, First O T β y → y ∈ γ := by
  have hw := aleph1In_mem (M := V)
  have hm := trans hw hb
  let A := ZFSet.sep (fun a ↦ ∃ y ∈ O, ZFSet.pair a y ∈ e ∧ First O T β y) O
  have hA : A ∈ V := sep_mem_of_definable (by unfold First; zfdef) hw
  obtain ⟨δ, hd, hsub⟩ := ha A hA ZFSet.sep_subset (fun a ha b hb he ↦ by
    obtain ⟨-, x, hx, hax, hx', -⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨-, y, -, hby, -, hy⟩ := ZFSet.mem_sep.mp hb
    exact hy x hx hx' ((h.step hax hby (hs.lt _ _ he)).2 he))
  let B := ZFSet.sep (First O T β) (ran e)
  have hB : B ∈ V := sep_mem_of_definable (by unfold First; zfdef) (ran_mem he)
  have hbO : ran e ⊆ O := by
    intro y hy
    obtain ⟨a, he⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (h.sub he)).2
  have hc : IsCountableIn V B := by
    refine isCountableIn_of_injective hB (trans hw hd) (isCountableIn_of_mem_aleph1In hd)
      (R := fun a y ↦ ZFSet.pair a y ∈ e) (by zfdef) (fun y hy ↦ ?_)
      fun a _ y _ z _ h₁ h₂ ↦ h.func.2 _ _ _ h₁ h₂
    obtain ⟨hyr, hf⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨a, h'⟩ := mem_ran.mp hyr
    exact ⟨a, hsub (ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (h.sub h')).1,
      y, hbO hyr, h', hf⟩), h'⟩
  obtain ⟨γ, hg, hg'⟩ := exists_bound_of_isCountableIn_aleph1 hB
    (fun _ h ↦ hbO (ZFSet.mem_sep.mp h).1) hc
  exact ⟨_, hg, fun y hy h ↦ hg' y (ZFSet.mem_sep.mpr ⟨hy, h⟩)⟩

theorem exists_control (hs : Thin V S) (ha : BoundedAnti V S) (ht : T ∈ V)
    (he : e ∈ V) (h : Embeds V S e T) :
    ∃ f ∈ V, ZFSet.IsFunc O O f ∧ Controls O T e f := by
  have hw := aleph1In_mem (M := V)
  exact exists_selector_of_definable hw hw
    (P := fun β γ ↦ ∀ y ∈ ran e, First O T β y → y ∈ γ)
    (by unfold First; zfdef) fun β hb ↦ bound_first hs ha ht he h hb

end TopologyByExample.Forcing.TraceForest
