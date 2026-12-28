/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockOrder
public import TopologyByExample.OpenProblems.Resolved.Promises
public import TopologyByExample.OpenProblems.Resolved.TowerCH
import TopologyByExample.OpenProblems.Resolved.SplitConstruction

/-!
# Two towers of sets of natural numbers

Under the continuum hypothesis we build two descending sequences of block sequences of length `ℵ₁`.
At every stage one of the following tasks is done: a sequence of open families is uniformized along
one of the two sequences, a given infinite set is not almost contained in the unions, or infinitely
many intervals of a given family are separated by the unions of the two sequences. The sets that are
almost equal to the unions form two towers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BlockSequences

/-- The indicator function of a set of natural numbers. -/
noncomputable def char (t : Set ℕ) (n : ℕ) : Bool := by
  classical
  exact decide (n ∈ t)

theorem char_eq_true {t : Set ℕ} {n : ℕ} : char t n = true ↔ n ∈ t := by simp [char]

/-- The family of sets with indicator function in a set of points of the Cantor space. -/
def fam (U : Set (ℕ → Bool)) : Set (Set ℕ) := {t | char t ∈ U}

theorem prefixOpen_fam {U : Set (ℕ → Bool)} (hU : IsOpen U) : PrefixOpen (fam U) := by
  intro t ht
  obtain ⟨l, hl⟩ := SplitPromises.isOpen_iff_prefix.mp hU _ ht
  refine ⟨l, fun t' h ↦ hl _ fun n hn ↦ ?_⟩
  rw [Bool.eq_iff_iff, char_eq_true, char_eq_true]
  exact h n hn

theorem countable_same (t₀ : Set ℕ) : {t | Same t t₀}.Countable := by
  classical
  refine (countable_range fun p : Finset ℕ × ℕ ↦ (↑p.1 ∪ {m | m ∈ t₀ ∧ p.2 ≤ m} : Set ℕ)).mono ?_
  intro t ht
  obtain ⟨M, hM⟩ := eventually_atTop.mp ht
  refine ⟨((Finset.range M).filter (· ∈ t), M), ?_⟩
  ext m
  rcases lt_or_ge m M with h | h
  · simp [h, h.not_ge]
  · simp [h, h.not_gt, hM m h]

/-- A subsequence of open sets that is uniform for a collection of sets of natural numbers and along
a block sequence. -/
structure Uniform (U : ℕ → Set (ℕ → Bool)) (S : Set (Set ℕ)) (y z : ℕ → Finset ℕ) (n : ℕ → ℕ) :
    Prop where
  block : IsBlock z
  mono : StrictMono n
  old : ∀ t ∈ S, ∀ᶠ j in atTop, t ∈ fam (U (n j))
  new : ∀ s : Set ℕ, s.Infinite → ∀ t, Same t (uni z s) →
    (∀ᶠ j in atTop, t ∈ fam (U (n j))) ∨ ∀ᶠ j in atTop, (t ∈ fam (U (n j)) ↔ j ∈ s)
  below : Below y (merge z)

/-- The tasks. -/
abbrev Task := (Bool × (ℕ → Opens (ℕ → Bool))) ⊕ Set ℕ ⊕ Set (ℕ × ℕ)

/-- A pair of block sequences does a task, relative to the sets that belong to earlier stages. -/
def Does (old : Bool → Set (Set ℕ)) (y : Bool → ℕ → Finset ℕ) : Task → Prop
  | .inl q => (∃ F : Set (Set ℕ), F.Finite ∧ F ⊆ old q.1 ∪ {t | Same t (tot (y q.1))} ∧
        ¬{n | ∀ t ∈ F, t ∈ fam (q.2 n : Set (ℕ → Bool))}.Infinite) ∨
      ∃ z n, Uniform (fun n ↦ (q.2 n : Set (ℕ → Bool))) (old q.1) (y q.1) z n
  | .inr (.inl P) => P.Infinite → ∀ c, ¬∀ᶠ m in atTop, m ∈ P → m ∈ tot (y c)
  | .inr (.inr W) => (∀ m, {p ∈ W | p.1 = m}.Finite) →
      (∃ c, ¬{p ∈ W | Meets (tot (y c)) p}.Infinite) ∨
        ∀ c, {p ∈ W | Meets (tot (y c)) p ∧ ¬Meets (tot (y !c)) p}.Infinite

