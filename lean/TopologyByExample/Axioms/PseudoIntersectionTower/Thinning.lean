/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Thinning infinite subsets of the integers

A decreasing family modulo finite of length less than the tower number has a common
infinite almost subset. This holds without strict decrease. Thus one can make successive
choices, at each stage passing to an infinite almost subset on which the new requirements
hold eventually. The final infinite set preserves each individual requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CardinalCharacteristics
namespace TowerArgument

/-- The cofinite filter restricted to a set of rows. -/
abbrev along (I : Set ℕ) : Filter ℕ := cofinite ⊓ 𝓟 I

/-- Membership in the restricted filter is almost inclusion. -/
theorem along_iff {I : Set ℕ} {p : ℕ → Prop} :
    (∀ᶠ n in along I, p n) ↔ I ⊆* {n | p n} :=
  eventually_inf_principal.trans almostSubset_iff_eventuallyLE.symm

/-- Previously obtained eventual properties survive thinning. -/
theorem along_mono {I J : Set ℕ} (h : J ⊆* I) : along J ≤ along I :=
  le_inf inf_le_left (le_principal_iff.2 (along_iff.2 h))

/-- Natural row sizes grow without bound. -/
theorem along_gt (I : Set ℕ) (k : ℕ) : ∀ᶠ n in along I, k < n :=
  ((eventually_gt_atTop k).filter_mono (show (cofinite : Filter ℕ) ≤ atTop by
    rw [Nat.cofinite_eq_atTop])).filter_mono inf_le_left

variable {ι : Type} [LinearOrder ι] [WellFoundedLT ι]

/-- Remove repetitions up to finite differences by keeping only the first index of each
class. This permits the use of the strictly decreasing tower definition. -/
theorem thin_chain (hι : #ι < 𝔱) {T : ι → Set ℕ} (hi : ∀ i, (T i).Infinite)
    (hd : ∀ i j, i < j → T j ⊆* T i) :
    ∃ J : Set ℕ, J.Infinite ∧ ∀ i, J ⊆* T i := by
  let S := {i | ∀ j, j < i → ¬T j ⊆* T i}
  have hS : ∀ i, ∃ j : S, T j.val ⊆* T i := by
    intro i
    obtain ⟨j, hj, hmin⟩ := wellFounded_lt.has_min {j | T j ⊆* T i} ⟨i, .rfl⟩
    exact ⟨⟨j, fun k hk hk' ↦ hmin k (hk'.trans hj) hk⟩, hj⟩
  by_contra hn
  have ht : IsTower fun i : S ↦ T i.val := by
    refine ⟨fun i ↦ hi i.val, ?_, fun i j h ↦ j.property i.val h, ?_⟩
    · intro i j h
      rcases h.eq_or_lt with rfl | h'
      · exact .rfl
      exact hd _ _ h'
    · intro J hJ
      by_contra! ha
      exact hn ⟨J, hJ, fun i ↦ by
        obtain ⟨j, hj⟩ := hS i
        exact (ha j).trans hj⟩
  exact hι.not_ge ((towerNumber_le_mk ht).trans (mk_set_le _))

