/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RationalCube.Rational
public import TopologyByExample.OpenProblems.Resolved.FinallyDense
import all TopologyByExample.OpenProblems.Resolved.GenericCube
import Mathlib.Analysis.Real.Cardinality
import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# A finally dense embedding of the rational direct sum under CH

At each stage all earlier infinite traces supported on earlier generators
are split by a character. Values on unused generators encode every possible
countable prefix, using the binary coding family of `GenericCube`.

The recursion follows the construction of a generic family in Deklan Webster's `GenericCube`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Function TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RationalCube

/-- The target compact group. -/
abbrev Cube := OmegaOne → UnitAddCircle

/-- A finite list of coordinate requirements, each a basic open arc. -/
abbrev Test := Finset (OmegaOne × Arc)

/-- Satisfying every requirement in a test. -/
def accepts (b : Test) (x : Cube) : Prop := ∀ p ∈ b, x p.1 ∈ p.2.val

/-- The test for a finite set of coordinates with the given open conditions. -/
def test (a : Finset OmegaOne) (u : OmegaOne → Arc) : Test := by
  classical
  exact a.image fun i ↦ (i, u i)

theorem accepts_test (a : Finset OmegaOne) (u : OmegaOne → Arc) (x : Cube) :
    accepts (test a u) x ↔ ∀ i ∈ a, x i ∈ (u i).val := by
  simp [accepts, test]

/-- Tests using only coordinates below a given ordinal. -/
def Below (b : Test) (ν : OmegaOne) : Prop := ∀ p ∈ b, p.1 < ν

theorem countable_tests {S : Set OmegaOne} (hs : S.Countable) :
    {b : Test | ∀ p ∈ b, p.1 ∈ S}.Countable := by
  have h := countable_ofPred_finite_subset (hs.prod (countable_univ (α := Arc)))
  apply (h.preimage (f := fun b : Test ↦ (b : Set (OmegaOne × Arc)))
    Finset.coe_injective).mono
  intro b hb
  exact ⟨b.finite_toSet, fun p hp ↦ ⟨hb p hp, trivial⟩⟩

theorem countable_below (ν : OmegaOne) : {b : Test | Below b ν}.Countable :=
  countable_tests (OmegaOne.countable_Iio _)