/-- Every task can be done below every pair of block sequences. -/
theorem exists_does {old : Bool → Set (Set ℕ)} (hold : ∀ c, (old c).Countable)
    {y₀ : Bool → ℕ → Finset ℕ} (hy₀ : ∀ c, IsBlock (y₀ c)) (q : Task) :
    ∃ y : Bool → ℕ → Finset ℕ, (∀ c, IsBlock (y c)) ∧ (∀ c, Below (y c) (y₀ c)) ∧ Does old y q := by
  rcases q with ⟨c, U⟩ | P | W
  · by_cases h : ∀ F : Set (Set ℕ), F.Finite → F ⊆ old c ∪ {t | Same t (tot (y₀ c))} →
        {n | ∀ t ∈ F, t ∈ fam (U n : Set (ℕ → Bool))}.Infinite
    · obtain ⟨z, n, hz, hzy, hn, h1, h2⟩ := exists_uniform (hy₀ c)
        ((hold c).union (countable_same _)) (fun t ht ↦ .inr ht)
        (fun n ↦ prefixOpen_fam (U n).isOpen) h
      refine ⟨Function.update y₀ c (merge z), fun d ↦ ?_, fun d ↦ ?_, .inr ⟨z, n, hz, hn,
        fun t ht ↦ h1 t (.inl ht), h2, ?_⟩⟩
      · by_cases hd : d = c
        · subst hd
          rw [Function.update_self]
          exact hz.merge
        · rw [Function.update_of_ne hd]
          exact hy₀ d
      · by_cases hd : d = c
        · subst hd
          rw [Function.update_self]
          refine .of_forall fun j ↦ ?_
          obtain ⟨E, hE⟩ := hzy (2 * j)
          obtain ⟨E', hE'⟩ := hzy (2 * j + 1)
          exact ⟨E ∪ E', by rw [merge, hE, hE', Finset.union_biUnion]⟩
        · rw [Function.update_of_ne hd]
          exact .refl _
      · simp only [Function.update_self]
        exact .refl _
    · push Not at h
      obtain ⟨F, hF, hFo, hFi⟩ := h
      exact ⟨y₀, hy₀, fun c ↦ .refl _, .inl ⟨F, hF, hFo, not_infinite.mpr hFi⟩⟩
  · by_cases hP : P.Infinite
    · choose y hy hyy hyP using fun c ↦ exists_not_almost_contains (hy₀ c) hP
      exact ⟨y, hy, hyy, fun _ ↦ hyP⟩
    · exact ⟨y₀, hy₀, fun c ↦ .refl _, fun h ↦ (hP h).elim⟩
  · by_cases hW : (∀ m, {p ∈ W | p.1 = m}.Finite) ∧ ∀ c, {p ∈ W | Meets (tot (y₀ c)) p}.Infinite
    · obtain ⟨y, hy, hyy, h⟩ := exists_separated hy₀ hW.1 hW.2
      exact ⟨y, hy, hyy, fun _ ↦ .inr h⟩
    · refine ⟨y₀, hy₀, fun c ↦ .refl _, fun h ↦ .inl ?_⟩
      by_contra! hc
      exact hW ⟨h, hc⟩

/-- A sequence of pairs of block sequences that descends and does all tasks. -/
theorem exists_sequence (hCH : continuum.{0} = aleph 1) :
    ∃ f : OmegaOne → Bool → ℕ → Finset ℕ, (∀ a c, IsBlock (f a c)) ∧
      (∀ a b, b < a → ∀ c, Below (f a c) (f b c)) ∧
      ∀ q : Task, ∃ a, Does (fun c ↦ {t | ∃ b < a, Same t (tot (f b c))}) (f a) q := by
  have hcard : #Task ≤ #OmegaOne := by
    have h1 : #OmegaOne = continuum.{0} := by simp [OmegaOne, hCH]
    have h2 : #(ℕ → Opens (ℕ → Bool)) ≤ continuum := by
      rw [← power_def, mk_nat, ← continuum_power_aleph0]
      exact power_le_power_right SplitPowers.mk_opens_le
    have h3 : #(Set (ℕ × ℕ)) = continuum := by simp
    rw [h1, mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_sum, lift_id, lift_id,
      mk_set_nat, h3]
    refine add_le_of_le aleph0_le_continuum (mul_le_of_le aleph0_le_continuum ?_ h2)
      (add_le_of_le aleph0_le_continuum le_rfl le_rfl)
    exact (mk_le_aleph0 (α := Bool)).trans aleph0_le_continuum
  obtain ⟨e⟩ := hcard
  let task (a : OmegaOne) := Function.invFun e a
  have htask : Function.Surjective task := Function.invFun_surjective e.injective
  obtain ⟨f, hf⟩ := TowerRecursion.exists_transfinite
    (fun (a : OmegaOne) (prev : Iio a → Bool → ℕ → Finset ℕ) (y : Bool → ℕ → Finset ℕ) ↦
      (∀ c, IsBlock (y c)) ∧ (∀ b c, Below (y c) (prev b c)) ∧
        Does (fun c ↦ {t | ∃ b, Same t (tot (prev b c))}) y (task a)) fun a prev hprev ↦ by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    choose y₀ hy₀ hyp using fun c ↦ exists_below (fun b ↦ prev b c) (fun b ↦ (hprev b).1 c)
      fun b b' ↦ by
        rcases lt_trichotomy b.val b'.val with h | h | h
        · exact .inr ((hprev b').2.1 ⟨b.val, h⟩ c)
        · rw [Subtype.ext h]
          exact .inl (.refl _)
        · exact .inl ((hprev b).2.1 ⟨b'.val, h⟩ c)
    obtain ⟨y, hy, hyy, hyd⟩ := exists_does
      (old := fun c ↦ {t | ∃ b, Same t (tot (prev b c))})
      (fun c ↦ by
        rw [ofPred_exists]
        exact countable_iUnion fun b ↦ countable_same _) hy₀ (task a)
    exact ⟨y, hy, fun b c ↦ (hyy c).trans (hy₀ c) (hy c) (hyp c b), hyd⟩
  refine ⟨f, fun a ↦ (hf a).1, fun a b hab ↦ (hf a).2.1 ⟨b, hab⟩, fun q ↦ ?_⟩
  obtain ⟨a, rfl⟩ := htask q
  exact ⟨a, by simpa only [Subtype.exists, mem_Iio, exists_prop] using (hf a).2.2⟩

end TopologyByExample.OpenProblems.Resolved.BlockSequences
