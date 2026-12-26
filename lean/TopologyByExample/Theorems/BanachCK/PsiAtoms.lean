/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.C0Dual

/-!
# Isolated and branch tests for Ψ-space functionals

Isolated spikes detect the isolated weights. An indicator of a branch
and its attached point detects the branch weight plus the sum of the
isolated weights along the branch. These tests suffice to recognize a
functional supported at a single branch point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK.C0

variable {X : Type*} [TopologicalSpace X] [T2Space X] {U : Set X}

/-- A compact open set has an indicator vanishing at infinity. -/
def compactOpenIndicator (ho : IsOpen U) (hc : IsCompact U) : C₀(X, ℝ) where
  toFun := U.indicator fun _ ↦ 1
  continuous_toFun := (show IsClopen U from ⟨hc.isClosed, ho⟩).continuous_indicator continuous_const
  zero_at_infty' := by
    intro V hv
    refine mem_cocompact.mpr ⟨U, hc, fun x hx ↦ ?_⟩
    change U.indicator (fun _ ↦ (1 : ℝ)) x ∈ V
    rw [indicator_of_notMem hx]
    exact mem_of_mem_nhds hv

/-- Value of a compact open indicator inside its set. -/
theorem compactOpenIndicator_of_mem (ho : IsOpen U) (hc : IsCompact U) {x : X} (hx : x ∈ U) :
    compactOpenIndicator ho hc x = 1 := indicator_of_mem hx (fun _ ↦ (1 : ℝ))

/-- Value of a compact open indicator outside its set. -/
theorem compactOpenIndicator_of_notMem (ho : IsOpen U) (hc : IsCompact U) {x : X} (hx : x ∉ U) :
    compactOpenIndicator ho hc x = 0 := indicator_of_notMem hx (fun _ ↦ (1 : ℝ))

end BanachCK.C0

namespace PsiSpace

open BanachCK

variable {A : Set (Set ℕ)}

/-- A function vanishing at infinity has only countably many nonzero branch values. -/
theorem countable_branch_support (f : C₀(PsiSpace A, ℝ)) :
    {a : A | f (point a) ≠ 0}.Countable := by
  have hf (n : ℕ) : {a : A | 1 / ((n : ℝ) + 1) ≤ |f (point a)|}.Finite := by
    have hp : 0 < 1 / ((n : ℝ) + 1) := by positivity
    obtain ⟨K, hk, h⟩ := mem_cocompact.mp ((zero_at_infty f) (Metric.ball_mem_nhds 0 hp))
    obtain ⟨F, hF, -⟩ := compact_cover hk
    refine F.finite_toSet.subset fun a ha ↦ hF a (by_contra fun hn ↦ ?_)
    have hb : f (point a) ∈ Metric.ball 0 (1 / ((n : ℝ) + 1)) := h hn
    rw [Metric.mem_ball, Real.dist_eq, sub_zero] at hb
    exact hb.not_ge ha
  refine (countable_iUnion fun n ↦ (hf n).countable).mono fun a ha ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr ha)
  exact mem_iUnion.mpr ⟨n, hn.le⟩

/-- Convergence to the attached point along a branch. -/
theorem tendsto_nat_branch (a : A) : Tendsto nat (atTop ⊓ 𝓟 a.val) (𝓝 (point a)) := by
  intro U hu
  obtain ⟨F, hF⟩ := mem_nhds_point_iff.mp hu
  rw [mem_map, mem_inf_principal]
  have h : ∀ᶠ n in atTop, n ∉ F := by
    rw [← Nat.cofinite_eq_atTop]
    exact F.finite_toSet.eventually_cofinite_notMem
  exact h.mono fun _ hn hna ↦ hF (inl_mem_basic_iff.mpr ⟨hna, hn⟩)

variable [T2Space (PsiSpace A)]

/-- The indicator of a natural-number point. -/
def natSpike (n : ℕ) : C₀(PsiSpace A, ℝ) :=
  C0.compactOpenIndicator (isOpen_singleton_nat n) isCompact_singleton

/-- The indicator of a branch together with its attached point. -/
def branchIndicator (a : A) : C₀(PsiSpace A, ℝ) :=
  C0.compactOpenIndicator (isOpen_basic a ∅) (isCompact_basic a ∅)

