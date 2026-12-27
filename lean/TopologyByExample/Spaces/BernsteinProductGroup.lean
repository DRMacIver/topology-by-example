/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinProductBasic
public import TopologyByExample.Spaces.BernsteinGroupActions
public import TopologyByExample.Theorems.FunctionallyCountableGames

/-!
# Connected topological groups with translations of infinite order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCross

open BernsteinAction

open CoverGames

variable (A : Set Index)

theorem admits : AdmitsTopologicalGroupStructure (Product A) :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

theorem product_connected : ConnectedSpace (Product A) := by
  have (i : A) := connected i.val
  infer_instance

theorem locally_connected : LocallyConnectedSpace (Product A) := by
  have (i : A) := connected i.val
  have (i : A) : LocallyConnectedSpace (Space i.val) := (bernstein i.val).locally_connected rank
  infer_instance

variable [Nonempty A]

theorem product_nontrivial : Nontrivial (Product A) := by
  let i := Classical.arbitrary A
  have := nontrivial i.val
  have hs : Surjective (fun x : Product A ↦ x i) := surjective_eval i
  exact hs.nontrivial

/-- Translation by a nonzero vector in one coordinate has infinite order. -/
theorem infinite_order : ¬TorsionHomeomorphismGroup (Product A) := by
  obtain ⟨i⟩ : Nonempty A := inferInstance
  have := nontrivial i.val
  obtain ⟨a, ha⟩ := exists_ne (0 : Space i.val)
  obtain ⟨v, hv⟩ := (show Surjective (fun x : Product A ↦ x i) from surjective_eval i) a
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out (Homeomorph.addLeft v)
  have h : (v + ·)^[n] (0 : Product A) = 0 := congrFun he 0
  rw [add_left_iterate_apply, add_zero] at h
  have he' : n • a = 0 := by
    rw [← hv]
    exact congrFun h i
  have hn' : (n : ℝ) ≠ 0 := by positivity
  apply hn'
  apply smul_left_injective ℝ (show a.val ≠ 0 from fun h ↦ ha (Subtype.ext h))
  change (n : ℝ) • a.val = (0 : ℝ) • a.val
  rw [Nat.cast_smul_eq_nsmul, zero_smul]
  exact congrArg Subtype.val he'

theorem not_menger : ¬Wins .point .fin .sequence (Product A) := by
  let i := Classical.arbitrary A
  have : PerfectSpace Plane := perfectSpace_of_module ℝ Plane
  exact fun h ↦ (bernstein i.val).not_menger
    (h.point_image (continuous_apply i) (surjective_eval i))

end TopologyByExample.BernsteinCross
