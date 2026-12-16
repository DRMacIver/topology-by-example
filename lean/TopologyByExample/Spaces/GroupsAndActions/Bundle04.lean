/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Nat.Log
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.LowerUpperTopology
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle04

/-!
# `TopologyByExample.Spaces.GroupsAndActions.Bundle04`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.RigidDendrite
section _Consolidated_001

/-!
# A rigid compact Polish dendrite and its open root-deleted subspace

This file defines two landmark Polish spaces populating the rigid (`RigidSpace`) sector of the
thirty-one-property Polish spaces study:

* `TopologyByExample.RigidDendrite`: a compact Polish dendrite constructed directly as a closed
  subset of the Hilbert cube `ℕ → unitInterval` with a dense set of branch points of pairwise
  distinct finite orders `k + 3` (`k ∈ ℕ`). It is compact, contractible, locally connected, has
  the fixed-point property, has a countable dispersion set, has covering dimension at most `1`,
  is rigid, is not homogeneous, has no isolated points, and does not embed into `ℝ`.
* `TopologyByExample.OpenRigidDendrite`: the open subspace `{x : RigidDendrite // x ≠ root}`
  obtained by deleting the root endpoint. It is a non-compact, locally compact, σ-compact,
  contractible, locally connected Polish space without the fixed-point property that retains a
  countable dispersion set, covering dimension at most `1`, rigidity, and non-embeddability in `ℝ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample

namespace RigidDendriteConstruction

/-! ### Dyadic and non-dyadic rationals in `(0, 1)` -/

/-- The `m`-th dyadic rational in `(0, 1)`, enumerating `(2a + 1) / 2^(r + 1)` bijectively. -/
def dyadic (m : ℕ) : ℝ :=
  let r := Nat.log 2 (m + 1)
  let a := m + 1 - 2 ^ r
  ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1)

private theorem dyadic_pos (m : ℕ) : 0 < dyadic m := by
  unfold dyadic
  positivity

private theorem dyadic_lt_one (m : ℕ) : dyadic m < 1 := by
  unfold dyadic
  dsimp only
  set r := Nat.log 2 (m + 1)
  have h1 : 2 ^ r ≤ m + 1 := Nat.pow_log_le_self 2 (Nat.succ_ne_zero m)
  have h2 : m + 1 < 2 ^ (r + 1) := Nat.lt_pow_succ_log_self (by norm_num) (m + 1)
  have ha : 2 * (m + 1 - 2 ^ r) + 1 < 2 ^ (r + 1) := by
    have hp : 2 ^ (r + 1) = 2 * 2 ^ r := by ring
    omega
  have hpos : (0 : ℝ) < (2 : ℝ) ^ (r + 1) := by positivity
  rw [div_lt_one hpos]
  exact_mod_cast ha

private theorem dyadic_eq_of_parts (r a : ℕ) (ha : a < 2 ^ r) :
    dyadic (2 ^ r + a - 1) = ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) := by
  have hpos : 1 ≤ 2 ^ r := Nat.one_le_pow r 2 (by norm_num)
  have hm : 2 ^ r + a - 1 + 1 = 2 ^ r + a := by omega
  have hlog : Nat.log 2 (2 ^ r + a) = r := by
    apply le_antisymm
    · exact Nat.lt_succ_iff.1 (Nat.log_lt_of_lt_pow (by omega) (by
        have : 2 ^ (r + 1) = 2 ^ r + 2 ^ r := by ring
        omega))
    · exact Nat.le_log_of_pow_le (by norm_num) (by omega)
  simp only [dyadic, hm, hlog, Nat.add_sub_cancel_left]

private theorem dyadic_injective : Injective dyadic := by
  intro m₁ m₂ h
  simp only [dyadic] at h
  set r₁ := Nat.log 2 (m₁ + 1)
  set r₂ := Nat.log 2 (m₂ + 1)
  set a₁ := m₁ + 1 - 2 ^ r₁
  set a₂ := m₂ + 1 - 2 ^ r₂
  have hle1 : 2 ^ r₁ ≤ m₁ + 1 := Nat.pow_log_le_self 2 (Nat.succ_ne_zero m₁)
  have hle2 : 2 ^ r₂ ≤ m₂ + 1 := Nat.pow_log_le_self 2 (Nat.succ_ne_zero m₂)
  have hp1 : (0 : ℝ) < (2 : ℝ) ^ (r₁ + 1) := by positivity
  have hp2 : (0 : ℝ) < (2 : ℝ) ^ (r₂ + 1) := by positivity
  have hcrossR : ((2 * a₁ + 1 : ℕ) : ℝ) * (2 : ℝ) ^ (r₂ + 1) =
      ((2 * a₂ + 1 : ℕ) : ℝ) * (2 : ℝ) ^ (r₁ + 1) := by
    rwa [div_eq_div_iff hp1.ne' hp2.ne'] at h
  have hcross : (2 * a₁ + 1) * 2 ^ (r₂ + 1) = (2 * a₂ + 1) * 2 ^ (r₁ + 1) := by
    exact_mod_cast hcrossR
  have hr : r₁ = r₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hpow : 2 ^ (r₂ + 1) = 2 ^ (r₁ + 1) * 2 ^ (r₂ - r₁) := by
        rw [← pow_add]; congr 1; omega
      rw [hpow] at hcross
      have hcancel : (2 * a₁ + 1) * 2 ^ (r₂ - r₁) = 2 * a₂ + 1 := by
        have hmul : ((2 * a₁ + 1) * 2 ^ (r₂ - r₁)) * 2 ^ (r₁ + 1) =
            (2 * a₂ + 1) * 2 ^ (r₁ + 1) := by
          calc ((2 * a₁ + 1) * 2 ^ (r₂ - r₁)) * 2 ^ (r₁ + 1)
              = (2 * a₁ + 1) * (2 ^ (r₁ + 1) * 2 ^ (r₂ - r₁)) := by ring
            _ = (2 * a₂ + 1) * 2 ^ (r₁ + 1) := hcross
        exact Nat.eq_of_mul_eq_mul_right (by positivity) hmul
      have h2dvd : 2 ∣ 2 ^ (r₂ - r₁) := dvd_pow_self 2 (by omega)
      have heven : 2 ∣ 2 * a₂ + 1 := hcancel ▸ dvd_mul_of_dvd_right h2dvd _
      omega
    · have hpow : 2 ^ (r₁ + 1) = 2 ^ (r₂ + 1) * 2 ^ (r₁ - r₂) := by
        rw [← pow_add]; congr 1; omega
      rw [hpow] at hcross
      have hcancel : 2 * a₁ + 1 = (2 * a₂ + 1) * 2 ^ (r₁ - r₂) := by
        have hmul : (2 * a₁ + 1) * 2 ^ (r₂ + 1) =
            ((2 * a₂ + 1) * 2 ^ (r₁ - r₂)) * 2 ^ (r₂ + 1) := by
          calc (2 * a₁ + 1) * 2 ^ (r₂ + 1)
              = (2 * a₂ + 1) * (2 ^ (r₂ + 1) * 2 ^ (r₁ - r₂)) := hcross
            _ = ((2 * a₂ + 1) * 2 ^ (r₁ - r₂)) * 2 ^ (r₂ + 1) := by ring
        exact Nat.eq_of_mul_eq_mul_right (by positivity) hmul
      have h2dvd : 2 ∣ 2 ^ (r₁ - r₂) := dvd_pow_self 2 (by omega)
      have heven : 2 ∣ 2 * a₁ + 1 := hcancel.symm ▸ dvd_mul_of_dvd_right h2dvd _
      omega
  rw [hr] at hcross
  have ha : 2 * a₁ + 1 = 2 * a₂ + 1 := Nat.eq_of_mul_eq_mul_right (by positivity) hcross
  have haeq : a₁ = a₂ := by omega
  have h2eq : 2 ^ r₁ = 2 ^ r₂ := congrArg (2 ^ ·) hr
  omega

private theorem exists_dyadic_btwn {u v : ℝ} (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1) :
    ∃ m : ℕ, u < dyadic m ∧ dyadic m < v := by
  have hpos : 0 < v - u := by linarith
  obtain ⟨r, hr⟩ := exists_pow_lt_of_lt_one hpos (show (1 / 2 : ℝ) < 1 by norm_num)
  have hr' : (1 : ℝ) / (2 : ℝ) ^ r < v - u := by simpa [one_div_pow] using hr
  have h2r : (0 : ℝ) < (2 : ℝ) ^ r := by positivity
  let a : ℕ := Nat.floor (u * (2 : ℝ) ^ r)
  have ha1 : (a : ℝ) ≤ u * (2 : ℝ) ^ r := Nat.floor_le (by positivity)
  have ha2 : u * (2 : ℝ) ^ r < (a : ℝ) + 1 := Nat.lt_floor_add_one _
  have hal : (a : ℝ) / (2 : ℝ) ^ r ≤ u := (div_le_iff₀ h2r).2 ha1
  have har : u < ((a : ℝ) + 1) / (2 : ℝ) ^ r := (lt_div_iff₀ h2r).2 ha2
  have ha_lt : a < 2 ^ r := by
    have : (a : ℝ) < (2 : ℝ) ^ r := by nlinarith
    exact_mod_cast this
  have hhalf : (1 : ℝ) / (2 : ℝ) ^ (r + 1) < (1 : ℝ) / (2 : ℝ) ^ r := by
    rw [pow_succ]
    exact div_lt_div_of_pos_left zero_lt_one h2r (by linarith)
  by_cases hmid : u < ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1)
  · refine ⟨2 ^ r + a - 1, ?_, ?_⟩
    · rw [dyadic_eq_of_parts r a ha_lt]; exact hmid
    · rw [dyadic_eq_of_parts r a ha_lt]
      have heq : ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) =
          (a : ℝ) / (2 : ℝ) ^ r + 1 / (2 : ℝ) ^ (r + 1) := by
        push_cast; rw [pow_succ]; field_simp
      linarith
  · push Not at hmid
    have ha1_lt : a + 1 < 2 ^ r := by
      have h1 : ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) + 1 / (2 : ℝ) ^ (r + 1) =
          ((a : ℝ) + 1) / (2 : ℝ) ^ r := by
        push_cast; rw [pow_succ]; field_simp; ring
      have hlt1 : ((a : ℝ) + 1) / (2 : ℝ) ^ r < 1 := by linarith
      have : ((a + 1 : ℕ) : ℝ) < (2 : ℝ) ^ r := by
        push_cast; exact (div_lt_one h2r).1 hlt1
      exact_mod_cast this
    refine ⟨2 ^ r + (a + 1) - 1, ?_, ?_⟩
    · rw [dyadic_eq_of_parts r (a + 1) ha1_lt]
      have heq : ((2 * (a + 1) + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) =
          ((a : ℝ) + 1) / (2 : ℝ) ^ r + 1 / (2 : ℝ) ^ (r + 1) := by
        push_cast; rw [pow_succ]; field_simp
      have hp : (0 : ℝ) < 1 / (2 : ℝ) ^ (r + 1) := by positivity
      linarith
    · rw [dyadic_eq_of_parts r (a + 1) ha1_lt]
      have heq : ((2 * (a + 1) + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) =
          ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) + 1 / (2 : ℝ) ^ r := by
        push_cast; rw [pow_succ]; field_simp; ring
      linarith

/-- Non-dyadic rationals `(3j + 1) / (3 * 2^k)`, dense in `(0, 1)` and disjoint from `dyadic`. -/
private def nonDyadic (j k : ℕ) : ℝ :=
  ((3 * j + 1 : ℕ) : ℝ) / (3 * (2 : ℝ) ^ k)

private theorem nonDyadic_ne_dyadic (j k m : ℕ) : nonDyadic j k ≠ dyadic m := by
  intro h
  simp only [nonDyadic, dyadic] at h
  set r := Nat.log 2 (m + 1)
  set a := m + 1 - 2 ^ r
  have hp1 : (0 : ℝ) < 3 * (2 : ℝ) ^ k := by positivity
  have hp2 : (0 : ℝ) < (2 : ℝ) ^ (r + 1) := by positivity
  have hcrossR : ((3 * j + 1 : ℕ) : ℝ) * (2 : ℝ) ^ (r + 1) =
      ((2 * a + 1 : ℕ) : ℝ) * (3 * (2 : ℝ) ^ k) := by
    rwa [div_eq_div_iff hp1.ne' hp2.ne'] at h
  have hcross : (3 * j + 1) * 2 ^ (r + 1) = (2 * a + 1) * (3 * 2 ^ k) := by
    exact_mod_cast hcrossR
  have h3dvd : 3 ∣ (3 * j + 1) * 2 ^ (r + 1) := by
    rw [hcross]
    exact ⟨(2 * a + 1) * 2 ^ k, by ring⟩
  have hcop : Nat.Coprime 3 (2 ^ (r + 1)) := Nat.Coprime.pow_right _ (by decide)
  have h3 : 3 ∣ 3 * j + 1 := hcop.dvd_of_dvd_mul_right h3dvd
  omega

private theorem exists_nonDyadic_btwn {u v : ℝ} (hu : 0 ≤ u) (huv : u < v) (_hv : v ≤ 1) :
    ∃ j k : ℕ, u < nonDyadic j k ∧ nonDyadic j k < v := by
  have hpos : 0 < v - u := by linarith
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hpos (show (1 / 2 : ℝ) < 1 by norm_num)
  have hk' : (1 : ℝ) / (2 : ℝ) ^ k < v - u := by simpa [one_div_pow] using hk
  have h2k : (0 : ℝ) < (2 : ℝ) ^ k := by positivity
  let j : ℕ := Nat.floor (u * (2 : ℝ) ^ k)
  have hj1 : (j : ℝ) / (2 : ℝ) ^ k ≤ u := (div_le_iff₀ h2k).2 (Nat.floor_le (by positivity))
  have hj2 : u < ((j : ℝ) + 1) / (2 : ℝ) ^ k := (lt_div_iff₀ h2k).2 (Nat.lt_floor_add_one _)
  by_cases hmid : u < nonDyadic j k
  · refine ⟨j, k, hmid, ?_⟩
    have heq : nonDyadic j k = (j : ℝ) / (2 : ℝ) ^ k + 1 / (3 * (2 : ℝ) ^ k) := by
      unfold nonDyadic; push_cast; field_simp
    have hlt : 1 / (3 * (2 : ℝ) ^ k) < 1 / (2 : ℝ) ^ k := by
      rw [div_lt_div_iff₀ (by positivity) h2k]; linarith
    linarith
  · push Not at hmid
    refine ⟨j + 1, k, ?_, ?_⟩
    · have heq : nonDyadic (j + 1) k = ((j : ℝ) + 1) / (2 : ℝ) ^ k + 1 / (3 * (2 : ℝ) ^ k) := by
        unfold nonDyadic; push_cast; field_simp
      have hp : (0 : ℝ) < 1 / (3 * (2 : ℝ) ^ k) := by positivity
      linarith
    · have heq : nonDyadic (j + 1) k = nonDyadic j k + 1 / (2 : ℝ) ^ k := by
        unfold nonDyadic; push_cast; field_simp; ring
      linarith

/-! ### Edge tree indexing -/

/-- Triangular number `k * (k + 1) / 2`. -/
def tri (k : ℕ) : ℕ := k * (k + 1) / 2

private theorem tri_succ (k : ℕ) : tri (k + 1) = tri k + (k + 1) := by
  unfold tri
  have h1 : 2 ∣ k * (k + 1) := (Nat.even_mul_succ_self k).two_dvd
  have h2 : 2 ∣ (k + 1) * (k + 1 + 1) := (Nat.even_mul_succ_self (k + 1)).two_dvd
  have hmul : (k + 1) * (k + 1 + 1) = k * (k + 1) + 2 * (k + 1) := by ring
  omega

private theorem le_tri_of_pos {k : ℕ} (hk : 1 ≤ k) : k ≤ tri k := by
  unfold tri
  have h : 2 * k ≤ k * (k + 1) := by nlinarith
  omega

/-- The `j`-th child edge attached at the `k`-th branch point (`0 ≤ j ≤ k`). -/
private def childEdge (k : ℕ) (j : Fin (k + 1)) : ℕ := 1 + tri k + j.val

private theorem childEdge_ne_zero (k : ℕ) (j : Fin (k + 1)) : childEdge k j ≠ 0 := by
  unfold childEdge; omega

private theorem tri_add_inj {k₁ k₂ j₁ j₂ : ℕ} (hj₁ : j₁ < k₁ + 1) (hj₂ : j₂ < k₂ + 1)
    (heq : tri k₁ + j₁ = tri k₂ + j₂) : k₁ = k₂ ∧ j₁ = j₂ := by
  have hmono : Monotone tri := monotone_nat_of_le_succ fun k ↦ by rw [tri_succ]; omega
  have hk : k₁ = k₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : tri (k₁ + 1) ≤ tri k₂ := hmono hlt
      rw [tri_succ] at h1
      omega
    · have h1 : tri (k₂ + 1) ≤ tri k₁ := hmono hgt
      rw [tri_succ] at h1
      omega
  subst hk
  exact ⟨rfl, by omega⟩

/-- Auxiliary decoder inverting `n ↦ tri k + j` from starting triangular index `k`. -/
def decodeTriAux (k n : ℕ) : ℕ × ℕ :=
  if n < k + 1 then (k, n) else decodeTriAux (k + 1) (n - (k + 1))
termination_by n

private theorem decodeTriAux_spec (k n : ℕ) :
    (decodeTriAux k n).2 < (decodeTriAux k n).1 + 1 ∧
      tri (decodeTriAux k n).1 + (decodeTriAux k n).2 = tri k + n := by
  induction n using Nat.strong_induction_on generalizing k with
  | ind n ih =>
    rw [decodeTriAux]
    by_cases h : n < k + 1
    · rw [ite_eq_left h]
      exact ⟨h, rfl⟩
    · rw [ite_eq_right h]
      have hlt : n - (k + 1) < n := by omega
      obtain ⟨h1, h2⟩ := ih (n - (k + 1)) hlt (k + 1)
      refine ⟨h1, ?_⟩
      rw [h2, tri_succ]
      omega

/-- Branch specification index of a nonzero edge `e ≥ 1`. -/
def branchOf (e : ℕ) : ℕ := (decodeTriAux 0 (e - 1)).1

/-- Child slot index `0 ≤ childIdx e ≤ branchOf e` of a nonzero edge `e ≥ 1`. -/
private def childIdx (e : ℕ) : ℕ := (decodeTriAux 0 (e - 1)).2

private theorem childIdx_lt (e : ℕ) : childIdx e < branchOf e + 1 :=
  (decodeTriAux_spec 0 (e - 1)).1

private theorem childEdge_decode {e : ℕ} (he : e ≠ 0) :
    childEdge (branchOf e) ⟨childIdx e, childIdx_lt e⟩ = e := by
  have hspec := (decodeTriAux_spec 0 (e - 1)).2
  have htri0 : tri 0 = 0 := rfl
  rw [htri0, Nat.zero_add] at hspec
  change 1 + tri (decodeTriAux 0 (e - 1)).1 + (decodeTriAux 0 (e - 1)).2 = e
  omega

private theorem branchOf_childEdge (k : ℕ) (j : Fin (k + 1)) :
    branchOf (childEdge k j) = k := by
  have hsub : childEdge k j - 1 = tri k + j.val := by unfold childEdge; omega
  have h1 := (decodeTriAux_spec 0 (childEdge k j - 1)).1
  have h2 := (decodeTriAux_spec 0 (childEdge k j - 1)).2
  have htri0 : tri 0 = 0 := rfl
  rw [htri0, Nat.zero_add, hsub] at h2
  unfold branchOf
  rw [hsub]
  exact (tri_add_inj (hsub ▸ h1) j.isLt h2).1

private theorem childIdx_childEdge (k : ℕ) (j : Fin (k + 1)) :
    childIdx (childEdge k j) = j.val := by
  have hsub : childEdge k j - 1 = tri k + j.val := by unfold childEdge; omega
  have h1 := (decodeTriAux_spec 0 (childEdge k j - 1)).1
  have h2 := (decodeTriAux_spec 0 (childEdge k j - 1)).2
  have htri0 : tri 0 = 0 := rfl
  rw [htri0, Nat.zero_add, hsub] at h2
  unfold childIdx
  rw [hsub]
  exact (tri_add_inj (hsub ▸ h1) j.isLt h2).2

private theorem childEdge_injective (k : ℕ) : Injective (childEdge k) := fun j₁ j₂ h ↦ by
  have := congrArg childIdx h
  rw [childIdx_childEdge, childIdx_childEdge] at this
  exact Fin.ext this

/-- Parent edge of branch specification `k`. -/
def branchParent (k : ℕ) : ℕ := (Nat.unpair k).1

/-- Dyadic slot index of branch specification `k`. -/
def branchSlot (k : ℕ) : ℕ := (Nat.unpair k).2

/-- Parent edge of edge `e` (defined as `0` for `e = 0`). -/
def parent (e : ℕ) : ℕ := if e = 0 then 0 else branchParent (branchOf e)

private theorem parent_childEdge (k : ℕ) (j : Fin (k + 1)) :
    parent (childEdge k j) = branchParent k := by
  simp only [parent, childEdge_ne_zero, ↓reduceIte, branchOf_childEdge]

private theorem parent_lt {e : ℕ} (he : e ≠ 0) : parent e < e := by
  simp only [parent, he, ↓reduceIte, branchParent]
  have h1 : (Nat.unpair (branchOf e)).1 ≤ branchOf e := Nat.unpair_left_le _
  have hdec : 1 + tri (branchOf e) + childIdx e = e := childEdge_decode he
  by_cases hk : branchOf e = 0
  · have htri0 : tri 0 = 0 := rfl
    have hunp0 : (Nat.unpair 0).1 = 0 := rfl
    rw [hk, hunp0]
    rw [hk, htri0] at hdec
    omega
  · have htri : branchOf e ≤ tri (branchOf e) := le_tri_of_pos (by omega)
    omega

/-- Length `(1 / 2) ^ e` of edge `e`. -/
def edgeLen (e : ℕ) : ℝ := (1 / 2 : ℝ) ^ e

private theorem edgeLen_zero : edgeLen 0 = 1 := by simp [edgeLen]

private theorem edgeLen_pos (e : ℕ) : 0 < edgeLen e := by unfold edgeLen; positivity

private theorem edgeLen_le_one (e : ℕ) : edgeLen e ≤ 1 := by
  unfold edgeLen
  exact pow_le_one₀ (by norm_num) (by norm_num)

private theorem summable_edgeLen : Summable edgeLen :=
  summable_geometric_of_lt_one (by norm_num) (by norm_num)

/-- Attachment coordinate of a branch specification `k` along its parent edge `branchParent k`. -/
def branchAttach (k : ℕ) : ℝ := dyadic (branchSlot k) * edgeLen (branchParent k)

private theorem branchAttach_pos (k : ℕ) : 0 < branchAttach k :=
  mul_pos (dyadic_pos _) (edgeLen_pos _)

private theorem branchAttach_lt (k : ℕ) : branchAttach k < edgeLen (branchParent k) :=
  mul_lt_of_lt_one_left (edgeLen_pos _) (dyadic_lt_one _)

/-- Attachment coordinate of edge `e` along `parent e`. -/
def attach (e : ℕ) : ℝ := branchAttach (branchOf e)

private theorem attach_childEdge (k : ℕ) (j : Fin (k + 1)) :
    attach (childEdge k j) = branchAttach k := by
  simp only [attach, branchOf_childEdge]

private theorem attach_pos (e : ℕ) : 0 < attach e := branchAttach_pos _

private theorem attach_lt_parent {e : ℕ} (he : e ≠ 0) : attach e < edgeLen (parent e) := by
  simp only [attach, parent, he, ↓reduceIte]
  exact branchAttach_lt _

private theorem branchOf_eq_of_parent_attach {e : ℕ} (he : e ≠ 0) {k : ℕ}
    (hp : parent e = branchParent k) (ha : attach e = branchAttach k) : branchOf e = k := by
  simp only [parent, he, ↓reduceIte] at hp
  simp only [attach, branchAttach] at ha
  rw [hp] at ha
  have hdy : dyadic (branchSlot (branchOf e)) = dyadic (branchSlot k) :=
    mul_right_cancel₀ (edgeLen_pos _).ne' ha
  have hslot : branchSlot (branchOf e) = branchSlot k := dyadic_injective hdy
  have hunp : Nat.unpair (branchOf e) = Nat.unpair k := Prod.ext hp hslot
  have hpair := congrArg (fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2) hunp
  simpa using hpair

/-! ### Ancestors in the rooted edge tree -/

/-- The finite set of all ancestors of edge `e` (including `e` itself and `0`). -/
private def ancestors (e : ℕ) : Finset ℕ :=
  if h : e = 0 then {0} else insert e (ancestors (parent e))
termination_by e
decreasing_by exact parent_lt h

/-- Proper ancestors of edge `e`. -/
private def strictAncestors (e : ℕ) : Finset ℕ := (ancestors e).erase e

private theorem mem_ancestors_self (e : ℕ) : e ∈ ancestors e := by
  rw [ancestors]
  by_cases h : e = 0
  · subst h; simp
  · rw [dite_eq_right h]; exact Finset.mem_insert_self _ _

private theorem le_of_mem_ancestors {a e : ℕ} (h : a ∈ ancestors e) : a ≤ e := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    rw [ancestors] at h
    by_cases h0 : e = 0
    · subst h0; simp only [↓reduceDIte, Finset.mem_singleton] at h; omega
    · rw [dite_eq_right h0, Finset.mem_insert] at h
      rcases h with rfl | h'
      · exact le_rfl
      · exact (ih (parent e) (parent_lt h0) h').trans (parent_lt h0).le

private theorem notMem_ancestors_parent {e : ℕ} (he : e ≠ 0) : e ∉ ancestors (parent e) :=
  fun h ↦ not_lt_of_ge (le_of_mem_ancestors h) (parent_lt he)

private theorem strictAncestors_zero : strictAncestors 0 = ∅ := by
  simp [strictAncestors, ancestors]

private theorem strictAncestors_eq_ancestors_parent {e : ℕ} (he : e ≠ 0) :
    strictAncestors e = ancestors (parent e) := by
  unfold strictAncestors
  rw [ancestors, dite_eq_right he, Finset.erase_insert (notMem_ancestors_parent he)]

private theorem zero_mem_ancestors (e : ℕ) : 0 ∈ ancestors e := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    rw [ancestors]
    by_cases h0 : e = 0
    · subst h0; simp
    · rw [dite_eq_right h0]
      exact Finset.mem_insert_of_mem (ih (parent e) (parent_lt h0))

private theorem ancestors_trans {a b c : ℕ} (hab : a ∈ ancestors b) (hbc : b ∈ ancestors c) :
    a ∈ ancestors c := by
  induction c using Nat.strong_induction_on with
  | ind c ih =>
    rw [ancestors] at hbc ⊢
    by_cases h0 : c = 0
    · subst h0
      simp only [↓reduceDIte, Finset.mem_singleton] at hbc ⊢
      subst hbc
      rw [ancestors] at hab
      simpa using hab
    · rw [dite_eq_right h0, Finset.mem_insert] at hbc
      rw [dite_eq_right h0]
      rcases hbc with rfl | hbc'
      · rw [ancestors, dite_eq_right h0] at hab
        exact hab
      · exact Finset.mem_insert_of_mem (ih (parent c) (parent_lt h0) hbc')

private theorem exists_child_of_strictAncestors {a e : ℕ} (h : a ∈ strictAncestors e) :
    ∃ c ∈ ancestors e, c ≠ 0 ∧ parent c = a := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    by_cases h0 : e = 0
    · subst h0; simp [strictAncestors_zero] at h
    · rw [strictAncestors_eq_ancestors_parent h0] at h
      by_cases hpe : a = parent e
      · exact ⟨e, mem_ancestors_self e, h0, hpe.symm⟩
      · have hstrict : a ∈ strictAncestors (parent e) :=
          Finset.mem_erase.2 ⟨hpe, h⟩
        obtain ⟨c, hc, hc0, hpc⟩ := ih (parent e) (parent_lt h0) hstrict
        exact ⟨c, ancestors_trans hc (by
          rw [ancestors, dite_eq_right h0]
          exact Finset.mem_insert_of_mem (mem_ancestors_self _)), hc0, hpc⟩

private theorem ancestors_comparable {d₁ d₂ e : ℕ} (h1 : d₁ ∈ ancestors e) (h2 : d₂ ∈ ancestors e) :
    d₁ ∈ ancestors d₂ ∨ d₂ ∈ ancestors d₁ := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    rw [ancestors] at h1 h2
    by_cases h0 : e = 0
    · subst h0
      simp only [↓reduceDIte, Finset.mem_singleton] at h1 h2
      subst h1; subst h2
      exact Or.inl (mem_ancestors_self 0)
    · rw [dite_eq_right h0, Finset.mem_insert] at h1 h2
      rcases h1 with rfl | h1'
      · refine Or.inr ?_
        rw [ancestors, dite_eq_right h0]
        exact h2.elim (fun h ↦ h ▸ Finset.mem_insert_self _ _) Finset.mem_insert_of_mem
      · rcases h2 with rfl | h2'
        · refine Or.inl ?_
          rw [ancestors, dite_eq_right h0]
          exact Finset.mem_insert_of_mem h1'
        · exact ih (parent e) (parent_lt h0) h1' h2'

/-! ### Definition of `RigidDendrite` and `OpenRigidDendrite` -/

/-- The closed defining predicate of `RigidDendrite` inside the Hilbert cube `ℕ → unitInterval`. -/
def IsDendritePoint (x : ℕ → I) : Prop :=
  (∀ e, (x e : ℝ) ≤ edgeLen e) ∧
  (∀ e, e ≠ 0 → 0 < (x e : ℝ) → (x (parent e) : ℝ) = attach e) ∧
  (∀ e₁ e₂, e₁ ≠ 0 → e₂ ≠ 0 → e₁ ≠ e₂ → parent e₁ = parent e₂ →
    (x e₁ : ℝ) = 0 ∨ (x e₂ : ℝ) = 0)

private theorem isClosed_isDendritePoint : IsClosed {x : ℕ → I | IsDendritePoint x} := by
  have h1 : IsClosed {x : ℕ → I | ∀ e, (x e : ℝ) ≤ edgeLen e} := by
    have heq : {x : ℕ → I | ∀ e, (x e : ℝ) ≤ edgeLen e} =
        ⋂ e : ℕ, {x : ℕ → I | (x e : ℝ) ≤ edgeLen e} := by ext x; simp
    rw [heq]
    exact isClosed_iInter fun e ↦ isClosed_le
      (continuous_subtypeVal.comp (continuous_apply e)) continuous_const
  have h2 : IsClosed {x : ℕ → I | ∀ e, e ≠ 0 → 0 < (x e : ℝ) →
      (x (parent e) : ℝ) = attach e} := by
    have heq : {x : ℕ → I | ∀ e, e ≠ 0 → 0 < (x e : ℝ) → (x (parent e) : ℝ) = attach e} =
        ⋂ (e : ℕ) (_ : e ≠ 0),
          ({x : ℕ → I | (x e : ℝ) = 0} ∪ {x : ℕ → I | (x (parent e) : ℝ) = attach e}) := by
      ext x
      simp only [mem_ofPred_eq, mem_iInter, mem_union]
      constructor
      · intro hx e he
        by_cases hxe : (x e : ℝ) = 0
        · exact Or.inl hxe
        · exact Or.inr (hx e he (lt_of_le_of_ne (x e).property.1 (Ne.symm hxe)))
      · intro hx e he hpos
        rcases hx e he with h0 | ha
        · linarith
        · exact ha
    rw [heq]
    refine isClosed_iInter fun e ↦ isClosed_iInter fun _ ↦ IsClosed.union ?_ ?_
    · exact isClosed_eq (continuous_subtypeVal.comp (continuous_apply e)) continuous_const
    · exact isClosed_eq (continuous_subtypeVal.comp (continuous_apply (parent e))) continuous_const
  have h3 : IsClosed {x : ℕ → I | ∀ e₁ e₂, e₁ ≠ 0 → e₂ ≠ 0 → e₁ ≠ e₂ → parent e₁ = parent e₂ →
      (x e₁ : ℝ) = 0 ∨ (x e₂ : ℝ) = 0} := by
    have heq : {x : ℕ → I | ∀ e₁ e₂, e₁ ≠ 0 → e₂ ≠ 0 → e₁ ≠ e₂ → parent e₁ = parent e₂ →
        (x e₁ : ℝ) = 0 ∨ (x e₂ : ℝ) = 0} =
        ⋂ (e₁ : ℕ) (e₂ : ℕ) (_ : e₁ ≠ 0) (_ : e₂ ≠ 0) (_ : e₁ ≠ e₂) (_ : parent e₁ = parent e₂),
          ({x : ℕ → I | (x e₁ : ℝ) = 0} ∪ {x : ℕ → I | (x e₂ : ℝ) = 0}) := by
      ext x; simp
    rw [heq]
    refine isClosed_iInter fun e₁ ↦ isClosed_iInter fun e₂ ↦ isClosed_iInter fun _ ↦
      isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ IsClosed.union ?_ ?_
    · exact isClosed_eq (continuous_subtypeVal.comp (continuous_apply e₁)) continuous_const
    · exact isClosed_eq (continuous_subtypeVal.comp (continuous_apply e₂)) continuous_const
  have heq : {x : ℕ → I | IsDendritePoint x} =
      {x : ℕ → I | ∀ e, (x e : ℝ) ≤ edgeLen e} ∩
      {x : ℕ → I | ∀ e, e ≠ 0 → 0 < (x e : ℝ) → (x (parent e) : ℝ) = attach e} ∩
      {x : ℕ → I | ∀ e₁ e₂, e₁ ≠ 0 → e₂ ≠ 0 → e₁ ≠ e₂ → parent e₁ = parent e₂ →
        (x e₁ : ℝ) = 0 ∨ (x e₂ : ℝ) = 0} := by
    ext x; simp [IsDendritePoint, and_assoc]
  rw [heq]
  exact (h1.inter h2).inter h3

end RigidDendriteConstruction

open RigidDendriteConstruction

/-- A compact Polish dendrite with a dense set of branch points of pairwise distinct finite
orders `k + 3` (`k ∈ ℕ`). -/
abbrev RigidDendrite : Type := {x : ℕ → I // IsDendritePoint x}

namespace RigidDendriteConstruction

/-- Coordinate accessor `x e : ℝ` for `x : RigidDendrite`. -/
private def coord (x : RigidDendrite) (e : ℕ) : ℝ := (x.val e : ℝ)

private theorem coord_nonneg (x : RigidDendrite) (e : ℕ) : 0 ≤ coord x e := (x.val e).property.1

private theorem coord_le_len (x : RigidDendrite) (e : ℕ) : coord x e ≤ edgeLen e :=
  x.property.1 e

private theorem coord_parent_of_pos (x : RigidDendrite) {e : ℕ} (he : e ≠ 0)
    (hpos : 0 < coord x e) : coord x (parent e) = attach e :=
  x.property.2.1 e he hpos

private theorem coord_disjoint_siblings (x : RigidDendrite) {e₁ e₂ : ℕ}
    (h1 : e₁ ≠ 0) (h2 : e₂ ≠ 0) (hne : e₁ ≠ e₂) (hp : parent e₁ = parent e₂) :
    coord x e₁ = 0 ∨ coord x e₂ = 0 :=
  x.property.2.2 e₁ e₂ h1 h2 hne hp

private theorem continuous_coord (e : ℕ) : Continuous (fun x : RigidDendrite ↦ coord x e) :=
  continuous_subtypeVal.comp ((continuous_apply e).comp continuous_subtypeVal)

private theorem ext_coord {x y : RigidDendrite} (h : ∀ e, coord x e = coord y e) : x = y := by
  apply Subtype.ext
  funext e
  exact Subtype.ext (h e)

/-! ### Chain property of positive support -/

private theorem coord_pos_of_ancestor (x : RigidDendrite) {a e : ℕ}
    (ha : a ∈ ancestors e) (hpos : 0 < coord x e) : 0 < coord x a := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    rw [ancestors] at ha
    by_cases h0 : e = 0
    · subst h0
      simp only [↓reduceDIte, Finset.mem_singleton] at ha
      exact ha ▸ hpos
    · rw [dite_eq_right h0, Finset.mem_insert] at ha
      rcases ha with rfl | ha'
      · exact hpos
      · have hp : 0 < coord x (parent e) := by
          rw [coord_parent_of_pos x h0 hpos]
          exact attach_pos e
        exact ih (parent e) (parent_lt h0) ha' hp

private theorem coord_eq_of_strictAncestor {x y : RigidDendrite} {a e : ℕ}
    (ha : a ∈ strictAncestors e) (hx : 0 < coord x e) (hy : 0 < coord y e) :
    coord x a = coord y a := by
  obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors ha
  have hxc : 0 < coord x c := coord_pos_of_ancestor x hc hx
  have hyc : 0 < coord y c := coord_pos_of_ancestor y hc hy
  rw [← hpc, coord_parent_of_pos x hc0 hxc, coord_parent_of_pos y hc0 hyc]

/-- The positive support `{e | coord x e > 0}` of any point in `RigidDendrite` is linearly
ordered by the ancestor relation. -/
private theorem support_comparable (x : RigidDendrite) {a b : ℕ}
    (ha : 0 < coord x a) (hb : 0 < coord x b) : a ∈ ancestors b ∨ b ∈ ancestors a := by
  suffices h : ∀ n a b, a + b = n → 0 < coord x a → 0 < coord x b →
      a ∈ ancestors b ∨ b ∈ ancestors a from h (a + b) a b rfl ha hb
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro a b hab ha hb
    by_cases heq : a = b
    · subst heq; exact Or.inl (mem_ancestors_self a)
    · rcases lt_or_gt_of_ne heq with hlt | hgt
      · have hb0 : b ≠ 0 := by omega
        have hpb_pos : 0 < coord x (parent b) := by
          rw [coord_parent_of_pos x hb0 hb]; exact attach_pos b
        have hsum : a + parent b < n := by have := parent_lt hb0; omega
        rcases ih (a + parent b) hsum a (parent b) rfl ha hpb_pos with h1 | h2
        · left
          rw [ancestors, dite_eq_right hb0]
          exact Finset.mem_insert_of_mem h1
        · by_cases hpa : parent b = a
          · left
            rw [ancestors, dite_eq_right hb0]
            exact Finset.mem_insert_of_mem (hpa ▸ mem_ancestors_self _)
          · exfalso
            have hstrict : parent b ∈ strictAncestors a := Finset.mem_erase.2 ⟨hpa, h2⟩
            obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors hstrict
            have hcb : c ≠ b := fun h ↦ by
              subst h
              exact not_lt_of_ge (le_of_mem_ancestors hc) hlt
            have hxc : 0 < coord x c := coord_pos_of_ancestor x hc ha
            rcases coord_disjoint_siblings x hc0 hb0 hcb hpc with h0 | h0
            · linarith
            · linarith
      · have ha0 : a ≠ 0 := by omega
        have hpa_pos : 0 < coord x (parent a) := by
          rw [coord_parent_of_pos x ha0 ha]; exact attach_pos a
        have hsum : parent a + b < n := by have := parent_lt ha0; omega
        rcases ih (parent a + b) hsum (parent a) b rfl hpa_pos hb with h1 | h2
        · by_cases hpb : parent a = b
          · right
            rw [ancestors, dite_eq_right ha0]
            exact Finset.mem_insert_of_mem (hpb ▸ mem_ancestors_self _)
          · exfalso
            have hstrict : parent a ∈ strictAncestors b := Finset.mem_erase.2 ⟨hpb, h1⟩
            obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors hstrict
            have hca : c ≠ a := fun h ↦ by
              subst h
              exact not_lt_of_ge (le_of_mem_ancestors hc) hgt
            have hxc : 0 < coord x c := coord_pos_of_ancestor x hc hb
            rcases coord_disjoint_siblings x hc0 ha0 hca hpc with h0 | h0
            · linarith
            · linarith
        · right
          rw [ancestors, dite_eq_right ha0]
          exact Finset.mem_insert_of_mem h2

/-! ### Explicit points on edges, root, tip, and branch points -/

/-- Real coordinate vector of the point at distance `t` along edge `e`. -/
private def edgeCoord (e : ℕ) (t : ℝ) : ℕ → ℝ :=
  if _ : e = 0 then Function.update 0 0 t
  else Function.update (edgeCoord (parent e) (attach e)) e t
termination_by e
decreasing_by exact parent_lt ‹_›

private theorem edgeCoord_self (e : ℕ) (t : ℝ) : edgeCoord e t e = t := by
  rw [edgeCoord]
  by_cases h : e = 0
  · subst h; simp
  · rw [dite_eq_right h]; simp

private theorem edgeCoord_of_notMem (e : ℕ) (t : ℝ) {d : ℕ} (hd : d ∉ ancestors e) :
    edgeCoord e t d = 0 := by
  induction e using Nat.strong_induction_on generalizing t with
  | ind e ih =>
    rw [edgeCoord]
    by_cases h0 : e = 0
    · subst h0
      have hd0 : d ≠ 0 := fun h ↦ hd (by rw [h]; exact mem_ancestors_self 0)
      simp [hd0]
    · rw [dite_eq_right h0]
      have hde : d ≠ e := fun h ↦ hd (h ▸ mem_ancestors_self e)
      rw [Function.update_of_ne hde]
      have hd' : d ∉ ancestors (parent e) := fun h ↦ hd (by
        rw [ancestors, dite_eq_right h0]; exact Finset.mem_insert_of_mem h)
      exact ih (parent e) (parent_lt h0) (attach e) hd'

private theorem edgeCoord_of_ne {e : ℕ} (he : e ≠ 0) (t : ℝ) {d : ℕ} (hd : d ≠ e) :
    edgeCoord e t d = edgeCoord (parent e) (attach e) d := by
  rw [edgeCoord, dite_eq_right he, Function.update_of_ne hd]

private theorem edgeCoord_mem_unit (e : ℕ) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e) (d : ℕ) :
    0 ≤ edgeCoord e t d ∧ edgeCoord e t d ≤ edgeLen d := by
  induction e using Nat.strong_induction_on generalizing t with
  | ind e ih =>
    by_cases hde : d = e
    · subst hde
      rw [edgeCoord_self]
      exact ⟨ht0, ht1⟩
    · by_cases h0 : e = 0
      · subst h0
        rw [edgeCoord, dite_eq_left rfl, Function.update_of_ne hde]
        exact ⟨le_rfl, (edgeLen_pos d).le⟩
      · rw [edgeCoord_of_ne h0 t hde]
        exact ih (parent e) (parent_lt h0) (attach_pos e).le (attach_lt_parent h0).le

private theorem edgeCoord_isDendritePoint (e : ℕ) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e) :
    IsDendritePoint (fun d ↦ ⟨edgeCoord e t d, (edgeCoord_mem_unit e ht0 ht1 d).1,
      (edgeCoord_mem_unit e ht0 ht1 d).2.trans (edgeLen_le_one d)⟩) := by
  induction e using Nat.strong_induction_on generalizing t with
  | ind e ih =>
    refine ⟨fun d ↦ (edgeCoord_mem_unit e ht0 ht1 d).2, fun d hd hpos ↦ ?_,
      fun d₁ d₂ hd₁ hd₂ hne hp ↦ ?_⟩
    · dsimp only at hpos ⊢
      by_cases hde : d = e
      · subst hde
        rw [edgeCoord_of_ne hd t (parent_lt hd).ne, edgeCoord_self]
      · by_cases h0 : e = 0
        · subst h0
          rw [edgeCoord, dite_eq_left rfl, Function.update_of_ne hde] at hpos
          simp at hpos
        · have hne_p : parent d ≠ e := by
            intro hpe
            have hd_anc : d ∈ ancestors e := by
              by_contra hnot
              rw [edgeCoord_of_notMem e t hnot] at hpos
              linarith
            have hle := le_of_mem_ancestors hd_anc
            have hlt := parent_lt hd
            omega
          rw [edgeCoord_of_ne h0 t hde] at hpos
          rw [edgeCoord_of_ne h0 t hne_p]
          exact (ih (parent e) (parent_lt h0) (attach_pos e).le (attach_lt_parent h0).le).2.1
            d hd hpos
    · by_cases h1 : d₁ ∈ ancestors e
      · by_cases h2 : d₂ ∈ ancestors e
        · exfalso
          rcases ancestors_comparable h1 h2 with h1d2 | h2d1
          · rw [ancestors, dite_eq_right hd₂, Finset.mem_insert] at h1d2
            rcases h1d2 with rfl | h1p2
            · exact hne rfl
            · have hle := le_of_mem_ancestors h1p2
              rw [← hp] at hle
              exact not_lt_of_ge hle (parent_lt hd₁)
          · rw [ancestors, dite_eq_right hd₁, Finset.mem_insert] at h2d1
            rcases h2d1 with rfl | h2p1
            · exact hne rfl
            · have hle := le_of_mem_ancestors h2p1
              rw [hp] at hle
              exact not_lt_of_ge hle (parent_lt hd₂)
        · exact Or.inr (edgeCoord_of_notMem e t h2)
      · exact Or.inl (edgeCoord_of_notMem e t h1)

/-- The point at coordinate `t ∈ [0, edgeLen e]` on edge `e`. -/
private def edgePoint (e : ℕ) (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e) : RigidDendrite :=
  ⟨fun d ↦ ⟨edgeCoord e t d, (edgeCoord_mem_unit e ht0 ht1 d).1,
      (edgeCoord_mem_unit e ht0 ht1 d).2.trans (edgeLen_le_one d)⟩,
   edgeCoord_isDendritePoint e ht0 ht1⟩

private theorem coord_edgePoint_self (e : ℕ) (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e) :
    coord (edgePoint e t ht0 ht1) e = t :=
  edgeCoord_self e t

private theorem coord_edgePoint_notMem (e : ℕ) (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e)
    {d : ℕ} (hd : d ∉ ancestors e) : coord (edgePoint e t ht0 ht1) d = 0 :=
  edgeCoord_of_notMem e t hd

private theorem edgePoint_zero {e : ℕ} (he : e ≠ 0) :
    edgePoint e 0 le_rfl (edgeLen_pos e).le =
      edgePoint (parent e) (attach e) (attach_pos e).le (attach_lt_parent he).le := by
  apply ext_coord
  intro d
  by_cases hde : d = e
  · subst hde
    rw [coord_edgePoint_self, coord_edgePoint_notMem _ _ _ _ (notMem_ancestors_parent he)]
  · change edgeCoord e 0 d = edgeCoord (parent e) (attach e) d
    exact edgeCoord_of_ne he 0 hde

/-- Scaled parametrization `I → RigidDendrite` of edge `e` (`t ↦ edgePoint e (t * edgeLen e)`). -/
private def edgeParam (e : ℕ) (t : I) : RigidDendrite :=
  edgePoint e ((t : ℝ) * edgeLen e) (mul_nonneg t.property.1 (edgeLen_pos e).le)
    (mul_le_of_le_one_left (edgeLen_pos e).le t.property.2)

private theorem continuous_edgeParam (e : ℕ) : Continuous (edgeParam e) := by
  rw [Topology.IsInducing.subtypeVal.continuous_iff]
  refine continuous_pi fun d ↦ ?_
  rw [Topology.IsInducing.subtypeVal.continuous_iff]
  by_cases hde : d = e
  · subst hde
    have heq : (fun t : I ↦ coord (edgeParam d t) d) = fun t : I ↦ (t : ℝ) * edgeLen d := by
      funext t; exact coord_edgePoint_self d _ _ _
    change Continuous (fun t : I ↦ coord (edgeParam d t) d)
    rw [heq]
    exact continuous_subtypeVal.mul continuous_const
  · by_cases h0 : e = 0
    · subst h0
      have heq : (fun t : I ↦ coord (edgeParam 0 t) d) = fun _ ↦ 0 := by
        funext t
        change edgeCoord 0 _ d = 0
        rw [edgeCoord, dite_eq_left rfl, Function.update_of_ne hde]; rfl
      change Continuous (fun t : I ↦ coord (edgeParam 0 t) d)
      rw [heq]; exact continuous_const
    · have heq : (fun t : I ↦ coord (edgeParam e t) d) =
          fun _ ↦ edgeCoord (parent e) (attach e) d := by
        funext t
        change edgeCoord e _ d = _
        exact edgeCoord_of_ne h0 _ hde
      change Continuous (fun t : I ↦ coord (edgeParam e t) d)
      rw [heq]; exact continuous_const

/-- Linear segment inside edge `e` from `a` to `b` (`0 ≤ a, b ≤ edgeLen e`). -/
private def edgeSegment (e : ℕ) {a b : ℝ} (ha0 : 0 ≤ a) (ha1 : a ≤ edgeLen e)
    (hb0 : 0 ≤ b) (hb1 : b ≤ edgeLen e) (t : I) : RigidDendrite :=
  edgePoint e ((1 - (t : ℝ)) * a + (t : ℝ) * b)
    (by nlinarith [t.property.1, t.property.2])
    (by nlinarith [t.property.1, t.property.2])

private theorem continuous_edgeSegment (e : ℕ) {a b : ℝ} (ha0 : 0 ≤ a) (ha1 : a ≤ edgeLen e)
    (hb0 : 0 ≤ b) (hb1 : b ≤ edgeLen e) :
    Continuous (edgeSegment e ha0 ha1 hb0 hb1) := by
  have hle : edgeLen e ≠ 0 := (edgeLen_pos e).ne'
  have hcomp : edgeSegment e ha0 ha1 hb0 hb1 =
      edgeParam e ∘ fun t : I ↦
        ⟨((1 - (t : ℝ)) * a + (t : ℝ) * b) / edgeLen e,
          div_nonneg (by nlinarith [t.property.1, t.property.2]) (edgeLen_pos e).le,
          (div_le_one (edgeLen_pos e)).2 (by nlinarith [t.property.1, t.property.2])⟩ := by
    funext t
    apply ext_coord
    intro d
    change edgeCoord e _ d = edgeCoord e (((1 - (t : ℝ)) * a + (t : ℝ) * b) / edgeLen e *
      edgeLen e) d
    rw [div_mul_cancel₀ _ hle]
  rw [hcomp]
  exact (continuous_edgeParam e).comp (Continuous.subtype_mk (by fun_prop) _)

/-- The root endpoint of `RigidDendrite` (all coordinates zero). -/
def rootPt : RigidDendrite :=
  ⟨fun _ ↦ 0,
   ⟨fun e ↦ by simp only [Set.Icc.coe_zero]; exact (by unfold edgeLen; positivity),
    fun _ _ hpos ↦ by simp only [Set.Icc.coe_zero] at hpos; exact (lt_irrefl 0 hpos).elim,
    fun _ _ _ _ _ _ ↦ Or.inl rfl⟩⟩

private theorem coord_rootPt (e : ℕ) : coord rootPt e = 0 := rfl

private theorem eq_rootPt_iff (x : RigidDendrite) : x = rootPt ↔ coord x 0 = 0 := by
  constructor
  · rintro rfl; exact coord_rootPt 0
  · intro h0
    apply ext_coord
    intro e
    rw [coord_rootPt]
    by_contra hne
    have hpos : 0 < coord x e := lt_of_le_of_ne (coord_nonneg x e) (Ne.symm hne)
    have h0pos : 0 < coord x 0 := coord_pos_of_ancestor x (zero_mem_ancestors e) hpos
    linarith

private theorem coord_zero_pos_of_ne_root {x : RigidDendrite} (hx : x ≠ rootPt) :
    0 < coord x 0 :=
  lt_of_le_of_ne (coord_nonneg x 0) fun h ↦ hx ((eq_rootPt_iff x).2 h.symm)

/-- The tip of the root spine (`coord 0 = 1`, all other coordinates `0`). -/
private def tip0 : RigidDendrite := edgePoint 0 1 zero_le_one (by norm_num [edgeLen])

private theorem tip0_ne_root : tip0 ≠ rootPt := by
  intro h
  have h0 : coord tip0 0 = coord rootPt 0 := congrArg (fun x ↦ coord x 0) h
  have h1 : coord tip0 0 = 1 := coord_edgePoint_self 0 1 _ _
  rw [h1, coord_rootPt] at h0
  norm_num at h0

/-- The `k`-th branch point of `RigidDendrite` (order `k + 3`). -/
private def branchPoint (k : ℕ) : RigidDendrite :=
  edgePoint (branchParent k) (branchAttach k) (branchAttach_pos k).le (branchAttach_lt k).le

private theorem coord_branchPoint_self (k : ℕ) :
    coord (branchPoint k) (branchParent k) = branchAttach k :=
  coord_edgePoint_self _ _ _ _

private theorem branchPoint_ne_root (k : ℕ) : branchPoint k ≠ rootPt := by
  intro h
  have hpos : 0 < coord (branchPoint k) (branchParent k) := by
    rw [coord_branchPoint_self]; exact branchAttach_pos k
  have h0 : 0 < coord (branchPoint k) 0 :=
    coord_pos_of_ancestor _ (zero_mem_ancestors _) hpos
  rw [h, coord_rootPt] at h0
  linarith

/-! ### Geodesic retraction and path-connectedness of basic regions -/

/-- Total arc-length `∑' e, coord x e` of a point `x : RigidDendrite`. -/
private def totalLen (x : RigidDendrite) : ℝ := ∑' e : ℕ, coord x e

