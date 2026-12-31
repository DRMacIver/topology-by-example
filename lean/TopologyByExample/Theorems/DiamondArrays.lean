/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders

/-!
# Simultaneous diamond guesses for arrays

Encode the graphs of countably many arrays with a tag identifying each array.
On a club of stages the initial square in each array uses only codes below the
stage. A correct diamond guess there recovers all these squares at once.

This generalises the two-array arguments first used in the Fedorchuk constructions, written by
Gemini (Google's AI model) and Codex (OpenAI's AI model) under the direction of
David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal

namespace TopologyByExample.OrdinalCombinatorics.DiamondSequence

variable {ι X : Type} (d : DiamondSequence) (code : ι × OmegaOne × OmegaOne × X ↪ OmegaOne)

/-- The rows compatible below stage `a` with the array of tag `i` decoded from the guess: some row
index below `a` has each entry below `a` present in the guess and uniquely determined by it.
Values from `a` onwards are unrestricted. -/
def decodedRows (i : ι) (a : OmegaOne) : Set (OmegaOne → X) :=
  {y | ∃ η < a, ∀ ξ : Iio a,
    code (i, η, ξ.val, y ξ.val) ∈ d.guess a ∧
    ∀ v, code (i, η, ξ.val, v) ∈ d.guess a → v = y ξ.val}

variable [Countable ι]

/-- In any club there is a limit stage at which the coded guesses give the
correct value for every entry of every initial square. -/
theorem guess_arrays (x : ι → OmegaOne → OmegaOne → X) {K : Set OmegaOne} (hK : IsClub K) :
    ∃ a ∈ K, IsSuccLimit a ∧ ∀ i, ∀ η < a, ∀ ξ < a, ∀ v,
      code (i, η, ξ, v) ∈ d.guess a ↔ v = x i η ξ := by
  let entry (i : ι) (η ξ : OmegaOne) := code (i, η, ξ, x i η ξ)
  let E := Set.range fun p : ι × OmegaOne × OmegaOne ↦ entry p.1 p.2.1 p.2.2
  have bound (β : OmegaOne) := exists_bound_of_countable
    (countable_range fun p : ι × Iio β × Iio β ↦ entry p.1 p.2.1 p.2.2)
  choose f hf using bound
  have hcf : Order.cof OmegaOne ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hC : IsClub {a | ∀ β < a, f β < a} := IsClub.diag hcf fun β ↦ isClub_Ioi (f β)
  obtain ⟨a, ha, ⟨haK, halim⟩, haC⟩ :=
    d.stationary E ((hK.inter hcf isClub_limitStages).inter hcf hC)
  refine ⟨a, haK, halim, fun i η hη ξ hξ v ↦ ?_⟩
  rw [ha]
  constructor
  · rintro ⟨⟨⟨j, μ, ν⟩, h⟩, -⟩
    have he : (j, μ, ν, x j μ ν) = (i, η, ξ, v) := code.injective h
    cases he
    rfl
  · rintro rfl
    refine ⟨⟨(i, η, ξ), rfl⟩, ?_⟩
    let := SuccOrder.ofLinearWellFoundedLT OmegaOne
    let β := Order.succ (max η ξ)
    have hβ : β < a := halim.succ_lt (max_lt hη hξ)
    have hηβ : η < β := Order.lt_succ_of_le (le_max_left η ξ)
    have hξβ : ξ < β := Order.lt_succ_of_le (le_max_right η ξ)
    exact lt_trans (hf β ⟨(i, ⟨η, hηβ⟩, ⟨ξ, hξβ⟩), rfl⟩) (haC β hβ)

