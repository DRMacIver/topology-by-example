/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerLevels

/-!
# Alternating countable operations

Miller's hierarchy alternates between unions and intersections on a family
of subsets. If the initial family is a Boolean algebra, compare it to the
additive hierarchy of countable unions of complements.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Extended by Codex (GPT-6, OpenAI's AI model) under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Miller

variable {X : Type*} {R : Set (Set X)}

/-- The two extreme sets belong to the family. -/
structure ContainsEnds (D : Set (Set X)) : Prop where
  empty : ∅ ∈ D
  univ : Set.univ ∈ D

/-- A Boolean algebra contains its two extreme sets. -/
theorem Algebra.containsEnds (h : Algebra R) : ContainsEnds R := ⟨h.empty, h.univ⟩

/-- Unions with the specified index set. -/
def unions (J : Type*) (R : Set (Set X)) : Set (Set X) :=
  {A | ∃ f : J → Set X, (∀ i, f i ∈ R) ∧ A = ⋃ i, f i}

/-- Intersections with the specified index set. -/
def inters (J : Type*) (R : Set (Set X)) : Set (Set X) :=
  {A | ∃ f : J → Set X, (∀ i, f i ∈ R) ∧ A = ⋂ i, f i}

/-- Closure under countable unions and intersections. -/
def CountablyClosed (R : Set (Set X)) : Prop :=
  ∀ f : ℕ → Set X, (∀ k, f k ∈ R) → (⋃ k, f k) ∈ R ∧ (⋂ k, f k) ∈ R

/-- The alternating hierarchy starts with unions at the first step. -/
def alt (R : Set (Set X)) (n : ℕ) : Set (Set X) :=
  Nat.rec (motive := fun _ => Set (Set X)) R
    (fun k F => if k % 2 = 0 then unions ℕ F else inters ℕ F) n

/-- The family generated in finitely many steps. -/
def finiteLevels (R : Set (Set X)) : Set (Set X) := ⋃ n, alt R n

/-- At even indices take unions, at odd indices intersections. -/
theorem alt_succ (R : Set (Set X)) (n : ℕ) :
    alt R (n + 1) = if n % 2 = 0 then unions ℕ (alt R n) else inters ℕ (alt R n) := rfl

/-- The alternating levels increase, by taking constant sequences. -/
theorem alt_mono (R : Set (Set X)) : Monotone (alt R) := by
  apply monotone_nat_of_le_succ
  intro n A hA
  rw [alt_succ]
  split <;> exact ⟨fun _ ↦ A, fun _ ↦ hA, by ext x; simp⟩

/-- The family generated in finitely many steps contains the initial family. -/
theorem subset_finiteLevels (R : Set (Set X)) : R ⊆ finiteLevels R :=
  fun _ h ↦ mem_iUnion.mpr ⟨0, h⟩

/-- The finite stages lie in every countably closed extension. -/
theorem finiteLevels_min {S : Set (Set X)} (h : R ⊆ S) (hc : CountablyClosed S) :
    finiteLevels R ⊆ S := by
  apply iUnion_subset
  intro n
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [alt_succ]
    split
    · rintro _ ⟨f, hf, rfl⟩
      exact (hc f (fun i ↦ ih (hf i))).1
    · rintro _ ⟨f, hf, rfl⟩
      exact (hc f (fun i ↦ ih (hf i))).2

/-- Each alternating stage still contains the two extreme sets. -/
theorem ContainsEnds.alt (h : ContainsEnds R) (n : ℕ) : ContainsEnds (Miller.alt R n) :=
  ⟨alt_mono R (Nat.zero_le n) h.empty, alt_mono R (Nat.zero_le n) h.univ⟩

/-- Both extreme sets survive in the union of the alternating stages. -/
theorem ContainsEnds.finiteLevels (h : ContainsEnds R) : ContainsEnds (Miller.finiteLevels R) :=
  ⟨subset_finiteLevels R h.empty, subset_finiteLevels R h.univ⟩

/-- At even indices take the dual class, at odd indices the additive class. -/
theorem alt_iff (h : Algebra R) (n : ℕ) (A : Set X) :
    A ∈ alt R n ↔ (if n % 2 = 0 then Aᶜ else A) ∈ Lev R n := by
  induction n generalizing A with
  | zero =>
    change A ∈ R ↔ Aᶜ ∈ R
    exact ⟨fun ha ↦ h.compl ha, fun ha ↦ by simpa using h.compl ha⟩
  | succ n ih =>
    by_cases e : n % 2 = 0
    · have o : (n + 1) % 2 ≠ 0 := by omega
      rw [alt_succ, ite_eq_left e, ite_eq_right o, Lev]
      constructor
      · rintro ⟨f, hf, rfl⟩
        refine ⟨(fun i ↦ (f i)ᶜ), ?_, by simp⟩
        intro i
        simpa only [ite_eq_left e] using (ih _).mp (hf i)
      · rintro ⟨f, hf, rfl⟩
        refine ⟨(fun i ↦ (f i)ᶜ), ?_, rfl⟩
        intro i
        apply (ih _).mpr
        simpa only [ite_eq_left e, compl_compl] using hf i
    · have o : (n + 1) % 2 = 0 := by omega
      rw [alt_succ, ite_eq_right e, ite_eq_left o, Lev]
      constructor
      · rintro ⟨f, hf, rfl⟩
        refine ⟨f, ?_, compl_iInter f⟩
        intro i
        simpa only [ite_eq_right e] using (ih _).mp (hf i)
      · rintro ⟨f, hf, he⟩
        refine ⟨f, ?_, compl_injective (he.trans (compl_iInter f).symm)⟩
        intro i
        apply (ih _).mpr
        simpa only [ite_eq_right e] using hf i

/-- If an additive level is closed under complement, both conventions give the same level. -/
theorem alt_eq_lev (h : Algebra R) {n : ℕ} (hc : ∀ A ∈ Lev R n, Aᶜ ∈ Lev R n) :
    alt R n = Lev R n := by
  ext A
  rw [alt_iff h]
  split
  · exact ⟨fun ha ↦ by simpa only [compl_compl] using hc _ ha, hc A⟩
  · rfl

end TopologyByExample.Miller