private theorem all_sequences (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ E : OmegaOne → ℕ → Word, Surjective E := by
  have hΩ := FinallyDense.mk_omegaOne
  have hw : #Word = #OmegaOne := by
    rw [mk_finsupp_of_infinite, max_eq_left]
    exact mk_le_aleph0.trans (hΩ.symm ▸ aleph0_le_aleph 1)
  have he : #(ℕ → Word) = #OmegaOne := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, hw, hΩ, ← h, continuum_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  exact ⟨e, e.surjective⟩

private theorem prefix_book (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ y : OmegaOne → Cube, ∀ (β : OmegaOne) (x : Cube),
      ∃ ξ, β ≤ ξ ∧ ∀ ν < β, y ξ ν = x ν := by
  obtain ⟨b, hb⟩ := GenericCube.exists_book h
  have he : #(OmegaOne × ℕ) ≤ #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, mk_nat, FinallyDense.mk_omegaOne]
    exact mul_le_of_le (aleph0_le_aleph 1) le_rfl (aleph0_le_aleph 1)
  obtain ⟨e⟩ := he
  have hc : #(ℕ → ZMod 2) = #ℝ := by simp [mk_real]
  obtain ⟨c⟩ := Cardinal.eq.mp hc
  let d (u : ℕ → ZMod 2) : UnitAddCircle := c u
  have hd : Surjective d := fun a ↦ by
    obtain ⟨r⟩ := a
    exact ⟨c.symm r, by simp [d]; rfl⟩
  refine ⟨fun ξ ν ↦ d fun n ↦ b ξ (e (ν, n)), fun β x ↦ ?_⟩
  choose r hr using fun ν ↦ hd (x ν)
  let u := Function.extend e (fun p ↦ r p.1 p.2) (0 : OmegaOne → ZMod 2)
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable
    ((((OmegaOne.countable_Iio β).prod (countable_univ (α := ℕ))).image e).insert β)
  obtain ⟨δ, hδ⟩ := exists_gt γ
  obtain ⟨ξ, hξ, heq⟩ := hb δ u
  refine ⟨ξ, (hγ (mem_insert _ _)).trans (hδ.le.trans hξ), fun ν hν ↦ ?_⟩
  rw [← hr ν]
  apply congrArg d
  funext n
  exact (heq _ ((hγ (Set.mem_insert_of_mem _ (mem_image_of_mem e
    (show (ν,n) ∈ Iio β ×ˢ (Set.univ : Set ℕ) from ⟨hν, trivial⟩)))).trans_lt hδ)).trans
    (e.injective.extend_apply _ _ _)

/-- Every infinite set in the word group meets each finite family of open conditions
on sufficiently late coordinates infinitely often. -/
def Final (f : Word → Cube) : Prop :=
  ∀ S : Set Word, S.Infinite → ∃ β : OmegaOne, ∀ a : Finset OmegaOne,
    (∀ i ∈ a, β ≤ i) → ∀ u : OmegaOne → Arc, {x ∈ S | accepts (test a u) (f x)}.Infinite

/-- Each prescribed countable prefix is attained by a single basis vector. -/
def Covers (f : Word → Cube) : Prop :=
  ∀ β : OmegaOne, ∀ x : Cube, ∃ ξ, ∀ ν < β, f (Finsupp.single ξ 1) ν = x ν

private abbrev Family := OmegaOne → Word →+ UnitAddCircle

private def total (H : Family) : Word →+ Cube :=
  AddMonoidHom.mk' (fun x ν ↦ H ν x) (fun x y ↦ funext fun ν ↦ map_add (H ν) x y)

private def trace (E : OmegaOne → ℕ → Word) (H : Family) (q : OmegaOne × Test) : Set Word :=
  {x ∈ range (E q.1) | accepts q.2 (total H x)}

private def active (E : OmegaOne → ℕ → Word) (ν : OmegaOne) (q : OmegaOne × Test) : Prop :=
  q.1 < ν ∧ Below q.2 ν ∧ ∀ k, ∀ i ∈ (E q.1 k).support, i < ν

private theorem recursion (E : OmegaOne → ℕ → Word) (y : OmegaOne → Cube) :
    ∃ H : Family, (∀ ν ξ, ν ≤ ξ → H ν (Finsupp.single ξ 1) = y ξ ν) ∧
    ∀ ν q, active E ν q → (trace E H q).Infinite → ∀ W : Arc,
      {x ∈ trace E H q | H ν x ∈ W.val}.Infinite := by
  let R (ν : OmegaOne) (H : Family) (χ : Word →+ UnitAddCircle) :=
    (∀ ξ, ν ≤ ξ → χ (Finsupp.single ξ 1) = y ξ ν) ∧
    ∀ q, active E ν q → (trace E H q).Infinite → ∀ W : Arc,
      {x ∈ trace E H q | χ x ∈ W.val}.Infinite
  have step (ν : OmegaOne) (H : Family) : ∃ χ, R ν H χ := by
    let Q := {q | active E ν q ∧ (trace E H q).Infinite}
    have hc : Q.Countable := by
      apply ((OmegaOne.countable_Iio ν).prod (countable_below ν)).mono
      intro q hq
      exact ⟨hq.1.1, hq.1.2.1⟩
    have : Countable Q := hc.to_subtype
    have hb (q : Q) : ∀ x ∈ trace E H q.val, ∀ i ∈ x.support, i < ν := by
      rintro _ ⟨⟨k, rfl⟩, -⟩
      exact q.property.1.2.2 k
    obtain ⟨χ, hχ, hh⟩ := choose_repeated (fun q : Q ↦ trace E H q.val)
      (fun q ↦ q.property.2) ν hb (fun ξ ↦ y ξ ν)
    exact ⟨χ, hχ, fun q hq hi ↦ hh ⟨q, hq, hi⟩⟩
  have stab (ν : OmegaOne) (H K : Family) (χ) (he : ∀ i < ν, H i = K i)
      (h : R ν H χ) : R ν K χ := by
    refine ⟨h.1, fun q hq ↦ ?_⟩
    have ht : trace E K q = trace E H q := by
      ext x
      refine and_congr_right fun _ ↦ forall₂_congr fun p hp ↦ ?_
      change K p.1 x ∈ p.2.val ↔ H p.1 x ∈ p.2.val
      rw [he _ (hq.2.1 _ hp)]
    rw [ht]
    exact h.2 q hq
  obtain ⟨H, hH⟩ := GenericCube.exists_rec R stab step
  exact ⟨H, fun ν ↦ (hH ν).1, fun ν ↦ (hH ν).2⟩

/-- The rational direct sum admits one family of characters with both properties. -/
theorem exists_final (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ f : Word →+ Cube, Final f ∧ Covers f := by
  obtain ⟨y, hy⟩ := prefix_book h
  obtain ⟨E, hE⟩ := all_sequences h
  obtain ⟨H, hyH, hd⟩ := recursion E y
  refine ⟨total H, ?_, fun β x ↦ ?_⟩
  · intro S hs
    let f (k : ℕ) : Word := ((hs.natEmbedding S) k).val
    obtain ⟨η, hη⟩ := hE f
    have hr : range (E η) ⊆ S := by
      rw [hη]
      exact range_subset_iff.mpr fun k ↦ ((hs.natEmbedding S) k).property
    have hi : (range (E η)).Infinite := by
      rw [hη]
      exact infinite_range_of_injective (Subtype.val_injective.comp (hs.natEmbedding S).injective)
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable
      ((countable_iUnion fun k ↦ (E η k).support.countable_toSet).insert η)
    obtain ⟨β, hβ⟩ := exists_gt γ
    refine ⟨β, fun a ha u ↦ ?_⟩
    suffices ht : (trace E H (η, test a u)).Infinite from
      by apply ht.mono; intro x hx; exact ⟨hr hx.1, hx.2⟩
    induction a using Finset.induction_on_max with
    | empty =>
      apply hi.mono
      intro x hx
      exact ⟨hx, (accepts_test ..).mpr (by simp)⟩
    | insert ν a hlt ih =>
      have hν := hβ.trans_le (ha ν (Finset.mem_insert_self _ _))
      have hc : active E ν (η, test a u) := by
        refine ⟨(hγ (mem_insert _ _)).trans_lt hν, ?_, fun k i hk ↦ ?_⟩
        · rintro p hp
          obtain ⟨i, him, rfl⟩ := Finset.mem_image.mp hp
          exact hlt i him
        · exact (hγ (Set.mem_insert_of_mem _ (mem_iUnion.mpr ⟨k, hk⟩))).trans_lt hν
      apply (hd _ _ hc (ih (fun i hi ↦ ha i (Finset.mem_insert_of_mem hi))) (u ν)).mono
      rintro x ⟨⟨hx, hm⟩, hw⟩
      refine ⟨hx, (accepts_test ..).mpr ?_⟩
      intro i hi
      rcases Finset.mem_insert.mp hi with rfl | him
      · exact hw
      exact (accepts_test ..).mp hm _ him
  · obtain ⟨ξ, hξ, hh⟩ := hy β x
    exact ⟨ξ, fun ν hν ↦ (hyH ν ξ (hν.le.trans hξ)).trans (hh ν hν)⟩

end TopologyByExample.OpenProblems.Resolved.RationalCube