/-- Simultaneous thinning below a prescribed infinite set of rows. -/
theorem thin_below {I : Set ℕ} (hI : I.Infinite) (hι : #ι < 𝔱) {T : ι → Set ℕ}
    (hi : ∀ i, (T i).Infinite) (hb : ∀ i, T i ⊆* I)
    (hd : ∀ i j, i < j → T j ⊆* T i) :
    ∃ J : Set ℕ, J.Infinite ∧ J ⊆* I ∧ ∀ i, J ⊆* T i := by
  obtain ⟨J, hJ, h⟩ := thin_chain hι hi hd
  cases isEmpty_or_nonempty ι with
  | inl he => exact ⟨I, hI, .rfl, isEmptyElim⟩
  | inr he =>
    obtain ⟨i⟩ := he
    exact ⟨J, hJ, (h i).trans (hb i), h⟩

/-- Recursion with thinning. At each stage the previous assertions hold on a common infinite
set. One may shrink that set again to choose the current object. Each assertion must be
preserved by almost inclusion and depend only on choices up to its own index. -/
theorem fusion {γ : Type} [Nonempty γ] {I : Set ℕ} (hI : I.Infinite) (hι : #ι < 𝔱)
    (P : ι → (ι → γ) → Set ℕ → Prop)
    (locality : ∀ i f g A, (∀ j, j ≤ i → f j = g j) → P i f A → P i g A)
    (thin : ∀ i f A B, B ⊆* A → P i f A → P i f B)
    (step : ∀ i f B, B.Infinite → B ⊆* I → (∀ j, j < i → P j f B) →
      ∃ x C, C.Infinite ∧ C ⊆* B ∧ P i (Function.update f i x) C) :
    ∃ f J, J.Infinite ∧ J ⊆* I ∧ ∀ i, P i f J := by
  classical
  let zero := Classical.arbitrary γ
  let Good (i : ι) (s : ι → γ × Set ℕ) (v : γ × Set ℕ) : Prop :=
    v.2.Infinite ∧ v.2 ⊆* I ∧ (∀ j, j < i → v.2 ⊆* (s j).2) ∧
      P i (Function.update (fun j ↦ (s j).1) i v.1) v.2
  let run (i : ι) (s : ι → γ × Set ℕ) : γ × Set ℕ :=
    if h : ∃ v, Good i s v then h.choose else (zero, ∅)
  let s : ι → γ × Set ℕ := wellFounded_lt.fix fun i rec ↦
    run i fun j ↦ if h : j < i then rec j h else (zero, ∅)
  let prev (i j : ι) := if j < i then s j else (zero, ∅)
  have hs (i) : s i = run i (prev i) := by
    conv => lhs; unfold s; rw [WellFounded.fix_eq]
    rfl
  let f := fun i ↦ (s i).1
  let T := fun i ↦ (s i).2
  have valid (i) : (T i).Infinite ∧ T i ⊆* I ∧ (∀ j, j < i → T i ⊆* T j) ∧
      P i f (T i) := by
    induction i using WellFoundedLT.induction with
    | _ i ih =>
      have hi : #(Iio i) < 𝔱 := (mk_set_le _).trans_lt hι
      obtain ⟨B, hB, hBI, hprev⟩ := thin_below (T := fun j : Iio i ↦ T j.val) hI hi
        (fun j ↦ (ih j j.property).1) (fun j ↦ (ih j j.property).2.1)
        (fun j k h ↦ (ih k k.property).2.2.1 _ h)
      have hp (j) (hj : j < i) := hprev ⟨j, hj⟩
      have hP (j) (hj : j < i) : P j (fun k ↦ (prev i k).1) B :=
        locality j f _ _ (fun k hk ↦ by simp [prev, hk.trans_lt hj, f])
          (thin _ _ _ _ (hp j hj) (ih j hj).2.2.2)
      obtain ⟨x, C, hC, hCB, hPC⟩ := step i _ B hB hBI hP
      have hex : ∃ v, Good i (prev i) v := by
        refine ⟨(x, C), hC, hCB.trans hBI, fun j hj ↦ ?_, hPC⟩
        simpa [prev, hj, T] using hCB.trans (hp j hj)
      have hg : Good i (prev i) (s i) := by
        rw [hs]
        simpa only [run, hex, ↓reduceDIte] using hex.choose_spec
      refine ⟨hg.1, hg.2.1, fun j hj ↦ ?_, locality _ _ _ _ ?_ hg.2.2.2⟩
      · simpa [prev, hj, T] using hg.2.2.1 j hj
      · intro j hj
        rcases hj.eq_or_lt with rfl | hlt
        · simp [f]
        simp [Function.update_of_ne hlt.ne, prev, hlt, f]
  obtain ⟨J, hJ, hJI, hJT⟩ := thin_below (T := T) hI hι (fun i ↦ (valid i).1)
    (fun i ↦ (valid i).2.1) (fun i j h ↦ (valid j).2.2.1 i h)
  exact ⟨f, J, hJ, hJI, fun i ↦ thin _ _ _ _ (hJT i) (valid i).2.2.2⟩

/-- Decide fewer than `𝔱` sequences of propositions simultaneously, modulo finite, on an
infinite set of rows. -/
theorem decide_many {α : Type} {I : Set ℕ} (hI : I.Infinite) (hα : #α < 𝔱)
    (P : α → ℕ → Prop) :
    ∃ J : Set ℕ, J.Infinite ∧ J ⊆* I ∧
      ∀ a, (∀ᶠ n in along J, P a n) ∨ ∀ᶠ n in along J, ¬P a n := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.1 (mk_ord_toType (#α))
  let R (i : (#α).ord.ToType) (_ : (#α).ord.ToType → Unit) (J : Set ℕ) :=
    (∀ᶠ n in along J, P (e i) n) ∨ ∀ᶠ n in along J, ¬P (e i) n
  have hstep (i) (f : (#α).ord.ToType → Unit) (B : Set ℕ) (hB : B.Infinite) :
      ∃ x C, C.Infinite ∧ C ⊆* B ∧ R i (Function.update f i x) C := by
    by_cases hp : ∀ᶠ n in along B, P (e i) n
    · exact ⟨(), B, hB, .rfl, .inl hp⟩
    rw [along_iff, not_almostSubset_iff] at hp
    exact ⟨(), _, hp, almostSubset_of_subset sdiff_subset, .inr (along_iff.2
      (almostSubset_of_subset fun _ h ↦ h.2))⟩
  obtain ⟨f, J, hJ, hJI, h⟩ := fusion hI ((mk_ord_toType _).trans_lt hα) R
    (fun _ _ _ _ _ ↦ id) (fun _ _ _ _ h ↦ Or.imp (Eventually.filter_mono (along_mono h))
      (Eventually.filter_mono (along_mono h))) (fun i f B hb _ _ ↦ hstep i f B hb)
  exact ⟨J, hJ, hJI, fun a ↦ by simpa only [R, Equiv.apply_symm_apply] using h (e.symm a)⟩

end TowerArgument
end TopologyByExample.CardinalCharacteristics
