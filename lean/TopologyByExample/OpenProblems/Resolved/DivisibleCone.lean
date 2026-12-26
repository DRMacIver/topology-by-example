/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.Core
import TopologyByExample.OpenProblems.Resolved.CCC

/-!
# TBE-OP-3981 and TBE-OP-3589: ccc paratopological groups with large index of narrowness

On the direct sum of `κ` copies of the integers take as basic neighbourhoods of zero the sets of
all non-negative functions whose values on a given finite set of coordinates are divisible by
`2 ^ n`. This is a Hausdorff paratopological group with countable cellularity. If the translates of
the cone of non-negative functions by a set `A` cover the group, then every coordinate belongs to
the support of some member of `A`, so `A` has at least `κ` elements. For `κ` the continuum this
gives TBE-OP-3981, and for its successor it refutes the bound `In(G) ≤ 2 ^ c(G)` of TBE-OP-3589.

The questions are from M. G. Tkachenko, *Paratopological and semitopological groups versus
topological groups*, Recent Progress in General Topology III, Problem 6.4.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.DivisibleCone

variable (κ : Type)

/-- Non-negative functions divisible by `2 ^ n` on a finite set of coordinates. -/
private def S : ZeroNhds.System (κ →₀ ℤ) (Finset κ × ℕ) where
  U p := {g | (∀ t, 0 ≤ g t) ∧ ∀ t ∈ p.1, (2 : ℤ) ^ p.2 ∣ g t}
  ne := ⟨∅, 0⟩
  zero_mem _ := ⟨fun _ ↦ le_rfl, fun _ _ ↦ dvd_zero _⟩
  dir p q := by
    classical
    refine ⟨(p.1 ∪ q.1, max p.2 q.2), fun g hg ↦ ⟨⟨hg.1, fun t ht ↦ ?_⟩, hg.1, fun t ht ↦ ?_⟩⟩
    · exact (pow_dvd_pow 2 (le_max_left _ _)).trans (hg.2 t (Finset.mem_union_left _ ht))
    · exact (pow_dvd_pow 2 (le_max_right _ _)).trans (hg.2 t (Finset.mem_union_right _ ht))
  opn p g hg := ⟨p, fun u hu ↦ ⟨fun t ↦ add_nonneg (hg.1 t) (hu.1 t),
    fun t ht ↦ dvd_add (hg.2 t ht) (hu.2 t ht)⟩⟩

variable {κ}

private theorem add_mem (p : Finset κ × ℕ) :
    ∃ q, ∀ u ∈ (S κ).U q, ∀ v ∈ (S κ).U q, u + v ∈ (S κ).U p :=
  ⟨p, fun _ hu _ hv ↦ ⟨fun t ↦ add_nonneg (hu.1 t) (hv.1 t),
    fun t ht ↦ dvd_add (hu.2 t ht) (hv.2 t ht)⟩⟩

private theorem t2 : @T2Space (κ →₀ ℤ) (S κ).top := by
  refine (S κ).t2 fun g hg ↦ ?_
  obtain ⟨t, ht⟩ : ∃ t, g t ≠ 0 := by
    by_contra! h
    exact hg (Finsupp.ext h)
  refine ⟨({t}, (g t).natAbs), fun u hu v hv he ↦ ?_⟩
  have h1 := hu.2 t (Finset.mem_singleton_self t)
  have h2 := hv.2 t (Finset.mem_singleton_self t)
  have h3 : (2 : ℤ) ^ (g t).natAbs ∣ g t := by
    rw [← he, Finsupp.add_apply] at h2
    exact (dvd_add_left h1).1 h2
  have h4 := Nat.le_of_dvd (Int.natAbs_pos.2 ht) (Int.natAbs_dvd_natAbs.2 h3)
  rw [Int.natAbs_pow] at h4
  exact absurd h4 (not_le.2 (Nat.lt_two_pow_self))

/-- A large non-negative integer congruent to `a`. -/
private def up (n : ℕ) (a : ℤ) : ℤ := a + 2 ^ n * |a|

private theorem up_spec (n : ℕ) (a : ℤ) :
    0 ≤ up n a ∧ 0 ≤ up n a - a ∧ (2 : ℤ) ^ n ∣ up n a - a := by
  have h1 : (1 : ℤ) ≤ 2 ^ n := one_le_pow₀ (by norm_num)
  have h2 : |a| ≤ 2 ^ n * |a| := le_mul_of_one_le_left (abs_nonneg a) h1
  have h3 := neg_abs_le a
  have h4 := abs_nonneg a
  refine ⟨by unfold up; linarith, by unfold up; linarith, ⟨|a|, by unfold up; ring⟩⟩

