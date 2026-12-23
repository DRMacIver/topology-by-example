/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Creature
public import TopologyByExample.Forcing.MeasuredQSet.Density
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measured creatures

A creature at the place `j` is a finite set of labels which is evenly rich outside its fixed
points. It has the norm `n ≤ j` if it has at most `(j - n) * C` fixed points and if its density
among all labels which agree with it at the fixed points is at least `C ^ (-2 * (j - n))`.

One unit of the norm pays for the following three operations together: we prescribe the behaviour
at `j / 2` points, we pass to a subset whose relative measure is at least `1 / (16 * C)`, and we
pass to an evenly rich subset. In particular it pays for a colouring with `C` colours.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open CreatureQSet

variable {P N M C j n : ℕ} {r : ℕ → ℕ → Prop} {E s : Finset ℕ} {O O' : Finset ℕ}
  {σ : ℕ → Prop}

/-- The finite set `O` of labels is a creature of norm `n` at the place `j`. -/
structure Creature (P N : ℕ) (r : ℕ → ℕ → Prop) (j C n : ℕ) (O : Finset ℕ) : Prop where
  sub : O ⊆ Finset.range N
  ne : O.Nonempty
  le : n ≤ j
  rich : EvenlyRich P r j (fixed P r O) O
  card : (fixed P r O).card ≤ (j - n) * C
  dense : ∀ d ∈ O, (sel r (fixed P r O) (r d) (Finset.range N)).card ≤ C ^ (2 * (j - n)) * O.card

/-- The number `C` of colours is large in comparison with the place `j`. -/
structure Fit (j C : ℕ) : Prop where
  large : 48 ≤ C
  exists_log : ∃ L, C = 2 ^ L ∧ 2 * j + j * (2 ^ (j + 3) * (2 * j * L)) ≤ C

/-- The number of colours is exponential in the place. -/
theorem Fit.two_pow_le (h : Fit j C) : 2 ^ (j + 2) ≤ C := by
  have h48 := h.large
  obtain ⟨L, hL, hC⟩ := h.exists_log
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · omega
  have hL0 : 0 < L := by
    by_contra h0
    rw [Nat.eq_zero_of_not_pos h0] at hL
    omega
  calc 2 ^ (j + 2) ≤ 2 ^ (j + 3) := Nat.pow_le_pow_right two_pos (Nat.le_succ _)
    _ ≤ j * (2 ^ (j + 3) * (2 * j * L)) :=
        (Nat.le_mul_of_pos_right _ (by positivity)).trans (Nat.le_mul_of_pos_left _ hj)
    _ ≤ C := (Nat.le_add_left _ _).trans hC

/-- Points outside `E` are not fixed in a set which is evenly rich outside `E`. -/
theorem EvenlyRich.fixed_subset (h : EvenlyRich P r j E O) (hj : 1 ≤ j) (hO : O.Nonempty) :
    fixed P r O ⊆ E := by
  intro p hp
  obtain ⟨hpP, hp⟩ := mem_fixed.mp hp
  by_contra hpE
  have key (σ : ℕ → Prop) : ∃ d ∈ O, r d p ↔ σ p := by
    have h1 := h {p} (by simpa using hpP) (by simpa using hpE) (by simpa using hj) σ
    have h2 : (sel r {p} σ O).Nonempty := by
      rw [← Finset.card_pos]
      by_contra h0
      rw [Nat.eq_zero_of_not_pos h0, mul_zero] at h1
      exact absurd hO.card_pos (not_lt.mpr h1)
    obtain ⟨d, hd⟩ := h2
    exact ⟨d, (mem_sel.mp hd).1, (mem_sel.mp hd).2 p (Finset.mem_singleton_self p)⟩
  obtain ⟨d, hd, h₁⟩ := key fun _ ↦ True
  obtain ⟨d', hd', h₂⟩ := key fun _ ↦ False
  exact h₂.mp ((hp d hd d' hd').mp (h₁.mpr trivial))

/-- The norm may be decreased. -/
theorem Creature.mono {n' : ℕ} (h : Creature P N r j C n O) (hC : 0 < C) (hn : n' ≤ n) :
    Creature P N r j C n' O where
  sub := h.sub
  ne := h.ne
  le := hn.trans h.le
  rich := h.rich
  card := h.card.trans (Nat.mul_le_mul_right _ (by omega))
  dense := fun d hd ↦ (h.dense d hd).trans
    (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right hC (by omega)))

