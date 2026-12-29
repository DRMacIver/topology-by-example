/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import TopologyByExample.Spaces.SparseTwin011
public import TopologyByExample.Spaces.SparseTwin014
public import TopologyByExample.Spaces.Wallace.ConcreteClosure
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.Wallace.LocalFusion`

Sparse DAG bundle of 10 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.Wallace.InitialCharacter
section _Consolidated_001

/-!
# A character with a prescribed half-turn value

The local fusion starts from a character taking a chosen nonzero element to the half-turn of the
circle.  Torsion-freeness makes this one-point prescription compatible with every integer
relation, and divisibility of the circle extends it to the ambient group.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/InitialCharacter.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
no other change was needed; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

noncomputable section

universe u

/-- Every nonzero element of a torsion-free Abelian group can be sent exactly to `1/2` in the
unit additive circle. -/
theorem exists_character_apply_eq_half
    {G : Type u} [AddCommGroup G] [IsAddTorsionFree G]
    {x : G} (hx : x ≠ 0) :
    ∃ χ : G →+ UnitAddCircle, χ x = ((1 / 2 : ℝ) : UnitAddCircle) := by
  let z : Fin 1 → G := fun _ ↦ x
  let t : Fin 1 → UnitAddCircle := fun _ ↦ ((1 / 2 : ℝ) : UnitAddCircle)
  have hrel : RespectsRelations z t := by
    rw [respectsRelations_iff]
    intro a ha
    have ha0 : a 0 = 0 := by
      have : a 0 • x = 0 := by simpa only [Fin.isValue, IsAddTorsionFree.zsmul_eq_zero_iff,
          Finset.univ_unique, Fin.default_eq_zero, Finset.sum_singleton] using ha
      exact (IsAddTorsionFree.zsmul_eq_zero_iff_left hx).mp this
    simp only [Finset.univ_unique, Fin.default_eq_zero, Fin.isValue, one_div, Finset.sum_singleton,
        ha0, zero_smul, t]
  obtain ⟨χ, hχ⟩ := exists_character_of_respectsRelations z t hrel
  exact ⟨χ, by simpa [z, t] using hχ 0⟩

/-- The half-turn is nonzero. -/
theorem half_ne_zero : (((1 / 2 : ℝ) : UnitAddCircle)) ≠ 0 := by
  intro hzero
  rw [AddCircle.coe_eq_zero_iff] at hzero
  obtain ⟨n, hn⟩ := hzero
  have hnR : (n : ℝ) = 1 / 2 := by simpa only [one_div, zsmul_eq_mul, mul_one] using hn
  have hn' : (2 : ℝ) * (n : ℝ) = 1 := by linarith
  have hnInt : (2 : ℤ) * n = 1 := by exact_mod_cast hn'
  omega

end

end TopologyByExample.Wallace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.Wallace.GlobalAssembly
section _Consolidated_002

/-!
# From the local fusions to the Wallace counterexample

This module performs the final global assembly.  Its only input is the output of the countable
fusion: for each nonzero vector, a character on its concrete countable dependency closure which
detects that vector and satisfies the prescribed ultrafilter limits for all codes internal to the
closure.  The transfinite recursion extends each such character to the whole free group and
makes it admissible at every code.  The resulting characters form a separating family, so the
minimal construction interface yields the Wallace semigroup.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/GlobalAssembly.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
since a `Set` is no longer coerced to a predicate, `Finsupp.subtypeDomain` is
applied to `(· ∈ closure N hN M x.val)` in `HasLocalSeparatingCharacters` and
`localCharacter_self_ne_zero`; numeric subtype projections replaced by `.val`, and `letI`
replaced by `have` in a proof.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace
namespace GlobalAssembly

noncomputable section

open TriangularPreprocess
open ConcreteData
open ConcreteClosure
open TransfiniteExtension

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- The exact local output required from the countable fusion. -/
def HasLocalSeparatingCharacters : Prop :=
  ∀ x : {x : ContinuumFreeGroup // x ≠ 0},
    ∃ χD : (closure N hN M x.val →₀ ℤ) →+ UnitAddCircle,
      χD (Finsupp.subtypeDomain (· ∈ closure N hN M x.val) x.val) ≠ 0 ∧
        LocallyAdmissible (transfiniteData N hN M) (closure N hN M x.val) χD

variable (H : HasLocalSeparatingCharacters N hN M)

/-- The chosen local character for a nonzero vector. -/
def localCharacter (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    (closure N hN M x.val →₀ ℤ) →+ UnitAddCircle :=
  Classical.choose (H x)

theorem localCharacter_self_ne_zero (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    localCharacter N hN M H x
      (Finsupp.subtypeDomain (· ∈ closure N hN M x.val) x.val) ≠ 0 :=
  (Classical.choose_spec (H x)).1

theorem localCharacter_admissible (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    LocallyAdmissible (transfiniteData N hN M) (closure N hN M x.val)
      (localCharacter N hN M H x) :=
  (Classical.choose_spec (H x)).2

/-- Extend the chosen local character by the well-founded triangular recursion. -/
def globalCharacter (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    ContinuumFreeGroup →+ UnitAddCircle :=
  TransfiniteExtension.globalCharacter (transfiniteData N hN M)
    (closure N hN M x.val) (localCharacter N hN M H x)

theorem globalCharacter_self_ne_zero (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    globalCharacter N hN M H x x.val ≠ 0 := by
  rw [globalCharacter,
    TransfiniteExtension.globalCharacter_eq_local_restriction]
  · exact localCharacter_self_ne_zero N hN M H x
  · exact support_subset_closure N hN M x.val

theorem globalCharacter_admissible (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : ContinuumIndex) :
    Tendsto
      (fun n ↦ globalCharacter N hN M H x (prepared N hN M a n))
      (ultrafilter N hN a)
      (nhds (globalCharacter N hN M H x (codeBasisVector a))) := by
  exact TransfiniteExtension.globalCharacter_admissible
    (transfiniteData N hN M) (closure N hN M x.val)
    (localCharacter N hN M H x)
    (closure_closedUnderPreparedSupports N hN M x.val)
    (localCharacter_admissible N hN M H x) a

/-- The completely concrete separating package obtained from the local fusion theorem. -/
def separationPackage : SeparationPackage ContinuumIndex where
  Code := ContinuumIndex
  codeEquiv := sequenceCodeEquiv
  codeIndex := codeIndex
  subsequence := selector N hN M
  subsequence_strictMono := selector_strictMono N hN M
  ultrafilter := ultrafilter N hN
  ultrafilter_free := ultrafilter_free N hN
  character := globalCharacter N hN M H
  character_self_ne_zero := globalCharacter_self_ne_zero N hN M H
  character_limit := by
    intro a x
    exact globalCharacter_admissible N hN M H x a

/-- Once the local fusion has been proved for the concrete schedule, the existential Wallace
counterexample follows without any additional topological or set-theoretic assumption. -/
theorem wallaceCounterexampleExists_of_local
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)
    (H : HasLocalSeparatingCharacters N hN M) : WallaceCounterexampleExists := by
  have : Infinite ContinuumIndex := continuumIndex_infinite
  exact (separationPackage N hN M H).wallaceCounterexampleExists

end

end GlobalAssembly
end TopologyByExample.Wallace

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.Wallace.FusionStage
section _Consolidated_003

/-!
# One finite character-fusion stage

This module turns the bounded-deletion conclusion into the exact short-relation compatibility
required by the uniform Kronecker lemma.  It is the finite algebraic heart of one fusion stage.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FusionStage.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`unionEquiv`, `unionTuple` and `stageTarget` made public (with docstrings) because the
public theorem `stageTarget_respectsRelationsUpTo` mentions them, the unused `[DecidableEq G]`
omitted from `disjoint_of_mixedRelationFree`, and a deprecated lemma replaced; otherwise no
statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped BigOperators

universe u

namespace TopologyByExample.Wallace

noncomputable section

open FiniteCombinatorics

variable {G : Type u} [AddCommGroup G] [DecidableEq G]

omit [DecidableEq G] in
/-- A short-relation-free old/new pair is disjoint as soon as the height bound contains `1`. -/
theorem disjoint_of_mixedRelationFree {A Y : Finset G} {Q : ℕ} (hQ : 1 ≤ Q)
    (hfree : MixedRelationFree Q A Y) : Disjoint A Y := by
  classical
  rw [Finset.disjoint_left]
  intro x hxA hxY
  apply hfree
  let b : G → ℤ := fun z ↦ if z = x then 1 else 0
  let c : G → ℤ := fun z ↦ if z = x then -1 else 0
  refine ⟨b, c, ?_, ?_, ⟨x, hxA, by simp [b]⟩, ⟨x, hxY, by simp [c]⟩, ?_⟩
  · intro a _ha
    by_cases hax : a = x <;> simp [b, hax, hQ]
  · intro y _hy
    by_cases hyx : y = x <;> simp [c, hyx, hQ]
  · simp only [ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', hxA, ↓reduceIte, Int.reduceNeg,
      neg_smul, hxY, add_neg_cancel, b, c]

section Coefficients

variable (A Y : Finset G)

/-- The enumeration of `A ∪ Y` used to view it as a tuple. -/
abbrev unionEquiv : Fin (A ∪ Y).card ≃ (A ∪ Y : Finset G) :=
  (A ∪ Y).equivFin.symm

/-- The elements of `A ∪ Y`, as a tuple indexed by `Fin (A ∪ Y).card`. -/
def unionTuple : Fin (A ∪ Y).card → G :=
  fun i ↦ (unionEquiv A Y i : G)

private def unionCoefficient (a : Fin (A ∪ Y).card → ℤ) (x : G) : ℤ := by
  classical
  exact if hx : x ∈ A ∪ Y then a ((unionEquiv A Y).symm ⟨x, hx⟩) else 0

omit [AddCommGroup G] in
private theorem unionCoefficient_of_mem
    (a : Fin (A ∪ Y).card → ℤ) {x : G} (hx : x ∈ A ∪ Y) :
    unionCoefficient A Y a x = a ((unionEquiv A Y).symm ⟨x, hx⟩) := by
  classical
  simp only [unionCoefficient, dite_eq_left hx]

omit [AddCommGroup G] in
private theorem unionCoefficient_tuple
    (a : Fin (A ∪ Y).card → ℤ) (i : Fin (A ∪ Y).card) :
    unionCoefficient A Y a (unionTuple A Y i) = a i := by
  classical
  have hm : ((unionEquiv A Y i : (A ∪ Y : Finset G)) : G) ∈ A ∪ Y :=
    (unionEquiv A Y i).property
  unfold unionTuple
  rw [unionCoefficient_of_mem A Y a hm]
  simp only [Equiv.symm_symm, Subtype.coe_eta, Equiv.apply_symm_apply]

private theorem sum_unionCoefficient
    (a : Fin (A ∪ Y).card → ℤ) :
    ∑ i, a i • unionTuple A Y i =
      ∑ x ∈ A ∪ Y, unionCoefficient A Y a x • x := by
  classical
  calc
    ∑ i, a i • unionTuple A Y i =
        ∑ i, unionCoefficient A Y a (unionTuple A Y i) • unionTuple A Y i := by
          simp only [unionCoefficient_tuple]
    _ = ∑ x : (A ∪ Y : Finset G), unionCoefficient A Y a x • (x : G) := by
          exact (unionEquiv A Y).sum_comp
            (fun x : (A ∪ Y : Finset G) ↦ unionCoefficient A Y a x • (x : G))
    _ = ∑ x ∈ A ∪ Y, unionCoefficient A Y a x • x := by
          simpa only using Finset.sum_coe_sort (A ∪ Y)
            (fun x ↦ unionCoefficient A Y a x • x)

end Coefficients

/-- The target which keeps the old character on `A` and is zero on the new set `Y`. -/
def stageTarget (A Y : Finset G) (old : G →+ UnitAddCircle) :
    Fin (A ∪ Y).card → UnitAddCircle := by
  classical
  exact fun i ↦ if unionTuple A Y i ∈ A then old (unionTuple A Y i) else 0

/-- Reindexing the target sum over `A ∪ Y` leaves only the contribution from `A`. -/
private theorem sum_stageTarget_eq_sum_old
    (A Y : Finset G) (old : G →+ UnitAddCircle) (hdisj : Disjoint A Y)
    (a : Fin (A ∪ Y).card → ℤ) :
    ∑ i, a i • stageTarget A Y old i =
      ∑ x ∈ A, unionCoefficient A Y a x • old x := by
  classical
  calc
    ∑ i, a i • stageTarget A Y old i =
        ∑ i, unionCoefficient A Y a (unionTuple A Y i) •
          (if unionTuple A Y i ∈ A then old (unionTuple A Y i) else 0) := by
            simp only [unionCoefficient_tuple, stageTarget]
    _ = ∑ x : (A ∪ Y : Finset G),
          unionCoefficient A Y a (x : G) •
            (if (x : G) ∈ A then old (x : G) else 0) := by
          exact (unionEquiv A Y).sum_comp
            (fun x : (A ∪ Y : Finset G) ↦
              unionCoefficient A Y a (x : G) •
                (if (x : G) ∈ A then old (x : G) else 0))
    _ = ∑ x ∈ A ∪ Y, unionCoefficient A Y a x •
          (if x ∈ A then old x else 0) := by
          simpa only using Finset.sum_coe_sort (A ∪ Y)
            (fun x ↦ unionCoefficient A Y a x •
              (if x ∈ A then old x else 0))
    _ = ∑ x ∈ A, unionCoefficient A Y a x • old x := by
          rw [Finset.sum_union hdisj]
          have hYA : ∀ y ∈ Y, y ∉ A := by
            intro y hyY hyA
            exact Finset.disjoint_left.mp hdisj hyA hyY
          have hsumA :
              (∑ x ∈ A, unionCoefficient A Y a x •
                (if x ∈ A then old x else 0)) =
                ∑ x ∈ A, unionCoefficient A Y a x • old x := by
            apply Finset.sum_congr rfl
            intro x hx
            rw [ite_eq_left hx]
          have hsumY :
              (∑ x ∈ Y, unionCoefficient A Y a x •
                (if x ∈ A then old x else 0)) = 0 := by
            apply Finset.sum_eq_zero
            intro y hy
            rw [ite_eq_right (hYA y hy), smul_zero]
          rw [hsumA, hsumY, add_zero]

/-- Bounded deletion makes the finite fusion target compatible with every relation up to `Q`. -/
theorem stageTarget_respectsRelationsUpTo
    {A Y : Finset G} {Q : ℕ} (hQ : 1 ≤ Q)
    (hfree : MixedRelationFree Q A Y) (old : G →+ UnitAddCircle) :
    RespectsRelationsUpTo Q (unionTuple A Y) (stageTarget A Y old) := by
  classical
  have hdisj : Disjoint A Y := disjoint_of_mixedRelationFree hQ hfree
  intro a haQ hrel
  have hcoeffQ (x : G) (hx : x ∈ A ∪ Y) :
      Int.natAbs (unionCoefficient A Y a x) ≤ Q := by
    rw [unionCoefficient_of_mem A Y a hx]
    exact (natAbs_le_intVectorHeight a _).trans haQ
  have hsumUnion :
      (∑ x ∈ A, unionCoefficient A Y a x • x) +
        ∑ y ∈ Y, unionCoefficient A Y a y • y = 0 := by
    rw [← Finset.sum_union hdisj]
    rw [← sum_unionCoefficient A Y a]
    exact hrel
  by_cases hold : ∃ x ∈ A, unionCoefficient A Y a x ≠ 0
  · by_cases hnew : ∃ y ∈ Y, unionCoefficient A Y a y ≠ 0
    · exfalso
      apply hfree
      exact ⟨unionCoefficient A Y a, unionCoefficient A Y a,
        fun x hx ↦ hcoeffQ x (Finset.mem_union_left Y hx),
        fun y hy ↦ hcoeffQ y (Finset.mem_union_right A hy), hold, hnew, hsumUnion⟩
    · push Not at hnew
      have hsumY : ∑ y ∈ Y, unionCoefficient A Y a y • y = 0 := by
        apply Finset.sum_eq_zero
        intro y hy
        simp only [hnew y hy, zero_smul]
      have hsumA : ∑ x ∈ A, unionCoefficient A Y a x • x = 0 := by
        simpa only [hsumY, add_zero] using hsumUnion
      change ∑ i, a i • stageTarget A Y old i = 0
      calc
        ∑ i, a i • stageTarget A Y old i =
            old (∑ x ∈ A, unionCoefficient A Y a x • x) := by
              rw [sum_stageTarget_eq_sum_old A Y old hdisj]
              rw [map_sum]
              simp_rw [map_zsmul]
        _ = 0 := by rw [hsumA, map_zero]
  · push Not at hold
    change ∑ i, a i • stageTarget A Y old i = 0
    rw [sum_stageTarget_eq_sum_old A Y old hdisj]
    apply Finset.sum_eq_zero
    intro x hx
    simp only [hold x hx, zero_smul]

/-- One application of uniform Kronecker performs a finite fusion stage. -/
theorem exists_character_fusion_stage
    {A Y : Finset G} {Q : ℕ} (hQ : 1 ≤ Q)
    (hfree : MixedRelationFree Q A Y) (old : G →+ UnitAddCircle)
    {eps : ℝ} (hbound : IsUniformKroneckerBound.{u} (A ∪ Y).card eps Q) :
    ∃ next : G →+ UnitAddCircle,
      (∀ x ∈ A, ‖next x - old x‖ < eps) ∧
      (∀ y ∈ Y, ‖next y‖ < eps) := by
  classical
  obtain ⟨next, hnext⟩ := hbound (unionTuple A Y) (stageTarget A Y old)
    (stageTarget_respectsRelationsUpTo hQ hfree old)
  refine ⟨next, ?_, ?_⟩
  · intro x hxA
    have hxU : x ∈ A ∪ Y := Finset.mem_union_left Y hxA
    let i : Fin (A ∪ Y).card := (unionEquiv A Y).symm ⟨x, hxU⟩
    have hzi : unionTuple A Y i = x := by simp only [unionTuple, unionEquiv, Equiv.symm_symm,
        Equiv.symm_apply_apply, i]
    simpa only [gt_iff_lt, hzi, stageTarget, hxA, ↓reduceIte] using hnext i
  · intro y hyY
    have hyU : y ∈ A ∪ Y := Finset.mem_union_right A hyY
    let i : Fin (A ∪ Y).card := (unionEquiv A Y).symm ⟨y, hyU⟩
    have hzi : unionTuple A Y i = y := by simp only [unionTuple, unionEquiv, Equiv.symm_symm,
        Equiv.symm_apply_apply, i]
    have hyA : y ∉ A := fun hyA ↦ Finset.disjoint_left.mp
      (disjoint_of_mixedRelationFree hQ hfree) hyA hyY
    simpa only [gt_iff_lt, hzi, stageTarget, hyA, ↓reduceIte, sub_zero] using hnext i

/-- **One fusion step** (the complete form used in Section 4 of the paper).

`Q` is a uniform Kronecker bound for every positive tuple length that can occur.  Bounded
deletion first produces `Y`, including the no-mixed-relation certificate, and one application
of the uniform Kronecker lemma then produces the next homomorphism.  The empty union is handled
directly, exactly as in the paper, so no artificial bound for zero-length tuples is required. -/
@[nolint unusedArguments]
theorem exists_one_fusion_step
    [IsAddTorsionFree G]
    (r Q : ℕ) (hQ : 1 ≤ Q) (A X : Finset G) (hAr : A.card ≤ r)
    (hX : BoundedIndependent (deletionIndependenceBound r Q) X)
    (old : G →+ UnitAddCircle) {eps : ℝ}
    (hbound : ∀ m, 0 < m → m ≤ r + X.card →
      IsUniformKroneckerBound.{u} m eps Q) :
    ∃ (Y : Finset G) (next : G →+ UnitAddCircle),
      Y ⊆ X ∧
      (X \ Y).card ≤ A.card ∧
      MixedRelationFree Q A Y ∧
      (∀ a ∈ A, ‖next a - old a‖ < eps) ∧
      (∀ y ∈ Y, ‖next y‖ < eps) := by
  classical
  obtain ⟨Y, hYX, hdeleted, hfree⟩ := bounded_deletion r Q A X hAr hX
  by_cases hempty : A ∪ Y = ∅
  · have hA : A = ∅ := (Finset.union_eq_empty.mp hempty).1
    have hY : Y = ∅ := (Finset.union_eq_empty.mp hempty).2
    subst A
    subst Y
    exact ⟨∅, old, by simp, hdeleted, hfree, by simp, by simp⟩
  · have hcardPos : 0 < (A ∪ Y).card :=
      Finset.card_pos.mpr (Finset.ne_empty_iff_nonempty.mp hempty)
    have hcardLe : (A ∪ Y).card ≤ r + X.card := by
      calc
        (A ∪ Y).card ≤ A.card + Y.card := Finset.card_union_le A Y
        _ ≤ r + X.card := Nat.add_le_add hAr (Finset.card_le_card hYX)
    obtain ⟨next, hold, hnew⟩ := exists_character_fusion_stage
      hQ hfree old (hbound (A ∪ Y).card hcardPos hcardLe)
    exact ⟨Y, next, hYX, hdeleted, hfree, hold, hnew⟩

end

end TopologyByExample.Wallace

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.Wallace.FusionSchedule
section _Consolidated_004

/-!
# A concrete schedule for the Wallace fusion

This file fixes, once and for all, the numerical parameters used by the character-fusion
construction.  At stage `l`, `accumulatedSize l` is the total size allotted to all earlier
blocks, `protectedBound l` bounds the finite set whose character values must be protected, and
`blockSize l` is the size of the new block.  The identity

`blockSize l = (l + 2) * protectedBound l`

makes the discarded proportion tend to zero.  The errors form a geometric series of total mass
`1 / 32`, leaving a large margin around an initial character value of `1 / 2`.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FusionSchedule.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
one `simpa` repaired for a changed `simp` behaviour (unfolding an unapplied definition); no
statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Wallace
namespace FusionSchedule

noncomputable section

open FiniteCombinatorics

/-- Total number of positions allotted to blocks strictly before stage `l`. -/
def accumulatedSize : ℕ → ℕ
  | 0 => 0
  | l + 1 =>
      accumulatedSize l + (l + 2) * (accumulatedSize l + 2 * l + 2)

/-- Cardinality bound for the protected set at stage `l`. -/
def protectedBound (l : ℕ) : ℕ :=
  accumulatedSize l + 2 * l + 2

/-- Size of the fresh finite block at stage `l`. -/
def blockSize (l : ℕ) : ℕ :=
  (l + 2) * protectedBound l

@[simp]
theorem accumulatedSize_zero : accumulatedSize 0 = 0 := rfl

@[simp]
theorem accumulatedSize_succ (l : ℕ) :
    accumulatedSize (l + 1) = accumulatedSize l + blockSize l := by
  rfl

/-- `accumulatedSize` is exactly the sum of all preceding block sizes. -/
theorem sum_blockSize (l : ℕ) :
    ∑ i ∈ Finset.range l, blockSize i = accumulatedSize l := by
  induction l with
  | zero => simp only [Finset.range_zero, Finset.sum_empty, accumulatedSize_zero]
  | succ l ih =>
      rw [Finset.sum_range_succ, ih, accumulatedSize_succ]

theorem protectedBound_pos (l : ℕ) : 0 < protectedBound l := by
  simp only [protectedBound]
  omega

theorem accumulatedSize_add_le_protectedBound (l : ℕ) :
    accumulatedSize l + l + 2 ≤ protectedBound l := by
  simp only [protectedBound]
  omega

theorem protectedBound_ne_zero (l : ℕ) : protectedBound l ≠ 0 :=
  Nat.ne_of_gt (protectedBound_pos l)

theorem blockSize_pos (l : ℕ) : 0 < blockSize l := by
  simp only [blockSize]
  exact Nat.mul_pos (by omega) (protectedBound_pos l)

theorem blockSize_ne_zero (l : ℕ) : blockSize l ≠ 0 :=
  Nat.ne_of_gt (blockSize_pos l)

/-- The exact discarded-proportion identity behind the density-one argument. -/
theorem protectedBound_div_blockSize (l : ℕ) :
    (protectedBound l : ℝ) / (blockSize l : ℝ) =
      1 / ((l : ℝ) + 2) := by
  rw [blockSize, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat]
  field_simp [protectedBound_ne_zero l]

/-- The proportion of a block which bounded deletion may discard tends to zero. -/
theorem tendsto_protectedBound_div_blockSize :
    Tendsto (fun l : ℕ ↦ (protectedBound l : ℝ) / (blockSize l : ℝ))
      atTop (nhds 0) := by
  have hshift := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
    (tendsto_add_atTop_nat 1)
  have hmain : Tendsto (fun l : ℕ ↦ 1 / ((l : ℝ) + 2)) atTop (nhds 0) := by
    convert hshift using 1
    ext l
    simp only [Function.comp_def, Nat.cast_add, Nat.cast_one]
    ring
  exact hmain.congr' (Eventually.of_forall fun l ↦ (protectedBound_div_blockSize l).symm)

/-- Stage error.  In elementary notation this is `2^(-(l+6))`. -/
def stageError (l : ℕ) : ℝ :=
  (1 / 32 : ℝ) / 2 / 2 ^ l

theorem stageError_pos (l : ℕ) : 0 < stageError l := by
  simp only [stageError]
  positivity

theorem stageError_ne_zero (l : ℕ) : stageError l ≠ 0 :=
  ne_of_gt (stageError_pos l)

/-- Exact geometric-tail identity, convenient for the completeness estimate. -/
theorem stageError_add (L n : ℕ) :
    stageError (L + n) = stageError L / 2 ^ n := by
  simp only [stageError, pow_add]
  ring

/-- The tail beginning at stage `L` has total mass exactly `2 * stageError L`. -/
theorem hasSum_stageError_add (L : ℕ) :
    HasSum (fun n : ℕ ↦ stageError (L + n)) (2 * stageError L) := by
  convert hasSum_geometric_two' (2 * stageError L) using 1
  ext n
  rw [stageError_add]
  ring

theorem summable_stageError_add (L : ℕ) :
    Summable (fun n : ℕ ↦ stageError (L + n)) :=
  (hasSum_stageError_add L).summable

theorem tsum_stageError_add (L : ℕ) :
    ∑' n : ℕ, stageError (L + n) = 2 * stageError L :=
  (hasSum_stageError_add L).tsum_eq

theorem summable_stageError : Summable stageError := by
  simpa only [zero_add] using summable_stageError_add 0

theorem tendsto_stageError : Tendsto stageError atTop (nhds 0) :=
  summable_stageError.tendsto_atTop_zero

/-- The total perturbation budget of the entire fusion is `1/32`. -/
theorem tsum_stageError : ∑' l : ℕ, stageError l = (1 / 32 : ℝ) := by
  simpa only [stageError] using tsum_geometric_two' (1 / 32 : ℝ)

theorem tsum_stageError_pos : 0 < ∑' l : ℕ, stageError l := by
  rw [tsum_stageError]
  norm_num

/-- Even twice the full error budget is far below the initial value `1/2`. -/
theorem two_mul_tsum_stageError_lt_half :
    2 * (∑' l : ℕ, stageError l) < (1 / 2 : ℝ) := by
  rw [tsum_stageError]
  norm_num

/-- The pointwise-limit estimate from the zeroth stage also preserves a nonzero half-turn. -/
theorem two_mul_stageError_zero_lt_half :
    2 * stageError 0 < (1 / 2 : ℝ) := by
  norm_num [stageError]

/-- Independence threshold used before the bounded-deletion step. -/
def independenceBound (l Q : ℕ) : ℕ :=
  deletionIndependenceBound (protectedBound l) Q

/-! ## Uniform Kronecker and deletion bounds -/

/-- Maximum tuple length which can occur at stage `l`. -/
def tupleLengthBound (l : ℕ) : ℕ :=
  protectedBound l + blockSize l

/-- One uniform Kronecker bound for a fixed tuple length.  All groups in the Wallace
construction live in universe zero, so fixing that universe here makes the numerical schedule
literally a single sequence of natural numbers. -/
noncomputable def rawKroneckerBound (l m : ℕ) : ℕ :=
  Classical.choose (exists_uniformKroneckerBound.{0} m (stageError_pos l))

theorem rawKroneckerBound_spec (l m : ℕ) :
    IsUniformKroneckerBound.{0} m (stageError l) (rawKroneckerBound l m) :=
  Classical.choose_spec (exists_uniformKroneckerBound.{0} m (stageError_pos l))

/-- A single relation-height bound which works for every *positive* tuple length possible at
stage `l`.  This is the paper's maximum over `1 ≤ m ≤ R_l + N_l`; the maximum with `1` is used
by the finite disjointness argument.  The empty-tuple case is handled separately below and does
not enter the numerical schedule. -/
noncomputable def kroneckerBound (l : ℕ) : ℕ :=
  max 1 ((Finset.Icc 1 (tupleLengthBound l)).sup (rawKroneckerBound l))

theorem one_le_kroneckerBound (l : ℕ) : 1 ≤ kroneckerBound l := by
  exact Nat.le_max_left _ _

theorem rawKroneckerBound_le (l m : ℕ) (hm0 : 0 < m)
    (hm : m ≤ tupleLengthBound l) :
    rawKroneckerBound l m ≤ kroneckerBound l := by
  apply le_trans _ (Nat.le_max_right 1 _)
  apply Finset.le_sup
  exact Finset.mem_Icc.mpr ⟨hm0, hm⟩

/-- The uniform Kronecker assertion is vacuous for an empty tuple, so no value `q(0, ε_l)` is
needed in the paper's maximum. -/
theorem kroneckerBound_spec_zero (l : ℕ) :
    IsUniformKroneckerBound.{0} 0 (stageError l) (kroneckerBound l) := by
  intro G _inst z t _ht
  exact ⟨0, fun i ↦ Fin.elim0 i⟩

/-- The scheduled height bound is valid for every tuple that can occur at this stage. -/
theorem kroneckerBound_spec (l m : ℕ) (hm : m ≤ tupleLengthBound l) :
    IsUniformKroneckerBound.{0} m (stageError l) (kroneckerBound l) :=
  by
    rcases m with _ | m
    · exact kroneckerBound_spec_zero l
    · exact IsUniformKroneckerBound.mono (rawKroneckerBound_spec l (m + 1))
        (rawKroneckerBound_le l (m + 1) (Nat.succ_pos m) hm)

/-- The independence threshold `M_l` used in the preprocessing of stage `l`. -/
noncomputable def stageIndependenceBound (l : ℕ) : ℕ :=
  independenceBound l (kroneckerBound l)

theorem card_union_le_tupleLengthBound {G : Type*} [DecidableEq G]
    {l : ℕ} {A Y : Finset G}
    (hA : A.card ≤ protectedBound l) (hY : Y.card ≤ blockSize l) :
    (A ∪ Y).card ≤ tupleLengthBound l := by
  calc
    (A ∪ Y).card ≤ A.card + Y.card := Finset.card_union_le A Y
    _ ≤ protectedBound l + blockSize l := Nat.add_le_add hA hY
    _ = tupleLengthBound l := rfl

/-- The bounded-deletion lemma specialized to the numerical schedule. -/
@[nolint unusedArguments]
theorem exists_stage_deletion {G : Type*} [AddCommGroup G] [IsAddTorsionFree G]
    [DecidableEq G]
    {l : ℕ} (A X : Finset G) (hA : A.card ≤ protectedBound l)
    (hX : BoundedIndependent (stageIndependenceBound l) X) :
    ∃ Y : Finset G, Y ⊆ X ∧ (X \ Y).card ≤ A.card ∧
      MixedRelationFree (kroneckerBound l) A Y := by
  classical
  simpa only [stageIndependenceBound, independenceBound] using
    bounded_deletion (protectedBound l) (kroneckerBound l) A X hA hX

end

end FusionSchedule
end TopologyByExample.Wallace

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.Wallace.FusionLimit
section _Consolidated_005

/-!
# Pointwise limits of character fusions

The fusion construction produces a sequence of circle-valued homomorphisms.  Every group
element is eventually protected, so its values form a Cauchy sequence.  This file isolates the
complete metric argument: the pointwise limit is again a homomorphism, and a geometric bound on
a tail gives an explicit bound from the first point of that tail to the limit.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FusionLimit.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
one proof repaired for a `simp` normal-form change; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped ENNReal

universe u

namespace TopologyByExample.Wallace

noncomputable section

variable {G : Type u} [AddGroup G]

/-- A geometric estimate after deleting a finite initial segment implies that the original
sequence is Cauchy. -/
theorem cauchySeq_of_tail_edist_le_geometric_two
    {X : Type*} [PseudoEMetricSpace X] {u : ℕ → X}
    (N : ℕ) (C : ℝ≥0∞) (hC : C ≠ ∞)
    (hstep : ∀ n, edist (u (N + n)) (u (N + n + 1)) ≤ C / 2 ^ n) :
    CauchySeq u := by
  rw [← cauchySeq_shift N]
  apply cauchySeq_of_edist_le_geometric_two C hC
  intro n
  simpa only [Nat.add_comm, Nat.add_assoc] using hstep n

/-- Explicit distance from the beginning of a geometrically controlled tail to its limit. -/
theorem edist_le_of_tail_geometric_two_of_tendsto
    {X : Type*} [PseudoEMetricSpace X] {u : ℕ → X} {a : X}
    (N : ℕ) (C : ℝ≥0∞)
    (hstep : ∀ n, edist (u (N + n)) (u (N + n + 1)) ≤ C / 2 ^ n)
    (hu : Tendsto u atTop (nhds a)) :
    edist (u N) a ≤ 2 * C := by
  let v : ℕ → X := fun n ↦ u (N + n)
  have hvstep : ∀ n, edist (v n) (v (n + 1)) ≤ C / 2 ^ n := by
    intro n
    simpa [v, Nat.add_assoc] using hstep n
  have hvlim : Tendsto v atTop (nhds a) := by
    exact hu.comp ((tendsto_add_atTop_nat N).congr fun n ↦ Nat.add_comm n N)
  simpa [v] using
    edist_le_of_edist_le_geometric_two_of_tendsto₀ C hvstep hvlim

/-- The pointwise limit of a pointwise-Cauchy sequence of additive characters. -/
def pointwiseLimitCharacter
    (f : ℕ → G →+ UnitAddCircle)
    (hf : ∀ x, CauchySeq (fun n ↦ f n x)) : G →+ UnitAddCircle where
  toFun x := limUnder atTop (fun n ↦ f n x)
  map_zero' := by
    apply tendsto_nhds_unique (hf 0).tendsto_limUnder
    simp only [map_zero, tendsto_const_nhds_iff]
  map_add' x y := by
    apply tendsto_nhds_unique (hf (x + y)).tendsto_limUnder
    have hx := (hf x).tendsto_limUnder
    have hy := (hf y).tendsto_limUnder
    simpa only [map_add] using hx.add hy

/-- The defining sequence converges pointwise to `pointwiseLimitCharacter`. -/
theorem tendsto_pointwiseLimitCharacter
    (f : ℕ → G →+ UnitAddCircle)
    (hf : ∀ x, CauchySeq (fun n ↦ f n x)) (x : G) :
    Tendsto (fun n ↦ f n x) atTop (nhds (pointwiseLimitCharacter f hf x)) :=
  (hf x).tendsto_limUnder

end

end TopologyByExample.Wallace

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.Wallace.CountableDisjointization
section _Consolidated_006

/-!
# Disjointizing a countable almost-disjoint family

The block fusion uses a countable subfamily of the fixed almost-disjoint family.  This module
orders any countable index type by an injection into `ℕ` and applies the standard predecessor
deletion.  Each label loses only finitely many points.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/CountableDisjointization.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `let` in a proof; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.Wallace

noncomputable section

open AlmostDisjoint

universe u v

/-- Every countable almost-disjoint family has a pairwise disjoint refinement modulo finite
sets.  Unlike an enumeration by a surjection, this statement also handles finite and empty
index types without duplicate indices. -/
theorem exists_disjoint_refinement_countable
    {ι : Type u} {α : Type v} [Countable ι]
    (family : ι → Set α)
    (had : Pairwise fun i j ↦ (family i ∩ family j).Finite) :
    ∃ refined : ι → Set α,
      (Pairwise fun i j ↦ Disjoint (refined i) (refined j)) ∧
        ∀ i, refined i ⊆ family i ∧ (family i \ refined i).Finite := by
  let rank : ι → ℕ := Classical.choose (exists_injective_nat ι)
  have hrank : Function.Injective rank := Classical.choose_spec (exists_injective_nat ι)
  let : LinearOrder ι := LinearOrder.lift' rank hrank
  have hpred (i : ι) : (Set.Iio i).Finite := by
    have heq : Set.Iio i = rank ⁻¹' Set.Iio (rank i) := by
      ext j
      rfl
    rw [heq]
    exact (Set.finite_Iio (rank i)).preimage hrank.injOn
  refine ⟨disjointize family, pairwise_disjoint_disjointize family, ?_⟩
  intro i
  exact ⟨disjointize_subset family i, disjointize_loss_finite family had i (hpred i)⟩

end

end TopologyByExample.Wallace

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.Wallace.BoundedIndependentMap
section _Consolidated_007

/-!
# Transport of bounded independence through injective homomorphisms

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/BoundedIndependentMap.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
the unused instance argument `[DecidableEq G]` was removed from
`boundedIndependent_of_image`; no other change.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped BigOperators

namespace TopologyByExample.Wallace
namespace FiniteCombinatorics

noncomputable section

universe u v

/-- Bounded independence is reflected by an injective additive homomorphism. -/
theorem boundedIndependent_of_image
    {G : Type u} {H : Type v} [AddCommGroup G] [AddCommGroup H]
    [DecidableEq H]
    (f : G →+ H) (hf : Function.Injective f)
    {M : ℕ} {X : Finset G}
    (himage : BoundedIndependent M (X.image f)) :
    BoundedIndependent M X := by
  classical
  intro c hc hsum x hx
  let d : H → ℤ := fun y ↦ c (Function.invFun f y)
  have hinv (z : G) : Function.invFun f (f z) = z :=
    Function.leftInverse_invFun hf z
  have hd (y : H) (hy : y ∈ X.image f) : Int.natAbs (d y) ≤ M := by
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hy
    simpa [d, hinv] using hc z hz
  have hsumImage : ∑ y ∈ X.image f, d y • y = 0 := by
    rw [Finset.sum_image]
    · calc
        ∑ z ∈ X, d (f z) • f z = f (∑ z ∈ X, c z • z) := by
          rw [map_sum]
          apply Finset.sum_congr rfl
          intro z hz
          simp only [map_zsmul, d, hinv]
        _ = 0 := by rw [hsum, map_zero]
    · exact hf.injOn
  have hzero := himage d hd hsumImage (f x) (Finset.mem_image_of_mem f hx)
  simpa [d, hinv] using hzero

end

end FiniteCombinatorics
end TopologyByExample.Wallace

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.Wallace.ConcreteLocalSetup
section _Consolidated_008

/-!
# The concrete countable block schedule around one nonzero vector

For one nonzero vector `x`, only codes whose fresh coordinates lie in its dependency closure
matter to the local fusion.  They form a countable type.  This module disjointizes their fixed
almost-disjoint labels, selects the unique active code at each block label, and defines the
finite independent set presented to bounded deletion at that stage.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/ConcreteLocalSetup.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
since a `Set` is no longer coerced to a predicate, `Function.Embedding.subtype`
and `Finsupp.subtypeDomain` are applied to `(· ∈ closure N hN M x)` (in `closureInclusion`,
`closureInclusion_apply` and `localDifference`); `relevantLabels_pairwise` made public (it is
used in the exposed body of `refinedLabel`); proofs repaired, numeric subtype projections
replaced by `.val`/`.property`, and `letI` replaced by `have` in proofs.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.Wallace
namespace ConcreteLocalSetup

noncomputable section

open TriangularPreprocess
open ConcreteData
open ConcreteClosure
open FiniteCombinatorics

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- Codes whose prescribed basis coordinate belongs to the local dependency closure of `x`. -/
abbrev RelevantCode (x : ContinuumFreeGroup) :=
  {a : ContinuumIndex // codeIndex a ∈ closure N hN M x}

theorem relevantCode_countable (x : ContinuumFreeGroup) :
    Countable (RelevantCode N hN M x) := by
  exact (countable_preimage_of_injective codeIndex (closure_countable N hN M x)).to_subtype

theorem relevantLabels_pairwise (x : ContinuumFreeGroup) :
    Pairwise fun a b : RelevantCode N hN M x ↦
      (label a.val ∩ label b.val).Finite := by
  intro a b hab
  apply label_inter_finite
  intro heq
  apply hab
  exact Subtype.ext heq

/-- Pairwise disjoint labels obtained by deleting finitely many points from each relevant
almost-disjoint label. -/
def refinedLabel (x : ContinuumFreeGroup) : RelevantCode N hN M x → Set ℕ := by
  letI : Countable (RelevantCode N hN M x) := relevantCode_countable N hN M x
  exact Classical.choose
    (exists_disjoint_refinement_countable
      (fun a : RelevantCode N hN M x ↦ label a.val)
      (relevantLabels_pairwise N hN M x))

theorem refinedLabel_pairwise (x : ContinuumFreeGroup) :
    Pairwise fun a b : RelevantCode N hN M x ↦
      Disjoint (refinedLabel N hN M x a) (refinedLabel N hN M x b) := by
  have : Countable (RelevantCode N hN M x) := relevantCode_countable N hN M x
  exact (Classical.choose_spec
    (exists_disjoint_refinement_countable
      (fun a : RelevantCode N hN M x ↦ label a.val)
      (relevantLabels_pairwise N hN M x))).1

theorem refinedLabel_subset (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) :
    refinedLabel N hN M x a ⊆ label a.val := by
  have : Countable (RelevantCode N hN M x) := relevantCode_countable N hN M x
  exact (Classical.choose_spec
    (exists_disjoint_refinement_countable
      (fun a : RelevantCode N hN M x ↦ label a.val)
      (relevantLabels_pairwise N hN M x))).2 a |>.1

theorem label_diff_refinedLabel_finite
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) :
    (label a.val \ refinedLabel N hN M x a).Finite := by
  have : Countable (RelevantCode N hN M x) := relevantCode_countable N hN M x
  exact (Classical.choose_spec
    (exists_disjoint_refinement_countable
      (fun a : RelevantCode N hN M x ↦ label a.val)
      (relevantLabels_pairwise N hN M x))).2 a |>.2

theorem refinedLabel_unique (x : ContinuumFreeGroup) {l : ℕ}
    {a b : RelevantCode N hN M x}
    (ha : l ∈ refinedLabel N hN M x a)
    (hb : l ∈ refinedLabel N hN M x b) : a = b := by
  by_contra hab
  exact Set.disjoint_left.mp (refinedLabel_pairwise N hN M x hab) ha hb

/-- The unique relevant code scheduled at label `l`, if there is one. -/
def activeCode (x : ContinuumFreeGroup) (l : ℕ) :
    Option (RelevantCode N hN M x) := by
  classical
  exact if h : ∃ a, l ∈ refinedLabel N hN M x a then
    some (Classical.choose h) else none

theorem activeCode_eq_some_of_mem (x : ContinuumFreeGroup) (l : ℕ)
    (a : RelevantCode N hN M x) (ha : l ∈ refinedLabel N hN M x a) :
    activeCode N hN M x l = some a := by
  classical
  unfold activeCode
  split
  · rename_i h
    congr 1
    exact refinedLabel_unique N hN M x (Classical.choose_spec h) ha
  · rename_i h
    exact (h ⟨a, ha⟩).elim

theorem mem_refinedLabel_of_activeCode_eq_some
    (x : ContinuumFreeGroup) (l : ℕ) (a : RelevantCode N hN M x)
    (h : activeCode N hN M x l = some a) :
    l ∈ refinedLabel N hN M x a := by
  classical
  unfold activeCode at h
  split at h
  · rename_i hex
    have hchosen : Classical.choose hex = a := Option.some.inj h
    simpa only [hchosen] using Classical.choose_spec hex
  · simp only [reduceCtorEq] at h

theorem activeCode_eq_some_iff
    (x : ContinuumFreeGroup) (l : ℕ) (a : RelevantCode N hN M x) :
    activeCode N hN M x l = some a ↔ l ∈ refinedLabel N hN M x a :=
  ⟨mem_refinedLabel_of_activeCode_eq_some N hN M x l a,
    activeCode_eq_some_of_mem N hN M x l a⟩

/-- The fresh shifted set presented to bounded deletion at stage `l`. -/
def activeBlock (x : ContinuumFreeGroup) (l : ℕ) : Finset ContinuumFreeGroup :=
  match activeCode N hN M x l with
  | none => ∅
  | some a => differenceBlock N hN M a.val l

theorem activeBlock_eq_of_mem (x : ContinuumFreeGroup) (l : ℕ)
    (a : RelevantCode N hN M x) (ha : l ∈ refinedLabel N hN M x a) :
    activeBlock N hN M x l = differenceBlock N hN M a.val l := by
  simp only [activeBlock, activeCode_eq_some_of_mem N hN M x l a ha]

theorem activeBlock_boundedIndependent (x : ContinuumFreeGroup) (l : ℕ) :
    BoundedIndependent (M l) (activeBlock N hN M x l) := by
  unfold activeBlock
  split
  · simp [BoundedIndependent]
  · rename_i a hactive
    exact differenceBlock_boundedIndependent N hN M a.val l

theorem activeBlock_card_le (x : ContinuumFreeGroup) (l : ℕ) :
    (activeBlock N hN M x l).card ≤ N l := by
  unfold activeBlock
  split
  · simp only [Finset.card_empty, zero_le]
  · rename_i a hactive
    calc
      (differenceBlock N hN M a.val l).card ≤ (blockPositions N hN l).card := by
        exact Finset.card_image_le
      _ = N l := blockPositions_card N hN l

/-! ## Restriction to the countable local free group -/

/-- Inclusion of the free group on the closure coordinates into the ambient free group. -/
def closureInclusion (x : ContinuumFreeGroup) :
    (closure N hN M x →₀ ℤ) →+ ContinuumFreeGroup :=
  by
    classical
    exact Finsupp.embDomain.addMonoidHom (.subtype (· ∈ closure N hN M x))

theorem closureInclusion_apply (x : ContinuumFreeGroup)
    (z : closure N hN M x →₀ ℤ) :
    closureInclusion N hN M x z =
      Finsupp.embDomain (.subtype (· ∈ closure N hN M x)) z := by
  classical
  rfl

theorem closureInclusion_injective (x : ContinuumFreeGroup) :
    Function.Injective (closureInclusion N hN M x) := by
  intro y z h
  rw [closureInclusion_apply, closureInclusion_apply] at h
  exact Finsupp.embDomain_injective _ h

/-- The shifted prepared value, restricted to the local closure. -/
def localDifference (x : ContinuumFreeGroup)
    (a : RelevantCode N hN M x) (n : ℕ) : closure N hN M x →₀ ℤ :=
  by
    classical
    exact Finsupp.subtypeDomain (· ∈ closure N hN M x)
      (prepared N hN M a.val n - codeBasisVector a.val)

private theorem difference_support_subset_closure
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (n : ℕ) :
    ∀ i ∈ (prepared N hN M a.val n - codeBasisVector a.val).support,
      i ∈ closure N hN M x := by
  intro i hi
  by_contra hiD
  have hprep0 : prepared N hN M a.val n i = 0 := by
    by_contra hne
    apply hiD
    exact prepared_support_mem_closure N hN M x a.val a.property n i
      (Finsupp.mem_support_iff.mpr hne)
  have hbasis0 : codeBasisVector a.val i = 0 := by
    by_cases hai : codeIndex a.val = i
    · apply (hiD (hai ▸ a.property)).elim
    · simp only [codeBasisVector, ne_eq, hai, not_false_eq_true, Finsupp.single_eq_of_ne']
  have hne :
      (prepared N hN M a.val n - codeBasisVector a.val) i ≠ 0 :=
    Finsupp.mem_support_iff.mp hi
  exact hne (by simp [hprep0, hbasis0])

theorem closureInclusion_localDifference
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (n : ℕ) :
    closureInclusion N hN M x (localDifference N hN M x a n) =
      prepared N hN M a.val n - codeBasisVector a.val := by
  classical
  rw [closureInclusion_apply, ← Finsupp.extendDomain_eq_embDomain_subtype]
  exact Finsupp.extendDomain_subtypeDomain
    (prepared N hN M a.val n - codeBasisVector a.val)
    (difference_support_subset_closure N hN M x a n)

theorem localDifference_injective
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) :
    Function.Injective (localDifference N hN M x a) := by
  intro m n hmn
  apply preparedDifference_injective N hN M a.val
  change prepared N hN M a.val m - codeBasisVector a.val =
    prepared N hN M a.val n - codeBasisVector a.val
  rw [← closureInclusion_localDifference N hN M x a m,
    ← closureInclusion_localDifference N hN M x a n, hmn]

/-- The independent shifted set in one block, now inside the countable local group. -/
def localDifferenceBlock (x : ContinuumFreeGroup)
    (a : RelevantCode N hN M x) (l : ℕ) :
    Finset (closure N hN M x →₀ ℤ) :=
  (blockPositions N hN l).image (localDifference N hN M x a)

theorem localDifferenceBlock_card
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (l : ℕ) :
    (localDifferenceBlock N hN M x a l).card = N l := by
  rw [localDifferenceBlock,
    Finset.card_image_iff.mpr (localDifference_injective N hN M x a).injOn,
    blockPositions_card]

theorem localDifferenceBlock_image_inclusion
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (l : ℕ) :
    (localDifferenceBlock N hN M x a l).image (closureInclusion N hN M x) =
      differenceBlock N hN M a.val l := by
  rw [localDifferenceBlock, differenceBlock, Finset.image_image]
  apply Finset.image_congr
  intro n hn
  exact closureInclusion_localDifference N hN M x a n

theorem localDifferenceBlock_boundedIndependent
    (x : ContinuumFreeGroup) (a : RelevantCode N hN M x) (l : ℕ) :
    BoundedIndependent (M l) (localDifferenceBlock N hN M x a l) := by
  apply boundedIndependent_of_image (closureInclusion N hN M x)
    (closureInclusion_injective N hN M x)
  rw [localDifferenceBlock_image_inclusion]
  exact differenceBlock_boundedIndependent N hN M a.val l

/-- The active finite set inside the local free group. -/
def localActiveBlock (x : ContinuumFreeGroup) (l : ℕ) :
    Finset (closure N hN M x →₀ ℤ) :=
  match activeCode N hN M x l with
  | none => ∅
  | some a => localDifferenceBlock N hN M x a l

theorem localActiveBlock_eq_of_mem (x : ContinuumFreeGroup) (l : ℕ)
    (a : RelevantCode N hN M x) (ha : l ∈ refinedLabel N hN M x a) :
    localActiveBlock N hN M x l = localDifferenceBlock N hN M x a l := by
  simp only [localActiveBlock, activeCode_eq_some_of_mem N hN M x l a ha]

theorem localActiveBlock_boundedIndependent (x : ContinuumFreeGroup) (l : ℕ) :
    BoundedIndependent (M l) (localActiveBlock N hN M x l) := by
  unfold localActiveBlock
  split
  · simp [BoundedIndependent]
  · rename_i a hactive
    exact localDifferenceBlock_boundedIndependent N hN M x a l

theorem localActiveBlock_card_le (x : ContinuumFreeGroup) (l : ℕ) :
    (localActiveBlock N hN M x l).card ≤ N l := by
  unfold localActiveBlock
  split
  · simp only [Finset.card_empty, zero_le]
  · rename_i a hactive
    rw [localDifferenceBlock_card]

theorem localActiveBlock_card_eq_of_mem (x : ContinuumFreeGroup) (l : ℕ)
    (a : RelevantCode N hN M x) (ha : l ∈ refinedLabel N hN M x a) :
    (localActiveBlock N hN M x l).card = N l := by
  rw [localActiveBlock_eq_of_mem N hN M x l a ha,
    localDifferenceBlock_card]

end

end ConcreteLocalSetup
end TopologyByExample.Wallace

end
end _Consolidated_008

-- Source: TopologyByExample.Spaces.Wallace.BlockLimit
section _Consolidated_009

/-!
# Limits along block-density ultrafilters

A free ultrafilter cannot remain in finitely many finite blocks.  Consequently the block label
of an ultrafilter-generic position tends to infinity.  This turns the vanishing geometric error
on a retained member of the ultrafilter into convergence to zero in the circle.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/BlockLimit.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
deprecated `Set.mem_setOf_eq`/`Set.compl_setOf` replaced by `Set.mem_ofPred_eq`/
`Set.compl_ofPred`; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace

noncomputable section

open TriangularPreprocess

/-- Along a free ultrafilter, the label of the finite block containing `n` tends to infinity. -/
theorem tendsto_blockOf_atTop
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) {p : Ultrafilter ℕ}
    (hp : (p : Filter ℕ) ≤ cofinite) :
    Tendsto (blockOf N hN) p atTop := by
  rw [Filter.tendsto_atTop]
  intro L
  have hfinite : {n : ℕ | blockOf N hN n < L}.Finite := by
    have heq : {n : ℕ | blockOf N hN n < L} =
        ⋃ l ∈ Set.Iio L, {n : ℕ | blockOf N hN n = l} := by
      ext n
      simp only [Set.mem_ofPred_eq, Set.mem_iUnion, exists_prop]
      constructor
      · intro hn
        exact ⟨blockOf N hN n, hn, rfl⟩
      · rintro ⟨l, hl, hnl⟩
        simpa only [hnl, mem_Iio] using hl
    rw [heq]
    exact (Set.finite_Iio L).biUnion fun l _hl ↦ blockFiber_finite N hN l
  have hcompl : {n : ℕ | ¬ blockOf N hN n < L} ∈ (cofinite : Filter ℕ) := by
    simpa only [Set.compl_ofPred] using hfinite.compl_mem_cofinite
  have hlarge : {n : ℕ | L ≤ blockOf N hN n} ∈ (cofinite : Filter ℕ) := by
    simpa only [not_lt] using hcompl
  exact hp hlarge

/-- The scheduled error evaluated at the block label tends to zero along every free
ultrafilter. -/
theorem tendsto_stageError_blockOf
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) {p : Ultrafilter ℕ}
    (hp : (p : Filter ℕ) ≤ cofinite) :
    Tendsto (fun n ↦ FusionSchedule.stageError (blockOf N hN n)) p (nhds 0) :=
  FusionSchedule.tendsto_stageError.comp (tendsto_blockOf_atTop N hN hp)

/-- If a circle-valued sequence is bounded by twice the scheduled error on a member of a free
ultrafilter, then it converges to zero along that ultrafilter. -/
theorem tendsto_zero_of_norm_le_stageError_on_mem
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) {p : Ultrafilter ℕ}
    (hp : (p : Filter ℕ) ≤ cofinite)
    {f : ℕ → UnitAddCircle} {U : Set ℕ} (hU : U ∈ p)
    (hbound : ∀ n ∈ U,
      ‖f n‖ ≤ 2 * FusionSchedule.stageError (blockOf N hN n)) :
    Tendsto f p (nhds 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  have hupper : Tendsto
      (fun n ↦ 2 * FusionSchedule.stageError (blockOf N hN n)) p (nhds 0) := by
    simpa using
      ((tendsto_const_nhds : Tendsto (fun _ : ℕ ↦ (2 : ℝ)) p (nhds 2)).mul
        (tendsto_stageError_blockOf N hN hp))
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le'
      (tendsto_const_nhds : Tendsto (fun _ : ℕ ↦ (0 : ℝ)) p (nhds 0)) hupper
  · exact Eventually.of_forall fun n ↦ norm_nonneg (f n)
  · filter_upwards [hU] with n hn
    exact hbound n hn

end

end TopologyByExample.Wallace

end
end _Consolidated_009

-- Source: TopologyByExample.Spaces.Wallace.LocalFusion
section _Consolidated_010

/-!
# A local character-fusion core

This file packages the analytic part of the countable fusion separately from the finite stage
constructor.  A `FusionRun` records exactly the output of successive applications of bounded
deletion and `exists_character_fusion_stage`: characters, protected finite sets, and retained
new sets.  From these *proved finite-stage certificates* we construct the pointwise limit
character and derive:

* extension/detection of the distinguished element;
* estimates on every retained block;
* local ultrafilter admissibility.

The second half of the file carries out the scheduling induction for the concrete Wallace data.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/LocalFusion.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; the auxiliary
abbreviations `states` and `step` made public (they occur in public statements); since a `Set` is no
longer coerced to a predicate, `Finsupp.subtypeDomain` is applied to `(· ∈ closure N hN M x)` in
`ConcreteCodeBlocks.tendsto_prepared` and `LocalRunCertificate`; one `simpa` proof repaired, long
lines wrapped and numeric subtype projections replaced by `.val`/`.property`. For this repository's
linters, docstrings were added to the data fields of `DeletionStage`, `CodeBlocks`, `FusionState`,
`FusionStep`, `ScheduledRunCertificate`, `ConcreteCodeBlocks` and `LocalRunCertificate`.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace
namespace LocalFusion

noncomputable section

universe u

open FiniteCombinatorics

/-! ## The bounded-deletion input to one stage -/

/-- A retained finite subset of `X` supplied by the bounded-deletion theorem. -/
structure DeletionStage {G : Type u} [AddCommGroup G] [DecidableEq G]
    (A X : Finset G) (Q : ℕ) where
  /-- The retained subset. -/
  retained : Finset G
  retained_subset : retained ⊆ X
  deleted_card_le : (X \ retained).card ≤ A.card
  mixedRelationFree : MixedRelationFree Q A retained

/-- The existing bounded-deletion theorem produces a complete stage certificate. -/
@[nolint unusedArguments]
theorem exists_deletionStage {G : Type u} [AddCommGroup G] [IsAddTorsionFree G]
    [DecidableEq G]
    (r Q : ℕ) (A X : Finset G) (hAr : A.card ≤ r)
    (hX : BoundedIndependent (deletionIndependenceBound r Q) X) :
    Nonempty (DeletionStage A X Q) := by
  classical
  obtain ⟨Y, hYX, hcard, hfree⟩ := bounded_deletion r Q A X hAr hX
  exact ⟨⟨Y, hYX, hcard, hfree⟩⟩

/-- A scheduled bounded-deletion and finite-fusion stage. -/
theorem exists_character_after_deletion
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (l : ℕ) (A X : Finset G)
    (hA : A.card ≤ FusionSchedule.protectedBound l)
    (hXcard : X.card ≤ FusionSchedule.blockSize l)
    (hX : BoundedIndependent (FusionSchedule.stageIndependenceBound l) X)
    (old : G →+ UnitAddCircle) :
    ∃ (Y : Finset G) (next : G →+ UnitAddCircle),
      Y ⊆ X ∧ (X \ Y).card ≤ A.card ∧
      (∀ a ∈ A, ‖next a - old a‖ < FusionSchedule.stageError l) ∧
      (∀ y ∈ Y, ‖next y‖ < FusionSchedule.stageError l) := by
  classical
  obtain ⟨Y, hYX, hcard, hfree⟩ := FusionSchedule.exists_stage_deletion A X hA hX
  have hYcard : Y.card ≤ FusionSchedule.blockSize l := by
    exact (Finset.card_le_card hYX).trans hXcard
  have htuple := FusionSchedule.card_union_le_tupleLengthBound hA hYcard
  obtain ⟨next, hold, hzero⟩ := exists_character_fusion_stage
    (FusionSchedule.one_le_kroneckerBound l) hfree old
    (FusionSchedule.kroneckerBound_spec l (A ∪ Y).card htuple)
  exact ⟨Y, next, hYX, hcard, hold, hzero⟩

/-! ## Certified countable runs and their pointwise limits -/

/-- Data produced by the local fusion induction.  Every field is a checkable mathematical
certificate: there is no assertion that an arbitrary run exists.  The finite scheduling
induction and the uniform Kronecker theorem populate these fields directly. -/
structure FusionRun (G : Type u) [AddCommGroup G] where
  /-- The character after stage `l`. -/
  character : ℕ → G →+ UnitAddCircle
  /-- The finite set protected while passing from stage `l` to `l+1`. -/
  guardSet : ℕ → Finset G
  /-- New points retained after bounded deletion at stage `l`. -/
  retained : ℕ → Finset G
  /-- Every element is protected at all sufficiently late stages. -/
  eventually_protected : ∀ g : G, ∀ᶠ l in atTop, g ∈ guardSet l
  /-- Consecutive characters are close on protected points. -/
  protected_step : ∀ l g, g ∈ guardSet l →
    dist (character l g) (character (l + 1) g) ≤ FusionSchedule.stageError l
  /-- A retained point is nearly annihilated when it is introduced. -/
  retained_at_stage : ∀ l g, g ∈ retained l →
    ‖character (l + 1) g‖ ≤ FusionSchedule.stageError l
  /-- Once introduced, retained points are protected forever. -/
  retained_protected : ∀ l g, g ∈ retained l →
    ∀ k, l + 1 ≤ k → g ∈ guardSet k

namespace FusionRun

variable {G : Type u} [AddCommGroup G]

/-- A pointwise tail of a certified fusion has the geometric step estimate. -/
theorem tail_step_le (R : FusionRun G) (g : G) :
    ∃ L : ℕ, ∀ n : ℕ,
      dist (R.character (L + n) g) (R.character (L + n + 1) g) ≤
        FusionSchedule.stageError (L + n) := by
  obtain ⟨L, hL⟩ := eventually_atTop.1 (R.eventually_protected g)
  refine ⟨L, fun n ↦ ?_⟩
  have hmem : g ∈ R.guardSet (L + n) := hL _ (Nat.le_add_right L n)
  simpa only [Nat.add_assoc] using R.protected_step (L + n) g hmem

/-- Every coordinate of a certified fusion is Cauchy. -/
theorem cauchySeq (R : FusionRun G) (g : G) :
    CauchySeq (fun l ↦ R.character l g) := by
  obtain ⟨L, hstep⟩ := R.tail_step_le g
  rw [← cauchySeq_shift L]
  have hcauchy : CauchySeq (fun n ↦ R.character (L + n) g) :=
    cauchySeq_of_dist_le_of_summable
      (fun n ↦ FusionSchedule.stageError (L + n)) hstep
      (FusionSchedule.summable_stageError_add L)
  simpa only [Nat.add_comm] using hcauchy

/-- The local character obtained as the pointwise limit of a certified run. -/
def limitCharacter (R : FusionRun G) : G →+ UnitAddCircle :=
  pointwiseLimitCharacter R.character R.cauchySeq

theorem tendsto_limitCharacter (R : FusionRun G) (g : G) :
    Tendsto (fun l ↦ R.character l g) atTop (nhds (R.limitCharacter g)) :=
  tendsto_pointwiseLimitCharacter R.character R.cauchySeq g

/-- The final value of a retained point is bounded by twice the stage error: one stage error
when the point is introduced, plus the subsequent geometric tail. -/
theorem norm_limitCharacter_le_of_mem_retained (R : FusionRun G)
    (l : ℕ) {g : G} (hg : g ∈ R.retained l) :
    ‖R.limitCharacter g‖ ≤ 2 * FusionSchedule.stageError l := by
  have htail : ∀ n : ℕ,
      dist (R.character (l + 1 + n) g) (R.character (l + 1 + n + 1) g) ≤
        FusionSchedule.stageError (l + 1 + n) := by
    intro n
    apply R.protected_step
    apply R.retained_protected l g hg
    omega
  have hconv : Tendsto (fun n ↦ R.character (l + 1 + n) g) atTop
      (nhds (R.limitCharacter g)) := by
    refine ((R.tendsto_limitCharacter g).comp (tendsto_add_atTop_nat (l + 1))).congr
      fun n ↦ ?_
    rw [Function.comp_apply, Nat.add_comm n]
  have hdist : dist (R.character (l + 1) g) (R.limitCharacter g) ≤
      2 * FusionSchedule.stageError (l + 1) := by
    have := dist_le_tsum_of_dist_le_of_tendsto₀
      (fun n ↦ FusionSchedule.stageError (l + 1 + n)) htail
      (FusionSchedule.summable_stageError_add (l + 1)) hconv
    simpa only [FusionSchedule.tsum_stageError_add] using this
  calc
    ‖R.limitCharacter g‖ ≤
        ‖R.character (l + 1) g‖ +
          dist (R.character (l + 1) g) (R.limitCharacter g) := by
      simpa [dist_eq_norm, norm_sub_rev] using
        norm_add_le (R.character (l + 1) g)
          (R.limitCharacter g - R.character (l + 1) g)
    _ ≤ FusionSchedule.stageError l +
          2 * FusionSchedule.stageError (l + 1) :=
      add_le_add (R.retained_at_stage l g hg) hdist
    _ = 2 * FusionSchedule.stageError l := by
      have herr : FusionSchedule.stageError (l + 1) =
          FusionSchedule.stageError l / 2 := by
        simpa only [pow_one] using FusionSchedule.stageError_add l 1
      rw [herr]
      ring

/-! ## Initial detection -/

/-- If a distinguished point is protected at every stage and has prescribed initial value, its
limit remains close to that value. -/
theorem dist_limitCharacter_le_initial (R : FusionRun G) (x : G)
    (hprotect : ∀ l, x ∈ R.guardSet l) :
    dist (R.character 0 x) (R.limitCharacter x) ≤
      ∑' l, FusionSchedule.stageError l := by
  have h := dist_le_tsum_of_dist_le_of_tendsto
    FusionSchedule.stageError (fun l ↦ R.protected_step l x (hprotect l))
    FusionSchedule.summable_stageError (R.tendsto_limitCharacter x) 0
  simpa only [zero_add] using h

/-- Starting at the half-period and protecting `x` throughout makes the limiting character
nonzero. -/
theorem limitCharacter_ne_zero_of_initial_half (R : FusionRun G) {x : G}
    (hhalf : R.character 0 x = ((1 / 2 : ℝ) : UnitAddCircle))
    (hprotect : ∀ l, x ∈ R.guardSet l) :
    R.limitCharacter x ≠ 0 := by
  intro hzero
  have hdist := R.dist_limitCharacter_le_initial x hprotect
  rw [hhalf, hzero, dist_zero_right, AddCircle.norm_half_period_eq,
    FusionSchedule.tsum_stageError] at hdist
  norm_num at hdist

/-! ## Retained blocks imply local ultrafilter admissibility -/

/-- Abstract block data associated with one relevant code in the local closure. -/
structure CodeBlocks (R : FusionRun G) where
  /-- The ultrafilter. -/
  p : Ultrafilter ℕ
  /-- The blocks. -/
  block : ℕ → Finset ℕ
  /-- The labels of the blocks used. -/
  labels : Set ℕ
  /-- The positions deleted from each block. -/
  deletions : ℕ → Finset ℕ
  /-- The difference sequence. -/
  difference : ℕ → G
  retained_mem : (⋃ l ∈ labels, ↑(block l \ deletions l)) ∈ p
  retained_in_stage : ∀ l n, l ∈ labels → n ∈ block l \ deletions l →
    difference n ∈ R.retained l

/-- On every retained index, the norm of the limiting character is controlled by twice the
stage error of the unique block containing that index. -/
theorem norm_limit_difference_le_on_retained (R : FusionRun G) (B : CodeBlocks R)
    {n : ℕ} (hn : n ∈ ⋃ l ∈ B.labels, ↑(B.block l \ B.deletions l)) :
    ∃ l ∈ B.labels, n ∈ B.block l \ B.deletions l ∧
      ‖R.limitCharacter (B.difference n)‖ ≤
        2 * FusionSchedule.stageError l := by
  simp only [Set.mem_iUnion] at hn
  obtain ⟨l, hl⟩ := hn
  obtain ⟨hlab, hnblock⟩ := hl
  refine ⟨l, hlab, hnblock, ?_⟩
  exact R.norm_limitCharacter_le_of_mem_retained
    l (B.retained_in_stage l n hlab hnblock)

/-- If retained indices determine block labels tending to infinity, the limiting character of
the difference sequence tends to zero along the fixed ultrafilter. -/
theorem tendsto_limit_difference_zero (R : FusionRun G) (B : CodeBlocks R)
    (blockOf : ℕ → ℕ)
    (hblockOf : ∀ l n, n ∈ B.block l → blockOf n = l)
    (hblockTendsto : Tendsto blockOf B.p atTop) :
    Tendsto (fun n ↦ R.limitCharacter (B.difference n)) B.p (nhds 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have herr : Tendsto (fun l ↦ 2 * FusionSchedule.stageError l) atTop (nhds 0) := by
    simpa only [mul_zero] using FusionSchedule.tendsto_stageError.const_mul 2
  have hevent : ∀ᶠ l in atTop, 2 * FusionSchedule.stageError l < ε :=
    (Metric.tendsto_nhds.mp herr ε hε).mono fun l hl ↦ by
      simpa only [dist_zero_right, norm_mul, Real.norm_ofNat, Real.norm_eq_abs,
          abs_of_pos (FusionSchedule.stageError_pos l)] using hl
  have heventP : ∀ᶠ n in B.p, 2 * FusionSchedule.stageError (blockOf n) < ε :=
    hblockTendsto hevent
  filter_upwards [B.retained_mem, heventP] with n hnret hnerr
  obtain ⟨l, _hlab, hnblock, hnorm⟩ :=
    R.norm_limit_difference_le_on_retained B hnret
  have hlabel : blockOf n = l := hblockOf l n (Finset.mem_sdiff.mp hnblock).1
  rw [dist_zero_right]
  exact hnorm.trans_lt (by simpa [hlabel] using hnerr)

/-- Concrete block-position version of `tendsto_limit_difference_zero`.  Here freeness of the
ultrafilter and the partition theorem for `blockPositions` supply the required divergence of
block labels automatically. -/
theorem tendsto_limit_difference_zero_of_blockPositions (R : FusionRun G)
    (B : CodeBlocks R) (N : ℕ → ℕ) (hN : ∀ l, 0 < N l)
    (hp : (B.p : Filter ℕ) ≤ cofinite)
    (hblock : ∀ l, B.block l = TriangularPreprocess.blockPositions N hN l) :
    Tendsto (fun n ↦ R.limitCharacter (B.difference n)) B.p (nhds 0) := by
  apply tendsto_zero_of_norm_le_stageError_on_mem N hN hp B.retained_mem
  intro n hn
  obtain ⟨l, _hlab, hnblock, hnorm⟩ :=
    R.norm_limit_difference_le_on_retained B hn
  have hnposition : n ∈ TriangularPreprocess.blockPositions N hN l := by
    simpa only [← hblock l] using (Finset.mem_sdiff.mp hnblock).1
  have hlabel : TriangularPreprocess.blockOf N hN n = l :=
    (TriangularPreprocess.mem_blockPositions_iff N hN).mp hnposition
  simpa only [hlabel] using hnorm

/-- Additivity turns convergence of the differences into the required local admissibility
equation. -/
theorem tendsto_limit_prepared (R : FusionRun G) (B : CodeBlocks R)
    (prepared : ℕ → G) (basis : G)
    (hdifference : ∀ n, B.difference n = prepared n - basis)
    (hzero : Tendsto (fun n ↦ R.limitCharacter (B.difference n)) B.p (nhds 0)) :
    Tendsto (fun n ↦ R.limitCharacter (prepared n)) B.p
      (nhds (R.limitCharacter basis)) := by
  have heq : ∀ n, R.limitCharacter (prepared n) =
      R.limitCharacter (B.difference n) + R.limitCharacter basis := by
    intro n
    have hgroup : prepared n = B.difference n + basis := by
      rw [hdifference]
      abel
    rw [hgroup, map_add]
  have hadd : Tendsto
      (fun n ↦ R.limitCharacter (B.difference n) + R.limitCharacter basis) B.p
      (nhds (R.limitCharacter basis)) := by
    simpa only [zero_add] using hzero.add_const (R.limitCharacter basis)
  exact hadd.congr' (Eventually.of_forall fun n ↦ (heq n).symm)

end FusionRun

/-! ## A generic concrete scheduling recursion -/

/-- The finite state before stage `l`: its character and the union of every set retained at
earlier stages.  The cardinality invariant is the exact invariant used by `protectedBound`. -/
structure FusionState (G : Type) [AddCommGroup G] (l : ℕ) where
  /-- The character before the stage. -/
  character : G →+ UnitAddCircle
  /-- The union of the sets retained at earlier stages. -/
  pastRetained : Finset G
  pastRetained_card_le : pastRetained.card ≤ FusionSchedule.accumulatedSize l

/-- The stage guard contains the distinguished point, an initial segment of a surjective
enumeration, and every point retained before the stage. -/
def stageGuard {G : Type} [AddCommGroup G] [DecidableEq G]
    (enumeration : ℕ → G) (x : G) (l : ℕ) (S : FusionState G l) : Finset G :=
  S.pastRetained ∪ {x} ∪ (Finset.range (l + 1)).image enumeration

theorem stageGuard_card_le {G : Type} [AddCommGroup G] [DecidableEq G]
    (enumeration : ℕ → G) (x : G) (l : ℕ) (S : FusionState G l) :
    (stageGuard enumeration x l S).card ≤ FusionSchedule.protectedBound l := by
  calc
    (stageGuard enumeration x l S).card ≤
        (S.pastRetained ∪ {x}).card +
          ((Finset.range (l + 1)).image enumeration).card :=
      Finset.card_union_le _ _
    _ ≤ (S.pastRetained.card + 1) + (l + 1) := by
      apply Nat.add_le_add
      · exact (Finset.card_union_le S.pastRetained {x}).trans_eq (by simp)
      · exact (Finset.card_image_le.trans_eq (Finset.card_range (l + 1)))
    _ = S.pastRetained.card + l + 2 := by omega
    _ ≤ FusionSchedule.accumulatedSize l + l + 2 := by
      exact Nat.add_le_add_right
        (Nat.add_le_add_right S.pastRetained_card_le l) 2
    _ ≤ FusionSchedule.protectedBound l :=
      FusionSchedule.accumulatedSize_add_le_protectedBound l

/-- All data selected at one fusion stage. -/
structure FusionStep {G : Type} [AddCommGroup G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (l : ℕ) (S : FusionState G l) where
  /-- The set retained at this stage. -/
  retained : Finset G
  /-- The character after this stage. -/
  next : G →+ UnitAddCircle
  retained_subset : retained ⊆ fresh l
  deleted_card_le : (fresh l \ retained).card ≤ (stageGuard enumeration x l S).card
  protected_closeness : ∀ g ∈ stageGuard enumeration x l S,
    dist (S.character g) (next g) ≤ FusionSchedule.stageError l
  retained_small : ∀ g ∈ retained, ‖next g‖ ≤ FusionSchedule.stageError l

/-- The finite deletion/fusion theorem supplies the next state at every stage. -/
theorem fusionStep_nonempty
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (l : ℕ) (S : FusionState G l) :
    Nonempty (FusionStep fresh enumeration x l S) := by
  classical
  obtain ⟨Y, next, hsubset, hdeleted, hprotected, hsmall⟩ :=
    exists_character_after_deletion l (stageGuard enumeration x l S) (fresh l)
      (stageGuard_card_le enumeration x l S) (hfresh_card l)
      (hfresh_independent l) S.character
  exact ⟨⟨Y, next, hsubset, hdeleted,
    fun g hg ↦ by
      simpa [dist_eq_norm, norm_sub_rev] using le_of_lt (hprotected g hg),
    fun g hg ↦ le_of_lt (hsmall g hg)⟩⟩

/-- A stage choice, fixed once and reused by both the state recursion and its certificate. -/
def chosenFusionStep
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (l : ℕ) (S : FusionState G l) : FusionStep fresh enumeration x l S :=
  Classical.choice
    (fusionStep_nonempty fresh enumeration x hfresh_card hfresh_independent l S)

/-- Update the state using the single chosen stage certificate. -/
def nextFusionState
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (l : ℕ) (S : FusionState G l) : FusionState G (l + 1) where
  character :=
    (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l S).next
  pastRetained := S.pastRetained ∪
    (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l S).retained
  pastRetained_card_le := by
    calc
      (S.pastRetained ∪
          (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l S).retained).card
          ≤ S.pastRetained.card +
            (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l
              S).retained.card :=
        Finset.card_union_le _ _
      _ ≤ FusionSchedule.accumulatedSize l + FusionSchedule.blockSize l := by
        apply Nat.add_le_add S.pastRetained_card_le
        exact (Finset.card_le_card
          (chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l
            S).retained_subset).trans (hfresh_card l)
      _ = FusionSchedule.accumulatedSize (l + 1) :=
        (FusionSchedule.accumulatedSize_succ l).symm

/-- The dependent natural-number recursion starting from `initial`. -/
def fusionStates
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (initial : G →+ UnitAddCircle) : (l : ℕ) → FusionState G l
  | 0 => ⟨initial, ∅, by simp⟩
  | l + 1 => nextFusionState fresh enumeration x hfresh_card hfresh_independent l
      (fusionStates fresh enumeration x hfresh_card hfresh_independent initial l)

@[simp] theorem fusionStates_zero
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (initial : G →+ UnitAddCircle) :
    (fusionStates fresh enumeration x hfresh_card hfresh_independent initial 0).character =
      initial := rfl

@[simp] theorem fusionStates_succ
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (initial : G →+ UnitAddCircle) (l : ℕ) :
    fusionStates fresh enumeration x hfresh_card hfresh_independent initial (l + 1) =
      nextFusionState fresh enumeration x hfresh_card hfresh_independent l
        (fusionStates fresh enumeration x hfresh_card hfresh_independent initial l) := rfl

/- The rest of the construction uses shorter local names. -/
section ScheduledConstruction

variable {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
variable (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
variable (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
variable (hfresh_independent : ∀ l,
  BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
variable (initial : G →+ UnitAddCircle)

/-- The state before stage `l` of the scheduled recursion. -/
abbrev states (l : ℕ) : FusionState G l :=
  fusionStates fresh enumeration x hfresh_card hfresh_independent initial l

/-- The stage certificate chosen at stage `l` of the scheduled recursion. -/
abbrev step (l : ℕ) : FusionStep fresh enumeration x l (states fresh enumeration x
    hfresh_card hfresh_independent initial l) :=
  chosenFusionStep fresh enumeration x hfresh_card hfresh_independent l
    (states fresh enumeration x hfresh_card hfresh_independent initial l)

theorem fusionStates_pastRetained_subset_succ (l : ℕ) :
    (states fresh enumeration x hfresh_card hfresh_independent initial l).pastRetained ⊆
      (states fresh enumeration x hfresh_card hfresh_independent initial (l + 1)).pastRetained := by
  intro g hg
  change g ∈ (nextFusionState fresh enumeration x hfresh_card hfresh_independent l
    (states fresh enumeration x hfresh_card hfresh_independent initial l)).pastRetained
  exact Finset.mem_union_left _ hg

theorem fusionStates_pastRetained_mono : Monotone fun l ↦
    (states fresh enumeration x hfresh_card hfresh_independent initial l).pastRetained :=
  monotone_nat_of_le_succ
    (fusionStates_pastRetained_subset_succ fresh enumeration x hfresh_card
      hfresh_independent initial)

/-- The fully scheduled run associated with a chosen initial character. -/
def scheduledRun (henumeration : Function.Surjective enumeration) : FusionRun G where
  character := fun l ↦
    (states fresh enumeration x hfresh_card hfresh_independent initial l).character
  guardSet := fun l ↦ stageGuard enumeration x l
    (states fresh enumeration x hfresh_card hfresh_independent initial l)
  retained := fun l ↦ (step fresh enumeration x hfresh_card hfresh_independent initial l).retained
  eventually_protected := by
    intro g
    obtain ⟨n, rfl⟩ := henumeration g
    rw [eventually_atTop]
    refine ⟨n, fun l hl ↦ ?_⟩
    exact Finset.mem_union_right _
      (Finset.mem_image.mpr
        ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le hl), rfl⟩)
  protected_step := by
    intro l g hg
    change dist
      ((states fresh enumeration x hfresh_card hfresh_independent initial l).character g)
      ((step fresh enumeration x hfresh_card hfresh_independent initial l).next g) ≤ _
    exact (step fresh enumeration x hfresh_card hfresh_independent initial
      l).protected_closeness g hg
  retained_at_stage := by
    intro l g hg
    change ‖(step fresh enumeration x hfresh_card hfresh_independent initial l).next g‖ ≤ _
    exact (step fresh enumeration x hfresh_card hfresh_independent initial l).retained_small g hg
  retained_protected := by
    intro l g hg k hlk
    have hgNext : g ∈
        (states fresh enumeration x hfresh_card hfresh_independent initial
          (l + 1)).pastRetained := by
      change g ∈
        (states fresh enumeration x hfresh_card hfresh_independent initial l).pastRetained ∪
          (step fresh enumeration x hfresh_card hfresh_independent initial l).retained
      exact Finset.mem_union_right _ hg
    have hgPast : g ∈
        (states fresh enumeration x hfresh_card hfresh_independent initial k).pastRetained :=
      fusionStates_pastRetained_mono fresh enumeration x hfresh_card
        hfresh_independent initial hlk hgNext
    exact Finset.mem_union_left _ (Finset.mem_union_left _ hgPast)

/-- Public certificate exported by the scheduling recursion. -/
structure ScheduledRunCertificate where
  /-- The fusion run. -/
  run : FusionRun G
  initial_half : run.character 0 x = ((1 / 2 : ℝ) : UnitAddCircle)
  distinguished_protected : ∀ l, x ∈ run.guardSet l
  retained_subset : ∀ l, run.retained l ⊆ fresh l
  deleted_card_le : ∀ l,
    (fresh l \ run.retained l).card ≤ (run.guardSet l).card
  guard_card_le : ∀ l,
    (run.guardSet l).card ≤ FusionSchedule.protectedBound l

/-- Starting with the exact half-turn character and applying the dependent recursion produces a
complete certified run; no run is assumed as input. -/
theorem exists_scheduledRunCertificate_of_initial_half
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (hinitial : initial x = ((1 / 2 : ℝ) : UnitAddCircle))
    (henumeration : Function.Surjective enumeration) :
    Nonempty (ScheduledRunCertificate fresh x) := by
  classical
  -- The parameter `initial` is replaced below by the character chosen from `hx`; this theorem
  -- is stated in its more useful existential form just after the section.
  exact ⟨{
    run := scheduledRun fresh enumeration x hfresh_card hfresh_independent initial henumeration
    initial_half := by
      simpa only [scheduledRun, fusionStates_zero] using hinitial
    distinguished_protected := by
      intro l
      exact Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_singleton_self x))
    retained_subset := by
      intro l
      exact (step fresh enumeration x hfresh_card hfresh_independent initial l).retained_subset
    deleted_card_le := by
      intro l
      exact (step fresh enumeration x hfresh_card hfresh_independent initial l).deleted_card_le
    guard_card_le := by
      intro l
      exact stageGuard_card_le enumeration x l
        (states fresh enumeration x hfresh_card hfresh_independent initial l) }⟩

end ScheduledConstruction

/-- Fully existential form of the generic scheduling recursion. -/
theorem exists_scheduledRunCertificate
    {G : Type} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (fresh : ℕ → Finset G) (enumeration : ℕ → G) (x : G)
    (hx : x ≠ 0)
    (hfresh_card : ∀ l, (fresh l).card ≤ FusionSchedule.blockSize l)
    (hfresh_independent : ∀ l,
      BoundedIndependent (FusionSchedule.stageIndependenceBound l) (fresh l))
    (henumeration : Function.Surjective enumeration) :
    Nonempty (ScheduledRunCertificate fresh x) := by
  obtain ⟨initial, hinitial⟩ := exists_character_apply_eq_half hx
  exact exists_scheduledRunCertificate_of_initial_half
    (fresh := fresh) (enumeration := enumeration) (x := x)
    (initial := initial) hfresh_card hfresh_independent hinitial henumeration

/-! ## Interface from concrete runs to the global assembly -/

open TriangularPreprocess ConcreteData ConcreteClosure ConcreteLocalSetup

/-- The block certificate for one code in the countable closure.  In addition to the analytic
`CodeBlocks` data it identifies the abstract fields with the concrete prepared sequence,
ultrafilter, and block partition. -/
structure ConcreteCodeBlocks
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)
    (x : ContinuumFreeGroup)
    (R : FusionRun (closure N hN M x →₀ ℤ))
    (a : RelevantCode N hN M x) where
  /-- The abstract block data. -/
  blocks : R.CodeBlocks
  p_eq : blocks.p = ultrafilter N hN a.val
  block_eq : ∀ l, blocks.block l = blockPositions N hN l
  difference_eq : ∀ n,
    blocks.difference n = localDifference N hN M x a n

namespace ConcreteCodeBlocks

/-- A concrete retained-block certificate gives precisely the local admissibility equation for
its relevant code. -/
theorem tendsto_prepared
    {N : ℕ → ℕ} {hN : ∀ l, 0 < N l} {M : ℕ → ℕ}
    {x : ContinuumFreeGroup}
    {R : FusionRun (closure N hN M x →₀ ℤ)}
    {a : RelevantCode N hN M x}
    (C : ConcreteCodeBlocks N hN M x R a) :
    Tendsto
      (fun n ↦ R.limitCharacter
        (Finsupp.subtypeDomain (· ∈ closure N hN M x) (prepared N hN M a.val n)))
      (ultrafilter N hN a.val)
      (nhds (R.limitCharacter (Finsupp.single ⟨codeIndex a.val, a.property⟩ 1))) := by
  have hp : (C.blocks.p : Filter ℕ) ≤ cofinite := by
    rw [C.p_eq]
    exact ultrafilter_free N hN a.val
  have hzero := R.tendsto_limit_difference_zero_of_blockPositions
    C.blocks N hN hp C.block_eq
  have hdifference : ∀ n, C.blocks.difference n =
      Finsupp.subtypeDomain (· ∈ closure N hN M x) (prepared N hN M a.val n) -
        Finsupp.single ⟨codeIndex a.val, a.property⟩ 1 := by
    intro n
    rw [C.difference_eq]
    simp only [localDifference, Finsupp.subtypeDomain_sub]
    congr 1
    ext i
    by_cases hi : (i : ContinuumIndex) = codeIndex a.val
    · have hisub : i = ⟨codeIndex a.val, a.property⟩ := Subtype.ext hi
      subst i
      simp only [codeBasisVector, Finsupp.subtypeDomain_apply, Finsupp.single_eq_same]
    · have hisub : i ≠ ⟨codeIndex a.val, a.property⟩ := by
        intro heq
        exact hi (congrArg Subtype.val heq)
      simp only [codeBasisVector, Finsupp.subtypeDomain_apply, ne_eq, hi, not_false_eq_true,
          Finsupp.single_eq_of_ne, hisub]
  have hprepared := R.tendsto_limit_prepared C.blocks
    (fun n ↦ Finsupp.subtypeDomain (· ∈ closure N hN M x) (prepared N hN M a.val n))
    (Finsupp.single ⟨codeIndex a.val, a.property⟩ 1) hdifference hzero
  simpa only [C.p_eq] using hprepared

end ConcreteCodeBlocks

/-- Complete local output for one distinguished nonzero vector.  This is a deliberately small
interface: a concrete scheduling recursion supplies the run and one block certificate for each
relevant code; all limiting arguments are discharged above. -/
structure LocalRunCertificate
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)
    (x : {x : ContinuumFreeGroup // x ≠ 0}) where
  /-- The fusion run. -/
  run : FusionRun (closure N hN M x.val →₀ ℤ)
  self_ne_zero :
    run.limitCharacter
      (Finsupp.subtypeDomain (· ∈ closure N hN M x.val) x.val) ≠ 0
  /-- The block data for each relevant code. -/
  codeBlocks : ∀ a : RelevantCode N hN M x.val,
    ConcreteCodeBlocks N hN M x.val run a

/-- The concrete run certificate satisfies the exact local interface consumed by the
transfinite-extension and global-assembly modules. -/
theorem LocalRunCertificate.locallyAdmissible
    {N : ℕ → ℕ} {hN : ∀ l, 0 < N l} {M : ℕ → ℕ}
    {x : {x : ContinuumFreeGroup // x ≠ 0}}
    (C : LocalRunCertificate N hN M x) :
    TransfiniteExtension.LocallyAdmissible
      (transfiniteData N hN M) (closure N hN M x.val) C.run.limitCharacter := by
  intro a ha
  exact (C.codeBlocks ⟨a, ha⟩).tendsto_prepared

/-- It is enough to construct a certified concrete fusion run for every nonzero vector. -/
theorem hasLocalSeparatingCharacters_of_certificates
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)
    (H : ∀ x : {x : ContinuumFreeGroup // x ≠ 0},
      Nonempty (LocalRunCertificate N hN M x)) :
    GlobalAssembly.HasLocalSeparatingCharacters N hN M := by
  intro x
  let C : LocalRunCertificate N hN M x := Classical.choice (H x)
  exact ⟨C.run.limitCharacter, C.self_ne_zero, C.locallyAdmissible⟩

end

end LocalFusion
end TopologyByExample.Wallace

end
end _Consolidated_010
