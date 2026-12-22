/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Truth

/-!
# From hitting a submodel to hitting the rows of a test

Every tail of a row is definable from the array and two natural numbers.
A set meeting all infinite subsets of ω in the submodel therefore meets
each row infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N D B : ZFSet.{u}}

private theorem row_tail_mem (ht : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hw : ZFSet.omega.{u} ∈ θ) (he : IsElemSubmodel (heredCardLtIn V θ) N)
    (hd : D ∈ N) {n m : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
    ZFSet.sep (fun i ↦ m ∈ i ∧ ZFSet.pair n i ∈ D) ZFSet.omega ∈ N := by
  have hω := elemSubmodel_omega_mem ht hr hw he ⟨D, hd⟩
  have hsub := elemSubmodel_omega_subset ht hr hw he ⟨D, hd⟩
  have hH := heredCardLtIn_isTransitive ht hr.1
  have hD := ((mem_heredCardLtIn ht hr.1).mp (he.1 hd)).1
  have defn : Definable1 V (fun i ↦ m ∈ i ∧ ZFSet.pair n i ∈ D) :=
    (((Delta0Pred.mem nonempty 0 1).spec (trans omega_mem hm)).and
      ((Delta0Pred.pair_mem_const trans nonempty hD 0 1).spec (trans omega_mem hn))).toDefinable
  have hs := subset_mem_heredCardLtIn_of_mem ht hr.1 (sep_mem_of_definable defn omega_mem)
    (he.1 hω) ZFSet.sep_subset
  obtain ⟨φ, _, hφ⟩ := (PureDelta0.mem.{u} 1 0).and (PureDelta0.pair_mem 2 0 3)
  let ρ : ℕ → ZFSet.{u} := fun | 0 => m | 1 => n | _ => D
  have hρ : ∀ i, ρ i ∈ N
    | 0 => hsub hm
    | 1 => hsub hn
    | _ + 2 => hd
  refine elemSubmodel_sep_mem he hH (φ := φ) hρ hω hs ZFSet.sep_subset fun i hi ↦ ?_
  rw [hφ {x | x ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ hH _ hu hv) _ (fun j ↦ by
    cases j with
    | zero => exact hH _ (he.1 hω) hi
    | succ j => exact he.1 (hρ j))]
  exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hi, h⟩⟩

/-- All row tails of a test in the submodel are hit by the same set. -/
theorem meets_of_elem (ht : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hw : ZFSet.omega.{u} ∈ θ) (he : IsElemSubmodel (heredCardLtIn V θ) N)
    (hd : D ∈ N) (ha : Tests ZFSet.omega D)
    (hh : ∀ X ∈ N, IsInfiniteSubOmega X → ∃ i ∈ X, i ∈ B) :
    Meets ZFSet.omega D B := by
  intro n hn m hm
  have hl (k : ZFSet.{u}) (hk : k ∈ ZFSet.omega) :
      ∃ i ∈ ZFSet.omega, k ∈ i ∧ m ∈ i ∧ ZFSet.pair n i ∈ D := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hm)
        (isOrdinal_omega.mem hk) with h | rfl | h
    · obtain ⟨i, hi, hki, hiD⟩ := ha n hn k hk
      exact ⟨i, hi, hki, (isOrdinal_omega.mem hi).isTransitive _ hki h, hiD⟩
    · obtain ⟨i, hi, hmi, hiD⟩ := ha n hn m hm
      exact ⟨i, hi, hmi, hmi, hiD⟩
    obtain ⟨i, hi, hmi, hiD⟩ := ha n hn m hm
    exact ⟨i, hi, (isOrdinal_omega.mem hi).isTransitive _ hmi h, hmi, hiD⟩
  obtain ⟨i, hi, hib⟩ := hh _ (row_tail_mem ht hr hw he hd hn hm)
    ⟨ZFSet.sep_subset, fun k hk ↦ by
      obtain ⟨i, hi, hki, hmi, hiD⟩ := hl k hk
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hmi, hiD⟩, hki⟩⟩
  obtain ⟨hi, hm, hiD⟩ := ZFSet.mem_sep.mp hi
  exact ⟨i, hi, hm, hiD, hib⟩

end TopologyByExample.Forcing.LaverHitting
