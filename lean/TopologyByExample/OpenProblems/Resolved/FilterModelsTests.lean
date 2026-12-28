/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.FilterMiller.Coding

/-!
# Test sequences for almost disjoint families

Let `𝒜` be a countable union of almost disjoint families in a transitive model, and suppose that
the complement of each finite union from `𝒜` is positive for a definable notion of positivity. Then
the model has a sequence of positive sets such that each member of `𝒜` has a small intersection with
all but finitely many of them. The sequence is defined by recursion. The set number `j` deals with
the first `j` almost disjoint families, and it avoids the finitely many members of `𝒜` which contain
one of the earlier sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Set

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : Set ℕ → Prop} {Q : ℕ → Set ℕ → Prop}

/-- A definable property of sets of the model can be evaluated at a definable set. -/
theorem app_real {α : Type} [Coded α] {P : Set α → Prop}
    (h : DefinablePred V fun ρ ↦ P (rd α (ρ 0))) {T : (ℕ → ZFSet.{u}) → Set α} (hT : STerm V T) :
    DefinablePred V fun ρ ↦ P (T ρ) := by
  have h' : DefinablePred V fun ρ ↦ P (rd α (ρ 0)) := h
  refine (ex_real (P := fun X ρ ↦ (X ⊆ T ρ ∧ T ρ ⊆ X) ∧ P X) (.and (.and
    (STerm.subset (.ofDef (.var 0)) hT.shift) (STerm.subset hT.shift (.ofDef (.var 0))))
      ((h'.reindex fun _ ↦ 0).of_iff fun _ _ ↦ Iff.rfl))).of_iff fun ρ hρ ↦
    ⟨fun ⟨X, _, h, hX⟩ ↦ h.1.antisymm h.2 ▸ hX,
      fun h ↦ ⟨_, hT.real_of hρ, ⟨subset_rfl, subset_rfl⟩, h⟩⟩

/-- A definable relation between numbers and sets of the model can be evaluated at a definable
number and a definable set. -/
theorem app_nat_real {α : Type} [Coded α] {Q : ℕ → Set α → Prop}
    (h : DefinablePred V fun ρ ↦ Q (de ℕ (ρ 0)) (rd α (ρ 1))) {t : (ℕ → ZFSet.{u}) → ℕ}
    {T : (ℕ → ZFSet.{u}) → Set α} (ht : Term V t) (hT : STerm V T) :
    DefinablePred V fun ρ ↦ Q (t ρ) (T ρ) := by
  refine (ex_real (P := fun X ρ ↦ (X ⊆ T ρ ∧ T ρ ⊆ X) ∧ ∃ n, n = t ρ ∧ Q n X) (.and (.and
    (STerm.subset (.ofDef (.var 0)) hT.shift) (STerm.subset hT.shift (.ofDef (.var 0))))
      (ex_coded (P := fun n ρ ↦ n = t (fun i ↦ ρ (i + 1)) ∧ Q n (rd α (ρ 0)))
        (.and ht.shift ((h.reindex (fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl))))).of_iff
          fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, hT.real_of hρ, ⟨subset_rfl, subset_rfl⟩, _, rfl, h⟩⟩
  rintro ⟨X, _, h, _, rfl, hX⟩
  exact h.1.antisymm h.2 ▸ hX

/-- A notion of positivity: upward closed, prime for unions, and with infinite positive sets. -/
structure Positivity (P : Set ℕ → Prop) : Prop where
  mono : ∀ ⦃X Y : Set ℕ⦄, P X → X ⊆ Y → P Y
  union : ∀ ⦃X Y : Set ℕ⦄, P (X ∪ Y) → P X ∨ P Y
  infinite : ∀ ⦃X : Set ℕ⦄, P X → X.Infinite

/-- The set `X` inside `D` is positive and deals with the first `j` rows of a family. -/
def Handles (V : Set ZFSet.{u}) (P : Set ℕ → Prop) (Q : ℕ → Set ℕ → Prop) (j : ℕ) (X D : Set ℕ) :
    Prop :=
  X ⊆ D ∧ P X ∧ ∀ n ≤ j, (∀ A, Real V A → Q n A → ¬ P (X ∩ A)) ∨
    ∃ A, Real V A ∧ Q n A ∧ X ⊆ A

/-- The set of the numbers whose singletons belong to a family. -/
def one (S : Set (Finset ℕ)) : Set ℕ := {i | insert i ∅ ∈ S}

/-- The family of the singletons of the elements of a set. -/
def singles (X : Set ℕ) : Set (Finset ℕ) := {s | ∃ i, i ∈ X ∧ s = insert i ∅}

/-- The singletons determine the set. -/
@[simp] theorem one_singles (X : Set ℕ) : one (singles X) = X := by
  ext i
  simp [one, singles]

/-- The set given by a definable family is definable. -/
theorem sterm_one {S : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (h : STerm V S) :
    STerm V fun ρ ↦ one (S ρ) := by
  unfold one
  rdef [h]

/-- The family of singletons of a set of the model is in the model. -/
theorem real_singles {X : Set ℕ} (h : Real V X) : Real V (singles X) := by
  refine STerm.real ?_
  unfold singles
  rdef

/-- Finite unions of sets of the model have complements in the model. -/
theorem real_compl_sUnion {F : Set (Set ℕ)} (hf : F.Finite) (h : ∀ A ∈ F, Real V A) :
    Real V (⋃₀ F)ᶜ := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    refine STerm.real (T := (⋃₀ ∅)ᶜ) ?_
    have h : STerm V fun _ ↦ {i : ℕ | i = i} := by rdef
    simpa using h
  | @insert A F _ _ ih =>
    have h1 := ih fun B hB ↦ h B (mem_insert_of_mem _ hB)
    have h2 := h A (mem_insert _ _)
    rw [sUnion_insert, compl_union]
    refine STerm.real ?_
    rdef

section Recursion

variable (hP : Positivity P)
  (had : ∀ n A B, Real V A → Real V B → Q n A → Q n B → A ≠ B → (A ∩ B).Finite)
  (hw : ∀ F : Set (Set ℕ), F.Finite → (∀ A ∈ F, Real V A ∧ ∃ n, Q n A) → P (⋃₀ F)ᶜ)

include hP in
/-- Outside each finite union there are sets which deal with a given number of rows. -/
theorem exists_handles {D : Set ℕ} (hD : Real V D) (h : P D) (j : ℕ) :
    ∃ X, Real V X ∧ Handles V P Q j X D := by
  have key : ∀ j, ∃ X, Real V X ∧ X ⊆ D ∧ P X ∧
      ∀ n < j, (∀ A, Real V A → Q n A → ¬ P (X ∩ A)) ∨ ∃ A, Real V A ∧ Q n A ∧ X ⊆ A := by
    intro j
    induction j with
    | zero => exact ⟨D, hD, subset_rfl, h, fun n hn ↦ absurd hn n.not_lt_zero⟩
    | succ j ih =>
      obtain ⟨X, hX, hXD, hXP, hXj⟩ := ih
      by_cases hA : ∃ A, Real V A ∧ Q j A ∧ P (X ∩ A)
      · obtain ⟨A, hA, hQ, hXA⟩ := hA
        refine ⟨X ∩ A, STerm.real (by rdef), inter_subset_left.trans hXD, hXA, fun n hn ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
        · refine (hXj n hn).imp (fun h B hB hQ h' ↦ h B hB hQ (hP.mono h'
            (inter_subset_inter_left _ inter_subset_left))) ?_
          exact fun ⟨B, hB, hQ, h⟩ ↦ ⟨B, hB, hQ, inter_subset_left.trans h⟩
        · exact .inr ⟨A, hA, hQ, inter_subset_right⟩
      · push Not at hA
        refine ⟨X, hX, hXD, hXP, fun n hn ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
        exacts [hXj n hn, .inl hA]
  obtain ⟨X, hX, h1, h2, h3⟩ := key (j + 1)
  exact ⟨X, hX, h1, h2, fun n hn ↦ h3 n (Nat.lt_succ_of_le hn)⟩

include hP had hw in
/-- **Test sequences.** There is a sequence of positive sets in the model such that each member of
the family has a small intersection with all but finitely many of them. -/
theorem exists_tests (hPd : DefinablePred V fun ρ ↦ P (rd ℕ (ρ 0)))
    (hQd : DefinablePred V fun ρ ↦ Q (de ℕ (ρ 0)) (rd ℕ (ρ 1))) :
    ∃ T : ℕ → Set ℕ, (DefinablePred V fun ρ ↦ de ℕ (ρ 0) ∈ T (de ℕ (ρ 1))) ∧ (∀ j, P (T j)) ∧
      ∀ n A, Real V A → Q n A → ∃ k, ∀ j ≥ k, ¬ P (T j ∩ A) := by
  -- The members of the first rows containing a set.
  let B (n : ℕ) (X : Set ℕ) : Set ℕ := {i | ∃ m, m ≤ n ∧ ∃ A, Real V A ∧ Q m A ∧ X ⊆ A ∧ i ∈ A}
  let R (n : ℕ) (p q : Pre) : Prop := one q.S = one p.S ∩ (B n (one p.Z))ᶜ ∧
    ((∃ X, Real V X ∧ Handles V P Q (n + 1) X (one q.S)) →
      Handles V P Q (n + 1) (one q.Z) (one q.S))
  have hB {t : (ℕ → ZFSet.{u}) → ℕ} {T : (ℕ → ZFSet.{u}) → Set ℕ} (ht : Term V t)
      (hT : STerm V T) : STerm V fun ρ ↦ B (t ρ) (T ρ) := by
    simp only [B]
    rdef [ht, hT, app_nat_real hQd]
  have hH {t : (ℕ → ZFSet.{u}) → ℕ} {T S : (ℕ → ZFSet.{u}) → Set ℕ} (ht : Term V t)
      (hT : STerm V T) (hS : STerm V S) :
      DefinablePred V fun ρ ↦ Handles V P Q (t ρ) (T ρ) (S ρ) := by
    unfold Handles
    rdef [ht, hT, hS, app_nat_real hQd, app_real hPd]
  have hR : DefinablePred V fun ρ ↦ R (de ℕ (ρ 0)) (dp (ρ 1)) (dp (ρ 2)) := by
    have h : DefinablePred V fun ρ ↦ (one (dp (ρ 2)).S ⊆
        one (dp (ρ 1)).S ∩ (B (de ℕ (ρ 0)) (one (dp (ρ 1)).Z))ᶜ ∧
        one (dp (ρ 1)).S ∩ (B (de ℕ (ρ 0)) (one (dp (ρ 1)).Z))ᶜ ⊆ one (dp (ρ 2)).S) ∧
        ((∃ X, Real V X ∧ Handles V P Q (de ℕ (ρ 0) + 1) X (one (dp (ρ 2)).S)) →
          Handles V P Q (de ℕ (ρ 0) + 1) (one (dp (ρ 2)).Z) (one (dp (ρ 2)).S)) := by
      pdef [hB, hH, sterm_one]
    exact h.of_iff fun ρ _ ↦ and_congr_left fun _ ↦ subset_antisymm_iff.symm
  have hfull : Real V (univ : Set ℕ) := by
    have := real_compl_sUnion (V := V) (F := ∅) finite_empty fun _ h ↦ h.elim
    simpa using this
  have hpuniv : P univ := by simpa using hw ∅ finite_empty fun _ h ↦ h.elim
  obtain ⟨X₀, hX₀, hX₀'⟩ := exists_handles (Q := Q) hP hfull hpuniv 0
  obtain ⟨p, h0, hp, hpR, hpt⟩ := exists_seq (N := V) (𝒳 := fun _ ↦ True) (.prop' _) (R := R) hR
    (a := ⟨singles X₀, singles univ⟩) ⟨real_singles hX₀, real_singles hfull⟩ trivial
    fun n p hp _ ↦ by
      have hD : Real V (one p.S ∩ (B n (one p.Z))ᶜ) := by
        refine STerm.real ?_
        have h1 : STerm V fun _ ↦ p.S := .const hp.S
        have h2 : STerm V fun _ ↦ p.Z := .const hp.Z
        rdef [hB, sterm_one, h1, h2]
      by_cases h : ∃ X, Real V X ∧ Handles V P Q (n + 1) X (one p.S ∩ (B n (one p.Z))ᶜ)
      · obtain ⟨X, hX, h⟩ := h
        exact ⟨⟨singles X, singles _⟩, ⟨real_singles hX, real_singles hD⟩, trivial,
          one_singles _, fun _ ↦ by simpa using h⟩
      · exact ⟨⟨p.Z, singles _⟩, ⟨hp.Z, real_singles hD⟩, trivial, one_singles _, fun h' ↦
          (h (by simpa using h')).elim⟩
  have hinv : ∀ n, (∃ F : Set (Set ℕ), F.Finite ∧ (∀ A ∈ F, Real V A ∧ ∃ n, Q n A) ∧
      one (p n).S = (⋃₀ F)ᶜ) ∧ Handles V P Q n (one (p n).Z) (one (p n).S) := by
    intro n
    induction n with
    | zero =>
      rw [h0]
      exact ⟨⟨∅, finite_empty, fun _ h ↦ h.elim, by simp⟩, by simpa using hX₀'⟩
    | succ n ih =>
      obtain ⟨⟨F, hf, hF, hD⟩, hT⟩ := ih
      obtain ⟨h1, h2⟩ := hpR n
      let G : Set (Set ℕ) := ⋃ m ∈ Iic n, {A | Real V A ∧ Q m A ∧ one (p n).Z ⊆ A}
      have hG : G.Finite := (finite_Iic n).biUnion fun m _ ↦ Set.Subsingleton.finite
        fun A hA A' hA' ↦ by_contra fun hne ↦ hP.infinite hT.2.1
          ((had m A A' hA.1 hA'.1 hA.2.1 hA'.2.1 hne).subset (subset_inter hA.2.2 hA'.2.2))
      have hFG : ∀ A ∈ F ∪ G, Real V A ∧ ∃ n, Q n A := by
        rintro A (hA | hA)
        · exact hF A hA
        · obtain ⟨m, -, hA⟩ := mem_iUnion₂.mp hA
          exact ⟨hA.1, m, hA.2.1⟩
      have hD' : one (p (n + 1)).S = (⋃₀ (F ∪ G))ᶜ := by
        rw [h1, hD, sUnion_union, compl_union]
        congr 2
        ext i
        simp only [B, G, mem_ofPred_eq, mem_sUnion, mem_iUnion, mem_Iic, exists_prop]
        constructor
        · rintro ⟨m, hm, A, h1, h2, h3, h4⟩
          exact ⟨A, ⟨m, hm, h1, h2, h3⟩, h4⟩
        · rintro ⟨A, ⟨m, hm, h1, h2, h3⟩, h4⟩
          exact ⟨m, hm, A, h1, h2, h3, h4⟩
      refine ⟨⟨F ∪ G, hf.union hG, hFG, hD'⟩, h2 ?_⟩
      rw [hD']
      exact exists_handles hP (real_compl_sUnion (hf.union hG) fun A hA ↦ (hFG A hA).1)
        (hw _ (hf.union hG) hFG) _
  refine ⟨fun j ↦ one (p j).Z, ?_, fun j ↦ (hinv j).2.2.1, fun n A hA hQ ↦ ?_⟩
  · have h : PTerm V fun ρ ↦ p (de ℕ (ρ 1)) := PTerm.at hpt (.ofDef (.var 1))
    unfold one
    rdef [h]
  by_cases h : ∃ j ≥ n, one (p j).Z ⊆ A
  · obtain ⟨j, hj, hjA⟩ := h
    have hdis : ∀ i ≥ j + 1, one (p i).S ∩ A = ∅ := fun i hi ↦ by
      induction i, hi using Nat.le_induction with
      | base =>
        rw [(hpR j).1]
        exact eq_empty_of_forall_notMem fun a ⟨⟨_, h⟩, ha⟩ ↦ h ⟨n, hj, A, hA, hQ, hjA, ha⟩
      | succ i _ ih =>
        rw [(hpR i).1]
        exact subset_empty_iff.mp (ih ▸ inter_subset_inter_left _ inter_subset_left)
    refine ⟨j + 1, fun i hi hp ↦ hP.infinite hp ?_⟩
    rw [subset_empty_iff.mp ((inter_subset_inter_left A (hinv i).2.1).trans (hdis i hi).subset)]
    exact finite_empty
  · push Not at h
    refine ⟨n, fun j hj hp ↦ ?_⟩
    rcases (hinv j).2.2.2 n hj with h' | ⟨A', hA', hQ', hs⟩
    · exact h' A hA hQ hp
    · have hne : A' ≠ A := fun he ↦ h j hj (he ▸ hs)
      exact hP.infinite hp ((had n A' A hA' hA hQ' hQ hne).subset (inter_subset_inter_left _ hs))

end Recursion

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
