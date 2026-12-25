/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Names
public import Mathlib.Data.Finset.Lattice.Fold

/-!
# Projecting slaloms through a forcing extension

If each finite collection of possibilities downstairs can be realized
upstairs on at least a fixed fraction of its members, a slalom upstairs
projects to a slalom downstairs. Its width grows by at most the reciprocal
of that fraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Preparation

variable {B C ι : Type u} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]

/-- A lower bound on how many simultaneous possibilities survive upstairs. -/
def Fraction (e : CompleteLatticeHom B C) (b : ι → B) (c : ι → C) (k : ℕ) : Prop :=
  ∀ (r : Finset ι) (w : B), w ≠ ⊥ → (∀ i ∈ r, w ≤ b i) →
    ∃ t ⊆ r, r.card ≤ k * t.card ∧ e w ⊓ (⨅ i ∈ t, c i) ≠ ⊥

/-- No stage of a Boolean slalom can contain more than the specified width. -/
def Narrow (φ : ℕ → ℕ → B) (m : ℕ) : Prop :=
  ∀ (n : ℕ) (t : Finset ℕ), m * (n + 1) < t.card → (⨅ i ∈ t, φ n i) = ⊥

/-- Membership at one coordinate in a Boolean slalom. -/
def caught (x : RealName B) (φ : ℕ → ℕ → B) (n : ℕ) : B :=
  ⨆ i, (x n).val i ⊓ φ n i

theorem val_inf_caught_le (x : RealName B) (φ : ℕ → ℕ → B) (n i : ℕ) :
    (x n).val i ⊓ caught x φ n ≤ φ n i := by
  rw [caught, inf_iSup_eq]
  refine iSup_le fun j => ?_
  rcases eq_or_ne i j with rfl | h
  · exact inf_le_of_right_le inf_le_right
  · rw [← inf_assoc, disjoint_iff.mp ((x n).disjoint h), bot_inf_eq]
    exact bot_le

/-- The slalom decoded by the localization relation is narrow. -/
theorem loc_narrow (y : RealName B) :
    ∃ φ : ℕ → ℕ → B, Narrow φ 1 ∧ ∀ x : RealName B, rel 0 x y ≤ tailValue (caught x φ) := by
  let φ (n i : ℕ) := ⨆ j, ⨆ _ : i ∈ (slalom n j).val, (y n).val j
  refine ⟨φ, ?_, ?_⟩
  · intro n t h
    rw [one_mul] at h
    apply bot_unique
    rw [← inf_top_eq (⨅ i ∈ t, φ n i), ← (y n).total, inf_iSup_eq]
    refine iSup_le fun j => ?_
    have hn : ¬ t ⊆ (slalom n j).val :=
      fun ht => h.not_ge ((Finset.card_le_card ht).trans (slalom n j).property)
    obtain ⟨i, hi, hij⟩ := Finset.not_subset.mp hn
    refine (inf_le_inf_right _ (iInf₂_le i hi)).trans ?_
    dsimp only [φ]
    rw [iSup_inf_eq]
    refine iSup_le fun k => ?_
    rw [iSup_inf_eq]
    exact iSup_le fun hk =>
      ((y n).disjoint (show k ≠ j by rintro rfl; exact hij hk)).le_bot
  · intro x
    change tailValue _ ≤ _
    unfold tailValue
    refine iSup_mono fun N => iInf_mono fun n => iInf_mono fun _ => ?_
    refine iSup_le fun i => iSup₂_le fun j hij => le_iSup_of_le i ?_
    exact inf_le_inf_left _ (le_iSup₂_of_le j hij le_rfl)