/-- The set of all labels is a creature. -/
theorem Uniform.creature (h : Uniform P N M j r) (hN : 0 < N) (hM : j + 1 ≤ M) (hC : 0 < C)
    (hn : n ≤ j) : Creature P N r j C n (Finset.range N) := by
  have key (s : Finset ℕ) (hs : s ⊆ Finset.range P) (hc : s.card ≤ M) (σ : ℕ → Prop) :
      N ≤ 2 * 2 ^ s.card * (sel r s σ (Finset.range N)).card := by
    have h1 := h.lower s hs hc σ
    have h2 : 2 ≤ 2 ^ (j + 6) := Nat.le_self_pow (by omega) 2
    rw [mul_assoc]
    generalize 2 ^ s.card * (sel r s σ (Finset.range N)).card = x at *
    generalize 2 ^ (j + 6) = e at *
    by_contra hlt
    have : e * (2 * x + 1) ≤ e * N := Nat.mul_le_mul_left e (by omega)
    nlinarith
  have hf : fixed P r (Finset.range N) = ∅ := by
    refine Finset.eq_empty_of_forall_notMem fun p hp ↦ ?_
    obtain ⟨hpP, hp⟩ := mem_fixed.mp hp
    have h1 (σ : ℕ → Prop) : ∃ d ∈ Finset.range N, r d p ↔ σ p := by
      have h1 := key {p} (by simpa using hpP) (by simp; omega) σ
      have h2 : (sel r {p} σ (Finset.range N)).Nonempty := by
        rw [← Finset.card_pos]
        by_contra h0
        rw [Nat.eq_zero_of_not_pos h0, mul_zero] at h1
        omega
      obtain ⟨d, hd⟩ := h2
      exact ⟨d, (mem_sel.mp hd).1, (mem_sel.mp hd).2 p (Finset.mem_singleton_self p)⟩
    obtain ⟨d, hd, h₁⟩ := h1 fun _ ↦ True
    obtain ⟨d', hd', h₂⟩ := h1 fun _ ↦ False
    exact h₂.mp ((hp d hd d' hd').mp (h₁.mpr trivial))
  refine ⟨subset_rfl, ⟨0, Finset.mem_range.mpr hN⟩, hn, fun s hs _ hc σ ↦ ?_, ?_, fun d _ ↦ ?_⟩
  · rw [Finset.card_range]
    exact key s hs (by omega) σ
  · rw [hf]
    exact Nat.zero_le _
  · rw [hf, sel_empty]
    exact Nat.le_mul_of_pos_left _ (Nat.pow_pos hC)

/-- Powers of two are bounded by powers of the factor in the density increment. -/
private theorem two_pow_le (j X : ℕ) :
    (2 : ℝ) ^ X ≤ (1 + 1 / 2 ^ (j + 3)) ^ (2 ^ (j + 3) * X) := by
  rw [pow_mul]
  refine pow_le_pow_left₀ (by norm_num) ?_ X
  have h := one_add_mul_le_pow (a := (1 : ℝ) / 2 ^ (j + 3))
    (by have : (0 : ℝ) ≤ 1 / 2 ^ (j + 3) := by positivity
        linarith) (2 ^ (j + 3))
  refine le_trans (le_of_eq ?_) h
  push_cast
  field_simp
  norm_num

