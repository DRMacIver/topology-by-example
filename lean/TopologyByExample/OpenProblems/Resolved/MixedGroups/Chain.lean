/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Extend

/-!
# Simultaneous global extension

Choose characters by well-founded recursion. On the subgroup reached by a
stage all later choices agree, so taking a pointwise cluster point retains
every equation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

variable {I : Type} [LinearOrder I]

/-- Well-founded choices with a predicate depending on the previous choices. -/
theorem recursive_choice [WellFoundedLT I] {V : Type} [Nonempty V]
    (P : ∀ i : I, (∀ j, j < i → V) → V → Prop)
    (h : ∀ i f, (∀ j hji, P j (fun k hkj ↦ f k (hkj.trans hji)) (f j hji)) →
      ∃ x, P i f x) :
    ∃ f : I → V, ∀ i, P i (fun j _ ↦ f j) (f i) := by
  classical
  let next (i : I) (g : ∀ j, j < i → V) :=
    if hp : ∃ x, P i g x then hp.choose else Classical.arbitrary V
  let f : I → V := wellFounded_lt.fix next
  refine ⟨f, fun i ↦ ?_⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have he : f i = next i (fun j _ ↦ f j) := WellFounded.fix_eq _ _ _
    have hp := h i (fun j _ ↦ f j) ih
    rw [he]
    unfold next
    rw [dite_eq_left hp]
    exact hp.choose_spec

variable {G : Type} [AddCommGroup G]

namespace System

variable (A : System I G)

/-- Collect compatible earlier character choices without changing the character
on the distinguished subgroup. -/
theorem combine {B : AddSubgroup G} {φ : G →+ UnitAddCircle} {J : Set I}
    (f : J → G →+ UnitAddCircle) (hb : ∀ i y, y ∈ B → f i y = φ y)
    (hc : ∀ j i : J, j < i → ∀ y ∈ A.reach j.val, f i y = f j y) :
    ∃ χ : G →+ UnitAddCircle, (∀ y ∈ B, χ y = φ y) ∧
      ∀ i : J, ∀ y ∈ A.reach i.val, χ y = f i y := by
  rcases isEmpty_or_nonempty J with h | h
  · exact ⟨φ, fun _ _ ↦ rfl, fun i ↦ isEmptyElim i⟩
  obtain ⟨χ, hχ⟩ := extend_stable f
  refine ⟨χ, fun y hy ↦ hχ _ _ (Eventually.of_forall fun i ↦ hb i y hy),
    fun i y hy ↦ hχ _ _ ?_⟩
  filter_upwards [eventually_ge_atTop i] with j hj
  rcases eq_or_lt_of_le hj with rfl | hlt
  · rfl
  · exact hc _ _ hlt y hy

theorem extend [WellFoundedLT I] {B : AddSubgroup G} (hB : A.Closed B)
    (φ : G →+ UnitAddCircle) (p : I → Ultrafilter ℕ)
    (hφ : ∀ i, A.e i ∈ B → Tendsto (φ ∘ A.s i) (p i) (𝓝 (φ (A.e i)))) :
    ∃ χ : G →+ UnitAddCircle, (∀ y ∈ B, χ y = φ y) ∧
      ∀ i, Tendsto (χ ∘ A.s i) (p i) (𝓝 (χ (A.e i))) := by
  let P (i : I) (f : ∀ j, j < i → G →+ UnitAddCircle) (ψ : G →+ UnitAddCircle) :=
    (∀ y ∈ B, ψ y = φ y) ∧
    (∀ j (hji : j < i), ∀ y ∈ A.reach j, ψ y = f j hji y) ∧
    Tendsto (ψ ∘ A.s i) (p i) (𝓝 (ψ (A.e i)))
  have hstep (i : I) (f : ∀ j, j < i → G →+ UnitAddCircle)
      (hf : ∀ j hji, P j (fun k hkj ↦ f k (hkj.trans hji)) (f j hji)) :
      ∃ ψ, P i f ψ := by
    obtain ⟨χ, hb, hc⟩ := A.combine (B := B) (φ := φ) (J := Iio i)
      (fun j ↦ f j.val j.property)
      (fun j ↦ (hf _ j.property).1)
      (fun k j h ↦ (hf _ j.property).2.1 _ h)
    by_cases he : A.e i ∈ B
    · refine ⟨χ, hb, fun j hji ↦ hc ⟨j, hji⟩, ?_⟩
      rw [hb _ he]
      exact (hφ i he).congr fun n ↦ (hb _ (A.covered hB i he n)).symm
    · obtain ⟨ψ, hψ, ht⟩ := A.solve_one hB i he χ (p i)
      refine ⟨ψ, fun y hy ↦ (hψ _ ((le_sup_left : B ≤ B ⊔ A.H i) hy)).trans (hb _ hy),
        fun j hj y hy ↦ ?_, ht⟩
      exact (hψ _ ((le_sup_right : A.H i ≤ B ⊔ A.H i) (A.monotone hj hy))).trans
        (hc ⟨j, hj⟩ y hy)
  obtain ⟨f, hf⟩ := recursive_choice P hstep
  obtain ⟨χ, hb, hc⟩ := A.combine (B := B) (φ := φ) (J := univ)
    (fun j ↦ f j.val) (fun j ↦ (hf _).1) (fun k j h ↦ (hf _).2.1 _ h)
  refine ⟨χ, hb, fun i ↦ ?_⟩
  have h := hc ⟨i, mem_univ _⟩
  rw [h _ (A.mem_reach i)]
  exact (hf i).2.2.congr fun n ↦
    (h _ ((le_sup_left : A.H i ≤ A.reach i) (A.mem i n))).symm

end System

end TopologyByExample.OpenProblems.Resolved.MixedGroups
