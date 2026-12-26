/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
import Mathlib.Dynamics.PeriodicPts.Lemmas
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# Perfect commutator subgroups and cyclic frames in five points

If a group has an abelian normal subgroup with perfect quotient then its commutator subgroup is
perfect.

A frame is a periodic map from the integers to five points which is injective modulo its
period, and whose period is at least three. Every nontrivial even permutation rotates some
frame, and every frame is reflected by an even permutation.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Equiv
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.FlatGrid

/-- The commutator subgroup of an extension of a perfect group by an abelian group is
perfect. -/
theorem perfect_commutator {G H : Type} [Group G] [Group H] (f : G →* H)
    (hf : Function.Surjective f) (hH : commutator H = ⊤)
    (hK : ∀ a ∈ f.ker, ∀ b ∈ f.ker, a * b = b * a) : commutator (commutator G) = ⊤ := by
  let D := commutator G
  let D' : Subgroup G := ⁅D, D⁆
  have split (x : G) : ∃ d ∈ D, ∃ k ∈ f.ker, x = d * k := by
    have h1 : f x ∈ D.map f := by
      have : D.map f = ⊤ := by
        change Subgroup.map f ⁅(⊤ : Subgroup G), (⊤ : Subgroup G)⁆ = ⊤
        rw [Subgroup.map_commutator, Subgroup.map_top_of_surjective f hf]
        exact hH
      rw [this]
      exact Subgroup.mem_top _
    obtain ⟨d, hd, he⟩ := h1
    refine ⟨d, hd, d⁻¹ * x, ?_, by group⟩
    rw [MonoidHom.mem_ker, map_mul, map_inv, he, inv_mul_cancel]
  have step (S : Subgroup G) [S.Normal] (R : Set G) (hR : ∀ a ∈ R, ∀ b ∈ R, ⁅a, b⁆ ∈ S)
      (h : ∀ x, ∃ r ∈ R, (QuotientGroup.mk' S) x = QuotientGroup.mk' S r) : D ≤ S := by
    refine Subgroup.commutator_le.mpr fun x _ y _ ↦ ?_
    obtain ⟨a, ha, hx⟩ := h x
    obtain ⟨b, hb, hy⟩ := h y
    rw [← QuotientGroup.eq_one_iff]
    change QuotientGroup.mk' S ⁅x, y⁆ = 1
    rw [map_commutatorElement, hx, hy, ← map_commutatorElement]
    exact (QuotientGroup.eq_one_iff _).mpr (hR a ha b hb)
  have h1 : D ≤ D' ⊔ f.ker := by
    refine step _ D (fun a ha b hb ↦ (le_sup_left : D' ≤ _)
      (Subgroup.commutator_mem_commutator ha hb)) fun x ↦ ?_
    obtain ⟨d, hd, k, hk, rfl⟩ := split x
    refine ⟨d, hd, ?_⟩
    rw [map_mul, show QuotientGroup.mk' (D' ⊔ f.ker) k = 1 from
      (QuotientGroup.eq_one_iff _).mpr ((le_sup_right : f.ker ≤ _) hk), mul_one]
  have h2 : D ≤ D' := by
    refine step _ f.ker (fun a ha b hb ↦ ?_) fun x ↦ ?_
    · rw [commutatorElement_def, hK a ha b hb]
      simp
    · obtain ⟨d, hd, k, hk, rfl⟩ := split x
      obtain ⟨e, he, l, hl, rfl⟩ := Subgroup.mem_sup_of_normal_left.mp (h1 hd)
      refine ⟨l * k, mul_mem hl hk, ?_⟩
      rw [mul_assoc, map_mul, show QuotientGroup.mk' D' e = 1 from
        (QuotientGroup.eq_one_iff _).mpr he, one_mul]
  apply Subgroup.map_injective D.subtype_injective
  have h3 : (commutator D).map D.subtype = D' := by
    change Subgroup.map D.subtype ⁅(⊤ : Subgroup D), (⊤ : Subgroup D)⁆ = ⁅D, D⁆
    rw [Subgroup.map_commutator, ← MonoidHom.range_eq_map, D.range_subtype]
  rw [h3, ← MonoidHom.range_eq_map, D.range_subtype]
  exact le_antisymm (Subgroup.commutator_le_right _ _) h2

/-- A periodic map which is injective modulo a period of length at least three. -/
@[expose] def IsPeriod (p : ℤ → Fin 5) (m : ℕ) : Prop :=
  3 ≤ m ∧ ∀ a b : ℤ, p a = p b ↔ (m : ℤ) ∣ a - b

theorem IsPeriod.le {p : ℤ → Fin 5} {m : ℕ} (h : IsPeriod p m) : m ≤ 5 := by
  have hi : Function.Injective fun i : Fin m ↦ p i := by
    intro i j hij
    have h1 := (h.2 _ _).mp hij
    have h2 := Int.eq_zero_of_abs_lt_dvd h1 (by rw [abs_lt]; omega)
    exact Fin.ext (by omega)
  simpa using Fintype.card_le_of_injective _ hi

/-- A nontrivial even permutation rotates a frame by a proper amount. -/
theorem exists_rotated (g : Perm (Fin 5)) (hg : Perm.sign g = 1) (h1 : g ≠ 1) :
    ∃ (p : ℤ → Fin 5) (m : ℕ) (t : ℤ), IsPeriod p m ∧ ¬(m : ℤ) ∣ t ∧ ∀ n, g (p n) = p (n + t) := by
  by_cases h : ∀ x, g (g x) = x
  · have key : ∀ g : Perm (Fin 5), Perm.sign g = 1 → g ≠ 1 → (∀ x, g (g x) = x) →
        ∃ x y, x ≠ y ∧ x ≠ g x ∧ x ≠ g y ∧ y ≠ g x ∧ y ≠ g y ∧ g x ≠ g y := by decide +kernel
    obtain ⟨x, y, a, b, c, d, e, f⟩ := key g hg h1 h
    let q : ZMod 4 → Fin 5 := ![x, y, g x, g y]
    have hq : Function.Injective q := by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | rfl | exact absurd hij (by assumption) |
        exact absurd hij.symm (by assumption)
    refine ⟨fun n ↦ q n, 4, 2, ⟨by norm_num, fun a b ↦ ?_⟩, by norm_num, fun n ↦ ?_⟩
    · rw [hq.eq_iff, eq_comm, ZMod.intCast_eq_intCast_iff_dvd_sub]
    · have hr : ∀ k : ZMod 4, g (q k) = q (k + 2) := by
        intro k
        fin_cases k
        · rfl
        · rfl
        · exact h x
        · exact h y
      have := hr n
      push_cast
      exact this
  · push Not at h
    obtain ⟨x, hx⟩ := h
    let m := Function.minimalPeriod (g • ·) x
    have hm (n : ℤ) : (g ^ n) x = x ↔ (m : ℤ) ∣ n :=
      MulAction.zpow_smul_eq_iff_minimalPeriod_dvd (a := g) (b := x)
    have m1 : ¬(m : ℤ) ∣ 1 := by
      rw [← hm]
      intro h'
      rw [zpow_one] at h'
      exact hx (by rw [h', h'])
    have m2 : ¬(m : ℤ) ∣ 2 := by
      rw [← hm]
      exact hx
    have m0 : m ≠ 0 := by
      intro h'
      have hp : 0 < Function.minimalPeriod (g • ·) x := by
        apply Function.minimalPeriod_pos_of_mem_periodicPts
        exact Function.Injective.mem_periodicPts (MulAction.injective g) x
      exact hp.ne' h'
    refine ⟨fun n ↦ (g ^ n) x, m, 1, ⟨?_, fun a b ↦ ?_⟩, m1, fun n ↦ ?_⟩
    · by_contra hc
      have : m = 1 ∨ m = 2 := by omega
      rcases this with e | e
      · exact m1 (by rw [e]; norm_num)
      · exact m2 (by rw [e]; norm_num)
    · rw [← hm, sub_eq_neg_add, zpow_add, zpow_neg, Perm.mul_apply, Perm.inv_eq_iff_eq]
    · change g ((g ^ n) x) = (g ^ (n + 1)) x
      rw [add_comm, zpow_add, zpow_one, Perm.mul_apply]

theorem sign_two {a b c d : Fin 5} (h : a ≠ b) (h' : c ≠ d) :
    Perm.sign (swap a b * swap c d) = 1 := by
  rw [Perm.sign_mul, Perm.sign_swap h, Perm.sign_swap h']
  rfl

/-- Every frame is reflected by an even permutation. -/
theorem exists_reflected {p : ℤ → Fin 5} {m : ℕ} (h : IsPeriod p m) :
    ∃ g : Perm (Fin 5), Perm.sign g = 1 ∧ ∀ n, g (p n) = p (-n + 1) := by
  have hm := h.le
  have h3 := h.1
  have red (g : Perm (Fin 5)) (H : ∀ r : ℤ, 0 ≤ r → r < m → g (p r) = p (-r + 1)) (n : ℤ) :
      g (p n) = p (-n + 1) := by
    have hd : (m : ℤ) ∣ n - n % m := Int.dvd_self_sub_emod
    rw [(h.2 n (n % m)).mpr hd, H _ (Int.emod_nonneg _ (by omega))
      (Int.emod_lt_of_pos _ (by omega))]
    exact (h.2 _ _).mpr (by rw [show -(n % m) + 1 - (-n + 1) = n - n % m by ring]; exact hd)
  have ne (a b : ℤ) (H : ¬(m : ℤ) ∣ a - b) : p a ≠ p b := fun e ↦ H ((h.2 a b).mp e)
  have eq (a b : ℤ) (H : (m : ℤ) ∣ a - b) : p a = p b := (h.2 a b).mpr H
  interval_cases m
  · have key : ∀ a b c : Fin 5, ∃ u v, u ≠ v ∧ a ≠ u ∧ a ≠ v ∧ b ≠ u ∧ b ≠ v ∧ c ≠ u ∧ c ≠ v := by
      decide
    obtain ⟨u, v, huv, a, b, c, d, e, f⟩ := key (p 0) (p 1) (p 2)
    refine ⟨swap (p 0) (p 1) * swap u v, sign_two (ne _ _ (by norm_num)) huv,
      red _ fun r h0 h1 ↦ ?_⟩
    interval_cases r
    · rw [Perm.mul_apply, swap_apply_of_ne_of_ne a b, swap_apply_left]
      rfl
    · rw [Perm.mul_apply, swap_apply_of_ne_of_ne c d, swap_apply_right]
      rfl
    · rw [Perm.mul_apply, swap_apply_of_ne_of_ne e f,
        swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num))]
      exact eq _ _ (by norm_num)
  · refine ⟨swap (p 0) (p 1) * swap (p 2) (p 3),
      sign_two (ne _ _ (by norm_num)) (ne _ _ (by norm_num)), red _ fun r h0 h1 ↦ ?_⟩
    interval_cases r
    · rw [Perm.mul_apply, swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num)),
        swap_apply_left]
      rfl
    · rw [Perm.mul_apply, swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num)),
        swap_apply_right]
      rfl
    · rw [Perm.mul_apply, swap_apply_left,
        swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num))]
      exact eq _ _ (by norm_num)
    · rw [Perm.mul_apply, swap_apply_right,
        swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num))]
      exact eq _ _ (by norm_num)
  · refine ⟨swap (p 0) (p 1) * swap (p 2) (p 4),
      sign_two (ne _ _ (by norm_num)) (ne _ _ (by norm_num)), red _ fun r h0 h1 ↦ ?_⟩
    interval_cases r
    · rw [Perm.mul_apply, swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num)),
        swap_apply_left]
      rfl
    · rw [Perm.mul_apply, swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num)),
        swap_apply_right]
      rfl
    · rw [Perm.mul_apply, swap_apply_left,
        swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num))]
      exact eq _ _ (by norm_num)
    · rw [Perm.mul_apply, swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num)),
        swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num))]
      exact eq _ _ (by norm_num)
    · rw [Perm.mul_apply, swap_apply_right,
        swap_apply_of_ne_of_ne (ne _ _ (by norm_num)) (ne _ _ (by norm_num))]
      exact eq _ _ (by norm_num)

end TopologyByExample.OpenProblems.Resolved.FlatGrid