private theorem cell_le : @topCellularity (κ →₀ ℤ) (S κ).top ≤ ℵ₀ := by
  classical
  refine (S κ).topCellularity_le fun M a i hM ↦ ?_
  obtain ⟨V, hV, W, hW, hne, hn, hag⟩ := ZeroNhds.exists_compatible hM
    (fun V ↦ (a V).support ∪ (i V).1) (fun V t ↦ a V t) (fun V ↦ (i V).2)
  refine ⟨V, hV, W, hW, hne, ?_⟩
  set P := (a V).support ∪ (i V).1 with hP
  set Q := (a W).support ∪ (i W).1 with hQ
  set n := (i V).2 with hnV
  have zP {t : κ} (h : t ∉ P) : a V t = 0 ∧ t ∉ (i V).1 := by
    rw [hP, Finset.mem_union, not_or, Finsupp.notMem_support_iff] at h
    exact h
  have zQ {t : κ} (h : t ∉ Q) : a W t = 0 ∧ t ∉ (i W).1 := by
    rw [hQ, Finset.mem_union, not_or, Finsupp.notMem_support_iff] at h
    exact h
  let f : κ →₀ ℤ := Finsupp.onFinset (P ∪ Q)
    (fun t ↦ if t ∈ P then if t ∈ Q then a V t else up n (a V t) else
      if t ∈ Q then up n (a W t) else 0) (fun t ht ↦ by
        by_contra h
        rw [Finset.mem_union, not_or] at h
        exact ht (by simp only [h.1, h.2, ite_false]))
  have hf (t : κ) : f t = if t ∈ P then if t ∈ Q then a V t else up n (a V t) else
      if t ∈ Q then up n (a W t) else 0 := rfl
  have key (t : κ) : (0 ≤ f t - a V t ∧ (t ∈ (i V).1 → (2 : ℤ) ^ n ∣ f t - a V t)) ∧
      (0 ≤ f t - a W t ∧ (t ∈ (i W).1 → (2 : ℤ) ^ n ∣ f t - a W t)) := by
    rw [hf]
    by_cases h1 : t ∈ P <;> by_cases h2 : t ∈ Q
    · simp [h1, h2, hag t h1 h2]
    · have := up_spec n (a V t)
      simp only [h1, h2, ite_true, ite_false, (zQ h2).1, (zQ h2).2, sub_zero]
      exact ⟨⟨this.2.1, fun _ ↦ this.2.2⟩, this.1, fun h ↦ h.elim⟩
    · have := up_spec n (a W t)
      simp only [h1, h2, ite_true, ite_false, (zP h1).1, (zP h1).2, sub_zero]
      exact ⟨⟨this.1, fun h ↦ h.elim⟩, this.2.1, fun _ ↦ this.2.2⟩
    · simp [h1, h2, (zP h1).1, (zQ h2).1]
  refine ⟨f, ⟨fun t ↦ (key t).1.1, fun t ↦ (key t).1.2⟩, fun t ↦ (key t).2.1, fun t ht ↦ ?_⟩
  rw [← show n = (i W).2 from hn]
  exact (key t).2.2 ht