/-- **Thinning a creature.** One unit of the norm pays for prescribing the behaviour at `j / 2`
points, for passing to a subset of relative measure at least `1 / (16 * C)`, and for passing to an
evenly rich subset. -/
theorem Creature.thin (h : Creature P N r j C (n + 1) O) (hU : Uniform P N M j r) (hC : Fit j C)
    (hM : j * C ≤ M) (hs : s ⊆ Finset.range P) (hsj : 2 * s.card ≤ j)
    (hσ : ∀ d ∈ O, ∀ p ∈ s ∩ fixed P r O, r d p ↔ σ p) (hO' : O' ⊆ sel r s σ O)
    (hc : (sel r s σ O).card ≤ 16 * C * O'.card) :
    ∃ O₁ ⊆ O', Creature P N r j C n O₁ := by
  classical
  obtain ⟨L, hL, hCj⟩ := hC.exists_log
  have h48 := hC.large
  have hnj := h.le
  obtain ⟨d₀, hd₀⟩ := h.ne
  obtain ⟨ρ, hρ⟩ : ∃ ρ, j - (n + 1) = ρ := ⟨_, rfl⟩
  have hρ' : j - n = ρ + 1 := by omega
  have hcard := h.card
  have hdense := h.dense d₀ hd₀
  have hrich := h.rich
  rw [hρ] at hcard hdense
  have hEP : fixed P r (O : Set ℕ) ⊆ Finset.range P := fun p hp ↦
    Finset.mem_range.mpr (mem_fixed.mp hp).1
  have hEO : ∀ d ∈ O, ∀ p ∈ fixed P r (O : Set ℕ), r d p ↔ r d₀ p := fun d hd p hp ↦
    (mem_fixed.mp hp).2 d hd d₀ hd₀
  generalize fixed P r (O : Set ℕ) = E at *
  let t := s \ E
  let σ₁ (p : ℕ) : Prop := if p ∈ E then r d₀ p else σ p
  have h1 : ∀ p ∈ E, σ₁ p ↔ r d₀ p := fun p hp ↦ by simp only [σ₁, ite_eq_left hp]
  have ht : ∀ p ∈ t, σ₁ p ↔ σ p := fun p hp ↦ by
    simp only [σ₁, ite_eq_right (Finset.mem_sdiff.mp hp).2]
  have hsel : sel r (E ∪ t) σ₁ O = sel r s σ O := by
    refine Finset.ext fun d ↦ ?_
    rw [mem_sel, mem_sel]
    refine and_congr_right fun hd ↦ ⟨fun h' p hp ↦ ?_, fun h' p hp ↦ ?_⟩
    · by_cases hpE : p ∈ E
      · exact hσ d hd p (Finset.mem_inter.mpr ⟨hp, hpE⟩)
      · have hpt : p ∈ t := Finset.mem_sdiff.mpr ⟨hp, hpE⟩
        exact (h' p (Finset.mem_union_right _ hpt)).trans (ht p hpt)
    · by_cases hpE : p ∈ E
      · exact (hEO d hd p hpE).trans (h1 p hpE).symm
      · have hpt := (Finset.mem_union.mp hp).resolve_left hpE
        exact (h' p (Finset.mem_sdiff.mp hpt).1).trans (ht p hpt).symm
  have hsel' : sel r t σ₁ O = sel r s σ O := by
    rw [← hsel, ← sel_sel]
    congr 1
    exact (Finset.Subset.antisymm sel_subset fun d hd ↦
      mem_sel.mpr ⟨hd, fun p hp ↦ (hEO d hd p hp).trans (h1 p hp).symm⟩).symm
  have htP : t ⊆ Finset.range P := Finset.sdiff_subset.trans hs
  have htc : t.card ≤ s.card := Finset.card_le_card Finset.sdiff_subset
  have hut := Finset.card_union_le E t
  have hjC : ρ * C + C ≤ j * C := by
    rw [← Nat.succ_mul]
    exact Nat.mul_le_mul_right _ (by omega)
  -- the density after prescribing and passing to the subset
  have hup := hU.card_union_le (σ := σ₁) hEP htP Finset.disjoint_sdiff (by omega)
  rw [sel_congr h1] at hup
  have hr := hrich t htP Finset.sdiff_disjoint (by omega) σ₁
  rw [hsel'] at hr
  have hD : (sel r (E ∪ t) σ₁ (Finset.range N)).card ≤ C ^ (2 * (ρ + 1)) * O'.card := by
    have hup' : 63 * (2 ^ t.card * (sel r (E ∪ t) σ₁ (Finset.range N)).card) ≤
        65 * (sel r E (r d₀) (Finset.range N)).card := by
      have he : (64 : ℝ) ≤ 2 ^ (j + 6) := by
        rw [pow_add]
        have : (1 : ℝ) ≤ 2 ^ j := one_le_pow₀ (by norm_num)
        linarith
      have hx : ((2 ^ t.card * (sel r (E ∪ t) σ₁ (Finset.range N)).card : ℕ) : ℝ) =
        2 ^ t.card * (sel r (E ∪ t) σ₁ (Finset.range N)).card := by push_cast; rfl
      rw [← hx] at hup
      generalize 2 ^ t.card * (sel r (E ∪ t) σ₁ (Finset.range N)).card = x at *
      generalize (sel r E (r d₀) (Finset.range N)).card = y at *
      generalize (2 : ℝ) ^ (j + 6) = e at *
      have : (63 : ℝ) * x ≤ 65 * y := by
        have hx0 : (0 : ℝ) ≤ x := Nat.cast_nonneg x
        have hy0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
        by_contra hlt
        have h2 := mul_lt_mul_of_pos_left (not_le.mp hlt) (by linarith : 0 < e + 1)
        have h3 := mul_le_mul_of_nonneg_left hup (by norm_num : (0 : ℝ) ≤ 65)
        nlinarith [mul_nonneg (by linarith : 0 ≤ e - 64) hx0]
      exact_mod_cast this
    have ht0 : 0 < 2 ^ t.card := Nat.two_pow_pos _
    generalize (sel r (E ∪ t) σ₁ (Finset.range N)).card = x at *
    generalize (sel r E (r d₀) (Finset.range N)).card = y at *
    generalize (sel r s σ O).card = z at *
    generalize 2 ^ t.card = a at *
    have h2 : 63 * x ≤ 130 * (C ^ (2 * ρ) * z) := by
      refine Nat.le_of_mul_le_mul_left ?_ ht0
      calc a * (63 * x) = 63 * (a * x) := by ring
        _ ≤ 65 * (C ^ (2 * ρ) * O.card) := hup'.trans (Nat.mul_le_mul_left _ hdense)
        _ ≤ 65 * (C ^ (2 * ρ) * (2 * a * z)) := by gcongr
        _ = _ := by ring
    have h3 : x ≤ 3 * (C ^ (2 * ρ) * z) := by omega
    calc x ≤ 3 * (C ^ (2 * ρ) * (16 * C * O'.card)) := h3.trans (by gcongr)
      _ = 48 * (C ^ (2 * ρ) * C * O'.card) := by ring
      _ ≤ C * (C ^ (2 * ρ) * C * O'.card) := Nat.mul_le_mul_right _ h48
      _ = _ := by ring
  have hO'0 : 0 < O'.card := by
    by_contra h0
    rw [Nat.eq_zero_of_not_pos h0, mul_zero, Nat.le_zero] at hc
    rw [hc, mul_zero, Nat.le_zero, Finset.card_eq_zero] at hr
    exact absurd (hr ▸ hd₀) (Finset.notMem_empty _)
  -- the density increment
  let m := 2 ^ (j + 3) * (2 * j * L)
  have hm : j * (m + 1) = j * m + j := by ring
  have hCj : 2 * j + j * m ≤ C := hCj
  obtain ⟨E₂, hE₂, σ₂, hE, hσ₂, hc₂, hne, hrich₂, hD₂⟩ := hU.exists_evenlyRich m (E ∪ t) O' σ₁
    (Finset.union_subset hEP htP)
    (hO'.trans (hsel ▸ sel_mono h.sub)) (by omega) (by
      have h1 : (C : ℝ) ^ (2 * (ρ + 1)) ≤ (1 + 1 / 2 ^ (j + 3)) ^ m := by
        refine le_trans ?_ (two_pow_le j (2 * j * L))
        rw [hL]
        push_cast
        rw [← pow_mul]
        refine pow_le_pow_right₀ (by norm_num) ?_
        calc L * (2 * (ρ + 1)) ≤ L * (2 * j) := Nat.mul_le_mul_left _ (by omega)
          _ = _ := by ring
      have h2 : (1 + 1 / 2 ^ (j + 3) : ℝ) ^ m < (1 + 1 / 2 ^ (j + 3)) ^ (m + 1) :=
        pow_lt_pow_right₀ (by have : (0 : ℝ) < 1 / 2 ^ (j + 3) := by positivity
                              linarith) (Nat.lt_succ_self m)
      have h3 : (0 : ℝ) < O'.card := by exact_mod_cast hO'0
      calc ((sel r (E ∪ t) σ₁ (Finset.range N)).card : ℝ) ≤ C ^ (2 * (ρ + 1)) * O'.card := by
            exact_mod_cast hD
        _ < _ := mul_lt_mul_of_pos_right (h1.trans_lt h2) h3)
  have hfix : fixed P r (sel r E₂ σ₂ O' : Set ℕ) = E₂ := by
    refine Finset.Subset.antisymm (hrich₂.fixed_subset (by omega) hne) fun p hp ↦
      mem_fixed.mpr ⟨Finset.mem_range.mp (hE₂ hp), fun d hd d' hd' ↦ ?_⟩
    exact ((mem_sel.mp hd).2 p hp).trans ((mem_sel.mp hd').2 p hp).symm
  refine ⟨_, sel_subset, sel_subset.trans (hO'.trans (sel_subset.trans h.sub)), hne, by omega,
    hfix.symm ▸ hrich₂, ?_, fun d hd ↦ ?_⟩
  · rw [hfix, hρ', Nat.succ_mul]
    omega
  · rw [hfix, sel_congr (mem_sel.mp hd).2, hρ']
    refine Nat.le_of_mul_le_mul_right (hD₂.trans ?_) hO'0
    refine (Nat.mul_le_mul_right _ hD).trans (le_of_eq ?_)
    ring

/-- Passing to a subset of relative measure at least `1 / (16 * C)`. -/
theorem Creature.subset (h : Creature P N r j C (n + 1) O) (hU : Uniform P N M j r)
    (hC : Fit j C) (hM : j * C ≤ M) (hO' : O' ⊆ O) (hc : O.card ≤ 16 * C * O'.card) :
    ∃ O₁ ⊆ O', Creature P N r j C n O₁ :=
  h.thin (s := ∅) (σ := fun _ ↦ True) hU hC hM (Finset.empty_subset _) (by simp) (by simp)
    (by rwa [sel_empty]) (by rwa [sel_empty])

/-- One subset serves for all norms. -/
theorem exists_thin (hU : Uniform P N M j r) (hC : Fit j C) (hM : j * C ≤ M)
    (hs : s ⊆ Finset.range P) (hsj : 2 * s.card ≤ j)
    (hσ : ∀ d ∈ O, ∀ p ∈ s ∩ fixed P r O, r d p ↔ σ p) (hO' : O' ⊆ sel r s σ O)
    (hne : O'.Nonempty) (hc : (sel r s σ O).card ≤ 16 * C * O'.card) :
    ∃ O₁ ⊆ O', O₁.Nonempty ∧ ∀ n, Creature P N r j C (n + 1) O → Creature P N r j C n O₁ := by
  classical
  by_cases h : ∃ n, Creature P N r j C (n + 1) O
  · obtain ⟨n, hn⟩ := h
    have hle {m : ℕ} (h : Creature P N r j C (m + 1) O) : m ≤ j := by have := h.le; omega
    have hg := Nat.findGreatest_spec (P := fun m ↦ Creature P N r j C (m + 1) O) (hle hn) hn
    obtain ⟨O₁, hO₁, h₁⟩ := hg.thin hU hC hM hs hsj hσ hO' hc
    exact ⟨O₁, hO₁, h₁.ne, fun m hm ↦ h₁.mono (by have := hC.large; omega)
      (Nat.le_findGreatest (hle hm) hm)⟩
  · exact ⟨O', subset_rfl, hne, fun n hn ↦ (h ⟨n, hn⟩).elim⟩

/-- **Colouring labels.** If a creature is covered by at most `C` sets, then one of them contains
a creature, with the norm decreased by one. -/
theorem Creature.colour (h : Creature P N r j C (n + 1) O) (hU : Uniform P N M j r)
    (hC : Fit j C) (hM : j * C ≤ M) (K : ℕ → Set ℕ) (hK : ∀ d ∈ O, ∃ i < C, d ∈ K i) :
    ∃ i < C, ∃ O₁ ⊆ O, (∀ d ∈ O₁, d ∈ K i) ∧ Creature P N r j C n O₁ := by
  classical
  obtain ⟨i, hi, hc⟩ : ∃ i < C, O.card ≤ C * (O.filter (· ∈ K i)).card := by
    by_contra hne
    push Not at hne
    have h1 : O.card ≤ ∑ i ∈ Finset.range C, (O.filter (· ∈ K i)).card := by
      refine le_trans (Finset.card_le_card fun d hd ↦ ?_) Finset.card_biUnion_le
      obtain ⟨i, hi, hd'⟩ := hK d hd
      exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr hi, Finset.mem_filter.mpr ⟨hd, hd'⟩⟩
    have hC0 : (Finset.range C).Nonempty := ⟨0, Finset.mem_range.mpr (by
      have := hC.large; omega)⟩
    have h2 := Finset.sum_lt_sum_of_nonempty hC0
      fun i hi ↦ hne i (Finset.mem_range.mp hi)
    rw [← Finset.mul_sum, Finset.sum_const, Finset.card_range, smul_eq_mul] at h2
    exact absurd (Nat.mul_le_mul_left C h1) (not_le.mpr h2)
  obtain ⟨O₁, hO₁, h₁⟩ := h.subset hU hC hM (Finset.filter_subset (· ∈ K i) O)
    (hc.trans (Nat.mul_le_mul_right _ (by omega)))
  exact ⟨i, hi, O₁, fun d hd ↦ (Finset.mem_filter.mp (hO₁ hd)).1,
    fun d hd ↦ (Finset.mem_filter.mp (hO₁ hd)).2, h₁⟩

/-- A creature has fewer fixed points than points, so it is not a single label. -/
theorem Creature.one_lt_card (h : Creature P N r j C n O) (hP : j * C < P) : 1 < O.card := by
  by_contra h1
  have hs := Finset.card_le_one.mp (not_lt.mp h1)
  have hf : fixed P r (O : Set ℕ) = Finset.range P := Finset.ext fun p ↦ by
    rw [mem_fixed, Finset.mem_range, and_iff_left_iff_imp]
    exact fun _ d hd d' hd' ↦ by rw [hs d hd d' hd']
  have hc := h.card
  rw [hf, Finset.card_range] at hc
  exact absurd (hc.trans (Nat.mul_le_mul_right _ (Nat.sub_le _ _))) (not_le.mpr hP)

/-- One label can be removed from a creature. -/
theorem Creature.remove (h : Creature P N r j C (n + 1) O) (hU : Uniform P N M j r)
    (hC : Fit j C) (hM : j * C ≤ M) (hP : j * C < P) (a : ℕ) :
    ∃ O₁ ⊆ O, a ∉ O₁ ∧ Creature P N r j C n O₁ := by
  have h1 := h.one_lt_card hP
  have h2 := Finset.pred_card_le_card_erase (a := a) (s := O)
  have h3 := hC.large
  obtain ⟨O₁, hO₁, h₁⟩ := h.subset hU hC hM (O.erase_subset a) (by
    have := Nat.mul_le_mul_right (O.erase a).card (show 2 ≤ 16 * C by omega)
    omega)
  exact ⟨O₁, hO₁.trans (O.erase_subset a), fun ha ↦ Finset.notMem_erase a O (hO₁ ha), h₁⟩

end TopologyByExample.Forcing.MeasuredQSet
