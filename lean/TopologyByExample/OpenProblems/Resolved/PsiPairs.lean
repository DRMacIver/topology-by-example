/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.GulkoNetworks
import Mathlib.SetTheory.Ordinal.Basic

/-!
# A family of pairs from a separating system

Starting with Deklan Webster's system of real functions with finite parameters,
take a smallest separating subfamily. If it is uncountable we can choose as
many distinct pairs as there are functions in this subfamily. At each stage
ask for agreement on all the tests with parameters among the earlier endpoints.
There are too few such tests to separate the entire space.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

public section
open Set Cardinal
open TopologyByExample.OpenProblems.Resolved.Retractions

namespace TopologyByExample.OpenProblems.Resolved.PsiLabels

variable {X : Type} [TopologicalSpace X]

/-- The tests carried by points of a set. -/
@[expose] def tests (S : System X) (A : Set X) : Set S.T :=
  {t | (S.supp t : Set X) ⊆ A}

theorem tests_le (S : System X) (A : Set X) : #(tests S A) ≤ max #A ℵ₀ := by
  classical
  let κ := max #A ℵ₀
  have hκ : ℵ₀ ≤ κ := le_max_right _ _
  let r (P : Finset A) := {t | S.supp t ⊆ P.map (Function.Embedding.subtype (· ∈ A))}
  have sub : tests S A ⊆ ⋃ P, r P := by
    intro t ht
    let inc : ↥(S.supp t) ↪ A :=
      ⟨fun x ↦ ⟨x.val, ht x.property⟩,
        fun _ _ e ↦ Subtype.ext (congrArg (Subtype.val : A → X) e)⟩
    let P := (S.supp t).attach.map inc
    refine mem_iUnion.mpr ⟨P, ?_⟩
    intro x hx
    refine Finset.mem_map.mpr ⟨⟨x, ht hx⟩, ?_, rfl⟩
    exact Finset.mem_map.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩
  refine (Cardinal.mk_le_mk_of_subset sub).trans
    ((mk_iUnion_le r).trans (mul_le_of_le hκ ?_ ?_))
  · rcases finite_or_infinite A with h | h
    · have : Finite (Finset A) :=
        Finite.of_injective (fun s : Finset A ↦ (s : Set A)) Finset.coe_injective
      exact (lt_aleph0_iff_finite.mpr inferInstance).le.trans hκ
    · rw [mk_finset_of_infinite]
      exact le_max_left _ _
  · exact ciSup_le' fun P ↦ (le_aleph0_iff_set_countable.mpr (S.countable _)).trans hκ

/-- A family of real functions separating the points of the domain. -/
@[expose] def Separates (S : System X) (B : Set S.T) : Prop :=
  ∀ x y : X, (∀ t ∈ B, S.fn t x = S.fn t y) → x = y

theorem smallest (S : System X) :
    ∃ B : Set S.T, Separates S B ∧ ∀ C : Set S.T, Separates S C → #B ≤ #C := by
  let D := {κ : Cardinal | ∃ B : Set S.T, Separates S B ∧ #B = κ}
  have hd : D.Nonempty := by
    refine ⟨_, univ, fun x y h ↦ ?_, rfl⟩
    exact S.separates univ x y (subset_closure (mem_univ _))
      (subset_closure (mem_univ _)) (fun t _ ↦ h t (mem_univ t))
  obtain ⟨B, hB, he⟩ := show sInf D ∈ D from csInf_mem hd
  exact ⟨B, hB, fun C hc ↦ he.trans_le (csInf_le (OrderBot.bddBelow D) ⟨C, hc, rfl⟩)⟩

variable {I : Type} [LinearOrder I]

/-- Endpoints of the pairs indexed by a set. -/
@[expose] def ends (p : I → X × X) (A : Set I) : Set X :=
  (fun i ↦ (p i).1) '' A ∪ (fun i ↦ (p i).2) '' A

/-- Both endpoints pass the same tests from all earlier pairs. -/
@[expose] def Agrees (S : System X) (p : I → X × X) : Prop :=
  ∀ i, ∀ t ∈ tests S (ends p (Iio i)), S.fn t (p i).1 = S.fn t (p i).2

private theorem no_repeat {S : System X} {p : I → X × X}
    (hne : ∀ i, (p i).1 ≠ (p i).2) (ha : Agrees S p) {i j : I} (hij : i < j) :
    p i ≠ p j := by
  intro h
  apply hne j
  apply S.separates (ends p (Iio j))
  · exact subset_closure (Or.inl ⟨i, hij, congrArg Prod.fst h⟩)
  · exact subset_closure (Or.inr ⟨i, hij, congrArg Prod.snd h⟩)
  · exact ha j

/-- There is a family with as many distinct pairs as the initial weight. -/
theorem pairs [WellFoundedLT I] (S : System X) (hI : ℵ₀ < #I)
    (hseg : ∀ i : I, #(Iio i) < #I)
    (hmin : ∀ C : Set S.T, Separates S C → #I ≤ #C) :
    ∃ p : I → X × X, (∀ i, (p i).1 ≠ (p i).2) ∧ Agrees S p ∧ Function.Injective p := by
  classical
  let A (i : I) (r : ∀ j < i, X × X) :=
    range (fun j : Iio i ↦ (r j j.property).1) ∪ range (fun j : Iio i ↦ (r j j.property).2)
  have pick (i : I) (r : ∀ j < i, X × X) :
      ∃ z : X × X, z.1 ≠ z.2 ∧ ∀ t ∈ tests S (A i r), S.fn t z.1 = S.fn t z.2 := by
    have hl : #(A i r) < #I :=
      (mk_union_le _ _).trans_lt (add_lt_of_lt hI.le (mk_range_le.trans_lt (hseg i))
        (mk_range_le.trans_lt (hseg i)))
    have hsmall := (tests_le S (A i r)).trans_lt (max_lt hl hI)
    have hn : ¬ Separates S (tests S (A i r)) := fun h ↦ hsmall.not_ge (hmin _ h)
    unfold Separates at hn
    push Not at hn
    obtain ⟨x, y, hxy, hne⟩ := hn
    exact ⟨(x, y), hne, hxy⟩
  choose step hs using pick
  let p : I → X × X := WellFoundedLT.fix step
  have hp (i : I) : p i = step i (fun j _ ↦ p j) := WellFoundedLT.fix_eq _ _
  have hne (i : I) : (p i).1 ≠ (p i).2 := by
    rw [hp i]
    exact (hs _ _).1
  have ha : Agrees S p := by
    intro i t ht
    rw [hp i]
    refine (hs i (fun j _ ↦ p j)).2 t ?_
    intro x hx
    rcases ht hx with ⟨j, hj, he⟩ | ⟨j, hj, he⟩
    · exact Or.inl ⟨⟨j, hj⟩, he⟩
    · exact Or.inr ⟨⟨j, hj⟩, he⟩
  refine ⟨p, hne, ha, fun i j he ↦ ?_⟩
  exact le_antisymm (le_of_not_gt fun h ↦ no_repeat hne ha h he.symm)
    (le_of_not_gt fun h ↦ no_repeat hne ha h he)

end TopologyByExample.OpenProblems.Resolved.PsiLabels
