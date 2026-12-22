/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Countable families and finitary relations

A partial matching meets each of the countably many prescribed infinite rectangles
in infinitely many pairs. This bounds the dual coarse cardinal from below.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CoarseMatchingCH

open Set QagtPartQ3
open scoped Cardinal

private theorem select (S : ℕ → Set ℕ) (hs : ∀ n, (S n).Infinite)
    (E : Set (ℕ × ℕ)) (he : IsFinitaryEntourage E) :
    ∃ f : ℕ → ℕ, Function.Injective f ∧ (∀ n, f n ∈ S n) ∧
      ∀ i j, i ≠ j → (f i, f j) ∉ E := by
  let bad (x : ℕ) := insert x ({y | (x, y) ∈ E} ∪ {y | (y, x) ∈ E})
  have hb (x : ℕ) : (bad x).Finite :=
    ((he.choose_spec x).1.union (he.choose_spec x).2.2.1).insert x
  have step (k : ℕ) (p : ∀ i < k, ℕ) :
      ∃ x ∈ S k, x ∉ ⋃ i : Fin k, bad (p i i.isLt) :=
    (hs k).exists_notMem_finite (finite_iUnion fun _ => hb _)
  let f : ℕ → ℕ := WellFoundedLT.fix fun k p => (step k p).choose
  have hf (k : ℕ) : f k ∈ S k ∧ ∀ i < k, f k ∉ bad (f i) := by
    have h := (step k fun i _ => f i).choose_spec
    have eq : f k = (step k fun i _ => f i).choose := by
      conv_lhs => unfold f
      rw [WellFoundedLT.fix_eq]
    rw [eq]
    exact ⟨h.1, fun i hi hm => h.2 (mem_iUnion.mpr ⟨⟨i, hi⟩, hm⟩)⟩
  refine ⟨f, ?_, fun i => (hf i).1, ?_⟩
  · intro i j hij
    by_contra hn
    rcases lt_or_gt_of_ne hn with h | h
    · exact (hf j).2 i h (Or.inl hij.symm)
    · exact (hf i).2 j h (Or.inl hij)
  · intro i j hn hm
    rcases lt_or_gt_of_ne hn with h | h
    · exact (hf j).2 i h (Or.inr (Or.inl hm))
    · exact (hf i).2 j h (Or.inr (Or.inr hm))

private theorem separated (E : Set (ℕ × ℕ)) (he : IsFinitaryEntourage E) :
    ∃ A : Set ℕ, A.Infinite ∧ ∃ B : Set ℕ, B.Infinite ∧ IsESeparatedNat E A B := by
  obtain ⟨f, hf, _, h⟩ := select (fun _ => univ) (fun _ => infinite_univ) E he
  refine ⟨range (fun n => f (2 * n)), infinite_range_of_injective (fun i j e => by
    have := hf e
    change 2 * i = 2 * j at this
    omega), range (fun n => f (2 * n + 1)), infinite_range_of_injective (fun i j e => by
    have := hf e
    change 2 * i + 1 = 2 * j + 1 at this
    omega), finite_empty.subset ?_, finite_empty.subset ?_⟩
  · rintro _ ⟨⟨i, rfl⟩, _, ⟨j, rfl⟩, hm⟩
    exact (h (2 * i) (2 * j + 1) (by omega) hm).elim
  · rintro _ ⟨⟨j, rfl⟩, _, ⟨i, rfl⟩, hm⟩
    exact (h (2 * i) (2 * j + 1) (by omega) hm).elim

private theorem matching (f g : ℕ → ℕ) (hf : Function.Injective f)
    (hg : Function.Injective g) : IsFinitaryEntourage (range fun n => (f n, g n)) := by
  refine ⟨1, fun x => ?_⟩
  have h₁ : {y | (x, y) ∈ range fun n => (f n, g n)}.Subsingleton := by
    rintro _ ⟨i, hi⟩ _ ⟨j, hj⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hi
    obtain ⟨h, rfl⟩ := Prod.mk.inj hj
    rw [hf h]
  have h₂ : {y | (y, x) ∈ range fun n => (f n, g n)}.Subsingleton := by
    rintro _ ⟨i, hi⟩ _ ⟨j, hj⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hi
    obtain ⟨rfl, h⟩ := Prod.mk.inj hj
    rw [hg h]
  exact ⟨h₁.finite, (ncard_le_one h₁.finite).mpr h₁, h₂.finite,
    (ncard_le_one h₂.finite).mpr h₂⟩

/-- No countable family witnesses the dual coarse invariant. -/
theorem sigma_lower : ℵ₁ ≤ sigmaHatCoarseCard := by
  let allInf := {A : Set ℕ | A.Infinite}
  refine le_csInf ⟨#allInf, allInf, rfl, fun _ h => h, separated⟩ ?_
  rintro _ ⟨S, rfl, hS, h⟩
  by_contra! hlt
  have hc : #S ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
  have : Countable S := (Cardinal.le_aleph0_iff_set_countable.mp hc).to_subtype
  have h0 : IsFinitaryEntourage (∅ : Set (ℕ × ℕ)) := ⟨0, by simp⟩
  obtain ⟨C, hC, _⟩ := h ∅ h0
  have : Nonempty S := ⟨⟨C, hC⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (S × S × ℕ)
  obtain ⟨f, hf, hfS, _⟩ := select (fun n => (e n).1.val)
    (fun n => hS _ (e n).1.property) ∅ h0
  obtain ⟨g, hg, hgS, _⟩ := select (fun n => (e n).2.1.val)
    (fun n => hS _ (e n).2.1.property) ∅ h0
  obtain ⟨A, hA, B, hB, hab, _⟩ := h _ (matching f g hf hg)
  choose k hk using (fun n : ℕ => he (⟨A, hA⟩, ⟨B, hB⟩, n))
  have hinj : Function.Injective k := by
    intro i j hij
    have eq := hk i
    rw [hij, hk j] at eq
    exact congrArg (fun p : S × S × ℕ => p.2.2) eq.symm
  apply infinite_range_of_injective (hf.comp hinj)
  apply hab.subset
  rintro _ ⟨n, rfl⟩
  have ha := hfS (k n)
  have hb := hgS (k n)
  rw [hk n] at ha hb
  exact ⟨ha, g (k n), hb, k n, rfl⟩

/-- TBE-OP-3399 holds under CH. -/
theorem comparison (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BanakhProtasovDownUpCellLeSigmaHat := by
  let W := {E : Set (ℕ × ℕ) | IsNontrivialCellFinEnt E}
  have hw : downUpCellCard ≤ #W :=
    csInf_le' ⟨W, rfl, fun _ h => h, fun E h => ⟨E, h, E, h, by simp⟩⟩
  refine hw.trans ((Cardinal.mk_subtype_le _).trans ?_)
  rw [Cardinal.mk_set, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat,
    Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0, hc]
  exact sigma_lower

end TopologyByExample.OpenProblems.Resolved.CoarseMatchingCH
