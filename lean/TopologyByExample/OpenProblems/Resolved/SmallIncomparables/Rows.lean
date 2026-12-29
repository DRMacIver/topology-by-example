/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Katowice
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010

/-!
# Building countably many towers together

Suppose the subsets of the naturals are covered by `ℵ₁` families, each
of which can be reaped inside any infinite set. At each countable ordinal
take pseudointersections, then reap the current family inside each one.
We can thin the resulting rows in alternation so that different rows are
disjoint, with prescribed gaps between elements in different rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.SmallIncomparables

open PaperOmegaStar (omegaOne_iio_countable omegaOne_countable_bdd)

/-- The first uncountable ordinal as the index set for the recursion. -/
abbrev W := PaperOmegaStar.OmegaOne

/-- One set almost decides membership in each member of the family. -/
def Reaps (A : Set ℕ) (F : Set (Set ℕ)) : Prop :=
  ∀ B ∈ F, A ⊆* B ∨ A ⊆* Bᶜ

/-- Each set of numbers occurs on some level, and each level can be
reaped inside any infinite set. -/
def Levels (F : W → Set (Set ℕ)) : Prop :=
  (∀ B, ∃ a, B ∈ F a) ∧ ∀ a, ∀ A : Set ℕ, A.Infinite →
    ∃ B ⊆ A, B.Infinite ∧ Reaps B (F a)

/-- Separate the rows even after allowing the prescribed amount of growth. -/
def Spaced (d : ℕ → ℕ) (B : ℕ → Set ℕ) : Prop :=
  ∀ i j, i ≠ j → ∀ x ∈ B i, ∀ y ∈ B j, d x < y ∨ d y < x

theorem interleave (d : ℕ → ℕ) (A : ℕ → Set ℕ) (ha : ∀ i, (A i).Infinite) :
    ∃ B : ℕ → Set ℕ, (∀ i, B i ⊆ A i ∧ (B i).Infinite) ∧ Spaced d B := by
  choose g hg hlt using fun i n ↦ (ha i).exists_gt n
  let f : ℕ → ℕ := Nat.rec (g (Nat.unpair 0).1 0)
    (fun n x ↦ g (Nat.unpair (n + 1)).1 (max x (d x)))
  have h (n) : max (f n) (d (f n)) < f (n + 1) := hlt _ _
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ (le_max_left _ _).trans_lt (h n)
  have gap (m n : ℕ) (hmn : m < n) : d (f m) < f n :=
    ((le_max_right _ _).trans_lt (h m)).trans_le (hf.monotone hmn)
  let B (i : ℕ) := range fun k ↦ f (Nat.pair i k)
  refine ⟨B, fun i ↦ ⟨range_subset_iff.mpr fun k ↦ ?_, infinite_range_of_injective ?_⟩, ?_⟩
  · have hv (n) : f n ∈ A (Nat.unpair n).1 := by
      cases n <;> exact hg _ _
    simpa only [Nat.unpair_pair] using hv (Nat.pair i k)
  · intro m n he
    have hmn := congrArg Nat.unpair (hf.injective he)
    simpa using hmn
  · rintro i j hij _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    rcases lt_trichotomy (Nat.pair i m) (Nat.pair j n) with h | h | h
    · exact Or.inl (gap _ _ h)
    · exact (hij (by simpa using congrArg (fun x ↦ (Nat.unpair x).1) h)).elim
    · exact Or.inr (gap _ _ h)

/-- Countably many towers simultaneously deciding a level and spaced apart at each step. -/
structure Rows (F : W → Set (Set ℕ)) (d : W → ℕ → ℕ) (T : W → ℕ → Set ℕ) : Prop where
  inf : ∀ a i, (T a i).Infinite
  mono : ∀ a b, a < b → ∀ i, T b i ⊆* T a i
  reaps : ∀ a i, Reaps (T a i) (F a)
  spaced : ∀ a, Spaced (d a) (T a)

theorem rows {F : W → Set (Set ℕ)} (h : Levels F) (d : W → ℕ → ℕ) :
    ∃ T, Rows F d T := by
  classical
  let chooseNext (a : W) (t : ∀ b < a, ℕ → Set ℕ) (B : ℕ → Set ℕ) :=
    (∀ i, (B i).Infinite ∧ Reaps (B i) (F a) ∧ ∀ b (hb : b < a), B i ⊆* t b hb i) ∧
      Spaced (d a) B
  let next (a : W) (t : ∀ b < a, ℕ → Set ℕ) :=
    if hs : ∃ B, chooseNext a t B then hs.choose else fun _ ↦ ∅
  let T : W → ℕ → Set ℕ := wellFounded_lt.fix next
  have spec (a) : chooseNext a (fun b _ ↦ T b) (T a) := by
    induction a using WellFounded.induction (wellFounded_lt (α := W)) with
    | h a ih =>
      have hi (i : ℕ) : ∃ A : Set ℕ, A.Infinite ∧ Reaps A (F a) ∧
          ∀ b < a, A ⊆* T b i := by
        have : Countable (Iio a) := (omegaOne_iio_countable a).to_subtype
        obtain ⟨P, hp, hp'⟩ := exists_infinite_forall_almostSubset
          (T := fun b : Iio a ↦ T b i) (fun b ↦ ((ih _ (mem_Iio.mp b.property)).1 i).1) (by
            intro b c hbc
            rcases hbc.eq_or_lt with rfl | hlt
            · exact AlmostSubset.rfl
            · exact ((ih _ (mem_Iio.mp c.property)).1 i).2.2 _ hlt)
        obtain ⟨A, ha, ha', hr⟩ := h.2 a P hp
        exact ⟨A, ha', hr, fun b hb ↦ AlmostSubset.subset_trans ha (hp' ⟨b, hb⟩)⟩
      choose A hi hr hs using hi
      obtain ⟨B, hb, hg⟩ := interleave (d a) _ hi
      have hex : ∃ B, chooseNext a (fun b _ ↦ T b) B := by
        refine ⟨B, fun i ↦ ⟨(hb i).2, fun C hc ↦ ?_,
          fun b hba ↦ AlmostSubset.subset_trans (hb i).1 (hs i _ hba)⟩, hg⟩
        exact (hr i C hc).imp (AlmostSubset.subset_trans (hb i).1)
          (AlmostSubset.subset_trans (hb i).1)
      have he : T a = next a (fun b _ ↦ T b) := wellFounded_lt.fix_eq next a
      rw [he, show next a (fun b _ ↦ T b) = hex.choose from dite_eq_left hex]
      exact hex.choose_spec
  exact ⟨T, fun a i ↦ ((spec a).1 i).1, fun a b hab i ↦ ((spec b).1 i).2.2 a hab,
    fun a i ↦ ((spec a).1 i).2.1, fun a ↦ (spec a).2⟩

end TopologyByExample.OpenProblems.Resolved.SmallIncomparables
