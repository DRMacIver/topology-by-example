/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Unions
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Closing a condition under dense requests

When there is a dense request for every record, first meet all
requests from one countable condition. Repeat this operation along
a descending sequence. Its union contains no further records, so all
its requests have been met.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I p W w : ZFSet.{u}} {hI : I ∈ V}

private theorem run (hp : p ∈ (prep hI).P) (hW : W ∈ V) (hc : IsCountableIn V W)
    (hw : w ∈ W) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R)
    (hd : ∀ a ∈ W, ∀ x, (prep hI).Le x p → ∃ y, (prep hI).Le y x ∧ R a x y) :
    ∃ D ∈ V, IsCountableIn V D ∧ Systems hI D ∧ p ∈ D ∧
      ∀ x ∈ D, ∀ a ∈ W, ∃ y ∈ D, ∃ z ∈ D, (prep hI).Le y x ∧ R a y z := by
  let A := ZFSet.sep (fun x ↦ (prep hI).Le x p) (prep hI).P
  have hl := definable_le (prep hI)
  have hm := trans (prep hI).P_mem hp
  have ha : A ∈ V := sep_mem_of_definable (by zfdef [hl]) (prep hI).P_mem
  have hpa : p ∈ A := ZFSet.mem_sep.mpr ⟨hp, (prep hI).le_refl _ hp⟩
  obtain ⟨f, hf, hfun, r, v, hr, -, h₀, h₁, h₂⟩ := TreePoset.exists_run ha hpa hW hc hw
    (R := fun a x y ↦ (prep hI).Le y x ∧ R a x y) (by zfdef [hl, hR])
    fun a ha x hx ↦ by
      have hxp := (ZFSet.mem_sep.mp hx).2
      obtain ⟨y, hle, hy⟩ := hd a ha x hxp
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hle.mem_left, hle.trans hxp⟩, hle, hy⟩
  have hle {i j : ℕ} (hij : i ≤ j) : (prep hI).Le (r j) (r i) := by
    induction j, hij using Nat.le_induction with
    | base => exact (prep hI).le_refl _ (h₁ i).1.mem_right
    | succ j _ ih => exact (h₁ j).1.trans ih
  have hmem (n) : r n ∈ ran f := (hr _).mpr ⟨n, rfl⟩
  have h : Systems hI (ran f) := by
    refine ⟨fun a ha ↦ ?_, fun a ha b hb ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := (hr _).mp ha
      exact (h₁ i).1.mem_right
    obtain ⟨i, rfl⟩ := (hr _).mp ha
    obtain ⟨j, rfl⟩ := (hr _).mp hb
    exact ⟨_, hmem (max i j), hle (le_max_left _ _), hle (le_max_right _ _)⟩
  refine ⟨_, ran_mem hf, hasInjectionIn_ran_of_func omega_mem hf hfun, h,
    (hr _).mpr ⟨0, h₀.symm⟩, fun x hx a ha ↦ ?_⟩
  obtain ⟨i, rfl⟩ := (hr _).mp hx
  obtain ⟨j, hj, haj⟩ := h₂ a ha i
  exact ⟨_, hmem j, _, hmem (j + 1), hle hj.le, haj ▸ (h₁ j).2⟩

/-- A dense, persistent request for each record can be met simultaneously
for all records of the final condition. -/
theorem refine_all (hp : p ∈ (prep hI).P) {F : ZFSet.{u} → ZFSet.{u} → Prop}
    (hF : Definable2 V F) (hf : ∀ ⦃q r a⦄, (prep hI).Le r q → F q a → F r a)
    (hd : ∀ x, (prep hI).Le x p → ∀ a ∈ x, ∃ y, (prep hI).Le y x ∧ F y a) :
    ∃ q, (prep hI).Le q p ∧ ∀ a ∈ q, F q a := by
  have step (x) (hx : (prep hI).Le x p) : ∃ y, (prep hI).Le y x ∧ ∀ a ∈ x, F y a := by
    by_cases hn : ∃ a, a ∈ x
    · obtain ⟨a, ha⟩ := hn
      obtain ⟨hm, -, hc, -⟩ := mem_prep.mp hx.mem_left
      obtain ⟨D, hD, hcnt, H, h₀, h₁⟩ := run hx.mem_left hm hc ha
        (R := fun a _ y ↦ F y a) (by zfdef [hF])
        fun b hb z hz ↦ hd z (hz.trans hx) b (prep_sub hz hb)
      refine ⟨_, H.le hD hcnt h₀, fun b hb ↦ ?_⟩
      obtain ⟨_, -, z, hz, -, h⟩ := h₁ x h₀ b hb
      exact hf (H.le hD hcnt hz) h
    exact ⟨x, (prep hI).le_refl _ hx.mem_left, fun a ha ↦ (hn ⟨a, ha⟩).elim⟩
  obtain ⟨D, hD, hcnt, H, h₀, h₁⟩ := run hp omega_mem isCountableIn_omega (zfNat_mem_omega 0)
    (R := fun _ x y ↦ ∀ a ∈ x, F y a) (by zfdef [hF]) fun _ _ ↦ step
  refine ⟨_, H.le hD hcnt h₀, fun a ha ↦ ?_⟩
  obtain ⟨x, hx, ha⟩ := ZFSet.mem_sUnion.mp ha
  obtain ⟨_, -, z, hz, hle, h⟩ := h₁ x hx _ (zfNat_mem_omega 0)
  exact hf (H.le hD hcnt hz) (h a (prep_sub hle ha))

end TopologyByExample.Forcing.FreeBranches
