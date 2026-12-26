/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LineMotion
public import TopologyByExample.OpenProblems.Resolved.MotionPeriod
import Mathlib.Tactic.Abel

/-!
# Transitivity on ordered pairs of distinct lines

Move the first lines to a common fresh coordinate line. Each remaining line
has a nonzero coefficient away from that coordinate. Two elementary shears
send it to a second fresh line while fixing the first.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open TopologyByExample.OpenProblems.Resolved.TorsionAction

namespace TopologyByExample.OpenProblems.Resolved.Motion.Line

variable {K : Type} [Field K]

variable {I : Type} {p : Filter I}

/-- An elementary shear in a coordinate hyperplane. -/
public theorem coord_on (hp : p ≤ cofinite) (i : I) (v : V I K) (hv : v i = 0) :
    ∃ g : groupOn p K, ∀ x : V I K, g.val • x = x + x i • v := by
  obtain ⟨g, hg⟩ := coord_shear_on hp i v hv
  have h0 : g • (0 : V I K) = 0 := by simp [hg]
  exact ⟨⟨g, h0⟩, hg⟩

variable [Zero I]

private theorem first (hp : p ≤ cofinite) (x : POn I K) (m : I) (hm : x.rep m = 0) :
    ∃ g : groupOn p K, g • x = proj (basis K m) := by
  obtain ⟨g, hg, hg'⟩ := normalize_on hp x.rep x.rep_ne_zero m hm
  let a : groupOn p K := ⟨g, hg'⟩
  refine ⟨a, ?_⟩
  exact (congrArg (fun p ↦ a • p) (proj_rep x)).symm.trans
    ((smul_proj a x.rep_ne_zero).trans (congrArg proj hg))

private theorem second (hp : p ≤ cofinite) (x : POn I K) (m n : I)
    (hx : x ≠ proj (basis K m)) (hmn : m ≠ n) (hn : x.rep n = 0) :
    ∃ g : groupOn p K, g • proj (basis K m) = proj (basis K m) ∧ g • x = proj (basis K n) := by
  obtain ⟨i, him, hi⟩ : ∃ i, i ≠ m ∧ x.rep i ≠ 0 := by
    by_contra! h
    apply hx
    rw [proj_ne (basis_ne K m), ← Projectivization.mk_rep x, Projectivization.mk_eq_mk_iff']
    refine ⟨x.rep m, Finsupp.ext fun j ↦ ?_⟩
    by_cases e : j = m
    · simp [basis, e]
    · simp [basis, Finsupp.single_eq_of_ne e, h j e]
  have hin : i ≠ n := fun h ↦ hi (h ▸ hn)
  obtain ⟨g, hg⟩ := coord_on hp i ((x.rep i)⁻¹ • basis K n)
    (by simp [basis, Finsupp.single_eq_of_ne hin])
  obtain ⟨h, hh⟩ := coord_on hp n (-x.rep) (by simp [hn])
  refine ⟨h * g, ?_, ?_⟩
  · rw [smul_proj _ (basis_ne K m)]
    apply congrArg proj
    change h.val • g.val • basis K m = _
    rw [hg]
    have hi' : basis K m i = 0 := Finsupp.single_eq_of_ne him
    have hn' : basis K m n = 0 := Finsupp.single_eq_of_ne hmn.symm
    rw [hi', zero_smul, add_zero, hh, hn', zero_smul, add_zero]
  · refine (congrArg (fun p ↦ (h * g) • p) (proj_rep x)).symm.trans ?_
    rw [smul_proj _ x.rep_ne_zero]
    apply congrArg proj
    change h.val • g.val • x.rep = _
    rw [hg, smul_inv_smul₀ hi, hh]
    simp only [Finsupp.add_apply, hn, basis, Finsupp.single_eq_same, zero_add, one_smul]
    abel

public theorem two_on [Infinite I] (hp : p ≤ cofinite) (x y u v : POn I K)
    (hxy : x ≠ y) (huv : u ≠ v) :
    ∃ g : groupOn p K, g • x = u ∧ g • y = v := by
  classical
  obtain ⟨m, hm⟩ := (x.rep.support ∪ u.rep.support).finite_toSet.exists_notMem
  obtain ⟨g, hg⟩ := first hp x m (Finsupp.notMem_support_iff.mp
    fun h ↦ hm (Finset.mem_union_left _ h))
  obtain ⟨h, hh⟩ := first hp u m (Finsupp.notMem_support_iff.mp
    fun h ↦ hm (Finset.mem_union_right _ h))
  have hay : g • y ≠ proj (basis K m) :=
    fun e ↦ hxy (MulAction.injective g (hg.trans e.symm))
  have hbv : h • v ≠ proj (basis K m) :=
    fun e ↦ huv (MulAction.injective h (hh.trans e.symm))
  obtain ⟨n, hn⟩ := (((g • y).rep.support ∪ (h • v).rep.support).finite_toSet.insert
    m).exists_notMem
  have hmn : m ≠ n := fun e ↦ hn (.inl e.symm)
  obtain ⟨a, ha, ha'⟩ := second hp _ m n hay hmn (Finsupp.notMem_support_iff.mp
    fun e ↦ hn (.inr (Finset.mem_union_left _ e)))
  obtain ⟨b, hb, hb'⟩ := second hp _ m n hbv hmn (Finsupp.notMem_support_iff.mp
    fun e ↦ hn (.inr (Finset.mem_union_right _ e)))
  refine ⟨(b * h)⁻¹ * (a * g), ?_, ?_⟩
  · rw [mul_smul, inv_smul_eq_iff, mul_smul, mul_smul, hg, hh, ha, hb]
  · rw [mul_smul, inv_smul_eq_iff, mul_smul, mul_smul, ha', hb']

public theorem coord (i : ℕ) (v : X K) (hv : v i = 0) :
    ∃ g : group K, ∀ x : X K, g.val • x = x + x i • v :=
  coord_on evens_le i v hv

public theorem two (x y u v : P K) (hxy : x ≠ y) (huv : u ≠ v) :
    ∃ g : group K, g • x = u ∧ g • y = v :=
  two_on evens_le x y u v hxy huv

public theorem uncountable (K : Type) [Field K] : ¬ Countable (group K) :=
  uncountable_stabilizer K

omit [Zero I] in
public theorem period (g : groupOn p F) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  obtain ⟨n, hn, h⟩ := Motion.period g.val
  exact ⟨n, hn, Subtype.ext (by simpa only [Subgroup.coe_pow, Subgroup.coe_one] using h)⟩

end TopologyByExample.OpenProblems.Resolved.Motion.Line
