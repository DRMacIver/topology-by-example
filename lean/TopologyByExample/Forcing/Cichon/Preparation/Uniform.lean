/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Fresh
public import TopologyByExample.Forcing.Cichon.Preparation.Profile
public import TopologyByExample.Forcing.Cichon.Preparation.Schedule

/-!
# Uniform projections of conditions on a finite root

Refine the projection of each condition to decide positive intersection rates.
Thin the family twice to make the ground colors and then the rates constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I L ι : Type u} [Zero L] {d : Layout I} {E : Engine d L}
variable {v t : Window d} {r : Set I} {κ : Cardinal.{u}} {strict : Bool}

/-- The data obtained after passing to a homogeneous subfamily. -/
structure Uniform (h : Band v t r) (F : ∀ i, (E.atStep i).Profile κ strict)
    (p : ι → Assignment I L) (w : ι → E.Val v) (n : I → ℕ) : Prop where
  /-- Every chosen Boolean value is positive. -/
  positive : ∀ j, w j ≠ ⊥
  /-- It refines the projected condition. -/
  below : ∀ j, w j ≤ E.basic v (p j)
  /-- All the labels at a root coordinate have the same color. -/
  key : ∀ i ∈ r, ∀ j k, (F i).key (p j i) = (F i).key (p k i)
  /-- It forces the common rate to hold at every root coordinate. -/
  rate : ∀ i, ∀ hi : i ∈ r, ∀ j, w j ≤ E.emb (h.before i hi) ((F i).weight (p j i) (n i))

private theorem select_rates (h : Band v t r) (F : ∀ i, (E.atStep i).Profile κ strict)
    (p : Assignment I L) :
    ∃ (w : E.Val v) (n : I → ℕ), w ≠ ⊥ ∧ w ≤ E.basic v p ∧
      ∀ i, ∀ hi : i ∈ r, w ≤ E.emb (h.before i hi) ((F i).weight (p i) (n i)) := by
  classical
  let a (i : I) (m : ℕ) :=
    if hi : i ∈ r then E.emb (h.before i hi) ((F i).weight (p i) m) else ⊤
  have hall (i : I) (hi : i ∈ h.finite.toFinset) : E.basic v p ≤ ⨆ m, a i m := by
    have hi' := h.finite.mem_toFinset.mp hi
    simp only [a, dite_eq_left hi', ← map_iSup, (F i).total, map_top, le_top]
  obtain ⟨w, hw, hwp, n, hn⟩ :=
    choose_finite _ (E.basic v p) (E.basic_ne_bot _ _) a hall
  refine ⟨w, n, hw, hwp, fun i hi => ?_⟩
  simpa only [a, dite_eq_left hi] using hn i (h.finite.mem_toFinset.mpr hi)

theorem select_uniform (h : Band v t r) (F : ∀ i, (E.atStep i).Profile κ strict)
    (p : ι → Assignment I L) (hκ : κ.IsRegular) (hu : ℵ₀ < κ) {J : Set ι} (hJ : κ ≤ #J) :
    ∃ K ⊆ J, κ ≤ #K ∧ ∃ (w : K → E.Val v) (n : I → ℕ),
      Uniform h F (fun j : K => p j) w n := by
  choose w n hw hp hr using fun j => select_rates h F (p j)
  obtain ⟨M, hM, hsize, hkey⟩ := Thinning.homogeneous hκ hu hJ h.finite
    (fun j i => (F i).key (p j i)) (fun i _ => lt_of_le_of_lt
      (mk_le_mk_of_subset (by
        rintro _ ⟨j, _, rfl⟩
        exact ⟨p j i, rfl⟩)) (F i).few)
  obtain ⟨K, hK, hcard, hrate⟩ := Thinning.homogeneous hκ hu hsize h.finite
    (fun j i => ULift.up (n j i) : ι → I → ULift.{u} ℕ)
    (fun _ _ => mk_le_aleph0.trans_lt hu)
  obtain ⟨j⟩ := mk_ne_zero_iff.mp (ne_of_gt ((aleph0_pos.trans hu).trans_le hcard))
  refine ⟨K, hK.trans hM, hcard, fun k => w k, n j,
    fun k => hw k, fun k => hp k, fun i hi l k => ?_, fun i hi k => ?_⟩
  · exact hkey _ (hK l.property) _ (hK k.property) i hi
  · have he : n j i = n k i := congrArg ULift.down (hrate _ j.property _ k.property i hi)
    rw [he]
    exact hr k i hi

end TopologyByExample.Forcing.Preparation.Engine
