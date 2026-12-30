/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Reparametrizing an interval with a saturated end

Suppose a map from a compact space has a saturated level set at height one.
Changing the height scale can then make the height variation on every fibre
arbitrarily small. This replaces the subdivision into thin bands in the
tilting argument of J. E. West, *Sums of Hilbert cube factors*, Lemma 6.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.ConeSquare

variable {X Y : Type*} [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Y] [T2Space Y]
  {t : X → I} {p : X → Y}

private theorem high_fibre (ht : Continuous t) (hp : Continuous p)
    (hs : ∀ x y, p x = p y → t x = 1 → t y = 1)
    {f : I → ℝ} (hf : Continuous f) :
    ∃ a : I, a < 1 ∧ ∀ x y, p x = p y → a < t x → f 1 - 1 < f (t y) := by
  let S := {z : X × X | p z.1 = p z.2 ∧ f (t z.2) ≤ f 1 - 1}
  have hc : IsClosed S :=
    (isClosed_eq (hp.comp continuous_fst) (hp.comp continuous_snd)).inter
      (isClosed_le (hf.comp (ht.comp continuous_snd)) continuous_const)
  by_cases h : S.Nonempty
  · obtain ⟨z, hz, hm⟩ := hc.isCompact.exists_isMaxOn h (ht.comp continuous_fst).continuousOn
    refine ⟨t z.1, lt_of_le_of_ne (unitInterval.le_one _) ?_, fun x y hxy hx ↦ ?_⟩
    · intro he
      have hb := hz.2
      rw [hs _ _ hz.1 he] at hb
      exact (sub_lt_self _ zero_lt_one).not_ge hb
    · exact lt_of_not_ge fun hy ↦ hx.not_ge (hm (show (x, y) ∈ S from ⟨hxy, hy⟩))
  · exact ⟨0, zero_lt_one, fun x y hxy _ ↦ lt_of_not_ge fun hy ↦ h ⟨(x, y), hxy, hy⟩⟩

private theorem long_height (ht : Continuous t) (hp : Continuous p)
    (hs : ∀ x y, p x = p y → t x = 1 → t y = 1) (n : ℕ) :
    ∃ f : I → ℝ, Continuous f ∧ StrictMono f ∧ f 0 = 0 ∧ f 1 = n + 1 ∧
      ∀ x y, p x = p y → f (t x) - f (t y) < 2 := by
  induction n with
  | zero =>
    refine ⟨Subtype.val, continuous_subtypeVal, fun _ _ h ↦ h, rfl, ?_, fun x y _ ↦ ?_⟩
    · rw [Nat.cast_zero, zero_add]
      rfl
    · linarith only [unitInterval.le_one (t x), unitInterval.nonneg (t y)]
  | succ n ih =>
    obtain ⟨f, hf, hm, hz, ho, hd⟩ := ih
    obtain ⟨a, ha, h⟩ := high_fibre ht hp hs hf
    have ha' : 0 < 1 - (a : ℝ) := sub_pos.mpr ha
    let r := fun s : I ↦ max 0 (((s : ℝ) - a) / (1 - a))
    have hr : Monotone r := fun x y hle ↦ max_le_max le_rfl
      (div_le_div_of_nonneg_right (sub_le_sub_right (show (x : ℝ) ≤ (y : ℝ) from hle) _) ha'.le)
    have he (s : I) (hle : s ≤ a) : r s = 0 :=
      max_eq_left (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) ha'.le)
    have hu : r 1 = 1 := by
      change max 0 ((1 - (a : ℝ)) / (1 - a)) = _
      rw [div_self ha'.ne', max_eq_right zero_le_one]
    refine ⟨fun s ↦ f s + r s, hf.add (by unfold r; fun_prop), hm.add_monotone hr,
      by simp only [hz, he 0 (unitInterval.nonneg _), add_zero], ?_, fun x y hxy ↦ ?_⟩
    · simp only [ho, hu, Nat.cast_succ]
    have hy : 0 ≤ r (t y) := le_max_left _ _
    rcases le_or_gt (t x) a with hx | hx
    · simp only [he _ hx]
      linarith only [hd x y hxy, hy]
    · have htop : f (t x) + r (t x) ≤ f 1 + 1 :=
        add_le_add (hm.monotone (unitInterval.le_one _)) ((hr (unitInterval.le_one _)).trans_eq hu)
      linarith only [htop, hy, h x y hxy hx]

/-- A saturated top level lets us make the oscillation on every fibre
smaller than any prescribed positive number by changing the height scale. -/
theorem reparametrize_height (ht : Continuous t) (hp : Continuous p)
    (hs : ∀ x y, p x = p y → t x = 1 → t y = 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : I ≃ₜ I, g 0 = 0 ∧ ∀ x y, p x = p y → dist (g (t x)) (g (t y)) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / ε)
  obtain ⟨f, hf, hm, hz, ho, hd⟩ := long_height ht hp hs n
  have hn' : 0 < (n : ℝ) + 1 := add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) zero_lt_one
  have h : 2 < ε * ((n : ℝ) + 1) := by
    rw [mul_comm]
    exact ((div_lt_iff₀ hε).mp hn).trans (mul_lt_mul_of_pos_right (lt_add_one _) hε)
  let g : I → I := fun s ↦ ⟨f s / (n + 1),
    div_nonneg (hz ▸ hm.monotone (show (0 : I) ≤ s from unitInterval.nonneg _)) hn'.le,
    (div_le_one hn').mpr ((hm.monotone (unitInterval.le_one _)).trans_eq ho)⟩
  have hg : Continuous g := (hf.div_const _).subtype_mk _
  have hg₀ : g 0 = 0 := Subtype.ext ((congrArg (· / ((n : ℝ) + 1)) hz).trans (zero_div _))
  have hg₁ : g 1 = 1 := Subtype.ext ((congrArg (· / ((n : ℝ) + 1)) ho).trans (div_self hn'.ne'))
  have hg' : Bijective g := by
    refine ⟨(show StrictMono g from fun _ _ hlt ↦ hm.div_const hn' hlt).injective,
      fun s ↦ intermediate_value_univ 0 1 hg ?_⟩
    rw [hg₀, hg₁]
    exact ⟨unitInterval.nonneg _, unitInterval.le_one _⟩
  refine ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g hg') hg,
    hg₀, fun x y hxy ↦ ?_⟩
  change dist (g (t x)) (g (t y)) < _
  rw [Subtype.dist_eq, Real.dist_eq]
  change |f (t x) / (n + 1) - f (t y) / (n + 1)| < _
  rw [← sub_div, abs_div, abs_of_pos hn', div_lt_iff₀ hn']
  exact (abs_sub_lt_iff.mpr ⟨hd x y hxy, hd y x hxy.symm⟩).trans h

end TopologyByExample.ConeSquare