private theorem le_narrow [Uncountable κ] :
    letI := (S κ).top
    #κ ≤ narrownessIndex (Multiplicative (κ →₀ ℤ)) := by
  classical
  let := (S κ).top
  refine le_csInf ⟨#(Multiplicative (κ →₀ ℤ)), fun U _ hU ↦ ⟨univ, (Cardinal.mk_univ).le, ?_, ?_⟩⟩
    fun c hc ↦ ?_
  · exact eq_univ_of_forall fun x ↦ mem_iUnion₂.2 ⟨x, mem_univ _, 1, hU, mul_one x⟩
  · exact eq_univ_of_forall fun x ↦ mem_iUnion₂.2 ⟨x, mem_univ _, 1, hU, one_mul x⟩
  obtain ⟨A, hA, h1, -⟩ := hc ((S κ).U (∅, 0)) ((S κ).isOpen_U _) ((S κ).zero_mem _)
  refine le_trans ?_ hA
  have hcov (t : κ) : ∃ a ∈ A, t ∈ (Multiplicative.toAdd a : κ →₀ ℤ).support := by
    have := h1.symm ▸ mem_univ (Multiplicative.ofAdd (-Finsupp.single t (1 : ℤ)))
    obtain ⟨a, ha, u, hu, he⟩ := mem_iUnion₂.1 this
    refine ⟨a, ha, Finsupp.mem_support_iff.2 fun h0 ↦ ?_⟩
    have h2 : (Multiplicative.toAdd a : κ →₀ ℤ) t + (Multiplicative.toAdd u : κ →₀ ℤ) t = -1 := by
      have h3 := congrArg (fun x ↦ (Multiplicative.toAdd x : κ →₀ ℤ) t) he
      simpa using h3
    have h4 := hu.1 t
    rw [h0, zero_add] at h2
    have h5 : (0 : ℤ) ≤ (Multiplicative.toAdd u : κ →₀ ℤ) t := h4
    omega
  have hU : (⋃ a : A, ((Multiplicative.toAdd a.val : κ →₀ ℤ).support : Set κ)) = univ :=
    eq_univ_of_forall fun t ↦ by
      obtain ⟨a, ha, ht⟩ := hcov t
      exact mem_iUnion.2 ⟨⟨a, ha⟩, ht⟩
  have hinf : Infinite A := by
    by_contra h
    rw [not_infinite_iff_finite] at h
    have : (univ : Set κ).Countable := by
      rw [← hU]
      exact countable_iUnion fun a ↦ Finset.countable_toSet _
    exact not_countable (countable_univ_iff.1 this)
  calc #κ = #(univ : Set κ) := Cardinal.mk_univ.symm
    _ = #(⋃ a : A, ((Multiplicative.toAdd a.val : κ →₀ ℤ).support : Set κ)) := by rw [hU]
    _ ≤ Cardinal.sum fun a : A ↦ #((Multiplicative.toAdd a.val : κ →₀ ℤ).support : Set κ) :=
        Cardinal.mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum fun _ : A ↦ ℵ₀ :=
        Cardinal.sum_le_sum _ _ fun a ↦ (Finset.countable_toSet _).le_aleph0
    _ = #A * ℵ₀ := by simp
    _ = #A := Cardinal.mul_aleph0_eq (Cardinal.aleph0_le_mk A)

private theorem le_cell [Infinite κ] : ℵ₀ ≤ @topCellularity (κ →₀ ℤ) (S κ).top := by
  classical
  let := (S κ).top
  have : T2Space (κ →₀ ℤ) := t2
  have : Infinite (κ →₀ ℤ) := inferInstance
  obtain ⟨U, hU, ho, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint (κ →₀ ℤ)
  have hi : Injective U := fun m n h ↦ by
    by_contra hne
    have := hd hne
    simp only [onFun, h, disjoint_self, bot_eq_empty] at this
    exact (hU n).nonempty.ne_empty this
  refine le_csSup ⟨#(Set (κ →₀ ℤ)), ?_⟩ ⟨range U, ?_, ?_, ?_⟩
  · rintro _ ⟨M, -, -, rfl⟩
    exact Cardinal.mk_set_le M
  · rintro _ ⟨n, rfl⟩
    exact ⟨ho n, (hU n).nonempty⟩
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    exact hd fun h ↦ hne (congrArg U h)
  · rw [Cardinal.mk_range_eq U hi, Cardinal.mk_nat]

/-- **TBE-OP-3981**: there is a Hausdorff paratopological group with countable cellularity and
index of narrowness at least the continuum. -/
theorem op3981 : TkachenkoZfcCccParatopGroupNarrownessGeContinuum := by
  let := (S ℝ).top
  refine ⟨Multiplicative (ℝ →₀ ℤ), inferInstance, inferInstance,
    (S ℝ).isParatopologicalGroup add_mem, t2, le_antisymm cell_le le_cell, ?_⟩
  rw [← Cardinal.mk_real]
  exact le_narrow

/-- **TBE-OP-3589** is refuted: the index of narrowness of a Hausdorff paratopological group is not
bounded by two to the power of its cellularity. -/
theorem op3589 : ¬ TkachenkoParatopGroupNarrownessLeTwoPowCellularity := by
  intro h
  obtain ⟨κ, hκ⟩ : ∃ κ : Type, #κ = Order.succ 𝔠 := ⟨_, Cardinal.mk_out _⟩
  have : Uncountable κ := by
    rw [← Cardinal.aleph0_lt_mk_iff, hκ]
    exact Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)
  let := (S κ).top
  have h1 := h (Multiplicative (κ →₀ ℤ)) ((S κ).isParatopologicalGroup add_mem) t2
  have h2 : topCellularity (Multiplicative (κ →₀ ℤ)) ≤ ℵ₀ := cell_le
  have h3 := (le_narrow.trans h1).trans (Cardinal.power_le_power_left two_ne_zero h2)
  rw [hκ, Cardinal.two_power_aleph0] at h3
  exact absurd h3 (not_le.2 (Order.lt_succ _))

end TopologyByExample.OpenProblems.Resolved.DivisibleCone
