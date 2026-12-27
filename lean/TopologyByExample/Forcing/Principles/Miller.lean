/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Theorems.MillerProductPrinciples
import TopologyByExample.Forcing.Principles.Sentences
import Mathlib.Order.Interval.Finset.Nat

/-!
# Reaping, grouping and approximation

Three principles which hold in the Miller model and decide questions on products of Menger spaces.

* `MillerReapingIn`: a family of at most `ℵ₁` infinite sets of numbers reaps every set of numbers.
* `MillerGroupingIn`: for at most `ℵ₁` families with the interval condition one infinite set is
  almost contained in a member of each family.
* `MillerApproximationIn`: simultaneous approximation by finite initial parts.

Each is stated in a transitive model, is expressed by a closed sentence, and has its usual meaning
in the universe (the theorems `univ_iff`). The sentence `millerPrinciplesSentence` is the
conjunction of the three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- An internally small family of infinite subsets of ω reaps every
subset of ω in the model. -/
@[expose] def MillerReapingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ B ∈ M, HasInjectionIn M B (aleph1In M) ∧ (∀ b ∈ B, IsInfiniteSubOmega b) ∧
    ∀ x ∈ powersetIn M ZFSet.omega, ∃ b ∈ B, b ⊆ x ∨ b ∩ x = ∅

/-- For at most ℵ₁ families satisfying the interval condition in the model,
one infinite subset of ω in the model is almost contained in a member of
each family. -/
@[expose] def MillerGroupingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ D ∈ M, HasInjectionIn M D (aleph1In M) →
    (∀ d ∈ D, d ⊆ powersetIn M ZFSet.omega ∧
      ∀ f ∈ omegaFunsIn M, ∃ a ∈ d, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ apply f n → i ∈ a) →
    ∃ b ∈ M, IsInfiniteSubOmega b ∧ ∀ d ∈ D, ∃ a ∈ d, AlmostSubset b a

/-- Simultaneous approximation by finite prefixes in the model, for every
internal assignment of at most ℵ₁ tests to each sequence of subsets of ω. -/
@[expose] def MillerApproximationIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ F ∈ M, ZFSet.IsFunc (funsIn M ZFSet.omega (powersetIn M ZFSet.omega))
    (powersetIn M (omegaFunsIn M)) F →
    (∀ a ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega),
      HasInjectionIn M (apply F a) (aleph1In M)) →
    ∃ d ∈ omegaFunsIn M, ∀ x ∈ powersetIn M ZFSet.omega,
      ∃ a ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega),
        ∀ b ∈ apply F a, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
          ∀ i ∈ apply b n, (i ∈ x ↔ i ∈ apply a n)

/-! ### Closed sentences -/

/-- A closed sentence expresses reaping in each transitive model. -/
theorem MillerReapingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ MillerReapingIn M) :=
  HasSentence.of_uniform (by unfold MillerReapingIn; uform_auto)

/-- A closed sentence expresses grouping in each transitive model. -/
theorem MillerGroupingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ MillerGroupingIn M) :=
  HasSentence.of_uniform (by unfold MillerGroupingIn; uform_auto)

/-- A closed sentence expresses approximation in each transitive model. -/
theorem MillerApproximationIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ MillerApproximationIn M) :=
  HasSentence.of_uniform (by unfold MillerApproximationIn; uform_auto)

/-! ### The meaning in the universe -/

namespace MillerBridge

open UniverseCode SelectionPrinciples Set Cardinal

private noncomputable abbrev W := nat.maps nat
private noncomputable abbrev S := nat.maps R

