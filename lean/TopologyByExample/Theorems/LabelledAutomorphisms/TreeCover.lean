/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelledAutomorphisms.Dichotomy
import TopologyByExample.Axioms.PseudoIntersectionAlephOne
import Mathlib.Tactic.Lemma

/-!
# A common branch and common bounds for the tree cover

Keep the finite levels of each part of the sharp cover together. Choose one branch
avoiding the projections of all the dense subsets. The individual bounds on the
lengths of approximations for this branch have a common eventual bound, since the
number of parts is smaller than the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled

open Set Filter Topology Cardinal CardinalCharacteristics OcaTrivial.Tree PN

variable {Φ : Set ℕ → Set ℕ} {𝒥 : PerfectTL} {ι : Type}

/-- Independent pieces for the tree graph, indexed by a small family of levels. -/
theorem tree_cover (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hl : LabelledCrossing)
    (hΦ : LiftedHom Φ) (𝒥 : PerfectTL) :
    ∃ (ι : Type) (_ : #ι ≤ ℵ₁) (c : ι → FreeData Φ 𝒥),
      ∀ x, ∃ i n, x ∈ (c i).C n := by
  rcases sharp hMA hl (fun j _ ↦ K0 Φ 𝒥 j)
      (fun j _ ↦ isOpen_K0 j) (fun _ _ _ _ h ↦ K0_symm h) (fun _ _ x ↦ K0_irrefl x)
      (fun j ↦ iUnion_subset fun _ ↦
        (K0_antitone j).trans (subset_iUnion (fun _ : ℕ ↦ K0 Φ 𝒥 j) 0)) with
    ⟨ι, hι, C, hc, hf⟩ | ⟨Z, g, ρ, hz, -, hk⟩
  · choose D hs hd he using fun a ↦ exists_countable_dense_in (C a)
    let c (i : ι) : FreeData Φ 𝒥 :=
      { C := fun n ↦ C (i, n)
        D := fun n ↦ D (i, n)
        free := fun n x hx y hy ↦ hf (i, n) x hx y hy 0
        D_sub := fun n ↦ hs (i, n)
        D_countable := fun n ↦ hd (i, n)
        D_dense := fun n ↦ he (i, n) }
    refine ⟨ι, hι, c, fun x ↦ ?_⟩
    obtain ⟨⟨i, n⟩, hn⟩ := mem_iUnion.mp (hc ▸ mem_univ x)
    exact ⟨i, n, hn⟩
  · exact (not_alt2 hΦ hz fun a ha b hb hab ↦ hk a ha b hb hab).elim

/-- There is a branch avoiding the dense points on all the levels. -/
theorem exists_fresh_branch (hi : #ι < boundingNumber) (c : ι → FreeData Φ 𝒥) :
    ∃ f : ℕ → Bool, ∀ i n, ∀ d ∈ (c i).D n, pF d ≠ f := by
  let E (i : ι) := ⋃ n, pF '' (c i).D n
  have he (i : ι) : (E i).Countable :=
    countable_iUnion fun n ↦ ((c i).D_countable n).image _
  have hb : #(⋃ i, E i) < 𝔠 := by
    calc #(⋃ i, E i) ≤ Cardinal.sum (fun i ↦ #(E i)) := mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ι ↦ (ℵ₀ : Cardinal)) :=
        Cardinal.sum_le_sum _ _ fun i ↦ mk_le_aleph0_iff.mpr (he i)
      _ = #ι * ℵ₀ := by simp
      _ < 𝔠 := Cardinal.mul_lt_of_lt aleph0_le_continuum
        (hi.trans_le boundingNumber_le_continuum) aleph0_lt_continuum
  obtain ⟨f, hf⟩ : (⋃ i, E i)ᶜ.Nonempty := by
    by_contra! h
    have hu : (⋃ i, E i) = Set.univ := by simpa using congrArg compl h
    rw [hu, mk_univ, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0] at hb
    exact lt_irrefl _ hb
  exact ⟨f, fun i n d hd heq ↦ hf (mem_iUnion.mpr
    ⟨i, mem_iUnion.mpr ⟨n, d, hd, heq⟩⟩)⟩

/-- The individual approximation bounds hold along one sequence, eventually for each part. -/
theorem common_sequence (hi : #ι < boundingNumber) (c : ι → FreeData Φ 𝒥)
    {f : ℕ → Bool} (hf : ∀ i n, ∀ d ∈ (c i).D n, pF d ≠ f) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ i, ∀ᶠ j in atTop, MPlus (c i) f (a j) (a (j + 1)) := by
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range fun i ↦ mplus (c i) f) (mk_range_le.trans_lt hi)
  let a : ℕ → ℕ := Nat.rec 0 fun _ m ↦ max (g m) (m + 1)
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun j ↦
    show a j < max (g (a j)) (a j + 1) from Nat.lt_of_succ_le (le_max_right _ _)
  refine ⟨a, ha, fun i ↦ ?_⟩
  have he : ∀ᶠ j in atTop, mplus (c i) f (a j) ≤ g (a j) :=
    ha.tendsto_atTop.eventually (hg _ (mem_range_self i))
  filter_upwards [he] with j hj
  have hb : mplus (c i) f (a j) ≤ a (j + 1) := hj.trans (le_max_left _ _)
  refine ⟨ha (Nat.lt_succ_self _), fun n hn x hx heq ↦ ?_⟩
  obtain ⟨d, hd, hs, ht⟩ := (mplus_spec (c i) (hf i) (a j)).2 n hn x hx heq
  exact ⟨d, hd, hs.trans (Iio_subset_Iio hb), ht⟩

/-- One branch with eventual approximation on every part of the cover. -/
theorem tree_data (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hl : LabelledCrossing)
    (hΦ : LiftedHom Φ) (𝒥 : PerfectTL) :
    ∃ (ι : Type) (_ : #ι ≤ ℵ₁) (c : ι → FreeData Φ 𝒥) (f : ℕ → Bool) (a : ℕ → ℕ),
      (∀ x, ∃ i n, x ∈ (c i).C n) ∧ (∀ i n, ∀ d ∈ (c i).D n, pF d ≠ f) ∧
      StrictMono a ∧ ∀ i, ∀ᶠ j in atTop, MPlus (c i) f (a j) (a (j + 1)) := by
  obtain ⟨ι, hi, c, hc⟩ := tree_cover hMA hl hΦ 𝒥
  have hb := hi.trans_lt ((aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne hMA).trans_le
    pseudoIntersectionNumber_le_boundingNumber)
  obtain ⟨f, hf⟩ := exists_fresh_branch hb c
  obtain ⟨a, ha, he⟩ := common_sequence hb c hf
  exact ⟨ι, hi, c, f, a, hc, hf, ha, he⟩

end TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled
