/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.MaskAction.Constant
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# The rational group and the integers with the 2-adic topology

Both groups admit actions on Tychonoff spaces which have no equivariant
compactification. The integer example is precompact.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MaskAction

open TopologicalSpace

@[expose] public section

variable {G : Type} [Group G] [TopologicalSpace G]


open Opit2Ch38To55

/-- TBE-OP-0877. The rational group is not a V-group. -/
theorem op0877 : ¬ MegrelishviliRationalsIsVGroup := by
  intro h
  have : Countable (Multiplicative ℚ) := inferInstanceAs (Countable ℚ)
  have hn : ∀ t : Multiplicative ℚ, ¬IsOpen ({t} : Set (Multiplicative ℚ)) :=
    fun t => not_isOpen_singleton (Multiplicative.toAdd t)
  let e : Multiplicative ℚ ≃ₜ ℚ := ⟨Multiplicative.toAdd, continuous_id, continuous_id⟩
  exact not_v hn (h (Multiplicative ℚ) inferInstance ⟨e, fun _ _ => rfl⟩)

assert_standard_axioms op0877

private def Dyad := Multiplicative ℤ

private instance : CommGroup Dyad := inferInstanceAs (CommGroup (Multiplicative ℤ))
private instance : Countable Dyad := inferInstanceAs (Countable ℤ)

private def code : Dyad ≃ ℤ := Multiplicative.toAdd

private def ball (x : Dyad) (n : ℕ) := {y | (2 : ℤ) ^ n ∣ code y - code x}

private instance : TopologicalSpace Dyad where
  IsOpen U := ∀ x ∈ U, ∃ n, ball x n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨m, hm⟩ := h₁ x hx.1
    obtain ⟨n, hn⟩ := h₂ x hx.2
    exact ⟨max m n, fun y hy =>
      ⟨hm ((pow_dvd_pow (2 : ℤ) (le_max_left m n)).trans hy),
       hn ((pow_dvd_pow (2 : ℤ) (le_max_right m n)).trans hy)⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hy⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := h U hu x hy
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

private theorem basic (x : Dyad) (n : ℕ) : ball x n ∈ 𝓝 x := by
  have ho : IsOpen (ball x n) := by
    intro y hy
    refine ⟨n, fun z hz => ?_⟩
    have h := dvd_add (show (2 : ℤ) ^ n ∣ code z - code y from hz)
      (show (2 : ℤ) ^ n ∣ code y - code x from hy)
    simpa [ball] using h
  exact ho.mem_nhds (by simp [ball])

private instance : IsTopologicalGroup Dyad where
  continuous_mul := by
    apply continuous_iff_continuousAt.mpr
    rintro ⟨x, y⟩
    apply tendsto_def.mpr
    intro U h
    obtain ⟨V, hsub, hv, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨n, hn⟩ := hv (x * y) hx
    apply mem_of_superset (prod_mem_nhds_iff.mpr ⟨basic x n, basic y n⟩)
    rintro ⟨u, v⟩ ⟨hu, hv⟩
    apply hsub
    apply hn
    change (2 : ℤ) ^ n ∣ code u + code v - (code x + code y)
    rw [show code u + code v - (code x + code y) =
      code u - code x + (code v - code y) by ring]
    exact dvd_add hu hv
  continuous_inv := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply tendsto_def.mpr
    intro U h
    obtain ⟨V, hsub, hv, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨n, hn⟩ := hv x⁻¹ hx
    apply mem_of_superset (basic x n)
    intro u hu
    apply hsub
    apply hn
    change (2 : ℤ) ^ n ∣ -code u - -code x
    rw [show -code u - -code x = -(code u - code x) by ring]
    exact dvd_neg.mpr hu

private instance : T1Space Dyad := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  intro y hy
  have h : code x - code y ≠ 0 := sub_ne_zero.mpr (code.injective.ne
    (show y ≠ x from hy).symm)
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt |code x - code y| (show (1 : ℤ) < 2 by decide)
  refine ⟨n, fun t ht he => ?_⟩
  have hte : t = x := he
  subst t
  exact hn.not_ge (Int.le_of_dvd (abs_pos.mpr h) ((dvd_abs _ _).mpr ht))

private theorem crowded (x : Dyad) : ¬ IsOpen ({x} : Set Dyad) := by
  intro h
  obtain ⟨n, hn⟩ := h x rfl
  let t := code.symm (code x + 2 ^ n)
  have ht : t = x := hn (show t ∈ ball x n by simp [ball, t])
  have := congrArg code ht
  simp [t] at this

private theorem precompact : IsLeftPrecompact (univ : Set Dyad) := by
  classical
  intro V hv h₁
  obtain ⟨n, hn⟩ := hv 1 h₁
  let m := (2 : ℤ) ^ n
  have hm : 0 < m := by unfold m; positivity
  refine ⟨(Finset.Ico 0 m).image code.symm, fun x _ => ?_⟩
  let y := code.symm (code x % m)
  have hy : y ∈ (Finset.Ico 0 m).image code.symm :=
    Finset.mem_image_of_mem _ (Finset.mem_Ico.mpr
      ⟨Int.emod_nonneg _ hm.ne', Int.emod_lt_of_pos _ hm⟩)
  refine mem_iUnion₂.mpr ⟨y, hy, y⁻¹ * x, hn ?_, mul_inv_cancel_left _ _⟩
  change m ∣ -code y + code x - 0
  rw [sub_zero, add_comm, ← sub_eq_add_neg]
  simpa only [y, Equiv.apply_symm_apply] using
    (show m ∣ code x - code x % m from Int.dvd_self_sub_emod)

/-- TBE-OP-1550. The integers with the 2-adic topology give a counterexample. -/
theorem op1550 : ¬ MegrelishviliPAdicIntegersCyclicIsVGroup := by
  intro h
  exact not_v crowded (h 2 Nat.prime_two Dyad inferInstance
    ⟨code, fun _ _ => rfl, fun _ => Iff.rfl⟩)

/-- TBE-OP-1149. A precompact group need not be a V-group. -/
theorem op1149 : MegrelishviliLocallyPrecompactNotVGroup :=
  ⟨Dyad, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨univ, isOpen_univ, mem_univ _, precompact⟩, not_v crowded⟩

assert_standard_axioms op1550
assert_standard_axioms op1149

end

end TopologyByExample.OpenProblems.Resolved.MaskAction
