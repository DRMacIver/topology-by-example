/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Panels
public import TopologyByExample.Theorems.FixedPointSweep.Seams
import Mathlib.Tactic.Abel
import Mathlib.Topology.Baire.CompleteMetrizable
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Regular offsets for two heights on the same vertical

Record the difference of the station coordinates and the two normal
coordinates. For a graph given by finitely many affine formulas, almost
any choice in the sense of an open dense set gives isolated crossings
where just one formula can occur.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

open Sweep (Rules)
open Module

/-- The three equations for a contact at a common station in the panel. -/
def offset (x y : V) : V := (x.1 - y.1, x.2.1, y.2.1)

/-- The linear part of the offset on the graph of an affine rule. -/
def test (A : V →ₗ[ℝ] V) : V →ₗ[ℝ] V where
  toFun x := offset x (A x)
  map_add' x y := by
    simp only [offset, map_add, Prod.fst_add, Prod.snd_add, Prod.mk_add_mk]
    congr 1
    abel
  map_smul' t x := by simp [offset, mul_sub]

theorem offset_affine (A : V →ₗ[ℝ] V) (b x : V) :
    offset x (A x + b) = test A x + offset 0 b := by
  simp [offset, test]
  abel

private theorem injective_offset (A : V →ₗ[ℝ] V) (b : V) :
    ∃ U : Set V, IsOpen U ∧ Dense U ∧
      ∀ x, offset x (A x + b) ∈ U → Injective (test A) := by
  by_cases h : Surjective (test A)
  · exact ⟨univ, isOpen_univ, dense_univ, fun _ _ ↦
      (LinearMap.injective_iff_surjective_of_finrank_eq_finrank rfl).mpr h⟩
  have hl : finrank ℝ (LinearMap.range (test A)) < finrank ℝ V :=
    (LinearMap.range (test A)).finrank_le.lt_of_ne fun e ↦
      h (LinearMap.range_eq_top.mp (Submodule.eq_top_of_finrank_eq e))
  obtain ⟨ho, hd⟩ := Sweep.generic_miss (offset 0 b) hl
  refine ⟨_, ho, hd, fun x hx ↦ (hx ⟨x, ?_⟩).elim⟩
  rw [offset_affine, add_sub_cancel_right]
private theorem seam (a b : (V →ₗ[ℝ] V) × V) :
    ∃ U : Set V, IsOpen U ∧ Dense U ∧
      ∀ x, offset x (a.1 x + a.2) ∈ U → a.1 x + a.2 = b.1 x + b.2 → a = b := by
  let A := test a.1
  let t := offset 0 a.2
  obtain ⟨U, ho, hd, hu⟩ :=
    Sweep.miss_equality (A + a.1 - a.1, t + a.2 - a.2) (A + b.1 - a.1, t + b.2 - a.2)
  refine ⟨U, ho, hd, fun x hx eq ↦ ?_⟩
  have hh : A x + t ∈ U := by rwa [offset_affine] at hx
  have e := hu x (by simpa using hh) (by
    simp only [LinearMap.sub_apply, LinearMap.add_apply]
    calc
      _ = A x + t + (a.1 x + a.2) - (a.1 x + a.2) := by abel
      _ = A x + t + (b.1 x + b.2) - (a.1 x + a.2) := by rw [eq]
      _ = _ := by abel)
  simp only [Prod.mk.injEq, sub_left_inj, add_right_inj] at e
  exact Prod.ext e.1 e.2

/-- Generic offsets have a single affine germ at each preimage, with
nonsingular linear part for the three offset equations. -/
theorem generic_offset {H : V → V} (hc : Continuous H) (hr : Rules univ H) :
    ∃ U : Set V, IsOpen U ∧ Dense U ∧
      ∀ x, offset x (H x) ∈ U → ∃ (A : V →ₗ[ℝ] V) (b : V),
        Injective (test A) ∧ ∀ᶠ z in 𝓝 x, H z = A z + b := by
  obtain ⟨F, hF, h⟩ := hr
  let := hF.to_subtype
  choose W ho hd hw using fun a : F ↦ injective_offset a.val.1 a.val.2
  choose S hs hs' he using fun ab : F × F ↦ seam ab.1.val ab.2.val
  refine ⟨(⋂ a, W a) ∩ ⋂ ab, S ab, (isOpen_iInter_of_finite ho).inter
    (isOpen_iInter_of_finite hs), (dense_iInter_of_isOpen ho hd).inter_of_isOpen_left
      (dense_iInter_of_isOpen hs hs') (isOpen_iInter_of_finite ho), fun x hx ↦ ?_⟩
  obtain ⟨a, ha, ea⟩ := h x (mem_univ _)
  rw [ea] at hx
  refine ⟨a.1, a.2, hw ⟨a, ha⟩ x (mem_iInter.mp hx.1 _), ?_⟩
  filter_upwards [Rules.eventually_same hF hc x] with y hy
  obtain ⟨b, hb, eb⟩ := h y (mem_univ _)
  have e : a = b := he (⟨a, ha⟩, ⟨b, hb⟩) x (mem_iInter.mp hx.2 _) (ea.symm.trans (hy b hb eb))
  rwa [e]

assert_standard_axioms generic_offset

end TopologyByExample.FixedPointIndex.StationContacts