/-- On natural numbers a branch indicator is the characteristic function of that set. -/
@[simp]
theorem branchIndicator_nat (a : A) (n : ℕ) :
    branchIndicator a (nat n) = a.val.indicator (fun _ ↦ (1 : ℝ)) n := by
  classical
  change (basic a ∅).indicator (fun _ ↦ (1 : ℝ)) (nat n) = _
  simp [indicator_apply, inl_mem_basic_iff]

/-- A branch indicator takes value one at the corresponding branch point. -/
@[simp]
theorem branchIndicator_self (a : A) : branchIndicator a (point a) = 1 :=
  C0.compactOpenIndicator_of_mem _ _ (mem_basic a ∅)

/-- A branch indicator vanishes at the other branch points. -/
theorem branchIndicator_of_ne {a b : A} (h : b ≠ a) : branchIndicator a (point b) = 0 :=
  C0.compactOpenIndicator_of_notMem _ _ (mt inr_mem_basic_iff.mp h)

variable (L : C₀(PsiSpace A, ℝ) →L[ℝ] ℝ)

/-- Isolated spikes read the isolated weights of a functional. -/
theorem apply_natSpike (n : ℕ) : L (natSpike n) = C0.dualEquivL1 _ L (nat n) := by
  rw [C0.dual_eq_tsum, tsum_eq_single (nat n)]
  · have h : (natSpike (A := A) n) (nat n) = 1 := C0.compactOpenIndicator_of_mem _ _ rfl
    rw [h, mul_one]
  exact fun x hx ↦ mul_eq_zero_of_right _
    (C0.compactOpenIndicator_of_notMem _ _ (show x ∉ ({nat n} : Set (PsiSpace A)) from hx))

/-- At a branch carrying zero weight, its indicator reads just the isolated weights. -/
theorem apply_branchIndicator_of_weight_zero (a : A)
    (h : C0.dualEquivL1 _ L (point a) = 0) :
    L (branchIndicator a) =
      ∑' n, a.val.indicator (fun k ↦ C0.dualEquivL1 _ L (nat k)) n := by
  have hi : Function.Injective (nat : ℕ → PsiSpace A) := fun _ _ h ↦ nat.inj h
  have hs : Function.support (fun x ↦ C0.dualEquivL1 _ L x * branchIndicator a x) ⊆ range nat := by
    rintro (n | b) hx
    · exact ⟨n, rfl⟩
    by_cases hb : b = a
    · subst b
      exact (hx (mul_eq_zero_of_left h _)).elim
    exact (hx (mul_eq_zero_of_right _ (branchIndicator_of_ne hb))).elim
  rw [C0.dual_eq_tsum, ← hi.tsum_eq hs]
  refine tsum_congr fun n ↦ ?_
  by_cases hn : n ∈ a.val <;> simp [hn]

/-- Vanishing on all isolated spikes and all other branch indicators
characterizes a scalar multiple of a single branch evaluation. -/
theorem eq_mul_apply_of_vanishes (a : A) (hn : ∀ n, L (natSpike n) = 0)
    (hb : ∀ b, a ≠ b → L (branchIndicator b) = 0) (f : C₀(PsiSpace A, ℝ)) :
    L f = L (branchIndicator a) * f (point a) := by
  have hz (n : ℕ) : C0.dualEquivL1 _ L (nat n) = 0 := (apply_natSpike L n).symm.trans (hn n)
  have hm (b : A) : L (branchIndicator b) = C0.dualEquivL1 _ L (point b) := by
    rw [C0.dual_eq_tsum, tsum_eq_single (point b), branchIndicator_self, mul_one]
    rintro (n | c) h
    · exact mul_eq_zero_of_left (hz n) _
    exact mul_eq_zero_of_right _ (branchIndicator_of_ne (fun he ↦ h (he ▸ rfl)))
  rw [hm, C0.dual_eq_tsum L f, tsum_eq_single (point a)]
  rintro (n | b) h
  · exact mul_eq_zero_of_left (hz n) _
  have hab : a ≠ b := fun he ↦ h (he ▸ rfl)
  exact mul_eq_zero_of_left ((hm b).symm.trans (hb b hab)) _

end PsiSpace

end TopologyByExample
