/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.OpenProblems.Resolved.SplittingFunctions

/-!
# Partial sets of natural numbers with infinite complement of the domain

Consider pairs of sets of natural numbers, a domain whose complement is infinite and a set which
matters only on the domain, and compare them modulo finite sets. Every increasing sequence of such
pairs has an upper bound. We also show that in a preorder with this property there is, for any
`ω₁` cofinal sets, an increasing `ω₁`-sequence which meets all of them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.AlmostExtensions

/-- In a preorder in which increasing sequences are bounded there is an increasing `ω₁`-sequence
which meets given cofinal sets. -/
theorem exists_monotone {P : Type*} [Preorder P] [Nonempty P]
    (hP : ∀ f : ℕ → P, Monotone f → ∃ q, ∀ n, f n ≤ q) (D : OmegaOne → Set P)
    (hD : ∀ ξ, ∀ q, ∃ q' ∈ D ξ, q ≤ q') : ∃ s : OmegaOne → P, Monotone s ∧ ∀ ξ, s ξ ∈ D ξ := by
  classical
  let step (ξ : OmegaOne) (r : ∀ η, η < ξ → P) : P :=
    if h : ∃ q ∈ D ξ, ∀ η hη, r η hη ≤ q then h.choose else Classical.arbitrary P
  let s : OmegaOne → P := wellFounded_lt.fix step
  have hs (ξ : OmegaOne) : s ξ = step ξ fun η _ ↦ s η := wellFounded_lt.fix_eq step ξ
  have key (ξ : OmegaOne) : s ξ ∈ D ξ ∧ ∀ η < ξ, s η ≤ s ξ := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      have h : ∃ q ∈ D ξ, ∀ η, η < ξ → s η ≤ q := by
        obtain hempty | hne := (Iio ξ).eq_empty_or_nonempty
        · obtain ⟨q, hq, -⟩ := hD ξ (Classical.arbitrary P)
          exact ⟨q, hq, fun η hη ↦ (hempty.subset hη).elim⟩
        obtain ⟨e, he⟩ := (OmegaOne.countable_Iio ξ).exists_eq_range hne
        have hlt (n : ℕ) : e n < ξ := he.symm.subset (mem_range_self n)
        obtain ⟨q, hq⟩ := hP (fun n ↦ s (partialSups e n)) (monotone_nat_of_le_succ fun n ↦ by
          rcases ((partialSups e).monotone n.le_succ).eq_or_lt with h | h
          · exact (congrArg s h).le
          · refine (ih _ ?_).2 _ h
            exact (partialSups_iff_forall (· < ξ) sup_lt_iff).mpr fun i _ ↦ hlt i)
        obtain ⟨q', hq', hqq'⟩ := hD ξ q
        refine ⟨q', hq', fun η hη ↦ ?_⟩
        obtain ⟨n, rfl⟩ := he.subset hη
        refine le_trans ?_ ((hq n).trans hqq')
        rcases (le_partialSups e n).eq_or_lt with h | h
        · exact (congrArg s h).le
        · refine (ih _ ?_).2 _ h
          exact (partialSups_iff_forall (· < ξ) sup_lt_iff).mpr fun i _ ↦ hlt i
      rw [hs ξ]
      simp only [step]
      rw [dite_eq_left h]
      exact h.choose_spec
  refine ⟨s, fun η ξ h ↦ ?_, fun ξ ↦ (key ξ).1⟩
  rcases h.eq_or_lt with rfl | h
  exacts [le_rfl, (key ξ).2 η h]

/-- A set of natural numbers, considered on a domain with infinite complement. -/
structure Partial where
  /-- The domain. -/
  dom : Set ℕ
  /-- The set, considered only on the domain. -/
  val : Set ℕ
  /-- The complement of the domain is infinite. -/
  infinite_compl : domᶜ.Infinite

/-- A set `A` extends `p` if it agrees with `p` on the domain up to finitely many elements. -/
def Partial.Extends (p : Partial) (A : Set ℕ) : Prop := {n ∈ p.dom | ¬(n ∈ A ↔ n ∈ p.val)}.Finite

/-- Extension modulo finite sets. -/
instance instPreorderPartial : Preorder Partial where
  le p q := (p.dom \ q.dom).Finite ∧ p.Extends q.val
  le_refl p := ⟨by simp, by simp [Partial.Extends]⟩
  le_trans p q r h1 h2 := by
    refine ⟨(h1.1.union h2.1).subset fun n hn ↦ ?_, ((h1.1.union h1.2).union h2.2).subset ?_⟩
    · by_cases h : n ∈ q.dom
      exacts [.inr ⟨h, hn.2⟩, .inl ⟨hn.1, h⟩]
    · rintro n ⟨hn, hne⟩
      by_cases h : n ∈ q.dom
      · by_cases h' : n ∈ q.val ↔ n ∈ p.val
        · exact .inr ⟨h, fun h'' ↦ hne (h''.trans h')⟩
        · exact .inl (.inr ⟨hn, h'⟩)
      · exact .inl (.inl ⟨hn, h⟩)

instance instNonemptyPartial : Nonempty Partial := ⟨⟨∅, ∅, by simpa using infinite_univ⟩⟩

theorem Partial.Extends.of_le {p q : Partial} (h : p ≤ q) {A : Set ℕ} (hA : q.Extends A) :
    p.Extends A := by
  refine ((h.1.union h.2).union hA).subset ?_
  rintro n ⟨hn, hne⟩
  by_cases h : n ∈ q.dom
  · by_cases h' : n ∈ q.val ↔ n ∈ p.val
    · exact .inr ⟨h, fun h'' ↦ hne (h''.trans h')⟩
    · exact .inl (.inr ⟨hn, h'⟩)
  · exact .inl (.inl ⟨hn, h⟩)

/-- Every increasing sequence of partial sets has an upper bound. -/
theorem Partial.exists_bound (f : ℕ → Partial) (hf : Monotone f) : ∃ q, ∀ n, f n ≤ q := by
  classical
  have hinf (n : ℕ) : (⋃ i ≤ n, (f i).dom)ᶜ.Infinite := by
    intro h
    have h2 : (⋃ i ∈ Iic n, (f i).dom \ (f n).dom).Finite :=
      (finite_Iic n).biUnion fun i hi ↦ (hf hi).1
    refine (f n).infinite_compl ((h.union h2).subset fun j hj ↦ ?_)
    by_cases h3 : j ∈ ⋃ i ≤ n, (f i).dom
    · obtain ⟨i, hi, hji⟩ := mem_iUnion₂.mp h3
      exact .inr (mem_biUnion (mem_Iic.mpr hi) ⟨hji, hj⟩)
    · exact .inl h3
  obtain ⟨x, hx, hxn⟩ := SplittingFunctions.exists_representatives _ hinf
  let q : Partial :=
    ⟨(range x)ᶜ, {j | ∃ n, j ∈ (f n).dom ∧ (∀ i < n, j ∉ (f i).dom) ∧ j ∈ (f n).val}, by
      rw [compl_compl]
      exact infinite_range_of_injective hx⟩
  refine ⟨q, fun n ↦ ⟨((finite_Iio n).image x).subset ?_, ?_⟩⟩
  · rintro j ⟨hj, hjx⟩
    obtain ⟨i, rfl⟩ := not_not.mp hjx
    refine ⟨i, mem_Iio.mpr (not_le.mp fun h ↦ hxn i ?_), rfl⟩
    exact mem_iUnion₂.mpr ⟨n, h, hj⟩
  · have h2 : (⋃ i ∈ Iic n, {j ∈ (f i).dom | ¬(j ∈ (f n).val ↔ j ∈ (f i).val)}).Finite :=
      (finite_Iic n).biUnion fun i hi ↦ (hf hi).2
    refine h2.subset ?_
    rintro j ⟨hj, hne⟩
    have hex : ∃ i, j ∈ (f i).dom := ⟨n, hj⟩
    have hle : Nat.find hex ≤ n := Nat.find_min' hex hj
    refine mem_biUnion (mem_Iic.mpr hle) ⟨Nat.find_spec hex, fun h ↦ hne ?_⟩
    rw [h]
    constructor
    · rintro ⟨i, hi, hmin, hv⟩
      rwa [(Nat.find_eq_iff hex).mpr ⟨hi, fun k hk ↦ hmin k hk⟩]
    · exact fun hv ↦ ⟨Nat.find hex, Nat.find_spec hex, fun i hi ↦ Nat.find_min hex hi, hv⟩

end TopologyByExample.OpenProblems.Resolved.AlmostExtensions
