/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Theorems.HittingPrinciples
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Small ω-hitting subfamilies

A family of sets of numbers is `ω`-hitting if for each sequence of infinite sets of numbers one
member of the family has an infinite intersection with each of them.

* `SmallHittingIn`: in a transitive model, every `ω`-hitting family of infinite sets of numbers has
  an `ω`-hitting subfamily of size at most `ℵ₁`. A sequence of sets of numbers is given by a set of
  pairs, of which only the pairs of natural numbers matter.
* `SmallHittingIn.exists_sentence`, `SmallHittingIn.univ_iff`: a closed sentence expresses the
  principle, and it has its usual meaning in the universe.
* `laverPrinciplesSentence`: the conjunction with `𝔟 > ℵ₁`. Under the continuum hypothesis the first
  principle is trivial; the second part says that every family of functions as small as the selected
  subfamily has an eventual upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- A family is ω-hitting if for every sequence of infinite subsets of ω in
the model, one member of the family meets every term in an infinite set. -/
@[expose] def OmegaHittingIn (M : Set ZFSet.{u}) (H : ZFSet.{u}) : Prop :=
  ∀ D ∈ M, (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D) →
      ∃ B ∈ H, ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
        ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D ∧ i ∈ B

/-- Every ω-hitting family of infinite subsets of ω has an ω-hitting
subfamily of size at most ℵ₁. -/
@[expose] def SmallHittingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ H ∈ M, (∀ B ∈ H, IsInfiniteSubOmega B) → OmegaHittingIn M H →
    ∃ G ∈ M, G ⊆ H ∧ HasInjectionIn M G (aleph1In M) ∧ OmegaHittingIn M G

/-- A closed sentence expresses the principle of small `ω`-hitting subfamilies in any transitive
model. -/
theorem SmallHittingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ SmallHittingIn M) :=
  HasSentence.of_uniform (by unfold SmallHittingIn OmegaHittingIn; uform_auto)

/-! ### The meaning in the universe -/

open UniverseCode TransitiveModel Set Alpha

open MillerBridge (U R)

private def rows (D : ZFSet.{0}) (n : ℕ) : Set ℕ :=
  {i | ZFSet.pair (nat.enc n) (nat.enc i) ∈ D}

private theorem rows_surjective : Function.Surjective rows := by
  intro A
  let D := ZFSet.range fun p : {p : ℕ × ℕ // p.2 ∈ A p.1} ↦
    ZFSet.pair (nat.enc p.val.1) (nat.enc p.val.2)
  refine ⟨D, ?_⟩
  ext n i
  unfold rows D
  rw [mem_ofPred_eq, ZFSet.mem_range]
  refine ⟨?_, fun hi ↦ ⟨⟨(n, i), hi⟩, rfl⟩⟩
  rintro ⟨⟨⟨k, j⟩, hj⟩, he⟩
  obtain ⟨hk, hi⟩ := ZFSet.pair_inj.mp he
  exact nat.inj hk ▸ nat.inj hi ▸ hj

theorem hitting_iff {H : Set (Set ℕ)} :
    OmegaHittingIn U (R.subsetCode H) ↔ OmegaHitting H := by
  have tr (D : ZFSet.{0}) (B : Set ℕ) (n : ℕ) :
      (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
        m ∈ i ∧ ZFSet.pair (nat.enc n) i ∈ D ∧ i ∈ R.enc B) ↔
      (rows D n ∩ B).Infinite := by
    rw [unbounded_omega_iff]
    have he : {i | ZFSet.pair (nat.enc n) (nat.enc i) ∈ D ∧ nat.enc i ∈ R.enc B} =
        rows D n ∩ B := by
      ext i
      exact and_congr Iff.rfl nat.enc_mem
    rw [he]
  unfold OmegaHittingIn OmegaHitting
  rw [rows_surjective.forall]
  simp only [U, mem_univ, forall_true_left]
  refine forall_congr' fun D ↦ imp_congr (nat.all_iff.trans
    (forall_congr' fun _ ↦ unbounded_omega_iff _)) ?_
  exact R.ex_subset_iff.trans (exists_congr fun B ↦ and_congr_right fun _ ↦
    nat.all_iff.trans (forall_congr' (tr D B)))

theorem subfamily_iff {H G : Set (Set ℕ)} :
    R.subsetCode G ⊆ R.subsetCode H ↔ G ⊆ H := by
  constructor
  · exact fun h _ hg ↦ R.enc_mem.mp (h (R.enc_mem.mpr hg))
  intro h B hb
  obtain ⟨B, hB, rfl⟩ := R.mem_subsetCode.mp hb
  exact R.enc_mem.mpr (h hB)

/-- The internal principle in the full universe agrees with the principle
for families of subsets of the natural numbers. -/
theorem SmallHittingIn.univ_iff :
    SmallHittingIn (univ : Set ZFSet.{0}) ↔ SmallHitting := by
  have inf (H : Set (Set ℕ)) :
      (∀ B ∈ R.subsetCode H, IsInfiniteSubOmega B) ↔ ∀ B ∈ H, B.Infinite :=
    R.all_subset_iff.trans (forall_congr' fun _ ↦ imp_congr_right fun _ ↦
      MillerBridge.infinite_iff)
  constructor
  · intro h H hi hh
    obtain ⟨G, _, hg, hc, ht⟩ := h _ (mem_univ _) ((inf H).mpr hi) (hitting_iff.mpr hh)
    have hG : G ⊆ powersetIn U ZFSet.omega :=
      fun b hb ↦ mem_powersetIn_univ.mpr (((inf H).mpr hi) _ (hg hb)).1
    obtain ⟨G, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hG)
    exact ⟨G, subfamily_iff.mp hg, R.small_iff.mp hc, hitting_iff.mp ht⟩
  intro h H _ hi hh
  have hH : H ⊆ powersetIn U ZFSet.omega := fun b hb ↦ mem_powersetIn_univ.mpr (hi b hb).1
  obtain ⟨H, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hH)
  obtain ⟨G, hg, hc, ht⟩ := h H ((inf H).mp hi) (hitting_iff.mp hh)
  exact ⟨_, mem_univ _, subfamily_iff.mpr hg, R.small_iff.mpr hc, hitting_iff.mpr ht⟩

/-! ### The conjunction with a large bounding number -/

/-- A sentence expressing both hypotheses of the amalgamation theorem. -/
@[expose] noncomputable def laverPrinciplesSentence : ZFFormula :=
  .and SmallHittingIn.exists_sentence.choose (.not boundingNumberEqAleph1Sentence)

theorem isSentence_laverPrinciplesSentence : laverPrinciplesSentence.IsSentence := by
  change max _ boundingNumberEqAleph1Sentence.freeBound = 0
  rw [SmallHittingIn.exists_sentence.choose_spec.1, isSentence_boundingNumberEqAleph1Sentence]
  rfl

theorem laverPrinciplesSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N laverPrinciplesSentence ↔
      SmallHittingIn N ∧ ¬ BoundingNumberEqAleph1In N :=
  and_congr (SmallHittingIn.exists_sentence.choose_spec.2 N)
    (not_congr satisfies_boundingNumberEqAleph1Sentence_iff)

/-- Interpretation of the two principles in the full universe. -/
theorem laverPrinciplesSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) laverPrinciplesSentence ↔ LaverPrinciples :=
  (laverPrinciplesSentence_iff Set.univ).trans
    (and_congr SmallHittingIn.univ_iff (not_congr boundingNumberEqAleph1In_univ_iff))

end TopologyByExample.Forcing
