/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Cuts
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Counting cuts when the current string is light

At level `i` the current string is light, so the active heavy strings all come from earlier
places. When counting the lists we can discard every entry from place `i` onwards. This gives
a single bound for all rates of reading. Only the starting level depends on the rate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PointKept

open MeasuredQSet PartitionTight CreatureQSet Filter

/-- The tests strictly before level `i`. This restriction is for counting lists only. -/
def prior (i : ℕ) (R : ℕ → List ℕ → Set Str) (j : ℕ) (u : List ℕ) : Set Str :=
  if j < i then R j u else ∅

variable {O : List ℕ → Finset ℕ} {R : ℕ → List ℕ → Set Str} {e w : ℕ → ℕ}
  {i j : ℕ} {σ : Str}

/-- Restriction discards precisely the heavy strings at or beyond the current place. -/
theorem heavy_prior_iff :
    Heavy O (prior i R) e i j σ ↔ j < i ∧ Heavy O R e i j σ := by
  by_cases hj : j < i
  · simp [Heavy, prior, hj]
  · refine ⟨fun h ↦ ?_, fun h ↦ (hj h.1).elim⟩
    obtain ⟨u, hu⟩ := h.exists_mem
    simp [prior, hj] at hu

/-- The current string does not contribute to the list. -/
theorem heavyList_prior_actives {y : ℕ → Str} {k : ℕ} (hy : ¬ Heavy O R e i i (y i)) :
    HeavyList O (prior i R) e i (actives O R e y k i) := by
  refine ⟨length_actives, fun j σ hj ↦ heavy_prior_iff.mpr ?_⟩
  obtain ⟨⟨-, hji, hh⟩, rfl⟩ := getElem?_actives.mp hj
  exact ⟨lt_of_le_of_ne hji (by rintro rfl; exact hy hh), hh⟩

/-- All earlier values of a narrow width fit in the same bound, irrespective of the rate. -/
theorem eventually_prior_le (hw : Narrow w) :
    ∀ᶠ i in atTop, ∀ j < i, w j ≤ upTo nodes i := by
  have h : Narrow fun j ↦ w j + 1 :=
    (hw.add (narrow_two_pow 0)).mono (.of_forall fun j ↦
      Nat.add_le_add_left Nat.one_le_two_pow _)
  have hp : ∀ᶠ i in atTop, ∏ j ∈ Finset.range i, (w j + 1) ≤ Num.C i := by
    refine Num.prod_le_of_tower (a := 0) ?_
    filter_upwards [h.eventually_pow_le 0] with j hj
    rw [pow_zero, pow_one] at hj
    exact hj.trans ((Nat.le_self_pow (by decide : 4 ≠ 0) _).trans_eq (Num.s'_pow j))
  filter_upwards [hp, eventually_ge_atTop 1] with i hi hi1 j hj
  refine (Nat.le_succ _).trans ((Finset.single_le_prod (f := fun j ↦ w j + 1)
    (fun _ _ ↦ Nat.succ_pos _) (Finset.mem_range.mpr hj)).trans (hi.trans ?_))
  refine (Nat.le_mul_of_pos_left _ hi1).trans ((mul_C_le_patt i).trans
    (le_trans ?_ (le_upTo (le_refl i))))
  rw [nodes, mul_assoc, mul_left_comm]
  exact Nat.le_mul_of_pos_right _
    (Nat.mul_pos (Finset.prod_pos fun j _ ↦ labels_pos j) (Nat.succ_pos _))

/-- With the tests truncated, it suffices to use a constant width. -/
theorem Reads.prior (h : Reads O R e w) (hw : ∀ j < i, w j ≤ upTo nodes i) :
    Reads O (PointKept.prior i R) e (fun _ ↦ upTo nodes i) := by
  refine ⟨h.ne, fun j σ ↦ ?_, fun j u ↦ ?_⟩
  · by_cases hj : j < i
    · simpa only [PointKept.prior, ite_eq_left hj] using h.stable j σ
    · simp [PointKept.prior, hj, Stable]
  · by_cases hj : j < i
    · rw [PointKept.prior, ite_eq_left hj]
      exact (h.card_le j u).trans (Nat.cast_le.mpr (hw j hj))
    · simp [PointKept.prior, hj]

/-- The count for the earlier tests bounds the fixed points of cuts chosen by *any* rule
`D`, in particular the rule which uses the original tests. -/
theorem eventually_encard_fixedAt_prior_le {B : ℕ → ℕ → Finset ℕ → Prop}
    {Os : ℕ → List ℕ → Finset ℕ} {Rs : ℕ → ℕ → List ℕ → Set Str} {es : ℕ → ℕ → ℕ}
    {fx : ℕ → ℕ} (h : ∀ L, Reads (Os L) (Rs L) (es L) w) (hw : Narrow w)
    {F : ℕ → Finset ℕ → Set ℕ} (hF : ∀ i D, B i 0 D → (F i D).encard ≤ fx i)
    (D : ℕ → List ℕ → List (Option Str) → Finset ℕ) :
    ∀ᶠ i in atTop, (FixedAt B F Os (fun L ↦ prior i (Rs L)) es D i).encard ≤
      fixedWidth nodes fx i := by
  filter_upwards [eventually_prior_le hw] with i hi
  have he : upTo (fun _ ↦ upTo nodes i) i = upTo nodes i :=
    le_antisymm (Finset.sup_le fun _ _ ↦ le_rfl) (le_upTo (w := fun _ ↦ upTo nodes i) le_rfl)
  simpa only [fixedWidth, heavyWidth, he] using
    encard_fixedAt_le (fun L ↦ (h L).prior hi) hF D i

end TopologyByExample.Forcing.PointKept
