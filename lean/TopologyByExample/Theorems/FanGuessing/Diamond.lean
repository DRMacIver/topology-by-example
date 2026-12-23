/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Guessing
import TopologyByExample.Theorems.DiamondLadders

/-!
# The diamond principle implies fan guessing

A diamond sequence guesses the restrictions to `δ` of two binary sequences `f` and `x`. For the
restriction of `f` one can choose the members of the closed collections at `δ`, and for `x` one can
take a single initial part for each `n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Order
open scoped Finset

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne Diamond DiamondSequence)
open SplittingCompacta (AgreeBelow exists_forall_lt)

private theorem reading_congr {e : ℕ → OmegaOne} {δ : OmegaOne} {p q : Point}
    (h : ∀ a < δ, p a = q a) : reading e δ p = reading e δ q := by
  ext i
  exact and_congr_right fun hi ↦ by rw [h _ hi]

private theorem exists_doubling : ∃ e : Bool × OmegaOne → OmegaOne, Function.Injective e := by
  have h : Cardinal.mk (Bool × OmegaOne) = Cardinal.mk OmegaOne := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_toType,
      Ordinal.card_omega, Cardinal.mk_bool]
    exact Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph _)
      (Cardinal.ofNat_lt_aleph0.le.trans (Cardinal.aleph0_le_aleph _)) two_ne_zero
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨e, e.injective⟩

private theorem exists_closed_guess (d : DiamondSequence) (A : Set OmegaOne)
    (g : OmegaOne → OmegaOne) :
    ∃ δ, (Iio δ).Nonempty ∧ (∀ ξ < δ, g ξ < δ) ∧ d.guess δ = A ∩ Iio δ := by
  have hcf : Order.cof OmegaOne ≠ Cardinal.aleph0 := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  obtain ⟨b, -⟩ := exists_forall_lt (countable_empty (α := OmegaOne))
  obtain ⟨δ, hδ, hb, hg⟩ := d.stationary A
    ((isClub_Ioi b).inter hcf (IsClub.diag hcf fun ξ ↦ isClub_Ioi (g ξ)))
  exact ⟨δ, ⟨b, hb⟩, hg, hδ⟩

/-- **The diamond principle implies the fan guessing principle.** -/
theorem _root_.TopologyByExample.OrdinalCombinatorics.Diamond.fanGuessing (h : Diamond) :
    FanGuessing := by
  classical
  obtain ⟨d⟩ := h
  obtain ⟨c, hc⟩ := exists_doubling
  intro Q
  -- the points which are guessed
  let P (i : Bool) (δ : OmegaOne) : Point := fun a ↦ decide (c (i, a) ∈ d.guess δ)
  let answer (T : OmegaOne → Guess) (δ : OmegaOne) : Guess :=
    (fun k ↦ if h : ∃ r, Admits (Q.bad δ T k r) (reading (Q.enum δ T) δ (P true δ)) then h.choose
      else 0, fun n ↦ {part (reading (Q.enum δ T) δ (P false δ)) n})
  let T : OmegaOne → Guess := wellFounded_lt.fix fun δ r ↦
    answer (fun a ↦ if h : a < δ then r a h else (0, fun _ ↦ ∅)) δ
  have hcongr (δ : OmegaOne) (T T' : OmegaOne → Guess) (h : ∀ a < δ, T a = T' a) :
      answer T δ = answer T' δ := by
    obtain ⟨h₁, h₂⟩ := Q.congr δ T T' h
    simp only [answer, h₁, h₂]
  have hT (δ : OmegaOne) : T δ = answer T δ :=
    (wellFounded_lt.fix_eq _ δ).trans (hcongr δ _ T fun a ha ↦ dite_eq_left ha)
  refine ⟨T, fun f x g ↦ ?_⟩
  let A : Set OmegaOne := {z | ∃ i a, c (i, a) = z ∧ (if i then f a else x a) = true}
  obtain ⟨δ, hδ, hcl, hA⟩ := exists_closed_guess d A fun ξ ↦
    max (g ξ) (max (c (true, ξ)) (c (false, ξ)))
  have hP (i : Bool) (a : OmegaOne) (ha : a < δ) : P i δ a = if i then f a else x a := by
    have hlt : c (i, a) < δ := by
      refine lt_of_le_of_lt ?_ (hcl a ha)
      cases i
      · exact (le_max_right _ _).trans (le_max_right _ _)
      · exact (le_max_left _ _).trans (le_max_right _ _)
    refine Bool.eq_iff_iff.mpr (decide_eq_true_iff.trans ?_)
    rw [hA]
    refine ⟨fun ⟨⟨j, b, hjb, h⟩, _⟩ ↦ ?_, fun h ↦ ⟨⟨i, a, rfl, h⟩, hlt⟩⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (hc hjb)
    exact h
  have hf : reading (Q.enum δ T) δ (P true δ) = reading (Q.enum δ T) δ f :=
    reading_congr fun a ha ↦ by simpa using hP true a ha
  have hx : reading (Q.enum δ T) δ (P false δ) = reading (Q.enum δ T) δ x :=
    reading_congr fun a ha ↦ by simpa using hP false a ha
  refine ⟨δ, hδ, fun ξ hξ ↦ (le_max_left _ _).trans_lt (hcl ξ hξ), ⟨fun h ↦ ?_, fun n ↦ ?_,
    fun b _ ↦ ?_⟩⟩
  · refine Eventually.frequently (.of_forall fun k ↦ ?_)
    have hk : ∃ r, Admits (Q.bad δ T k r) (reading (Q.enum δ T) δ (P true δ)) := hf ▸ h k
    have hS : (T δ).1 k = hk.choose := by
      rw [hT]
      exact dite_eq_left hk
    rw [hS, ← hf]
    exact hk.choose_spec
  · rw [hT, ← hx]
    exact Finset.mem_singleton_self _
  · filter_upwards [eventually_ge_atTop 4] with k hk _
    rw [hT]
    simpa [answer] using hk

end TopologyByExample.Capturing
