/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerBranchFamilyAvoid
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Simultaneous high splits under GCH

A large family of finite tuples has two members splitting high in all
differing positions. Drop any slot constant or repeated on a large
subfamily, then apply avoidance to an injective tuple whose indices all
avoid the small exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests

namespace Selection

private theorem exists_good_row {n : ℕ} {A : Type} (ha : 𝔠 < #A) (f : A → Fin n → Stage)
    (hf : ∀ i b, #{a | f a i = b} ≤ 𝔠)
    (hg : ∀ i j, i ≠ j → #{a | f a i = f a j} ≤ 𝔠)
    {bad : Set Stage} (hb : #bad ≤ 𝔠) :
    ∃ a, Injective (f a) ∧ ∀ i, f a i ∉ bad := by
  let S (x : Fin n × bad) := {a | f a x.1 = x.2.val}
  let T (x : Fin n × Fin n) := {a | x.1 ≠ x.2 ∧ f a x.1 = f a x.2}
  have hn : #(Fin n) ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  have hs : #(⋃ x, S x) ≤ 𝔠 :=
    mk_iUnion_le_continuum (mk_pair_le hn hb) (fun x ↦ hf _ _)
  have ht : #(⋃ x, T x) ≤ 𝔠 := by
    apply mk_iUnion_le_continuum (mk_pair_le hn hn)
    intro x
    by_cases he : x.1 = x.2
    · simp [T, he]
    · refine le_trans (mk_le_mk_of_subset ?_) (hg _ _ he)
      exact fun _ h ↦ h.2
  have hh : ∃ a, a ∉ (⋃ x, S x) ∪ ⋃ x, T x := by
    by_contra! hbad
    have hle := mk_union_le_continuum hs ht
    rw [eq_univ_of_forall hbad, mk_univ] at hle
    exact ha.not_ge hle
  obtain ⟨a, h⟩ := hh
  refine ⟨a, fun i j he ↦ ?_, fun i hi ↦ h (Or.inl (mem_iUnion.mpr ⟨(i, ⟨_, hi⟩), rfl⟩))⟩
  by_contra hne
  exact h (Or.inr (mem_iUnion.mpr ⟨(i, j), hne, he⟩))

private theorem high_self (color : I → ℕ) (N : ℕ) (b : Branch) : High color N b b :=
  fun _ _ h ↦ (h rfl).elim

/-- Simultaneous high splits for any large indexed family, with repetitions allowed. -/
theorem Sequence.rich (u : Sequence) {color : I → ℕ} (hc : Unbounded color) (N : ℕ)
    {n : ℕ} {A : Type} (ha : 𝔠 < #A) (f : A → Fin n → Stage) :
    ∃ a b, a ≠ b ∧ ∀ t, High color N (u.branch (f a t)) (u.branch (f b t)) := by
  induction n generalizing A with
  | zero =>
    have : Infinite A := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans ha.le)
    obtain ⟨a, b, hab⟩ := exists_pair_ne A
    exact ⟨a, b, hab, fun t ↦ Fin.elim0 t⟩
  | succ n ih =>
    have drop (i : Fin (n + 1)) (S : Set A) (hs : 𝔠 < #S) :
        ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ ∀ t, t ≠ i →
          High color N (u.branch (f a t)) (u.branch (f b t)) := by
      obtain ⟨a, b, hab, h⟩ := ih hs (fun a ↦ f a.val ∘ i.succAbove)
      refine ⟨a, a.property, b, b.property, fun he ↦ hab (Subtype.ext he), fun t ht ↦ ?_⟩
      obtain ⟨j, rfl⟩ := (i.eq_self_or_eq_succAbove t).resolve_left ht
      exact h j
    by_cases hs : ∃ i c, 𝔠 < #{a | f a i = c}
    · obtain ⟨i, c, h⟩ := hs
      obtain ⟨a, ha, b, hb, hab, hh⟩ := drop i _ h
      refine ⟨a, b, hab, fun t ↦ ?_⟩
      rcases eq_or_ne t i with rfl | hne
      · rw [show f a t = c from ha, show f b t = c from hb]
        exact high_self _ _ _
      · exact hh t hne
    by_cases ht : ∃ i j, i ≠ j ∧ 𝔠 < #{a | f a i = f a j}
    · obtain ⟨i, j, hne, h⟩ := ht
      obtain ⟨a, ha, b, hb, hab, hh⟩ := drop i _ h
      refine ⟨a, b, hab, fun t ↦ ?_⟩
      rcases eq_or_ne t i with rfl | hti
      · rw [show f a t = f a j from ha, show f b t = f b j from hb]
        exact hh j (Ne.symm hne)
      · exact hh t hti
    let g (a : A) (t : Fin (n + 1)) := u.branch (f a t)
    by_contra hn
    have hE : Thin (range g) := by
      apply thin_of_no_pair hc N
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne hgood
      exact hn ⟨a, b, fun he ↦ hne (congrArg g he), hgood⟩
    obtain ⟨bad, hb, hbad⟩ := u.avoid _ hE
    push Not at hs ht
    obtain ⟨a, hi, hx⟩ := exists_good_row ha f hs ht hb
    exact hbad (f a) hi hx (mem_range_self a)

theorem Sequence.family (u : Sequence) : Nonempty Family := by
  obtain ⟨color, hc⟩ := exists_color
  let B := range u.branch
  have hm : #B = Order.succ 𝔠 :=
    (mk_range_eq _ u.branch.injective).trans (mk_succOrdIdx _)
  refine ⟨color, B, hm, ?_⟩
  intro J _ E he N
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin J
  let idx : B → Stage := fun b ↦ b.property.choose
  have hi (b : B) : u.branch (idx b) = b.val := b.property.choose_spec
  obtain ⟨a, b, hab, h⟩ := u.rich hc N he (fun x t ↦ idx (x.val (e.symm t)))
  refine ⟨a, a.property, b, b.property, fun h ↦ hab (Subtype.ext h), fun j ↦ ?_⟩
  simpa only [hi, e.symm_apply_apply] using h (e j)

end Selection

/-- A regular continuum with no smaller cardinal of larger power set
and with the continuum-successor power set supplies the required family. -/
theorem exists_family_of_arithmetic (h : Selection.Arithmetic) : Nonempty Family := by
  obtain ⟨u⟩ := Selection.exists_sequence h
  exact u.family

/-- GCH gives a family of continuum-successor many branches with
simultaneous high splits in every finite power. -/
theorem exists_family (hGCH : GCH.{0}) : Nonempty Family :=
  exists_family_of_arithmetic (Selection.arithmetic_of_gch hGCH)

assert_standard_axioms exists_family

end TopologyByExample.Cardinals.BranchTests