/-- Decide finitely many disjunctions below a nonzero Boolean value. -/
theorem decide_finitely [Nonempty ι] (a : ℕ → ι → B) (t : Finset ℕ)
    (v : B) (hv : v ≠ ⊥) (h : ∀ j ∈ t, v ≤ ⨆ i, a j i) :
    ∃ w : B, w ≠ ⊥ ∧ w ≤ v ∧ ∃ f : ℕ → ι, ∀ j ∈ t, w ≤ a j (f j) := by
  induction t using Finset.induction_on with
  | empty => exact ⟨v, hv, le_rfl, fun _ => Classical.arbitrary ι, by simp⟩
  | @insert j t hj ih =>
    obtain ⟨u, hu, huv, f, hf⟩ := ih fun i hi => h i (Finset.mem_insert_of_mem hi)
    obtain ⟨i, hi⟩ : ∃ i, u ⊓ a j i ≠ ⊥ := by
      by_contra! ha
      apply hu
      rw [← inf_eq_left.mpr (huv.trans (h j (Finset.mem_insert_self _ _))), inf_iSup_eq]
      exact bot_unique (iSup_le fun i => (ha i).le)
    refine ⟨_, hi, inf_le_of_left_le huv, Function.update f j i, ?_⟩
    intro l hl
    rcases Finset.mem_insert.mp hl with rfl | hl'
    · rw [Function.update_self]
      exact inf_le_right
    rw [Function.update_of_ne (show l ≠ j by rintro rfl; exact hj hl')]
    exact inf_le_of_left_le (hf l hl')

private theorem narrow_from_fraction [Nonempty ι]
    (e : CompleteLatticeHom B C) (b : ι → B) (c : ι → C) (k m : ℕ)
    (h : Fraction e b c k) (x : ι → RealName B) (φ : ℕ → ℕ → C) (hφ : Narrow φ m)
    (n : ℕ) (hv : ∀ i, c i ≤ caught (mapReal e (x i)) φ n)
    (t : Finset ℕ) (ht : k * m * (n + 1) < t.card) :
    (⨅ j ∈ t, ⨆ i, b i ⊓ (x i n).val j) = ⊥ := by
  classical
  by_contra hne
  obtain ⟨w, hw, _, f, hf⟩ := decide_finitely (fun j i => b i ⊓ (x i n).val j) t _
    hne fun j hj => iInf₂_le j hj
  have hinj : Set.InjOn f t := by
    intro j hj l hl heq
    by_contra hne'
    have h₁ := (hf j hj).trans inf_le_right
    rw [heq] at h₁
    exact hw (bot_unique (((x (f l) n).disjoint hne').le_bot.trans' (le_inf h₁
      ((hf l hl).trans inf_le_right))))
  obtain ⟨r, hr, hcard, hne'⟩ := h (t.image f) w hw (by
    intro i hi
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hi
    exact (hf j hj).trans inf_le_left)
  obtain ⟨s, hs, rfl⟩ := Finset.subset_image_iff.mp hr
  have hs' : m * (n + 1) < s.card := by
    by_contra! hms
    rw [Finset.card_image_of_injOn hinj] at hcard
    rw [mul_assoc] at ht
    exact ht.not_ge (hcard.trans
      (Nat.mul_le_mul_left _ (Finset.card_image_le.trans hms)))
  apply hne'
  refine bot_unique (le_trans ?_ (hφ n s hs').le)
  refine le_iInf₂ fun j hj => le_trans ?_ (val_inf_caught_le (mapReal e (x (f j))) φ n j)
  exact inf_le_inf (OrderHomClass.mono e ((hf j (hs hj)).trans inf_le_right))
    ((iInf₂_le _ (Finset.mem_image_of_mem f hj)).trans (hv _))

/-- Pull a slalom back at the cost of the intersection-number denominator.
The eventual threshold is unchanged. -/
theorem project_loc (e : CompleteLatticeHom B C) (b : ι → B) (c : ι → C) (k m : ℕ)
    (h : Fraction e b c k) (x : ι → RealName B) (φ : ℕ → ℕ → C) (hφ : Narrow φ m)
    (N : ℕ) (hv : ∀ i, ∀ n ≥ N, c i ≤ caught (mapReal e (x i)) φ n) :
    ∃ ψ : ℕ → ℕ → B, Narrow ψ (k * m) ∧ ∀ i, ∀ n ≥ N, b i ≤ caught (x i) ψ n := by
  let ψ (n j : ℕ) := if N ≤ n then ⨆ i, b i ⊓ (x i n).val j else ⊥
  refine ⟨ψ, ?_, ?_⟩
  · intro n t ht
    obtain ⟨j, hj⟩ := Finset.card_pos.mp (Nat.zero_lt_of_lt ht)
    dsimp only [ψ]
    split
    next hn =>
      rcases isEmpty_or_nonempty ι with hem | hne
      · exact bot_unique ((iInf₂_le j hj).trans (iSup_le fun i => isEmptyElim i))
      exact narrow_from_fraction e b c k m h x φ hφ n (fun i => hv i n hn) t ht
    · exact bot_unique (iInf₂_le j hj)
  · intro i n hn
    rw [← inf_top_eq (b i), ← (x i n).total, inf_iSup_eq]
    refine iSup_le fun j => le_iSup_of_le j (le_inf inf_le_right ?_)
    dsimp only [ψ]
    rw [ite_eq_left hn]
    exact le_iSup_of_le i le_rfl

end Preparation

end TopologyByExample.Forcing