private theorem summable_coord (x : RigidDendrite) : Summable (coord x) :=
  Summable.of_nonneg_of_le (coord_nonneg x) (coord_le_len x) summable_edgeLen

private theorem continuous_totalLen : Continuous totalLen :=
  continuous_tsum continuous_coord summable_edgeLen fun e x ↦ by
    rw [Real.norm_eq_abs, abs_of_nonneg (coord_nonneg x e)]
    exact coord_le_len x e

/-- Arc-length along proper ancestors of edge `e` at point `x`. -/
private def prefixLen (e : ℕ) (x : RigidDendrite) : ℝ := ∑ a ∈ strictAncestors e, coord x a

private theorem continuous_prefixLen (e : ℕ) : Continuous (prefixLen e) := by
  unfold prefixLen
  induction (strictAncestors e) using Finset.cons_induction with
  | empty => simpa using continuous_const
  | cons a s has ih =>
    have heq : (fun x : RigidDendrite ↦ ∑ i ∈ Finset.cons a s has, coord x i) =
        fun x ↦ coord x a + ∑ i ∈ s, coord x i := by
      funext x; exact Finset.sum_cons has
    rw [heq]
    exact (continuous_coord a).add ih

private theorem prefixLen_nonneg (e : ℕ) (x : RigidDendrite) : 0 ≤ prefixLen e x :=
  Finset.sum_nonneg fun a _ ↦ coord_nonneg x a

private theorem prefixLen_add_coord_le_totalLen (e : ℕ) (x : RigidDendrite) :
    prefixLen e x + coord x e ≤ totalLen x := by
  have heq : prefixLen e x + coord x e = ∑ a ∈ ancestors e, coord x a := by
    unfold prefixLen strictAncestors
    rw [add_comm, Finset.add_sum_erase _ _ (mem_ancestors_self e)]
  rw [heq]
  exact (summable_coord x).sum_le_tsum (ancestors e) (fun a _ ↦ coord_nonneg x a)

private theorem prefixLen_eq_parent_add {e : ℕ} (he : e ≠ 0) (x : RigidDendrite) :
    prefixLen e x = prefixLen (parent e) x + coord x (parent e) := by
  unfold prefixLen
  rw [strictAncestors_eq_ancestors_parent he]
  unfold strictAncestors
  rw [add_comm, Finset.add_sum_erase _ _ (mem_ancestors_self (parent e))]

/-- Geodesic truncation of `x` to arc-length `s ≥ 0`. -/
private def geodesic (s : ℝ) (x : RigidDendrite) : RigidDendrite :=
  ⟨fun e ↦ ⟨max 0 (min (coord x e) (s - prefixLen e x)), le_max_left _ _,
      max_le zero_le_one ((min_le_left _ _).trans ((coord_le_len x e).trans (edgeLen_le_one e)))⟩,
   by
    refine ⟨fun e ↦ max_le (edgeLen_pos e).le ((min_le_left _ _).trans (coord_le_len x e)),
      fun e he hpos ↦ ?_, fun e₁ e₂ h1 h2 hne hp ↦ ?_⟩
    · change 0 < max 0 (min (coord x e) (s - prefixLen e x)) at hpos
      have hmin : 0 < min (coord x e) (s - prefixLen e x) := by
        rcases lt_max_iff.1 hpos with h | h
        · exact (lt_irrefl 0 h).elim
        · exact h
      have hxe : 0 < coord x e := lt_of_lt_of_le hmin (min_le_left _ _)
      have hs : prefixLen e x < s := by linarith [lt_of_lt_of_le hmin (min_le_right _ _)]
      have hpar : coord x (parent e) = attach e := coord_parent_of_pos x he hxe
      have hpre := prefixLen_eq_parent_add he x
      have hle : coord x (parent e) ≤ s - prefixLen (parent e) x := by linarith
      change max 0 (min (coord x (parent e)) (s - prefixLen (parent e) x)) = attach e
      rw [min_eq_left hle, max_eq_right (coord_nonneg x _), hpar]
    · rcases coord_disjoint_siblings x h1 h2 hne hp with h0 | h0
      · left
        change max 0 (min (coord x e₁) (s - prefixLen e₁ x)) = 0
        rw [h0]
        exact max_eq_left (min_le_left _ _)
      · right
        change max 0 (min (coord x e₂) (s - prefixLen e₂ x)) = 0
        rw [h0]
        exact max_eq_left (min_le_left _ _)⟩

private theorem continuous_geodesic :
    Continuous (fun p : ℝ × RigidDendrite ↦ geodesic p.1 p.2) := by
  rw [Topology.IsInducing.subtypeVal.continuous_iff]
  refine continuous_pi fun e ↦ ?_
  rw [Topology.IsInducing.subtypeVal.continuous_iff]
  exact continuous_const.max ((continuous_coord e |>.comp continuous_snd).min
    (continuous_fst.sub ((continuous_prefixLen e).comp continuous_snd)))

private theorem coord_geodesic (s : ℝ) (x : RigidDendrite) (e : ℕ) :
    coord (geodesic s x) e = max 0 (min (coord x e) (s - prefixLen e x)) := rfl

private theorem coord_geodesic_le (s : ℝ) (x : RigidDendrite) (e : ℕ) :
    coord (geodesic s x) e ≤ coord x e :=
  max_le (coord_nonneg x e) (min_le_left _ _)

private theorem geodesic_zero (x : RigidDendrite) : geodesic 0 x = rootPt := by
  apply ext_coord
  intro e
  rw [coord_geodesic, coord_rootPt]
  exact max_eq_left ((min_le_right _ _).trans (by linarith [prefixLen_nonneg e x]))

private theorem geodesic_totalLen (x : RigidDendrite) : geodesic (totalLen x) x = x := by
  apply ext_coord
  intro e
  rw [coord_geodesic]
  have hle : coord x e ≤ totalLen x - prefixLen e x := by
    linarith [prefixLen_add_coord_le_totalLen e x]
  rw [min_eq_left hle, max_eq_right (coord_nonneg x e)]

private theorem coord_geodesic_eq_of_ge {s : ℝ} {x : RigidDendrite} {e : ℕ}
    (hs : prefixLen e x + coord x e ≤ s) : coord (geodesic s x) e = coord x e := by
  rw [coord_geodesic, min_eq_left (by linarith), max_eq_right (coord_nonneg x e)]

private theorem geodesic_at_edge {x : RigidDendrite} {e : ℕ} (hpos : 0 < coord x e) :
    geodesic (prefixLen e x + coord x e) x =
      edgePoint e (coord x e) (coord_nonneg x e) (coord_le_len x e) := by
  apply ext_coord
  intro d
  by_cases hde : d = e
  · subst hde
    rw [coord_geodesic_eq_of_ge le_rfl, coord_edgePoint_self]
  · by_cases hd : d ∈ ancestors e
    · have hstrict : d ∈ strictAncestors e := Finset.mem_erase.2 ⟨hde, hd⟩
      have hsub : ancestors d ⊆ strictAncestors e := fun a ha ↦
        Finset.mem_erase.2 ⟨fun hae ↦ by
          have := le_of_mem_ancestors ha
          have := le_of_mem_ancestors hd
          omega, ancestors_trans ha hd⟩
      have hsum : prefixLen d x + coord x d ≤ prefixLen e x := by
        have heq : prefixLen d x + coord x d = ∑ a ∈ ancestors d, coord x a := by
          unfold prefixLen strictAncestors
          rw [add_comm, Finset.add_sum_erase _ _ (mem_ancestors_self d)]
        rw [heq]
        exact Finset.sum_le_sum_of_subset_of_nonneg hsub fun a _ _ ↦ coord_nonneg x a
      rw [coord_geodesic_eq_of_ge (by linarith [coord_nonneg x e])]
      exact coord_eq_of_strictAncestor hstrict hpos (by
        rw [coord_edgePoint_self]; exact hpos)
    · rw [coord_edgePoint_notMem _ _ _ _ hd, coord_geodesic]
      by_cases hxd : coord x d = 0
      · rw [hxd]; exact max_eq_left (min_le_left _ _)
      · have hxd_pos : 0 < coord x d := lt_of_le_of_ne (coord_nonneg x d) (Ne.symm hxd)
        rcases support_comparable x hxd_pos hpos with h1 | h2
        · exact (hd h1).elim
        · have hsub : ancestors e ⊆ strictAncestors d := fun a ha ↦
            Finset.mem_erase.2 ⟨fun had ↦ by
              subst had; exact hd ha, ancestors_trans ha h2⟩
          have hsum : prefixLen e x + coord x e ≤ prefixLen d x := by
            have heq : prefixLen e x + coord x e = ∑ a ∈ ancestors e, coord x a := by
              unfold prefixLen strictAncestors
              rw [add_comm, Finset.add_sum_erase _ _ (mem_ancestors_self e)]
            rw [heq]
            exact Finset.sum_le_sum_of_subset_of_nonneg hsub fun a _ _ ↦ coord_nonneg x a
          exact max_eq_left ((min_le_right _ _).trans (by linarith))

private theorem geodesic_at_zero (x : RigidDendrite) :
    geodesic (coord x 0) x = edgePoint 0 (coord x 0) (coord_nonneg x 0) (coord_le_len x 0) := by
  by_cases h0 : coord x 0 = 0
  · apply ext_coord
    intro d
    change coord (geodesic (coord x 0) x) d = edgeCoord 0 (coord x 0) d
    rw [h0, geodesic_zero, coord_rootPt]
    by_cases hd : d = 0
    · subst hd; rw [edgeCoord_self]
    · rw [edgeCoord_of_notMem _ _ (by simp [ancestors, hd])]
  · have hpos : 0 < coord x 0 := lt_of_le_of_ne (coord_nonneg x 0) (Ne.symm h0)
    have hpre0 : prefixLen 0 x = 0 := by simp [prefixLen, strictAncestors_zero]
    have h := geodesic_at_edge hpos
    rwa [hpre0, zero_add] at h

private theorem coord_geodesic_convex_eq (x : RigidDendrite) (e : ℕ) (t : I) :
    coord (geodesic ((1 - (t : ℝ)) * totalLen x + (t : ℝ) * (prefixLen e x + coord x e)) x) e =
      coord x e := by
  apply coord_geodesic_eq_of_ge
  have := prefixLen_add_coord_le_totalLen e x
  nlinarith [t.property.1, t.property.2]

private theorem coord_geodesic_zero_convex_eq (x : RigidDendrite) (t : I) :
    coord (geodesic ((1 - (t : ℝ)) * totalLen x + (t : ℝ) * coord x 0) x) 0 = coord x 0 := by
  have hpre0 : prefixLen 0 x = 0 := by simp [prefixLen, strictAncestors_zero]
  have h := coord_geodesic_convex_eq x 0 t
  rwa [hpre0, zero_add] at h

private theorem lt_convex_comb {a b c s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1)
    (ha : c < a) (hb : c < b) : c < (1 - s) * a + s * b := by
  by_cases hs : s = 0
  · subst hs; linarith
  · have hspos : 0 < s := lt_of_le_of_ne hs0 (Ne.symm hs)
    have h1 : (1 - s) * c ≤ (1 - s) * a := mul_le_mul_of_nonneg_left ha.le (by linarith)
    have h2 : s * c < s * b := mul_lt_mul_of_pos_left hb hspos
    linarith

private theorem convex_comb_lt {a b c s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1)
    (ha : a < c) (hb : b < c) : (1 - s) * a + s * b < c := by
  by_cases hs : s = 0
  · subst hs; linarith
  · have hspos : 0 < s := lt_of_le_of_ne hs0 (Ne.symm hs)
    have h1 : (1 - s) * a ≤ (1 - s) * c := mul_le_mul_of_nonneg_left ha.le (by linarith)
    have h2 : s * b < s * c := mul_lt_mul_of_pos_left hb hspos
    linarith

/-- Any subset `S` closed under paths to a common basepoint is preconnected. -/
private theorem isPreconnected_of_paths_to {X : Type*} [TopologicalSpace X] {S : Set X} {b : X}
    (hpath : ∀ x ∈ S, ∃ γ : Path x b, range γ ⊆ S) : IsPreconnected S := by
  intro U V hUo hVo hcov ⟨x, hxS, hxU⟩ ⟨y, hyS, hyV⟩
  obtain ⟨γx, hγx⟩ := hpath x hxS
  obtain ⟨γy, hγy⟩ := hpath y hyS
  let γ : Path x y := γx.trans γy.symm
  have hγsub : range γ ⊆ S := by
    rintro z ⟨t, rfl⟩
    simp only [γ, Path.trans_apply]
    split_ifs
    · exact hγx ⟨_, rfl⟩
    · exact hγy ⟨_, rfl⟩
  have hconn : IsPreconnected (range γ) := by
    rw [← image_univ]
    exact isPreconnected_univ.image γ γ.continuous.continuousOn
  obtain ⟨z, hz, hzU, hzV⟩ := hconn U V hUo hVo (hγsub.trans hcov)
    ⟨x, ⟨0, γ.source⟩, hxU⟩ ⟨y, ⟨1, γ.target⟩, hyV⟩
  exact ⟨z, hγsub hz, hzU, hzV⟩

/-- The upper open half-space `{x | c < coord x e}` is preconnected (for `0 ≤ c < edgeLen e`). -/
private theorem isPreconnected_upper (e : ℕ) {c : ℝ} (hc0 : 0 ≤ c) (hc1 : c < edgeLen e) :
    IsPreconnected {x : RigidDendrite | c < coord x e} := by
  let tip := edgePoint e (edgeLen e) (edgeLen_pos e).le le_rfl
  refine isPreconnected_of_paths_to (b := tip) fun x hx ↦ ?_
  have hpos : 0 < coord x e := lt_of_le_of_lt hc0 hx
  let x_e := edgePoint e (coord x e) (coord_nonneg x e) (coord_le_len x e)
  let γ1 : Path x x_e :=
    { toFun := fun t ↦ geodesic ((1 - (t : ℝ)) * totalLen x +
        (t : ℝ) * (prefixLen e x + coord x e)) x
      continuous_toFun := continuous_geodesic.comp
        (Continuous.prodMk (by fun_prop) continuous_const)
      source' := by simp [geodesic_totalLen]
      target' := by
        simpa [x_e] using geodesic_at_edge hpos }
  let γ2 : Path x_e tip :=
    { toFun := edgeSegment e (coord_nonneg x e) (coord_le_len x e) (edgeLen_pos e).le le_rfl
      continuous_toFun := continuous_edgeSegment e _ _ _ _
      source' := by
        apply ext_coord; intro d
        change edgeCoord e ((1 - (0 : ℝ)) * coord x e + (0 : ℝ) * edgeLen e) d =
          edgeCoord e (coord x e) d
        simp
      target' := by
        apply ext_coord; intro d
        change edgeCoord e ((1 - (1 : ℝ)) * coord x e + (1 : ℝ) * edgeLen e) d =
          edgeCoord e (edgeLen e) d
        simp }
  refine ⟨γ1.trans γ2, ?_⟩
  rintro z ⟨t, rfl⟩
  simp only [Path.trans_apply]
  split_ifs with ht
  · change c < coord (geodesic _ x) e
    rw [coord_geodesic_convex_eq x e]
    exact hx
  · change c < edgeCoord e ((1 - (2 * (t : ℝ) - 1)) * coord x e + (2 * (t : ℝ) - 1) * edgeLen e) e
    rw [edgeCoord_self]
    exact lt_convex_comb (by linarith) (by linarith [t.property.2]) hx hc1