private theorem disjoint_iff {b x : Set ℕ} : R.enc b ∩ R.enc x = ∅ ↔ Disjoint b x := by
  rw [disjoint_left]
  constructor
  · intro he i hi hx
    apply ZFSet.notMem_empty (nat.enc i)
    rw [← he]
    exact ZFSet.mem_inter.mpr ⟨nat.enc_mem.mpr hi, nat.enc_mem.mpr hx⟩
  intro h
  ext z
  rw [ZFSet.mem_inter]
  refine ⟨?_, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
  rintro ⟨hz, hz'⟩
  obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp hz
  exact (h hn (nat.enc_mem.mp hz')).elim

private theorem reaping_iff {B : Set (Set ℕ)} :
    (HasInjectionIn U (R.subsetCode B) (aleph1In U) ∧
      (∀ b ∈ R.subsetCode B, IsInfiniteSubOmega b) ∧
      ∀ x ∈ powersetIn U ZFSet.omega, ∃ b ∈ R.subsetCode B, b ⊆ x ∨ b ∩ x = ∅) ↔
    (#B ≤ ℵ₁ ∧ (∀ b ∈ B, b.Infinite) ∧ ∀ x : Set ℕ, ∃ b ∈ B, b ⊆ x ∨ Disjoint b x) := by
  rw [R.small_iff, R.all_subset_iff, R.all_iff]
  simp only [R.ex_subset_iff, infinite_iff, subset_iff, disjoint_iff]

private theorem interval_iff {a : Set ℕ} {f : ℕ → ℕ} :
    (∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧
      ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ apply (W.enc f) n → i ∈ R.enc a) ↔
    ∀ k, ∃ n ≥ k, Icc n (f n) ⊆ a := by
  refine nat.all_iff.trans (forall_congr' fun k ↦ nat.ex_iff.trans (exists_congr fun n ↦ ?_))
  refine and_congr zfNat_subset_iff (nat.all_iff.trans ?_)
  change (∀ i, zfNat n ⊆ zfNat i → zfNat i ⊆ apply (nat.graph nat f) (nat.enc n) →
    nat.enc i ∈ nat.subsetCode a) ↔ _
  rw [nat.apply_graph]
  constructor
  · rintro h i ⟨hi, hi'⟩
    exact nat.enc_mem.mp (h i (zfNat_subset_iff.mpr hi) (zfNat_subset_iff.mpr hi'))
  exact fun h i hi hi' ↦ nat.enc_mem.mpr (h ⟨zfNat_subset_iff.mp hi, zfNat_subset_iff.mp hi'⟩)

private theorem family_iff {D : Set (Set (Set ℕ))} :
    (∀ d ∈ R.pow.subsetCode D, d ⊆ powersetIn U ZFSet.omega ∧
      ∀ f ∈ omegaFunsIn U, ∃ a ∈ d, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ apply f n → i ∈ a) ↔
    ∀ d ∈ D, ∀ f : ℕ → ℕ, ∃ a ∈ d, ∀ k, ∃ n ≥ k, Icc n (f n) ⊆ a := by
  refine R.pow.all_subset_iff.trans (forall_congr' fun d ↦ imp_congr_right fun _ ↦ ?_)
  rw [and_iff_right (mem_powersetIn_univ.mp (R.pow.mem d))]
  exact W.all_iff.trans (forall_congr' fun f ↦ R.ex_subset_iff.trans
    (exists_congr fun a ↦ and_congr_right fun _ ↦ interval_iff))

private theorem grouped_iff {D : Set (Set (Set ℕ))} :
    (∃ b ∈ U, IsInfiniteSubOmega b ∧
      ∀ d ∈ R.pow.subsetCode D, ∃ a ∈ d, AlmostSubset b a) ↔
    ∃ b : Set ℕ, b.Infinite ∧
      ∀ d ∈ D, ∃ a ∈ d, ∃ k : ℕ, ∀ n ∈ b, k ≤ n → n ∈ a := by
  have aux (b : Set ℕ) :
      (∀ d ∈ R.pow.subsetCode D, ∃ a ∈ d, AlmostSubset (R.enc b) a) ↔
      ∀ d ∈ D, ∃ a ∈ d, ∃ k : ℕ, ∀ n ∈ b, k ≤ n → n ∈ a :=
    R.pow.all_subset_iff.trans (forall_congr' fun d ↦ imp_congr_right fun _ ↦
      R.ex_subset_iff.trans (exists_congr fun a ↦ and_congr_right fun _ ↦ almost_iff))
  constructor
  · rintro ⟨b, _, hi, ha⟩
    obtain ⟨b, rfl⟩ := (R.mem_iff _).mp (mem_powersetIn_univ.mpr hi.1)
    exact ⟨b, infinite_iff.mp hi, (aux b).mp ha⟩
  rintro ⟨b, hi, ha⟩
  exact ⟨_, mem_univ _, infinite_iff.mpr hi, (aux b).mpr ha⟩

private theorem prefix_iff {x y : Set ℕ} {k : ℕ} :
    (∀ i ∈ nat.enc k, (i ∈ R.enc x ↔ i ∈ R.enc y)) ↔ ∀ i < k, (i ∈ x ↔ i ∈ y) := by
  constructor
  · exact fun h i hi ↦ nat.enc_mem.symm.trans
      ((h (nat.enc i) (zfNat_mem_iff.mpr hi)).trans nat.enc_mem)
  intro h i hi
  obtain ⟨j, rfl⟩ := (nat.mem_iff _).mp (isOrdinal_omega.isTransitive _ (nat.mem k) hi)
  exact nat.enc_mem.trans ((h j (zfNat_mem_iff.mp hi)).trans nat.enc_mem.symm)

private theorem hit_iff {a : ℕ → Set ℕ} {b d : ℕ → ℕ} {x : Set ℕ} :
    (∃ n ∈ ZFSet.omega, apply (W.enc b) n ∈ apply (W.enc d) n ∧
      ∀ i ∈ apply (W.enc b) n, (i ∈ R.enc x ↔ i ∈ apply (S.enc a) n)) ↔
    ∃ n, b n < d n ∧ ∀ i < b n, (i ∈ x ↔ i ∈ a n) := by
  refine nat.ex_iff.trans (exists_congr fun n ↦ ?_)
  have hw (g : ℕ → ℕ) : apply (W.enc g) (nat.enc n) = nat.enc (g n) := nat.apply_graph nat g n
  have hs : apply (S.enc a) (nat.enc n) = R.enc (a n) := nat.apply_graph R a n
  rw [hw, hw, hs]
  exact and_congr zfNat_mem_iff prefix_iff

private theorem approximation_iff {F : (ℕ → Set ℕ) → Set (ℕ → ℕ)} :
    let G := S.graph W.pow F
    ((∀ a ∈ funsIn U ZFSet.omega (powersetIn U ZFSet.omega),
      HasInjectionIn U (apply G a) (aleph1In U)) →
      ∃ d ∈ omegaFunsIn U, ∀ x ∈ powersetIn U ZFSet.omega,
        ∃ a ∈ funsIn U ZFSet.omega (powersetIn U ZFSet.omega),
          ∀ b ∈ apply G a, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
            ∀ i ∈ apply b n, (i ∈ x ↔ i ∈ apply a n)) ↔
    ((∀ a, #(F a) ≤ ℵ₁) → ∃ d : ℕ → ℕ, ∀ x : Set ℕ, ∃ a : ℕ → Set ℕ, ∀ b ∈ F a,
      ∃ n, b n < d n ∧ ∀ i < b n, (i ∈ x ↔ i ∈ a n)) := by
  dsimp only
  refine imp_congr (S.all_iff.trans (forall_congr' fun a ↦ ?_)) ?_
  · rw [S.apply_graph]
    exact W.small_iff
  refine W.ex_iff.trans (exists_congr fun d ↦ R.all_iff.trans (forall_congr' fun x ↦
    S.ex_iff.trans (exists_congr fun a ↦ ?_)))
  rw [S.apply_graph]
  exact W.all_subset_iff.trans (forall_congr' fun b ↦ imp_congr_right fun _ ↦ hit_iff)

end MillerBridge

open MillerBridge SelectionPrinciples Set

/-- Internal reaping in the full universe is the usual reaping assertion. -/
theorem MillerReapingIn.univ_iff :
    MillerReapingIn (univ : Set ZFSet.{0}) ↔ MillerReaping := by
  constructor
  · rintro ⟨B, _, hs, hi, hr⟩
    have hB : B ⊆ powersetIn U ZFSet.omega :=
      fun b hb ↦ mem_powersetIn_univ.mpr (hi b hb).1
    obtain ⟨B, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hB)
    exact ⟨B, reaping_iff.mp ⟨hs, hi, hr⟩⟩
  rintro ⟨B, hB⟩
  exact ⟨_, mem_univ _, reaping_iff.mpr hB⟩

/-- The interval condition and almost containment translate to their
ordinary counterparts in the full universe. -/
theorem MillerGroupingIn.univ_iff :
    MillerGroupingIn (univ : Set ZFSet.{0}) ↔ MillerGrouping := by
  constructor
  · intro h D hs hf
    exact grouped_iff.mp (h _ (mem_univ _) (R.pow.small_iff.mpr hs) (family_iff.mpr hf))
  intro h D _ hs hf
  have hD : D ⊆ powersetIn U (powersetIn U ZFSet.omega) :=
    fun d hd ↦ mem_powersetIn_univ.mpr (hf d hd).1
  obtain ⟨D, rfl⟩ := (R.pow.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hD)
  exact grouped_iff.mpr (h D (R.pow.small_iff.mp hs) (family_iff.mp hf))

/-- The whole assignment of finite-prefix tests and all the quantified
sequences correspond to ordinary Lean functions in the full universe. -/
theorem MillerApproximationIn.univ_iff :
    MillerApproximationIn (univ : Set ZFSet.{0}) ↔ MillerApproximation := by
  unfold MillerApproximationIn
  simp only [mem_univ, forall_true_left]
  exact (S.all_graph_iff W.pow).trans (forall_congr' fun _ ↦ approximation_iff)

/-! ### The conjunction -/

/-- The joint Miller principles as a single sentence of set theory. -/
@[expose] noncomputable def millerPrinciplesSentence : ZFFormula :=
  .and MillerReapingIn.exists_sentence.choose
    (.and MillerGroupingIn.exists_sentence.choose MillerApproximationIn.exists_sentence.choose)

theorem isSentence_millerPrinciplesSentence : millerPrinciplesSentence.IsSentence := by
  change max _ (max _ _) = 0
  rw [MillerReapingIn.exists_sentence.choose_spec.1, MillerGroupingIn.exists_sentence.choose_spec.1,
    MillerApproximationIn.exists_sentence.choose_spec.1]
  rfl

theorem millerPrinciplesSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N millerPrinciplesSentence ↔
      MillerReapingIn N ∧ MillerGroupingIn N ∧ MillerApproximationIn N :=
  and_congr (MillerReapingIn.exists_sentence.choose_spec.2 N)
    (and_congr (MillerGroupingIn.exists_sentence.choose_spec.2 N)
      (MillerApproximationIn.exists_sentence.choose_spec.2 N))

/-- In the ambient universe the sentence expresses the three principles
for families of reals and finite-prefix approximations. -/
theorem millerPrinciplesSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) millerPrinciplesSentence ↔
      MillerReaping ∧ MillerGrouping ∧ MillerApproximation :=
  (millerPrinciplesSentence_iff Set.univ).trans (and_congr MillerReapingIn.univ_iff
    (and_congr MillerGroupingIn.univ_iff MillerApproximationIn.univ_iff))

end TopologyByExample.Forcing
