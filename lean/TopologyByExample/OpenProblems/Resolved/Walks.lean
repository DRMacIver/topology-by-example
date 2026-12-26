/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FoldLift
import Mathlib.Tactic

/-!
# Lifting maps through walks

A walk is a function on `[0, M]` which has slope `1` or `-1` between consecutive integers, starts
at `0`, ends at `N`, and is strictly between `0` and `N` at the other integers. Each walk which is
not the identity is the composition of a fold and of a shorter walk: fold at the two turns with the
least distance. Hence maps of a compact space in which subcontinua which meet are nested can be
lifted approximately through walks, relative to a subcontinuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Walks

open FoldLift

/-- A function with slopes `1` and `-1` from `0` to `N` which reaches these values only at the
ends. -/
structure Walk (M N : ℕ) (g : ℝ → ℝ) : Prop where
  /-- The walk starts at `0`. -/
  zero : g 0 = 0
  /-- The walk ends at `N`. -/
  last : g M = N
  /-- The slopes are `1` and `-1`. -/
  step : ∀ i < M, ∃ s : ℝ, (s = 1 ∨ s = -1) ∧
    ∀ t : ℝ, (i : ℝ) ≤ t → t ≤ i + 1 → g t = g i + s * (t - i)
  /-- The other values are between the ends. -/
  pos : ∀ i, 0 < i → i < M → 0 < g i ∧ g i < N

/-- The slope changes at the integer `i`. -/
def Turn (g : ℝ → ℝ) (i : ℕ) : Prop := g (i + 1) - g i ≠ g i - g (i - 1)

/-- The function has constant slope `s` between `i` and `j`. -/
def Straight (g : ℝ → ℝ) (i j : ℕ) (s : ℝ) : Prop :=
  ∀ t : ℝ, (i : ℝ) ≤ t → t ≤ j → g t = g i + s * (t - i)

variable {M N : ℕ} {g : ℝ → ℝ}

theorem Walk.exists_straight (h : Walk M N g) {i j : ℕ} (hij : i + 1 ≤ j) (hj : j ≤ M)
    (ht : ∀ k, i < k → k < j → ¬ Turn g k) :
    ∃ s : ℝ, (s = 1 ∨ s = -1) ∧ Straight g i j s := by
  induction j, hij using Nat.le_induction with
  | base =>
    obtain ⟨s, hs, h1⟩ := h.step i hj
    exact ⟨s, hs, fun t h2 h3 ↦ h1 t h2 (by exact_mod_cast h3)⟩
  | succ j hij ih =>
    obtain ⟨s, hs, h1⟩ := ih (by omega) fun k h2 h3 ↦ ht k h2 (by omega)
    obtain ⟨s', -, h2⟩ := h.step j (by omega)
    have hij' : (i : ℝ) + 1 ≤ j := by exact_mod_cast hij
    have h3 := not_not.1 (ht j (by omega) (by omega))
    have h4 := h1 j (by linarith) le_rfl
    rw [h2 (j + 1) (by linarith) le_rfl, h1 (j - 1) (by linarith) (by linarith), h4] at h3
    have hss : s' = s := by linarith
    refine ⟨s, hs, fun t h5 h6 ↦ ?_⟩
    rcases le_total t j with h7 | h7
    · exact h1 t h5 h7
    · rw [h2 t h7 (by exact_mod_cast h6), h4, hss]
      ring

theorem slope_ne {i j k : ℕ} {s s' : ℝ} (h : Straight g i j s) (h' : Straight g j k s')
    (hij : i < j) (hjk : j < k) (ht : Turn g j) : s' ≠ s := by
  rintro rfl
  have h1 : (i : ℝ) + 1 ≤ j := by exact_mod_cast hij
  have h2 : (j : ℝ) + 1 ≤ k := by exact_mod_cast hjk
  refine ht ?_
  rw [h' (j + 1) (by linarith) h2, h (j - 1) (by linarith) (by linarith),
    h j (by linarith) le_rfl]
  ring

theorem Walk.dist_le (h : Walk M N g) : ∀ n ≤ M, ∀ s t : ℝ, 0 ≤ s → s ≤ t → t ≤ n →
    |g s - g t| ≤ t - s := by
  intro n
  induction n with
  | zero =>
    intro _ s t h1 h2 h3
    have h4 : s = t := le_antisymm h2 (by simp at h3; linarith)
    simp [h4]
  | succ n ih =>
    intro hn s t h1 h2 h3
    obtain ⟨σ, hσ, h4⟩ := h.step n hn
    have key : ∀ u v : ℝ, n ≤ u → u ≤ v → v ≤ n + 1 → |g u - g v| ≤ v - u := by
      intro u v hu huv hv
      rw [h4 u hu (by linarith), h4 v (by linarith) hv, abs_le]
      rcases hσ with rfl | rfl <;> constructor <;> linarith
    push_cast at h3
    rcases le_total t n with h5 | h5
    · exact ih (by omega) s t h1 h2 h5
    · rcases le_total s n with h6 | h6
      · have h7 := ih (by omega) s n h1 h6 le_rfl
        have h8 := key n t le_rfl h5 h3
        have h9 := abs_sub_le (g s) (g n) (g t)
        linarith
      · exact key s t h6 h2 h3

theorem Walk.abs_le (h : Walk M N g) {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) M) (ht : t ∈ Icc (0 : ℝ) M) :
    |g s - g t| ≤ |s - t| := by
  rcases le_total s t with h1 | h1
  · rw [abs_sub_comm s t, abs_of_nonneg (sub_nonneg.2 h1)]
    exact h.dist_le M le_rfl s t hs.1 h1 ht.2
  · rw [abs_sub_comm (g s), abs_of_nonneg (sub_nonneg.2 h1)]
    exact h.dist_le M le_rfl t s ht.1 h1 hs.2

/-- A walk without turns is the identity. -/
theorem Walk.eq_id (h : Walk M N g) (hN : 0 < N) (ht : ∀ i, 0 < i → i < M → ¬ Turn g i) :
    M = N ∧ ∀ t ∈ Icc (0 : ℝ) M, g t = t := by
  have hM : 0 < M := by
    by_contra! h0
    obtain rfl : M = 0 := by omega
    have h1 := h.last
    rw [Nat.cast_zero, h.zero] at h1
    exact hN.ne (by exact_mod_cast h1)
  obtain ⟨s, hs, h1⟩ := h.exists_straight (i := 0) (j := M) hM le_rfl ht
  have h2 := h1 M (by simp) le_rfl
  rw [Nat.cast_zero, h.zero, h.last, zero_add, sub_zero] at h2
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  obtain rfl : s = 1 := by
    rcases hs with hs | rfl
    · exact hs
    · linarith
  refine ⟨by exact_mod_cast (by linarith : (M : ℝ) = N), fun t ht ↦ ?_⟩
  have := h1 t (by simpa using ht.1) ht.2
  rwa [Nat.cast_zero, h.zero, zero_add, sub_zero, one_mul] at this

/-- The position of a fold in a walk. -/
theorem Walk.exists_fold (h : Walk M N g) (hN : 0 < N) (ht : ∃ i, 0 < i ∧ i < M ∧ Turn g i) :
    ∃ (p l : ℕ) (s : ℝ), 0 < l ∧ l < p ∧ p + 2 * l < M ∧ Straight g (p - l) p (-s) ∧
      Straight g p (p + l) s ∧ Straight g (p + l) (p + 2 * l) (-s) := by
  classical
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  let T : ℕ → Prop := fun i ↦ 0 < i ∧ i < M ∧ Turn g i
  have hex : ∃ l, 0 < l ∧ ∃ p, T p ∧ T (p + l) := by
    let p := Nat.find ht
    have hp : T p := Nat.find_spec ht
    have hp' : ∀ k, 0 < k → k < p → ¬ Turn g k := fun k hk hkp hkT ↦
      Nat.find_min ht hkp ⟨hk, hkp.trans hp.2.1, hkT⟩
    obtain ⟨s, hs, h1⟩ := h.exists_straight (i := 0) hp.1 hp.2.1.le hp'
    by_contra hno
    have hno' : ∀ k, p < k → k < M → ¬ Turn g k := fun k hk hkM hkT ↦
      hno ⟨k - p, by omega, p, hp, by rw [Nat.add_sub_cancel' hk.le]; exact ⟨by omega, hkM, hkT⟩⟩
    obtain ⟨s', hs', h2⟩ := h.exists_straight (i := p) hp.2.1 le_rfl hno'
    refine slope_ne h1 h2 hp.1 hp.2.1 hp.2.2 ?_
    have h3 := h1 p (by simp) le_rfl
    have h4 := h2 M (by exact_mod_cast hp.2.1.le) le_rfl
    have hpos := h.pos p hp.1 hp.2.1
    rw [Nat.cast_zero, h.zero] at h3
    rw [h.last] at h4
    have h5 : (0 : ℝ) < p := by exact_mod_cast hp.1
    have h6 : (p : ℝ) < M := by exact_mod_cast hp.2.1
    rcases hs with rfl | rfl <;> rcases hs' with rfl | rfl
    · rfl
    · linarith [hpos.2]
    · linarith [hpos.1]
    · rfl
  let l := Nat.find hex
  obtain ⟨hl, p, hp, hq⟩ : 0 < l ∧ ∃ p, T p ∧ T (p + l) := Nat.find_spec hex
  have hmin : ∀ a b, a < b → b < a + l → T a → ¬ T b := fun a b h1 h2 ha hb ↦
    Nat.find_min hex (m := b - a) (show b - a < l by omega)
      ⟨by omega, a, ha, by rw [Nat.add_sub_cancel' h1.le]; exact hb⟩
  obtain ⟨s, hs, h2⟩ := h.exists_straight (i := p) (j := p + l) (by omega) hq.2.1.le
    fun k h3 h4 h5 ↦ hmin p k h3 h4 hp ⟨by omega, h4.trans hq.2.1, h5⟩
  have h2q := h2 ((p + l : ℕ) : ℝ) (by push_cast; linarith [(l.cast_nonneg : (0 : ℝ) ≤ l)]) le_rfl
  have hpos := h.pos p hp.1 hp.2.1
  have hposq := h.pos _ hq.1 hq.2.1
  have hlp : l < p := by
    by_contra! hpl
    obtain ⟨s', hs', h1⟩ := h.exists_straight (i := 0) hp.1 hp.2.1.le
      fun k h3 h4 h5 ↦ hmin k p h4 (by omega) ⟨h3, h4.trans hp.2.1, h5⟩ hp
    have h3 := slope_ne h1 h2 hp.1 (by omega) hp.2.2
    have h4 := h1 p (by simp) le_rfl
    rw [Nat.cast_zero, h.zero] at h4
    have h5 : (0 : ℝ) < p := by exact_mod_cast hp.1
    have h6 : (p : ℝ) ≤ l := by exact_mod_cast hpl
    have h7 := h2 ((2 * p : ℕ) : ℝ) (by push_cast; linarith) (by push_cast; linarith)
    have h8 := h.pos (2 * p) (by omega) (by have := hq.2.1; omega)
    push_cast at h7 h8
    rcases hs with rfl | rfl <;> rcases hs' with rfl | rfl
    · exact h3 rfl
    · linarith [hpos.1]
    · linarith [h8.1]
    · exact h3 rfl
  have hqM : p + l + l < M := by
    by_contra! hqM
    obtain ⟨s', hs', h1⟩ := h.exists_straight (i := p + l) hq.2.1 le_rfl
      fun k h3 h4 h5 ↦ hmin (p + l) k h3 (by omega) hq ⟨by omega, h4, h5⟩
    have h3 := slope_ne h2 h1 (by omega) hq.2.1 hq.2.2
    have h4 := h1 M (by exact_mod_cast hq.2.1.le) le_rfl
    rw [h.last] at h4
    have hqM' : (M : ℝ) ≤ p + l + l := by exact_mod_cast hqM
    have hqM2 : ((p + l : ℕ) : ℝ) < M := by exact_mod_cast hq.2.1
    have hr : ((2 * (p + l) - M : ℕ) : ℝ) = 2 * (p + l) - M := by
      rw [Nat.cast_sub (by have := hq.2.1; omega)]
      push_cast
      ring
    have h7 := h2 ((2 * (p + l) - M : ℕ) : ℝ) (by rw [hr]; linarith) (by
      push_cast at hqM2
      rw [hr]
      push_cast
      linarith)
    have h8 := h.pos (2 * (p + l) - M) (by omega) (by have := hq.2.1; omega)
    rw [hr] at h7 h8
    push_cast at h4 h7 h8 h2q hposq hqM2
    rcases hs with rfl | rfl <;> rcases hs' with rfl | rfl
    · exact h3 rfl
    · linarith [hposq.2]
    · linarith [h8.2]
    · exact h3 rfl
  obtain ⟨s₁, hs₁, h1⟩ := h.exists_straight (i := p - l) (j := p) (by omega) hp.2.1.le
    fun k h3 h4 h5 ↦ hmin k p h4 (by omega) ⟨by omega, h4.trans hp.2.1, h5⟩ hp
  obtain ⟨s₂, hs₂, h3⟩ := h.exists_straight (i := p + l) (j := p + 2 * l) (by omega) (by omega)
    fun k h3 h4 h5 ↦ hmin (p + l) k h3 (by omega) hq ⟨by omega, by omega, h5⟩
  have h4 := slope_ne h1 h2 (by omega) (by omega) hp.2.2
  have h5 := slope_ne h2 h3 (by omega) (by omega) hq.2.2
  have key : ∀ a b : ℝ, (a = 1 ∨ a = -1) → (b = 1 ∨ b = -1) → a ≠ b → a = -b := by
    rintro a b (rfl | rfl) (rfl | rfl) hab
    · exact (hab rfl).elim
    · norm_num
    · norm_num
    · exact (hab rfl).elim
  refine ⟨p, l, s, hl, hlp, by omega, ?_, h2, ?_⟩
  · rw [← key s₁ s hs₁ hs h4.symm]
    exact h1
  · rw [← key s₂ s hs₂ hs h5]
    exact h3

/-- A walk with a turn is the composition of a fold and a shorter walk. -/
theorem Walk.exists_factor (h : Walk M N g) (hN : 0 < N) (ht : ∃ i, 0 < i ∧ i < M ∧ Turn g i) :
    ∃ (p l M' : ℕ) (g₁ : ℝ → ℝ), 0 < l ∧ l < p ∧ p < M' ∧ M = M' + 2 * l ∧ Walk M' N g₁ ∧
      ∀ t ∈ Icc (0 : ℝ) M, g₁ (fold p (p + l) t) = g t := by
  classical
  obtain ⟨p, l, s, hl, hlp, hM, h1, h2, h3⟩ := h.exists_fold hN ht
  obtain ⟨M', rfl⟩ : ∃ M', M = M' + 2 * l := ⟨M - 2 * l, by omega⟩
  have hl' : (0 : ℝ) < l := by exact_mod_cast hl
  have hc : ((p - l : ℕ) : ℝ) = p - l := Nat.cast_sub hlp.le
  have e1 := h1 p (by rw [hc]; linarith) le_rfl
  have e2 := h2 ((p + l : ℕ) : ℝ) (by push_cast; linarith) le_rfl
  have e3 := h3 ((p + 2 * l : ℕ) : ℝ) (by push_cast; linarith) le_rfl
  rw [hc] at e1
  push_cast at e2 e3
  have hpp : g (p + 2 * l) = g p := by
    rw [e3, e2]
    ring
  let g₁ : ℝ → ℝ := fun t ↦ if t ≤ p then g t else g (t + 2 * l)
  have hlow : ∀ t : ℝ, t ≤ p → g₁ t = g t := fun t ht ↦ ite_eq_left ht
  have hhigh : ∀ t : ℝ, p ≤ t → g₁ t = g (t + 2 * l) := fun t ht ↦ by
    rcases ht.eq_or_lt with rfl | ht
    · rw [hlow _ le_rfl, hpp]
    · exact ite_eq_right ht.not_ge
  refine ⟨p, l, M', g₁, hl, hlp, by omega, rfl, ⟨?_, ?_, fun i hi ↦ ?_, fun i hi hiM ↦ ?_⟩,
    fun t ht ↦ ?_⟩
  · rw [hlow 0 p.cast_nonneg, h.zero]
  · have hpM : (p : ℝ) ≤ M' := by exact_mod_cast (by omega : p ≤ M')
    rw [hhigh _ hpM, ← h.last]
    push_cast
    rfl
  · rcases Nat.lt_or_ge i p with hip | hip
    · have hip' : (i : ℝ) + 1 ≤ p := by exact_mod_cast hip
      obtain ⟨σ, hσ, h4⟩ := h.step i (by omega)
      exact ⟨σ, hσ, fun t h5 h6 ↦ by
        rw [hlow t (by linarith), hlow i (by linarith), h4 t h5 h6]⟩
    · have hip' : (p : ℝ) ≤ i := by exact_mod_cast hip
      obtain ⟨σ, hσ, h4⟩ := h.step (i + 2 * l) (by omega)
      push_cast at h4
      refine ⟨σ, hσ, fun t h5 h6 ↦ ?_⟩
      rw [hhigh t (by linarith), hhigh i hip', h4 _ (by linarith) (by linarith)]
      ring
  · rcases Nat.lt_or_ge i p with hip | hip
    · rw [hlow i (by exact_mod_cast hip.le)]
      exact h.pos i hi (by omega)
    · rw [hhigh i (by exact_mod_cast hip)]
      have := h.pos (i + 2 * l) (by omega) (by omega)
      push_cast at this
      exact this
  · rcases fold_cases (p := p) (q := p + l) (by linarith) t with ⟨h4, h5⟩ | ⟨h4, h6, h5⟩ | ⟨h4, h5⟩
    · rw [h5, hlow t h4]
    · rw [h5, hlow _ (by linarith), h1 _ (by rw [hc]; linarith) (by linarith),
        h2 t h4 (by push_cast; linarith), hc, e1]
      ring
    · rw [h5]
      rcases le_total (t - 2 * (p + l - p)) p with h6 | h6
      · rw [hlow _ h6, h1 _ (by rw [hc]; linarith) h6,
          h3 t (by push_cast; linarith) (by push_cast; linarith), hc]
        push_cast
        rw [e2, e1]
        ring
      · rw [hhigh _ h6]
        congr 1
        ring

/-- Maps can be lifted approximately through walks, relative to a subcontinuum. -/
theorem exists_lift {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hNest : HasNestedSubcontinua X) {C : Set X} (hC : IsClosed C) (hCc : IsPreconnected C) {x₀ : X}
    (hx₀ : x₀ ∈ C) (hN : 0 < N) : ∀ (M : ℕ) (g : ℝ → ℝ), Walk M N g → ∀ ε : ℝ, 0 < ε →
      ∀ f π : X → ℝ, Continuous f → (∀ x, f x ∈ Icc (0 : ℝ) N) → ContinuousOn π C →
      (∀ x ∈ C, π x ∈ Icc (0 : ℝ) M) → (∀ x ∈ C, g (π x) = f x) → π x₀ = 0 →
      ∃ h : X → ℝ, Continuous h ∧ (∀ x, h x ∈ Icc (0 : ℝ) M) ∧ (∀ x ∈ C, h x = π x) ∧
        ∀ x, |g (h x) - f x| ≤ ε := by
  intro M
  induction M using Nat.strong_induction_on with
  | ind M ih =>
    intro g hg ε hε f π hf hfN hπ hπM hgπ hπ₀
    by_cases ht : ∃ i, 0 < i ∧ i < M ∧ Turn g i
    · obtain ⟨p, l, M', g₁, hl, hlp, hpM, rfl, hg₁, hfac⟩ := hg.exists_factor hN ht
      have hl' : (0 : ℝ) < l := by exact_mod_cast hl
      have hlp' : (l : ℝ) < p := by exact_mod_cast hlp
      have hpM' : (p : ℝ) < M' := by exact_mod_cast hpM
      have hcast : ((M' + 2 * l : ℕ) : ℝ) = M' + 2 * ((p + l : ℝ) - p) := by
        push_cast
        ring
      have hrange : ∀ t ∈ Icc (0 : ℝ) (M' + 2 * l : ℕ), fold p (p + l) t ∈ Icc (0 : ℝ) M' := by
        intro t ht
        rw [hcast] at ht
        rcases fold_cases (p := p) (q := p + l) (by linarith) t with
          ⟨h4, h5⟩ | ⟨h4, h6, h5⟩ | ⟨h4, h5⟩ <;> rw [h5] <;> constructor <;> linarith [ht.1, ht.2]
      obtain ⟨h₁, hh₁, hh₁M, hh₁C, hh₁f⟩ := ih M' (by omega) g₁ hg₁ (ε / 2) (half_pos hε) f
        (fun x ↦ fold p (p + l) (π x)) hf hfN ((continuous_fold _ _).comp_continuousOn hπ)
        (fun x hx ↦ hrange _ (hπM x hx)) (fun x hx ↦ (hfac _ (hπM x hx)).trans (hgπ x hx))
        (by rw [hπ₀, fold_low (by linarith) (by linarith)])
      obtain ⟨h, hh, hhM, hhC, hhf⟩ := FoldLift.exists_lift hNest hC hCc (p := p) (q := p + l)
        (N := M') (by linarith) (by linarith) hpM' (half_pos hε) hh₁ hh₁M hπ
        (fun x hx ↦ hcast ▸ hπM x hx) (fun x hx ↦ (hh₁C x hx).symm) hx₀
        (by rw [hh₁C _ hx₀, hπ₀, fold_low (by linarith) (by linarith)])
      rw [← hcast] at hhM
      refine ⟨h, hh, hhM, hhC, fun x ↦ ?_⟩
      rw [← hfac _ (hhM x)]
      have h1 := hg₁.abs_le (hrange _ (hhM x)) (hh₁M x)
      have h2 := abs_sub_le (g₁ (fold p (p + l) (h x))) (g₁ (h₁ x)) (f x)
      linarith [hhf x, hh₁f x]
    · push Not at ht
      obtain ⟨rfl, hid⟩ := hg.eq_id hN fun i h1 h2 h3 ↦ ht i h1 h2 h3
      refine ⟨f, hf, hfN, fun x hx ↦ ?_, fun x ↦ ?_⟩
      · rw [← hgπ x hx, hid _ (hπM x hx)]
      · rw [hid _ (hfN x), sub_self, abs_zero]
        exact hε.le

end TopologyByExample.OpenProblems.Resolved.Walks