/-- The lower open half-space `{x | coord x e < c}` is preconnected (for `0 < c`). -/
private theorem isPreconnected_lower (e : ℕ) {c : ℝ} :
    IsPreconnected {x : RigidDendrite | coord x e < c} := by
  refine isPreconnected_of_paths_to (b := rootPt) fun x hx ↦ ?_
  let γ : Path x rootPt :=
    { toFun := fun t ↦ geodesic ((1 - (t : ℝ)) * totalLen x) x
      continuous_toFun := continuous_geodesic.comp
        (Continuous.prodMk (by fun_prop) continuous_const)
      source' := by simp [geodesic_totalLen]
      target' := by simp [geodesic_zero] }
  refine ⟨γ, ?_⟩
  rintro z ⟨t, rfl⟩
  exact lt_of_le_of_lt (coord_geodesic_le _ x e) hx

/-- The lower open half-space intersected with `{x | x ≠ rootPt}` is preconnected (for `0 < c`). -/
private theorem isPreconnected_lower_open (e : ℕ) {c : ℝ} (hc : 0 < c) :
    IsPreconnected ({x : RigidDendrite | x ≠ rootPt ∧ coord x e < c}) := by
  by_cases he0 : e = 0
  · subst he0
    let bval : ℝ := min c 1 / 2
    have hb0 : 0 ≤ bval := by dsimp only [bval]; positivity
    have hb1 : bval ≤ edgeLen 0 := by
      have hle : min c 1 ≤ 1 := min_le_right _ _
      dsimp only [bval, edgeLen]; norm_num; linarith
    have hbpos : 0 < bval := by dsimp only [bval]; positivity
    have hbltc : bval < c := by
      have hle : min c 1 ≤ c := min_le_left _ _
      dsimp only [bval]; linarith
    let base := edgePoint 0 bval hb0 hb1
    refine isPreconnected_of_paths_to (b := base) fun x ⟨hx0, hxc⟩ ↦ ?_
    have hx_pos : 0 < coord x 0 := coord_zero_pos_of_ne_root hx0
    let x0 := edgePoint 0 (coord x 0) (coord_nonneg x 0) (coord_le_len x 0)
    let γ1 : Path x x0 :=
      { toFun := fun t ↦ geodesic ((1 - (t : ℝ)) * totalLen x + (t : ℝ) * coord x 0) x
        continuous_toFun := continuous_geodesic.comp
          (Continuous.prodMk (by fun_prop) continuous_const)
        source' := by simp [geodesic_totalLen]
        target' := by simpa [x0] using geodesic_at_zero x }
    let γ2 : Path x0 base :=
      { toFun := edgeSegment 0 (coord_nonneg x 0) (coord_le_len x 0) hb0 hb1
        continuous_toFun := continuous_edgeSegment 0 _ _ hb0 hb1
        source' := by
          apply ext_coord; intro d
          change edgeCoord 0 ((1 - (0 : ℝ)) * coord x 0 + (0 : ℝ) * bval) d = edgeCoord 0 _ d
          simp
        target' := by
          apply ext_coord; intro d
          change edgeCoord 0 ((1 - (1 : ℝ)) * coord x 0 + (1 : ℝ) * bval) d = edgeCoord 0 bval d
          simp }
    have hγ1 : ∀ s : I, γ1 s ≠ rootPt ∧ coord (γ1 s) 0 < c := fun s ↦ by
      have heq : coord (γ1 s) 0 = coord x 0 := coord_geodesic_zero_convex_eq x s
      exact ⟨fun h ↦ by rw [h, coord_rootPt] at heq; linarith, heq.symm ▸ hxc⟩
    have hγ2 : ∀ s : I, γ2 s ≠ rootPt ∧ coord (γ2 s) 0 < c := fun s ↦ by
      have hval : coord (γ2 s) 0 = (1 - (s : ℝ)) * coord x 0 + (s : ℝ) * bval := edgeCoord_self 0 _
      have h0 : 0 < coord (γ2 s) 0 := by
        rw [hval]; exact lt_convex_comb s.property.1 s.property.2 hx_pos hbpos
      have hlt : coord (γ2 s) 0 < c := by
        rw [hval]; exact convex_comb_lt s.property.1 s.property.2 hxc hbltc
      exact ⟨fun h ↦ by rw [h, coord_rootPt] at h0; linarith, hlt⟩
    refine ⟨γ1.trans γ2, ?_⟩
    rintro z ⟨t, rfl⟩
    simp only [Path.trans_apply]
    split_ifs
    · exact hγ1 _
    · exact hγ2 _
  · refine isPreconnected_of_paths_to (b := tip0) fun x ⟨hx0, hxc⟩ ↦ ?_
    have hx_pos : 0 < coord x 0 := coord_zero_pos_of_ne_root hx0
    let x0 := edgePoint 0 (coord x 0) (coord_nonneg x 0) (coord_le_len x 0)
    let γ1 : Path x x0 :=
      { toFun := fun t ↦ geodesic ((1 - (t : ℝ)) * totalLen x + (t : ℝ) * coord x 0) x
        continuous_toFun := continuous_geodesic.comp
          (Continuous.prodMk (by fun_prop) continuous_const)
        source' := by simp [geodesic_totalLen]
        target' := by simpa [x0] using geodesic_at_zero x }
    let γ2 : Path x0 tip0 :=
      { toFun := edgeSegment 0 (coord_nonneg x 0) (coord_le_len x 0)
          zero_le_one (by norm_num [edgeLen])
        continuous_toFun := continuous_edgeSegment 0 _ _ _ _
        source' := by
          apply ext_coord; intro d
          change edgeCoord 0 ((1 - (0 : ℝ)) * coord x 0 + (0 : ℝ) * 1) d = edgeCoord 0 _ d
          simp
        target' := by
          apply ext_coord; intro d
          change edgeCoord 0 ((1 - (1 : ℝ)) * coord x 0 + (1 : ℝ) * 1) d = edgeCoord 0 1 d
          simp }
    have hγ1 : ∀ s : I, γ1 s ≠ rootPt ∧ coord (γ1 s) e < c := fun s ↦ by
      have heq0 : coord (γ1 s) 0 = coord x 0 := coord_geodesic_zero_convex_eq x s
      exact ⟨fun h ↦ by rw [h, coord_rootPt] at heq0; linarith,
        lt_of_le_of_lt (coord_geodesic_le _ x e) hxc⟩
    have hγ2 : ∀ s : I, γ2 s ≠ rootPt ∧ coord (γ2 s) e < c := fun s ↦ by
      have hval0 : coord (γ2 s) 0 = (1 - (s : ℝ)) * coord x 0 + (s : ℝ) * 1 := edgeCoord_self 0 _
      have h0 : 0 < coord (γ2 s) 0 := by
        rw [hval0]; exact lt_convex_comb s.property.1 s.property.2 hx_pos zero_lt_one
      have hve : coord (γ2 s) e = 0 := by
        change edgeCoord 0 _ e = 0
        exact edgeCoord_of_notMem 0 _ (by simp [ancestors, he0])
      exact ⟨fun h ↦ by rw [h, coord_rootPt] at h0; linarith, hve.symm ▸ hc⟩
    refine ⟨γ1.trans γ2, ?_⟩
    rintro z ⟨t, rfl⟩
    simp only [Path.trans_apply]
    split_ifs
    · exact hγ1 _
    · exact hγ2 _

/-! ### Component counting and rigidity machinery -/

/-- If a space `Y` is covered by `m` pairwise disjoint nonempty open sets and also covered by `n`
preconnected sets, then `m ≤ n`. -/
private theorem card_le_of_open_disjoint_and_preconnected_cover {Y : Type*} [TopologicalSpace Y]
    {m n : ℕ} (U : Fin m → Set Y) (hUo : ∀ i, IsOpen (U i))
    (hUne : ∀ i, (U i).Nonempty) (hUdisj : Pairwise (Disjoint on U)) (hUcov : (⋃ i, U i) = univ)
    (V : Fin n → Set Y) (hVc : ∀ j, IsPreconnected (V j)) (hVcov : (⋃ j, V j) = univ) :
    m ≤ n := by
  have hUcl : ∀ i, IsClopen (U i) := fun i ↦ by
    refine ⟨?_, hUo i⟩
    have hcomp : (U i)ᶜ = ⋃ (k : Fin m) (_ : k ≠ i), U k := by
      ext y
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hy
        obtain ⟨k, hk⟩ := mem_iUnion.1 (hUcov ▸ mem_univ y)
        exact ⟨k, fun h ↦ hy (h ▸ hk), hk⟩
      · rintro ⟨k, hki, hk⟩ hy
        exact Set.disjoint_left.1 (hUdisj hki) hk hy
    rw [← isOpen_compl_iff, hcomp]
    exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hUo k
  have hpick : ∀ i : Fin m, ∃ j : Fin n, (U i ∩ V j).Nonempty := fun i ↦ by
    obtain ⟨y, hy⟩ := hUne i
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hVcov ▸ mem_univ y)
    exact ⟨j, y, hy, hj⟩
  choose f hf using hpick
  have hfinj : Injective f := fun i₁ i₂ hfeq ↦ by
    obtain ⟨y₁, hy₁U, hy₁V⟩ := hf i₁
    obtain ⟨y₂, hy₂U, hy₂V⟩ := hf i₂
    rw [← hfeq] at hy₂V
    by_contra hne12
    have hy₂c : y₂ ∈ (U i₁)ᶜ := fun hy₂U1 ↦ Set.disjoint_left.1 (hUdisj hne12) hy₂U1 hy₂U
    obtain ⟨z, -, hz1, hz2⟩ := hVc (f i₁) (U i₁) (U i₁)ᶜ
      (hUcl i₁).isOpen (hUcl i₁).isClosed.isOpen_compl
      (by rw [union_compl_self]; exact subset_univ _)
      ⟨y₁, hy₁V, hy₁U⟩ ⟨y₂, hy₂V, hy₂c⟩
    exact hz2 hz1
  simpa using Fintype.card_le_of_injective f hfinj

/-- Every `RigidDendrite \ {branchPoint k}` splits into `k + 3` pairwise disjoint nonempty open
preconnected subsets (and the same holds in `OpenRigidDendrite`). -/
private theorem branchPoint_complement_partition (k : ℕ) :
    ∃ U : Fin (k + 3) → Set RigidDendrite,
      (∀ i, IsOpen (U i)) ∧
      (∀ i, (U i ∩ {x | x ≠ rootPt}).Nonempty) ∧
      Pairwise (Disjoint on U) ∧
      (∀ i, IsPreconnected (U i)) ∧
      (∀ i, IsPreconnected (U i ∩ {x | x ≠ rootPt})) ∧
      (⋃ i, U i) = {branchPoint k}ᶜ := by
  let p := branchParent k
  let a := branchAttach k
  let U : Fin (k + 3) → Set RigidDendrite := fun i ↦
    if h0 : i.val = 0 then {x | coord x p < a}
    else if h1 : i.val = 1 then {x | a < coord x p}
    else {x | 0 < coord x (childEdge k ⟨i.val - 2, by omega⟩)}
  refine ⟨U, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i
    dsimp only [U]
    split_ifs
    · exact isOpen_Iio.preimage (continuous_coord p)
    · exact isOpen_Ioi.preimage (continuous_coord p)
    · exact isOpen_Ioi.preimage (continuous_coord _)
  · intro i
    dsimp only [U]
    split_ifs with h0 h1
    · let pt := edgePoint p (a / 2) (by linarith [branchAttach_pos k])
        (by linarith [branchAttach_pos k, branchAttach_lt k])
      refine ⟨pt, ?_, fun h ↦ ?_⟩
      · change coord pt p < a
        rw [coord_edgePoint_self]; linarith [branchAttach_pos k]
      · have hpos : 0 < coord pt 0 := coord_pos_of_ancestor pt (zero_mem_ancestors p)
          (by rw [coord_edgePoint_self]; linarith [branchAttach_pos k])
        rw [h, coord_rootPt] at hpos; linarith
    · let pt := edgePoint p (edgeLen p) (edgeLen_pos p).le le_rfl
      refine ⟨pt, ?_, fun h ↦ ?_⟩
      · change a < coord pt p
        rw [coord_edgePoint_self]; exact branchAttach_lt k
      · have hpos : 0 < coord pt 0 := coord_pos_of_ancestor pt (zero_mem_ancestors p)
          (by rw [coord_edgePoint_self]; exact edgeLen_pos p)
        rw [h, coord_rootPt] at hpos; linarith
    · let e := childEdge k ⟨i.val - 2, by omega⟩
      let pt := edgePoint e (edgeLen e) (edgeLen_pos e).le le_rfl
      refine ⟨pt, ?_, fun h ↦ ?_⟩
      · change 0 < coord pt e
        rw [coord_edgePoint_self]; exact edgeLen_pos e
      · have hpos : 0 < coord pt 0 := coord_pos_of_ancestor pt (zero_mem_ancestors e)
          (by rw [coord_edgePoint_self]; exact edgeLen_pos e)
        rw [h, coord_rootPt] at hpos; linarith
  · intro i₁ i₂ hne
    refine Set.disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
    dsimp only [U] at hx₁ hx₂
    split_ifs at hx₁ hx₂ with h10 h11 h20 h21 h20' h21'
    · exact hne (Fin.ext (by omega))
    · change coord x p < a at hx₁; change a < coord x p at hx₂; linarith
    · change coord x p < a at hx₁; change 0 < coord x _ at hx₂
      have hp := coord_parent_of_pos x (childEdge_ne_zero _ _) hx₂
      rw [parent_childEdge, attach_childEdge] at hp; linarith
    · change a < coord x p at hx₁; change coord x p < a at hx₂; linarith
    · exact hne (Fin.ext (by omega))
    · change a < coord x p at hx₁; change 0 < coord x _ at hx₂
      have hp := coord_parent_of_pos x (childEdge_ne_zero _ _) hx₂
      rw [parent_childEdge, attach_childEdge] at hp; linarith
    · change 0 < coord x _ at hx₁; change coord x p < a at hx₂
      have hp := coord_parent_of_pos x (childEdge_ne_zero _ _) hx₁
      rw [parent_childEdge, attach_childEdge] at hp; linarith
    · change 0 < coord x _ at hx₁; change a < coord x p at hx₂
      have hp := coord_parent_of_pos x (childEdge_ne_zero _ _) hx₁
      rw [parent_childEdge, attach_childEdge] at hp; linarith
    · change 0 < coord x _ at hx₁; change 0 < coord x _ at hx₂
      have hne_c : childEdge k ⟨i₁.val - 2, by omega⟩ ≠ childEdge k ⟨i₂.val - 2, by omega⟩ := by
        intro hc
        have hval : i₁.val - 2 = i₂.val - 2 := congrArg Fin.val (childEdge_injective k hc)
        exact hne (Fin.ext (by omega))
      rcases coord_disjoint_siblings x (childEdge_ne_zero _ _) (childEdge_ne_zero _ _) hne_c
          (by rw [parent_childEdge, parent_childEdge]) with h0 | h0
      · linarith
      · linarith
  · intro i
    dsimp only [U]
    split_ifs
    · exact isPreconnected_lower p
    · exact isPreconnected_upper p (branchAttach_pos k).le (branchAttach_lt k)
    · exact isPreconnected_upper _ le_rfl (edgeLen_pos _)
  · intro i
    dsimp only [U]
    split_ifs
    · convert isPreconnected_lower_open p (branchAttach_pos k) using 1
      ext x; exact and_comm
    · have heq : {x : RigidDendrite | a < coord x p} ∩ {x | x ≠ rootPt} =
          {x : RigidDendrite | a < coord x p} := by
        ext x; simp only [mem_inter_iff, mem_ofPred_eq, and_iff_left_iff_imp]
        intro hax hroot
        have hpos : 0 < coord x 0 := coord_pos_of_ancestor x (zero_mem_ancestors p)
          (lt_trans (branchAttach_pos k) hax)
        rw [hroot, coord_rootPt] at hpos; linarith
      rw [heq]
      exact isPreconnected_upper p (branchAttach_pos k).le (branchAttach_lt k)
    · have heq : {x : RigidDendrite | 0 < coord x (childEdge k ⟨i.val - 2, by omega⟩)} ∩
          {x | x ≠ rootPt} =
          {x : RigidDendrite | 0 < coord x (childEdge k ⟨i.val - 2, by omega⟩)} := by
        ext x; simp only [mem_inter_iff, mem_ofPred_eq, and_iff_left_iff_imp]
        intro hpos hroot
        have h0 : 0 < coord x 0 := coord_pos_of_ancestor x (zero_mem_ancestors _) hpos
        rw [hroot, coord_rootPt] at h0; linarith
      rw [heq]
      exact isPreconnected_upper _ le_rfl (edgeLen_pos _)
  · ext x
    simp only [mem_iUnion, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨i, hi⟩ rfl
      dsimp only [U] at hi
      split_ifs at hi with h0 h1
      · change coord (branchPoint k) p < a at hi
        rw [branchPoint, coord_edgePoint_self] at hi; exact lt_irrefl _ hi
      · change a < coord (branchPoint k) p at hi
        rw [branchPoint, coord_edgePoint_self] at hi; exact lt_irrefl _ hi
      · change 0 < coord (branchPoint k) (childEdge k _) at hi
        have hnot : childEdge k ⟨i.val - 2, by omega⟩ ∉ ancestors p := fun h ↦ by
          have hle := le_of_mem_ancestors h
          have hlt := parent_lt (childEdge_ne_zero k ⟨i.val - 2, by omega⟩)
          rw [parent_childEdge] at hlt
          omega
        rw [branchPoint, coord_edgePoint_notMem _ _ _ _ hnot] at hi
        exact lt_irrefl _ hi
    · intro hne
      by_cases hlt : coord x p < a
      · exact ⟨⟨0, by omega⟩, by simp [U, hlt]⟩
      · by_cases hgt : a < coord x p
        · exact ⟨⟨1, by omega⟩, by simp [U, hgt]⟩
        · have heq_p : coord x p = a := le_antisymm (not_lt.1 hgt) (not_lt.1 hlt)
          have hpos_p : 0 < coord x p := heq_p.symm ▸ branchAttach_pos k
          have hex : ∃ d, d ∉ ancestors p ∧ 0 < coord x d := by
            by_contra hnone
            push Not at hnone
            refine hne (ext_coord fun d ↦ ?_)
            by_cases hdp : d = p
            · subst hdp; rw [heq_p, branchPoint, coord_edgePoint_self]
            · by_cases hd : d ∈ ancestors p
              · exact coord_eq_of_strictAncestor (Finset.mem_erase.2 ⟨hdp, hd⟩) hpos_p
                  (by rw [branchPoint, coord_edgePoint_self]; exact branchAttach_pos k)
              · rw [branchPoint, coord_edgePoint_notMem _ _ _ _ hd]
                exact le_antisymm (hnone d hd) (coord_nonneg x d)
          obtain ⟨d, hd_not, hxd⟩ := hex
          rcases support_comparable x hxd hpos_p with h1 | h2
          · exact (hd_not h1).elim
          · have hp_strict : p ∈ strictAncestors d :=
              Finset.mem_erase.2 ⟨fun h ↦ hd_not (h ▸ mem_ancestors_self _), h2⟩
            obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors hp_strict
            have hxc : 0 < coord x c := coord_pos_of_ancestor x hc hxd
            have hatc : attach c = a := by
              have := coord_parent_of_pos x hc0 hxc
              rw [hpc, heq_p] at this
              exact this.symm
            have hbo : branchOf c = k := branchOf_eq_of_parent_attach hc0 hpc hatc
            have hci : childIdx c < k + 1 := hbo ▸ childIdx_lt c
            refine ⟨⟨childIdx c + 2, by omega⟩, ?_⟩
            dsimp only [U]
            rw [dite_eq_right (by omega), dite_eq_right (by omega)]
            change 0 < coord x (childEdge k ⟨childIdx c + 2 - 2, _⟩)
            have hceq : childEdge k ⟨childIdx c + 2 - 2, by omega⟩ = c := by
              have h1 := childEdge_decode hc0
              have hfin : (⟨childIdx c + 2 - 2, by omega⟩ : Fin (k + 1)) =
                  (⟨childIdx c, hci⟩ : Fin (k + 1)) := by
                apply Fin.ext
                change childIdx c + 2 - 2 = childIdx c
                omega
              rw [hfin]
              subst hbo
              exact h1
            rwa [hceq]

/-- If no geodesic from `x ≠ y` passes through `y`, and `y` has positive coordinate on some
nonzero edge `e`, then `OpenRigidDendrite \ {y}` is preconnected (via paths to `tip0`). -/
private theorem isPreconnected_open_of_no_geodesic {y : RigidDendrite} {e : ℕ} (he0 : e ≠ 0)
    (he_pos : 0 < coord y e) (hno : ∀ x : RigidDendrite, x ≠ y → ∀ s : ℝ, geodesic s x ≠ y) :
    IsPreconnected {x : RigidDendrite | x ≠ rootPt ∧ x ≠ y} := by
  refine isPreconnected_of_paths_to (b := tip0) fun x ⟨hx0, hxy⟩ ↦ ?_
  have hx_pos : 0 < coord x 0 := coord_zero_pos_of_ne_root hx0
  let x0 := edgePoint 0 (coord x 0) (coord_nonneg x 0) (coord_le_len x 0)
  let γ1 : Path x x0 :=
    { toFun := fun t ↦ geodesic ((1 - (t : ℝ)) * totalLen x + (t : ℝ) * coord x 0) x
      continuous_toFun := continuous_geodesic.comp
        (Continuous.prodMk (by fun_prop) continuous_const)
      source' := by simp [geodesic_totalLen]
      target' := by simpa [x0] using geodesic_at_zero x }
  let γ2 : Path x0 tip0 :=
    { toFun := edgeSegment 0 (coord_nonneg x 0) (coord_le_len x 0)
        zero_le_one (by norm_num [edgeLen])
      continuous_toFun := continuous_edgeSegment 0 _ _ _ _
      source' := by
        apply ext_coord; intro d
        change edgeCoord 0 ((1 - (0 : ℝ)) * coord x 0 + (0 : ℝ) * 1) d = edgeCoord 0 _ d
        simp
      target' := by
        apply ext_coord; intro d
        change edgeCoord 0 ((1 - (1 : ℝ)) * coord x 0 + (1 : ℝ) * 1) d = edgeCoord 0 1 d
        simp }
  have hγ1 : ∀ s : I, γ1 s ≠ rootPt ∧ γ1 s ≠ y := fun s ↦ by
    have heq0 : coord (γ1 s) 0 = coord x 0 := coord_geodesic_zero_convex_eq x s
    exact ⟨fun h ↦ by rw [h, coord_rootPt] at heq0; linarith, hno x hxy _⟩
  have hγ2 : ∀ s : I, γ2 s ≠ rootPt ∧ γ2 s ≠ y := fun s ↦ by
    have hval0 : coord (γ2 s) 0 = (1 - (s : ℝ)) * coord x 0 + (s : ℝ) * 1 :=
      edgeCoord_self 0 _
    have h0 : 0 < coord (γ2 s) 0 := by
      rw [hval0]; exact lt_convex_comb s.property.1 s.property.2 hx_pos zero_lt_one
    have hve : coord (γ2 s) e = 0 := by
      change edgeCoord 0 _ e = 0
      exact edgeCoord_of_notMem 0 _ (by simp [ancestors, he0])
    exact ⟨fun h ↦ by rw [h, coord_rootPt] at h0; linarith, fun h ↦ by rw [h] at hve; linarith⟩
  refine ⟨γ1.trans γ2, ?_⟩
  rintro z ⟨t, rfl⟩
  simp only [Path.trans_apply]
  split_ifs
  · exact hγ1 _
  · exact hγ2 _

/-- If no geodesic from `x ≠ y` passes through `y`, then `RigidDendrite \ {y}` is preconnected. -/
private theorem isPreconnected_compl_of_no_geodesic {y : RigidDendrite}
    (hno : ∀ x : RigidDendrite, x ≠ y → ∀ s : ℝ, geodesic s x ≠ y) :
    IsPreconnected ({y}ᶜ : Set RigidDendrite) := by
  refine isPreconnected_of_paths_to (b := rootPt) fun x hx ↦ ?_
  let γ : Path x rootPt :=
    { toFun := fun t ↦ geodesic ((1 - (t : ℝ)) * totalLen x) x
      continuous_toFun := continuous_geodesic.comp
        (Continuous.prodMk (by fun_prop) continuous_const)
      source' := by simp [geodesic_totalLen]
      target' := by simp [geodesic_zero] }
  exact ⟨γ, fun z ⟨t, ht⟩ ↦ ht ▸ hno x hx _⟩

/-- For an interior non-branch point `y = edgePoint e (coord y e)` with `0 < coord y e < edgeLen e`,
`RigidDendrite \ {y}` (and `OpenRigidDendrite \ {y}`) splits into two preconnected sets. -/
private theorem interior_nonBranch_complement_le_two {y : RigidDendrite} {e : ℕ}
    (hy : y ∉ range branchPoint) (he_pos : 0 < coord y e) (hlt_len : coord y e < edgeLen e)
    (hy_eq : y = edgePoint e (coord y e) (coord_nonneg y e) (coord_le_len y e)) :
    (∃ V : Fin 2 → Set RigidDendrite, (∀ j, IsPreconnected (V j)) ∧ (⋃ j, V j) = {y}ᶜ) ∧
    (∃ V : Fin 2 → Set RigidDendrite,
      (∀ j, IsPreconnected (V j)) ∧ (⋃ j, V j) = {x | x ≠ rootPt ∧ x ≠ y}) := by
  have hsplit : {x : RigidDendrite | coord x e < coord y e} ∪
      {x : RigidDendrite | coord y e < coord x e} = {y}ᶜ := by
    ext x
    simp only [mem_union, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro (h | h) rfl <;> exact lt_irrefl _ h
    · intro hxy
      by_contra hnot
      push Not at hnot
      have hxe : coord x e = coord y e := le_antisymm hnot.2 hnot.1
      refine hxy (ext_coord fun d ↦ ?_)
      by_cases hde : d = e
      · subst hde; exact hxe
      · by_cases hd : d ∈ ancestors e
        · exact coord_eq_of_strictAncestor (Finset.mem_erase.2 ⟨hde, hd⟩)
            (hxe.symm ▸ he_pos) he_pos
        · rw [hy_eq, coord_edgePoint_notMem _ _ _ _ hd]
          by_contra hne
          have hpos : 0 < coord x d := lt_of_le_of_ne (coord_nonneg x d) (Ne.symm hne)
          rcases support_comparable x hpos (hxe.symm ▸ he_pos) with h1 | h2
          · exact hd h1
          · have hst : e ∈ strictAncestors d :=
              Finset.mem_erase.2 ⟨fun h ↦ hd (h ▸ mem_ancestors_self _), h2⟩
            obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors hst
            have hxc : 0 < coord x c := coord_pos_of_ancestor x hc hpos
            have hat := coord_parent_of_pos x hc0 hxc
            rw [hpc, hxe] at hat
            refine hy ⟨branchOf c, ?_⟩
            rw [hy_eq]
            apply ext_coord
            intro w
            have hbp : branchParent (branchOf c) = e := by simpa [parent, hc0] using hpc
            have hba : branchAttach (branchOf c) = coord y e := hat.symm
            change edgeCoord (branchParent (branchOf c)) (branchAttach (branchOf c)) w =
              edgeCoord e (coord y e) w
            rw [hbp, hba]
  refine ⟨⟨![{x | coord x e < coord y e}, {x | coord y e < coord x e}], ?_, ?_⟩,
    ⟨![{x | x ≠ rootPt ∧ coord x e < coord y e}, {x | coord y e < coord x e}], ?_, ?_⟩⟩
  · intro j; fin_cases j
    · exact isPreconnected_lower e
    · exact isPreconnected_upper e he_pos.le hlt_len
  · rw [← hsplit]; ext x; simp [Fin.exists_fin_two]
  · intro j; fin_cases j
    · exact isPreconnected_lower_open e he_pos
    · exact isPreconnected_upper e he_pos.le hlt_len
  · ext x
    simp only [mem_iUnion, Fin.exists_fin_two, Matrix.cons_val_zero, Matrix.cons_val_one,
      mem_ofPred_eq]
    have hmem : x ∈ {x : RigidDendrite | coord x e < coord y e} ∪
        {x : RigidDendrite | coord y e < coord x e} ↔ x ≠ y := by
      rw [hsplit]; rfl
    simp only [mem_union, mem_ofPred_eq] at hmem
    constructor
    · rintro (⟨h1, h2⟩ | h2)
      · exact ⟨h1, hmem.1 (Or.inl h2)⟩
      · refine ⟨fun h0 ↦ ?_, hmem.1 (Or.inr h2)⟩
        have hp0 : 0 < coord x 0 :=
          coord_pos_of_ancestor x (zero_mem_ancestors e) (lt_trans he_pos h2)
        rw [h0, coord_rootPt] at hp0; linarith
    · rintro ⟨h1, h2⟩
      rcases hmem.2 h2 with hlt | hgt
      · exact Or.inl ⟨h1, hlt⟩
      · exact Or.inr hgt

/-- For every point `y ∉ range branchPoint`, `RigidDendrite \ {y}` is covered by at most `2`
preconnected subsets (and the same holds in `OpenRigidDendrite`). -/
private theorem nonBranchPoint_complement_le_two {y : RigidDendrite} (hy : y ∉ range branchPoint) :
    (∃ V : Fin 2 → Set RigidDendrite, (∀ j, IsPreconnected (V j)) ∧ (⋃ j, V j) = {y}ᶜ) ∧
    (y ≠ rootPt → ∃ V : Fin 2 → Set RigidDendrite,
      (∀ j, IsPreconnected (V j)) ∧ (⋃ j, V j) = {x | x ≠ rootPt ∧ x ≠ y}) := by
  by_cases hroot : y = rootPt
  · subst hroot
    refine ⟨⟨fun _ ↦ {x | 0 < coord x 0}, fun _ ↦ isPreconnected_upper 0 le_rfl (edgeLen_pos 0),
      ?_⟩, fun h ↦ (h rfl).elim⟩
    ext x
    simp only [mem_iUnion, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, exists_const]
    exact ⟨fun h h0 ↦ by rw [h0, coord_rootPt] at h; linarith, coord_zero_pos_of_ne_root⟩
  · by_cases hbdd : ∃ N : ℕ, ∀ d > N, coord y d = 0
    · obtain ⟨N, hN⟩ := hbdd
      let S : Finset ℕ := (Finset.range (N + 1)).filter (fun d ↦ 0 < coord y d)
      have hSne : S.Nonempty := ⟨0, Finset.mem_filter.2 ⟨Finset.mem_range.2 (Nat.succ_pos N),
        coord_zero_pos_of_ne_root hroot⟩⟩
      let e := S.max' hSne
      have he_pos : 0 < coord y e := (Finset.mem_filter.1 (Finset.max'_mem S hSne)).2
      have hy_zero_gt : ∀ d > e, coord y d = 0 := fun d hd ↦ by
        by_contra hne
        have hpos : 0 < coord y d := lt_of_le_of_ne (coord_nonneg y d) (Ne.symm hne)
        have hdN : d ≤ N := by by_contra hgt; exact hne (hN d (not_le.1 hgt))
        have hdS : d ∈ S := Finset.mem_filter.2 ⟨Finset.mem_range.2 (Nat.lt_succ_of_le hdN), hpos⟩
        exact not_lt_of_ge (Finset.le_max' S d hdS) hd
      have hy_eq : y = edgePoint e (coord y e) (coord_nonneg y e) (coord_le_len y e) := by
        apply ext_coord; intro d
        by_cases hde : d = e
        · subst hde; rw [coord_edgePoint_self]
        · by_cases hd : d ∈ ancestors e
          · exact coord_eq_of_strictAncestor (Finset.mem_erase.2 ⟨hde, hd⟩) he_pos
              (by rw [coord_edgePoint_self]; exact he_pos)
          · rw [coord_edgePoint_notMem _ _ _ _ hd]
            by_contra hne
            have hpos : 0 < coord y d := lt_of_le_of_ne (coord_nonneg y d) (Ne.symm hne)
            rcases support_comparable y hpos he_pos with h1 | h2
            · exact hd h1
            · exact hne (hy_zero_gt d (lt_of_le_of_ne (le_of_mem_ancestors h2) (Ne.symm hde)))
      by_cases htip : coord y e = edgeLen e
      · have hno_geodesic : ∀ x : RigidDendrite, x ≠ y → ∀ s : ℝ, geodesic s x ≠ y := by
          intro x hxy s hge
          have hxe_ge : edgeLen e ≤ coord x e := by
            have := coord_geodesic_le s x e; rw [hge, htip] at this; exact this
          have hxe : coord x e = edgeLen e := le_antisymm (coord_le_len x e) hxe_ge
          refine hxy (ext_coord fun d ↦ ?_)
          by_cases hde : d = e
          · subst hde; rw [hxe, htip]
          · by_cases hd : d ∈ ancestors e
            · exact coord_eq_of_strictAncestor (Finset.mem_erase.2 ⟨hde, hd⟩)
                (hxe.symm ▸ edgeLen_pos e) he_pos
            · rw [hy_eq, coord_edgePoint_notMem _ _ _ _ hd]
              by_contra hne
              have hpos : 0 < coord x d := lt_of_le_of_ne (coord_nonneg x d) (Ne.symm hne)
              rcases support_comparable x hpos (hxe.symm ▸ edgeLen_pos e) with h1 | h2
              · exact hd h1
              · obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors
                  (Finset.mem_erase.2 ⟨fun h ↦ hd (by rw [← h]; exact mem_ancestors_self e), h2⟩)
                have hxc : 0 < coord x c := coord_pos_of_ancestor x hc hpos
                have hat := coord_parent_of_pos x hc0 hxc
                rw [hpc, hxe] at hat
                have hlt := attach_lt_parent hc0; rw [hpc] at hlt; linarith
        have hconn_open : IsPreconnected {x : RigidDendrite | x ≠ rootPt ∧ x ≠ y} := by
          by_cases he0 : e = 0
          · have hy_tip0 : y = tip0 := by
              rw [hy_eq]; apply ext_coord; intro d
              change edgeCoord e (coord y e) d = edgeCoord 0 1 d
              rw [htip, he0]; simp [edgeLen]
            have hlt1 : ∀ x : RigidDendrite, x ≠ y → coord x 0 < 1 := fun x hx ↦ by
              refine lt_of_le_of_ne ((coord_le_len x 0).trans (by norm_num [edgeLen])) fun h1 ↦
                hx (ext_coord fun d ↦ ?_)
              rw [hy_tip0]
              by_cases hd0 : d = 0
              · subst hd0; rw [h1, tip0, coord_edgePoint_self]
              · rw [tip0, coord_edgePoint_notMem _ _ _ _ (by simp [ancestors, hd0])]
                by_contra hne
                have hpos : 0 < coord x d := lt_of_le_of_ne (coord_nonneg x d) (Ne.symm hne)
                obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors
                  (Finset.mem_erase.2 ⟨Ne.symm hd0, zero_mem_ancestors d⟩)
                have hxc := coord_pos_of_ancestor x hc hpos
                have hat := coord_parent_of_pos x hc0 hxc
                rw [hpc, h1] at hat
                have hlt := attach_lt_parent hc0; rw [hpc, edgeLen_zero] at hlt; linarith
            have heq_set : {x : RigidDendrite | x ≠ rootPt ∧ x ≠ y} =
                {x : RigidDendrite | x ≠ rootPt ∧ coord x 0 < 1} := by
              ext x; simp only [mem_ofPred_eq, and_congr_right_iff]
              intro _
              exact ⟨hlt1 x, fun hlt hxy ↦ by
                rw [hxy, hy_tip0, tip0, coord_edgePoint_self] at hlt; linarith⟩
            rw [heq_set]
            exact isPreconnected_lower_open 0 zero_lt_one
          · exact isPreconnected_open_of_no_geodesic he0 he_pos hno_geodesic
        exact ⟨⟨fun _ ↦ {y}ᶜ, fun _ ↦ isPreconnected_compl_of_no_geodesic hno_geodesic,
            by ext x; simp⟩,
          fun _ ↦ ⟨fun _ ↦ {x | x ≠ rootPt ∧ x ≠ y}, fun _ ↦ hconn_open, by ext x; simp⟩⟩
      · have hres := interior_nonBranch_complement_le_two hy he_pos
          (lt_of_le_of_ne (coord_le_len y e) htip) hy_eq
        exact ⟨hres.1, fun _ ↦ hres.2⟩
    · push Not at hbdd
      have hinf_chain : ∀ x : RigidDendrite, x ≠ y → ∀ s : ℝ, geodesic s x ≠ y := by
        intro x hxy s hge
        have hle_all : ∀ d, coord y d ≤ coord x d := fun d ↦ by
          have := coord_geodesic_le s x d; rwa [hge] at this
        refine hxy (ext_coord fun d ↦ ?_)
        by_cases hyd : 0 < coord y d
        · obtain ⟨d', hd'gt, hd'ne⟩ := hbdd d
          have hd'pos : 0 < coord y d' := lt_of_le_of_ne (coord_nonneg y d') (Ne.symm hd'ne)
          rcases support_comparable y hyd hd'pos with h1 | h2
          · exact coord_eq_of_strictAncestor (Finset.mem_erase.2 ⟨ne_of_lt hd'gt, h1⟩)
              (lt_of_lt_of_le hd'pos (hle_all d')) hd'pos
          · exact (not_lt_of_ge (le_of_mem_ancestors h2) hd'gt).elim
        · have hy0 : coord y d = 0 := le_antisymm (not_lt.1 hyd) (coord_nonneg y d)
          rw [hy0]
          by_contra hxne
          have hxpos : 0 < coord x d := lt_of_le_of_ne (coord_nonneg x d) (Ne.symm hxne)
          obtain ⟨d', hd'gt, hd'ne⟩ := hbdd d
          have hd'pos : 0 < coord y d' := lt_of_le_of_ne (coord_nonneg y d') (Ne.symm hd'ne)
          rcases support_comparable x hxpos (lt_of_lt_of_le hd'pos (hle_all d')) with h1 | h2
          · have hyd_pos : 0 < coord y d := coord_pos_of_ancestor y h1 hd'pos; linarith
          · exact not_lt_of_ge (le_of_mem_ancestors h2) hd'gt
      obtain ⟨e1, he1gt, he1ne⟩ := hbdd 0
      have he1_pos : 0 < coord y e1 := lt_of_le_of_ne (coord_nonneg y e1) (Ne.symm he1ne)
      exact ⟨⟨fun _ ↦ {y}ᶜ, fun _ ↦ isPreconnected_compl_of_no_geodesic hinf_chain, by ext x; simp⟩,
        fun _ ↦ ⟨fun _ ↦ {x | x ≠ rootPt ∧ x ≠ y},
          fun _ ↦ isPreconnected_open_of_no_geodesic he1gt.ne' he1_pos hinf_chain,
          by ext x; simp⟩⟩

/-- Every open neighborhood of `x` in `RigidDendrite` contains a finite box
`{y | ∀ e ∈ F, |coord y e - coord x e| < ε}`. -/
private theorem exists_coord_box_subset {x : RigidDendrite} {U : Set RigidDendrite}
    (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ (F : Finset ℕ) (ε : ℝ), 0 < ε ∧
      {y : RigidDendrite | ∀ e ∈ F, |coord y e - coord x e| < ε} ⊆ U := by
  obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hUo
  have hxW : x.val ∈ W := by
    have : x ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hxU
    exact this
  have hmem : W ∈ 𝓝 x.val := hWo.mem_nhds hxW
  rw [nhds_pi, Filter.mem_pi'] at hmem
  obtain ⟨F, t, htnhds, htsub⟩ := hmem
  have hpick : ∀ e : ℕ, ∃ ε : ℝ, 0 < ε ∧
      {r : I | |(r : ℝ) - (x.val e : ℝ)| < ε} ⊆ t e := fun e ↦ by
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (htnhds e)
    refine ⟨ε, hε, fun r hr ↦ hball ?_⟩
    simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hr
  choose eps heps_pos heps_sub using hpick
  let ε : ℝ := if h : F.Nonempty then F.inf' h eps else 1
  have hε_pos : 0 < ε := by
    dsimp only [ε]
    split_ifs with h
    · exact (Finset.lt_inf'_iff h).2 fun e _ ↦ heps_pos e
    · exact zero_lt_one
  refine ⟨F, ε, hε_pos, fun y hy ↦ ?_⟩
  rw [← hWpre]
  apply htsub
  intro e heF
  apply heps_sub e
  have hle : ε ≤ eps e := by
    dsimp only [ε]
    rw [dite_eq_left ⟨e, heF⟩]
    exact Finset.inf'_le eps heF
  exact lt_of_lt_of_le (hy e heF) hle

/-- The set of branch points `range branchPoint` is dense in `RigidDendrite`. -/
private theorem dense_range_branchPoint : Dense (range branchPoint) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨F, ε, hε, hbox⟩ := exists_coord_box_subset hUo hxU
  let Fpos := F.filter (fun e ↦ 0 < coord x e)
  by_cases hne : Fpos.Nonempty
  · let e₀ := Fpos.max' hne
    have he₀_mem : e₀ ∈ Fpos := Finset.max'_mem Fpos hne
    have he₀_pos : 0 < coord x e₀ := (Finset.mem_filter.1 he₀_mem).2
    let lo : ℝ := max 0 ((coord x e₀ - ε / 2) / edgeLen e₀)
    let hi : ℝ := coord x e₀ / edgeLen e₀
    have hlo_nonneg : 0 ≤ lo := le_max_left _ _
    have hhi_le : hi ≤ 1 := (div_le_one (edgeLen_pos e₀)).2 (coord_le_len x e₀)
    have hlo_lt_hi : lo < hi := by
      simp only [lo, hi, max_lt_iff]
      exact ⟨div_pos he₀_pos (edgeLen_pos e₀),
        div_lt_div_of_pos_right (by linarith) (edgeLen_pos e₀)⟩
    obtain ⟨m, hm1, hm2⟩ := exists_dyadic_btwn hlo_nonneg hlo_lt_hi hhi_le
    let k := Nat.pair e₀ m
    have hbp : branchParent k = e₀ := by simp [branchParent, k]
    have hbs : branchSlot k = m := by simp [branchSlot, k]
    refine ⟨branchPoint k, hbox ?_, ⟨k, rfl⟩⟩
    intro e heF
    have hbk_e₀ : coord (branchPoint k) e₀ = dyadic m * edgeLen e₀ := by
      rw [← hbp, coord_branchPoint_self, branchAttach, hbp, hbs]
    by_cases hee : e = e₀
    · subst hee
      rw [hbk_e₀, abs_lt]
      have h1 : (coord x e₀ - ε / 2) / edgeLen e₀ < dyadic m :=
        lt_of_le_of_lt (le_max_right _ _) hm1
      have h1' : coord x e₀ - ε / 2 < dyadic m * edgeLen e₀ := (div_lt_iff₀ (edgeLen_pos e₀)).1 h1
      have h2' : dyadic m * edgeLen e₀ < coord x e₀ := (lt_div_iff₀ (edgeLen_pos e₀)).1 hm2
      constructor <;> linarith
    · by_cases hxe : 0 < coord x e
      · have hle : e ≤ e₀ := Finset.le_max' Fpos e (Finset.mem_filter.2 ⟨heF, hxe⟩)
        rcases support_comparable x hxe he₀_pos with h1 | h2
        · have hst : e ∈ strictAncestors e₀ := Finset.mem_erase.2 ⟨hee, h1⟩
          have heq : coord (branchPoint k) e = coord x e :=
            coord_eq_of_strictAncestor hst
              (hbk_e₀.symm ▸ mul_pos (dyadic_pos m) (edgeLen_pos e₀)) he₀_pos
          rw [heq, sub_self, abs_zero]; exact hε
        · exfalso
          have := le_of_mem_ancestors h2
          omega
      · have hx0 : coord x e = 0 := le_antisymm (not_lt.1 hxe) (coord_nonneg x e)
        have hnot : e ∉ ancestors e₀ := fun h ↦ hxe (coord_pos_of_ancestor x h he₀_pos)
        have hbk0 : coord (branchPoint k) e = 0 := by
          change coord (edgePoint (branchParent k) (branchAttach k) _ _) e = 0
          exact coord_edgePoint_notMem _ _ _ _ (hbp.symm ▸ hnot)
        rw [hbk0, hx0, sub_self, abs_zero]; exact hε
  · obtain ⟨m, hm1, hm2⟩ := exists_dyadic_btwn le_rfl
      (lt_min zero_lt_one (half_pos hε)) (min_le_left _ _)
    let k := Nat.pair 0 m
    have hbp : branchParent k = 0 := by simp [branchParent, k]
    have hbs : branchSlot k = m := by simp [branchSlot, k]
    refine ⟨branchPoint k, hbox ?_, ⟨k, rfl⟩⟩
    intro e heF
    have hxe : coord x e = 0 := by
      by_contra hne0
      exact hne ⟨e, Finset.mem_filter.2 ⟨heF, lt_of_le_of_ne (coord_nonneg x e) (Ne.symm hne0)⟩⟩
    rw [hxe, sub_zero]
    by_cases he0 : e = 0
    · subst he0
      have hbk0 : coord (branchPoint k) 0 = dyadic m := by
        rw [← hbp, coord_branchPoint_self, branchAttach, hbp, hbs, edgeLen_zero, mul_one]
      rw [hbk0, abs_of_pos hm1]
      exact lt_of_lt_of_le hm2 ((min_le_right _ _).trans (by linarith))
    · have hbk0 : coord (branchPoint k) e = 0 := by
        change coord (edgePoint (branchParent k) (branchAttach k) _ _) e = 0
        exact coord_edgePoint_notMem _ _ _ _ (by rw [hbp]; simp [ancestors, he0])
      rw [hbk0, abs_zero]; exact hε

/-! ### Finite-tree truncation and Fixed-Point Property -/

/-- Continuous retraction of `RigidDendrite` onto the finite tree of edges `< N`. -/
private def trunc (N : ℕ) (x : RigidDendrite) : RigidDendrite :=
  ⟨fun e ↦ if e < N then x.val e else 0, by
    refine ⟨fun e ↦ ?_, fun e he hpos ↦ ?_, fun e₁ e₂ h1 h2 hne hp ↦ ?_⟩
    · dsimp only
      split_ifs
      · exact coord_le_len x e
      · exact (edgeLen_pos e).le
    · by_cases heN : e < N
      · have hpN : parent e < N := (parent_lt he).trans heN
        simp only [heN, hpN, ↓reduceIte] at hpos ⊢
        exact coord_parent_of_pos x he hpos
      · simp only [heN, ↓reduceIte] at hpos
        exact (lt_irrefl 0 hpos).elim
    · rcases coord_disjoint_siblings x h1 h2 hne hp with h0 | h0
      · left; dsimp only; split_ifs <;> [exact h0; rfl]
      · right; dsimp only; split_ifs <;> [exact h0; rfl]⟩

private theorem continuous_trunc (N : ℕ) : Continuous (trunc N) := by
  rw [Topology.IsInducing.subtypeVal.continuous_iff]
  refine continuous_pi fun e ↦ ?_
  by_cases he : e < N
  · refine ((continuous_apply e).comp continuous_subtypeVal).congr fun a ↦ ?_
    change a.val e = (trunc N a).val e
    simp [trunc, he]
  · refine (continuous_const (y := (0 : I))).congr fun a ↦ ?_
    change (0 : I) = (trunc N a).val e
    simp [trunc, he]

private theorem coord_trunc_lt {N e : ℕ} (h : e < N) (x : RigidDendrite) :
    coord (trunc N x) e = coord x e := by
  simp [coord, trunc, h]

private theorem coord_trunc_ge {N e : ℕ} (h : N ≤ e) (x : RigidDendrite) :
    coord (trunc N x) e = 0 := by
  have hn : ¬e < N := not_lt.2 h
  simp [coord, trunc, hn]

/-- The finite subtree of points supported on edges `< N`. -/
private abbrev TreeN (N : ℕ) : Type := {x : RigidDendrite // ∀ e ≥ N, coord x e = 0}

private theorem treeN_eq_edgePoint {N : ℕ} (x : TreeN (N + 2)) (hpos : 0 < coord x.val (N + 1)) :
    x.val = edgePoint (N + 1) (coord x.val (N + 1))
      (coord_nonneg x.val (N + 1)) (coord_le_len x.val (N + 1)) := by
  apply ext_coord
  intro d
  by_cases hd : d = N + 1
  · subst hd; rw [coord_edgePoint_self]
  · by_cases hda : d ∈ ancestors (N + 1)
    · exact coord_eq_of_strictAncestor (Finset.mem_erase.2 ⟨hd, hda⟩) hpos
        (by rw [coord_edgePoint_self]; exact hpos)
    · rw [coord_edgePoint_notMem _ _ _ _ hda]
      by_cases hge : N + 2 ≤ d
      · exact x.property d hge
      · by_contra hne
        have hdpos : 0 < coord x.val d := lt_of_le_of_ne (coord_nonneg x.val d) (Ne.symm hne)
        rcases support_comparable x.val hdpos hpos with h1 | h2
        · exact hda h1
        · have hle := le_of_mem_ancestors h2
          omega

private theorem fixedPointProperty_treeN (N : ℕ) : FixedPointProperty (TreeN (N + 1)) := by
  induction N with
  | zero =>
    let eI : I ≃ₜ TreeN 1 :=
      { toFun := fun t ↦ ⟨edgeParam 0 t, fun d hd ↦
          coord_edgePoint_notMem 0 _ _ _ (by simp [ancestors]; omega)⟩
        invFun := fun x ↦ x.val.val 0
        left_inv := fun t ↦ Subtype.ext (by
          change coord (edgeParam 0 t) 0 = (t : ℝ)
          rw [edgeParam, coord_edgePoint_self, edgeLen, pow_zero, mul_one])
        right_inv := fun x ↦ Subtype.ext (ext_coord fun d ↦ by
          by_cases hd0 : d = 0
          · subst hd0
            change coord (edgeParam 0 (x.val.val 0)) 0 = coord x.val 0
            rw [edgeParam, coord_edgePoint_self, edgeLen, pow_zero, mul_one]
            rfl
          · rw [x.property d (by omega)]
            change edgeCoord 0 _ d = 0
            exact edgeCoord_of_notMem 0 _ (by simp [ancestors, hd0]))
        continuous_toFun := (continuous_edgeParam 0).subtype_mk _
        continuous_invFun :=
          (continuous_apply 0).comp (continuous_subtypeVal.comp continuous_subtypeVal) }
    exact (Homeomorph.fixedPointProperty_iff eI).1 PolishSpaces.unitInterval_fixedPointProperty
  | succ N ih =>
    refine ⟨fun g hg ↦ ?_⟩
    let e := N + 1
    have he0 : e ≠ 0 := Nat.succ_ne_zero N
    let incl : TreeN (N + 1) → TreeN (N + 2) :=
      fun x ↦ ⟨x.val, fun d hd ↦ x.property d (by omega)⟩
    have hincl_cont : Continuous incl := continuous_subtypeVal.subtype_mk _
    let rTree : TreeN (N + 2) → TreeN (N + 1) :=
      fun x ↦ ⟨trunc (N + 1) x.val, fun d hd ↦ coord_trunc_ge hd x.val⟩
    have hrTree_cont : Continuous rTree :=
      ((continuous_trunc (N + 1)).comp continuous_subtypeVal).subtype_mk _
    obtain ⟨x₀, hx₀⟩ := ih.out (rTree ∘ g ∘ incl) (hrTree_cont.comp (hg.comp hincl_cont))
    by_cases hgx : coord (g (incl x₀)).val e = 0
    · refine ⟨incl x₀, ?_⟩
      apply Subtype.ext; apply ext_coord; intro d
      by_cases hd : d < N + 1
      · have h1 := congrArg (fun z : TreeN (N + 1) ↦ coord z.val d) hx₀
        simpa [rTree, incl, coord_trunc_lt hd] using h1
      · by_cases hde : d = e
        · subst hde
          rw [hgx, x₀.property e le_rfl]
        · rw [(g (incl x₀)).property d (by omega), x₀.property d (by omega)]
    · have hgx_pos : 0 < coord (g (incl x₀)).val e :=
        lt_of_le_of_ne (coord_nonneg _ e) (Ne.symm hgx)
      have hgx_eq := treeN_eq_edgePoint (g (incl x₀)) hgx_pos
      have hx₀_eq : x₀.val = edgePoint (parent e) (attach e)
          (attach_pos e).le (attach_lt_parent he0).le := by
        have h1 : x₀.val = trunc (N + 1) (g (incl x₀)).val := congrArg Subtype.val hx₀.symm
        rw [h1, hgx_eq]
        apply ext_coord; intro d
        by_cases hd : d < N + 1
        · rw [coord_trunc_lt hd]
          have hde : d ≠ e := by omega
          change edgeCoord e _ d = edgeCoord (parent e) (attach e) d
          exact edgeCoord_of_ne he0 _ hde
        · rw [coord_trunc_ge (not_lt.1 hd)]
          have hnot : d ∉ ancestors (parent e) := fun h ↦ by
            have hle := le_of_mem_ancestors h
            have hlt := parent_lt he0
            omega
          rw [coord_edgePoint_notMem _ _ _ _ hnot]
      let seg : I → TreeN (N + 2) := fun t ↦
        ⟨edgeParam e t, fun d hd ↦ coord_edgePoint_notMem e _ _ _ fun h ↦ by
          have := le_of_mem_ancestors h; omega⟩
      have hseg_cont : Continuous seg := (continuous_edgeParam e).subtype_mk _
      have hseg0 : seg 0 = incl x₀ := by
        apply Subtype.ext
        change edgeParam e 0 = x₀.val
        rw [hx₀_eq]
        have heq0 : edgeParam e 0 = edgePoint e 0 le_rfl (edgeLen_pos e).le := by
          apply ext_coord; intro d
          change edgeCoord e ((0 : ℝ) * edgeLen e) d = edgeCoord e 0 d
          simp
        rw [heq0, edgePoint_zero he0]
      let φ : I → I := fun t ↦
        ⟨coord (g (seg t)).val e / edgeLen e,
          div_nonneg (coord_nonneg _ e) (edgeLen_pos e).le,
          (div_le_one (edgeLen_pos e)).2 (coord_le_len _ e)⟩
      have hφ_cont : Continuous φ :=
        (((continuous_coord e).comp (continuous_subtypeVal.comp (hg.comp hseg_cont))).div_const
          (edgeLen e)).subtype_mk _
      obtain ⟨t₀, ht₀⟩ := UnitInterval.exists_isFixedPt hφ_cont
      have ht₀_val : coord (g (seg t₀)).val e = (t₀ : ℝ) * edgeLen e := by
        have h1 : coord (g (seg t₀)).val e / edgeLen e = (t₀ : ℝ) := congrArg Subtype.val ht₀
        exact (div_eq_iff (edgeLen_pos e).ne').1 h1
      have ht₀_pos : 0 < (t₀ : ℝ) := by
        refine lt_of_le_of_ne t₀.property.1 fun h0 ↦ ?_
        have ht0 : t₀ = 0 := Subtype.ext h0.symm
        rw [ht0, hseg0] at ht₀_val
        have hzero : ((0 : I) : ℝ) * edgeLen e = 0 := by norm_num
        rw [hzero] at ht₀_val
        linarith
      have hg_pos : 0 < coord (g (seg t₀)).val e := ht₀_val.symm ▸ mul_pos ht₀_pos (edgeLen_pos e)
      refine ⟨seg t₀, Subtype.ext ?_⟩
      rw [treeN_eq_edgePoint (g (seg t₀)) hg_pos]
      apply ext_coord; intro d
      change edgeCoord e (coord (g (seg t₀)).val e) d = edgeCoord e ((t₀ : ℝ) * edgeLen e) d
      rw [ht₀_val]

end RigidDendriteConstruction

open RigidDendriteConstruction

/-! ### Properties of `RigidDendrite` -/

namespace RigidDendrite

/-- The root endpoint of `RigidDendrite`. -/
def root : RigidDendrite := rootPt

/-- `RigidDendrite` is compact. -/
theorem compactSpace : CompactSpace RigidDendrite :=
  isCompact_iff_compactSpace.1 isClosed_isDendritePoint.isCompact

/-- `RigidDendrite` is Hausdorff. -/
theorem t2Space : T2Space RigidDendrite := inferInstance

/-- `RigidDendrite` is second-countable. -/
theorem secondCountableTopology : SecondCountableTopology RigidDendrite :=
  (⟨rfl⟩ : Topology.IsInducing (Subtype.val : RigidDendrite → ℕ → I)).secondCountableTopology

/-- `RigidDendrite` is separable. -/
theorem separableSpace : SeparableSpace RigidDendrite := by
  have _ : SecondCountableTopology RigidDendrite := secondCountableTopology
  exact inferInstance

/-- `RigidDendrite` is metrizable. -/
theorem metrizableSpace : MetrizableSpace RigidDendrite := by
  have _ : SecondCountableTopology RigidDendrite := secondCountableTopology
  exact metrizableSpace_of_t3_secondCountable RigidDendrite

/-- `RigidDendrite` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace RigidDendrite := by
  have _ : CompactSpace RigidDendrite := compactSpace
  have _ : MetrizableSpace RigidDendrite := metrizableSpace
  let _ : MetricSpace RigidDendrite := metrizableSpaceMetric RigidDendrite
  exact inferInstance

/-- `RigidDendrite` is a Polish space. -/
theorem polishSpace : PolishSpace RigidDendrite := by
  have _ : SecondCountableTopology RigidDendrite := secondCountableTopology
  have _ : IsCompletelyMetrizableSpace RigidDendrite := isCompletelyMetrizableSpace
  exact inferInstance

/-- `RigidDendrite` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace RigidDendrite := by
  have _ : CompactSpace RigidDendrite := compactSpace
  exact inferInstance

/-- `RigidDendrite` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace RigidDendrite := by
  have _ : CompactSpace RigidDendrite := compactSpace
  exact inferInstance

/-- `RigidDendrite` is nontrivial. -/
theorem nontrivial : Nontrivial RigidDendrite := ⟨⟨tip0, rootPt, tip0_ne_root⟩⟩

/-- `RigidDendrite` is contractible (via geodesic retraction to the root). -/
theorem contractibleSpace : ContractibleSpace RigidDendrite := by
  let H : ContinuousMap.Homotopy (ContinuousMap.const RigidDendrite rootPt)
      (ContinuousMap.id RigidDendrite) :=
    { toFun := fun p ↦ geodesic ((p.1 : ℝ) * totalLen p.2) p.2
      continuous_toFun := continuous_geodesic.comp
        (((continuous_subtypeVal.comp continuous_fst).mul
          (continuous_totalLen.comp continuous_snd)).prodMk continuous_snd)
      map_zero_left := fun x ↦ by simp [geodesic_zero]
      map_one_left := fun x ↦ by simp [geodesic_totalLen] }
  exact (contractible_iff_id_nullhomotopic RigidDendrite).2 ⟨rootPt, ⟨H.symm⟩⟩

/-- `RigidDendrite` is path-connected. -/
theorem pathConnectedSpace : PathConnectedSpace RigidDendrite := by
  have _ : ContractibleSpace RigidDendrite := contractibleSpace
  have _ : PathPreconnectedSpace RigidDendrite := PolishSpaces.contractible_pathPreconnected
  exact ⟨⟨rootPt⟩, fun x y ↦ PathPreconnectedSpace.joined x y⟩

/-- `RigidDendrite` is connected. -/
theorem connectedSpace : ConnectedSpace RigidDendrite := by
  have _ : PathConnectedSpace RigidDendrite := pathConnectedSpace
  exact inferInstance

/-- Local connectedness neighborhood basis at the root `rootPt`. -/
private theorem exists_connected_nhd_at_root {U : Set RigidDendrite} (hU : U ∈ 𝓝 rootPt) :
    ∃ V ∈ 𝓝 rootPt, IsPreconnected V ∧ V ⊆ U := by
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
  obtain ⟨F0, ε, hε, hbox⟩ := exists_coord_box_subset hWo hxW
  let F : Finset ℕ := (insert 0 F0).biUnion ancestors
  have hF0_sub : F0 ⊆ F := fun e he ↦
    Finset.mem_biUnion.2 ⟨e, Finset.mem_insert_of_mem he, mem_ancestors_self e⟩
  have hF_anc : ∀ e ∈ F, ∀ a ∈ ancestors e, a ∈ F := fun e he a ha ↦ by
    obtain ⟨d, hd, hed⟩ := Finset.mem_biUnion.1 he
    exact Finset.mem_biUnion.2 ⟨d, hd, ancestors_trans ha hed⟩
  let Fch : Finset ℕ := F.filter (fun c ↦ c ≠ 0 ∧ parent c = 0)
  let c : ℝ := min (min 1 ε) (if h : Fch.Nonempty then Fch.inf' h attach else 1)
  have hc_pos : 0 < c := by
    simp only [c, lt_min_iff]
    refine ⟨⟨zero_lt_one, hε⟩, ?_⟩
    split_ifs with h
    · exact (Finset.lt_inf'_iff h).2 fun e _ ↦ attach_pos e
    · exact zero_lt_one
  let V : Set RigidDendrite := {y | coord y 0 < c}
  have hVsub : V ⊆ U := (hbox.trans hWU).trans' fun y hy e heF0 ↦ by
    rw [coord_rootPt, sub_zero, abs_of_nonneg (coord_nonneg y e)]
    by_cases he0 : e = 0
    · subst he0
      exact lt_of_lt_of_le hy ((min_le_left _ _).trans (min_le_right _ _))
    · by_contra hge
      have hy_pos : 0 < coord y e := by linarith
      obtain ⟨ch, hch, hch0, hpch⟩ := exists_child_of_strictAncestors
        (Finset.mem_erase.2 ⟨Ne.symm he0, zero_mem_ancestors e⟩)
      have hch_mem : ch ∈ Fch := Finset.mem_filter.2
        ⟨hF_anc e (hF0_sub heF0) ch hch, hch0, hpch⟩
      have hych : 0 < coord y ch := coord_pos_of_ancestor y hch hy_pos
      have hy0_eq : coord y 0 = attach ch := hpch ▸ coord_parent_of_pos y hch0 hych
      have hc_le : c ≤ attach ch := by
        refine (min_le_right _ _).trans ?_
        rw [dite_eq_left ⟨ch, hch_mem⟩]
        exact Finset.inf'_le attach hch_mem
      linarith [show coord y 0 < c from hy]
  have hVnhd : V ∈ 𝓝 rootPt :=
    (isOpen_Iio.preimage (continuous_coord 0)).mem_nhds
      (by change coord rootPt 0 < c; rw [coord_rootPt]; exact hc_pos)
  exact ⟨V, hVnhd, isPreconnected_lower 0, hVsub⟩

/-- `RigidDendrite` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace RigidDendrite := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x U hU
  by_cases hx0 : coord x 0 = 0
  · have hx_root : x = rootPt := (eq_rootPt_iff x).2 hx0
    subst hx_root
    exact exists_connected_nhd_at_root hU
  · obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
    obtain ⟨F0, ε, hε, hbox⟩ := exists_coord_box_subset hWo hxW
    let F : Finset ℕ := (insert 0 F0).biUnion ancestors
    have hF0_sub : F0 ⊆ F := fun e he ↦
      Finset.mem_biUnion.2 ⟨e, Finset.mem_insert_of_mem he, mem_ancestors_self e⟩
    have hF_anc : ∀ e ∈ F, ∀ a ∈ ancestors e, a ∈ F := fun e he a ha ↦ by
      obtain ⟨d, hd, hed⟩ := Finset.mem_biUnion.1 he
      exact Finset.mem_biUnion.2 ⟨d, hd, ancestors_trans ha hed⟩
    have hx0_pos : 0 < coord x 0 := lt_of_le_of_ne (coord_nonneg x 0) (Ne.symm hx0)
    let Fpos := F.filter (fun e ↦ 0 < coord x e)
    have hFpos_ne : Fpos.Nonempty := ⟨0, Finset.mem_filter.2
      ⟨Finset.mem_biUnion.2 ⟨0, Finset.mem_insert_self _ _, mem_ancestors_self 0⟩, hx0_pos⟩⟩
    let e₀ := Fpos.max' hFpos_ne
    have he₀_pos : 0 < coord x e₀ := (Finset.mem_filter.1 (Finset.max'_mem Fpos hFpos_ne)).2
    let a := coord x e₀
    let Fdiff := F.filter (fun c ↦ c ≠ 0 ∧ parent c = e₀ ∧ attach c ≠ a)
    let δ : ℝ := min (min a ε)
      (if h : Fdiff.Nonempty then Fdiff.inf' h (fun c ↦ |attach c - a|) else 1)
    have hδ_pos : 0 < δ := by
      simp only [δ, lt_min_iff]
      refine ⟨⟨he₀_pos, hε⟩, ?_⟩
      split_ifs with h
      · exact (Finset.lt_inf'_iff h).2 fun c hc ↦
          abs_pos.2 (sub_ne_zero.2 (Finset.mem_filter.1 hc).2.2.2)
      · exact zero_lt_one
    let G := F.filter (fun c ↦ c ≠ 0 ∧ parent c = e₀ ∧ attach c = a)
    let Fch2 (c : ℕ) : Finset ℕ := F.filter (fun c' ↦ c' ≠ 0 ∧ parent c' = c)
    let η (c : ℕ) : ℝ := min ε (if h : (Fch2 c).Nonempty then (Fch2 c).inf' h attach else 1)
    have hη_pos : ∀ c, 0 < η c := fun c ↦ by
      simp only [η, lt_min_iff]
      refine ⟨hε, ?_⟩
      split_ifs with h
      · exact (Finset.lt_inf'_iff h).2 fun c' _ ↦ attach_pos c'
      · exact zero_lt_one
    have hx_G_zero : ∀ c ∈ G, coord x c = 0 := fun c hc ↦ by
      have hcF : c ∈ F := (Finset.mem_filter.1 hc).1
      have hc_gt : e₀ < c := by
        have := parent_lt (Finset.mem_filter.1 hc).2.1
        rw [(Finset.mem_filter.1 hc).2.2.1] at this; exact this
      by_contra hne
      have hpos : 0 < coord x c := lt_of_le_of_ne (coord_nonneg x c) (Ne.symm hne)
      exact not_lt_of_ge (Finset.le_max' Fpos c (Finset.mem_filter.2 ⟨hcF, hpos⟩)) hc_gt
    let V : Set RigidDendrite :=
      {y | a - δ < coord y e₀ ∧ coord y e₀ < a + δ ∧ ∀ c ∈ G, coord y c < η c}
    have hVo : IsOpen V := by
      have heq : V = {y | a - δ < coord y e₀} ∩ {y | coord y e₀ < a + δ} ∩
          ⋂ c ∈ G, {y | coord y c < η c} := by
        ext y; simp [V, and_assoc]
      rw [heq]
      exact ((isOpen_Ioi.preimage (continuous_coord e₀)).inter
        (isOpen_Iio.preimage (continuous_coord e₀))).inter
        (isOpen_biInter_finset fun c _ ↦ isOpen_Iio.preimage (continuous_coord c))
    have hxV : x ∈ V :=
      ⟨by linarith, by linarith, fun c hc ↦ by rw [hx_G_zero c hc]; exact hη_pos c⟩
    have hVsub : V ⊆ U := by
      refine (hbox.trans hWU).trans' fun y ⟨hy1, hy2, hyG⟩ e heF0 ↦ ?_
      have heF : e ∈ F := hF0_sub heF0
      have hye₀_pos : 0 < coord y e₀ := by
        have : δ ≤ a := (min_le_left _ _).trans (min_le_left _ _)
        linarith
      by_cases hee : e = e₀
      · subst hee
        have hδe : δ ≤ ε := (min_le_left _ _).trans (min_le_right _ _)
        rw [abs_lt]; constructor <;> linarith
      · by_cases hanc : e ∈ ancestors e₀
        · rw [coord_eq_of_strictAncestor (Finset.mem_erase.2 ⟨hee, hanc⟩) hye₀_pos he₀_pos,
            sub_self, abs_zero]
          exact hε
        · have hxe0 : coord x e = 0 := by
            by_contra hne
            have hpos : 0 < coord x e := lt_of_le_of_ne (coord_nonneg x e) (Ne.symm hne)
            have hle : e ≤ e₀ := Finset.le_max' Fpos e (Finset.mem_filter.2 ⟨heF, hpos⟩)
            rcases support_comparable x hpos he₀_pos with h1 | h2
            · exact hanc h1
            · have := le_of_mem_ancestors h2; omega
          rw [hxe0, sub_zero, abs_of_nonneg (coord_nonneg y e)]
          by_cases he₀anc : e₀ ∈ ancestors e
          · have hst : e₀ ∈ strictAncestors e :=
              Finset.mem_erase.2 ⟨Ne.symm hee, he₀anc⟩
            obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors hst
            have hcF : c ∈ F := hF_anc e heF c hc
            by_cases hca : attach c = a
            · have hcG : c ∈ G := Finset.mem_filter.2 ⟨hcF, hc0, hpc, hca⟩
              by_cases hec : e = c
              · subst hec
                exact lt_of_lt_of_le (hyG e hcG) (min_le_left _ _)
              · by_contra hge
                have hye_pos : 0 < coord y e := by linarith
                obtain ⟨c', hc', hc'0, hpc'⟩ := exists_child_of_strictAncestors
                  (Finset.mem_erase.2 ⟨Ne.symm hec, hc⟩)
                have hc'F : c' ∈ Fch2 c := Finset.mem_filter.2
                  ⟨hF_anc e heF c' hc', hc'0, hpc'⟩
                have hyc' : 0 < coord y c' := coord_pos_of_ancestor y hc' hye_pos
                have hyc_eq : coord y c = attach c' := hpc' ▸ coord_parent_of_pos y hc'0 hyc'
                have hη_le : η c ≤ attach c' := by
                  refine (min_le_right _ _).trans ?_
                  rw [dite_eq_left ⟨c', hc'F⟩]
                  exact Finset.inf'_le attach hc'F
                linarith [hyG c hcG]
            · have hcDiff : c ∈ Fdiff := Finset.mem_filter.2 ⟨hcF, hc0, hpc, hca⟩
              have hδ_le : δ ≤ |attach c - a| := by
                refine (min_le_right _ _).trans ?_
                rw [dite_eq_left ⟨c, hcDiff⟩]
                exact Finset.inf'_le (fun c ↦ |attach c - a|) hcDiff
              have hye0 : coord y e = 0 := by
                by_contra hne
                have hpos : 0 < coord y e := lt_of_le_of_ne (coord_nonneg y e) (Ne.symm hne)
                have hyc := coord_pos_of_ancestor y hc hpos
                have hye₀_eq : coord y e₀ = attach c := hpc ▸ coord_parent_of_pos y hc0 hyc
                have habs : |attach c - a| < δ := by
                  rw [← hye₀_eq, abs_lt]; constructor <;> linarith
                linarith
              rw [hye0]; exact hε
          · have hye0 : coord y e = 0 := by
              by_contra hne
              have hpos : 0 < coord y e := lt_of_le_of_ne (coord_nonneg y e) (Ne.symm hne)
              rcases support_comparable y hpos hye₀_pos with h1 | h2
              · exact hanc h1
              · exact he₀anc h2
            rw [hye0]; exact hε
    let base := edgePoint e₀ a (coord_nonneg x e₀) (coord_le_len x e₀)
    have hVconn : IsPreconnected V := by
      refine isPreconnected_of_paths_to (b := base) fun y ⟨hy1, hy2, hyG⟩ ↦ ?_
      have hye₀_pos : 0 < coord y e₀ := by
        have : δ ≤ a := (min_le_left _ _).trans (min_le_left _ _)
        linarith
      let ye := edgePoint e₀ (coord y e₀) (coord_nonneg y e₀) (coord_le_len y e₀)
      let γ1 : Path y ye :=
        { toFun := fun t ↦ geodesic
            ((1 - (t : ℝ)) * totalLen y + (t : ℝ) * (prefixLen e₀ y + coord y e₀)) y
          continuous_toFun := continuous_geodesic.comp
            (Continuous.prodMk (by fun_prop) continuous_const)
          source' := by simp [geodesic_totalLen]
          target' := by simpa [ye] using geodesic_at_edge hye₀_pos }
      let γ2 : Path ye base :=
        { toFun := edgeSegment e₀ (coord_nonneg y e₀) (coord_le_len y e₀)
            (coord_nonneg x e₀) (coord_le_len x e₀)
          continuous_toFun := continuous_edgeSegment e₀ _ _ _ _
          source' := by
            apply ext_coord; intro d
            change edgeCoord e₀ ((1 - (0 : ℝ)) * coord y e₀ + (0 : ℝ) * a) d = edgeCoord e₀ _ d
            simp
          target' := by
            apply ext_coord; intro d
            change edgeCoord e₀ ((1 - (1 : ℝ)) * coord y e₀ + (1 : ℝ) * a) d = edgeCoord e₀ a d
            simp }
      have hγ1 : ∀ s : I, γ1 s ∈ V := fun s ↦ by
        have heq := coord_geodesic_convex_eq y e₀ s
        refine ⟨?_, ?_, fun c hc ↦ lt_of_le_of_lt (coord_geodesic_le _ y c) (hyG c hc)⟩
        · change a - δ < coord (geodesic _ y) e₀; rw [heq]; exact hy1
        · change coord (geodesic _ y) e₀ < a + δ; rw [heq]; exact hy2
      have hγ2 : ∀ s : I, γ2 s ∈ V := fun s ↦ by
        have hval : coord (γ2 s) e₀ = (1 - (s : ℝ)) * coord y e₀ + (s : ℝ) * a :=
          edgeCoord_self e₀ _
        refine ⟨by rw [hval]; exact lt_convex_comb s.property.1 s.property.2 hy1 (by linarith),
          by rw [hval]; exact convex_comb_lt s.property.1 s.property.2 hy2 (by linarith),
          fun c hc ↦ ?_⟩
        have hnot : c ∉ ancestors e₀ := fun h ↦ by
          have hle := le_of_mem_ancestors h
          have hlt := parent_lt (Finset.mem_filter.1 hc).2.1
          rw [(Finset.mem_filter.1 hc).2.2.1] at hlt
          omega
        change edgeCoord e₀ _ c < η c
        rw [edgeCoord_of_notMem e₀ _ hnot]
        exact hη_pos c
      refine ⟨γ1.trans γ2, ?_⟩
      rintro z ⟨t, rfl⟩
      simp only [Path.trans_apply]
      split_ifs
      · exact hγ1 _
      · exact hγ2 _
    exact ⟨V, hVo.mem_nhds hxV, hVconn, hVsub⟩

/-- `RigidDendrite` has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty RigidDendrite := by
  have _ : CompactSpace RigidDendrite := compactSpace
  have _ : MetrizableSpace RigidDendrite := metrizableSpace
  let _ : MetricSpace RigidDendrite := metrizableSpaceMetric RigidDendrite
  refine ⟨fun f hf ↦ ?_⟩
  have hfix : ∀ N : ℕ, ∃ x : RigidDendrite, ∀ e ≤ N, coord (f x) e = coord x e := fun N ↦ by
    let g : TreeN (N + 1) → TreeN (N + 1) :=
      fun x ↦ ⟨trunc (N + 1) (f x.val), fun d hd ↦ coord_trunc_ge hd (f x.val)⟩
    have hg : Continuous g :=
      ((continuous_trunc (N + 1)).comp (hf.comp continuous_subtypeVal)).subtype_mk _
    obtain ⟨x, hx⟩ := (fixedPointProperty_treeN N).out g hg
    refine ⟨x.val, fun e he ↦ ?_⟩
    have h1 := congrArg (fun z : TreeN (N + 1) ↦ coord z.val e) hx
    simpa [g, coord_trunc_lt (Nat.lt_succ_of_le he)] using h1
  choose seq hseq using hfix
  obtain ⟨x, -, φ, hφ_mono, hφ_lim⟩ := isCompact_univ.tendsto_subseq (fun n ↦ mem_univ (seq n))
  refine ⟨x, ext_coord fun e ↦ ?_⟩
  have hlim1 : Tendsto (fun k ↦ coord (f (seq (φ k))) e) atTop (𝓝 (coord (f x) e)) :=
    ((continuous_coord e).comp hf).continuousAt.tendsto.comp hφ_lim
  have hlim2 : Tendsto (fun k ↦ coord (seq (φ k)) e) atTop (𝓝 (coord x e)) :=
    (continuous_coord e).continuousAt.tendsto.comp hφ_lim
  have hev : ∀ᶠ k in atTop, coord (f (seq (φ k))) e = coord (seq (φ k)) e :=
    eventually_atTop.2 ⟨e, fun k hk ↦ hseq (φ k) e (hk.trans (hφ_mono.id_le k))⟩
  exact tendsto_nhds_unique (hlim1.congr' hev) hlim2

/-- `RigidDendrite` has a countable dispersion set (non-dyadic rational points on all edges). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet RigidDendrite := by
  have hnd_nonneg : ∀ e j k : ℕ, 0 ≤ nonDyadic j k * edgeLen e := fun e j k ↦ by
    unfold nonDyadic edgeLen; positivity
  let D : Set RigidDendrite :=
    {p | ∃ e j k : ℕ, ∃ h : nonDyadic j k * edgeLen e ≤ edgeLen e,
      p = edgePoint e (nonDyadic j k * edgeLen e) (hnd_nonneg e j k) h}
  have hDc : D.Countable := by
    let g : ℕ × ℕ × ℕ → RigidDendrite := fun ⟨e, j, k⟩ ↦
      if h : nonDyadic j k * edgeLen e ≤ edgeLen e then
        edgePoint e (nonDyadic j k * edgeLen e) (hnd_nonneg e j k) h
      else rootPt
    refine (countable_range g).mono ?_
    rintro p ⟨e, j, k, h, rfl⟩
    exact ⟨⟨e, j, k⟩, by simp [g, h]⟩
  refine ⟨D, hDc, fun S hSD hSconn x hx y hy ↦ ?_⟩
  by_contra hxy
  have hex : ∃ e : ℕ, coord x e ≠ coord y e := by
    by_contra hall
    push Not at hall
    exact hxy (ext_coord hall)
  obtain ⟨e, hene⟩ := hex
  have hsep : ∀ u v : RigidDendrite, u ∈ S → v ∈ S → coord u e < coord v e → False := by
    intro u v hu hv hlt
    have hlo : 0 ≤ coord u e / edgeLen e := div_nonneg (coord_nonneg u e) (edgeLen_pos e).le
    have hhi : coord v e / edgeLen e ≤ 1 := (div_le_one (edgeLen_pos e)).2 (coord_le_len v e)
    have hbtwn : coord u e / edgeLen e < coord v e / edgeLen e :=
      div_lt_div_of_pos_right hlt (edgeLen_pos e)
    obtain ⟨j, k, hj1, hj2⟩ := exists_nonDyadic_btwn hlo hbtwn hhi
    let q := nonDyadic j k * edgeLen e
    have hqu : coord u e < q := (div_lt_iff₀ (edgeLen_pos e)).1 hj1
    have hqv : q < coord v e := (lt_div_iff₀ (edgeLen_pos e)).1 hj2
    have hqpos : 0 < q := lt_of_le_of_lt (coord_nonneg u e) hqu
    have hqle : q ≤ edgeLen e := (le_of_lt hqv).trans (coord_le_len v e)
    let p := edgePoint e q hqpos.le hqle
    have hpD : p ∈ D := ⟨e, j, k, hqle, rfl⟩
    let U : Set RigidDendrite := {z | coord z e < q}
    let V : Set RigidDendrite := {z | q < coord z e}
    have hcov : S ⊆ U ∪ V := fun z hzS ↦ by
      by_contra hnot
      have h1 : ¬coord z e < q := fun h ↦ hnot (Or.inl h)
      have h2 : ¬q < coord z e := fun h ↦ hnot (Or.inr h)
      have hze : coord z e = q := le_antisymm (not_lt.1 h2) (not_lt.1 h1)
      have hzp : z = p := by
        apply ext_coord; intro d
        by_cases hde : d = e
        · subst hde; rw [hze, coord_edgePoint_self]
        · by_cases hd : d ∈ ancestors e
          · exact coord_eq_of_strictAncestor (Finset.mem_erase.2 ⟨hde, hd⟩)
              (hze.symm ▸ hqpos) (by rw [coord_edgePoint_self]; exact hqpos)
          · rw [coord_edgePoint_notMem _ _ _ _ hd]
            by_contra hne
            have hpos : 0 < coord z d := lt_of_le_of_ne (coord_nonneg z d) (Ne.symm hne)
            rcases support_comparable z hpos (hze.symm ▸ hqpos) with h1 | h2
            · exact hd h1
            · obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors
                (Finset.mem_erase.2 ⟨fun h ↦ hd (by rw [← h]; exact mem_ancestors_self e), h2⟩)
              have hzc := coord_pos_of_ancestor z hc hpos
              have hat := coord_parent_of_pos z hc0 hzc
              rw [hpc, hze] at hat
              have hbp : branchParent (branchOf c) = e := by simpa [parent, hc0] using hpc
              have heq_nd : nonDyadic j k * edgeLen e =
                  dyadic (branchSlot (branchOf c)) * edgeLen e := by
                simpa [q, attach, branchAttach, hbp] using hat
              exact nonDyadic_ne_dyadic j k (branchSlot (branchOf c))
                (mul_right_cancel₀ (edgeLen_pos e).ne' heq_nd)
      exact hSD hzS (hzp ▸ hpD)
    obtain ⟨z, -, hzU, hzV⟩ := hSconn U V (isOpen_Iio.preimage (continuous_coord e))
      (isOpen_Ioi.preimage (continuous_coord e)) hcov ⟨u, hu, hqu⟩ ⟨v, hv, hqv⟩
    exact lt_asymm (show coord z e < q from hzU) (show q < coord z e from hzV)
  rcases lt_or_gt_of_ne hene with hlt | hgt
  · exact hsep x y hx hy hlt
  · exact hsep y x hy hx hgt

/-- `RigidDendrite` has covering dimension at most `1`. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace RigidDendrite := by
  have _ : SigmaCompactSpace RigidDendrite := sigmaCompactSpace
  have _ : HasCountableDispersionSet RigidDendrite := hasCountableDispersionSet
  exact PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne

/-- `RigidDendrite` is rigid: its only autohomeomorphism is the identity. -/
theorem rigidSpace : RigidSpace RigidDendrite := by
  refine ⟨fun h ↦ ?_⟩
  have hfix_branch : ∀ k : ℕ, h (branchPoint k) = branchPoint k := fun k ↦ by
    obtain ⟨Uk, hUko, hUkne, hUkdisj, hUkconn, -, hUkcov⟩ := branchPoint_complement_partition k
    let U' : Fin (k + 3) → Set ({h (branchPoint k)}ᶜ : Set RigidDendrite) :=
      fun i ↦ Subtype.val ⁻¹' (h '' Uk i)
    have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
      (h.isOpenMap _ (hUko i)).preimage continuous_subtypeVal
    have hU'ne : ∀ i, (U' i).Nonempty := fun i ↦ by
      obtain ⟨x, hxU, -⟩ := hUkne i
      have hxne : x ≠ branchPoint k := by
        have hxmem : x ∈ ({branchPoint k}ᶜ : Set RigidDendrite) := hUkcov ▸ mem_iUnion.2 ⟨i, hxU⟩
        exact hxmem
      exact ⟨⟨h x, fun heq ↦ hxne (h.injective heq)⟩, x, hxU, rfl⟩
    have hU'disj : Pairwise (Disjoint on U') := fun i₁ i₂ hne ↦ by
      refine Set.disjoint_left.2 fun y hy₁ hy₂ ↦ ?_
      obtain ⟨x₁, hx₁, heq₁⟩ := hy₁
      obtain ⟨x₂, hx₂, heq₂⟩ := hy₂
      have hx : x₁ = x₂ := h.injective (heq₁.trans heq₂.symm)
      exact Set.disjoint_left.1 (hUkdisj hne) hx₁ (hx ▸ hx₂)
    have hU'cov : (⋃ i, U' i) = univ := by
      ext ⟨y, hy⟩
      simp only [U', mem_iUnion, mem_preimage, mem_image, mem_univ, iff_true]
      have hpre : h.symm y ∈ ({branchPoint k}ᶜ : Set RigidDendrite) := fun heq ↦
        hy (by simpa using congrArg h heq)
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hUkcov.symm ▸ hpre)
      exact ⟨i, h.symm y, hi, h.apply_symm_apply y⟩
    have hmem : h (branchPoint k) ∈ range branchPoint := by
      by_contra hnot
      obtain ⟨⟨V, hVconn, hVcov⟩, -⟩ := nonBranchPoint_complement_le_two hnot
      let V' : Fin 2 → Set ({h (branchPoint k)}ᶜ : Set RigidDendrite) :=
        fun j ↦ Subtype.val ⁻¹' V j
      have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
        rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
        have himg : Subtype.val '' V' j = V j := by
          rw [image_preimage_eq_inter_range, Subtype.range_coe]
          exact inter_eq_left.2 (hVcov ▸ subset_iUnion V j)
        rw [himg]
        exact hVconn j
      have hV'cov : (⋃ j, V' j) = univ := by
        ext ⟨y, hy⟩
        simp only [V', mem_iUnion, mem_preimage, mem_univ, iff_true]
        exact mem_iUnion.1 (hVcov.symm ▸ hy)
      have hle := card_le_of_open_disjoint_and_preconnected_cover U' hU'o hU'ne hU'disj hU'cov
        V' hV'c hV'cov
      omega
    obtain ⟨k', hk'⟩ := hmem
    have hle1 : k + 3 ≤ k' + 3 := by
      obtain ⟨Vk', -, -, -, hVk'conn, -, hVk'cov⟩ := branchPoint_complement_partition k'
      let V' : Fin (k' + 3) → Set ({h (branchPoint k)}ᶜ : Set RigidDendrite) :=
        fun j ↦ Subtype.val ⁻¹' Vk' j
      have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
        rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
        have himg : Subtype.val '' V' j = Vk' j := by
          rw [image_preimage_eq_inter_range, Subtype.range_coe, ← hk']
          exact inter_eq_left.2 (hVk'cov ▸ subset_iUnion Vk' j)
        rw [himg]
        exact hVk'conn j
      have hV'cov : (⋃ j, V' j) = univ := by
        ext ⟨y, hy⟩
        simp only [V', mem_iUnion, mem_preimage, mem_univ, iff_true]
        rw [← hk'] at hy
        exact mem_iUnion.1 (hVk'cov.symm ▸ hy)
      exact card_le_of_open_disjoint_and_preconnected_cover U' hU'o hU'ne hU'disj hU'cov
        V' hV'c hV'cov
    have hle2 : k' + 3 ≤ k + 3 := by
      obtain ⟨Uk', hUk'o, hUk'ne, hUk'disj, -, -, hUk'cov⟩ := branchPoint_complement_partition k'
      let U'' : Fin (k' + 3) → Set ({branchPoint k}ᶜ : Set RigidDendrite) :=
        fun i ↦ Subtype.val ⁻¹' (h.symm '' Uk' i)
      have hU''o : ∀ i, IsOpen (U'' i) := fun i ↦
        (h.symm.isOpenMap _ (hUk'o i)).preimage continuous_subtypeVal
      have hU''ne : ∀ i, (U'' i).Nonempty := fun i ↦ by
        obtain ⟨x, hxU, -⟩ := hUk'ne i
        have hxne : x ≠ branchPoint k' := by
          have hxmem : x ∈ ({branchPoint k'}ᶜ : Set RigidDendrite) :=
            hUk'cov ▸ mem_iUnion.2 ⟨i, hxU⟩
          exact hxmem
        refine ⟨⟨h.symm x, fun heq ↦ hxne ?_⟩, x, hxU, rfl⟩
        have := congrArg h heq
        simpa [hk'] using this
      have hU''disj : Pairwise (Disjoint on U'') := fun i₁ i₂ hne ↦ by
        refine Set.disjoint_left.2 fun y hy₁ hy₂ ↦ ?_
        obtain ⟨x₁, hx₁, heq₁⟩ := hy₁
        obtain ⟨x₂, hx₂, heq₂⟩ := hy₂
        have hx : x₁ = x₂ := h.symm.injective (heq₁.trans heq₂.symm)
        exact Set.disjoint_left.1 (hUk'disj hne) hx₁ (hx ▸ hx₂)
      have hU''cov : (⋃ i, U'' i) = univ := by
        ext ⟨y, hy⟩
        simp only [U'', mem_iUnion, mem_preimage, mem_image, mem_univ, iff_true]
        have hpre : h y ∈ ({branchPoint k'}ᶜ : Set RigidDendrite) := fun heq ↦
          hy (h.injective (heq.trans hk'))
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hUk'cov.symm ▸ hpre)
        exact ⟨i, h y, hi, h.symm_apply_apply y⟩
      let V'' : Fin (k + 3) → Set ({branchPoint k}ᶜ : Set RigidDendrite) :=
        fun j ↦ Subtype.val ⁻¹' Uk j
      have hV''c : ∀ j, IsPreconnected (V'' j) := fun j ↦ by
        rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
        have himg : Subtype.val '' V'' j = Uk j := by
          rw [image_preimage_eq_inter_range, Subtype.range_coe]
          exact inter_eq_left.2 (hUkcov ▸ subset_iUnion Uk j)
        rw [himg]
        exact hUkconn j
      have hV''cov : (⋃ j, V'' j) = univ := by
        ext ⟨y, hy⟩
        simp only [V'', mem_iUnion, mem_preimage, mem_univ, iff_true]
        exact mem_iUnion.1 (hUkcov.symm ▸ hy)
      exact card_le_of_open_disjoint_and_preconnected_cover U'' hU''o hU''ne hU''disj hU''cov
        V'' hV''c hV''cov
    have hkeq : k = k' := by omega
    rw [← hk', hkeq]
  apply Homeomorph.ext
  intro x
  exact congrFun (Continuous.ext_on dense_range_branchPoint h.continuous continuous_id
    (fun _ ⟨k, hk⟩ ↦ hk ▸ hfix_branch k)) x

/-- `RigidDendrite` does not embed into `ℝ` (removing `branchPoint 0` produces `3` components,
impossible in a connected subspace of `ℝ`). -/
theorem not_embeddableInRealLine : ¬EmbeddableInRealLine RigidDendrite := by
  rintro ⟨f, hf⟩
  have _ : ConnectedSpace RigidDendrite := connectedSpace
  obtain ⟨U, hUo, hUne, hUdisj, -, -, hUcov⟩ := branchPoint_complement_partition 0
  let U' : Fin 3 → Set ({branchPoint 0}ᶜ : Set RigidDendrite) :=
    fun i ↦ Subtype.val ⁻¹' U i
  have hU'o : ∀ i, IsOpen (U' i) := fun i ↦ (hUo i).preimage continuous_subtypeVal
  have hU'ne : ∀ i, (U' i).Nonempty := fun i ↦ by
    obtain ⟨x, hxU, -⟩ := hUne i
    have hxne : x ≠ branchPoint 0 := by
      have hxmem : x ∈ ({branchPoint 0}ᶜ : Set RigidDendrite) := hUcov ▸ mem_iUnion.2 ⟨i, hxU⟩
      exact hxmem
    exact ⟨⟨x, hxne⟩, hxU⟩
  have hU'disj : Pairwise (Disjoint on U') := fun i₁ i₂ hne ↦
    Set.disjoint_left.2 fun y hy₁ hy₂ ↦ Set.disjoint_left.1 (hUdisj hne) hy₁ hy₂
  have hU'cov : (⋃ i, U' i) = univ := by
    ext ⟨y, hy⟩
    simp only [U', mem_iUnion, mem_preimage, mem_univ, iff_true]
    exact mem_iUnion.1 (hUcov.symm ▸ hy)
  let c := f (branchPoint 0)
  let V' : Fin 2 → Set ({branchPoint 0}ᶜ : Set RigidDendrite) :=
    ![{y | f y.val < c}, {y | c < f y.val}]
  have hrange_conn : IsPreconnected (range f) := by
    rw [← image_univ]
    exact isPreconnected_univ.image f hf.continuous.continuousOn
  have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
    have hfsub : Topology.IsInducing (f ∘ Subtype.val :
        ({branchPoint 0}ᶜ : Set RigidDendrite) → ℝ) :=
      hf.isInducing.comp Topology.IsInducing.subtypeVal
    rw [← hfsub.isPreconnected_image]
    fin_cases j <;> dsimp only
    · have himg : (f ∘ Subtype.val) '' V' 0 = range f ∩ Iio c := by
        ext r
        simp only [V', Matrix.cons_val_zero, mem_image, mem_ofPred_eq, comp_apply, mem_inter_iff,
          mem_range, mem_Iio]
        constructor
        · rintro ⟨⟨x, _⟩, hlt, rfl⟩; exact ⟨⟨x, rfl⟩, hlt⟩
        · rintro ⟨⟨x, rfl⟩, hlt⟩
          exact ⟨⟨x, fun h ↦ by rw [h] at hlt; exact lt_irrefl _ hlt⟩, hlt, rfl⟩
      change IsPreconnected ((f ∘ Subtype.val) '' V' 0)
      rw [himg]
      exact (hrange_conn.ordConnected.inter ordConnected_Iio).isPreconnected
    · have himg : (f ∘ Subtype.val) '' V' 1 = range f ∩ Ioi c := by
        ext r
        simp only [V', Matrix.cons_val_one, Matrix.cons_val_zero, mem_image, mem_ofPred_eq,
          comp_apply, mem_inter_iff, mem_range, mem_Ioi]
        constructor
        · rintro ⟨⟨x, _⟩, hgt, rfl⟩; exact ⟨⟨x, rfl⟩, hgt⟩
        · rintro ⟨⟨x, rfl⟩, hgt⟩
          exact ⟨⟨x, fun h ↦ by rw [h] at hgt; exact lt_irrefl _ hgt⟩, hgt, rfl⟩
      change IsPreconnected ((f ∘ Subtype.val) '' V' 1)
      rw [himg]
      exact (hrange_conn.ordConnected.inter ordConnected_Ioi).isPreconnected
  have hV'cov : (⋃ j, V' j) = univ := by
    ext ⟨y, hy⟩
    simp only [V', mem_iUnion, Fin.exists_fin_two, Matrix.cons_val_zero, Matrix.cons_val_one,
      mem_ofPred_eq, mem_univ, iff_true]
    exact lt_or_gt_of_ne fun heq ↦ hy (hf.injective heq)
  have hle := card_le_of_open_disjoint_and_preconnected_cover U' hU'o hU'ne hU'disj hU'cov
    V' hV'c hV'cov
  omega

/-- An injective continuous map from `[0, 1]` into `RigidDendrite` has range with empty interior:
the dendrite contains no free arc. A nonempty open subset of the range contains a branch point
`branchPoint k`, and a small open arc around it would split into `k + 3 ≥ 3` nonempty disjoint
open pieces while being covered by the images of the two half-arcs. -/
theorem interior_range_eq_empty_of_injective {γ : I → RigidDendrite} (hγ : Continuous γ)
    (hinj : Injective γ) : interior (range γ) = ∅ := by
  have _ : ConnectedSpace RigidDendrite := connectedSpace
  by_contra hne
  obtain ⟨b, hbU, k, rfl⟩ := dense_range_branchPoint.inter_open_nonempty _ isOpen_interior
    (ne_empty_iff_nonempty.1 hne)
  obtain ⟨t₀, ht₀⟩ := interior_subset hbU
  have hW : IsOpen (γ ⁻¹' interior (range γ)) := isOpen_interior.preimage hγ
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW t₀ (by rw [mem_preimage, ht₀]; exact hbU)
  have hpre : ∀ a c : ℝ, IsPreconnected {t : I | a < (t : ℝ) ∧ (t : ℝ) < c} := fun a c ↦ by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
    have himg : Subtype.val '' {t : I | a < (t : ℝ) ∧ (t : ℝ) < c} = Icc (0 : ℝ) 1 ∩ Ioo a c := by
      ext r
      constructor
      · rintro ⟨t, ht, rfl⟩; exact ⟨t.property, ht⟩
      · rintro ⟨hr, hr'⟩; exact ⟨⟨r, hr⟩, hr', rfl⟩
    rw [himg]
    exact (ordConnected_Icc.inter ordConnected_Ioo).isPreconnected
  let J : Set I := {t | (t₀ : ℝ) - ε < t ∧ (t : ℝ) < t₀ + ε}
  have hJW : J ⊆ γ ⁻¹' interior (range γ) := fun t ht ↦ hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_lt_iff]
    constructor <;> linarith [ht.1, ht.2])
  have hJo : IsOpen J := (isOpen_lt continuous_const continuous_subtypeVal).inter
    (isOpen_lt continuous_subtypeVal continuous_const)
  have hV : IsOpen (γ '' J) := by
    have heq : γ '' J = interior (range γ) ∩ (γ '' Jᶜ)ᶜ := by
      ext y
      constructor
      · rintro ⟨t, ht, rfl⟩
        exact ⟨hJW ht, fun ⟨s, hs, hst⟩ ↦ hs (hinj hst ▸ ht)⟩
      · rintro ⟨hyU, hy⟩
        obtain ⟨t, rfl⟩ := interior_subset hyU
        exact ⟨t, by_contra fun h ↦ hy ⟨t, h, rfl⟩, rfl⟩
    rw [heq]
    exact isOpen_interior.inter (hγ.isClosedMap _ hJo.isClosed_compl).isOpen_compl
  have hbV : branchPoint k ∈ γ '' J := ⟨t₀, ⟨by linarith, by linarith⟩, ht₀⟩
  obtain ⟨P, hPo, hPne, hPdisj, -, -, hPcov⟩ := branchPoint_complement_partition k
  have hPb : ∀ i, P i ⊆ {branchPoint k}ᶜ := fun i ↦ hPcov ▸ subset_iUnion P i
  have hPcl : ∀ i, branchPoint k ∈ closure (P i) := fun i ↦ by
    by_contra hni
    have hcl : IsClosed (P i) := by
      refine closure_subset_iff_isClosed.1 fun x hx ↦ ?_
      have hxb : x ∈ ({branchPoint k}ᶜ : Set RigidDendrite) := fun h ↦ hni (h ▸ hx)
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hPcov.symm ▸ hxb)
      by_cases hij : i = j
      · exact hij ▸ hj
      · obtain ⟨w, hwj, hwi⟩ := mem_closure_iff.1 hx (P j) (hPo j) hj
        exact (Set.disjoint_left.1 (hPdisj hij) hwi hwj).elim
    obtain ⟨x, hx, -⟩ := hPne i
    have huniv := IsClopen.eq_univ ⟨hcl, hPo i⟩ ⟨x, hx⟩
    exact hPb i (huniv ▸ mem_univ (branchPoint k)) rfl
  let S : Set RigidDendrite := γ '' J \ {branchPoint k}
  let U' : Fin (k + 3) → Set S := fun i ↦ Subtype.val ⁻¹' P i
  have hU'o : ∀ i, IsOpen (U' i) := fun i ↦ (hPo i).preimage continuous_subtypeVal
  have hU'ne : ∀ i, (U' i).Nonempty := fun i ↦ by
    obtain ⟨y, hyV, hyP⟩ := mem_closure_iff.1 (hPcl i) _ hV hbV
    exact ⟨⟨y, hyV, hPb i hyP⟩, hyP⟩
  have hU'disj : Pairwise (Disjoint on U') := fun i₁ i₂ hne ↦
    Set.disjoint_left.2 fun y hy₁ hy₂ ↦ Set.disjoint_left.1 (hPdisj hne) hy₁ hy₂
  have hU'cov : (⋃ i, U' i) = univ := by
    ext ⟨y, hy⟩
    simp only [U', mem_iUnion, mem_preimage, mem_univ, iff_true]
    exact mem_iUnion.1 (hPcov.symm ▸ (show y ∈ ({branchPoint k}ᶜ : Set RigidDendrite) from hy.2))
  let a : Fin 2 → ℝ := ![(t₀ : ℝ) - ε, t₀]
  let c : Fin 2 → ℝ := ![(t₀ : ℝ), t₀ + ε]
  let Jf : Fin 2 → Set I := fun j ↦ {t | a j < (t : ℝ) ∧ (t : ℝ) < c j}
  have hJfS : ∀ j, γ '' Jf j ⊆ S := fun j ↦ by
    rintro _ ⟨t, ht, rfl⟩
    have hJ : t ∈ J ∧ (t : ℝ) ≠ t₀ := by
      fin_cases j
      · have h : (t₀ : ℝ) - ε < t ∧ (t : ℝ) < t₀ := ht
        exact ⟨⟨h.1, by linarith [h.2]⟩, h.2.ne⟩
      · have h : (t₀ : ℝ) < t ∧ (t : ℝ) < t₀ + ε := ht
        exact ⟨⟨by linarith [h.1], h.2⟩, h.1.ne'⟩
    refine ⟨⟨t, hJ.1, rfl⟩, fun h ↦ hJ.2 ?_⟩
    rw [← ht₀] at h
    exact congrArg Subtype.val (hinj h)
  let V : Fin 2 → Set S := fun j ↦ Subtype.val ⁻¹' (γ '' Jf j)
  have hVc : ∀ j, IsPreconnected (V j) := fun j ↦ by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
    have himg : Subtype.val '' V j = γ '' Jf j := by
      rw [image_preimage_eq_inter_range, Subtype.range_coe]
      exact inter_eq_left.2 (hJfS j)
    rw [himg]
    exact (hpre (a j) (c j)).image γ hγ.continuousOn
  have hVcov : (⋃ j, V j) = univ := by
    ext ⟨y, hy⟩
    simp only [V, mem_iUnion, mem_preimage, mem_univ, iff_true]
    obtain ⟨⟨t, htJ, rfl⟩, hyb⟩ := hy
    have htne : (t : ℝ) ≠ t₀ := fun h ↦ hyb (by rw [Subtype.ext h, ht₀]; rfl)
    rcases lt_or_gt_of_ne htne with hlt | hgt
    · exact ⟨0, t, ⟨htJ.1, hlt⟩, rfl⟩
    · exact ⟨1, t, ⟨hgt, htJ.2⟩, rfl⟩
  have hle := card_le_of_open_disjoint_and_preconnected_cover U' hU'o hU'ne hU'disj hU'cov
    V hVc hVcov
  omega

/-- `RigidDendrite` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace RigidDendrite := by
  have _ : RigidSpace RigidDendrite := rigidSpace
  have _ : Nontrivial RigidDendrite := nontrivial
  intro _
  exact not_subsingleton RigidDendrite PolishSpaces.homogeneous_rigid_subsingleton

/-- `RigidDendrite` has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint RigidDendrite := by
  have _ : ConnectedSpace RigidDendrite := connectedSpace
  have _ : Nontrivial RigidDendrite := nontrivial
  rintro ⟨x, hxo⟩
  have hcl : IsClopen ({x} : Set RigidDendrite) := ⟨isClosed_singleton, hxo⟩
  have huniv : ({x} : Set RigidDendrite) = univ := hcl.eq_univ (singleton_nonempty x)
  obtain ⟨a, b, hab⟩ := exists_pair_ne RigidDendrite
  have ha : a = x := mem_singleton_iff.1 (huniv ▸ mem_univ a)
  have hb : b = x := mem_singleton_iff.1 (huniv ▸ mem_univ b)
  exact hab (ha.trans hb.symm)

/-- `RigidDendrite` is not nowhere locally compact. -/
theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace RigidDendrite := by
  have _ : LocallyCompactSpace RigidDendrite := locallyCompactSpace
  exact fun _ ↦
    (PolishSpaces.locallyCompact_nowhereLocallyCompact_isEmpty (X := RigidDendrite)).false rootPt

/-- `RigidDendrite` is not punctiform. -/
theorem not_punctiformSpace : ¬PunctiformSpace RigidDendrite := by
  have _ : CompactSpace RigidDendrite := compactSpace
  have _ : ConnectedSpace RigidDendrite := connectedSpace
  rintro ⟨h⟩
  exact tip0_ne_root (h univ isCompact_univ isPreconnected_univ trivial trivial)

/-- `RigidDendrite` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace RigidDendrite := fun _ ↦
  not_punctiformSpace PolishSpaces.totallyDisconnected_punctiform

end RigidDendrite

/-! ### `OpenRigidDendrite` and its properties -/

/-- The open root-deleted rigid dendrite `{x : RigidDendrite // x ≠ RigidDendrite.root}`. -/
abbrev OpenRigidDendrite : Type := {x : RigidDendrite // x ≠ RigidDendrite.root}

namespace OpenRigidDendrite

/-- `OpenRigidDendrite` is Hausdorff. -/
theorem t2Space : T2Space OpenRigidDendrite := inferInstance

/-- `OpenRigidDendrite` is second-countable. -/
theorem secondCountableTopology : SecondCountableTopology OpenRigidDendrite := by
  have _ : SecondCountableTopology RigidDendrite := RigidDendrite.secondCountableTopology
  exact (⟨rfl⟩ : Topology.IsInducing
    (Subtype.val : OpenRigidDendrite → RigidDendrite)).secondCountableTopology

/-- `OpenRigidDendrite` is separable. -/
theorem separableSpace : SeparableSpace OpenRigidDendrite := by
  have _ : SecondCountableTopology OpenRigidDendrite := secondCountableTopology
  exact inferInstance

/-- `OpenRigidDendrite` is metrizable. -/
theorem metrizableSpace : MetrizableSpace OpenRigidDendrite := by
  have _ : SecondCountableTopology OpenRigidDendrite := secondCountableTopology
  exact metrizableSpace_of_t3_secondCountable OpenRigidDendrite

/-- `OpenRigidDendrite` is locally compact (as an open subspace of compact `RigidDendrite`). -/
theorem locallyCompactSpace : LocallyCompactSpace OpenRigidDendrite := by
  have _ : LocallyCompactSpace RigidDendrite := RigidDendrite.locallyCompactSpace
  exact (isOpen_compl_singleton (x := RigidDendrite.root)).locallyCompactSpace

/-- `OpenRigidDendrite` is completely metrizable (as an open subspace of `RigidDendrite`). -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace OpenRigidDendrite := by
  have _ : IsCompletelyMetrizableSpace RigidDendrite := RigidDendrite.isCompletelyMetrizableSpace
  exact (isOpen_compl_singleton (x := RigidDendrite.root)).isCompletelyMetrizableSpace

/-- `OpenRigidDendrite` is a Polish space. -/
theorem polishSpace : PolishSpace OpenRigidDendrite := by
  have _ : SecondCountableTopology OpenRigidDendrite := secondCountableTopology
  have _ : IsCompletelyMetrizableSpace OpenRigidDendrite := isCompletelyMetrizableSpace
  exact inferInstance

/-- `OpenRigidDendrite` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace OpenRigidDendrite := by
  have _ : LocallyCompactSpace OpenRigidDendrite := locallyCompactSpace
  have _ : SecondCountableTopology OpenRigidDendrite := secondCountableTopology
  exact inferInstance

/-- `OpenRigidDendrite` is not compact (its closure in `RigidDendrite` contains `root`). -/
theorem not_compactSpace : ¬CompactSpace OpenRigidDendrite := by
  intro _
  have hcmp : IsCompact (range (Subtype.val : OpenRigidDendrite → RigidDendrite)) :=
    isCompact_range continuous_subtypeVal
  have hrange : range (Subtype.val : OpenRigidDendrite → RigidDendrite) =
      {RigidDendrite.root}ᶜ := by
    ext x; simp
  rw [hrange] at hcmp
  have hclosed : IsClosed ({RigidDendrite.root}ᶜ : Set RigidDendrite) := hcmp.isClosed
  have hopen : IsOpen ({RigidDendrite.root} : Set RigidDendrite) := by
    simpa using hclosed.isOpen_compl
  exact RigidDendrite.not_hasIsolatedPoint ⟨RigidDendrite.root, hopen⟩

/-- `OpenRigidDendrite` is nontrivial. -/
theorem nontrivial : Nontrivial OpenRigidDendrite := by
  refine ⟨⟨⟨tip0, tip0_ne_root⟩, ⟨branchPoint 0, branchPoint_ne_root 0⟩, fun h ↦ ?_⟩⟩
  have h0 : coord tip0 0 = coord (branchPoint 0) 0 :=
    congrArg (fun x : OpenRigidDendrite ↦ coord x.val 0) h
  have hbp0 : branchParent 0 = 0 := rfl
  have h1 : coord tip0 0 = 1 := coord_edgePoint_self 0 1 _ _
  have h2 : coord (branchPoint 0) 0 < 1 := by
    change coord (branchPoint 0) (branchParent 0) < 1
    rw [coord_branchPoint_self]
    simpa [hbp0, edgeLen_zero] using branchAttach_lt 0
  linarith

/-- `OpenRigidDendrite` is contractible (2-stage geodesic retraction to the tip of edge `0`). -/
theorem contractibleSpace : ContractibleSpace OpenRigidDendrite := by
  let tip : OpenRigidDendrite := ⟨tip0, tip0_ne_root⟩
  let sFun : I × OpenRigidDendrite → I := fun p ↦
    ⟨max 0 (min 1 ((2 - 2 * (p.1 : ℝ)) * coord p.2.val 0 + (2 * (p.1 : ℝ) - 1))),
      le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
  let Hfun : I × OpenRigidDendrite → RigidDendrite := fun p ↦
    if (p.1 : ℝ) ≤ 1 / 2 then
      geodesic ((1 - 2 * (p.1 : ℝ)) * totalLen p.2.val + 2 * (p.1 : ℝ) * coord p.2.val 0) p.2.val
    else
      edgeParam 0 (sFun p)
  have hH_cont : Continuous Hfun := by
    refine Continuous.if_le ?_ ?_ (continuous_subtypeVal.comp continuous_fst) continuous_const ?_
    · exact continuous_geodesic.comp
        ((((continuous_const.sub (continuous_const.mul (continuous_subtypeVal.comp
          continuous_fst))).mul
          (continuous_totalLen.comp (continuous_subtypeVal.comp continuous_snd))).add
          ((continuous_const.mul (continuous_subtypeVal.comp continuous_fst)).mul
            ((continuous_coord 0).comp (continuous_subtypeVal.comp continuous_snd)))).prodMk
          (continuous_subtypeVal.comp continuous_snd))
    · refine (continuous_edgeParam 0).comp (Continuous.subtype_mk ?_ _)
      exact continuous_const.max (continuous_const.min
        (((continuous_const.sub (continuous_const.mul (continuous_subtypeVal.comp
          continuous_fst))).mul
          ((continuous_coord 0).comp (continuous_subtypeVal.comp continuous_snd))).add
          ((continuous_const.mul (continuous_subtypeVal.comp continuous_fst)).sub
            continuous_const)))
    · intro p hp
      have h1 : (1 - 2 * (p.1 : ℝ)) * totalLen p.2.val + 2 * (p.1 : ℝ) * coord p.2.val 0 =
          coord p.2.val 0 := by rw [hp]; ring
      rw [h1, geodesic_at_zero]
      apply ext_coord; intro d
      have h2 : (2 - 2 * (p.1 : ℝ)) * coord p.2.val 0 + (2 * (p.1 : ℝ) - 1) =
          coord p.2.val 0 := by rw [hp]; ring
      have hle1 : coord p.2.val 0 ≤ 1 := (coord_le_len p.2.val 0).trans (by norm_num [edgeLen])
      have hs : (sFun p : ℝ) = coord p.2.val 0 := by
        change max 0 (min 1 _) = coord p.2.val 0
        rw [h2, min_eq_right hle1, max_eq_right (coord_nonneg p.2.val 0)]
      change edgeCoord 0 (coord p.2.val 0) d = edgeCoord 0 ((sFun p : ℝ) * edgeLen 0) d
      rw [hs, edgeLen, pow_zero, mul_one]
  have hH_ne : ∀ p : I × OpenRigidDendrite, Hfun p ≠ RigidDendrite.root := fun p ↦ by
    have hx_pos : 0 < coord p.2.val 0 := coord_zero_pos_of_ne_root p.2.property
    dsimp only [Hfun]
    split_ifs with hp
    · have hpre0 : prefixLen 0 p.2.val = 0 := by simp [prefixLen, strictAncestors_zero]
      have htot := prefixLen_add_coord_le_totalLen 0 p.2.val
      rw [hpre0, zero_add] at htot
      have hge : prefixLen 0 p.2.val + coord p.2.val 0 ≤
          (1 - 2 * (p.1 : ℝ)) * totalLen p.2.val + 2 * (p.1 : ℝ) * coord p.2.val 0 := by
        rw [hpre0, zero_add]; nlinarith [p.1.property.1]
      have heq0 := coord_geodesic_eq_of_ge hge
      intro hroot
      change geodesic _ p.2.val = rootPt at hroot
      rw [hroot, coord_rootPt] at heq0
      linarith
    · have hgt : 1 / 2 < (p.1 : ℝ) := not_le.1 hp
      have hle1 : coord p.2.val 0 ≤ 1 := (coord_le_len p.2.val 0).trans (by norm_num [edgeLen])
      have hpos : 0 < (2 - 2 * (p.1 : ℝ)) * coord p.2.val 0 + (2 * (p.1 : ℝ) - 1) := by
        nlinarith [p.1.property.2]
      have hle : (2 - 2 * (p.1 : ℝ)) * coord p.2.val 0 + (2 * (p.1 : ℝ) - 1) ≤ 1 := by
        nlinarith [p.1.property.2]
      have h0 : 0 < coord (edgeParam 0 (sFun p)) 0 := by
        rw [edgeParam, coord_edgePoint_self, edgeLen_zero, mul_one]
        change 0 < max 0 (min 1 _)
        rw [min_eq_right hle, max_eq_right hpos.le]
        exact hpos
      intro hroot
      change edgeParam 0 (sFun p) = rootPt at hroot
      rw [hroot, coord_rootPt] at h0
      linarith
  let H : ContinuousMap.Homotopy (ContinuousMap.id OpenRigidDendrite)
      (ContinuousMap.const OpenRigidDendrite tip) :=
    { toFun := fun p ↦ ⟨Hfun p, hH_ne p⟩
      continuous_toFun := hH_cont.subtype_mk hH_ne
      map_zero_left := fun x ↦ Subtype.ext (by
        change Hfun (0, x) = x.val
        have h0 : ((0 : I) : ℝ) ≤ 1 / 2 := by norm_num
        dsimp only [Hfun]
        rw [ite_eq_left h0]
        have hval : (1 - 2 * ((0 : I) : ℝ)) * totalLen x.val + 2 * ((0 : I) : ℝ) * coord x.val 0 =
            totalLen x.val := by norm_num
        rw [hval, geodesic_totalLen])
      map_one_left := fun x ↦ Subtype.ext (by
        change Hfun (1, x) = tip0
        have h1 : ¬((1 : I) : ℝ) ≤ 1 / 2 := by norm_num
        dsimp only [Hfun]
        rw [ite_eq_right h1]
        apply ext_coord; intro d
        have hs : (sFun (1, x) : ℝ) = 1 := by
          change max 0 (min 1 _) = 1
          norm_num
        change edgeCoord 0 ((sFun (1, x) : ℝ) * edgeLen 0) d = edgeCoord 0 1 d
        rw [hs, edgeLen, pow_zero, mul_one]) }
  exact (contractible_iff_id_nullhomotopic OpenRigidDendrite).2 ⟨tip, ⟨H⟩⟩

/-- `OpenRigidDendrite` is path-connected. -/
theorem pathConnectedSpace : PathConnectedSpace OpenRigidDendrite := by
  have _ : ContractibleSpace OpenRigidDendrite := contractibleSpace
  have _ : PathPreconnectedSpace OpenRigidDendrite := PolishSpaces.contractible_pathPreconnected
  exact ⟨⟨⟨tip0, tip0_ne_root⟩⟩, fun x y ↦ PathPreconnectedSpace.joined x y⟩

/-- `OpenRigidDendrite` is connected. -/
theorem connectedSpace : ConnectedSpace OpenRigidDendrite := by
  have _ : PathConnectedSpace OpenRigidDendrite := pathConnectedSpace
  exact inferInstance

/-- `OpenRigidDendrite` is locally connected (as an open subspace of `RigidDendrite`). -/
theorem locallyConnectedSpace : LocallyConnectedSpace OpenRigidDendrite := by
  have _ : LocallyConnectedSpace RigidDendrite := RigidDendrite.locallyConnectedSpace
  exact (isOpen_compl_singleton (x := RigidDendrite.root)).locallyConnectedSpace

/-- `OpenRigidDendrite` does not have the fixed-point property (`x ↦ edgePoint 0 (x 0 / 2)`). -/
theorem not_fixedPointProperty : ¬FixedPointProperty OpenRigidDendrite := by
  rintro ⟨h⟩
  let fval : OpenRigidDendrite → RigidDendrite := fun x ↦
    edgeParam 0 ⟨coord x.val 0 / 2, div_nonneg (coord_nonneg x.val 0) zero_le_two,
      by have := (coord_le_len x.val 0).trans (by norm_num [edgeLen] : edgeLen 0 ≤ 1); linarith⟩
  have hfne : ∀ x : OpenRigidDendrite, fval x ≠ RigidDendrite.root := fun x hroot ↦ by
    have h0 : coord (fval x) 0 = coord x.val 0 / 2 := by
      dsimp only [fval, edgeParam]
      rw [coord_edgePoint_self]
      change (coord x.val 0 / 2) * edgeLen 0 = coord x.val 0 / 2
      rw [edgeLen_zero, mul_one]
    have hpos : 0 < coord x.val 0 := coord_zero_pos_of_ne_root x.property
    change fval x = rootPt at hroot
    rw [hroot, coord_rootPt] at h0
    linarith
  let f : OpenRigidDendrite → OpenRigidDendrite := fun x ↦ ⟨fval x, hfne x⟩
  have hf : Continuous f :=
    ((continuous_edgeParam 0).comp
      ((((continuous_coord 0).comp continuous_subtypeVal).div_const 2).subtype_mk _)).subtype_mk _
  obtain ⟨x, hx⟩ := h f hf
  have h0 : coord (fval x) 0 = coord x.val 0 :=
    congrArg (fun z : OpenRigidDendrite ↦ coord z.val 0) hx
  have h1 : coord (fval x) 0 = coord x.val 0 / 2 := by
    dsimp only [fval, edgeParam]
    rw [coord_edgePoint_self]
    change (coord x.val 0 / 2) * edgeLen 0 = coord x.val 0 / 2
    rw [edgeLen_zero, mul_one]
  have hpos : 0 < coord x.val 0 := coord_zero_pos_of_ne_root x.property
  linarith

/-- `OpenRigidDendrite` has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet OpenRigidDendrite := by
  obtain ⟨D, hDc, hDtd⟩ := RigidDendrite.hasCountableDispersionSet.exists_set
  refine ⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, fun S hSD hSconn a ha b hb ↦ ?_⟩
  have hsub : Subtype.val '' S ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩
    exact hSD hx
  exact Subtype.ext (hDtd _ hsub (hSconn.image Subtype.val continuous_subtypeVal.continuousOn)
    ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- `OpenRigidDendrite` has covering dimension at most `1`. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace OpenRigidDendrite := by
  have _ : SigmaCompactSpace OpenRigidDendrite := sigmaCompactSpace
  have _ : HasCountableDispersionSet OpenRigidDendrite := hasCountableDispersionSet
  exact PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne

/-- The `k`-th branch point viewed inside `OpenRigidDendrite`. -/
private def openBranchPoint (k : ℕ) : OpenRigidDendrite := ⟨branchPoint k, branchPoint_ne_root k⟩

/-- `OpenRigidDendrite` is rigid: its only autohomeomorphism is the identity. -/
theorem rigidSpace : RigidSpace OpenRigidDendrite := by
  refine ⟨fun h ↦ ?_⟩
  have hfix_branch : ∀ k : ℕ, h (openBranchPoint k) = openBranchPoint k := fun k ↦ by
    obtain ⟨Uk, hUko, hUkne, hUkdisj, -, hUkconn_open, hUkcov⟩ := branchPoint_complement_partition k
    let U' : Fin (k + 3) → Set ({h (openBranchPoint k)}ᶜ : Set OpenRigidDendrite) :=
      fun i ↦ Subtype.val ⁻¹' (h '' (Subtype.val ⁻¹' Uk i))
    have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
      (h.isOpenMap _ ((hUko i).preimage continuous_subtypeVal)).preimage continuous_subtypeVal
    have hU'ne : ∀ i, (U' i).Nonempty := fun i ↦ by
      obtain ⟨x, hxU, hx0⟩ := hUkne i
      have hxne : x ≠ branchPoint k := by
        have hxmem : x ∈ ({branchPoint k}ᶜ : Set RigidDendrite) := hUkcov ▸ mem_iUnion.2 ⟨i, hxU⟩
        exact hxmem
      let ox : OpenRigidDendrite := ⟨x, hx0⟩
      exact ⟨⟨h ox, fun heq ↦ hxne (congrArg Subtype.val (h.injective heq))⟩, ox, hxU, rfl⟩
    have hU'disj : Pairwise (Disjoint on U') := fun i₁ i₂ hne ↦ by
      refine Set.disjoint_left.2 fun y hy₁ hy₂ ↦ ?_
      obtain ⟨x₁, hx₁, heq₁⟩ := hy₁
      obtain ⟨x₂, hx₂, heq₂⟩ := hy₂
      have hx : x₁ = x₂ := h.injective (heq₁.trans heq₂.symm)
      exact Set.disjoint_left.1 (hUkdisj hne) hx₁ (hx ▸ hx₂)
    have hU'cov : (⋃ i, U' i) = univ := by
      ext ⟨y, hy⟩
      simp only [U', mem_iUnion, mem_preimage, mem_image, mem_univ, iff_true]
      have hpre : (h.symm y).val ∈ ({branchPoint k}ᶜ : Set RigidDendrite) := fun heq ↦
        hy (by
          have : h.symm y = openBranchPoint k := Subtype.ext heq
          simpa using congrArg h this)
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hUkcov.symm ▸ hpre)
      exact ⟨i, h.symm y, hi, h.apply_symm_apply y⟩
    have hmem : (h (openBranchPoint k)).val ∈ range branchPoint := by
      by_contra hnot
      obtain ⟨-, hopen2⟩ := nonBranchPoint_complement_le_two hnot
      obtain ⟨V, hVconn, hVcov⟩ := hopen2 (h (openBranchPoint k)).property
      let V' : Fin 2 → Set ({h (openBranchPoint k)}ᶜ : Set OpenRigidDendrite) :=
        fun j ↦ Subtype.val ⁻¹' (Subtype.val ⁻¹' V j)
      have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
        have hind : Topology.IsInducing (Subtype.val ∘ Subtype.val :
            ({h (openBranchPoint k)}ᶜ : Set OpenRigidDendrite) → RigidDendrite) :=
          (⟨rfl⟩ : Topology.IsInducing (Subtype.val : OpenRigidDendrite → RigidDendrite)).comp
            Topology.IsInducing.subtypeVal
        rw [← hind.isPreconnected_image]
        have himg : (Subtype.val ∘ Subtype.val) '' V' j = V j := by
          ext z
          simp only [V', mem_image, mem_preimage, comp_apply]
          constructor
          · rintro ⟨⟨⟨w, _⟩, _⟩, hw, rfl⟩; exact hw
          · intro hz
            have hzmem : z ∈ {x | x ≠ rootPt ∧ x ≠ (h (openBranchPoint k)).val} :=
              hVcov ▸ mem_iUnion.2 ⟨j, hz⟩
            exact ⟨⟨⟨z, hzmem.1⟩, fun heq ↦ hzmem.2 (congrArg Subtype.val heq)⟩, hz, rfl⟩
        rw [himg]
        exact hVconn j
      have hV'cov : (⋃ j, V' j) = univ := by
        ext ⟨⟨y, hy0⟩, hy⟩
        simp only [V', mem_iUnion, mem_preimage, mem_univ, iff_true]
        have hmem' : y ∈ {x | x ≠ rootPt ∧ x ≠ (h (openBranchPoint k)).val} :=
          ⟨hy0, fun heq ↦ hy (Subtype.ext heq)⟩
        exact mem_iUnion.1 (hVcov.symm ▸ hmem')
      have hle := card_le_of_open_disjoint_and_preconnected_cover U' hU'o hU'ne hU'disj hU'cov
        V' hV'c hV'cov
      omega
    obtain ⟨k', hk'⟩ := hmem
    have hle1 : k + 3 ≤ k' + 3 := by
      obtain ⟨Vk', -, -, -, -, hVk'conn_open, hVk'cov⟩ := branchPoint_complement_partition k'
      let V' : Fin (k' + 3) → Set ({h (openBranchPoint k)}ᶜ : Set OpenRigidDendrite) :=
        fun j ↦ Subtype.val ⁻¹' (Subtype.val ⁻¹' Vk' j)
      have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
        have hind : Topology.IsInducing (Subtype.val ∘ Subtype.val :
            ({h (openBranchPoint k)}ᶜ : Set OpenRigidDendrite) → RigidDendrite) :=
          (⟨rfl⟩ : Topology.IsInducing (Subtype.val : OpenRigidDendrite → RigidDendrite)).comp
            Topology.IsInducing.subtypeVal
        rw [← hind.isPreconnected_image]
        have himg : (Subtype.val ∘ Subtype.val) '' V' j = Vk' j ∩ {x | x ≠ rootPt} := by
          ext z
          simp only [V', mem_image, mem_preimage, comp_apply, mem_inter_iff, mem_ofPred_eq]
          constructor
          · rintro ⟨⟨⟨w, hw0⟩, _⟩, hw, rfl⟩; exact ⟨hw, hw0⟩
          · rintro ⟨hzV, hz0⟩
            have hzne : z ≠ branchPoint k' := by
              have hzmem : z ∈ ({branchPoint k'}ᶜ : Set RigidDendrite) :=
                hVk'cov ▸ mem_iUnion.2 ⟨j, hzV⟩
              exact hzmem
            exact ⟨⟨⟨z, hz0⟩, fun heq ↦ hzne ((congrArg Subtype.val heq).trans hk'.symm)⟩, hzV, rfl⟩
        rw [himg]
        exact hVk'conn_open j
      have hV'cov : (⋃ j, V' j) = univ := by
        ext ⟨⟨y, hy0⟩, hy⟩
        simp only [V', mem_iUnion, mem_preimage, mem_univ, iff_true]
        have hne' : y ≠ branchPoint k' := fun heq ↦ hy (Subtype.ext (heq.trans hk'))
        exact mem_iUnion.1 (hVk'cov.symm ▸ hne')
      exact card_le_of_open_disjoint_and_preconnected_cover U' hU'o hU'ne hU'disj hU'cov
        V' hV'c hV'cov
    have hle2 : k' + 3 ≤ k + 3 := by
      obtain ⟨Uk', hUk'o, hUk'ne, hUk'disj, -, -, hUk'cov⟩ := branchPoint_complement_partition k'
      let U'' : Fin (k' + 3) → Set ({openBranchPoint k}ᶜ : Set OpenRigidDendrite) :=
        fun i ↦ Subtype.val ⁻¹' (h.symm '' (Subtype.val ⁻¹' Uk' i))
      have hU''o : ∀ i, IsOpen (U'' i) := fun i ↦
        (h.symm.isOpenMap _ ((hUk'o i).preimage continuous_subtypeVal)).preimage
          continuous_subtypeVal
      have hU''ne : ∀ i, (U'' i).Nonempty := fun i ↦ by
        obtain ⟨x, hxU, hx0⟩ := hUk'ne i
        have hxne : x ≠ branchPoint k' := by
          have hxmem : x ∈ ({branchPoint k'}ᶜ : Set RigidDendrite) :=
            hUk'cov ▸ mem_iUnion.2 ⟨i, hxU⟩
          exact hxmem
        let ox : OpenRigidDendrite := ⟨x, hx0⟩
        refine ⟨⟨h.symm ox, fun heq ↦ hxne ?_⟩, ox, hxU, rfl⟩
        have := congrArg (fun z ↦ (h z).val) heq
        simpa [hk'] using this
      have hU''disj : Pairwise (Disjoint on U'') := fun i₁ i₂ hne ↦ by
        refine Set.disjoint_left.2 fun y hy₁ hy₂ ↦ ?_
        obtain ⟨x₁, hx₁, heq₁⟩ := hy₁
        obtain ⟨x₂, hx₂, heq₂⟩ := hy₂
        have hx : x₁ = x₂ := h.symm.injective (heq₁.trans heq₂.symm)
        exact Set.disjoint_left.1 (hUk'disj hne) hx₁ (hx ▸ hx₂)
      have hU''cov : (⋃ i, U'' i) = univ := by
        ext ⟨y, hy⟩
        simp only [U'', mem_iUnion, mem_preimage, mem_image, mem_univ, iff_true]
        have hpre : (h y).val ∈ ({branchPoint k'}ᶜ : Set RigidDendrite) := fun heq ↦
          hy (h.injective (Subtype.ext (heq.trans hk')))
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hUk'cov.symm ▸ hpre)
        exact ⟨i, h y, hi, h.symm_apply_apply y⟩
      let V'' : Fin (k + 3) → Set ({openBranchPoint k}ᶜ : Set OpenRigidDendrite) :=
        fun j ↦ Subtype.val ⁻¹' (Subtype.val ⁻¹' Uk j)
      have hV''c : ∀ j, IsPreconnected (V'' j) := fun j ↦ by
        have hind : Topology.IsInducing (Subtype.val ∘ Subtype.val :
            ({openBranchPoint k}ᶜ : Set OpenRigidDendrite) → RigidDendrite) :=
          (⟨rfl⟩ : Topology.IsInducing (Subtype.val : OpenRigidDendrite → RigidDendrite)).comp
            Topology.IsInducing.subtypeVal
        rw [← hind.isPreconnected_image]
        have himg : (Subtype.val ∘ Subtype.val) '' V'' j = Uk j ∩ {x | x ≠ rootPt} := by
          ext z
          simp only [V'', mem_image, mem_preimage, comp_apply, mem_inter_iff, mem_ofPred_eq]
          constructor
          · rintro ⟨⟨⟨w, hw0⟩, _⟩, hw, rfl⟩; exact ⟨hw, hw0⟩
          · rintro ⟨hzU, hz0⟩
            have hzne : z ≠ branchPoint k := by
              have hzmem : z ∈ ({branchPoint k}ᶜ : Set RigidDendrite) :=
                hUkcov ▸ mem_iUnion.2 ⟨j, hzU⟩
              exact hzmem
            exact ⟨⟨⟨z, hz0⟩, fun heq ↦ hzne (congrArg Subtype.val heq)⟩, hzU, rfl⟩
        rw [himg]
        exact hUkconn_open j
      have hV''cov : (⋃ j, V'' j) = univ := by
        ext ⟨⟨y, hy0⟩, hy⟩
        simp only [V'', mem_iUnion, mem_preimage, mem_univ, iff_true]
        have hne' : y ≠ branchPoint k := fun heq ↦ hy (Subtype.ext heq)
        exact mem_iUnion.1 (hUkcov.symm ▸ hne')
      exact card_le_of_open_disjoint_and_preconnected_cover U'' hU''o hU''ne hU''disj hU''cov
        V'' hV''c hV''cov
    have hkeq : k = k' := by omega
    exact Subtype.ext (hk'.symm.trans (by rw [hkeq]; rfl))
  have hdense : Dense (range openBranchPoint) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    have hUo' : IsOpen (Subtype.val '' U) :=
      (isOpen_compl_singleton (x := RigidDendrite.root)).isOpenMap_subtypeVal _ hUo
    obtain ⟨y, ⟨z, hzU, rfl⟩, k, hk⟩ :=
      dense_range_branchPoint.inter_open_nonempty _ hUo' ⟨x.val, x, hxU, rfl⟩
    exact ⟨z, hzU, k, Subtype.ext hk⟩
  apply Homeomorph.ext
  intro x
  exact congrFun (Continuous.ext_on hdense h.continuous continuous_id
    (fun _ ⟨k, hk⟩ ↦ hk ▸ hfix_branch k)) x

/-- `OpenRigidDendrite` does not embed into `ℝ`. -/
theorem not_embeddableInRealLine : ¬EmbeddableInRealLine OpenRigidDendrite := by
  rintro ⟨f, hf⟩
  have _ : ConnectedSpace OpenRigidDendrite := connectedSpace
  obtain ⟨U, hUo, hUne, hUdisj, -, -, hUcov⟩ := branchPoint_complement_partition 0
  let U' : Fin 3 → Set ({openBranchPoint 0}ᶜ : Set OpenRigidDendrite) :=
    fun i ↦ Subtype.val ⁻¹' (Subtype.val ⁻¹' U i)
  have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
    ((hUo i).preimage continuous_subtypeVal).preimage continuous_subtypeVal
  have hU'ne : ∀ i, (U' i).Nonempty := fun i ↦ by
    obtain ⟨x, hxU, hx0⟩ := hUne i
    have hxne : x ≠ branchPoint 0 := by
      have hxmem : x ∈ ({branchPoint 0}ᶜ : Set RigidDendrite) := hUcov ▸ mem_iUnion.2 ⟨i, hxU⟩
      exact hxmem
    exact ⟨⟨⟨x, hx0⟩, fun heq ↦ hxne (congrArg Subtype.val heq)⟩, hxU⟩
  have hU'disj : Pairwise (Disjoint on U') := fun i₁ i₂ hne ↦
    Set.disjoint_left.2 fun y hy₁ hy₂ ↦ Set.disjoint_left.1 (hUdisj hne) hy₁ hy₂
  have hU'cov : (⋃ i, U' i) = univ := by
    ext ⟨⟨y, hy0⟩, hy⟩
    simp only [U', mem_iUnion, mem_preimage, mem_univ, iff_true]
    have hne : y ≠ branchPoint 0 := fun heq ↦ hy (Subtype.ext heq)
    exact mem_iUnion.1 (hUcov.symm ▸ hne)
  let c := f (openBranchPoint 0)
  let V' : Fin 2 → Set ({openBranchPoint 0}ᶜ : Set OpenRigidDendrite) :=
    ![{y | f y.val < c}, {y | c < f y.val}]
  have hrange_conn : IsPreconnected (range f) := by
    rw [← image_univ]
    exact isPreconnected_univ.image f hf.continuous.continuousOn
  have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
    have hfsub : Topology.IsInducing (f ∘ Subtype.val :
        ({openBranchPoint 0}ᶜ : Set OpenRigidDendrite) → ℝ) :=
      hf.isInducing.comp Topology.IsInducing.subtypeVal
    rw [← hfsub.isPreconnected_image]
    fin_cases j <;> dsimp only
    · have himg : (f ∘ Subtype.val) '' V' 0 = range f ∩ Iio c := by
        ext r
        simp only [V', Matrix.cons_val_zero, mem_image, mem_ofPred_eq, comp_apply, mem_inter_iff,
          mem_range, mem_Iio]
        constructor
        · rintro ⟨⟨x, _⟩, hlt, rfl⟩; exact ⟨⟨x, rfl⟩, hlt⟩
        · rintro ⟨⟨x, rfl⟩, hlt⟩
          exact ⟨⟨x, fun h ↦ by rw [h] at hlt; exact lt_irrefl _ hlt⟩, hlt, rfl⟩
      change IsPreconnected ((f ∘ Subtype.val) '' V' 0)
      rw [himg]
      exact (hrange_conn.ordConnected.inter ordConnected_Iio).isPreconnected
    · have himg : (f ∘ Subtype.val) '' V' 1 = range f ∩ Ioi c := by
        ext r
        simp only [V', Matrix.cons_val_one, Matrix.cons_val_zero, mem_image, mem_ofPred_eq,
          comp_apply, mem_inter_iff, mem_range, mem_Ioi]
        constructor
        · rintro ⟨⟨x, _⟩, hgt, rfl⟩; exact ⟨⟨x, rfl⟩, hgt⟩
        · rintro ⟨⟨x, rfl⟩, hgt⟩
          exact ⟨⟨x, fun h ↦ by rw [h] at hgt; exact lt_irrefl _ hgt⟩, hgt, rfl⟩
      change IsPreconnected ((f ∘ Subtype.val) '' V' 1)
      rw [himg]
      exact (hrange_conn.ordConnected.inter ordConnected_Ioi).isPreconnected
  have hV'cov : (⋃ j, V' j) = univ := by
    ext ⟨y, hy⟩
    simp only [V', mem_iUnion, Fin.exists_fin_two, Matrix.cons_val_zero, Matrix.cons_val_one,
      mem_ofPred_eq, mem_univ, iff_true]
    exact lt_or_gt_of_ne fun heq ↦ hy (hf.injective heq)
  have hle := card_le_of_open_disjoint_and_preconnected_cover U' hU'o hU'ne hU'disj hU'cov
    V' hV'c hV'cov
  omega

/-- `OpenRigidDendrite` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace OpenRigidDendrite := by
  have _ : RigidSpace OpenRigidDendrite := rigidSpace
  have _ : Nontrivial OpenRigidDendrite := nontrivial
  intro _
  exact not_subsingleton OpenRigidDendrite PolishSpaces.homogeneous_rigid_subsingleton

/-- `OpenRigidDendrite` has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint OpenRigidDendrite := by
  have _ : ConnectedSpace OpenRigidDendrite := connectedSpace
  have _ : Nontrivial OpenRigidDendrite := nontrivial
  rintro ⟨x, hxo⟩
  have hcl : IsClopen ({x} : Set OpenRigidDendrite) := ⟨isClosed_singleton, hxo⟩
  have huniv : ({x} : Set OpenRigidDendrite) = univ := hcl.eq_univ (singleton_nonempty x)
  obtain ⟨a, b, hab⟩ := exists_pair_ne OpenRigidDendrite
  have ha : a = x := mem_singleton_iff.1 (huniv ▸ mem_univ a)
  have hb : b = x := mem_singleton_iff.1 (huniv ▸ mem_univ b)
  exact hab (ha.trans hb.symm)

/-- `OpenRigidDendrite` is not nowhere locally compact. -/
theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace OpenRigidDendrite := by
  have _ : LocallyCompactSpace OpenRigidDendrite := locallyCompactSpace
  exact fun _ ↦
    (PolishSpaces.locallyCompact_nowhereLocallyCompact_isEmpty (X := OpenRigidDendrite)).false
      ⟨tip0, tip0_ne_root⟩

/-- `OpenRigidDendrite` is not punctiform. -/
theorem not_punctiformSpace : ¬PunctiformSpace OpenRigidDendrite := by
  rintro ⟨h⟩
  let a : OpenRigidDendrite := openBranchPoint 0
  let b : OpenRigidDendrite := ⟨tip0, tip0_ne_root⟩
  have hab : a ≠ b := fun heq ↦ by
    have h0 : coord (branchPoint 0) 0 = coord tip0 0 :=
      congrArg (fun x : OpenRigidDendrite ↦ coord x.val 0) heq
    have hbp0 : branchParent 0 = 0 := rfl
    have h1 : coord tip0 0 = 1 := coord_edgePoint_self 0 1 _ _
    have h2 : coord (branchPoint 0) 0 < 1 := by
      change coord (branchPoint 0) (branchParent 0) < 1
      rw [coord_branchPoint_self]
      simpa [hbp0, edgeLen_zero] using branchAttach_lt 0
    linarith
  have _ : PathConnectedSpace OpenRigidDendrite := pathConnectedSpace
  obtain ⟨γ⟩ := PathConnectedSpace.joined a b
  have hcmp : IsCompact (range γ) := by rw [← image_univ]; exact isCompact_univ.image γ.continuous
  have hconn : IsPreconnected (range γ) := by
    rw [← image_univ]; exact isPreconnected_univ.image γ γ.continuous.continuousOn
  exact hab (h _ hcmp hconn ⟨0, γ.source⟩ ⟨1, γ.target⟩)

/-- `OpenRigidDendrite` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace OpenRigidDendrite := fun _ ↦
  not_punctiformSpace PolishSpaces.totallyDisconnected_punctiform

end OpenRigidDendrite

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HomeomorphismGroupSpaces
section _Consolidated_002

/-!
# Spaces for the homeomorphism groups study

This file defines four compact and order-theoretic spaces with explicitly determined
autohomeomorphism groups, together with general self-sum theorems (`X ⊕ X` and `X ⊕ (X ⊕ X)`)
producing `ℤ/2ℤ` and `S₃` homeomorphism groups from any rigid connected space:

* `TopologyByExample.ThreePointDiscrete`: `Fin 3` with the discrete topology (`Homeo ≅ S₃`).
* `TopologyByExample.RightOrderIntegers`: `Topology.WithUpper ℤ` (`Homeo ≅ (ℤ, +)`, uniquely
  homogeneous, abelian, countably infinite, non-torsion, not a compact-open topological group).
* `TopologyByExample.FourPointCrown`: the 4-point crown poset (`Homeo ≅ ℤ/2ℤ × ℤ/2ℤ`, finite
  connected `T₀` non-`T₁`, abelian, non-rigid, failing the homeomorphism fixed-point property).
* `TopologyByExample.SierpinskiCube`: `Fin 3 → Prop` (`Homeo ≅ S₃`, finite connected `T₀`
  non-`T₁`, non-abelian, with the homeomorphism fixed-point property).
* `TopologyByExample.HomeoGroups.selfSum_*` and `tripleSum_*`: `Homeo(X ⊕ X) ≅ ℤ/2ℤ` and
  `Homeo(X ⊕ (X ⊕ X)) ≅ S₃` for any rigid nonempty connected space `X`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

universe u

/-! ### 1. Three-point discrete space (`Fin 3`) -/

/-- The three-point discrete space `Fin 3`. -/
abbrev ThreePointDiscrete : Type := Fin 3

namespace ThreePointDiscrete

theorem not_abelian : ¬AbelianHomeomorphismGroup ThreePointDiscrete := by
  intro hab
  let f : ThreePointDiscrete ≃ₜ ThreePointDiscrete :=
    HomeoGroups.discreteHomeomorph (Equiv.swap (0 : Fin 3) 1)
  let g : ThreePointDiscrete ≃ₜ ThreePointDiscrete :=
    HomeoGroups.discreteHomeomorph (Equiv.swap (0 : Fin 3) 2)
  have hcomm := congrArg (fun k : ThreePointDiscrete ≃ₜ ThreePointDiscrete ↦ k 0)
    (AbelianHomeomorphismGroup.out f g)
  have h1 : (f.trans g) 0 = 1 := by decide
  have h2 : (g.trans f) 0 = 2 := by decide
  rw [h1, h2] at hcomm
  exact absurd hcomm (by decide)

theorem not_uniquelyHomogeneous : ¬UniquelyHomogeneousSpace ThreePointDiscrete := by
  intro huh
  exact not_abelian HomeoGroups.discrete_uniquelyHomogeneous_abelian

theorem not_rigid : ¬RigidSpace ThreePointDiscrete := by
  intro hrig
  have h := RigidSpace.out (HomeoGroups.discreteHomeomorph (Equiv.swap (0 : Fin 3) 1))
  have h0 := congrArg (fun k : ThreePointDiscrete ≃ₜ ThreePointDiscrete ↦ k 0) h
  exact absurd h0 (by decide)

theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure ThreePointDiscrete := by
  let : Group ThreePointDiscrete := inferInstanceAs (Group (Multiplicative (ZMod 3)))
  refine ⟨inferInstance, ?_⟩
  exact
    { continuous_mul := continuous_of_discreteTopology
      continuous_inv := continuous_of_discreteTopology }

end ThreePointDiscrete

/-! ### 2. Right order topology on `ℤ` (`Homeo ≅ (ℤ, +)`) -/

/-- The integers `ℤ` with the right order topology (`Topology.WithUpper ℤ`). -/
abbrev RightOrderIntegers : Type := Topology.WithUpper ℤ

namespace RightOrderIntegers

instance : Nontrivial RightOrderIntegers :=
  ⟨⟨Topology.WithUpper.toUpper 0, Topology.WithUpper.toUpper 1, fun h ↦ by
    have := congrArg Topology.WithUpper.ofUpper h
    change (0 : ℤ) = 1 at this
    omega⟩⟩

instance : PreconnectedSpace RightOrderIntegers :=
  (preconnectedSpace_iff_clopen (α := RightOrderIntegers)).2 fun U hU ↦ by
    by_cases hU' : U.Nonempty
    · right
      by_contra hne
      have hUc : Uᶜ.Nonempty := Set.nonempty_compl.2 hne
      obtain ⟨x, hxU, hxUc⟩ :=
        Topology.IsUpper.inter_nonempty_of_isOpen hU.isOpen hU.isClosed.isOpen_compl hU' hUc
      exact hxUc hxU
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hU')

/-- Translation by `k : ℤ` is an autohomeomorphism of `Topology.WithUpper ℤ`. -/
def shift (k : ℤ) : RightOrderIntegers ≃ₜ RightOrderIntegers where
  toEquiv :=
    { toFun := fun x ↦ Topology.WithUpper.toUpper (Topology.WithUpper.ofUpper x + k)
      invFun := fun x ↦ Topology.WithUpper.toUpper (Topology.WithUpper.ofUpper x - k)
      left_inv := fun x ↦ by simp
      right_inv := fun x ↦ by simp }
  continuous_toFun := by
    let e : ℤ ≃o ℤ := OrderIso.addRight k
    have hc : Continuous (fun x : Topology.WithUpper ℤ ↦
        Topology.WithUpper.toUpper (e (Topology.WithUpper.ofUpper x))) := by
      rw [Topology.IsUpper.isTopologicalBasis_insert_univ_subbasis.continuous_iff]
      intro s hs
      rcases hs with rfl | ⟨a, rfl⟩
      · exact isOpen_univ
      · have heq : (fun x : Topology.WithUpper ℤ ↦
              Topology.WithUpper.toUpper (e (Topology.WithUpper.ofUpper x))) ⁻¹'
            (Iic a)ᶜ =
            (Iic (Topology.WithUpper.toUpper (e.symm (Topology.WithUpper.ofUpper a))))ᶜ := by
          ext x
          simp only [mem_preimage, mem_compl_iff, mem_Iic]
          change ¬(Topology.WithUpper.ofUpper x + k ≤ Topology.WithUpper.ofUpper a) ↔
            ¬(Topology.WithUpper.ofUpper x ≤ Topology.WithUpper.ofUpper a - k)
          omega
        rw [heq]
        exact isClosed_Iic.isOpen_compl
    exact hc
  continuous_invFun := by
    rw [Topology.IsUpper.isTopologicalBasis_insert_univ_subbasis.continuous_iff]
    intro s hs
    rcases hs with rfl | ⟨a, rfl⟩
    · exact isOpen_univ
    · have heq : (fun x : Topology.WithUpper ℤ ↦
            Topology.WithUpper.toUpper (Topology.WithUpper.ofUpper x - k)) ⁻¹'
          (Iic a)ᶜ = (Iic (Topology.WithUpper.toUpper (Topology.WithUpper.ofUpper a + k)))ᶜ := by
        ext x
        simp only [mem_preimage, mem_compl_iff, mem_Iic]
        change ¬(Topology.WithUpper.ofUpper x - k ≤ Topology.WithUpper.ofUpper a) ↔
          ¬(Topology.WithUpper.ofUpper x ≤ Topology.WithUpper.ofUpper a + k)
        omega
      rw [heq]
      exact isClosed_Iic.isOpen_compl

/-- Every autohomeomorphism of `Topology.WithUpper ℤ` is an order isomorphism of `ℤ`, hence a
translation `x ↦ x + k`. -/
theorem eq_shift (h : RightOrderIntegers ≃ₜ RightOrderIntegers) :
    ∃ k : ℤ, h = shift k := by
  have hle : ∀ x y : RightOrderIntegers, x ≤ y ↔ h x ≤ h y := fun x y ↦ by
    rw [← Topology.IsUpper.specializes_iff, ← Topology.IsUpper.specializes_iff]
    refine ⟨fun hs ↦ hs.map h.continuous, fun hs ↦ ?_⟩
    have h1 := hs.map h.symm.continuous
    rwa [h.symm_apply_apply, h.symm_apply_apply] at h1
  have hlt : ∀ x y : RightOrderIntegers, x < y ↔ h x < h y := fun x y ↦
    ⟨fun h1 ↦ lt_of_le_of_ne ((hle x y).1 h1.le) (h.injective.ne h1.ne),
     fun h1 ↦ lt_of_le_of_ne ((hle x y).2 h1.le) (fun heq ↦ h1.ne (congrArg h heq))⟩
  have hsucc : ∀ n : ℤ,
      Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper (n + 1))) =
      Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper n)) + 1 := fun n ↦ by
    set a := Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper n))
    set b := Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper (n + 1)))
    have hab : a < b := (hlt (Topology.WithUpper.toUpper n)
      (Topology.WithUpper.toUpper (n + 1))).1 (by change n < n + 1; omega)
    by_contra hne
    have hgt : a + 1 < b := by omega
    let m : RightOrderIntegers := Topology.WithUpper.toUpper (a + 1)
    let p : ℤ := Topology.WithUpper.ofUpper (h.symm m)
    have h1 : n < p := by
      have : h (Topology.WithUpper.toUpper n) < h (h.symm m) := by
        rw [h.apply_symm_apply]
        change a < a + 1
        omega
      exact (hlt _ _).2 this
    have h2 : p < n + 1 := by
      have : h (h.symm m) < h (Topology.WithUpper.toUpper (n + 1)) := by
        rw [h.apply_symm_apply]
        exact hgt
      exact (hlt _ _).2 this
    omega
  let k : ℤ := Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper 0))
  refine ⟨k, ?_⟩
  have hnat : ∀ m : ℕ,
      Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper (m : ℤ))) = (m : ℤ) + k := by
    intro m
    induction m with
    | zero => simp [k]
    | succ m ih =>
      have := hsucc (m : ℤ)
      push_cast at this ⊢
      omega
  have hneg : ∀ m : ℕ,
      Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper (-(m : ℤ)))) = -(m : ℤ) + k := by
    intro m
    induction m with
    | zero => simp [k]
    | succ m ih =>
      have := hsucc (-(m + 1 : ℤ))
      have heq : -(m + 1 : ℤ) + 1 = -(m : ℤ) := by omega
      rw [heq] at this
      push_cast at this ⊢
      omega
  ext x
  cases hx : Topology.WithUpper.ofUpper x with
  | ofNat m =>
    have hx' : x = Topology.WithUpper.toUpper (m : ℤ) := by
      apply Topology.WithUpper.ofUpper.injective
      simpa using hx
    rw [hx']
    change Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper (m : ℤ))) = (m : ℤ) + k
    exact hnat m
  | negSucc m =>
    have hx' : x = Topology.WithUpper.toUpper (-((m + 1 : ℕ) : ℤ)) := by
      apply Topology.WithUpper.ofUpper.injective
      change Topology.WithUpper.ofUpper x = -((m + 1 : ℕ) : ℤ)
      rw [hx]
      omega
    rw [hx']
    change Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper (-((m + 1 : ℕ) : ℤ)))) =
      -((m + 1 : ℕ) : ℤ) + k
    exact hneg (m + 1)

theorem uniquelyHomogeneous : UniquelyHomogeneousSpace RightOrderIntegers := by
  refine ⟨fun x y ↦ ?_⟩
  let k : ℤ := Topology.WithUpper.ofUpper y - Topology.WithUpper.ofUpper x
  refine ⟨shift k, ?_, fun h hh ↦ ?_⟩
  · apply Topology.WithUpper.ofUpper.injective
    change Topology.WithUpper.ofUpper x + k = Topology.WithUpper.ofUpper y
    omega
  · obtain ⟨k', rfl⟩ := eq_shift h
    have hk : k' = k := by
      have := congrArg Topology.WithUpper.ofUpper hh
      change Topology.WithUpper.ofUpper x + k' = Topology.WithUpper.ofUpper y at this
      omega
    rw [hk]

theorem abelian : AbelianHomeomorphismGroup RightOrderIntegers := by
  refine ⟨fun f g ↦ ?_⟩
  obtain ⟨a, rfl⟩ := eq_shift f
  obtain ⟨b, rfl⟩ := eq_shift g
  ext x
  change Topology.WithUpper.ofUpper x + a + b = Topology.WithUpper.ofUpper x + b + a
  omega

theorem countableHomeo : CountableHomeomorphismGroup RightOrderIntegers := by
  refine ⟨Function.Surjective.countable (f := shift) fun h ↦ ?_⟩
  obtain ⟨k, rfl⟩ := eq_shift h
  exact ⟨k, rfl⟩

theorem not_finiteHomeo : ¬FiniteHomeomorphismGroup RightOrderIntegers := by
  intro hfin
  have := hfin.out
  have hinj : Injective shift := fun a b hab ↦ by
    have := congrArg (fun f : RightOrderIntegers ≃ₜ RightOrderIntegers ↦
      Topology.WithUpper.ofUpper (f (Topology.WithUpper.toUpper 0))) hab
    change (0 : ℤ) + a = (0 : ℤ) + b at this
    omega
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℤ) (Finite.of_injective shift hinj)

theorem not_torsion : ¬TorsionHomeomorphismGroup RightOrderIntegers := by
  intro htor
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out (shift 1)
  have hpow : ∀ m : ℕ,
      Topology.WithUpper.ofUpper ((shift 1 : RightOrderIntegers → RightOrderIntegers)^[m]
        (Topology.WithUpper.toUpper 0)) = (m : ℤ) := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      change Topology.WithUpper.ofUpper ((shift 1 : _)^[m] _) + 1 = _
      rw [ih]
      push_cast
      rfl
  have h0 := congrArg Topology.WithUpper.ofUpper (congrFun hiter (Topology.WithUpper.toUpper 0))
  rw [hpow n] at h0
  change (n : ℤ) = 0 at h0
  omega

theorem not_bihomogeneous : ¬BihomogeneousSpace RightOrderIntegers := by
  intro hbi
  obtain ⟨h, h01, h10⟩ := BihomogeneousSpace.out
    (Topology.WithUpper.toUpper (0 : ℤ)) (Topology.WithUpper.toUpper (1 : ℤ))
  obtain ⟨k, rfl⟩ := eq_shift h
  have e1 := congrArg Topology.WithUpper.ofUpper h01
  have e2 := congrArg Topology.WithUpper.ofUpper h10
  change (0 : ℤ) + k = 1 at e1
  change (1 : ℤ) + k = 0 at e2
  omega

theorem not_hfpp : ¬HomeomorphismFixedPointProperty RightOrderIntegers := by
  intro h
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (shift 1)
  have e := congrArg Topology.WithUpper.ofUpper hx
  change Topology.WithUpper.ofUpper x + 1 = Topology.WithUpper.ofUpper x at e
  omega

theorem not_cdh : ¬CountableDenseHomogeneousSpace RightOrderIntegers := by
  intro hcdh
  let D₁ : Set RightOrderIntegers := {x | 0 ≤ Topology.WithUpper.ofUpper x}
  let D₂ : Set RightOrderIntegers :=
    {x | 0 ≤ Topology.WithUpper.ofUpper x ∧ Even (Topology.WithUpper.ofUpper x)}
  have hdense : ∀ (D : Set RightOrderIntegers),
      (∀ a : ℤ, ∃ x ∈ D, a < Topology.WithUpper.ofUpper x) → Dense D := fun D hD ↦ by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨u, hu⟩ := hUne
    rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds (hUo.mem_nhds hu) with
      ⟨a, _, haU⟩ | hUuniv
    · obtain ⟨x, hxD, hax⟩ := hD (Topology.WithUpper.ofUpper a)
      exact ⟨x, haU hax, hxD⟩
    · obtain ⟨x, hxD, _⟩ := hD 0
      exact ⟨x, hUuniv ▸ mem_univ x, hxD⟩
  have : Countable RightOrderIntegers := Countable.of_equiv ℤ Topology.WithUpper.toUpper
  have hD₁d : Dense D₁ := hdense D₁ fun a ↦
    ⟨Topology.WithUpper.toUpper (max 0 (a + 1)), by simp [D₁], by
      change a < max 0 (a + 1); omega⟩
  have hD₂d : Dense D₂ := hdense D₂ fun a ↦
    ⟨Topology.WithUpper.toUpper (2 * max 0 (a + 1)),
      ⟨by change 0 ≤ 2 * max 0 (a + 1); omega,
       ⟨max 0 (a + 1), by change 2 * max 0 (a + 1) = max 0 (a + 1) + max 0 (a + 1); omega⟩⟩,
      by change a < 2 * max 0 (a + 1); omega⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D₁ D₂
    (Set.to_countable D₁) hD₁d (Set.to_countable D₂) hD₂d
  obtain ⟨k, rfl⟩ := eq_shift h
  have hm0 : shift k (Topology.WithUpper.toUpper 0) ∈ D₂ :=
    hh ▸ ⟨Topology.WithUpper.toUpper 0, by simp [D₁], rfl⟩
  have hm1 : shift k (Topology.WithUpper.toUpper 1) ∈ D₂ :=
    hh ▸ ⟨Topology.WithUpper.toUpper 1, by simp [D₁], rfl⟩
  obtain ⟨r, hr⟩ := hm0.2
  obtain ⟨s, hs⟩ := hm1.2
  change (0 : ℤ) + k = r + r at hr
  change (1 : ℤ) + k = s + s at hs
  omega

/-- Inversion `k ↦ -k` is discontinuous in the compact-open topology on `Homeo(WithUpper ℤ)`. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup RightOrderIntegers := by
  intro hco
  let : TopologicalSpace (RightOrderIntegers ≃ₜ RightOrderIntegers) :=
    compactOpenHomeoTopology RightOrderIntegers
  -- `W := {h | h⁻¹(0) ∈ ( -1, ∞ )} = {h | 0 ≤ h⁻¹(0)} = {shift k | k ≤ 0}` is the preimage
  -- of `S({0}, (-1, ∞))` under `symm`, so if `symm` were continuous, `W` would be an open nhd
  -- of `refl = shift 0`.
  let U₀ : Set RightOrderIntegers := Ioi (Topology.WithUpper.toUpper (-1 : ℤ))
  have hU₀o : IsOpen U₀ := isOpen_Ioi
  let W : Set (RightOrderIntegers ≃ₜ RightOrderIntegers) :=
    (fun h : RightOrderIntegers ≃ₜ RightOrderIntegers ↦ h.symm) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹' {f : C(RightOrderIntegers, RightOrderIntegers) |
        MapsTo f {Topology.WithUpper.toUpper (0 : ℤ)} U₀})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU₀o).preimage
      continuous_induced_dom).preimage hco.continuous_symm
  have hreflW : Homeomorph.refl RightOrderIntegers ∈ W := by
    simp only [W, mem_preimage, mem_ofPred_eq, MapsTo, mem_singleton_iff,
      Homeomorph.coe_toContinuousMap, forall_eq]
    change (-1 : ℤ) < 0
    omega
  -- Since `W` is open in the induced topology from `C(X, X)`, find a finite intersection of
  -- subbasic open sets `S(K_i, U_i)` containing `refl` inside `W`.
  rw [isOpen_induced_iff] at hWo
  obtain ⟨V, hVo, hVW⟩ := hWo
  have hreflV : (Homeomorph.refl RightOrderIntegers).toContinuousMap ∈ V := by
    have : Homeomorph.refl RightOrderIntegers ∈ Homeomorph.toContinuousMap ⁻¹' V :=
      hVW.symm ▸ hreflW
    exact this
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set RightOrderIntegers) (U : Set RightOrderIntegers) ↦
      {f : C(RightOrderIntegers, RightOrderIntegers) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨_, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  have hshift1 : (shift 1).toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    obtain ⟨K, _, U, hUo, rfl⟩ := hSsub hs
    have hid : MapsTo (Homeomorph.refl RightOrderIntegers) K U := hreflS _ hs
    intro x hxK
    have hxU : x ∈ U := hid hxK
    have hle : x ≤ shift 1 x := by
      change Topology.WithUpper.ofUpper x ≤ Topology.WithUpper.ofUpper x + 1
      omega
    exact Topology.IsUpper.isUpperSet_of_isOpen hUo hle hxU
  have hshift1W : shift 1 ∈ W := hVW ▸ hSV hshift1
  have hlt : (-1 : ℤ) < (0 : ℤ) - 1 := hshift1W (mem_singleton _)
  omega

theorem not_compact : ¬CompactSpace RightOrderIntegers := by
  rw [Topology.IsUpper.compactSpace_iff]
  push Not
  refine ⟨inferInstance, fun x hx ↦ ?_⟩
  have := hx (Topology.WithUpper.toUpper (Topology.WithUpper.ofUpper x - 1))
  change Topology.WithUpper.ofUpper x ≤ Topology.WithUpper.ofUpper x - 1 at this
  omega

theorem not_t1 : ¬T1Space RightOrderIntegers := by
  intro ht1
  have hcl : IsClosed ({Topology.WithUpper.toUpper (1 : ℤ)} : Set RightOrderIntegers) :=
    isClosed_singleton
  have hmem : Topology.WithUpper.toUpper (0 : ℤ) ∈
      closure ({Topology.WithUpper.toUpper (1 : ℤ)} : Set RightOrderIntegers) := by
    rw [← specializes_iff_mem_closure, Topology.IsUpper.specializes_iff]
    change (0 : ℤ) ≤ 1
    omega
  rw [hcl.closure_eq] at hmem
  have : (0 : ℤ) = 1 := congrArg Topology.WithUpper.ofUpper hmem
  omega

theorem not_finite : ¬Finite RightOrderIntegers := by
  intro hfin
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℤ)
    (Finite.of_equiv RightOrderIntegers Topology.WithUpper.ofUpper)

end RightOrderIntegers

/-! ### 3. Four-point crown (`Homeo ≅ ℤ/2ℤ × ℤ/2ℤ`) -/

/-- The 4-point crown poset `{a₀, a₁} < {b₀, b₁}` represented as `Bool × Bool`, where `fst = false`
are the two minimal elements and `fst = true` are the two maximal elements. -/
@[ext]
structure FourPointCrown where
  /-- Level: `false` for bottom points, `true` for top points. -/
  top : Bool
  /-- Side: `false` for left, `true` for right. -/
  side : Bool
  deriving DecidableEq

namespace FourPointCrown

/-- Specialization preorder: `x ≤ y` iff `x = y` or (`x.top = false ∧ y.top = true`). -/
def le (x y : FourPointCrown) : Prop :=
  x = y ∨ (x.top = false ∧ y.top = true)

instance : TopologicalSpace FourPointCrown where
  IsOpen U := ∀ x ∈ U, x.top = false → ∀ y : FourPointCrown, y.top = true → y ∈ U
  isOpen_univ := fun _ _ _ _ _ ↦ trivial
  isOpen_inter _ _ hU hV := fun x ⟨hxU, hxV⟩ hx y hy ↦ ⟨hU x hxU hx y hy, hV x hxV hx y hy⟩
  isOpen_sUnion _ hS := fun x ⟨U, hUS, hxU⟩ hx y hy ↦ ⟨U, hUS, hS U hUS x hxU hx y hy⟩

instance : Finite FourPointCrown :=
  Finite.of_equiv (Bool × Bool)
    { toFun := fun p ↦ ⟨p.1, p.2⟩
      invFun := fun x ↦ (x.top, x.side)
      left_inv := fun ⟨_, _⟩ ↦ rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl }

instance : Nonempty FourPointCrown := ⟨⟨false, false⟩⟩

instance : Nontrivial FourPointCrown :=
  ⟨⟨⟨false, false⟩, ⟨true, false⟩, fun h ↦ by cases h⟩⟩

theorem t0Space : T0Space FourPointCrown := by
  refine (t0Space_iff_exists_isOpen_xor_mem FourPointCrown).2 fun x y hxy ↦ ?_
  by_cases hx : x.top = true
  · refine ⟨{x}, fun z hz hzf ↦ by rw [mem_singleton_iff.1 hz] at hzf; simp [hx] at hzf,
      Or.inl ⟨rfl, fun h ↦ hxy (mem_singleton_iff.1 h).symm⟩⟩
  · by_cases hy : y.top = true
    · refine ⟨{y}, fun z hz hzf ↦ by rw [mem_singleton_iff.1 hz] at hzf; simp [hy] at hzf,
        Or.inr ⟨rfl, fun h ↦ hxy (mem_singleton_iff.1 h)⟩⟩
    · refine ⟨{z | z = x ∨ z.top = true},
        fun _ _ _ _ hw ↦ Or.inr hw,
        Or.inl ⟨Or.inl rfl, fun h ↦ by
          rcases h with rfl | hyt
          · exact hxy rfl
          · exact hy hyt⟩⟩

theorem not_t1Space : ¬T1Space FourPointCrown := by
  intro ht1
  have ho : IsOpen (({⟨true, false⟩} : Set FourPointCrown)ᶜ) := isClosed_singleton.isOpen_compl
  have h1 : (⟨false, false⟩ : FourPointCrown) ∈ (({⟨true, false⟩} : Set FourPointCrown)ᶜ) := by
    intro h; cases h
  exact ho ⟨false, false⟩ h1 rfl ⟨true, false⟩ rfl rfl

theorem preconnectedSpace : PreconnectedSpace FourPointCrown := by
  refine (preconnectedSpace_iff_clopen (α := FourPointCrown)).2 fun U hU ↦ ?_
  by_cases hbot : ∃ x ∈ U, x.top = false
  · obtain ⟨x, hxU, hxf⟩ := hbot
    have htop : ∀ y : FourPointCrown, y.top = true → y ∈ U := fun y hy ↦ hU.isOpen x hxU hxf y hy
    -- Any bottom point `z` must also lie in `U`, else `z ∈ Uᶜ` (open!) puts all top points in `Uᶜ`.
    right
    ext z
    simp only [mem_univ, iff_true]
    cases hz : z.top with
    | true => exact htop z hz
    | false =>
      by_contra hzU
      have htop' := hU.isClosed.isOpen_compl z hzU hz ⟨true, false⟩ rfl
      exact htop' (htop ⟨true, false⟩ rfl)
  · push Not at hbot
    by_cases htop : ∃ y ∈ U, y.top = true
    · obtain ⟨y, hyU, hyt⟩ := htop
      have h1 : (⟨false, false⟩ : FourPointCrown) ∉ U := fun h ↦ by
        have := hbot ⟨false, false⟩ h; simp at this
      have h2 := hU.isClosed.isOpen_compl ⟨false, false⟩ h1 rfl y hyt
      exact absurd hyU h2
    · push Not at htop
      left
      ext z
      simp only [mem_empty_iff_false, iff_false]
      intro hzU
      cases hz : z.top with
      | false => exact absurd hz (by have := hbot z hzU; simp [this])
      | true => exact absurd hz (by have := htop z hzU; simp [this])

/-- Independent side swaps `(sBot, sTop)` give all four autohomeomorphisms of `FourPointCrown`. -/
def swapMap (sBot sTop : Bool) : FourPointCrown ≃ₜ FourPointCrown where
  toEquiv :=
    { toFun := fun x ↦ ⟨x.top, if x.top then xor x.side sTop else xor x.side sBot⟩
      invFun := fun x ↦ ⟨x.top, if x.top then xor x.side sTop else xor x.side sBot⟩
      left_inv := fun ⟨t, s⟩ ↦ by cases t <;> cases s <;> cases sBot <;> cases sTop <;> rfl
      right_inv := fun ⟨t, s⟩ ↦ by cases t <;> cases s <;> cases sBot <;> cases sTop <;> rfl }
  continuous_toFun := by
    rw [continuous_def]
    intro U hUo x hx hxf y hyt
    have hx' : (⟨false, xor x.side sBot⟩ : FourPointCrown) ∈ U := by
      simpa [hxf] using hx
    have hy' := hUo ⟨false, xor x.side sBot⟩ hx' rfl
      ⟨true, xor y.side sTop⟩ rfl
    simpa [hyt] using hy'
  continuous_invFun := by
    rw [continuous_def]
    intro U hUo x hx hxf y hyt
    have hx' : (⟨false, xor x.side sBot⟩ : FourPointCrown) ∈ U := by
      simpa [hxf] using hx
    have hy' := hUo ⟨false, xor x.side sBot⟩ hx' rfl
      ⟨true, xor y.side sTop⟩ rfl
    simpa [hyt] using hy'

/-- Every autohomeomorphism of `FourPointCrown` preserves `top`, hence equals
`swapMap sBot sTop`. -/
theorem eq_swapMap (h : FourPointCrown ≃ₜ FourPointCrown) :
    ∃ sBot sTop : Bool, h = swapMap sBot sTop := by
  have htop_pres : ∀ x : FourPointCrown, (h x).top = x.top := fun x ↦ by
    -- Top points are precisely the points whose singleton is open!
    have hiso : ∀ z : FourPointCrown,
        IsOpen ({z} : Set FourPointCrown) ↔ z.top = true := fun z ↦ by
      constructor
      · intro hzo
        by_contra hzf
        have hzf' : z.top = false := Bool.eq_false_iff.2 hzf
        have h1 : (⟨true, false⟩ : FourPointCrown) ∈ ({z} : Set FourPointCrown) :=
          hzo z rfl hzf' ⟨true, false⟩ rfl
        have : z.top = true := congrArg FourPointCrown.top (mem_singleton_iff.1 h1).symm
        exact hzf this
      · intro hzt w hw hwf
        rw [mem_singleton_iff.1 hw] at hwf
        simp [hzt] at hwf
    have hiff : IsOpen ({h x} : Set FourPointCrown) ↔ IsOpen ({x} : Set FourPointCrown) := by
      rw [← image_singleton, h.isOpen_image]
    rw [hiso, hiso] at hiff
    cases hx1 : (h x).top <;> cases hx2 : x.top <;> simp_all
  let sBot : Bool := (h ⟨false, false⟩).side
  let sTop : Bool := (h ⟨true, false⟩).side
  refine ⟨sBot, sTop, ?_⟩
  ext x
  · exact htop_pres x
  · cases hx : x with
    | mk t s =>
      cases t with
      | false =>
        cases s with
        | false => simp [swapMap, sBot]
        | true =>
          have hne : h ⟨false, true⟩ ≠ h ⟨false, false⟩ := h.injective.ne (by decide)
          have ht1 : (h ⟨false, true⟩).top = false := htop_pres ⟨false, true⟩
          have ht0 : (h ⟨false, false⟩).top = false := htop_pres ⟨false, false⟩
          cases hs1 : (h ⟨false, true⟩).side <;> cases hs0 : (h ⟨false, false⟩).side
          · exact absurd (FourPointCrown.ext (ht1.trans ht0.symm) (hs1.trans hs0.symm)) hne
          · simp [swapMap, sBot, hs0]
          · simp [swapMap, sBot, hs0]
          · exact absurd (FourPointCrown.ext (ht1.trans ht0.symm) (hs1.trans hs0.symm)) hne
      | true =>
        cases s with
        | false => simp [swapMap, sTop]
        | true =>
          have hne : h ⟨true, true⟩ ≠ h ⟨true, false⟩ := h.injective.ne (by decide)
          have ht1 : (h ⟨true, true⟩).top = true := htop_pres ⟨true, true⟩
          have ht0 : (h ⟨true, false⟩).top = true := htop_pres ⟨true, false⟩
          cases hs1 : (h ⟨true, true⟩).side <;> cases hs0 : (h ⟨true, false⟩).side
          · exact absurd (FourPointCrown.ext (ht1.trans ht0.symm) (hs1.trans hs0.symm)) hne
          · simp [swapMap, sTop, hs0]
          · simp [swapMap, sTop, hs0]
          · exact absurd (FourPointCrown.ext (ht1.trans ht0.symm) (hs1.trans hs0.symm)) hne

theorem abelian : AbelianHomeomorphismGroup FourPointCrown := by
  refine ⟨fun f g ↦ ?_⟩
  obtain ⟨a₁, b₁, rfl⟩ := eq_swapMap f
  obtain ⟨a₂, b₂, rfl⟩ := eq_swapMap g
  ext ⟨t, s⟩
  · rfl
  · cases t <;> cases s <;> cases a₁ <;> cases b₁ <;> cases a₂ <;> cases b₂ <;> rfl

theorem not_rigid : ¬RigidSpace FourPointCrown := by
  intro hrig
  have h := congrArg (fun k : FourPointCrown ≃ₜ FourPointCrown ↦ k ⟨false, false⟩)
    (RigidSpace.out (swapMap true true))
  exact absurd (congrArg FourPointCrown.side h) (by decide)

theorem not_hfpp : ¬HomeomorphismFixedPointProperty FourPointCrown := by
  intro h
  obtain ⟨⟨t, s⟩, hfix⟩ := HomeomorphismFixedPointProperty.out (swapMap true true)
  have hs := congrArg FourPointCrown.side hfix
  cases t <;> cases s <;> simp [swapMap] at hs

theorem not_homogeneous : ¬HomogeneousSpace FourPointCrown := by
  intro hhom
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (⟨false, false⟩ : FourPointCrown) ⟨true, false⟩
  obtain ⟨a, b, rfl⟩ := eq_swapMap h
  have ht : (swapMap a b ⟨false, false⟩).top = (⟨true, false⟩ : FourPointCrown).top :=
    congrArg FourPointCrown.top hh
  change false = true at ht
  exact Bool.false_ne_true ht

theorem not_openOrbits : ¬OpenOrbitsSpace FourPointCrown := by
  intro ho
  exact not_homogeneous (by
    have : PreconnectedSpace FourPointCrown := preconnectedSpace
    exact HomeoGroups.openOrbits_connected_homogeneous)

theorem not_cdh : ¬CountableDenseHomogeneousSpace FourPointCrown := by
  intro hcdh
  let D₁ : Set FourPointCrown := {x | x.top = true}
  have hD₁d : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases hx : x.top with
    | true => exact ⟨x, hxU, hx⟩
    | false => exact ⟨⟨true, false⟩, hUo x hxU hx ⟨true, false⟩ rfl, rfl⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D₁ univ
    (Set.to_countable D₁) hD₁d (Set.to_countable univ) dense_univ
  have hmem : (⟨false, false⟩ : FourPointCrown) ∈ h '' D₁ := hh ▸ mem_univ _
  obtain ⟨x, hxD₁, hxe⟩ := hmem
  obtain ⟨a, b, rfl⟩ := eq_swapMap h
  have ht : (swapMap a b x).top = false := congrArg FourPointCrown.top hxe
  change x.top = false at ht
  have hxtrue : x.top = true := hxD₁
  rw [hxtrue] at ht
  exact Bool.false_ne_true ht.symm

end FourPointCrown

/-! ### 4. Sierpiński cube (`Fin 3 → Prop`, `Homeo ≅ S₃`) -/

/-- The cube of the Sierpiński space `Fin 3 → Prop`. -/
abbrev SierpinskiCube : Type := Fin 3 → Prop

namespace SierpinskiCube

theorem t0Space : T0Space SierpinskiCube := inferInstance
theorem compactSpace : CompactSpace SierpinskiCube := inferInstance
theorem finite : Finite SierpinskiCube := inferInstance

theorem preconnectedSpace : PreconnectedSpace SierpinskiCube := by
  refine (preconnectedSpace_iff_clopen (α := SierpinskiCube)).2 fun U hU ↦ ?_
  have htop_mem : ∀ V : Set SierpinskiCube, IsOpen V → V.Nonempty → (fun _ : Fin 3 ↦ True) ∈ V := by
    intro V hVo ⟨f, hfV⟩
    rw [isOpen_pi_iff] at hVo
    obtain ⟨I, u, hu, hIU⟩ := hVo f hfV
    refine hIU fun i hi ↦ ?_
    exact Topology.IsUpper.isUpperSet_of_isOpen (hu i hi).1 (fun _ ↦ trivial) (hu i hi).2
  by_cases h1 : U.Nonempty
  · right
    by_contra hne
    have h2 : Uᶜ.Nonempty := Set.nonempty_compl.2 hne
    exact htop_mem Uᶜ hU.isClosed.isOpen_compl h2 (htop_mem U hU.isOpen h1)
  · left
    exact Set.not_nonempty_iff_eq_empty.1 h1

theorem not_t1Space : ¬T1Space SierpinskiCube := by
  intro ht1
  have hcl : IsClosed ({(fun _ : Fin 3 ↦ True)} : Set SierpinskiCube) := isClosed_singleton
  have ho : IsOpen ({(fun _ : Fin 3 ↦ True)}ᶜ : Set SierpinskiCube) := hcl.isOpen_compl
  have hmem : (fun _ : Fin 3 ↦ False) ∈ ({(fun _ : Fin 3 ↦ True)}ᶜ : Set SierpinskiCube) := by
    intro h
    have := congrFun h 0
    simp at this
  have hspec : (fun _ : Fin 3 ↦ True) ⤳ (fun _ : Fin 3 ↦ False) := by
    rw [specializes_iff_forall_open]
    intro U hUo hU
    rw [isOpen_pi_iff] at hUo
    obtain ⟨I, u, hu, hIU⟩ := hUo _ hU
    refine hIU fun i hi ↦ ?_
    have : u i = univ := by
      rcases (isOpen_iff_sierpinski (u i)).1 (hu i hi).1 with h | h | h
      · have hF := (hu i hi).2
        rw [h] at hF
        exact False.elim hF
      · have hF := (hu i hi).2
        rw [h] at hF
        exact False.elim (Eq.mp hF.symm trivial)
      · exact h
    rw [this]
    trivial
  exact hspec.mem_open ho hmem rfl
where
  isOpen_iff_sierpinski (s : Set Prop) :
      IsOpen s ↔ s = ∅ ∨ s = {True} ∨ s = univ := by
    constructor
    · intro hs
      by_cases hF : False ∈ s
      · right; right
        ext p
        simp only [mem_univ, iff_true]
        by_cases hp : p
        · have hle : False ≤ p := False.elim
          exact Topology.IsUpper.isUpperSet_of_isOpen hs hle hF
        · have : p = False := propext ⟨hp, False.elim⟩
          rwa [this]
      · by_cases hT : True ∈ s
        · right; left
          ext p
          simp only [mem_singleton_iff]
          constructor
          · intro hp
            by_cases hp' : p
            · exact propext ⟨fun _ ↦ trivial, fun _ ↦ hp'⟩
            · have : p = False := propext ⟨hp', False.elim⟩
              rw [this] at hp
              exact absurd hp hF
          · rintro rfl; exact hT
        · left
          ext p
          simp only [mem_empty_iff_false, iff_false]
          intro hp
          by_cases hp' : p
          · have : p = True := propext ⟨fun _ ↦ trivial, fun _ ↦ hp'⟩
            rw [this] at hp
            exact hT hp
          · have : p = False := propext ⟨hp', False.elim⟩
            rw [this] at hp
            exact hF hp
    · rintro (rfl | rfl | rfl)
      · exact isOpen_empty
      · exact isOpen_singleton_true
      · exact isOpen_univ

/-- Coordinate permutation homeomorphism of `Fin 3 → Prop`. -/
def permHomeo (σ : Equiv.Perm (Fin 3)) : SierpinskiCube ≃ₜ SierpinskiCube where
  toEquiv :=
    { toFun := fun f i ↦ f (σ i)
      invFun := fun f i ↦ f (σ.symm i)
      left_inv := fun f ↦ funext fun i ↦ by simp
      right_inv := fun f ↦ funext fun i ↦ by simp }
  continuous_toFun := continuous_pi fun i ↦ continuous_apply (σ i)
  continuous_invFun := continuous_pi fun i ↦ continuous_apply (σ.symm i)

theorem not_abelian : ¬AbelianHomeomorphismGroup SierpinskiCube := by
  intro hab
  let h₁ : SierpinskiCube ≃ₜ SierpinskiCube := permHomeo (Equiv.swap 0 1)
  let h₂ : SierpinskiCube ≃ₜ SierpinskiCube := permHomeo (Equiv.swap 0 2)
  let x : SierpinskiCube := fun i ↦ i = 1
  have hcomm := congrFun (congrArg (fun k : SierpinskiCube ≃ₜ SierpinskiCube ↦ k x)
    (AbelianHomeomorphismGroup.out h₁ h₂)) 0
  have h1 : (h₁.trans h₂) x 0 = False := by
    change (Equiv.swap (0 : Fin 3) 1 (Equiv.swap (0 : Fin 3) 2 0) = 1) = False
    exact propext ⟨fun h ↦ absurd h (by decide), False.elim⟩
  have h2 : (h₂.trans h₁) x 0 = True := by
    change (Equiv.swap (0 : Fin 3) 2 (Equiv.swap (0 : Fin 3) 1 0) = 1) = True
    exact propext ⟨fun _ ↦ trivial, fun _ ↦ by decide⟩
  rw [h1, h2] at hcomm
  exact absurd (Eq.mp hcomm.symm trivial) id

/-- Every autohomeomorphism of `Fin 3 → Prop` fixes the unique open singleton `fun _ ↦ True`. -/
theorem hfpp : HomeomorphismFixedPointProperty SierpinskiCube := by
  refine ⟨fun h ↦ ⟨fun _ ↦ True, ?_⟩⟩
  have hopen_top : IsOpen ({(fun _ : Fin 3 ↦ True)} : Set SierpinskiCube) := by
    have heq : ({(fun _ : Fin 3 ↦ True)} : Set SierpinskiCube) =
        univ.pi (fun _ : Fin 3 ↦ ({True} : Set Prop)) := by
      ext f
      simp only [mem_singleton_iff, mem_univ_pi, mem_singleton_iff]
      constructor
      · rintro rfl _; rfl
      · intro hf; funext i; exact hf i
    rw [heq]
    exact isOpen_set_pi finite_univ fun _ _ ↦ isOpen_singleton_true
  have hopen_img : IsOpen ({h (fun _ ↦ True)} : Set SierpinskiCube) := by
    rw [← image_singleton]
    exact h.isOpenMap _ hopen_top
  ext i
  simp only [iff_true]
  by_contra hfi
  have hmem : h (fun _ ↦ True) ∈ ({h (fun _ ↦ True)} : Set SierpinskiCube) := rfl
  rw [isOpen_pi_iff] at hopen_img
  obtain ⟨I, u, hu, hIU⟩ := hopen_img _ hmem
  let y : SierpinskiCube := fun j ↦ if j = i then True else h (fun _ ↦ True) j
  have hy : y ∈ ({h (fun _ ↦ True)} : Set SierpinskiCube) := by
    refine hIU fun j hj ↦ ?_
    by_cases hji : j = i
    · subst hji
      have hle : h (fun _ ↦ True) j ≤ True := fun _ ↦ trivial
      simpa [y] using Topology.IsUpper.isUpperSet_of_isOpen (hu j hj).1 hle (hu j hj).2
    · simpa [y, hji] using (hu j hj).2
  have hyi := congrFun (mem_singleton_iff.1 hy) i
  simp only [y, ↓reduceIte] at hyi
  exact hfi (Eq.mp hyi trivial)

theorem not_homogeneous : ¬HomogeneousSpace SierpinskiCube := by
  intro hhom
  have : DiscreteTopology SierpinskiCube := HomeoGroups.finite_t0_homogeneous_discrete
  exact not_t1Space inferInstance

theorem not_openOrbits : ¬OpenOrbitsSpace SierpinskiCube := by
  intro ho
  have : PreconnectedSpace SierpinskiCube := preconnectedSpace
  exact not_homogeneous HomeoGroups.openOrbits_connected_homogeneous

theorem not_cdh : ¬CountableDenseHomogeneousSpace SierpinskiCube := by
  intro hcdh
  let top : SierpinskiCube := fun _ ↦ True
  have htopd : Dense ({top} : Set SierpinskiCube) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨f, hfU⟩
    refine ⟨top, ?_, rfl⟩
    rw [isOpen_pi_iff] at hUo
    obtain ⟨I, u, hu, hIU⟩ := hUo f hfU
    refine hIU fun i hi ↦ ?_
    exact Topology.IsUpper.isUpperSet_of_isOpen (hu i hi).1 (fun _ ↦ trivial) (hu i hi).2
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out {top} univ
    (Set.to_countable _) htopd (Set.to_countable _) dense_univ
  have h1 : (fun _ : Fin 3 ↦ False) ∈ h '' {top} := hh ▸ mem_univ _
  have h2 : top ∈ h '' {top} := hh ▸ mem_univ _
  obtain ⟨a, ha, hae⟩ := h1
  obtain ⟨b, hb, hbe⟩ := h2
  rw [mem_singleton_iff.1 ha] at hae
  rw [mem_singleton_iff.1 hb] at hbe
  have heq : (fun _ : Fin 3 ↦ False) = top := hae.symm.trans hbe
  exact absurd (Eq.mp (congrFun heq 0).symm trivial) id

end SierpinskiCube

/-! ### 5. Self-sums of rigid connected spaces (`Homeo(X ⊕ X) ≅ ℤ/2ℤ`, `Homeo(X ⊕ X ⊕ X) ≅ S₃`) -/

namespace HomeoGroups

/-- For any rigid, nonempty, connected space `X`, `X ⊕ X` has exactly two autohomeomorphisms
(the identity and the swap), so `Homeo(X ⊕ X) ≅ ℤ/2ℤ`. -/
theorem selfSum_eq_refl_or_swap {X : Type u} [TopologicalSpace X]
    [RigidSpace X] [PreconnectedSpace X] [Nonempty X]
    (h : (X ⊕ X) ≃ₜ (X ⊕ X)) :
    h = Homeomorph.refl (X ⊕ X) ∨ h = Homeomorph.sumComm X X := by
  have hconnL : IsPreconnected (h '' range (Sum.inl : X → X ⊕ X)) := by
    rw [← Set.image_univ]
    exact (isPreconnected_univ.image Sum.inl continuous_inl.continuousOn).image h
      h.continuous.continuousOn
  have hconnR : IsPreconnected (h '' range (Sum.inr : X → X ⊕ X)) := by
    rw [← Set.image_univ]
    exact (isPreconnected_univ.image Sum.inr continuous_inr.continuousOn).image h
      h.continuous.continuousOn
  have hsplit : ∀ s : Set (X ⊕ X), IsPreconnected s →
      s ⊆ range Sum.inl ∨ s ⊆ range Sum.inr := fun s hs ↦ by
    by_contra hnot
    push Not at hnot
    obtain ⟨h1, h2⟩ := hnot
    obtain ⟨a, ha, ha_not⟩ := not_subset.1 h1
    obtain ⟨b, hb, hb_not⟩ := not_subset.1 h2
    have hcov : s ⊆ range Sum.inl ∪ range Sum.inr := fun z _ ↦ by
      cases z with
      | inl x => exact Or.inl ⟨x, rfl⟩
      | inr y => exact Or.inr ⟨y, rfl⟩
    have ha_inr : a ∈ range Sum.inr := by
      cases a with
      | inl x => exact absurd ⟨x, rfl⟩ ha_not
      | inr y => exact ⟨y, rfl⟩
    have hb_inl : b ∈ range Sum.inl := by
      cases b with
      | inl x => exact ⟨x, rfl⟩
      | inr y => exact absurd ⟨y, rfl⟩ hb_not
    obtain ⟨z, _, ⟨x, hx⟩, ⟨y, hy⟩⟩ :=
      hs (range Sum.inl) (range Sum.inr) IsOpenEmbedding.inl.isOpen_range
        IsOpenEmbedding.inr.isOpen_range hcov ⟨b, hb, hb_inl⟩ ⟨a, ha, ha_inr⟩
    exact Sum.inl_ne_inr (hx.trans hy.symm)
  -- Helper: if `k '' range inl ⊆ range inl` and `k '' range inr ⊆ range inr`, then `k = refl`.
  have hdiag : ∀ k : (X ⊕ X) ≃ₜ (X ⊕ X),
      k '' range Sum.inl ⊆ range Sum.inl → k '' range Sum.inr ⊆ range Sum.inr →
      k = Homeomorph.refl (X ⊕ X) := fun k hL hR ↦ by
    have hinv : k '' range Sum.inl = range Sum.inl := by
      apply Subset.antisymm hL
      rintro _ ⟨x, rfl⟩
      cases hval : k.symm (Sum.inl x) with
      | inl x₀ => exact ⟨Sum.inl x₀, ⟨x₀, rfl⟩, by rw [← hval, k.apply_symm_apply]⟩
      | inr y₀ =>
        exfalso
        obtain ⟨y', hy'⟩ := hR ⟨Sum.inr y₀, ⟨y₀, rfl⟩, rfl⟩
        rw [← hval, k.apply_symm_apply] at hy'
        exact Sum.inr_ne_inl hy'
    have hL' : ∀ x : X, ∃ x' : X, k (Sum.inl x) = Sum.inl x' := fun x ↦ by
      obtain ⟨x', hx'⟩ := hL ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩
      exact ⟨x', hx'.symm⟩
    have hR' : ∀ y : X, ∃ y' : X, k (Sum.inr y) = Sum.inr y' := fun y ↦ by
      obtain ⟨y', hy'⟩ := hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩
      exact ⟨y', hy'.symm⟩
    have hLsymm : ∀ x : X, ∃ x' : X, k.symm (Sum.inl x) = Sum.inl x' := fun x ↦ by
      cases hval : k.symm (Sum.inl x) with
      | inl x' => exact ⟨x', rfl⟩
      | inr y' =>
        exfalso
        obtain ⟨y'', hy''⟩ := hR ⟨Sum.inr y', ⟨y', rfl⟩, rfl⟩
        rw [← hval, k.apply_symm_apply] at hy''
        exact Sum.inr_ne_inl hy''
    have hRsymm : ∀ y : X, ∃ y' : X, k.symm (Sum.inr y) = Sum.inr y' := fun y ↦ by
      cases hval : k.symm (Sum.inr y) with
      | inr y' => exact ⟨y', rfl⟩
      | inl x' =>
        exfalso
        obtain ⟨x'', hx''⟩ := hL ⟨Sum.inl x', ⟨x', rfl⟩, rfl⟩
        rw [← hval, k.apply_symm_apply] at hx''
        exact Sum.inl_ne_inr hx''
    let fL : X ≃ₜ X :=
      { toEquiv :=
          { toFun := fun x ↦ (hL' x).choose
            invFun := fun x ↦ (hLsymm x).choose
            left_inv := fun x ↦ Sum.inl_injective (β := X) (by
              have e1 := (hL' x).choose_spec
              have e2 := (hLsymm (hL' x).choose).choose_spec
              rw [← e2, ← e1, k.symm_apply_apply])
            right_inv := fun x ↦ Sum.inl_injective (β := X) (by
              have e1 := (hLsymm x).choose_spec
              have e2 := (hL' (hLsymm x).choose).choose_spec
              rw [← e2, ← e1, k.apply_symm_apply]) }
        continuous_toFun := (IsOpenEmbedding.inl (X := X) (Y := X)).continuous_iff.2 (by
          convert k.continuous.comp continuous_inl using 1
          funext x; exact ((hL' x).choose_spec).symm)
        continuous_invFun := (IsOpenEmbedding.inl (X := X) (Y := X)).continuous_iff.2 (by
          convert k.symm.continuous.comp continuous_inl using 1
          funext x; exact ((hLsymm x).choose_spec).symm) }
    let fR : X ≃ₜ X :=
      { toEquiv :=
          { toFun := fun y ↦ (hR' y).choose
            invFun := fun y ↦ (hRsymm y).choose
            left_inv := fun y ↦ Sum.inr_injective (α := X) (by
              have e1 := (hR' y).choose_spec
              have e2 := (hRsymm (hR' y).choose).choose_spec
              rw [← e2, ← e1, k.symm_apply_apply])
            right_inv := fun y ↦ Sum.inr_injective (α := X) (by
              have e1 := (hRsymm y).choose_spec
              have e2 := (hR' (hRsymm y).choose).choose_spec
              rw [← e2, ← e1, k.apply_symm_apply]) }
        continuous_toFun := (IsOpenEmbedding.inr (X := X) (Y := X)).continuous_iff.2 (by
          convert k.continuous.comp continuous_inr using 1
          funext y; exact ((hR' y).choose_spec).symm)
        continuous_invFun := (IsOpenEmbedding.inr (X := X) (Y := X)).continuous_iff.2 (by
          convert k.symm.continuous.comp continuous_inr using 1
          funext y; exact ((hRsymm y).choose_spec).symm) }
    have hfL : fL = Homeomorph.refl X := RigidSpace.out fL
    have hfR : fR = Homeomorph.refl X := RigidSpace.out fR
    ext z
    cases z with
    | inl x =>
      have e1 : k (Sum.inl x) = Sum.inl (fL x) := (hL' x).choose_spec
      rw [e1, hfL]; rfl
    | inr y =>
      have e1 : k (Sum.inr y) = Sum.inr (fR y) := (hR' y).choose_spec
      rw [e1, hfR]; rfl
  rcases hsplit _ hconnL with hL | hL
  · rcases hsplit _ hconnR with hR | hR
    · exfalso
      obtain ⟨x⟩ := ‹Nonempty X›
      obtain ⟨z, hz⟩ : ∃ z, h z = Sum.inr x := ⟨h.symm (Sum.inr x), h.apply_symm_apply _⟩
      cases z with
      | inl a =>
        obtain ⟨b, hb⟩ := hL ⟨Sum.inl a, ⟨a, rfl⟩, hz⟩
        exact Sum.inl_ne_inr hb
      | inr a =>
        obtain ⟨b, hb⟩ := hR ⟨Sum.inr a, ⟨a, rfl⟩, hz⟩
        exact Sum.inl_ne_inr hb
    · exact Or.inl (hdiag h hL hR)
  · rcases hsplit _ hconnR with hR | hR
    · right
      let k := h.trans (Homeomorph.sumComm X X)
      have hkL : k '' range Sum.inl ⊆ range Sum.inl := by
        rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
        obtain ⟨y, hy⟩ := hL ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩
        refine ⟨y, ?_⟩
        change Sum.inl y = (Homeomorph.sumComm X X) (h (Sum.inl x))
        rw [← hy]; rfl
      have hkR : k '' range Sum.inr ⊆ range Sum.inr := by
        rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
        obtain ⟨x, hx⟩ := hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩
        refine ⟨x, ?_⟩
        change Sum.inr x = (Homeomorph.sumComm X X) (h (Sum.inr y))
        rw [← hx]; rfl
      have hk := hdiag k hkL hkR
      ext z
      have := congrArg (fun f : (X ⊕ X) ≃ₜ (X ⊕ X) ↦ (Homeomorph.sumComm X X) (f z)) hk
      simpa [k] using this
    · exfalso
      obtain ⟨x⟩ := ‹Nonempty X›
      obtain ⟨z, hz⟩ : ∃ z, h z = Sum.inl x := ⟨h.symm (Sum.inl x), h.apply_symm_apply _⟩
      cases z with
      | inl a =>
        obtain ⟨b, hb⟩ := hL ⟨Sum.inl a, ⟨a, rfl⟩, hz⟩
        exact Sum.inr_ne_inl hb
      | inr a =>
        obtain ⟨b, hb⟩ := hR ⟨Sum.inr a, ⟨a, rfl⟩, hz⟩
        exact Sum.inr_ne_inl hb

/-- For rigid nonempty connected `X`, `X ⊕ X` has a finite homeomorphism group (`ℤ/2ℤ`). -/
theorem selfSum_finiteHomeo {X : Type u} [TopologicalSpace X]
    [RigidSpace X] [PreconnectedSpace X] [Nonempty X] :
    FiniteHomeomorphismGroup (X ⊕ X) := by
  refine ⟨Finite.of_surjective
    (fun b : Bool ↦ if b then Homeomorph.refl (X ⊕ X) else Homeomorph.sumComm X X) fun h ↦ ?_⟩
  rcases selfSum_eq_refl_or_swap h with rfl | rfl
  · exact ⟨true, rfl⟩
  · exact ⟨false, rfl⟩

/-- For rigid nonempty connected `X`, `X ⊕ X` has an abelian homeomorphism group (`ℤ/2ℤ`). -/
theorem selfSum_abelian {X : Type u} [TopologicalSpace X]
    [RigidSpace X] [PreconnectedSpace X] [Nonempty X] :
    AbelianHomeomorphismGroup (X ⊕ X) := by
  refine ⟨fun f g ↦ ?_⟩
  rcases selfSum_eq_refl_or_swap f with rfl | rfl <;>
    rcases selfSum_eq_refl_or_swap g with rfl | rfl <;>
    ext z <;> cases z <;> rfl

/-- For nonempty `X`, `X ⊕ X` is not rigid. -/
theorem selfSum_not_rigid {X : Type u} [TopologicalSpace X] [Nonempty X] :
    ¬RigidSpace (X ⊕ X) := by
  intro hrig
  obtain ⟨x⟩ := ‹Nonempty X›
  have h := congrArg (fun f : (X ⊕ X) ≃ₜ (X ⊕ X) ↦ f (Sum.inl x))
    (RigidSpace.out (Homeomorph.sumComm X X))
  exact Sum.inr_ne_inl h

/-- For any `X`, `X ⊕ X` fails the homeomorphism fixed-point property (via `sumComm`). -/
theorem selfSum_not_hfpp {X : Type u} [TopologicalSpace X] :
    ¬HomeomorphismFixedPointProperty (X ⊕ X) := by
  intro h
  obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out (Homeomorph.sumComm X X)
  cases z with
  | inl x => exact Sum.inr_ne_inl hz
  | inr x => exact Sum.inl_ne_inr hz

/-- For rigid nonempty connected `X`, `X ⊕ X` has finitely many orbits iff `X` is finite. -/
theorem selfSum_not_finitelyManyOrbits {X : Type u} [TopologicalSpace X]
    [RigidSpace X] [PreconnectedSpace X] [Nonempty X] (hinf : ¬Finite X) :
    ¬FinitelyManyOrbitsSpace (X ⊕ X) := by
  intro hfin
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set] at hfin
  obtain ⟨S, hSfin, hScov⟩ := hfin
  let T : Set X := (Sum.inl ⁻¹' S) ∪ (Sum.inr ⁻¹' S)
  have hTfin : T.Finite :=
    (hSfin.preimage Sum.inl_injective.injOn).union (hSfin.preimage Sum.inr_injective.injOn)
  have hTuniv : T = univ := by
    ext x
    simp only [mem_univ, iff_true]
    obtain ⟨s, hs, h, hh⟩ := hScov (Sum.inl x)
    rcases selfSum_eq_refl_or_swap h with rfl | rfl
    · cases s with
      | inl x₀ =>
        have : x₀ = x := Sum.inl_injective hh
        exact Or.inl (this ▸ hs)
      | inr y₀ => exact absurd hh Sum.inr_ne_inl
    · cases s with
      | inl x₀ => exact absurd hh Sum.inr_ne_inl
      | inr y₀ =>
        have : y₀ = x := Sum.inl_injective hh
        exact Or.inr (this ▸ hs)
  exact hinf (Set.finite_univ_iff.1 (hTuniv ▸ hTfin))

/-- For rigid nonempty connected `X` with at least two points, `X ⊕ X` does not have open orbits. -/
theorem selfSum_not_openOrbits {X : Type u} [TopologicalSpace X]
    [RigidSpace X] [PreconnectedSpace X] [Nontrivial X] :
    ¬OpenOrbitsSpace (X ⊕ X) := by
  intro ho
  have hdisc : DiscreteTopology X := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    have hO := OpenOrbitsSpace.out (Sum.inl x : X ⊕ X)
    have hpre : Sum.inl ⁻¹' {z : X ⊕ X | ∃ h : (X ⊕ X) ≃ₜ (X ⊕ X), h (Sum.inl x) = z} = {x} := by
      ext x'
      constructor
      · rintro ⟨h, hh⟩
        rcases selfSum_eq_refl_or_swap h with rfl | rfl
        · exact mem_singleton_iff.2 (Sum.inl_injective hh).symm
        · exact absurd hh Sum.inr_ne_inl
      · rintro rfl
        exact ⟨Homeomorph.refl _, rfl⟩
    rw [← hpre]
    exact hO.preimage continuous_inl
  obtain ⟨a, b, hab⟩ := ‹Nontrivial X›
  classical
  have := RigidSpace.out (discreteHomeomorph (Equiv.swap a b))
  have h1 := congrArg (fun f : X ≃ₜ X ↦ f a) this
  change Equiv.swap a b a = a at h1
  rw [Equiv.swap_apply_left] at h1
  exact hab h1.symm

/-- For rigid nonempty connected `X`, `X ⊕ (X ⊕ X)` has a finite non-abelian homeomorphism group
(`S₃`). -/
theorem tripleSum_not_abelian {X : Type u} [TopologicalSpace X] [Nonempty X] :
    ¬AbelianHomeomorphismGroup (X ⊕ (X ⊕ X)) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  intro hab
  let s₁₂ : (X ⊕ (X ⊕ X)) ≃ₜ (X ⊕ (X ⊕ X)) :=
    (Homeomorph.sumAssoc X X X).symm.trans
      (((Homeomorph.sumComm X X).sumCongr (Homeomorph.refl X)).trans (Homeomorph.sumAssoc X X X))
  let s₂₃ : (X ⊕ (X ⊕ X)) ≃ₜ (X ⊕ (X ⊕ X)) :=
    (Homeomorph.refl X).sumCongr (Homeomorph.sumComm X X)
  have hcomm := congrArg (fun f : (X ⊕ (X ⊕ X)) ≃ₜ (X ⊕ (X ⊕ X)) ↦ f (Sum.inl x))
    (AbelianHomeomorphismGroup.out s₁₂ s₂₃)
  have h1 : (s₁₂.trans s₂₃) (Sum.inl x) = Sum.inr (Sum.inr x) := rfl
  have h2 : (s₂₃.trans s₁₂) (Sum.inl x) = Sum.inr (Sum.inl x) := rfl
  rw [h1, h2] at hcomm
  exact Sum.inr_ne_inl (Sum.inr_injective hcomm)

/-- For rigid nonempty connected `X`, `X ⊕ (X ⊕ X)` has a finite homeomorphism group (`S₃`). -/
theorem tripleSum_finiteHomeo {X : Type u} [TopologicalSpace X]
    [RigidSpace X] [PreconnectedSpace X] [Nonempty X] :
    FiniteHomeomorphismGroup (X ⊕ (X ⊕ X)) := by
  -- Use equivalence `X ⊕ (X ⊕ X) ≃ₜ Fin 3 × X`!
  let e : (X ⊕ (X ⊕ X)) ≃ₜ (Fin 3 × X) :=
    { toEquiv :=
        { toFun := fun z ↦ match z with
            | Sum.inl x => (0, x)
            | Sum.inr (Sum.inl x) => (1, x)
            | Sum.inr (Sum.inr x) => (2, x)
          invFun := fun p ↦ match p.1 with
            | 0 => Sum.inl p.2
            | 1 => Sum.inr (Sum.inl p.2)
            | 2 => Sum.inr (Sum.inr p.2)
          left_inv := fun z ↦ by rcases z with x | x | x <;> rfl
          right_inv := fun ⟨i, x⟩ ↦ by fin_cases i <;> rfl }
      continuous_toFun := by
        refine continuous_sum_dom.2 ⟨continuous_const.prodMk continuous_id,
          continuous_sum_dom.2 ⟨continuous_const.prodMk continuous_id,
            continuous_const.prodMk continuous_id⟩⟩
      continuous_invFun := by
        rw [continuous_def]
        intro U hUo
        have heq : (fun p : Fin 3 × X ↦ match p.1 with
            | 0 => Sum.inl p.2
            | 1 => Sum.inr (Sum.inl p.2)
            | 2 => Sum.inr (Sum.inr p.2)) ⁻¹' U =
            ⋃ i : Fin 3, ({i} ×ˢ (match i with
              | 0 => Sum.inl ⁻¹' U
              | 1 => (fun x ↦ Sum.inr (Sum.inl x)) ⁻¹' U
              | 2 => (fun x ↦ Sum.inr (Sum.inr x)) ⁻¹' U)) := by
          ext ⟨i, x⟩
          fin_cases i <;> simp
        rw [heq]
        refine isOpen_iUnion fun i ↦ (isOpen_discrete _).prod ?_
        fin_cases i
        · exact hUo.preimage continuous_inl
        · exact hUo.preimage (continuous_inr.comp continuous_inl)
        · exact hUo.preimage (continuous_inr.comp continuous_inr) }
  rw [Homeomorph.finiteHomeomorphismGroup_iff e]
  -- Every autohomeomorphism `h` of `Fin 3 × X` sends each connected slice `{i} × X` onto
  -- `{σ i} × X` by rigidity of `X`.
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hinj : Injective (fun (h : (Fin 3 × X) ≃ₜ (Fin 3 × X)) (i : Fin 3) ↦ (h (i, x₀)).1) := by
    intro h₁ h₂ heq
    have hslice : ∀ (h : (Fin 3 × X) ≃ₜ (Fin 3 × X)) (i : Fin 3) (x : X),
        (h (i, x)).1 = (h (i, x₀)).1 := fun h i x ↦ by
      have hconn : IsPreconnected ((fun a : X ↦ (h (i, a)).1) '' univ) :=
        isPreconnected_univ.image _ (continuous_fst.comp (h.continuous.comp
          (continuous_const.prodMk continuous_id))).continuousOn
      have hsub : ((fun a : X ↦ (h (i, a)).1) '' univ).Subsingleton :=
        TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hconn
      exact hsub ⟨x, mem_univ _, rfl⟩ ⟨x₀, mem_univ _, rfl⟩
    have hcomp_id : ∀ (h : (Fin 3 × X) ≃ₜ (Fin 3 × X)) (i : Fin 3) (x : X),
        (h (i, x)).2 = x := fun h i x ↦ by
      -- For fixed `i`, `j := (h (i, x₀)).1`, the map `a ↦ (h (i, a)).2` is an autohomeo of `X`.
      let j := (h (i, x₀)).1
      have h_fwd : ∀ a : X, (h (i, a)).1 = j := hslice h i
      have h_bwd : ∀ b : X, (h.symm (j, b)).1 = i := fun b ↦ by
        have h1 := hslice h.symm j b
        have h2 : (h.symm (j, (h (i, x₀)).2)).1 = i := by
          have : h.symm (h (i, x₀)) = (i, x₀) := h.symm_apply_apply (i, x₀)
          have hpair : (j, (h (i, x₀)).2) = h (i, x₀) := Prod.ext rfl rfl
          rw [hpair, this]
        have h3 := hslice h.symm j (h (i, x₀)).2
        rw [h1, ← h3, h2]
      let f : X ≃ₜ X :=
        { toEquiv :=
            { toFun := fun a ↦ (h (i, a)).2
              invFun := fun b ↦ (h.symm (j, b)).2
              left_inv := fun a ↦ by
                dsimp only
                have hp : (j, (h (i, a)).2) = h (i, a) := Prod.ext (h_fwd a).symm rfl
                rw [hp, h.symm_apply_apply]
              right_inv := fun b ↦ by
                dsimp only
                have hp : (i, (h.symm (j, b)).2) = h.symm (j, b) := Prod.ext (h_bwd b).symm rfl
                rw [hp, h.apply_symm_apply] }
          continuous_toFun := continuous_snd.comp (h.continuous.comp
            (continuous_const.prodMk continuous_id))
          continuous_invFun := continuous_snd.comp (h.symm.continuous.comp
            (continuous_const.prodMk continuous_id)) }
      have hf := RigidSpace.out f
      exact congrArg (fun k : X ≃ₜ X ↦ k x) hf
    ext ⟨i, x⟩
    · rw [hslice h₁ i x, hslice h₂ i x]
      exact congrArg Fin.val (congrFun heq i)
    · rw [hcomp_id h₁ i x, hcomp_id h₂ i x]
  exact ⟨Finite.of_injective _ hinj⟩

/-- For any `X`, `X ⊕ (X ⊕ X)` fails the homeomorphism fixed-point property (via 3-cycle). -/
theorem tripleSum_not_hfpp {X : Type u} [TopologicalSpace X] :
    ¬HomeomorphismFixedPointProperty (X ⊕ (X ⊕ X)) := by
  let rot : (X ⊕ (X ⊕ X)) ≃ₜ (X ⊕ (X ⊕ X)) :=
    { toEquiv :=
        { toFun := fun z ↦ match z with
            | Sum.inl x => Sum.inr (Sum.inl x)
            | Sum.inr (Sum.inl x) => Sum.inr (Sum.inr x)
            | Sum.inr (Sum.inr x) => Sum.inl x
          invFun := fun z ↦ match z with
            | Sum.inl x => Sum.inr (Sum.inr x)
            | Sum.inr (Sum.inl x) => Sum.inl x
            | Sum.inr (Sum.inr x) => Sum.inr (Sum.inl x)
          left_inv := fun z ↦ by rcases z with x | x | x <;> rfl
          right_inv := fun z ↦ by rcases z with x | x | x <;> rfl }
      continuous_toFun := continuous_sum_dom.2
        ⟨continuous_inr.comp continuous_inl,
          continuous_sum_dom.2 ⟨continuous_inr.comp continuous_inr, continuous_inl⟩⟩
      continuous_invFun := continuous_sum_dom.2
        ⟨continuous_inr.comp continuous_inr,
          continuous_sum_dom.2 ⟨continuous_inl, continuous_inr.comp continuous_inl⟩⟩ }
  intro h
  obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out rot
  rcases z with x | x | x
  · exact Sum.inr_ne_inl hz
  · exact Sum.inr_ne_inl (Sum.inr_injective hz)
  · exact Sum.inl_ne_inr hz

end HomeoGroups

end TopologyByExample

end

end _Consolidated_002