/-- The decoded rows coincide up to the chosen stage with the corresponding
initial segment of the given family of rows. -/
theorem guess_rows (x : ι → OmegaOne → OmegaOne → X) {K : Set OmegaOne} (hK : IsClub K) :
    ∃ a ∈ K, IsSuccLimit a ∧ ∀ i,
      d.decodedRows code i a = {y | ∃ η < a, ∀ ξ < a, y ξ = x i η ξ} := by
  obtain ⟨a, ha, halim, h⟩ := d.guess_arrays code x hK
  refine ⟨a, ha, halim, fun i ↦ Set.ext fun y ↦ ?_⟩
  constructor
  · rintro ⟨η, hη, hy⟩
    exact ⟨η, hη, fun ξ hξ ↦ (h i η hη ξ hξ _).mp (hy ⟨ξ, hξ⟩).1⟩
  · rintro ⟨η, hη, hy⟩
    refine ⟨η, hη, fun ξ ↦ ?_⟩
    rw [hy ξ ξ.property]
    exact ⟨(h i η hη ξ ξ.property _).mpr rfl, fun v ↦ (h i η hη ξ ξ.property v).mp⟩

/-- Any countable family of nonempty countable sets of rows is guessed
simultaneously, up to agreement below a limit stage above the given bound. -/
theorem guess_countable_rows (C : ι → Set (OmegaOne → X))
    (hc : ∀ i, (C i).Countable) (hne : ∀ i, (C i).Nonempty) (μ : OmegaOne) :
    ∃ a > μ, IsSuccLimit a ∧ ∀ i,
      d.decodedRows code i a = {y | ∃ z ∈ C i, ∀ ξ < a, y ξ = z ξ} := by
  have enum (i : ι) : ∃ e : ℕ → C i, Function.Surjective e := by
    let := (hc i).to_subtype
    let := (hne i).to_subtype
    exact exists_surjective_nat (C i)
  choose e he using enum
  let emb := Infinite.natEmbedding OmegaOne
  obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range emb)
  let x (i : ι) (η : OmegaOne) := (e i (Function.invFun emb η)).val
  obtain ⟨a, ha, halim, h⟩ := d.guess_rows code x (isClub_Ioi (max μ b))
  change max μ b < a at ha
  refine ⟨a, (le_max_left _ _).trans_lt ha, halim, fun i ↦ ?_⟩
  rw [h]
  ext y
  constructor
  · rintro ⟨η, -, hy⟩
    exact ⟨x i η, (e i _).property, hy⟩
  · rintro ⟨z, hz, hy⟩
    obtain ⟨n, hn⟩ := he i ⟨z, hz⟩
    refine ⟨emb n, lt_trans (hb (mem_range_self n)) ((le_max_right _ _).trans_lt ha), ?_⟩
    simpa only [x, Function.leftInverse_invFun emb.injective n, hn] using hy

/-- Guess a single countable set at a specified tag. -/
theorem guess_countable_set (i : ι) {C : Set (OmegaOne → X)}
    (hc : C.Countable) (hne : C.Nonempty) (μ : OmegaOne) :
    ∃ a > μ, IsSuccLimit a ∧ d.decodedRows code i a = {y | ∃ z ∈ C, ∀ ξ < a, y ξ = z ξ} := by
  obtain ⟨a, ha, halim, h⟩ := d.guess_countable_rows code (fun _ ↦ C)
    (fun _ ↦ hc) (fun _ ↦ hne) μ
  exact ⟨a, ha, halim, h i⟩

/-- Guess two countable sets at the same limit stage using Boolean tags. -/
theorem guess_countable_pair (encoding : Bool × OmegaOne × OmegaOne × X ↪ OmegaOne)
    {C₀ C₁ : Set (OmegaOne → X)} (hc₀ : C₀.Countable) (hne₀ : C₀.Nonempty)
    (hc₁ : C₁.Countable) (hne₁ : C₁.Nonempty) (μ : OmegaOne) :
    ∃ a > μ, IsSuccLimit a ∧
      d.decodedRows encoding false a = {y | ∃ z ∈ C₀, ∀ ξ < a, y ξ = z ξ} ∧
      d.decodedRows encoding true a = {y | ∃ z ∈ C₁, ∀ ξ < a, y ξ = z ξ} := by
  obtain ⟨a, ha, halim, h⟩ := d.guess_countable_rows encoding (fun b ↦ if b then C₁ else C₀)
    (by rintro (_ | _); exacts [hc₀, hc₁]) (by rintro (_ | _); exacts [hne₀, hne₁]) μ
  exact ⟨a, ha, halim, h false, h true⟩

end TopologyByExample.OrdinalCombinatorics.DiamondSequence
