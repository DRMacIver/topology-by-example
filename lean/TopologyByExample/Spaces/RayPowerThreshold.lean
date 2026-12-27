/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import TopologyByExample.Spaces.RayPowerCofinite

/-!
# Exactly which powers admit left orderings

Varying one coordinate down from a constant function exhibits a
cofinite subspace. Countable powers use a padded lexicographic code.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology WithUpperSet Function

variable {I A : Type} [LinearOrder A]

theorem left_order_of_countable [Countable I] [Nonempty A] :
    HasLeftOrder (Space I A) := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  obtain ⟨a⟩ := ‹Nonempty A›
  let f (x : Space I A) := Function.extend e x (fun _ ↦ toUpperSet a)
  refine of_injection (f := f) (continuous_pi fun n ↦ ?_) ?_
  · by_cases hn : ∃ i, e i = n
    · obtain ⟨i, rfl⟩ := hn
      simp only [f, he.extend_apply]
      exact continuous_apply i
    simp only [f, extend_apply' _ _ _ hn]
    exact continuous_const
  intro x y h
  funext i
  simpa only [f, he.extend_apply] using congrFun h (e i)

theorem countable_of_left_order [Nontrivial A] (h : HasLeftOrder (Space I A)) :
    Countable I := by
  classical
  let _ := nontrivial (A := A)
  obtain ⟨a, b, hab⟩ := exists_pair_lt (WithUpperSet A)
  let c (i j : I) := if j = i then a else b
  refine of_cofinite (f := c) ?_ (fun U hu hne ↦ ?_) h
  · intro i j he
    by_contra hn
    exact hab.ne (by simpa only [c, ite_eq_left rfl, ite_eq_right hn] using congrFun he i)
  obtain ⟨i, hi⟩ := hne
  obtain ⟨F, hs⟩ := small (hu.mem_nhds (show c i ∈ U from hi))
  refine F.finite_toSet.subset fun j hj ↦ ?_
  by_contra hnj
  apply hj
  apply hs
  intro k hk
  have hkj : k ≠ j := fun hkj ↦ hnj (hkj ▸ hk)
  simp only [c, ite_eq_right hkj]
  split_ifs
  · exact hab.le
  · exact le_rfl

theorem left_order_iff [Nontrivial A] :
    HasLeftOrder (Space I A) ↔ Countable I :=
  ⟨countable_of_left_order, fun _ ↦ left_order_of_countable⟩

end TopologyByExample.RayPowers
