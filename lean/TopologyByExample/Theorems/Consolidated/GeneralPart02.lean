/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.MinimalAxioms
import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Algebra.Module.CharacterModule
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.Real.OfDigits
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Basic.Real.Basic
import Mathlib.Data.Int.Interval
public import Mathlib.FieldTheory.AlgebraicClosure
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Order.Hom.Set
public import Mathlib.RingTheory.Algebraic.Cardinality
public import Mathlib.RingTheory.AlgebraicIndependent.AlgebraicClosure
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.SetTheory.Cardinal.Rat
import Mathlib.Tactic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Group
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Algebra.FilterBasis
import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.NatEmbedding
import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UniformSpace.Completion
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.DowVanMillEDDowker.PSpaceLift
public import TopologyByExample.Spaces.DowVanMillEDDowker.RegularOpenStone
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import TopologyByExample.Spaces.OmegaOnePlusOne
import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.SelectionCovers

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart02`

Consolidated from 27 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CompactCover/WitnessArc.lean
section _Consolidated_001

/-!
# A one-parameter subgroup with many limits of powers

Code a subset of the naturals by the base-five fraction with digits 1 and 3.
Raising the corresponding circle element to the fifth power shifts the code.
The two possible leading digits give disjoint closed arcs. Hence the ultrafilter
limits of successive fifth powers recover the ultrafilter, coordinate by coordinate.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.CompactCover

open Set Filter Topology Cardinal Real
noncomputable section

open scoped Classical in
private def digit (s : Set ℕ) (n : ℕ) : Fin 5 := if n ∈ s then 1 else 3

private def val (s : Set ℕ) (n : ℕ) := ofDigits fun i ↦ digit s (i+n)

private theorem step (s : Set ℕ) (n : ℕ) :
    5 * val s n = (digit s n).val + val s (n+1) := by
  have h := ofDigits_eq_sum_add_ofDigits (fun i ↦ digit s (i+n)) 1
  norm_num [ofDigitsTerm, Nat.add_right_comm _ 1 n, Nat.add_assoc, Nat.add_comm 1 n] at h
  unfold val
  rw [h]
  ring

/-- The real parameters for a circle coordinate indexed by a subset of the naturals. -/
public def angle (s : Set ℕ) : ℝ := 2 * π * val s 0

private theorem shift (s : Set ℕ) (n : ℕ) :
    Circle.exp (angle s) ^ (5^n : ℕ) = Circle.exp (2 * π * val s n) := by
  induction n with
  | zero => simp [angle]
  | succ n ih =>
    rw [pow_succ, pow_mul, ih, ← Circle.exp_natCast_mul]
    push_cast
    rw [mul_left_comm, step, mul_add, Circle.exp_add]
    have h : Circle.exp (2 * π * (digit s n).val) = 1 := by
      exact_mod_cast Circle.exp_two_pi_mul_int ((digit s n).val : ℤ)
    rw [h, one_mul]

private def arc (i : ℝ) := Circle.exp '' Icc (2 * π * i / 5) (2 * π * (i+1) / 5)

private theorem closed_arc (i : ℝ) : IsClosed (arc i) :=
  (isCompact_Icc.image Circle.exp.continuous).isClosed

private theorem separate : Disjoint (arc 1) (arc 3) := by
  apply disjoint_left.mpr
  rintro _ ⟨x, ⟨hx, hx'⟩, rfl⟩ ⟨y, ⟨hy, hy'⟩, he⟩
  have h := Circle.exp_injOn_Icc (a := 2*π/5) (b := 8*π/5) (by linarith [pi_pos])
    (show y ∈ _ from ⟨by linarith [pi_pos], by linarith⟩)
    (show x ∈ _ from ⟨by linarith, by linarith [pi_pos]⟩) he
  linarith [pi_pos]

private theorem code (s : Set ℕ) (n : ℕ) :
    Circle.exp (angle s) ^ (5^n : ℕ) ∈ arc (digit s n).val := by
  rw [shift]
  refine ⟨_, ⟨?_, ?_⟩, rfl⟩
  · have h : 0 ≤ val s (n+1) := ofDigits_nonneg _
    nlinarith [mul_nonneg (show 0 ≤ 2 * π by positivity)
      (show 0 ≤ 5 * val s n - (digit s n).val by linarith [step s n])]
  · have h : val s (n+1) ≤ 1 := ofDigits_le_one _
    nlinarith [mul_nonneg (show 0 ≤ 2 * π by positivity)
      (show 0 ≤ (digit s n).val + 1 - 5 * val s n by linarith [step s n])]

/-- A subset of the torus containing the limits of these powers has size above continuum. -/
public theorem many_limits (Y : Set (Set ℕ → Circle))
    (h : ∀ p : Ultrafilter ℕ, ∃ y ∈ Y, ∀ s : Set ℕ,
      Tendsto (fun n : ℕ ↦ Circle.exp (angle s) ^ (5^n : ℕ)) p (𝓝 (y s))) :
    𝔠 < #Y := by
  choose f hf ht using h
  have hinj : Function.Injective (fun p ↦ (⟨f p, hf p⟩ : Y)) := by
    intro p q e
    have he : f p = f q := congrArg Subtype.val e
    have aux (u v : Ultrafilter ℕ) (huv : f u = f v) (s : Set ℕ) (hs : s ∈ u) : s ∈ v := by
      by_contra hn
      have hl : f u s ∈ arc 1 := by
        apply (closed_arc _).mem_of_tendsto (ht u s)
        filter_upwards [show ∀ᶠ n in (u : Filter ℕ), n ∈ s from hs] with n hns
        simpa [digit, hns] using code s n
      have hr : f v s ∈ arc 3 := by
        apply (closed_arc _).mem_of_tendsto (ht v s)
        filter_upwards [show ∀ᶠ n in (v : Filter ℕ), n ∉ s from
          Ultrafilter.compl_mem_iff_notMem.mpr hn]
          with n hns
        simpa [digit, hns] using code s n
      rw [huv] at hl
      exact disjoint_left.mp separate hl hr
    exact Ultrafilter.ext fun s ↦ ⟨aux p q he s, aux q p he.symm s⟩
  have hle := mk_le_of_injective hinj
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at hle
  exact (cantor 𝔠).trans_le hle

end
end TopologyByExample.OpenProblems.Solutions.CompactCover

end _Consolidated_001

-- Source: PointPermutationHomeomorphisms.lean
section _Consolidated_002

/-!
# Homeomorphism groups containing a copy of a symmetric group

Suppose that every permutation `σ` of a type `α` induces an autohomeomorphism `F σ` of a space `Y`,
acting on an injective copy `j : α → Y` of `α` by `F σ (j a) = j (σ a)`. Then the homeomorphism
group of `Y` is not abelian when `α` has three distinct elements (two transpositions sharing a
point do not commute), and it is not countable, hence not finite, when `α` is uncountable (the
transpositions exchanging a fixed point with each other point are pairwise distinct).

We also give the permutation actions used for the fortissimo space glued to Sierpiński space
(permuting the isolated points `pt a`) and for Misra's space `E₀` (permuting the cells of every
row by the same permutation of the countable ordinals). For Appert space, a permutation of `ℕ`
fixing `0` that moves no number down by more than a fixed bound, and whose inverse does the same,
is a homeomorphism: it maps sets of density zero to sets of density zero.

These are short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

open TopologyByExample Function

variable {α Y : Type*} [TopologicalSpace Y]

/-- If the permutations of `α` act by homeomorphisms on an injective copy of `α` in `Y`, and `α`
has three distinct elements, then the homeomorphism group of `Y` is not abelian. -/
theorem not_abelian_of_perm (F : Equiv.Perm α → (Y ≃ₜ Y)) (j : α → Y) (hj : Injective j)
    (hF : ∀ σ a, F σ (j a) = j (σ a)) {a b c : α} (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    ¬AbelianHomeomorphismGroup Y := by
  classical
  rintro ⟨h⟩
  have h1 := DFunLike.congr_fun (h (F (Equiv.swap a b)) (F (Equiv.swap b c))) (j a)
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, hF, hF, hF, hF, Equiv.swap_apply_left,
    Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hab hac, Equiv.swap_apply_left] at h1
  exact hbc.symm (hj h1)

/-- If the permutations of an uncountable type `α` act by homeomorphisms on an injective copy of
`α` in `Y`, then the homeomorphism group of `Y` is not countable. -/
theorem not_countable_of_perm [Uncountable α] (F : Equiv.Perm α → (Y ≃ₜ Y)) (j : α → Y)
    (hj : Injective j) (hF : ∀ σ a, F σ (j a) = j (σ a)) :
    ¬CountableHomeomorphismGroup Y := by
  classical
  rintro ⟨h⟩
  obtain ⟨a₀⟩ : Nonempty α := inferInstance
  have hinj : Injective fun b : α ↦ F (Equiv.swap a₀ b) := by
    intro b b' hbb'
    have h1 := DFunLike.congr_fun hbb' (j a₀)
    simp only [hF, Equiv.swap_apply_left] at h1
    exact hj h1
  exact not_countable hinj.countable

/-- A space whose homeomorphism group is not countable does not have a finite homeomorphism
group. -/
theorem not_finite_of_not_countable (h : ¬CountableHomeomorphismGroup Y) :
    ¬FiniteHomeomorphismGroup Y := fun _ ↦
  h HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup

/-- For a bijection `e`, the preimage of a set under `e` is countable exactly when the set is. -/
theorem countable_preimage_equiv {β : Type*} (e : β ≃ β) (A : Set β) :
    (e ⁻¹' A).Countable ↔ A.Countable := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.preimage e.injective⟩
  have := h.preimage e.symm.injective
  rwa [Equiv.symm_preimage_preimage] at this

/-! ### The fortissimo space glued to Sierpiński space -/

namespace FortissimoSierpinski

open TopologyByExample.FortissimoSierpinski

/-- The map of the fortissimo space glued to Sierpiński space induced by a permutation of the
countable ordinals: it permutes the points `pt a` and fixes `p` and `q`. -/
def liftFun (e : Equiv.Perm OmegaOne) : TopologyByExample.FortissimoSierpinski →
    TopologyByExample.FortissimoSierpinski
  | pt a => pt (e a)
  | p => p
  | q => q

/-- The bijection induced by a permutation of the countable ordinals. -/
def liftEquiv (e : Equiv.Perm OmegaOne) : Equiv.Perm TopologyByExample.FortissimoSierpinski where
  toFun := liftFun e
  invFun := liftFun e.symm
  left_inv x := by cases x <;> simp [liftFun]
  right_inv x := by cases x <;> simp [liftFun]

/-- The homeomorphism induced by a permutation of the countable ordinals. -/
def lift (e : Equiv.Perm OmegaOne) :
    TopologyByExample.FortissimoSierpinski ≃ₜ TopologyByExample.FortissimoSierpinski :=
  (liftEquiv e).toHomeomorph fun U ↦ by
    rw [isOpen_iff, isOpen_iff]
    have : {a | pt a ∉ liftEquiv e ⁻¹' U} = e ⁻¹' {a | pt a ∉ U} := rfl
    rw [this, countable_preimage_equiv]
    rfl

/-- The homeomorphism `lift e` sends `pt a` to `pt (e a)`. -/
@[simp] theorem lift_pt (e : Equiv.Perm OmegaOne) (a : OmegaOne) : lift e (pt a) = pt (e a) :=
  rfl

end FortissimoSierpinski

/-! ### Misra's space `E₀` -/

namespace MisraE0

open TopologyByExample.MisraE0

/-- The map of Misra's space induced by a permutation of the countable ordinals: it permutes the
cells of every row of both sheets in the same way, and fixes the rows and the apexes. -/
def liftFun (e : Equiv.Perm OmegaOne) : TopologyByExample.MisraE0 → TopologyByExample.MisraE0
  | apex s => apex s
  | row α => row α
  | cell s α β => cell s α (e β)

/-- The bijection induced by a permutation of the countable ordinals. -/
def liftEquiv (e : Equiv.Perm OmegaOne) : Equiv.Perm TopologyByExample.MisraE0 where
  toFun := liftFun e
  invFun := liftFun e.symm
  left_inv x := by cases x <;> simp [liftFun]
  right_inv x := by cases x <;> simp [liftFun]

private theorem rowLarge_preimage (e : Equiv.Perm OmegaOne) (U : Set TopologyByExample.MisraE0)
    (s : Bool) (α : OmegaOne) : RowLarge (liftEquiv e ⁻¹' U) s α ↔ RowLarge U s α := by
  have : {β | cell s α β ∉ liftEquiv e ⁻¹' U} = e ⁻¹' {β | cell s α β ∉ U} := rfl
  rw [RowLarge, RowLarge, this, countable_preimage_equiv]

/-- The homeomorphism induced by a permutation of the countable ordinals. -/
def lift (e : Equiv.Perm OmegaOne) : TopologyByExample.MisraE0 ≃ₜ TopologyByExample.MisraE0 :=
  (liftEquiv e).toHomeomorph fun U ↦ by
    simp only [isOpen_iff, OpenCondition, rowLarge_preimage]
    rfl

/-- The homeomorphism `lift e` sends `cell s α β` to `cell s α (e β)`. -/
@[simp] theorem lift_cell (e : Equiv.Perm OmegaOne) (s : Bool) (α β : OmegaOne) :
    lift e (cell s α β) = cell s α (e β) :=
  rfl

end MisraE0

/-! ### Appert space -/

namespace Appert

open TopologyByExample.Appert Set Filter Topology

/-- If `k ≤ e k + d` for every `k`, the image under `e` of a set of density zero has density
zero: at most `d` more elements of `s` than below `n` are sent below `n`. -/
theorem isDensityZero_image_of_le_add {s : Set ℕ} (hs : IsDensityZero s) {e : ℕ → ℕ} {d : ℕ}
    (he : ∀ k, k ≤ e k + d) : IsDensityZero (e '' s) := by
  have hbound (n : ℕ) : countBelow (e '' s) n ≤ countBelow s n + d := by
    have hsub : e '' s ∩ Iio n ⊆ e '' (s ∩ Iio n ∪ Ico n (n + d)) := by
      rintro _ ⟨⟨k, hk, rfl⟩, hkn⟩
      have hk' : k < n + d := lt_of_le_of_lt (he k) (Nat.add_lt_add_right hkn d)
      by_cases h : k < n
      · exact ⟨k, Or.inl ⟨hk, h⟩, rfl⟩
      · exact ⟨k, Or.inr ⟨not_lt.1 h, hk'⟩, rfl⟩
    have hfin : (s ∩ Iio n ∪ Ico n (n + d)).Finite :=
      ((finite_Iio n).inter_of_right s).union (finite_Ico n (n + d))
    calc countBelow (e '' s) n ≤ (e '' (s ∩ Iio n ∪ Ico n (n + d))).ncard :=
          ncard_le_ncard hsub (hfin.image e)
      _ ≤ (s ∩ Iio n ∪ Ico n (n + d)).ncard := ncard_image_le hfin
      _ ≤ (s ∩ Iio n).ncard + (Ico n (n + d)).ncard := ncard_union_le _ _
      _ = countBelow s n + d := by rw [ncard_Ico_nat, Nat.add_sub_cancel_left]; rfl
  refine squeeze_zero (fun _ ↦ by positivity)
    (countBelow_div_le (f := fun n ↦ (countBelow s n : ℝ) + d) fun n ↦ by
      exact_mod_cast hbound n) ?_
  simp only [add_div]
  simpa using hs.add (tendsto_const_div_atTop_nhds_zero_nat (d : ℝ))

/-- The bijection of Appert space given by a permutation of `ℕ`. -/
def permEquiv (σ : Equiv.Perm ℕ) : Equiv.Perm TopologyByExample.Appert :=
  equivNat.trans (σ.trans equivNat.symm)

/-- The bijection `permEquiv σ` sends `n` to `σ n`. -/
@[simp] theorem permEquiv_ofNat (σ : Equiv.Perm ℕ) (n : ℕ) :
    permEquiv σ (ofNat n) = ofNat (σ n) :=
  rfl

private theorem isOpen_preimage_permEquiv (σ : Equiv.Perm ℕ) (d : ℕ) (h0 : σ 0 = 0)
    (h2 : ∀ k, k ≤ σ.symm k + d) {s : Set TopologyByExample.Appert} (hs : IsOpen s) :
    IsOpen (permEquiv σ ⁻¹' s) := by
  rw [isOpen_iff] at hs ⊢
  intro hp
  have hpt : permEquiv σ point = point := by
    change ofNat (σ 0) = ofNat 0
    rw [h0]
  rw [mem_preimage, hpt] at hp
  have hT := isDensityZero_image_of_le_add (hs hp) h2
  rw [Equiv.image_symm_eq_preimage] at hT
  exact hT

/-- A permutation of `ℕ` fixing `0`, such that neither it nor its inverse moves any number down by
more than `d`, is a homeomorphism of Appert space. -/
def permHomeomorph (σ : Equiv.Perm ℕ) (d : ℕ) (h0 : σ 0 = 0) (h1 : ∀ k, k ≤ σ k + d)
    (h2 : ∀ k, k ≤ σ.symm k + d) : TopologyByExample.Appert ≃ₜ TopologyByExample.Appert :=
  (permEquiv σ).toHomeomorph fun s ↦ by
    refine ⟨fun h ↦ ?_, isOpen_preimage_permEquiv σ d h0 h2⟩
    have h0' : σ.symm 0 = 0 := by rw [Equiv.symm_apply_eq]; exact h0.symm
    have hs : permEquiv σ.symm ⁻¹' (permEquiv σ ⁻¹' s) = s := by
      ext x
      have hx : permEquiv σ (permEquiv σ.symm x) = x := by
        change equivNat.symm (σ (σ.symm (equivNat x))) = x
        simp
      simp only [mem_preimage, hx]
    rw [← hs]
    exact isOpen_preimage_permEquiv σ.symm d h0' (by simpa using h1) h

/-- The homeomorphism `permHomeomorph σ` sends `n` to `σ n`. -/
@[simp] theorem permHomeomorph_ofNat (σ : Equiv.Perm ℕ) (d : ℕ) (h0 : σ 0 = 0)
    (h1 : ∀ k, k ≤ σ k + d) (h2 : ∀ k, k ≤ σ.symm k + d) (n : ℕ) :
    permHomeomorph σ d h0 h1 h2 (ofNat n) = ofNat (σ n) :=
  rfl

end Appert

end TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

end
end _Consolidated_002

-- Source: Prodanov/Avoid.lean
section _Consolidated_003

/-!
# A coarser Hausdorff group topology

We adapt the construction in Section 3 of Taras Banakh,
*A quantitative generalization of Prodanov-Stoyanov Theorem on minimal
Abelian topological groups*, arXiv:1706.05411.

The disjoint-translate argument in `avoid` replaces the use of an invariant mean
to select the next point of the sequence. At stage m we avoid neighborhoods
of finitely many combinations of earlier points, modulo designated subgroups.

The new neighborhoods of zero are sums of an original neighborhood and a set
of combinations whose i-th coefficient is bounded by 2^(i-r), for some fixed r.
We further require the combinations to be small under finitely many abstract
characters. Compactness of the product of the character targets makes some
differences of distinct late terms small in this topology. Their separation
in the original topology ensures that the new one is strictly coarser.

To see why the new topology is Hausdorff, suppose z belongs to every new
neighborhood of zero. Approximate z twice by combinations of the sequence,
using disjoint sets of indices. Their difference is small, hence its initial
sums belong to the designated subgroup. The first approximation is such
an initial sum. Thus z belongs to every designated subgroup, where the local
character hypothesis finally separates it from zero.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
noncomputable section

variable {X : Type} [AddCommGroup X]

private theorem avoid {I : Type} (B : I → Set X) (s : Set I) (hs : s.Finite)
    (h : ∀ i ∈ s, ∀ F : Set X, F.Finite → ∃ a : X, ∀ y ∈ F + B i, y - a ∉ F + B i)
    (F : Set X) (hF : F.Finite) : ∃ x : X, ∀ i ∈ s, x ∉ F + B i := by
  classical
  induction s, hs using Set.Finite.induction_on generalizing F with
  | empty => simp
  | @insert i s hi hs ih =>
    obtain ⟨a, ha⟩ := h i (by simp) F hF
    obtain ⟨x, hx⟩ := ih (fun j hj => h j (mem_insert_of_mem _ hj))
      (F ∪ ({a} + F)) (hF.union ((finite_singleton a).add hF))
    by_cases hx' : x ∈ F + B i
    · refine ⟨x - a, ?_⟩
      rintro j (rfl|hj)
      · exact ha x hx'
      · rintro ⟨u, hu, v, hv, he⟩
        exact hx j hj ⟨a + u, Or.inr ⟨a, rfl, u, hu, rfl⟩, v, hv,
          by dsimp at he ⊢; rw [add_assoc, he]; abel⟩
    · refine ⟨x, ?_⟩
      rintro j (rfl|hj)
      · exact hx'
      · rintro ⟨u, hu, v, hv, rfl⟩
        exact hx j hj ⟨u, Or.inl hu, v, hv, rfl⟩

/-- A region with sparse differences in the direction of a given multiple
cannot cover the group by finitely many translates. -/
private lemma sparse (W : Set X) (k : ℤ)
    (h : ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W - W))
    (A F : Set X) (hA : A.Finite) (hF : F.Finite) :
    ∃ a : X, ∀ y ∈ F + {x | ∃ t ∈ A, t + k • x ∈ W},
      y - a ∉ F + {x | ∃ t ∈ A, t + k • x ∈ W} := by
  have hd := hA.sub (hF.image fun x => k • x)
  obtain ⟨a, ha⟩ := h _ (hd.sub hd)
  refine ⟨a, ?_⟩
  rintro _ ⟨u, hu, v, ⟨t, ht, hv⟩, rfl⟩ ⟨u', hu', v', ⟨t', ht', hv'⟩, he⟩
  change u' + v' = u + v - a at he
  apply ha
  refine ⟨_, ⟨_, ⟨t', ht', _, ⟨u', hu', rfl⟩, rfl⟩, _, ⟨t, ht, _, ⟨u, hu, rfl⟩, rfl⟩, rfl⟩,
    _, ⟨_, hv, _, hv', rfl⟩, ?_⟩
  dsimp
  rw [show a = u + v - (u' + v') by rw [he]; abel, smul_sub, smul_add, smul_add]
  abel

/-- At the mth step, suppress all bounded combinations of earlier terms. -/
private lemma step (W : ℕ → Set X) (H : ℕ → AddSubgroup X)
    (h : ∀ j (k : ℤ), (∀ x : X, k • x ∈ H j) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W j - W j))
    (m : ℕ) (u : Fin m → X) :
    ∃ x : X, ∀ j ≤ m, ∀ k : ℤ, |k| ≤ 2 ^ m → ¬ (∀ y : X, k • y ∈ H j) →
      ∀ f : Fin m → ℤ, (∀ i, |f i| ≤ 2 ^ (i : ℕ)) →
        (∑ i, f i • u i) + k • x ∉ W j := by
  let s : Set (ℕ × ℤ) :=
    {p | p.1 ≤ m ∧ |p.2| ≤ 2 ^ m ∧ ¬ (∀ y : X, p.2 • y ∈ H p.1)}
  have hs : s.Finite := by
    apply ((finite_Iic m).prod (finite_Icc (-(2 : ℤ)^m) (2^m))).subset
    exact fun p hp => ⟨hp.1, abs_le.mp hp.2.1⟩
  let A := (fun f : Fin m → ℤ => ∑ i, f i • u i) ''
    {f | ∀ i : Fin m, f i ∈ Icc (-(2 : ℤ)^(i : ℕ)) (2^(i : ℕ))}
  have hA : A.Finite :=
    (Set.Finite.pi' fun i : Fin m => finite_Icc (-(2 : ℤ)^(i : ℕ)) (2^(i : ℕ))).image _
  let B := fun p : ℕ × ℤ => {x : X | ∃ t ∈ A, t + p.2 • x ∈ W p.1}
  obtain ⟨x, hx⟩ := avoid B s hs (fun p hp F hF =>
    sparse _ p.2 ((h p.1 p.2).resolve_left hp.2.2) A F hA hF) {0} (finite_singleton _)
  refine ⟨x, fun j hj k hk hn f hf hmem => hx (j, k) ⟨hj, hk, hn⟩ ?_⟩
  exact ⟨0, rfl, x, ⟨_, ⟨f, fun i => abs_le.mp (hf i), rfl⟩, hmem⟩, zero_add _⟩

private theorem sequence (W : ℕ → Set X) (H : ℕ → AddSubgroup X)
    (h : ∀ j (k : ℤ), (∀ x : X, k • x ∈ H j) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W j - W j)) :
    ∃ x : ℕ → X, ∀ m j, j ≤ m → ∀ k : ℤ, |k| ≤ 2 ^ m → ¬ (∀ y : X, k • y ∈ H j) →
      ∀ f : ℕ → ℤ, (∀ i, |f i| ≤ 2 ^ i) →
        (∑ i ∈ Finset.range m, f i • x i) + k • x m ∉ W j := by
  let pick (m : ℕ) (g : (i : ℕ) → i < m → X) :=
    (step W H h m fun i => g i.val i.isLt).choose
  let x (m : ℕ) : X := Nat.strongRecOn m pick
  refine ⟨x, fun m j hj k hk hn f hf => ?_⟩
  have he : x m = pick m (fun i _ => x i) := Nat.strongRecOn_eq pick m
  rw [he, ← Fin.sum_univ_eq_sum_range]
  exact (step W H h m (fun i => x i)).choose_spec j hj k hk hn (fun i => f i)
    (fun i => hf i)

private def short (r : ℕ) (f : ℕ → ℤ) := ∀ i : ℕ, |f i| * 2^r ≤ 2^i

private def box (x : ℕ → X) (r : ℕ) : Set X :=
  {y | ∃ (m : ℕ) (f : ℕ → ℤ), short r f ∧ y = ∑ i ∈ Finset.range m, f i • x i}

private lemma box_anti (x : ℕ → X) : Antitone (box x) := by
  rintro r s hrs _ ⟨m, f, hf, rfl⟩
  exact ⟨m, f, fun i => (mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ (by decide : (1 : ℤ) ≤ 2) hrs) (abs_nonneg _)).trans (hf i), rfl⟩

private lemma box_padding {x : ℕ → X} {r n m : ℕ} {f : ℕ → ℤ} (hf : short r f) (hn : n ≤ m) :
    ∃ g, short r g ∧ (∑ i ∈ Finset.range n, g i • x i) = (∑ i ∈ Finset.range n, f i • x i) ∧
      (∑ i ∈ Finset.range n, f i • x i) =
      ∑ i ∈ Finset.range m, g i • x i := by
  refine ⟨fun i => if i < n then f i else 0, fun i => ?_, ?_, ?_⟩
  · dsimp
    split
    · exact hf i
    · simp
  · exact Finset.sum_congr rfl fun i hi => by simp [Finset.mem_range.mp hi]
  · simp only [ite_smul, zero_smul, ← Finset.sum_filter]
    congr 1
    ext i
    simp
    omega

private lemma box_sub {x : ℕ → X} {r : ℕ} {y z : X}
    (hy : y ∈ box x (r + 1)) (hz : z ∈ box x (r + 1)) : y - z ∈ box x r := by
  obtain ⟨m, f, hf, rfl⟩ := hy
  obtain ⟨n, g, hg, rfl⟩ := hz
  obtain ⟨u, hu, _, heu⟩ := box_padding (x := x) hf (le_max_left m n)
  obtain ⟨v, hv, _, hev⟩ := box_padding (x := x) hg (le_max_right m n)
  refine ⟨max m n, fun i => u i - v i, fun i => ?_, ?_⟩
  · refine (mul_le_mul_of_nonneg_right (abs_sub _ _) (by positivity : (0 : ℤ) ≤ 2^r)).trans ?_
    have ha := hu i
    have hb := hv i
    rw [pow_succ] at ha hb
    linarith
  · simp only [heu, hev, sub_smul, Finset.sum_sub_distrib]

private lemma box_mem (x : ℕ → X) {r i : ℕ} (hi : r ≤ i) : x i ∈ box x r := by
  refine ⟨i+1, fun j => if i = j then 1 else 0, fun j => ?_, ?_⟩
  · by_cases hj : i = j
    · subst j
      simpa using pow_le_pow_right₀ (by decide : (1 : ℤ) ≤ 2) hi
    · simp [hj]
  · simp [ite_smul]

private lemma box_zero (x : ℕ → X) (r : ℕ) : 0 ∈ box x r :=
  ⟨0, fun _ => 0, fun _ => by simp, by simp⟩

private lemma box_escape (W : ℕ → Set X) (H : ℕ → AddSubgroup X)
    (h : ∀ j (k : ℤ), (∀ x : X, k • x ∈ H j) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W j - W j))
    (hW : ∀ j, ∀ y ∈ W j, ∀ z ∈ H j, y - z ∈ W j) (j₀ : ℕ) (hn : H j₀ ≠ ⊤) :
    ∃ x : ℕ → X, (∀ n m, j₀ ≤ m → n < m → x m - x n ∉ W j₀) ∧
      ∀ j m f, short j f → (∑ i ∈ Finset.range m, f i • x i) ∈ W j →
        ∀ n ≤ m, (∑ i ∈ Finset.range n, f i • x i) ∈ H j := by
  obtain ⟨x, hx⟩ := sequence W H h
  refine ⟨x, ?_, ?_⟩
  · intro n m hm hnm
    have ho : ¬ (∀ y : X, (1 : ℤ) • y ∈ H j₀) := by
      intro ha
      exact hn (top_unique fun y _ => by simpa using ha y)
    have he := hx m j₀ hm 1 (by simpa using one_le_pow₀ (n := m) (by decide : (1 : ℤ) ≤ 2))
      ho (fun i => if n = i then -1 else 0) (by
        intro i
        split
        · simpa using one_le_pow₀ (n := i) (by decide : (1 : ℤ) ≤ 2)
        · simp)
    simpa [ite_smul, hnm, sub_eq_neg_add] using he
  · intro j m f hf
    have hbound (i : ℕ) : |f i| ≤ 2 ^ i := by
      have ho : (1 : ℤ) ≤ 2^j := one_le_pow₀ (by decide)
      exact (le_mul_of_one_le_right (abs_nonneg _) ho).trans (hf i)
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.sum_range_succ]
      intro he
      by_cases hall : ∀ y : X, f m • y ∈ H j
      · have hh := hW j _ he _ (hall (x m))
        rw [add_sub_cancel_right] at hh
        intro n hn
        rcases Nat.eq_or_lt_of_le hn with rfl|hlt
        · rw [Finset.sum_range_succ]
          exact (H j).add_mem (ih hh m le_rfl) (hall (x m))
        · exact ih hh n (Nat.le_of_lt_succ hlt)
      · exfalso
        have hne : f m ≠ 0 := fun heq => hall fun y => by simp [heq]
        have hn1 : 1 ≤ |f m| := by have := abs_pos.mpr hne; omega
        have hj : j ≤ m := by
          by_contra! hlt
          exact (pow_lt_pow_right₀ (by decide : (1 : ℤ) < 2) hlt).not_ge
            ((le_mul_of_one_le_left (by positivity) hn1).trans (hf m))
        exact hx m j hj _ (hbound m) hall f hbound he


private lemma short_zero {r : ℕ} {f : ℕ → ℤ} (hf : short r f) {i : ℕ} (hi : i < r) :
    f i = 0 := by
  by_contra hh
  have hn1 : 1 ≤ |f i| := by have := abs_pos.mpr hh; omega
  exact (pow_lt_pow_right₀ (by decide : (1 : ℤ) < 2) hi).not_ge
    ((le_mul_of_one_le_left (by positivity) hn1).trans (hf i))

private lemma box_prefix {x : ℕ → X} {j : ℕ} {W : Set X} {H : AddSubgroup X}
    (he : ∀ m f, short j f → (∑ i ∈ Finset.range m, f i • x i) ∈ W →
      ∀ n ≤ m, (∑ i ∈ Finset.range n, f i • x i) ∈ H)
    {y : X} (hy : y ∈ box x (j + 1)) :
    ∃ r, ∀ z ∈ box x r, y - z ∈ W → y ∈ H := by
  obtain ⟨m, f, hf, rfl⟩ := hy
  refine ⟨max m (j + 1), ?_⟩
  rintro _ ⟨n, g, hg, rfl⟩ hmem
  obtain ⟨u, hu, huu, heu⟩ := box_padding (x := x) hf (le_max_left m n)
  obtain ⟨v, hv, _, hev⟩ := box_padding (x := x) hg (le_max_right m n)
  have hv' : short (j + 1) v := fun i => (mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ (by decide : (1 : ℤ) ≤ 2) (le_max_right m (j + 1))) (abs_nonneg _)).trans
    (hv i)
  have hs : short j (fun i => u i - v i) := by
    intro i
    refine (mul_le_mul_of_nonneg_right (abs_sub _ _) (by positivity : (0 : ℤ) ≤ 2^j)).trans ?_
    have ha := hu i
    have hb := hv' i
    rw [pow_succ] at ha hb
    linarith
  rw [← huu]
  convert he (max m n) _ hs (by simpa only [heu, hev, sub_smul, Finset.sum_sub_distrib]
    using hmem) m (le_max_left m n) using 1
  apply Finset.sum_congr rfl
  intro i hi
  simp [short_zero hv ((Finset.mem_range.mp hi).trans_le (le_max_left _ _))]

private lemma box_add {x : ℕ → X} {r : ℕ} {y z : X}
    (hy : y ∈ box x (r + 2)) (hz : z ∈ box x (r + 2)) : y + z ∈ box x r := by
  have h := box_sub (box_anti x (Nat.le_succ _) hy) (box_sub (box_zero x _) hz)
  simpa using h

private lemma t2_of_sep [TopologicalSpace X] [IsTopologicalAddGroup X]
    (h : ∀ x : X, (∀ U ∈ 𝓝 (0 : X), x ∈ U) → x = 0) : T2Space X := by
  apply IsTopologicalAddGroup.t2Space_iff_zero_closed.mpr
  rw [← closure_subset_iff_isClosed]
  intro x hx
  have hs : (0 : X) ⤳ x := specializes_iff_mem_closure.mpr hx
  have h' : (-x) ⤳ (0 : X) := by simpa using hs.add (specializes_refl (-x))
  have hh := h (-x) fun U hU => mem_of_mem_nhds (h' hU)
  simpa using hh

private lemma near_sub [TopologicalSpace X] [IsTopologicalAddGroup X] (x : X)
    {W : Set X} (hW : W ∈ 𝓝 (0 : X)) :
    ∃ U ∈ 𝓝 x, ∀ u ∈ U, ∀ v ∈ U, u - v ∈ W := by
  have ht := (continuous_fst.sub continuous_snd).tendsto (x, x)
  change Tendsto (fun p : X × X => p.1 - p.2) (𝓝 (x, x)) (𝓝 (x - x)) at ht
  rw [sub_self, nhds_prod_eq] at ht
  obtain ⟨U, hU, V, hV, h⟩ := mem_prod_iff.mp (ht hW)
  exact ⟨U ∩ V, inter_mem hU hV, fun u hu v hv => h (a := (u, v)) ⟨hu.1, hv.2⟩⟩

variable [t : TopologicalSpace X] [IsTopologicalAddGroup X]

private abbrev T := AddCircle (1 : ℝ)
private abbrev B (X : Type) [AddCommGroup X] := (X →+ T) → T
private def b : X →+ B X := AddMonoidHom.pi id

private def basic (x : ℕ → X) (r : ℕ) (U : Set X) (V : Set (B X)) :=
  U + (box x r ∩ b ⁻¹' V)

@[instance_reducible] private def basis (x : ℕ → X) : AddGroupFilterBasis X := by
  refine addGroupFilterBasisOfComm
    {S | ∃ (r : ℕ) (U : Set X) (V : Set (B X)), U ∈ 𝓝 0 ∧ V ∈ 𝓝 0 ∧ S = basic x r U V}
    ⟨_, 0, univ, univ, univ_mem, univ_mem, rfl⟩ ?_ ?_ ?_ ?_
  · rintro _ _ ⟨r, U, V, hU, hV, rfl⟩ ⟨s, U', V', hU', hV', rfl⟩
    refine ⟨_, ⟨max r s, U ∩ U', V ∩ V', inter_mem hU hU', inter_mem hV hV', rfl⟩, ?_⟩
    rintro _ ⟨u, hu, y, ⟨hy, hb⟩, rfl⟩
    exact ⟨add_mem_add hu.1 ⟨box_anti x (le_max_left r s) hy, hb.1⟩,
      add_mem_add hu.2 ⟨box_anti x (le_max_right r s) hy, hb.2⟩⟩
  · rintro _ ⟨r, U, V, hU, hV, rfl⟩
    exact ⟨0, mem_of_mem_nhds hU, 0, ⟨box_zero x r, by
      change b (0 : X) ∈ V
      rw [map_zero]
      exact mem_of_mem_nhds hV⟩, zero_add _⟩
  · rintro _ ⟨r, U, V, hU, hV, rfl⟩
    obtain ⟨A, hA, ha⟩ := exists_nhds_zero_half hU
    obtain ⟨C, hC, hc⟩ := exists_nhds_zero_half hV
    refine ⟨_, ⟨r+2, A, C, hA, hC, rfl⟩, ?_⟩
    rintro _ ⟨_, ⟨u, hu, y, ⟨hy, hb⟩, rfl⟩, _, ⟨u', hu', y', ⟨hy', hb'⟩, rfl⟩, rfl⟩
    refine ⟨_, ha _ hu _ hu', _, ⟨box_add hy hy', ?_⟩, ?_⟩
    · change b (y + y') ∈ V
      rw [map_add]
      exact hc _ hb _ hb'
    · dsimp
      abel
  · rintro _ ⟨r, U, V, hU, hV, rfl⟩
    have hc (Y : Type) [AddCommGroup Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y] :
        Tendsto (fun y : Y => -y) (𝓝 0) (𝓝 0) := by simpa using continuous_neg.tendsto (0 : Y)
    refine ⟨_, ⟨r+1, _, _, hc X hU, hc (B X) hV, rfl⟩, ?_⟩
    rintro _ ⟨u, hu, y, ⟨hy, hb⟩, rfl⟩
    refine ⟨-u, hu, -y, ⟨?_, ?_⟩, ?_⟩
    · simpa using box_sub (box_zero x _) hy
    · change b (-y) ∈ V
      rw [map_neg]
      exact hb
    · dsimp
      abel

private lemma weaker (x : ℕ → X) : t ≤ (basis x).topology := by
  rw [le_iff_nhds]
  intro z S hS
  obtain ⟨_, ⟨r, U, V, hU, hV, rfl⟩, h⟩ := ((basis x).nhds_hasBasis z).mem_iff.mp hS
  have ht : (fun u => z + u) '' U ∈ 𝓝 z := by
    rw [← add_zero z, ← map_add_left_nhds]
    simpa using image_mem_map (m := fun u => z + u) hU
  refine mem_of_superset ht ((image_mono ?_).trans h)
  intro u hu
  refine ⟨u, hu, 0, ⟨box_zero x r, ?_⟩, add_zero _⟩
  change b (0 : X) ∈ V
  rw [map_zero]
  exact mem_of_mem_nhds hV

private lemma strict (x : ℕ → X) (W : Set X) (hW : W ∈ 𝓝 (0 : X))
    (j₀ : ℕ) (h : ∀ n m, j₀ ≤ m → n < m → x m - x n ∉ W) :
    (basis x).topology ≠ t := by
  intro he
  have hW' : W ∈ @nhds X (basis x).topology 0 := he.symm ▸ hW
  obtain ⟨_, ⟨r, U, V, hU, hV, rfl⟩, hsub⟩ :=
    (basis x).nhds_zero_hasBasis.mem_iff.mp hW'
  have ht : ∃ y, MapClusterPt y atTop (fun n => b (x n)) :=
    exists_clusterPt_of_compactSpace _
  obtain ⟨y, hy⟩ := ht
  obtain ⟨A, hA, ha⟩ := near_sub y hV
  have hf := mapClusterPt_iff_frequently.mp hy A hA
  obtain ⟨n, hn, hnr⟩ := (hf.and_eventually (eventually_ge_atTop (r + 1))).exists
  obtain ⟨m, hm, hmn, hj⟩ := (hf.and_eventually
    ((eventually_gt_atTop n).and (eventually_ge_atTop j₀))).exists
  apply h n m hj hmn
  refine hsub ⟨0, mem_of_mem_nhds hU, x m - x n,
    ⟨box_sub (box_mem x (hnr.trans hmn.le)) (box_mem x hnr), ?_⟩, zero_add _⟩
  change b (x m - x n) ∈ V
  rw [map_sub]
  exact ha _ hm _ hn

private lemma nearby (x : ℕ → X) (z : X)
    (hz : ∀ S ∈ @nhds X (basis x).topology 0, z ∈ S) (r : ℕ)
    {U : Set X} (hU : U ∈ 𝓝 z) {V : Set (B X)} (hV : V ∈ 𝓝 0) :
    ∃ y ∈ U, y ∈ box x r ∧ b y ∈ V := by
  have ht : Tendsto (fun u : X => z - u) (𝓝 0) (𝓝 z) := by
    simpa using (continuous_const (y := z) |>.tendsto (0 : X)).sub (tendsto_id (x := 𝓝 0))
  have h : basic x r ((fun u => z - u) ⁻¹' U) V ∈ basis x := ⟨r, _, _, ht hU, hV, rfl⟩
  obtain ⟨u, hu, y, ⟨hy, hb⟩, he⟩ := hz _ ((basis x).mem_nhds_zero h)
  change z - u ∈ U at hu
  change u + y = z at he
  rw [← he, add_sub_cancel_left] at hu
  exact ⟨y, hu, hy, hb⟩

private lemma hausdorff (x : ℕ → X) (H : ℕ → AddSubgroup X)
    (hc : ∀ j, IsClosed (H j : Set X)) (W : ℕ → Set X) (hw : ∀ j, W j ∈ 𝓝 0)
    (he : ∀ j m f, short j f → (∑ i ∈ Finset.range m, f i • x i) ∈ W j →
      ∀ n ≤ m, (∑ i ∈ Finset.range n, f i • x i) ∈ H j)
    (hchar : ∀ z : X, (∀ i, z ∈ H i) → z ≠ 0 →
      ∃ (j : ℕ) (U : Set X) (χ : X →+ T) (V : Set T),
        U ∈ 𝓝 z ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V) :
    @T2Space X (basis x).topology := by
  refine @t2_of_sep X _ (basis x).topology (basis x).isTopologicalAddGroup ?_
  intro z hz
  have hin (j : ℕ) : z ∈ H j := by
    apply (hc j).closure_subset
    rw [mem_closure_iff_nhds]
    intro A hA
    obtain ⟨C, hC, hcc⟩ := near_sub z (hw j)
    obtain ⟨y, hy, hbox, _⟩ := nearby x z hz (j + 1) (inter_mem hA hC) univ_mem
    obtain ⟨r, hr⟩ := box_prefix (he j) hbox
    obtain ⟨w, hw', hwbox, _⟩ := nearby x z hz r hC univ_mem
    exact ⟨y, hy.1, hr w hwbox (hcc _ hy.2 _ hw')⟩
  by_contra hne
  obtain ⟨j, U, χ, V, hU, hV, hsep⟩ := hchar z hin hne
  obtain ⟨C, hC, hcc⟩ := near_sub z (hw j)
  have hv := (continuous_apply (A := fun _ : X →+ T => T) χ).tendsto (0 : B X) hV
  obtain ⟨y, hy, hbox, hb⟩ := nearby x z hz (j + 1) (inter_mem hU hC) hv
  obtain ⟨r, hr⟩ := box_prefix (he j) hbox
  obtain ⟨w, hw', hwbox, _⟩ := nearby x z hz r hC univ_mem
  exact hsep y (hr w hwbox (hcc _ hy.2 _ hw')) hy.1 hb

/-- An abelian group admits a strictly coarser Hausdorff topology if a sequence of
subgroups and identity neighborhoods separates multiples as below, provided characters
of the abstract group distinguish the points in the intersection locally. -/
public theorem coarser (H : ℕ → AddSubgroup X)
    (hc : ∀ j, IsClosed (H j : Set X)) (W : ℕ → Set X) (hw : ∀ j, W j ∈ 𝓝 0)
    (h : ∀ j (k : ℤ), (∀ x : X, k • x ∈ H j) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W j - W j))
    (hW : ∀ j, ∀ y ∈ W j, ∀ z ∈ H j, y - z ∈ W j) (j₀ : ℕ) (hn : H j₀ ≠ ⊤)
    (hchar : ∀ z : X, (∀ i, z ∈ H i) → z ≠ 0 →
      ∃ (j : ℕ) (U : Set X) (χ : X →+ AddCircle (1 : ℝ)) (V : Set (AddCircle (1 : ℝ))),
        U ∈ 𝓝 z ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V) :
    ∃ t' : TopologicalSpace X, t ≤ t' ∧ @IsTopologicalAddGroup X t' _ ∧ @T2Space X t' ∧ t' ≠ t := by
  obtain ⟨x, hx, he⟩ := box_escape W H h hW j₀ hn
  exact ⟨(basis x).topology, weaker x, (basis x).isTopologicalAddGroup,
    hausdorff x H hc W hw he hchar, strict x _ (hw j₀) j₀ hx⟩

end
end TopologyByExample.OpenProblems.Solutions.Prodanov

end _Consolidated_003

-- Source: Prodanov/Character.lean
section _Consolidated_004

/-!
# Separating a point near a compact subgroup

A continuous character on a compact abelian subgroup K separates a
given nonzero point from zero. On a subgroup lying sufficiently near
K, choosing a nearby point of K gives an approximate character.

To correct a circle-valued map f of defect at most ε ≤ 1/12, replace
f(x) by the half of f(2x) nearest f(x). This moves each value by at
most ε/2. The new defect has norm at most 5ε/2 by the triangle
inequality, and twice that defect is the old defect at doubled inputs.
Since doubling is exact on norms up to 1/4, the new error is at most
ε/2. Iteration and compactness give a homomorphism within ε of f.
Divisibility extends it to the whole group. Only the original
character on K needs to be continuous.

This proof was developed by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
local notation "T" => AddCircle (1 : ℝ)

private theorem lift_norm (x : T) : ∃ r : ℝ, (r : T) = x ∧ |r| = ‖x‖ := by
  obtain ⟨x⟩ := x
  refine ⟨x - round x, ?_, UnitAddCircle.norm_eq.symm⟩
  change ((x - ↑(round x) : ℝ) : T) = (x : T)
  simp

private theorem half (x : T) : ∃ y : T, y + y = x ∧ ‖y‖ = ‖x‖ / 2 := by
  obtain ⟨r, hr, he⟩ := lift_norm x
  refine ⟨↑(r / 2), ?_, ?_⟩
  · rw [← AddCircle.coe_add, add_halves, hr]
  · rw [(AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr, abs_div, he,
      abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    rw [abs_div, he]
    have h := AddCircle.norm_le_half_period 1 (x := x) one_ne_zero
    norm_num at h ⊢
    linarith

private theorem double (x : T) (hx : ‖x‖ ≤ 1 / 4) : ‖x + x‖ = ‖x‖ + ‖x‖ := by
  obtain ⟨r, hr, he⟩ := lift_norm x
  conv_lhs => rw [← hr, ← AddCircle.coe_add]
  rw [(AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr]
  · rw [← two_mul, abs_mul, he,
      abs_of_pos (by norm_num : (0 : ℝ) < 2), two_mul]
  · rw [← two_mul, abs_mul, he]
    norm_num
    linarith

variable {X : Type} [AddCommGroup X]

private def approx (f : X → T) (ε : ℝ) : Prop :=
  ∀ x y, ‖f (x + y) - f x - f y‖ ≤ ε

private theorem improve (f : X → T) {ε : ℝ} (he : ε ≤ 1 / 12) (hf : approx f ε) :
    ∃ g : X → T, approx g (ε / 2) ∧ ∀ x, ‖g x - f x‖ ≤ ε / 2 := by
  choose d hd hn using fun x ↦ half (f (x + x) - f x - f x)
  let g (x : X) := f x + d x
  have hl (x) : ‖d x‖ ≤ ε / 2 := by rw [hn]; exact div_le_div_of_nonneg_right (hf x x) (by norm_num)
  have hg (x) : g x + g x = f (x + x) := by
    unfold g
    rw [add_add_add_comm, hd]
    abel
  refine ⟨g, ?_, fun x ↦ by simpa only [g, add_sub_cancel_left] using hl x⟩
  intro x y
  let a := g (x + y) - g x - g y
  have ha : ‖a‖ ≤ 1 / 4 := by
    have h : a = f (x + y) - f x - f y + d (x + y) - d x - d y := by unfold a g; abel
    rw [h]
    apply (norm_sub_le _ _).trans
    have hm := norm_add_le (f (x + y) - f x - f y) (d (x + y))
    have hs := norm_sub_le (f (x + y) - f x - f y + d (x + y)) (d x)
    linarith [hf x y, hl (x + y), hl x, hl y]
  have hb : a + a = f (x + x + (y + y)) - f (x + x) - f (y + y) := by
    rw [← add_add_add_comm x y x y, ← hg, ← hg, ← hg]
    unfold a
    abel
  have hi := hf (x + x) (y + y)
  rw [← hb, double _ ha] at hi
  change ‖a‖ ≤ ε / 2
  linarith

private theorem correct (f : X → T) {ε : ℝ} (hε : 0 < ε) (he : ε ≤ 1 / 12)
    (hf : approx f ε) : ∃ g : X →+ T, ∀ x, ‖g x - f x‖ ≤ ε := by
  let a (n : ℕ) := ε * (1 / 2 : ℝ) ^ n
  have ha (n) : a n ≤ ε := mul_le_of_le_one_right hε.le (pow_le_one₀ (by norm_num) (by norm_num))
  have hp (n) : 0 < a n := by unfold a; positivity
  have hnext (n) : a (n + 1) = a n / 2 := by unfold a; rw [pow_succ]; ring
  have good (n) : ∃ g : X → T, approx g (a n) ∧ ∀ x, ‖g x - f x‖ ≤ ε - a n := by
    induction n with
    | zero => exact ⟨f, by simpa [a] using hf, fun x ↦ by simp [a]⟩
    | succ n ih =>
      obtain ⟨g, hg, h⟩ := ih
      obtain ⟨u, hu, hd⟩ := improve g ((ha n).trans he) hg
      rw [hnext]
      refine ⟨u, hu, fun x ↦ ?_⟩
      exact (norm_sub_le_norm_sub_add_norm_sub (u x) (g x) (f x)).trans
        (by linarith [hd x, h x])
  let S (n : ℕ) := {g : X → T | approx g (a n) ∧ ∀ x, ‖g x - f x‖ ≤ ε}
  have hc (n) : IsClosed (S n) := by
    simp only [S, approx, ofPred_and, ofPred_forall]
    exact (isClosed_iInter fun x ↦ isClosed_iInter fun y ↦ isClosed_le
      (((continuous_apply (A := fun _ : X ↦ T) (x + y)).sub (continuous_apply x)).sub
        (continuous_apply y)).norm
      continuous_const).inter (isClosed_iInter fun x ↦ isClosed_le
        ((continuous_apply x).sub continuous_const).norm continuous_const)
  have hs (n) : S (n + 1) ⊆ S n := fun g h ↦
    ⟨fun x y ↦ (h.1 x y).trans (by rw [hnext]; linarith [hp n]), h.2⟩
  have hn (n) : (S n).Nonempty := by
    obtain ⟨g, hg, h⟩ := good n
    exact ⟨g, hg, fun x ↦ (h x).trans (by linarith [hp n])⟩
  obtain ⟨g, hg⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    hs hn (hc 0).isCompact hc
  rw [mem_iInter] at hg
  have ht : Tendsto a atTop (𝓝 0) := by
    simpa [a] using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (show (0 : ℝ) ≤ 1 / 2 by norm_num) (by norm_num)).const_mul ε
  refine ⟨AddMonoidHom.mk' g ?_, (hg 0).2⟩
  intro x y
  have h := ge_of_tendsto' ht (fun n ↦ (hg n).1 x y)
  exact sub_eq_iff_eq_add'.mp (sub_eq_zero.mp (norm_le_zero_iff.mp h))

private theorem separates [TopologicalSpace X] [IsTopologicalAddGroup X] [CompactSpace X]
    [T2Space X] (x : X) (hx : x ≠ 0) :
    ∃ f : X →+ T, Continuous f ∧ f x ≠ 0 := by
  have : T2Space (Multiplicative X) := (inferInstance : T2Space X)
  obtain ⟨g, hg⟩ := CompactAbelian.compactAbelianCharsSeparate (Multiplicative X)
    inferInstance inferInstance inferInstance (Multiplicative.ofAdd x) (fun h ↦ hx h)
  let e := AddCircle.homeomorphCircle (show (1 : ℝ) ≠ 0 from one_ne_zero)
  let f (y : X) := e.symm (g (Multiplicative.ofAdd y))
  have hf (y) : (f y).toCircle = g (Multiplicative.ofAdd y) := by
    rw [← AddCircle.homeomorphCircle_apply one_ne_zero]
    exact e.apply_symm_apply _
  have add (y z) : f (y + z) = f y + f z := by
    apply AddCircle.injective_toCircle one_ne_zero
    rw [AddCircle.toCircle_add, hf, hf, hf]
    exact map_mul g (Multiplicative.ofAdd y) (Multiplicative.ofAdd z)
  refine ⟨AddMonoidHom.mk' f add, e.symm.continuous.comp g.continuous, ?_⟩
  intro h
  change f x = 0 at h
  apply hg
  rw [← hf, h, AddCircle.toCircle_zero]

/-- Separate a relative neighbourhood of the chosen point from zero by a homomorphism. -/
public theorem character (X : Type) [AddCommGroup X] [TopologicalSpace X] [IsTopologicalAddGroup X]
    [T2Space X] (K : AddSubgroup X) (hK : IsCompact (K : Set X))
    (H : ℕ → AddSubgroup X) (_hH : Antitone H) (_hin : ∀ n, K ≤ H n)
    (hclose : ∀ U ∈ 𝓝 (0 : X), ∃ n, (H n : Set X) ⊆ U + (K : Set X))
    (x : X) (hx : x ∈ K) (hx0 : x ≠ 0) :
    ∃ (j : ℕ) (U : Set X) (χ : X →+ AddCircle (1 : ℝ)) (V : Set (AddCircle (1 : ℝ))),
      U ∈ 𝓝 x ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let z : K := ⟨x, hx⟩
  obtain ⟨φ, hφ, hz⟩ := separates z (fun h ↦ hx0 (congrArg Subtype.val h))
  let ε := ‖φ z‖ / 10
  have he : 0 < ε := div_pos (norm_pos_iff.mpr hz) (by norm_num)
  have hε : ε ≤ 1 / 12 := by
    have hu := AddCircle.norm_le_half_period 1 (x := φ z) one_ne_zero
    norm_num at hu
    unfold ε
    linarith
  have hnear : {y : K | ‖φ y‖ < ε} ∈ 𝓝 (0 : K) := by
    have ht : ‖φ 0‖ < ε := by rw [map_zero, norm_zero]; exact he
    exact hφ.norm.continuousAt.preimage_mem_nhds (Iio_mem_nhds ht)
  obtain ⟨U, hU, hu⟩ := (mem_nhds_subtype (K : Set X) 0 _).mp hnear
  change U ∈ 𝓝 (0 : X) at hU
  obtain ⟨V, hV, hv⟩ := exists_nhds_zero_quarter hU
  let W := V ∩ (-V)
  have hw : W ∈ 𝓝 (0 : X) := by
    refine inter_mem hV ?_
    exact (continuous_neg.continuousAt (x := (0 : X))).preimage_mem_nhds
      (show V ∈ 𝓝 (-(0 : X)) by simpa using hV)
  obtain ⟨j, hj⟩ := hclose W hw
  have hsel (y : H j) : ∃ k : K, y.val - k.val ∈ W := by
    obtain ⟨a, ha, b, hb, h⟩ := hj y.property
    refine ⟨⟨b,hb⟩, ?_⟩
    change y.val - b ∈ W
    rwa [← h, add_sub_cancel_right]
  choose p hp using hsel
  let f (y : H j) := φ (p y)
  have hf : approx f ε := by
    intro a b
    have m : (p (a + b) - p a - p b : K).val ∈ U := by
      have h := hv (hp a).1 (hp b).1 (show -((a + b).val - (p (a + b)).val) ∈ V from
        (hp (a + b)).2) (mem_of_mem_nhds hV)
      convert h using 1
      simp only [AddSubgroup.coe_sub, AddSubgroup.coe_add]
      abel
    have h : ‖φ (p (a + b) - p a - p b)‖ < ε := hu m
    simpa only [map_sub, f] using h.le
  obtain ⟨g, hg⟩ := correct f he hε hf
  obtain ⟨χ, hχ⟩ := (Module.Baer.of_divisible T).extension_property_addMonoidHom
    (H j).subtype Subtype.val_injective g
  refine ⟨j, {y | y - x ∈ W}, χ, Metric.ball 0 ε, ?_, Metric.ball_mem_nhds _ he, ?_⟩
  · exact (continuous_id.sub continuous_const).continuousAt.preimage_mem_nhds
      (show W ∈ 𝓝 (id x - x) by simpa)
  intro y hy hyw h
  let v : H j := ⟨y, hy⟩
  have hm : (p v - z : K).val ∈ U := by
    have hh := hv (show -(v.val - (p v).val) ∈ V from (hp v).2)
      (show v.val - z.val ∈ V from (show y - x ∈ W from hyw).1)
      (mem_of_mem_nhds hV) (mem_of_mem_nhds hV)
    convert hh using 1
    rw [AddSubgroup.coe_sub]
    abel
  have hd : ‖φ (p v - z)‖ < ε := hu hm
  rw [map_sub] at hd
  have h1 : ‖g v‖ < ε := by
    rw [← hχ]
    change ‖χ y‖ < ε
    simpa using (Metric.mem_ball.mp h)
  have h2 : ‖g v - φ (p v)‖ ≤ ε := hg v
  rw [norm_sub_rev] at h2 hd
  have h5 := norm_sub_norm_le (φ (p v)) (g v)
  have h6 := norm_sub_norm_le (φ z) (φ (p v))
  unfold ε at *
  linarith

end TopologyByExample.OpenProblems.Solutions.Prodanov

end _Consolidated_004

-- Source: Projective/Free.lean
section _Consolidated_005

/-!
# A universal countable model

Use a free group on generators indexed by pairs (n, k). Against every system
of test balls, the generator at (n, k) belongs to the nth ball and controls
conjugation at every stage from k on. The intersection of all these tests
defines a group topology. A fixed dense sequence in each target supplies
the images of the generators. At (n, k) use the kth term if it lies in the
nth target ball, and the identity otherwise. At each stage only finitely
many distinct conjugations have to be controlled.

This is part of the proof of Ding's theorem (TBE-OP-0117), following
the countable-group approach in Pestov and Uspenskij, *Projectively
universal countable metrizable groups*, arXiv:1409.4108v2, §§2–3,
with a direct proof of the completion and open mapping steps.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Filter Function Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Projective
noncomputable section

private abbrev F := FreeGroup (ℕ × ℕ)
private abbrev g (n k : ℕ) : F := FreeGroup.of (n, k)

private structure Test {H : Type} [Group H] (φ : F →* H) (U : ℕ → Set H) : Prop where
  one : ∀ n, 1 ∈ U n
  anti : Antitone U
  inv : ∀ n, ∀ x ∈ U n, x⁻¹ ∈ U n
  mul : ∀ n, ∀ x ∈ U (n+1), ∀ y ∈ U (n+1), x*y ∈ U n
  gen : ∀ n k, φ (g n k) ∈ U n
  conj : ∀ n k j, k ≤ j → ∀ x ∈ U (j+1),
    φ (g n k) * x * (φ (g n k))⁻¹ ∈ U j ∧ (φ (g n k))⁻¹ * x * φ (g n k) ∈ U j

private def ball (n : ℕ) : Set F := {x |
  ∀ (H : Type) [Group H] (φ : F →* H) (U : ℕ → Set H), Test φ U → φ x ∈ U n}

private theorem anti : Antitone ball := by
  intro n m h x hx H _ φ U t
  exact t.anti h (hx H φ U t)

private def stable (a : F) := ∀ n, ∃ m, ∀ x ∈ ball m, a*x*a⁻¹ ∈ ball n

private theorem stable_mul {a b : F} (ha : stable a) (hb : stable b) : stable (a*b) := by
  intro n
  obtain ⟨m, hm⟩ := ha n
  obtain ⟨k, hk⟩ := hb m
  refine ⟨k, fun x hx => ?_⟩
  simpa only [mul_inv_rev, mul_assoc] using hm _ (hk _ hx)

private theorem stable_all (a : F) : stable a ∧ stable a⁻¹ := by
  induction a using FreeGroup.induction_on with
  | one =>
    have h : stable 1 := fun n => ⟨n, fun x hx => by simpa⟩
    exact ⟨h, by simpa⟩
  | of i =>
    obtain ⟨n, k⟩ := i
    constructor
    · intro j
      refine ⟨max k j + 1, ?_⟩
      intro x hx H _ φ U t
      rw [map_mul, map_mul, map_inv]
      exact t.anti (le_max_right k j) (t.conj n k _ (le_max_left _ j) _ (hx H φ U t)).1
    intro j
    refine ⟨max k j + 1, ?_⟩
    intro x hx H _ φ U t
    rw [inv_inv, map_mul, map_mul, map_inv]
    exact t.anti (le_max_right k j) (t.conj n k _ (le_max_left _ j) _ (hx H φ U t)).2
  | inv_of a h => exact ⟨h.2, by simpa using h.1⟩
  | mul a b ha hb =>
    exact ⟨stable_mul ha.1 hb.1, by rw [mul_inv_rev]; exact stable_mul hb.2 ha.2⟩

private abbrev basis : GroupFilterBasis F where
  sets := range ball
  nonempty := ⟨_, 0, rfl⟩
  inter_sets := by
    rintro _ _ ⟨m, rfl⟩ ⟨n, rfl⟩
    exact ⟨_, ⟨max m n, rfl⟩, subset_inter (anti (le_max_left _ _)) (anti (le_max_right _ _))⟩
  one' := by
    rintro _ ⟨n, rfl⟩ H _ φ U t
    rw [map_one]
    exact t.one n
  mul' := by
    rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨n+1, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩ H _ φ U t
    rw [map_mul]
    exact t.mul n _ (hx H φ U t) _ (hy H φ U t)
  inv' := by
    rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨n, rfl⟩, ?_⟩
    intro x hx H _ φ U t
    rw [map_inv]
    exact t.inv n _ (hx H φ U t)
  conj' := by
    rintro a _ ⟨n, rfl⟩
    obtain ⟨m, hm⟩ := (stable_all a).1 n
    exact ⟨_, ⟨m, rfl⟩, fun _ hx => hm _ hx⟩

private theorem ball_basis :
    HasBasis (@nhds F basis.topology 1) (fun _ : ℕ => True) ball := by
  refine ⟨?_⟩
  intro U
  rw [basis.nhds_one_hasBasis.mem_iff]
  exact ⟨fun ⟨_, ⟨n, e⟩, hs⟩ => ⟨n, trivial, e.symm ▸ hs⟩,
    fun ⟨n, _, hs⟩ => ⟨ball n, ⟨n, rfl⟩, hs⟩⟩

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

private structure Nh (H : Type) [Group H] [TopologicalSpace H] where
  s : Set H
  op : IsOpen s
  one : 1 ∈ s
  inv : ∀ x ∈ s, x⁻¹ ∈ s

private def full (H : Type) [Group H] [TopologicalSpace H] : Nh H :=
  ⟨univ, isOpen_univ, mem_univ _, fun _ _ => mem_univ _⟩

private theorem shrink (V : Nh H) (W : Set H) (hW : W ∈ 𝓝 (1 : H)) (z : ℕ → H) (n : ℕ) :
    ∃ U : Nh H, U.s ⊆ W ∧ U.s ⊆ V.s ∧
      (∀ x ∈ U.s, ∀ y ∈ U.s, x*y ∈ V.s) ∧ ∀ k ≤ n, ∀ x ∈ U.s,
      z k * x * (z k)⁻¹ ∈ V.s ∧ (z k)⁻¹ * x * z k ∈ V.s := by
  have hv := V.op.mem_nhds V.one
  obtain ⟨A, hA, hAA⟩ := exists_nhds_one_split hv
  let C (k : Fin (n+1)) := {x | z k.val * x * (z k.val)⁻¹ ∈ V.s} ∩
    {x | (z k.val)⁻¹ * x * z k.val ∈ V.s}
  have hC (k : Fin (n+1)) : C k ∈ 𝓝 (1 : H) := by
    apply inter_mem
    · exact (show Continuous (fun x => z k.val * x * (z k.val)⁻¹) by
        fun_prop).continuousAt.preimage_mem_nhds (by simpa)
    exact (show Continuous (fun x => (z k.val)⁻¹ * x * z k.val) by
      fun_prop).continuousAt.preimage_mem_nhds (by simpa)
  let T := W ∩ (V.s ∩ (A ∩ ⋂ k, C k))
  have hT : T ∈ 𝓝 (1 : H) := inter_mem hW (inter_mem hv (inter_mem hA (iInter_mem.mpr hC)))
  let U := interior T ∩ (fun x : H => x⁻¹) ⁻¹' interior T
  have hopen : IsOpen U := isOpen_interior.inter (isOpen_interior.preimage continuous_inv)
  have h1 : 1 ∈ U := ⟨mem_interior_iff_mem_nhds.mpr hT, by
    simpa using mem_interior_iff_mem_nhds.mpr hT⟩
  have hinv : ∀ x ∈ U, x⁻¹ ∈ U := fun x hx => ⟨hx.2, by simpa using hx.1⟩
  have sub : U ⊆ T := fun _ hx => interior_subset hx.1
  refine ⟨⟨U, hopen, h1, hinv⟩, fun _ hx => (sub hx).1, fun _ hx => (sub hx).2.1, ?_, ?_⟩
  · exact fun _ hx _ hy => hAA _ (sub hx).2.2.1 _ (sub hy).2.2.1
  intro k hk x hx
  exact mem_iInter.mp (sub hx).2.2.2 ⟨k, Nat.lt_succ_of_le hk⟩

private theorem test_exists [PolishSpace H] :
    ∃ (φ : F →* H) (U : ℕ → Set H), Test φ U ∧ U 0 = univ ∧ (𝓝 (1 : H)).HasBasis (fun _ => True) U ∧
      ∀ n, U n ⊆ closure (φ '' ball n) := by
  classical
  obtain ⟨z, hz⟩ := TopologicalSpace.exists_dense_seq H
  obtain ⟨W, hW⟩ := (𝓝 (1 : H)).exists_antitone_basis
  choose step hstep using fun n (V : Nh H) =>
    shrink V (W n) (hW.toHasBasis.mem_of_mem trivial) z n
  let A : ℕ → Nh H := Nat.rec (full H) step
  let U (n : ℕ) := (A n).s
  let a (n k : ℕ) := if z k ∈ U n then z k else 1
  let φ : F →* H := FreeGroup.lift fun i : ℕ × ℕ => a i.1 i.2
  have he (n k : ℕ) : φ (g n k) = a n k := by
    simp [φ, g]
  have ha : Antitone U := antitone_nat_of_succ_le fun n => (hstep n (A n)).2.1
  have ht : Test φ U := by
    refine ⟨fun n => (A n).one, ha, fun n => (A n).inv,
      fun n => (hstep n (A n)).2.2.1, ?_, ?_⟩
    · intro n k
      rw [he]
      unfold a
      split
      · assumption
      exact (A n).one
    intro n k j hk x hx
    rw [he]
    unfold a
    split
    · exact (hstep j (A j)).2.2.2 k hk x hx
    simp [ha (Nat.le_succ j) hx]
  refine ⟨φ, U, ht, rfl, ⟨?_⟩, ?_⟩
  · intro S
    constructor
    · intro hs
      obtain ⟨n, _, hn⟩ := hW.toHasBasis.mem_iff.mp hs
      exact ⟨n+1, trivial, (hstep n (A n)).1.trans hn⟩
    rintro ⟨n, _, hs⟩
    exact Filter.mem_of_superset ((A n).op.mem_nhds (A n).one) hs
  intro n x hx
  rw [mem_closure_iff]
  intro S hS hs
  obtain ⟨_, ⟨hu, hv⟩, k, rfl⟩ := mem_closure_iff.mp (hz x) (U n ∩ S)
    ((A n).op.inter hS) ⟨hx, hs⟩
  have hgen : g n k ∈ ball n := fun _ _ _ _ t => t.gen n k
  exact ⟨_, hv, g n k, hgen, by rw [he]; simp [a, hu]⟩

/-- A countable group with a countable identity basis admitting continuous homomorphisms
to every Polish group, dense on appropriate identity neighbourhoods. -/
public theorem free_model :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      Countable G ∧ IsTopologicalGroup G ∧ (𝓝 (1 : G)).IsCountablyGenerated ∧
      ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [PolishSpace H],
      ∃ φ : G →* H, Continuous φ ∧ DenseRange φ ∧
        ∀ U ∈ 𝓝 (1 : G), closure (φ '' U) ∈ 𝓝 (1 : H) := by
  let := basis.topology
  have ht : IsTopologicalGroup F := basis.isTopologicalGroup
  refine ⟨F, inferInstance, basis.topology, inferInstance, ht, ball_basis.isCountablyGenerated, ?_⟩
  intro H _ _ _ _
  obtain ⟨φ, U, hφ, hzero, hU, hcl⟩ := test_exists (H := H)
  refine ⟨φ, continuous_of_continuousAt_one φ ?_, ?_, ?_⟩
  · rw [ContinuousAt, map_one]
    intro S hs
    obtain ⟨n, _, hn⟩ := hU.mem_iff.mp hs
    exact mem_map.mpr (ball_basis.mem_iff.mpr ⟨n, trivial, fun _ hx => hn (hx H φ U hφ)⟩)
  · intro y
    -- The zero-th set contains all generators associated to the initial dense sequence.
    exact closure_mono (image_subset_range _ _) (hcl 0 (by rw [hzero]; exact mem_univ y))
  intro V hV
  obtain ⟨n, _, hn⟩ := ball_basis.mem_iff.mp hV
  exact mem_of_superset (hU.mem_of_mem trivial) ((hcl n).trans (closure_mono (image_mono hn)))

end
end TopologyByExample.OpenProblems.Solutions.Projective

end _Consolidated_005

-- Source: Projective/Open.lean
section _Consolidated_006

/-!
# An open mapping argument

We consider continuous homomorphisms whose identity-neighbourhood images
are dense in neighbourhoods of the identity. The proof uses the following
observation. Whenever two such continuous maps on a complete metric space
have open sets with overlapping interiors of the closures of their images,
both open sets can be shrunk to arbitrarily small diameter while preserving
this overlap. Nesting and completeness then give two points with identical
images. Apply this to a homomorphism and one of its translates.

This is part of the proof of Ding's theorem (TBE-OP-0117), following
the countable-group approach in Pestov and Uspenskij, *Projectively
universal countable metrizable groups*, arXiv:1409.4108v2, §§2–3,
with a direct proof of the completion and open mapping steps.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Filter Set Topology Function Metric TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Projective
noncomputable section

variable {X Y : Type} [MetricSpace X] [TopologicalSpace Y]

private def touches (f : X → Y) (s t : Set X) (g : X → Y) :=
  (interior (closure (f '' s)) ∩ interior (closure (g '' t))).Nonempty

private def shrinks (s t : Set X) (r : ℝ) :=
  IsOpen t ∧ closure t ⊆ s ∧ ∀ x ∈ t, ∀ y ∈ t, dist x y ≤ r

private theorem shrink_one {f g : X → Y} {s t : Set X} (h : touches f s t g)
    (hs : IsOpen s) (hf : ∀ V, IsOpen V → f '' V ⊆ interior (closure (f '' V)))
    {r : ℝ} (hr : 0 < r) :
    ∃ s', shrinks s s' r ∧ touches f s' t g := by
  obtain ⟨z, hz₁, hz₂⟩ := h
  obtain ⟨_, hz, x, hx, rfl⟩ := mem_closure_iff.mp (interior_subset hz₁) _
    isOpen_interior hz₂
  obtain ⟨ε, hε, he⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (hs.mem_nhds hx)
  let d := min ε (r/2)
  have hd : 0 < d := lt_min hε (half_pos hr)
  refine ⟨Metric.ball x d, ⟨isOpen_ball, ?_, ?_⟩, ?_⟩
  · exact closure_ball_subset_closedBall.trans
      ((closedBall_subset_closedBall (min_le_left _ _)).trans he)
  · intro a ha b hb
    have h₁ := (mem_ball.mp ha).trans_le (min_le_right _ _)
    have h₂ := (mem_ball.mp hb).trans_le (min_le_right _ _)
    exact (dist_triangle_right a b x).trans ((add_le_add h₁.le h₂.le).trans_eq (add_halves r))
  exact ⟨f x, hf _ isOpen_ball ⟨x, mem_ball_self hd, rfl⟩, hz⟩

private theorem converge [CompleteSpace X] (s : ℕ → Set X)
    (hs : ∀ n, (s n).Nonempty)
    (hstep : ∀ n, shrinks (s n) (s (n + 1)) (1 / ((n : ℝ) + 1))) :
    ∃ x ∈ s 0, ∀ V ∈ 𝓝 x, ∀ᶠ n in atTop, s n ⊆ V := by
  have hm : Antitone s :=
    antitone_nat_of_succ_le (fun n => subset_closure.trans (hstep n).2.1)
  choose x hx using hs
  have hc : CauchySeq x := by
    apply Metric.cauchySeq_iff.mpr
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ⟨n+1, fun i hi j hj => lt_of_le_of_lt
      ((hstep n).2.2 _ (hm hi (hx i)) _ (hm hj (hx j))) hn⟩
  obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete hc
  have hcl (n : ℕ) : y ∈ closure (s n) :=
    isClosed_closure.mem_of_tendsto hy ((eventually_ge_atTop n).mono
      fun i hi => subset_closure (hm hi (hx i)))
  refine ⟨y, (hstep 0).2.1 (hcl 1), ?_⟩
  intro V hV
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp hV
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  filter_upwards [eventually_ge_atTop (n+1), hy (ball_mem_nhds _ (half_pos hε))] with i hi hi'
  intro z hz
  have hle := ((hstep n).2.2 _ (hm hi hz) _ (hm hi (hx i))).trans_lt hn
  exact he (mem_ball.mpr ((dist_triangle _ (x i) _).trans_lt
    ((add_lt_add hle (mem_ball.mp hi')).trans_eq (add_halves ε))))

omit [MetricSpace X] in
private theorem touches.symm {f g : X → Y} {s t : Set X} (h : touches f s t g) :
    touches g t s f := by
  rwa [touches, inter_comm]

omit [MetricSpace X] in
private theorem touches.ne {f g : X → Y} {s t : Set X} (h : touches f s t g) :
    s.Nonempty := by
  by_contra! he
  simp [touches, he] at h

private theorem meet [CompleteSpace X] [T2Space Y] {f g : X → Y}
    (hf : Continuous f) (hg : Continuous g)
    (hf' : ∀ V, IsOpen V → f '' V ⊆ interior (closure (f '' V)))
    (hg' : ∀ V, IsOpen V → g '' V ⊆ interior (closure (g '' V)))
    {s t : Set X} (hs : IsOpen s) (ht : IsOpen t) (h : touches f s t g) :
    ∃ x ∈ s, ∃ y ∈ t, f x = g y := by
  let D := {p : Set X × Set X // IsOpen p.1 ∧ IsOpen p.2 ∧ touches f p.1 p.2 g}
  have hex (n : ℕ) (p : D) : ∃ q : D,
      shrinks p.val.1 q.val.1 (1 / ((n : ℝ)+1)) ∧ shrinks p.val.2 q.val.2 (1 / ((n : ℝ)+1)) := by
    have hn : 0 < 1 / ((n : ℝ)+1) := by positivity
    obtain ⟨u, hu, hu'⟩ := shrink_one p.property.2.2 p.property.1 hf' hn
    obtain ⟨v, hv, hv'⟩ := shrink_one hu'.symm p.property.2.1 hg' hn
    exact ⟨⟨(u, v), hu.1, hv.1, hv'.symm⟩, hu, hv⟩
  choose step hstep using hex
  let d : ℕ → D := Nat.rec ⟨(s, t), hs, ht, h⟩ step
  obtain ⟨x, hx, hx'⟩ := converge (fun n => (d n).val.1) (fun n => (d n).property.2.2.ne)
    (fun n => (hstep n (d n)).1)
  obtain ⟨y, hy, hy'⟩ := converge (fun n => (d n).val.2) (fun n => (d n).property.2.2.symm.ne)
    (fun n => (hstep n (d n)).2)
  refine ⟨x, hx, y, hy, ?_⟩
  by_contra hne
  obtain ⟨U, V, hU, hV, hfx, hgy, hdis⟩ := t2_separation hne
  obtain ⟨n, hn, hn'⟩ := ((hx' (f ⁻¹' U) (hf.continuousAt.preimage_mem_nhds
    (hU.mem_nhds hfx))).and (hy' (g ⁻¹' V) (hg.continuousAt.preimage_mem_nhds
      (hV.mem_nhds hgy)))).exists
  obtain ⟨z, hz, hz'⟩ := (d n).property.2.2
  obtain ⟨_, hw, a, ha, rfl⟩ := mem_closure_iff.mp (interior_subset hz) _ isOpen_interior hz'
  obtain ⟨_, hu, b, hb, rfl⟩ := mem_closure_iff.mp (interior_subset hw) U hU (hn ha)
  exact Set.disjoint_left.mp hdis hu (hn' hb)

section Maps

variable {G H : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PolishSpace G]
  [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H] (φ : G →* H)

omit [PolishSpace G] [T2Space H] in
private theorem open_closure (h : ∀ U ∈ 𝓝 (1 : G), closure (φ '' U) ∈ 𝓝 (1 : H))
    (V : Set G) (hV : IsOpen V) : φ '' V ⊆ interior (closure (φ '' V)) := by
  rintro _ ⟨x, hx, rfl⟩
  have hu : (fun y => y * x) ⁻¹' V ∈ 𝓝 (1 : G) :=
    (continuous_id.mul continuous_const).continuousAt.preimage_mem_nhds (by
      simpa using hV.mem_nhds hx)
  have hf : Tendsto (fun y => y * (φ x)⁻¹) (𝓝 (φ x)) (𝓝 (1 : H)) := by
    have hg : Continuous (fun y => y * (φ x)⁻¹) := continuous_id.mul continuous_const
    simpa using hg.tendsto (φ x)
  apply mem_interior_iff_mem_nhds.mpr
  refine Filter.mem_of_superset (hf (h _ hu)) ?_
  intro y hy
  have hg : Continuous (fun w => w * φ x) := continuous_id.mul continuous_const
  have hsub : MapsTo (fun w => w * φ x) (φ '' ((fun y => y * x) ⁻¹' V)) (φ '' V) := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨_, hz, map_mul φ z x⟩
  simpa using hsub.closure hg (show y * (φ x)⁻¹ ∈ _ from hy)

/-- A continuous homomorphism from a Polish group with dense image and with
neighbourhoods contained in the closures of identity-neighbourhood images
is an open surjection. -/
public theorem quotient (hc : Continuous φ) (hd : DenseRange φ)
    (h : ∀ U ∈ 𝓝 (1 : G), closure (φ '' U) ∈ 𝓝 (1 : H)) : IsOpenMap φ ∧ Surjective φ := by
  let := upgradeIsCompletelyMetrizable G
  have h₁ (U : Set G) (hU : U ∈ 𝓝 (1 : G)) : φ '' U ∈ 𝓝 (1 : H) := by
    obtain ⟨V, hV, hVU⟩ := exists_nhds_one_split hU
    let W := interior (V ∩ (fun x => x⁻¹) ⁻¹' V)
    have hw : (1 : G) ∈ W := mem_interior_iff_mem_nhds.mpr
      (inter_mem hV (continuous_inv.continuousAt.preimage_mem_nhds (by simpa)))
    have hop : IsOpen W := isOpen_interior
    have hf := open_closure φ h
    have ha : (1 : H) ∈ interior (closure (φ '' W)) := hf _ hop ⟨1, hw, map_one _⟩
    apply Filter.mem_of_superset (isOpen_interior.mem_nhds ha)
    intro y hy
    let g (z : G) := y * φ z
    have hg : Continuous g := continuous_const.mul hc
    have hg' (A : Set G) (ho : IsOpen A) : g '' A ⊆ interior (closure (g '' A)) := by
      rintro _ ⟨z, hz, rfl⟩
      have hit := mem_interior_iff_mem_nhds.mp (hf _ ho ⟨z, hz, rfl⟩)
      have hf' : Continuous (fun w => y⁻¹ * w) := continuous_const.mul continuous_id
      apply mem_interior_iff_mem_nhds.mpr
      have hpre : (fun w => y⁻¹*w) ⁻¹' closure (φ '' A) ∈ 𝓝 (g z) :=
        hf'.continuousAt.preimage_mem_nhds (by simpa [g])
      refine Filter.mem_of_superset hpre ?_
      intro w hw'
      have hsub : MapsTo (fun v => y*v) (φ '' A) (g '' A) := by
        rintro _ ⟨u, hu, rfl⟩
        exact ⟨u, hu, rfl⟩
      simpa using hsub.closure (continuous_const.mul continuous_id) (show y⁻¹*w ∈ _ from hw')
    have ht : touches φ W W g := ⟨y, hy, hg' _ hop ⟨1, hw, by simp [g]⟩⟩
    obtain ⟨a, ha', b, hb, e⟩ := meet hc hg hf hg' hop hop ht
    exact ⟨_, hVU _ (interior_subset ha').1 _ (interior_subset hb).2, by
      rw [map_mul, map_inv, e]; simp [g]⟩
  have hopen : IsOpenMap φ := by
    rw [isOpenMap_iff_nhds_le]
    intro x
    rw [Filter.le_map_iff]
    intro U hU
    have hu : (fun y => y * x) ⁻¹' U ∈ 𝓝 (1 : G) :=
      (continuous_id.mul continuous_const).continuousAt.preimage_mem_nhds (by simpa)
    have hf : Tendsto (fun y => y * (φ x)⁻¹) (𝓝 (φ x)) (𝓝 (1 : H)) := by
      have hg : Continuous (fun y => y * (φ x)⁻¹) := continuous_id.mul continuous_const
      simpa using hg.tendsto (φ x)
    refine Filter.mem_of_superset (hf (h₁ _ hu)) ?_
    rintro y ⟨z, hz, he⟩
    exact ⟨_, hz, by rw [map_mul, he, inv_mul_cancel_right]⟩
  refine ⟨hopen, ?_⟩
  intro y
  have hsub : (φ.range : Set H) = range φ := rfl
  have ho : IsOpen (φ.range : Set H) := by rw [hsub, ← image_univ]; exact hopen _ isOpen_univ
  have hh := φ.range.isClosed_of_isOpen ho
  exact (hh.closure_eq ▸ (show y ∈ closure (φ.range : Set H) from hd y) : y ∈ (φ.range : Set H))

end Maps
end
end TopologyByExample.OpenProblems.Solutions.Projective

end _Consolidated_006

-- Source: Projective/Raikov.lean
section _Consolidated_007

/-!
# Two-sided group completion

The two-sided uniformity makes the upper completion into a topological
group. For the required universal property we include a proof that a
two-sided Cauchy filter on a Polish group converges. In a compatible
complete metric, Baire's theorem supplies a right translate of the
filter that is Cauchy for this metric. To see density, use the left
Cauchy condition to put a common point into all left translates of an
open set by a filter member, then use the right Cauchy condition to
confine the translates of a smaller open set to an arbitrarily small
metric ball.

This is part of the proof of Ding's theorem (TBE-OP-0117), following
the countable-group approach in Pestov and Uspenskij, *Projectively
universal countable metrizable groups*, arXiv:1409.4108v2, §§2–3,
with a direct proof of the completion and open mapping steps.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Filter Set Topology Function TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Projective
noncomputable section

variable {G H I : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The Raikov uniformity on a topological group. -/
public abbrev both (G : Type) [Group G] [t : TopologicalSpace G] [IsTopologicalGroup G] :
    UniformSpace G :=
  (IsTopologicalGroup.rightUniformSpace G ⊓ IsTopologicalGroup.leftUniformSpace G).replaceTopology
    (by rw [UniformSpace.toTopologicalSpace_inf]; exact (inf_idem t).symm)

/-- The right-hand half of the Cauchy condition. -/
@[expose] public def RightC (f : I → G) (l : Filter I) :=
  ∀ U ∈ 𝓝 (1 : G), ∃ s ∈ l, ∀ x ∈ s, ∀ y ∈ s, f x * (f y)⁻¹ ∈ U

omit [IsTopologicalGroup G] in
private theorem square_iff {f : I → G} {l : Filter I} :
    RightC f l ↔ Tendsto (fun p : I × I => f p.2 * (f p.1)⁻¹) (l ×ˢ l) (𝓝 1) := by
  rw [tendsto_def]
  constructor
  · intro h U hu
    obtain ⟨s, hs, hsub⟩ := h U hu
    exact mem_prod_iff.mpr ⟨s, hs, s, hs, fun p hp => hsub _ hp.2 _ hp.1⟩
  intro h U hu
  obtain ⟨a, ha, b, hb, hsub⟩ := mem_prod_iff.mp (h U hu)
  exact ⟨a ∩ b, inter_mem ha hb, fun x hx y hy => hsub (a := (y, x)) ⟨hy.1, hx.2⟩⟩

/-- The two-sided Cauchy condition for the image of a proper filter. -/
public theorem both_iff {f : I → G} {l : Filter I} [l.NeBot] :
    Cauchy (uniformSpace := both G) (map f l) ↔ RightC f l ∧ RightC (fun i => (f i)⁻¹) l := by
  let := both G
  rw [cauchy_map_iff']
  change map _ _ ≤ (comap (fun p : G × G => p.2 * p.1⁻¹) (𝓝 (1 : G))) ⊓
    (comap (fun p : G × G => p.1⁻¹ * p.2) (𝓝 (1 : G))) ↔ _
  simp only [le_inf_iff, ← map_le_iff_le_comap, map_map, Function.comp_def]
  rw [square_iff, square_iff]
  simp only [inv_inv]
  refine and_congr Iff.rfl ?_
  constructor <;> intro h <;> exact Tendsto.comp h tendsto_prod_swap

private theorem RightC.mul {f g : I → G} {l : Filter I} [l.NeBot]
    (hf : RightC f l) (hg : RightC g l) : RightC (fun i => f i * g i) l := by
  intro U hu
  obtain ⟨V, hv, hvU⟩ := exists_nhds_one_split hu
  obtain ⟨W, hw, hwV⟩ := exists_nhds_one_split hv
  obtain ⟨s, hs, hf'⟩ := hf W hw
  obtain ⟨i, hi⟩ := Filter.nonempty_of_mem hs
  have hconj : Tendsto (fun z => f i * z * (f i)⁻¹) (𝓝 (1 : G)) (𝓝 1) := by
    have ht : Continuous (fun z : G => f i * z * (f i)⁻¹) := by fun_prop
    simpa using (ht.tendsto (1 : G))
  obtain ⟨t, ht, hg'⟩ := hg _ (hconj hw)
  refine ⟨s ∩ t, inter_mem hs ht, ?_⟩
  intro x hx y hy
  have h := hvU _ (hwV _ (hf' _ hx.1 _ hi) _ (show f i * (g x * (g y)⁻¹) * (f i)⁻¹ ∈ W from
    hg' _ hx.2 _ hy.2)) _ (hwV _ (hf' _ hi _ hy.1) _ (mem_of_mem_nhds hw))
  convert h using 1
  group

private theorem both_mul {f g : I → G} {l : Filter I} [l.NeBot]
    (hf : Cauchy (uniformSpace := both G) (map f l))
    (hg : Cauchy (uniformSpace := both G) (map g l)) :
    Cauchy (uniformSpace := both G) (map (fun i => f i * g i) l) := by
  rw [both_iff] at hf hg ⊢
  exact ⟨hf.1.mul hg.1, by simpa only [mul_inv_rev] using hg.2.mul hf.2⟩

private theorem both_inv {f : I → G} {l : Filter I} [l.NeBot]
    (hf : Cauchy (uniformSpace := both G) (map f l)) :
    Cauchy (uniformSpace := both G) (map (fun i => (f i)⁻¹) l) := by
  rw [both_iff] at hf ⊢
  exact ⟨hf.2, by simpa using hf.1⟩

open UniformSpace (Completion)
section Completeness

private theorem raikov_polish [PolishSpace G] {f : I → G} {l : Filter I} [l.NeBot]
    (hr : RightC f l) (hl : RightC (fun i => (f i)⁻¹) l) :
    ∃ x : G, Tendsto f l (𝓝 x) := by
  let := upgradeIsCompletelyMetrizable G
  let A (ε : ℝ) := {x : G | ∃ s ∈ l, ∃ y : G, ∀ i ∈ s, dist (f i * x) y < ε}
  have hd (ε : ℝ) (hε : 0 < ε) : Dense (interior (A ε)) := by
    rw [dense_iff_inter_open]
    intro V hv hne
    obtain ⟨v, hv'⟩ := hne
    have hv₁ : {z : G | z * v ∈ V} ∈ 𝓝 (1 : G) :=
      (continuous_id.mul continuous_const).continuousAt.preimage_mem_nhds
        (hv.mem_nhds (by simpa))
    obtain ⟨s, hs, hs'⟩ := hl _ hv₁
    obtain ⟨j, hj⟩ := Filter.nonempty_of_mem hs
    let y := f j * v
    have h₀ : (fun p : G × G => p.1 * p.2) ⁻¹' Metric.ball y ε ∈ 𝓝 ((1 : G), y) :=
      continuous_mul.continuousAt.preimage_mem_nhds (by simpa using Metric.ball_mem_nhds y hε)
    rw [nhds_prod_eq] at h₀
    obtain ⟨U, hU, W, hW, hsw⟩ := mem_prod_iff.mp h₀
    obtain ⟨t, ht, ht'⟩ := hr _ hU
    obtain ⟨k, hk, hk'⟩ := Filter.nonempty_of_mem (inter_mem hs ht)
    refine ⟨(f k)⁻¹ * y, ?_, mem_interior_iff_mem_nhds.mpr ?_⟩
    · have hx := hs' k hk j hj
      simpa only [mem_ofPred_eq, inv_inv, mul_assoc, y] using hx
    have hw : (fun z => f k * z) ⁻¹' W ∈ 𝓝 ((f k)⁻¹ * y) :=
      (continuous_const.mul continuous_id).continuousAt.preimage_mem_nhds (by simpa)
    apply Filter.mem_of_superset hw
    intro z hz
    refine ⟨t, ht, y, ?_⟩
    intro i hi
    have hmem : (f i * (f k)⁻¹) * (f k * z) ∈ Metric.ball y ε :=
      hsw (a := (f i * (f k)⁻¹, f k*z)) ⟨ht' _ hi _ hk', hz⟩
    simpa [mul_assoc] using hmem
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat (fun n =>
    isOpen_interior (s := A (1 / ((n : ℝ)+1)))) (fun n => hd _ (by positivity))).nonempty
  have hc : Cauchy (l.map fun i => f i * x) := by
    rw [Metric.cauchy_iff]
    refine ⟨inferInstance, ?_⟩
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    obtain ⟨s, hs, y, hy⟩ := interior_subset (mem_iInter.mp hx n)
    refine ⟨Metric.ball y (ε/2), mem_map.mpr (Filter.mem_of_superset hs
      fun i hi => Metric.mem_ball.mpr ((hy i hi).trans hn)), ?_⟩
    intro u hu v hv
    exact (dist_triangle_right _ _ y).trans_lt ((add_lt_add hu hv).trans_eq (add_halves _))
  obtain ⟨z, hz⟩ := CompleteSpace.complete hc
  have hlim : Tendsto (fun i => f i*x) l (𝓝 z) := hz
  exact ⟨z*x⁻¹, by simpa using hlim.mul_const x⁻¹⟩

end Completeness

attribute [local instance] both

private theorem contMul :
    ∃ m : Completion G × Completion G → Completion G, Continuous m ∧
      ∀ x y : G, m (x, y) = ↑(x*y) := by
  let e : G → Completion G := (↑)
  have hd := (Completion.isDenseInducing_coe (α := G)).prodMap
    (Completion.isDenseInducing_coe (α := G))
  let f (p : G × G) := e (p.1 * p.2)
  refine ⟨hd.extend f, ?_, fun x y => hd.extend_eq ?_ (x, y)⟩
  · apply hd.continuous_extend_of_cauchy
    intro p
    let l := comap (Prod.map e e) (𝓝 p)
    have : l.NeBot := hd.comap_nhds_neBot p
    have ht : Tendsto (Prod.map e e) l (𝓝 p) := tendsto_comap
    have h := Completion.isUniformInducing_coe G
    rw [show f = e ∘ fun p : G × G => p.1 * p.2 from rfl,
      ← map_map, show e = _ from rfl, h.cauchy_map_iff]
    apply both_mul
    · rw [← h.cauchy_map_iff, map_map]
      exact (continuous_fst.continuousAt.tendsto.comp ht).cauchy_map
    rw [← h.cauchy_map_iff, map_map]
    exact (continuous_snd.continuousAt.tendsto.comp ht).cauchy_map
  exact (Completion.continuous_coe G).comp continuous_mul

private theorem contInv :
    ∃ inv : Completion G → Completion G, Continuous inv ∧
      ∀ x : G, inv x = ↑(x⁻¹) := by
  let e : G → Completion G := (↑)
  have hd := Completion.isDenseInducing_coe (α := G)
  let f (x : G) := e x⁻¹
  refine ⟨hd.extend f, ?_, fun x => hd.extend_eq ?_ x⟩
  · apply hd.continuous_extend_of_cauchy
    intro p
    let l := comap e (𝓝 p)
    have : l.NeBot := hd.comap_nhds_neBot p
    have ht : Tendsto e l (𝓝 p) := tendsto_comap
    have h := Completion.isUniformInducing_coe G
    have hc : Cauchy (l.map (id : G → G)) := by
      rw [map_id, ← h.cauchy_map_iff]
      exact ht.cauchy_map
    have hx := h.cauchy_map_iff.mpr (both_inv hc)
    rw [map_map] at hx
    exact hx
  exact (Completion.continuous_coe G).comp continuous_inv

private theorem group_structure :
    ∃ (_ : Group (Completion G)), IsTopologicalGroup (Completion G) ∧
      ∀ x y : G, (↑(x*y) : Completion G) = ↑x * ↑y := by
  obtain ⟨m, hm, h₁⟩ := contMul (G := G)
  obtain ⟨i, hi, h₂⟩ := contInv (G := G)
  let : Mul (Completion G) := ⟨fun x y => m (x, y)⟩
  let : Inv (Completion G) := ⟨i⟩
  let : One (Completion G) := ⟨↑(1 : G)⟩
  have hmul : ContinuousMul (Completion G) := ⟨hm⟩
  have hinv : ContinuousInv (Completion G) := ⟨hi⟩
  have h₃ (x y z : Completion G) : x*y*z = x*(y*z) := by
    refine Completion.induction_on₃ x y z (isClosed_eq (by fun_prop) (by fun_prop)) ?_
    intro a b c
    change m (m (a, b), c) = m (a, m (b, c))
    rw [h₁, h₁, h₁, h₁, mul_assoc]
  have h₄ (x : Completion G) : 1*x = x := by
    refine Completion.induction_on x (isClosed_eq (by fun_prop) continuous_id) ?_
    intro a
    change m (↑(1 : G), a) = ↑a
    rw [h₁, one_mul]
  have h₅ (x : Completion G) : x⁻¹*x = 1 := by
    refine Completion.induction_on x (isClosed_eq (by fun_prop) continuous_const) ?_
    intro a
    change m (i a, a) = ↑(1 : G)
    rw [h₂, h₁, inv_mul_cancel]
  let : Group (Completion G) := Group.ofLeftAxioms h₃ h₄ h₅
  exact ⟨inferInstance, ⟨⟩, fun x y => (h₁ x y).symm⟩

/-- Every countable group with a countable identity basis has a Polish group
completion in which homomorphisms into Polish groups extend continuously. -/
public theorem completion (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [Countable G] [(𝓝 (1 : G)).IsCountablyGenerated] :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (j : G →* K),
      IsTopologicalGroup K ∧ T2Space K ∧ PolishSpace K ∧ IsDenseInducing j ∧
      ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
        [T2Space H] [PolishSpace H] (φ : G →* H), Continuous φ →
        ∃ ψ : K →* H, Continuous ψ ∧ ∀ g, ψ (j g) = φ g := by
  classical
  have hu : (uniformity G).IsCountablyGenerated := by
    change ((comap (fun p : G × G => p.2 * p.1⁻¹) (𝓝 (1 : G))) ⊓
      (comap (fun p : G × G => p.1⁻¹ * p.2) (𝓝 (1 : G)))).IsCountablyGenerated
    infer_instance
  let := UniformSpace.pseudoMetricSpace G
  obtain ⟨grp, top, hg⟩ := group_structure (G := G)
  let j : G →* Completion G := MonoidHom.mk' (fun g => ↑g) hg
  have hd : IsDenseInducing j := Completion.isDenseInducing_coe
  refine ⟨Completion G, grp, inferInstance, j, top, inferInstance, inferInstance, hd, ?_⟩
  intro H _ _ _ _ _ φ hφ
  have hc : Continuous (hd.extend φ) := by
    apply hd.continuous_extend
    intro x
    let l := comap j (𝓝 x)
    have : l.NeBot := hd.comap_nhds_neBot x
    have hj : Tendsto j l (𝓝 x) := tendsto_comap
    have hh : Cauchy (l.map (id : G → G)) := by
      rw [map_id]
      exact (Completion.isUniformInducing_coe G).cauchy_map_iff.mp hj.cauchy_map
    obtain ⟨hr, hl⟩ := both_iff.mp hh
    apply raikov_polish
    · intro U hU
      obtain ⟨s, hs, h⟩ := hr (φ ⁻¹' U) (hφ.continuousAt.preimage_mem_nhds (by simpa))
      refine ⟨s, hs, fun a ha b hb => ?_⟩
      simpa using h a ha b hb
    intro U hU
    obtain ⟨s, hs, h⟩ := hl (φ ⁻¹' U) (hφ.continuousAt.preimage_mem_nhds (by simpa))
    refine ⟨s, hs, fun a ha b hb => ?_⟩
    simpa using h a ha b hb
  have hψ (x y : Completion G) : hd.extend φ (x*y) = hd.extend φ x * hd.extend φ y := by
    refine Completion.induction_on₂ x y (isClosed_eq (by fun_prop) (by fun_prop)) ?_
    intro a b
    change hd.extend φ (j a * j b) = hd.extend φ (j a) * hd.extend φ (j b)
    rw [← map_mul, hd.extend_eq hφ, hd.extend_eq hφ, hd.extend_eq hφ, map_mul]
  exact ⟨MonoidHom.mk' _ hψ, hc, hd.extend_eq hφ⟩

end
end TopologyByExample.OpenProblems.Solutions.Projective

end _Consolidated_007

-- Source: ProperFsigma/Kernel.lean
section _Consolidated_008

/-!
# A countable certificate for a proper Fσ set

In a Polish space, delete every open set on which a given set is Gδ. On the closed
remainder the set and its complement are both dense. Countable sequences with that
common closure certify that a given Fσ set cannot also be Gδ, by the Baire theorem.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace Filter Topology
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

variable {X : Type} [TopologicalSpace X] [PolishSpace X]

/-- A set that fails to be Gδ has a nonempty closed subspace on which both sides are dense. -/
theorem kernel {A : Set X} (hbad : ¬ IsGδ A) :
    ∃ P : Set X, P.Nonempty ∧ IsClosed P ∧ P ⊆ closure (P ∩ A) ∧ P ⊆ closure (P ∩ Aᶜ) := by
  classical
  let S := {V : Set X | IsOpen V ∧ IsGδ (A ∪ Vᶜ)}
  let U := ⋃₀ S
  let P := Uᶜ
  have hU : IsOpen U := isOpen_sUnion fun V hV ↦ hV.1
  have hG : IsGδ (A ∪ P) := by
    obtain ⟨T,hTc,hTS,hTU⟩ := isOpen_sUnion_countable S fun V hV ↦ hV.1
    have hEq : A ∪ P = ⋂ V ∈ T, (A ∪ Vᶜ) := by
      simp only [P,U,← hTU]
      ext x
      simp only [mem_union, mem_compl_iff, mem_sUnion, mem_iInter]
      grind
    exact hEq ▸ IsGδ.biInter hTc fun V hV ↦ (hTS hV).2
  have hn : P.Nonempty := by
    by_contra! he
    exact hbad (by simpa [he] using hG)
  refine ⟨P,hn,hU.isClosed_compl,?_,?_⟩
  · intro x hx
    apply mem_closure_iff.mpr
    intro V hV hxV
    by_contra! h
    have he : A ∪ Vᶜ = ((A ∪ P) ∩ U) ∪ Vᶜ := by
      ext z
      change (z ∈ A ∨ z ∉ V) ↔ ((z ∈ A ∨ z ∉ U) ∧ z ∈ U) ∨ z ∉ V
      have hh : ¬ (z ∈ V ∧ z ∈ P ∧ z ∈ A) := fun hz ↦ not_nonempty_iff_eq_empty.mpr h ⟨z,hz⟩
      dsimp only [P, mem_compl_iff] at hh
      grind
    exact hx (mem_sUnion.mpr ⟨V, ⟨hV, he ▸ (hG.inter hU.isGδ).union hV.isClosed_compl.isGδ⟩, hxV⟩)
  · intro x hx
    apply mem_closure_iff.mpr
    intro V hV hxV
    by_contra! h
    have he : A ∪ Vᶜ = (A ∪ P) ∪ Vᶜ := by
      ext z
      change (z ∈ A ∨ z ∉ V) ↔ (z ∈ A ∨ z ∈ P) ∨ z ∉ V
      have hh : ¬ (z ∈ V ∧ z ∈ P ∧ z ∉ A) := fun hz ↦ not_nonempty_iff_eq_empty.mpr h ⟨z,hz⟩
      grind
    exact hx (mem_sUnion.mpr ⟨V, ⟨hV, he ▸ hG.union hV.isClosed_compl.isGδ⟩, hxV⟩)

private theorem sequence_for {P Z : Set X} (hn : P.Nonempty) (hc : IsClosed P)
    (hd : P ⊆ closure (P ∩ Z)) : ∃ s : ℕ → X, range s ⊆ Z ∧ closure (range s) = P := by
  obtain ⟨T,hTc,hT,hC⟩ := exists_countable_dense_subset (P ∩ Z)
  have eqn : closure T = P := subset_antisymm
    (hc.closure_subset_iff.mpr (hT.trans inter_subset_left))
    (hd.trans (by simpa using closure_mono hC))
  have hne : T.Nonempty := by
    by_contra! h
    exact hn.ne_empty (by simpa [h] using eqn.symm)
  obtain ⟨s,hs⟩ := hTc.exists_eq_range hne
  exact ⟨s, hs ▸ hT.trans inter_subset_right, hs ▸ eqn⟩

/-- Two sequences on opposite sides of A with the same closed support. -/
def Cert (A : Set X) (p q : ℕ → X) : Prop :=
  range p ⊆ A ∧ range q ⊆ Aᶜ ∧ closure (range p) = closure (range q)

/-- Every non-Gδ set admits a pair of certifying sequences. -/
theorem exists_cert {A : Set X} (h : ¬ IsGδ A) : ∃ p q, Cert A p q := by
  obtain ⟨P, hn, hc, h1, h2⟩ := kernel h
  obtain ⟨p, hp, ep⟩ := sequence_for hn hc h1
  obtain ⟨q, hq, eq⟩ := sequence_for hn hc h2
  exact ⟨p, q, hp, hq, ep.trans eq.symm⟩

/-- A pair of certifying sequences prevents an Fσ set from being Gδ. -/
theorem Cert.not_gdelta {A : Set X} {p q : ℕ → X} (h : Cert A p q) (hF : IsGδ Aᶜ) :
    ¬ IsGδ A := by
  intro hG
  let P := closure (range p)
  have : PolishSpace P := isClosed_closure.polishSpace
  have : Nonempty P := ⟨p 0, subset_closure (mem_range_self _)⟩
  have dense_side (Z : Set X) (r : ℕ → X) (hs : range r ⊆ Z) (he : closure (range r) = P) :
      Dense (Subtype.val ⁻¹' Z : Set P) := by
    intro x
    apply closure_subtype.mpr
    refine closure_mono ?_ (he.symm ▸ x.property : x.val ∈ closure (range r))
    rintro z hz
    exact ⟨⟨z, he ▸ subset_closure hz⟩, hs hz, rfl⟩
  have r1 : (Subtype.val ⁻¹' A : Set P) ∈ residual P := mem_residual.mpr
    ⟨_, Subset.rfl, hG.preimage continuous_subtypeVal,
    dense_side A p h.1 rfl⟩
  have r2 : (Subtype.val ⁻¹' Aᶜ : Set P) ∈ residual P := mem_residual.mpr
    ⟨_, Subset.rfl, hF.preimage continuous_subtypeVal,
    dense_side Aᶜ q h.2.1 h.2.2.symm⟩
  obtain ⟨x,hx,hxc⟩ := (dense_of_mem_residual (inter_mem r1 r2)).nonempty
  exact hxc hx

end TopologyByExample.OpenProblems.Solutions.ProperFsigma

end
end _Consolidated_008

-- Source: RFactorizable/Semiregularization.lean
section _Consolidated_009

/-!
# The semiregularization of a space, and of a paratopological group

For a topological space `X`, the sets `interior (closure U)` with `U` open (the regular open sets)
form a base for a coarser topology on `X`, the *semiregularization* of `X`. We realise it on the
type synonym `Semireg X`.

The semiregularization is coarser than the original topology, it keeps second countability, and
every continuous map from `X` to a regular space stays continuous on `Semireg X`. The main
result is a theorem of Ravsky: if `X` is a group whose multiplication is jointly continuous
(a *paratopological group*), then multiplication on `Semireg X` is again jointly continuous, and
`Semireg X` is a regular space.

## Main definitions

* `Semireg X`: the type `X` with the semiregularization of its topology.
* `Semireg.toSemireg`, `Semireg.ofSemireg`: the identity maps between `X` and `Semireg X`.

## Main results

* `Semireg.isTopologicalBasis`: the regular open sets of `X` form a base of `Semireg X`.
* `Semireg.continuous_toSemireg`: the identity `X → Semireg X` is continuous.
* `Semireg.continuous_comp_ofSemireg`: a continuous map from `X` to a regular space is
  continuous on `Semireg X`.
* `Semireg.instContinuousMul`, `Semireg.instRegularSpace`: Ravsky's theorem.

## References

* O. V. Ravsky, *Paratopological groups II*, Mat. Stud. 17 (2002), 93–101.

The statement is quoted from Xie and Yan (arXiv:1905.09577, Theorem 1.5); Ravsky's paper was not
consulted, and the proof here was written directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample

/-- The semiregularization of a topological space `X`: the type `X` with the topology generated
by the regular open sets `interior (closure U)`, `U` open in `X`. -/
def Semireg (X : Type*) : Type _ := X

namespace Semireg

variable {X : Type*} [TopologicalSpace X]

/-- The identity map from `X` to its semiregularization. -/
def toSemireg : X → Semireg X := id

/-- The identity map from the semiregularization of `X` back to `X`. -/
def ofSemireg : Semireg X → X := id

/-- The regular open sets of `X` (the sets `interior (closure U)` with `U` open), as subsets of
`Semireg X`. -/
def regularOpens (X : Type*) [TopologicalSpace X] : Set (Set (Semireg X)) :=
  {s | ∃ U : Set X, IsOpen U ∧ s = ofSemireg ⁻¹' interior (closure U)}

/-- The semiregularization topology, generated by the regular open sets of `X`. -/
instance instTopologicalSpace : TopologicalSpace (Semireg X) :=
  generateFrom (regularOpens X)

omit [TopologicalSpace X] in
/-- `ofSemireg` undoes `toSemireg`. -/
@[simp] theorem ofSemireg_toSemireg (x : X) : ofSemireg (toSemireg x) = x := rfl

omit [TopologicalSpace X] in
/-- `toSemireg` undoes `ofSemireg`. -/
@[simp] theorem toSemireg_ofSemireg (x : Semireg X) : toSemireg (ofSemireg x) = x := rfl

/-- The interiors of the closures of two open sets meet in the interior of the closure of their
intersection. -/
theorem interior_closure_inter_subset {U V : Set X} (hU : IsOpen U) :
    interior (closure U) ∩ interior (closure V) ⊆ interior (closure (U ∩ V)) := by
  set W := interior (closure U) ∩ interior (closure V)
  have hW : IsOpen W := isOpen_interior.inter isOpen_interior
  refine interior_maximal ?_ hW
  have h1 : W ⊆ closure (W ∩ U) := by
    intro x hx
    exact hW.inter_closure ⟨hx, interior_subset hx.1⟩
  have h2 : W ∩ U ⊆ closure (U ∩ V) := by
    intro x hx
    have := (hW.inter hU).inter_closure ⟨hx, interior_subset hx.1.2⟩
    exact closure_mono (s := W ∩ U ∩ V) (t := U ∩ V) (fun y hy => ⟨hy.1.2, hy.2⟩) this
  exact h1.trans (closure_minimal h2 isClosed_closure)

/-- The regular open sets of `X` form a base of the semiregularization. -/
theorem isTopologicalBasis : IsTopologicalBasis (regularOpens X) where
  exists_subset_inter := by
    rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ x hx
    exact ⟨_, ⟨U ∩ V, hU.inter hV, rfl⟩, interior_closure_inter_subset hU hx,
      fun y hy => ⟨interior_mono (X := X) (closure_mono inter_subset_left) hy,
        interior_mono (X := X) (closure_mono inter_subset_right) hy⟩⟩
  sUnion_eq := sUnion_eq_univ_iff.2 fun x =>
    ⟨univ, ⟨univ, isOpen_univ, by simp⟩, trivial⟩
  eq_generateFrom := rfl

/-- The interior of the closure of an open set of `X` is open in `Semireg X`. -/
theorem isOpen_interior_closure {U : Set X} (hU : IsOpen U) :
    IsOpen (ofSemireg ⁻¹' interior (closure U)) :=
  isTopologicalBasis.isOpen ⟨U, hU, rfl⟩

/-- A set is a neighbourhood of `x` in `Semireg X` if and only if it contains the interior of the
closure of an open set of `X` whose interior of closure contains `x`. -/
theorem mem_nhds_iff {x : Semireg X} {s : Set (Semireg X)} :
    s ∈ 𝓝 x ↔ ∃ U : Set X, IsOpen U ∧ ofSemireg x ∈ interior (closure U) ∧
      ofSemireg ⁻¹' interior (closure U) ⊆ s := by
  rw [isTopologicalBasis.mem_nhds_iff]
  constructor
  · rintro ⟨_, ⟨U, hU, rfl⟩, hx, hs⟩
    exact ⟨U, hU, hx, hs⟩
  · rintro ⟨U, hU, hx, hs⟩
    exact ⟨_, ⟨U, hU, rfl⟩, hx, hs⟩

/-- The neighbourhoods of a point of `Semireg X` have a basis of interiors of closures of open
sets of `X`. -/
theorem nhds_hasBasis (x : Semireg X) :
    (𝓝 x).HasBasis (fun U : Set X => IsOpen U ∧ ofSemireg x ∈ interior (closure U))
      (fun U => ofSemireg ⁻¹' interior (closure U)) :=
  ⟨fun _ => mem_nhds_iff.trans <| by simp only [and_assoc]⟩

/-- An open set of `X` around `x` gives a neighbourhood of `x` in `Semireg X`. -/
theorem interior_closure_mem_nhds {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ofSemireg ⁻¹' interior (closure U) ∈ 𝓝 (toSemireg x) :=
  (isOpen_interior_closure hU).mem_nhds (hU.subset_interior_closure hx)

/-- The identity map from `X` to its semiregularization is continuous. -/
theorem continuous_toSemireg : Continuous (toSemireg : X → Semireg X) :=
  continuous_generateFrom_iff.2 fun _ ⟨_, _, hs⟩ => hs ▸ isOpen_interior

/-- For an open set `A` of `X`, its closure in `Semireg X` lies in its closure in `X`. -/
theorem closure_subset_closure {A : Set X} (hA : IsOpen A) :
    closure (ofSemireg ⁻¹' A) ⊆ ofSemireg ⁻¹' closure A := by
  intro x hx
  by_contra hxA
  have hO : IsOpen (closure A)ᶜ := isClosed_closure.isOpen_compl
  have hdisj : Disjoint (interior (closure (closure A)ᶜ)) A :=
    ((disjoint_compl_left.mono_right subset_closure :
      Disjoint (closure A)ᶜ A).closure_left hA).mono_left interior_subset
  rw [mem_closure_iff_nhds] at hx
  obtain ⟨y, hy1, hy2⟩ := hx _ (interior_closure_mem_nhds hO hxA)
  exact Set.disjoint_left.1 hdisj hy1 hy2

/-- A continuous map from `X` to a regular space is continuous on the semiregularization. -/
theorem continuous_comp_ofSemireg {Y : Type*} [TopologicalSpace Y] [RegularSpace Y] {f : X → Y}
    (hf : Continuous f) : Continuous (fun x : Semireg X => f (ofSemireg x)) := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  refine (closed_nhds_basis (f (ofSemireg x))).tendsto_right_iff.2 fun C ⟨hC, hCc⟩ => ?_
  have hU : IsOpen (f ⁻¹' interior C) := isOpen_interior.preimage hf
  have hxU : ofSemireg x ∈ f ⁻¹' interior C := mem_interior_iff_mem_nhds.2 hC
  filter_upwards [interior_closure_mem_nhds hU hxU] with y hy
  have : closure (f ⁻¹' interior C) ⊆ f ⁻¹' C :=
    closure_minimal (preimage_mono interior_subset) (hCc.preimage hf)
  exact this (interior_subset hy)

/-- The semiregularization of a second-countable space is second countable. -/
instance instSecondCountableTopology [SecondCountableTopology X] :
    SecondCountableTopology (Semireg X) := by
  have hB := isBasis_countableBasis X
  have hbasis : IsTopologicalBasis
      ((fun U : Set X => ofSemireg ⁻¹' interior (closure U)) '' countableBasis X) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩
      exact isOpen_interior_closure (hB.isOpen hU)
    · intro x u hxu hu
      obtain ⟨U, hU, hxU, hUu⟩ := mem_nhds_iff.1 (hu.mem_nhds hxu)
      obtain ⟨V, hV, hxV, hVU⟩ := 
        hB.exists_subset_of_mem_open (a := ofSemireg x) hxU isOpen_interior
      have hxV' : ofSemireg x ∈ interior (closure V) := (hB.isOpen hV).subset_interior_closure hxV
      refine ⟨_, ⟨V, hV, rfl⟩, hxV', ?_⟩
      refine subset_trans ?_ hUu
      exact interior_mono (X := X) ((closure_mono hVU).trans
        ((closure_mono interior_subset).trans closure_closure.subset))
  exact hbasis.secondCountableTopology ((countable_countableBasis X).image _)

section Group

variable [Group X]

/-- The group structure of `X`, carried over to `Semireg X`. -/
instance instGroup : Group (Semireg X) := inferInstanceAs (Group X)

omit [TopologicalSpace X] in
/-- `toSemireg` is multiplicative. -/
@[simp] theorem toSemireg_mul (x y : X) : toSemireg (x * y) = toSemireg x * toSemireg y := rfl

omit [TopologicalSpace X] in
/-- `ofSemireg` is multiplicative. -/
@[simp] theorem ofSemireg_mul (x y : Semireg X) : ofSemireg (x * y) = ofSemireg x * ofSemireg y :=
  rfl

omit [TopologicalSpace X] in
/-- `toSemireg` preserves the identity. -/
@[simp] theorem toSemireg_one : toSemireg (1 : X) = 1 := rfl

/-- The identity map `X → Semireg X` as a group isomorphism. -/
def toSemiregMulEquiv : X ≃* Semireg X where
  toFun := toSemireg
  invFun := ofSemireg
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl

variable [ContinuousMul X]

/-- **Ravsky's theorem**, first half: the semiregularization of a paratopological group is a
paratopological group. -/
instance instContinuousMul : ContinuousMul (Semireg X) := by
  refine ⟨continuous_iff_continuousAt.2 fun ⟨x, y⟩ => ?_⟩
  refine (nhds_hasBasis _).tendsto_right_iff.2 ?_
  rintro O ⟨hO, hxy⟩
  set x' : X := ofSemireg x
  set y' : X := ofSemireg y
  have hxy' : x' * y' ∈ interior (closure O) := hxy
  have hpre : (fun p : X × X => p.1 * p.2) ⁻¹' interior (closure O) ∈ 𝓝 (x', y') :=
    continuous_mul.continuousAt.preimage_mem_nhds (isOpen_interior.mem_nhds hxy')
  obtain ⟨u, v, hu, hxu, hv, hyv, huv⟩ := mem_nhds_prod_iff'.1 hpre
  filter_upwards [prod_mem_nhds (interior_closure_mem_nhds hu hxu)
    (interior_closure_mem_nhds hv hyv)] with p hp
  have hopen : IsOpen (interior (closure u) * interior (closure v)) :=
    isOpen_interior.mul_left
  have hsub : interior (closure u) * interior (closure v) ⊆ closure O := by
    rintro _ ⟨a, ha, b, hb, rfl⟩
    have := map_mem_closure₂ (f := fun a b : X => a * b) continuous_mul
      (interior_subset ha) (interior_subset hb) (u := closure O)
      fun a ha b hb => interior_subset (huv (mk_mem_prod ha hb))
    simpa using this
  exact interior_maximal hsub hopen (mul_mem_mul hp.1 hp.2)

/-- **Ravsky's theorem**, second half: the semiregularization of a paratopological group is a
regular space. -/
instance instRegularSpace : RegularSpace (Semireg X) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨O, hO, hxO, hOs⟩ := mem_nhds_iff.1 hs
  set x' : X := ofSemireg x
  have hpre : (fun p : X × X => x' * p.1 * p.2) ⁻¹' interior (closure O) ∈
      𝓝 ((1, 1) : X × X) := by
    refine (by fun_prop : Continuous fun p : X × X => x' * p.1 * p.2).continuousAt.preimage_mem_nhds
      ?_
    simpa using isOpen_interior.mem_nhds hxO
  obtain ⟨u, v, hu, h1u, hv, h1v, huv⟩ := mem_nhds_prod_iff'.1 hpre
  set V := u ∩ v
  have hV : IsOpen V := hu.inter hv
  have hxV : IsOpen ((x' * ·) '' V) := isOpenMap_mul_left x' V hV
  set A : Set X := interior (closure ((x' * ·) '' V))
  have hA : IsOpen (ofSemireg ⁻¹' A) := isOpen_interior_closure hxV
  have hxA : x' ∈ A := hxV.subset_interior_closure ⟨1, ⟨h1u, h1v⟩, mul_one x'⟩
  refine ⟨closure (ofSemireg ⁻¹' A), mem_of_superset (hA.mem_nhds hxA) subset_closure,
    isClosed_closure, fun z hz => hOs ?_⟩
  have hz' : ofSemireg z ∈ closure ((x' * ·) '' V) :=
    (closure_mono interior_subset).trans closure_closure.subset
      (closure_subset_closure isOpen_interior hz)
  have hsub : (ofSemireg z * ·) '' V ⊆ closure O := by
    rintro _ ⟨w, hw, rfl⟩
    have := map_mem_closure (continuous_mul_const w) hz'
      (t := closure O) (by
        rintro _ ⟨a, ha, rfl⟩
        exact interior_subset (huv (mk_mem_prod ha.1 hw.2)))
    simpa using this
  exact interior_maximal hsub (isOpenMap_mul_left _ V hV) ⟨1, ⟨h1u, h1v⟩, mul_one _⟩

end Group

end Semireg

end TopologyByExample

end
end _Consolidated_009

-- Source: RationalInterpolation.lean
section _Consolidated_010

/-!
# Rational-preserving interpolation on two irrational inputs

Trapezoidal functions with integral slopes and rational breakpoints approximate the indicator of
a singleton. Weighting them by successive rational approximations to the desired value gives a
uniformly convergent series. At every other point the sum is finite.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Filter Finset Topology

namespace TopologyByExample.OpenProblems.Solutions.RationalInterpolation

private noncomputable def bump (a : ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  max 0 (min 1 (2 - |(n : ℝ) * t - ⌊(n : ℝ) * a⌋|))

private theorem bounds (a : ℝ) (n : ℕ) (t : ℝ) :
    0 ≤ bump a n t ∧ bump a n t ≤ 1 := by
  exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

private theorem bump_self (a : ℝ) (n : ℕ) : bump a n a = 1 := by
  have hl := Int.floor_le ((n : ℝ) * a)
  have hu := Int.lt_floor_add_one ((n : ℝ) * a)
  simp only [bump, abs_of_nonneg (sub_nonneg.mpr hl)]
  rw [min_eq_left (by linarith), max_eq_right (by norm_num)]

private theorem bump_rat (a : ℝ) (n : ℕ) (q : ℚ) :
    ∃ r : ℚ, bump a n q = r := by
  refine ⟨max 0 (min 1 (2 - |(n : ℚ) * q - ⌊(n : ℝ) * a⌋|)), ?_⟩
  simp [bump]

private theorem eventually_off {a t : ℝ} (ht : t ≠ a) :
    ∃ N : ℕ, ∀ n ≥ N, bump a n t = 0 := by
  have hd : 0 < |t-a| := abs_pos.mpr (sub_ne_zero.mpr ht)
  obtain ⟨N, hN⟩ := exists_nat_gt (3 / |t-a|)
  refine ⟨N, fun n hn ↦ ?_⟩
  have hprod : 3 < (n : ℝ) * |t-a| :=
    (div_lt_iff₀ hd).mp (hN.trans_le (by exact_mod_cast hn))
  have htri := abs_sub_le ((n : ℝ) * t) (⌊(n : ℝ) * a⌋ : ℝ) ((n : ℝ) * a)
  rw [← mul_sub, abs_mul, abs_of_nonneg (Nat.cast_nonneg n)] at htri
  have hl := Int.floor_le ((n : ℝ) * a)
  have hu := Int.lt_floor_add_one ((n : ℝ) * a)
  rw [abs_of_nonpos (sub_nonpos.mpr hl)] at htri
  unfold bump
  apply max_eq_left
  exact (min_le_right _ _).trans (by linarith)

private theorem one_point {a : ℝ} (ha : Irrational a) (u : ℝ) :
    ∃ f : ℝ → ℝ, Continuous f ∧ (∀ q : ℚ, ∃ r : ℚ, f q = r) ∧ f a = u := by
  let w (n : ℕ) : ℝ := (1/2 : ℝ)^n
  have pos (n : ℕ) : 0 < w n := by dsimp [w]; positivity
  choose r low high using fun n ↦ exists_rat_btwn (sub_lt_self u (pos n))
  let c (n : ℕ) : ℚ := r (n+1) - r n
  have hw : Summable w := summable_geometric_of_norm_lt_one (by norm_num)
  have hbound (n : ℕ) : |(c n : ℝ)| ≤ w (n+1) + w n := by
    simp only [c,Rat.cast_sub,abs_le]
    constructor <;> linarith [low n, high n, low (n+1), high (n+1), pos n, pos (n+1)]
  have weight : Summable (fun n ↦ w (n+1) + w n) :=
    (hw.comp_injective (show Function.Injective (fun n : ℕ ↦ n+1) from Nat.succ_injective)).add hw
  let term (n : ℕ) (t : ℝ) := (c n : ℝ) * bump a n t
  have est (n : ℕ) (t : ℝ) : ‖term n t‖ ≤ w (n+1) + w n := by
    change ‖(c n : ℝ) * bump a n t‖ ≤ _
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (bounds a n t).1]
    exact (mul_le_of_le_one_right (abs_nonneg _) (bounds a n t).2).trans (hbound n)
  have cont (n : ℕ) : Continuous (term n) := by dsimp [term,bump]; fun_prop
  refine ⟨fun t ↦ (r 0 : ℝ) + ∑' n, term n t,
    continuous_const.add (continuous_tsum cont weight est),
    fun q ↦ ?_, ?_⟩
  · obtain ⟨N, hN⟩ := eventually_off (ha.ne_rat q).symm
    choose v hv using fun n ↦ bump_rat a n q
    refine ⟨r 0 + ∑ n ∈ range N, c n * v n, ?_⟩
    dsimp only
    rw [tsum_eq_sum (f := fun n ↦ term n (q : ℝ)) (s := range N) (fun n hn ↦ by
      simp [term,hN n (by simpa using hn)])]
    simp [term,hv]
  · have hr : Tendsto (fun n ↦ (r n : ℝ)) atTop (𝓝 u) := by
      apply tendsto_of_tendsto_of_tendsto_of_le_of_le
        (g := fun n ↦ u - w n) (h := fun _ : ℕ ↦ u)
      · simpa using tendsto_const_nhds.sub hw.tendsto_atTop_zero
      · exact tendsto_const_nhds
      · exact fun n ↦ (low n).le
      · exact fun n ↦ (high n).le
    have hpartial (N : ℕ) : ∑ n ∈ range N, term n a = (r N : ℝ) - (r 0 : ℝ) := by
      simpa [term,bump_self,c] using Finset.sum_range_sub (fun n ↦ (r n : ℝ)) N
    have hs := (weight.of_norm_bounded (fun n ↦ est n a)).hasSum.tendsto_sum_nat
    simp_rw [hpartial] at hs
    have eqn := tendsto_nhds_unique hs (hr.sub_const (r 0 : ℝ))
    linarith

/-- Interpolate two prescribed values at distinct irrational points, preserving rationality
on every rational input. -/
public theorem exists_pair {a b : ℝ} (ha : Irrational a) (hb : Irrational b) (hne : a ≠ b)
    (u v : ℝ) : ∃ f : ℝ → ℝ, Continuous f ∧ (∀ q : ℚ, ∃ r : ℚ, f (q : ℝ) = (r : ℝ)) ∧
      f a = u ∧ f b = v := by
  obtain ⟨f, hf, rf, hfa⟩ := one_point ha u
  obtain ⟨g, hg, rg, hgb⟩ := one_point hb v
  obtain ⟨n, hn⟩ := eventually_off hne.symm
  obtain ⟨m, hm⟩ := eventually_off hne
  refine ⟨fun t ↦ bump a n t * f t + bump b m t * g t, ?_, fun q ↦ ?_, ?_, ?_⟩
  · unfold bump
    fun_prop
  · obtain ⟨i, hi⟩ := bump_rat a n q
    obtain ⟨j, hj⟩ := bump_rat b m q
    obtain ⟨k, hk⟩ := rf q
    obtain ⟨l, hl⟩ := rg q
    exact ⟨i*k+j*l, by simp [hi,hj,hk,hl]⟩
  · simp [bump_self,hm m le_rfl,hfa]
  · simp [bump_self,hn n le_rfl,hgb]

end TopologyByExample.OpenProblems.Solutions.RationalInterpolation

end _Consolidated_010

-- Source: RealPowerBasis.lean
section _Consolidated_011

/-!
# A small basis of a power of the real line

Finite sets of coordinate constraints from a fixed countable basis suffice to describe
the product topology. This is the same cylinder count used for the circle in
`TbeOp2831.ProductWeight`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Cardinal Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.RealPowerBasis

/-- An infinite power of the real line has a basis of size at most its index set. -/
theorem realPowerBasis (I : Type) [Infinite I] :
    ∃ B : Set (Set (I → ℝ)), IsTopologicalBasis B ∧ #B ≤ #I := by
  classical
  let C := countableBasis ℝ
  let box (s : Finset (I × C)) : Set (I → ℝ) := {x | ∀ p ∈ s, x p.1 ∈ p.2.val}
  refine ⟨range box, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨s, rfl⟩
    have heq : box s = ⋂ p ∈ s, (fun x : I → ℝ ↦ x p.1) ⁻¹' p.2.val := by ext; simp [box]
    rw [heq]
    exact isOpen_biInter_finset fun p _ ↦
      (isOpen_of_mem_countableBasis p.2.property).preimage (continuous_apply p.1)
  · intro x U hx hU
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxV, hVU⟩ :=
      (isTopologicalBasis_pi fun _ : I ↦ isBasis_countableBasis ℝ).exists_subset_of_mem_open hx hU
    let c (i : {i // i ∈ F}) : I × C := (i, ⟨V i, hV i i.property⟩)
    let s := F.attach.image c
    refine ⟨box s, mem_range_self _, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
      exact hxV i i.property
    · intro y hy
      apply hVU
      intro i hi
      exact hy (c ⟨i, hi⟩) (Finset.mem_image.mpr ⟨_, F.mem_attach _, rfl⟩)
  · have hc : #C ≤ ℵ₀ := mk_le_aleph0_iff.2 (countable_countableBasis ℝ).to_subtype
    have : Nonempty C := by
      obtain ⟨U, hU, _⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
        (mem_univ (0 : ℝ)) isOpen_univ
      exact ⟨⟨_, hU⟩⟩
    rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id]
    exact (mul_le_max_of_aleph0_le_left (aleph0_le_mk I)).trans
      (max_le le_rfl (hc.trans (aleph0_le_mk I)))

end TopologyByExample.OpenProblems.Solutions.RealPowerBasis

end
end _Consolidated_011

-- Source: RealPowerStrongLocalHomogeneity.lean
section _Consolidated_012

/-!
# Real powers are strongly locally homogeneous

For every index type `ι`, the product `ι → ℝ` is strongly locally homogeneous.

Given a point `x` and an open set `W ∋ x`, choose a finite set `F` of coordinates and `r > 0`
such that the open cylinder `U` of points whose `F`-coordinates are within `r` of those of `x`
(in the sup norm) lies in `W`. For a vector `v` whose `F`-part has sup norm less than `r`, the
map `z ↦ z + ψ(z|_F) • v`, with `ψ` the tent function of radius `r` about `x|_F`, is a
homeomorphism: on the `F`-coordinates it is a Lipschitz perturbation of the identity with
constant less than `1`, hence a homeomorphism of `F → ℝ`, and the remaining coordinates are
recovered explicitly. It fixes every point outside `U` and sends `x` to `x + v`. Composing the
inverse of the map for `v = a - x` with the map for `v = b - x` sends `a` to `b`. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.RealPowerStrongLocalHomogeneity

open TopologyByExample

section Normed

variable {E : Type*} [NormedAddCommGroup E]

/-- The tent function `u ↦ max 0 (1 - ‖u - c‖ / r)`. -/
def tent (c : E) (r : ℝ) (u : E) : ℝ := max 0 (1 - ‖u - c‖ / r)

lemma continuous_tent (c : E) (r : ℝ) : Continuous (tent c r) := by
  unfold tent; fun_prop

lemma tent_self (c : E) (r : ℝ) : tent c r c = 1 := by simp [tent]

lemma tent_eq_zero (c : E) {r : ℝ} (hr : 0 < r) {u : E} (hu : r ≤ ‖u - c‖) :
    tent c r u = 0 :=
  max_eq_left (by linarith [(one_le_div hr).2 hu])

lemma abs_tent_sub_le (c : E) {r : ℝ} (hr : 0 < r) (u u' : E) :
    |tent c r u - tent c r u'| ≤ ‖u - u'‖ / r := by
  unfold tent
  rw [max_comm 0, max_comm 0]
  refine (abs_max_sub_max_le_abs _ _ (0 : ℝ)).trans ?_
  rw [show (1 - ‖u - c‖ / r) - (1 - ‖u' - c‖ / r) = (‖u' - c‖ - ‖u - c‖) / r by ring,
    abs_div, abs_of_pos hr]
  refine div_le_div_of_nonneg_right ?_ hr.le
  simpa [norm_sub_rev u u'] using abs_norm_sub_norm_le (u' - c) (u - c)

variable [NormedSpace ℝ E] [CompleteSpace E]

/-- The homeomorphism `u ↦ u + tent c r u • w` of a complete normed space, for `‖w‖ < r`. -/
def tentHomeomorph (c : E) {r : ℝ} (hr : 0 < r) (w : E) (hw : ‖w‖ < r) : E ≃ₜ E :=
  ApproximatesLinearOn.toHomeomorph (fun u ↦ u + tent c r u • w)
    (f' := ContinuousLinearEquiv.refl ℝ E) (c := (‖w‖ / r).toNNReal)
    (fun u _ u' _ ↦ by
      have : u + tent c r u • w - (u' + tent c r u' • w) -
          (ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E) (u - u') =
          (tent c r u - tent c r u') • w := by simp [sub_smul]; abel
      rw [this, norm_smul, Real.norm_eq_abs, Real.coe_toNNReal _ (by positivity)]
      calc |tent c r u - tent c r u'| * ‖w‖ ≤ ‖u - u'‖ / r * ‖w‖ := by
            gcongr; exact abs_tent_sub_le c hr u u'
        _ = ‖w‖ / r * ‖u - u'‖ := by ring)
    (by
      rcases subsingleton_or_nontrivial E with h | h
      · exact Or.inl h
      · refine Or.inr ?_
        have h1 : ‖((ContinuousLinearEquiv.refl ℝ E).symm : E →L[ℝ] E)‖₊ = 1 := by
          simp
        rw [h1, inv_one, Real.toNNReal_lt_one]
        exact (div_lt_one hr).2 hw)

lemma tentHomeomorph_apply (c : E) {r : ℝ} (hr : 0 < r) (w : E) (hw : ‖w‖ < r) (u : E) :
    tentHomeomorph c hr w hw u = u + tent c r u • w := rfl

end Normed

variable {ι : Type*}

/-- Restriction of a point of `ι → ℝ` to a finite set of coordinates. -/
def res (F : Finset ι) (z : ι → ℝ) : F → ℝ := fun k ↦ z k

lemma continuous_res (F : Finset ι) : Continuous (res F) :=
  continuous_pi fun k ↦ continuous_apply (k : ι)

/-- The homeomorphism `z ↦ z + tent c r (z|_F) • v` of `ι → ℝ`, for `‖v|_F‖ < r`. -/
def cylHomeomorph (F : Finset ι) (c : F → ℝ) {r : ℝ} (hr : 0 < r) (v : ι → ℝ)
    (hv : ‖res F v‖ < r) : (ι → ℝ) ≃ₜ (ι → ℝ) where
  toFun z := z + tent c r (res F z) • v
  invFun y := y - tent c r ((tentHomeomorph c hr (res F v) hv).symm (res F y)) • v
  left_inv z := by
    have : res F (z + tent c r (res F z) • v) = tentHomeomorph c hr (res F v) hv (res F z) := rfl
    simp only [this, Homeomorph.symm_apply_apply, add_sub_cancel_right]
  right_inv y := by
    set g := tentHomeomorph c hr (res F v) hv
    have h := g.apply_symm_apply (res F y)
    rw [tentHomeomorph_apply] at h
    have : res F (y - tent c r (g.symm (res F y)) • v) = g.symm (res F y) := by
      change res F y - tent c r (g.symm (res F y)) • res F v = _
      exact sub_eq_of_eq_add h.symm
    simp only [this, sub_add_cancel]
  continuous_toFun :=
    continuous_id.add (((continuous_tent _ _).comp (continuous_res F)).smul continuous_const)
  continuous_invFun := continuous_id.sub (((continuous_tent _ _).comp
    ((tentHomeomorph c hr (res F v) hv).symm.continuous.comp (continuous_res F))).smul
      continuous_const)

lemma cylHomeomorph_apply (F : Finset ι) (c : F → ℝ) {r : ℝ} (hr : 0 < r) (v : ι → ℝ)
    (hv : ‖res F v‖ < r) (z : ι → ℝ) :
    cylHomeomorph F c hr v hv z = z + tent c r (res F z) • v := rfl

/-- Every real power `ι → ℝ` is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneousSpace_pi_real (ι : Type*) :
    StronglyLocallyHomogeneousSpace (ι → ℝ) := by
  refine ⟨fun x W hW hxW ↦ ?_⟩
  obtain ⟨I, u, hu, hIW⟩ := isOpen_pi_iff.mp hW x hxW
  have hV : IsOpen (Set.univ.pi fun k : I ↦ u k) :=
    isOpen_set_pi Set.finite_univ fun k _ ↦ (hu k k.property).1
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hV (res I x) fun k _ ↦ (hu k k.property).2
  have hmem : ∀ a ∈ res I ⁻¹' Metric.ball (res I x) r, ‖res I (a - x)‖ < r := fun a ha ↦ by
    rw [Set.mem_preimage, Metric.mem_ball, dist_eq_norm] at ha; exact ha
  have hfix : ∀ v hv, ∀ z ∉ res I ⁻¹' Metric.ball (res I x) r,
      cylHomeomorph I (res I x) hr v hv z = z := fun v hv z hz ↦ by
    rw [cylHomeomorph_apply, tent_eq_zero _ hr (by simpa [dist_eq_norm] using hz), zero_smul,
      add_zero]
  have hx : ∀ v hv, cylHomeomorph I (res I x) hr v hv x = x + v := fun v hv ↦ by
    rw [cylHomeomorph_apply, tent_self, one_smul]
  refine ⟨res I ⁻¹' Metric.ball (res I x) r, Metric.isOpen_ball.preimage (continuous_res I),
    Metric.mem_ball_self hr, fun z hz ↦ hIW fun k hk ↦ hball hz ⟨k, hk⟩ trivial,
    fun a ha b hb ↦ ?_⟩
  refine ⟨(cylHomeomorph I (res I x) hr _ (hmem a ha)).symm.trans
    (cylHomeomorph I (res I x) hr _ (hmem b hb)), ?_, fun z hz ↦ ?_⟩
  · rw [Homeomorph.trans_apply, (Homeomorph.symm_apply_eq _).2 (by rw [hx]; abel), hx]; abel
  · rw [Homeomorph.trans_apply, (Homeomorph.symm_apply_eq _).2 (hfix _ _ z hz).symm, hfix _ _ z hz]

end TopologyByExample.OpenProblems.Solutions.RealPowerStrongLocalHomogeneity

end
end
end _Consolidated_012

-- Source: SakaiOrdinal.lean
section _Consolidated_013

/-!
# Realcompactness of Sakai's ordinal example

Sakai, *A monotonically retractable realcompact space which is not Lindelöf* (2018),
Proposition 2.2 constructs a variable-height subspace of the product of a second-countable
space with the first uncountable ordinal. We take the real line as the first factor.

To prove realcompactness, view the example inside the product with the compact ordinal
interval. The points outside the example are excluded by real zero sets. Adjoining the
reciprocals of the defining functions embeds the example as a closed subspace of a
realcompact product.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample
namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

/-- An arbitrary intersection of cozero sets in a realcompact space is realcompact. -/
theorem realcompact_iInter_cozero {X ι : Type*} [TopologicalSpace X] [RealcompactSpace X]
    (f : ι → X → ℝ) (hf : ∀ i, Continuous (f i)) :
    RealcompactSpace {x : X | ∀ i, f i x ≠ 0} := by
  let S := {x : X | ∀ i, f i x ≠ 0}
  let g (x : S) (i : ι) := (f i x.val)⁻¹
  let e (x : S) : X × (ι → ℝ) := (x.val, g x)
  have hg : Continuous g := continuous_pi fun i => ((hf i).comp continuous_subtypeVal).inv₀
    (fun x => x.property i)
  have he : IsEmbedding e :=
    .of_comp (continuous_subtypeVal.prodMk hg) continuous_fst IsEmbedding.subtypeVal
  apply RealcompactSpace.of_closedEmbedding (f := e)
  refine ⟨he, ?_⟩
  have h : range e = ⋂ i, {p : X × (ι → ℝ) | f i p.1 * p.2 i = 1} := by
    ext p
    simp only [mem_range, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨x, rfl⟩ i
      exact mul_inv_cancel₀ (x.property i)
    · intro hp
      have hn (i : ι) : f i p.1 ≠ 0 := fun h => by simpa [h] using hp i
      refine ⟨⟨p.1, hn⟩, Prod.ext rfl (funext fun i => ?_)⟩
      exact inv_eq_of_mul_eq_one_right (hp i)
  rw [h]
  exact isClosed_iInter fun i => isClosed_eq (((hf i).comp continuous_fst).mul
    ((continuous_apply i).comp continuous_snd)) continuous_const


/-- Sakai's variable-height subspace, with heights on the real line. -/
abbrev X (φ : ℝ → OmegaOne) := {p : ℝ × OmegaOne // p.2 ≤ φ p.1}

private abbrev M := ℝ × OnePoint OmegaOne

private def incl {φ : ℝ → OmegaOne} (x : X φ) : M :=
  (x.val.1, (x.val.2 : OnePoint OmegaOne))

private noncomputable def below (α : OmegaOne) : Set (OnePoint OmegaOne) :=
  (↑) '' Iic α

private theorem below_clopen (α : OmegaOne) : IsClopen (below α) :=
  ⟨((OmegaOne.isCompact_Iic α).image OnePoint.continuous_coe).isClosed,
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic α)⟩

private noncomputable def test (φ : ℝ → OmegaOne) (a : ℝ) (p : M) : ℝ := by
  classical
  exact if p.2 ∈ below (φ a) then 1 else p.1 - a

private theorem test_continuous (φ : ℝ → OmegaOne) (a : ℝ) : Continuous (test φ a) := by
  classical
  apply Continuous.if _ continuous_const (continuous_fst.sub continuous_const)
  have h : IsClopen {p : M | p.2 ∈ below (φ a)} := (below_clopen _).preimage continuous_snd
  simp [isClopen_iff_frontier_eq_empty.mp h]

/-- Sakai's domain is realcompact for any height function. -/
theorem realcompact (φ : ℝ → OmegaOne) : RealcompactSpace (X φ) := by
  classical
  have he : IsEmbedding (incl (φ := φ)) :=
    (IsEmbedding.id.prodMap OnePoint.isOpenEmbedding_coe.isEmbedding).comp IsEmbedding.subtypeVal
  have hr : range (incl (φ := φ)) = {p : M | ∀ i, test φ i p ≠ 0} := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩ a
      by_cases ha : x.val.1 = a
      · have hm : (incl x).2 ∈ below (φ a) := ⟨x.val.2, ha ▸ x.property, rfl⟩
        simp [test, hm]
      · rw [test]
        split_ifs
        · exact one_ne_zero
        · exact sub_ne_zero.mpr ha
    · intro hp
      have hm : p.2 ∈ below (φ p.1) := by
        by_contra hn
        exact hp p.1 (by simp [test, hn])
      obtain ⟨α, hα, heq⟩ := hm
      exact ⟨⟨(p.1, α), hα⟩, Prod.ext rfl heq⟩
  have : RealcompactSpace (range (incl (φ := φ))) := by
    rw [hr]
    exact realcompact_iInter_cozero (test φ) (test_continuous φ)
  exact (Homeomorph.realcompactSpace_iff he.toHomeomorph).2 this

/-- A surjective height function forces the ordinal projection to be onto. -/
theorem not_lindelof (φ : ℝ → OmegaOne) (hφ : Surjective φ) : ¬ LindelofSpace (X φ) := by
  intro h
  let p (x : X φ) := x.val.2
  apply OmegaOne.not_lindelofSpace
  apply LindelofSpace.of_continuous_surjective (f := p) (continuous_snd.comp continuous_subtypeVal)
  intro α
  obtain ⟨a, rfl⟩ := hφ α
  exact ⟨⟨(a, φ a), le_rfl⟩, rfl⟩

/-- No CH assumption is needed to choose the height function. -/
theorem exists_height : ∃ φ : ℝ → OmegaOne, Surjective φ := by
  have h : Cardinal.mk OmegaOne ≤ Cardinal.mk ℝ := by
    change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.mk_real]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.mp h
  exact ⟨invFun e, invFun_surjective e.injective⟩

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

end
end _Consolidated_013

-- Source: SakaiStages.lean
section _Consolidated_014

/-!
# Countable approximation at successive stages

A map into a second-countable space has a countable subset of its domain with dense image
in its image. In a compact space, a sequence of increasingly fine, jointly separating maps
to Hausdorff spaces detects closure.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SakaiStages

open Set TopologicalSpace

/-- Select countably many elements of a prescribed set whose images are dense in its image. -/
theorem countable_image_approx {S Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z]
    (f : S → Z) (A : Set S) :
    ∃ E : Set S, E.Countable ∧ E ⊆ A ∧ f '' A ⊆ closure (f '' E) := by
  classical
  obtain ⟨T, hct, hsub, hT⟩ := exists_countable_dense_subset (f '' A)
  have : Countable T := hct.to_subtype
  choose g hg hfg using fun y : T => hsub y.property
  refine ⟨range g, countable_range _, ?_, hT.trans (closure_mono ?_)⟩
  · rintro _ ⟨y, rfl⟩
    exact hg y
  · exact fun y hy => ⟨g ⟨y, hy⟩, mem_range_self _, hfg _⟩

/-- In a compact space, a descending sequence of fibers of continuous maps to Hausdorff
spaces detects closure when the maps jointly separate points. -/
theorem mem_closure_of_stages {P : Type*} [TopologicalSpace P] [CompactSpace P]
    {Z : ℕ → Type*} [∀ n, TopologicalSpace (Z n)] [∀ n, T2Space (Z n)]
    (q : ∀ n, P → Z n) (hq : ∀ n, Continuous (q n))
    (href : ∀ n x y, q (n + 1) x = q (n + 1) y → q n x = q n y)
    (hsep : ∀ x y, (∀ n, q n x = q n y) → x = y)
    {D : Set P} {t : P} (ht : ∀ n, q n t ∈ closure (q n '' D)) : t ∈ closure D := by
  let F (n : ℕ) := closure D ∩ (q n ⁻¹' {q n t})
  have hclosed (n : ℕ) : IsClosed (F n) :=
    isClosed_closure.inter (isClosed_singleton.preimage (hq n))
  have hne (n : ℕ) : (F n).Nonempty := by
    have him : IsClosed (q n '' closure D) := (isClosed_closure.isCompact.image (hq n)).isClosed
    obtain ⟨y, hy, he⟩ := closure_minimal (image_mono subset_closure) him (ht n)
    exact ⟨y, hy, he⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed F
    (fun n x hx => ⟨hx.1, href n x t hx.2⟩) hne (hclosed 0).isCompact hclosed
  have hy' := mem_iInter.mp hy
  exact hsep y t (fun n => (hy' n).2) ▸ (hy' 0).1

end TopologyByExample.OpenProblems.Solutions.SakaiStages

end
end _Consolidated_014

-- Source: ScottBool/Interval.lean
section _Consolidated_015

/-!
# Relative algebras of a complete Boolean algebra

For an element `a` of a complete Boolean algebra `α`, the interval `Set.Iic a` is again a
complete Boolean algebra, with top `a` and relative complement `x ↦ a ⊓ xᶜ`
(`instCompleteBooleanAlgebraIic`). The map `x ↦ (x ⊓ a, x ⊓ aᶜ)` is an order isomorphism of `α`
onto `Set.Iic a × Set.Iic aᶜ` (`iicProdIicCompl`). Both facts are standard.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

variable {α : Type*} [CompleteBooleanAlgebra α]

/-- The interval below an element of a complete Boolean algebra is a complete Boolean algebra. -/
instance instCompleteBooleanAlgebraIic (a : α) : CompleteBooleanAlgebra (Iic a) where
  __ := (inferInstance : CompleteLattice (Iic a))
  __ := (inferInstance : DistribLattice (Iic a))
  compl x := ⟨a ⊓ (x : α)ᶜ, inf_le_left⟩
  inf_compl_le_bot x := by
    change (x : α) ⊓ (a ⊓ (x : α)ᶜ) ≤ ⊥
    rw [inf_left_comm, inf_compl_self, inf_bot_eq]
  top_le_sup_compl x := by
    change a ≤ (x : α) ⊔ a ⊓ (x : α)ᶜ
    rw [sup_inf_left, sup_compl_eq_top, inf_top_eq]
    exact le_sup_right

@[simp] theorem Iic.coe_compl {a : α} (x : Iic a) : ((xᶜ : Iic a) : α) = a ⊓ (x : α)ᶜ := rfl

/-- The Boolean decomposition `x ↦ (x ⊓ a, x ⊓ aᶜ)` of `α` along an element `a`. -/
def iicProdIicCompl (a : α) : α ≃o Iic a × Iic aᶜ where
  toFun x := (⟨x ⊓ a, inf_le_right⟩, ⟨x ⊓ aᶜ, inf_le_right⟩)
  invFun p := (p.1 : α) ⊔ (p.2 : α)
  left_inv x := by
    change x ⊓ a ⊔ x ⊓ aᶜ = x
    rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
  right_inv p := by
    obtain ⟨⟨u, hu⟩, ⟨v, hv⟩⟩ := p
    have hu' : u ⊓ aᶜ = ⊥ := le_bot_iff.1 ((inf_le_inf_right aᶜ hu).trans (inf_compl_self a).le)
    have hv' : v ⊓ a = ⊥ := le_bot_iff.1 ((inf_le_inf_right a hv).trans (compl_inf_self a).le)
    ext
    · change (u ⊔ v) ⊓ a = u
      rw [inf_sup_right, inf_eq_left.2 hu, hv', sup_bot_eq]
    · change (u ⊔ v) ⊓ aᶜ = v
      rw [inf_sup_right, inf_eq_left.2 hv, hu', bot_sup_eq]
  map_rel_iff' {x y} := by
    constructor
    · rintro ⟨h1, h2⟩
      have h1' : x ⊓ a ≤ y ⊓ a := h1
      have h2' : x ⊓ aᶜ ≤ y ⊓ aᶜ := h2
      calc x = x ⊓ a ⊔ x ⊓ aᶜ := by rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
        _ ≤ y ⊓ a ⊔ y ⊓ aᶜ := sup_le_sup h1' h2'
        _ = y := by rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
    · intro h
      exact ⟨inf_le_inf_right a h, inf_le_inf_right aᶜ h⟩

end TopologyByExample.OpenProblems.Solutions.ScottBool

end
end _Consolidated_015

-- Source: SelectionAdditivity/Covers.lean
section _Consolidated_016

/-!
# Moving open `γ`- and `ω`-covers along maps

This file collects the cover-level facts used to transfer the selection properties
`S_fin(Γ, Ω)` and `S₁(Γ, Ω)` between a space and its subspaces.

For a closed embedding `f : C → Z`, an open set `V` of `C` extends to the open set
`closedExtend f V = f '' V ∪ (range f)ᶜ` of `Z`; this extension is injective, recovers `V` as
its preimage, and carries open `γ`-covers of `C` to open `γ`-covers of `Z`.

In the other direction, the preimages of the members of an open `ω`-cover of `Z` under a
continuous map `f : C → Z` form an open `ω`-cover of `C`, as long as no member contains the
whole range of `f`; and the same holds for open `γ`-covers.

## Main results

* `TopologyByExample.SelectionPrinciples.mem_omegaCovers_of_finite_subset`: an open family that
  omits the whole space and contains a superset of every finite set is an open `ω`-cover.
* `TopologyByExample.SelectionPrinciples.image_closedExtend_mem_gammaCovers`: extension along a
  closed embedding preserves open `γ`-covers.
* `TopologyByExample.SelectionPrinciples.image_preimage_mem_omegaCovers` and
  `TopologyByExample.SelectionPrinciples.image_preimage_mem_gammaCovers`: continuous preimages of
  open `ω`- and `γ`-covers.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.SelectionPrinciples

variable {C Z : Type*}

/-! ### Extension along a closed embedding -/

/-- The extension of a set `V ⊆ C` along `f : C → Z`: the image of `V` together with everything
outside the range of `f`. For a closed embedding this is the largest open set of `Z` whose
preimage is `V`, when `V` is open. -/
def closedExtend (f : C → Z) (V : Set C) : Set Z :=
  f '' V ∪ (range f)ᶜ

/-- The preimage of an extension along an injective map is the original set. -/
theorem preimage_closedExtend {f : C → Z} (hf : Injective f) (V : Set C) :
    f ⁻¹' closedExtend f V = V := by
  ext c
  simp [closedExtend, hf.mem_set_image]

/-- Extension along an injective map is injective. -/
theorem closedExtend_injective {f : C → Z} (hf : Injective f) : Injective (closedExtend f) :=
  fun V W h => by rw [← preimage_closedExtend hf V, h, preimage_closedExtend hf W]

/-- An extension along an injective map is the whole space only when the set is. -/
theorem closedExtend_eq_univ_iff {f : C → Z} (hf : Injective f) {V : Set C} :
    closedExtend f V = univ ↔ V = univ := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · rw [← preimage_closedExtend hf V, h, preimage_univ]
  · subst h
    simp [closedExtend]

variable [TopologicalSpace C] [TopologicalSpace Z]

/-- Extension along a closed embedding preserves openness. -/
theorem isOpen_closedExtend {f : C → Z} (hf : IsClosedEmbedding f) {V : Set C}
    (hV : IsOpen V) : IsOpen (closedExtend f V) := by
  obtain ⟨W, hW, rfl⟩ := hf.isInducing.isOpen_iff.mp hV
  have : closedExtend f (f ⁻¹' W) = W ∪ (range f)ᶜ := by
    ext z
    by_cases hz : z ∈ range f
    · obtain ⟨c, rfl⟩ := hz
      simp [closedExtend, hf.injective.mem_set_image]
    · have : z ∉ f '' (f ⁻¹' W) := fun h => hz (image_subset_range _ _ h)
      simp [closedExtend, hz, this]
  rw [this]
  exact hW.union hf.isClosed_range.isOpen_compl

/-- Extension along a closed embedding carries open `γ`-covers to open `γ`-covers. -/
theorem image_closedExtend_mem_gammaCovers {f : C → Z} (hf : IsClosedEmbedding f)
    {𝒰 : Set (Set C)} (h𝒰 : 𝒰 ∈ gammaCovers C) : closedExtend f '' 𝒰 ∈ gammaCovers Z := by
  obtain ⟨hopen, hgam⟩ := h𝒰
  have hcov : IsCover (closedExtend f '' 𝒰) :=
    { nonempty := hopen.nonempty.image _
      covers := fun z => by
        by_cases hz : z ∈ range f
        · obtain ⟨c, rfl⟩ := hz
          obtain ⟨V, hV, hcV⟩ := hopen.covers c
          exact ⟨_, mem_image_of_mem _ hV, Or.inl (mem_image_of_mem f hcV)⟩
        · obtain ⟨V, hV⟩ := hopen.nonempty
          exact ⟨_, mem_image_of_mem _ hV, Or.inr hz⟩
      not_univ := by
        rintro ⟨V, hV, hVu⟩
        exact hopen.not_univ ((closedExtend_eq_univ_iff hf.injective).1 hVu ▸ hV) }
  refine ⟨⟨hcov, ?_⟩, ⟨hcov, ?_, fun z => ?_⟩⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact isOpen_closedExtend hf (hopen.isOpen V hV)
  · exact hgam.infinite.image (closedExtend_injective hf.injective).injOn
  · by_cases hz : z ∈ range f
    · obtain ⟨c, rfl⟩ := hz
      refine ((hgam.finite_missing c).image (closedExtend f)).subset ?_
      rintro _ ⟨⟨V, hV, rfl⟩, hzV⟩
      exact ⟨V, ⟨hV, fun hc => hzV (Or.inl (mem_image_of_mem f hc))⟩, rfl⟩
    · refine finite_empty.subset ?_
      rintro _ ⟨⟨V, -, rfl⟩, hzV⟩
      exact hzV (Or.inr hz)

/-! ### Continuous preimages -/

/-- An open family that omits the whole space and contains a superset of every finite set is an
open `ω`-cover. -/
theorem mem_omegaCovers_of_finite_subset {𝒰 : Set (Set Z)} (hopen : ∀ U ∈ 𝒰, IsOpen U)
    (huniv : univ ∉ 𝒰) (hfin : ∀ F : Finset Z, ∃ U ∈ 𝒰, (↑F : Set Z) ⊆ U) :
    𝒰 ∈ omegaCovers Z := by
  classical
  have hcov : IsCover 𝒰 :=
    { nonempty := by
        obtain ⟨U, hU, -⟩ := hfin ∅
        exact ⟨U, hU⟩
      covers := fun z => by
        obtain ⟨U, hU, hzU⟩ := hfin {z}
        exact ⟨U, hU, hzU (by simp)⟩
      not_univ := huniv }
  exact ⟨⟨hcov, hopen⟩, ⟨hcov, hfin⟩⟩


/-- The preimages, under a continuous map, of the members of an open `ω`-cover form an open
`ω`-cover, provided that no member contains the whole range of the map. -/
theorem image_preimage_mem_omegaCovers {f : C → Z} (hf : Continuous f) {𝒲 : Set (Set Z)}
    (h𝒲 : 𝒲 ∈ omegaCovers Z) (hne : ∀ W ∈ 𝒲, f ⁻¹' W ≠ univ) :
    (f ⁻¹' ·) '' 𝒲 ∈ omegaCovers C := by
  classical
  refine mem_omegaCovers_of_finite_subset ?_ ?_ fun F => ?_
  · rintro _ ⟨W, hW, rfl⟩
    exact (h𝒲.1.isOpen W hW).preimage hf
  · rintro ⟨W, hW, hWu⟩
    exact hne W hW hWu
  · obtain ⟨W, hW, hFW⟩ := h𝒲.2.finite_subset (F.image f)
    exact ⟨_, mem_image_of_mem _ hW, fun c hc => hFW (by simpa using Finset.mem_image_of_mem f hc)⟩

/-- The preimages, under a continuous map, of the members of an open `γ`-cover form an open
`γ`-cover, provided that no member contains the whole range of the map. -/
theorem image_preimage_mem_gammaCovers {f : C → Z} (hf : Continuous f) {𝒰 : Set (Set Z)}
    (h𝒰 : 𝒰 ∈ gammaCovers Z) (hne : ∀ U ∈ 𝒰, f ⁻¹' U ≠ univ) :
    (f ⁻¹' ·) '' 𝒰 ∈ gammaCovers C := by
  obtain ⟨hopen, hgam⟩ := h𝒰
  have hcov : IsCover ((f ⁻¹' ·) '' 𝒰) :=
    { nonempty := hopen.nonempty.image _
      covers := fun c => by
        obtain ⟨U, hU, hcU⟩ := hopen.covers (f c)
        exact ⟨_, mem_image_of_mem _ hU, hcU⟩
      not_univ := by
        rintro ⟨U, hU, hUu⟩
        exact hne U hU hUu }
  refine ⟨⟨hcov, ?_⟩, ⟨hcov, ?_, fun c => ?_⟩⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact (hopen.isOpen U hU).preimage hf
  · intro hfin
    apply hgam.infinite
    refine (hfin.biUnion fun T _ => (show {U ∈ 𝒰 | f ⁻¹' U = T}.Finite from ?_)).subset ?_
    · by_cases hT : ∃ U ∈ 𝒰, f ⁻¹' U = T
      · obtain ⟨U₀, hU₀, rfl⟩ := hT
        obtain ⟨c, hc⟩ : ∃ c, c ∉ f ⁻¹' U₀ := by
          by_contra! h
          exact hne U₀ hU₀ (eq_univ_of_forall h)
        refine (hgam.finite_missing (f c)).subset ?_
        rintro U ⟨hU, hUT⟩
        exact ⟨hU, fun hcU => hc (hUT ▸ hcU)⟩
      · refine finite_empty.subset ?_
        rintro U ⟨hU, hUT⟩
        exact hT ⟨U, hU, hUT⟩
    · intro U hU
      exact mem_biUnion (mem_image_of_mem _ hU) ⟨hU, rfl⟩
  · refine ((hgam.finite_missing (f c)).image (f ⁻¹' ·)).subset ?_
    rintro _ ⟨⟨U, hU, rfl⟩, hcU⟩
    exact ⟨U, ⟨hU, hcU⟩, rfl⟩

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_016

-- Source: SeparateContinuity/Basic.lean
section _Consolidated_017

/-!
# Accumulation of open sets, Baire spaces and `Δ`-nonmeager spaces

A sequence of sets `M n` *accumulates* at a point `p` if every neighbourhood of `p` meets `M n`
for infinitely many `n`. We say that a space has *open accumulation* (`HasOpenAccumulation`) if
every sequence of nonempty open sets accumulates at some point; this is one of the standard
equivalent forms of feeble compactness, and it is all of feeble compactness that the arguments
below use.

A space `X` is `Δ`-nonmeager (`DeltaNonmeager`) if for every assignment `P` of a neighbourhood
`P x` to each point `x` there is a nonempty open set `W` such that any two nonempty open subsets
`A`, `B` of `W` contain points `a ∈ A`, `b ∈ B` with `b ∈ P a`. Equivalently: the set of pairs
`(x, y)` with `y ∈ P x` is dense in `W × W`. This is Reznichenko's definition, in the form used
in his preprint arXiv:2611.04891. His *Continuity of the inverse* uses instead, under the name
`Δ`-Baire, the stronger condition `W × W ⊆ P` for a semi-neighbourhood `P` of the diagonal; he
notes that for homogeneous spaces, in particular for groups, the two classes coincide. Below we
work only with the density form. Its role is that a group which is `Δ`-nonmeager as a space has
much better continuity of its operations.

## Main results

* `HasOpenAccumulation.baireSpace`: a regular space with open accumulation is a Baire space.
* `HasOpenAccumulation.deltaNonmeager`: a nonempty regular space with open accumulation is
  `Δ`-nonmeager.
* `DeltaNonmeager.of_homeomorph`: being `Δ`-nonmeager is a topological property.

## References

* E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
  in separable semitopological groups*, arXiv:2611.04891v2 (2026), preprint: Lemmas 2.1, 2.2 and
  Proposition 2.3 (read directly). Our proof of `baireSpace` is that of Lemma 2.2.
* E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math. Bull. 77 (2022) 199–203
  (arXiv:2106.01803), Theorem 2 and Proposition 1 (read directly). The proof of
  `deltaNonmeager` adapts the argument of Theorem 2 to the density form of the definition, with
  the game replaced by an explicit sequence; this adaptation was written for this development.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A sequence of sets `M` *accumulates* at `p` if every neighbourhood of `p` meets `M n` for
arbitrarily large `n`. -/
def AccumulatesAt (M : ℕ → Set X) (p : X) : Prop :=
  ∀ O ∈ 𝓝 p, ∀ N : ℕ, ∃ n, N ≤ n ∧ (O ∩ M n).Nonempty

/-- A space has *open accumulation* if every sequence of nonempty open sets accumulates at some
point (one of the equivalent forms of feeble compactness). -/
def HasOpenAccumulation (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ M : ℕ → Set X, (∀ n, IsOpen (M n)) → (∀ n, (M n).Nonempty) → ∃ p, AccumulatesAt M p

/-- A space is *`Δ`-nonmeager* if for every neighbourhood assignment `P` there is a nonempty open
set `W` such that any two nonempty open subsets `A`, `B` of `W` contain points `a ∈ A` and
`b ∈ B` with `b ∈ P a`. -/
def DeltaNonmeager (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ P : X → Set X, (∀ x, P x ∈ 𝓝 x) → ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧
    ∀ A B : Set X, IsOpen A → IsOpen B → A.Nonempty → B.Nonempty → A ⊆ W → B ⊆ W →
      ∃ a ∈ A, ∃ b ∈ B, b ∈ P a

/-- If a sequence accumulates at `p` and its terms from some index on lie in `B`, then `p` lies in
the closure of `B`. -/
theorem AccumulatesAt.mem_closure {M : ℕ → Set X} {p : X} (h : AccumulatesAt M p) {B : Set X}
    {m : ℕ} (hB : ∀ k, m ≤ k → M k ⊆ B) : p ∈ closure B := by
  rw [mem_closure_iff_nhds]
  intro O hO
  obtain ⟨n, hn, x, hxO, hxM⟩ := h O hO m
  exact ⟨x, hxO, hB n hn hxM⟩

/-- In a regular space, every nonempty open set contains a nonempty open set whose closure lies
inside it. -/
theorem exists_open_nonempty_closure_subset [RegularSpace X] {U : Set X} (hU : IsOpen U)
    (hne : U.Nonempty) : ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  refine ⟨interior t, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.2 ht⟩, ?_⟩
  exact (closure_minimal interior_subset htc).trans htU

/-- The nonempty open subsets of `X`, as a type (used to build sequences by recursion). -/
abbrev NonemptyOpen (X : Type*) [TopologicalSpace X] : Type _ :=
  {U : Set X // IsOpen U ∧ U.Nonempty}

/-- An antitone sequence accumulating at `p` has `p` in the closure of each term. -/
theorem AccumulatesAt.mem_closure_of_antitone {M : ℕ → Set X} {p : X} (h : AccumulatesAt M p)
    (hM : Antitone M) (n : ℕ) : p ∈ closure (M n) :=
  h.mem_closure fun _ hk => hM hk

/-- **Reznichenko, Lemma 2.2.** A regular space with open accumulation is a Baire space. -/
theorem HasOpenAccumulation.baireSpace [RegularSpace X] (h : HasOpenAccumulation X) :
    BaireSpace X := by
  refine ⟨fun E hEo hEd => ?_⟩
  rw [dense_iff_inter_open]
  intro W₀ hW₀ hW₀ne
  -- shrink: from a nonempty open `W` and an index `n` get a nonempty open set whose closure lies
  -- in `W ∩ E n`
  have step : ∀ (W : NonemptyOpen X) (n : ℕ), ∃ W' : NonemptyOpen X,
      closure W'.val ⊆ W.val ∩ E n := by
    intro W n
    obtain ⟨V, hVo, hVne, hV⟩ := exists_open_nonempty_closure_subset
      (W.property.1.inter (hEo n)) ((hEd n).inter_open_nonempty W.val W.property.1 W.property.2)
    exact ⟨⟨V, hVo, hVne⟩, hV⟩
  choose F hF using step
  let S : ℕ → NonemptyOpen X := fun n => Nat.rec ⟨W₀, hW₀, hW₀ne⟩ (fun k W => F W k) n
  have hS : ∀ n, closure (S (n + 1)).val ⊆ (S n).val ∩ E n := fun n => hF (S n) n
  have hanti : Antitone fun n => (S n).val := by
    refine antitone_nat_of_succ_le fun n => ?_
    exact subset_closure.trans ((hS n).trans inter_subset_left)
  obtain ⟨p, hp⟩ := h (fun n => (S n).val) (fun n => (S n).property.1)
    (fun n => (S n).property.2)
  refine ⟨p, ?_, mem_iInter.2 fun n => ?_⟩
  · have := (hS 0) (hp.mem_closure_of_antitone hanti 1)
    exact this.1
  · exact ((hS n) (hp.mem_closure_of_antitone hanti (n + 1))).2

/-- **Nonempty regular spaces with open accumulation are `Δ`-nonmeager** (after Reznichenko,
*Continuity of the inverse*, Theorem 2 and Proposition 1). -/
theorem HasOpenAccumulation.deltaNonmeager [RegularSpace X] [Nonempty X]
    (h : HasOpenAccumulation X) : DeltaNonmeager X := by
  intro P hP
  by_contra! H
  -- `H`: every nonempty open `W` contains nonempty open `A`, `B` with `b ∉ P a` on `A × B`
  have step : ∀ W : NonemptyOpen X, ∃ A B : NonemptyOpen X, A.val ⊆ W.val ∧ B.val ⊆ W.val ∧
      ∀ a ∈ A.val, ∀ b ∈ B.val, b ∉ P a := by
    intro W
    obtain ⟨A, B, hA, hB, hAne, hBne, hAW, hBW, hAB⟩ := H W.val W.property.1 W.property.2
    exact ⟨⟨A, hA, hAne⟩, ⟨B, hB, hBne⟩, hAW, hBW, hAB⟩
  choose FA FB hFA hFB hFAB using step
  have shrink : ∀ W : NonemptyOpen X, ∃ W' : NonemptyOpen X, closure W'.val ⊆ (FA W).val := by
    intro W
    obtain ⟨V, hVo, hVne, hV⟩ :=
      exists_open_nonempty_closure_subset (FA W).property.1 (FA W).property.2
    exact ⟨⟨V, hVo, hVne⟩, hV⟩
  choose G hG using shrink
  let O : ℕ → NonemptyOpen X := fun n => Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩
    (fun _ W => G W) n
  have hO : ∀ n, closure (O (n + 1)).val ⊆ (FA (O n)).val := fun n => hG (O n)
  have hanti : Antitone fun n => (O n).val := by
    refine antitone_nat_of_succ_le fun n => ?_
    exact subset_closure.trans ((hO n).trans (hFA (O n)))
  obtain ⟨p, hp⟩ := h (fun n => (FB (O n)).val) (fun n => (FB (O n)).property.1)
    (fun n => (FB (O n)).property.2)
  have hpA : ∀ n, p ∈ (FA (O n)).val := by
    intro n
    refine hO n (hp.mem_closure (m := n + 1) fun k hk => ?_)
    exact (hFB (O k)).trans (hanti hk)
  obtain ⟨n, -, b, hbP, hbB⟩ := hp (P p) (hP p) 0
  exact hFAB (O n) p (hpA n) b hbB hbP

/-- Being `Δ`-nonmeager is preserved by homeomorphisms. -/
theorem DeltaNonmeager.of_homeomorph (e : X ≃ₜ Y) (h : DeltaNonmeager X) : DeltaNonmeager Y := by
  intro P hP
  obtain ⟨W, hWo, hWne, hW⟩ := h (fun x => e ⁻¹' P (e x)) fun x =>
    e.continuous.continuousAt.preimage_mem_nhds (hP (e x))
  refine ⟨e '' W, e.isOpenMap W hWo, hWne.image e, ?_⟩
  intro A B hA hB hAne hBne hAW hBW
  obtain ⟨a, ha, b, hb, hab⟩ := hW (e ⁻¹' A) (e ⁻¹' B) (hA.preimage e.continuous)
    (hB.preimage e.continuous) (hAne.preimage e.surjective) (hBne.preimage e.surjective)
    (fun x hx => by simpa using hAW hx) (fun x hx => by simpa using hBW hx)
  exact ⟨e a, ha, e b, hb, hab⟩

end TopologyByExample.SeparateContinuity

end
end _Consolidated_017

-- Source: Shani/Reflection.lean
section _Consolidated_018

/-!
# Simultaneous extension of the lower traces of a finite tuple

This generalizes the single-column closing-off argument in
`MooreLSpace.Oscillation` by Lucas Wiman for use with Theorem 13 of Assaf Shani,
*On Moore's partition*. The same finite trace is appended to every column.

The original single-column formalization was written by Claude (Anthropic) under
the direction of Lucas Wiman. Codex (OpenAI) adapted that proof for tuples and
wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Solutions.Shani

variable {k l : ℕ}

/-- A finite ordered list of countable ordinals represented by its coordinate function. -/
abbrev Tup (k : ℕ) := Fin k → Ω

/-- Coordinatewise lower bounds. -/
def Above (δ : Ω) (v : Tup k) : Prop := ∀ i, δ ≤ v i

/-- In both extension steps every right column appends precisely the same final block. -/
def Extension (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (R : ℕ → ℕ → Prop)
    (δ : Ω) (a a' : Tup k) (b b' : Tup l) : Prop :=
  ∃ P : Finset Ω, P.Nonempty ∧ ∀ j,
    (∀ i, AgreeUpTo e L δ (b j) (a i) (a' i)) ∧
    AgreeUpTo e L δ (b j) (b j) (b' j) ∧
    (∀ x ∈ L δ (b j), ∀ y ∈ P, x < y) ∧
    L δ (b' j) = L δ (b j) ∪ P ∧ ∀ ξ ∈ P, ∀ i, R (e (a' i) ξ) (e (b' j) ξ)

/-- A synchronized extension of the two input tuples. -/
def Step (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))
    (R : ℕ → ℕ → Prop) (δ : Ω) : Prop :=
  ∀ a ∈ A, Above δ a → ∀ b ∈ B, Above δ b →
  ∃ a' ∈ A, Above δ a' ∧ ∃ b' ∈ B, Above δ b' ∧ Extension e L R δ a a' b b'

variable (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))

private abbrev Params (k l : ℕ) := Ω × Ω × (Fin k → Ω → ℕ) × (Fin l → Ω → ℕ) × (Fin l → Finset Ω)

private def Valid (p : Params k l) : Prop :=
  (∀ i, p.2.2.1 i ∈ range (restr e p.1)) ∧
  (∀ j, p.2.2.2.1 j ∈ range (restr e p.1)) ∧
  (∀ j, ∀ x ∈ p.2.2.2.2 j, x < p.1)

private theorem reflParams (he : CoherentFTO e) (D : Params k l → Set Ω) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, Valid e p → max p.1 p.2.1 < δ → δ ∈ D p → ¬BddAbove (D p) := by
  have hct (ν : Ω) : {p : Params k l | Valid e p ∧ max p.1 p.2.1 ≤ ν}.Countable := by
    refine ((OmegaOne.countable_Iic ν).biUnion fun θ _ ↦
      (countable_singleton θ).prod ((OmegaOne.countable_Iic ν).prod
        ((countable_pi fun _ ↦ countable_range_restr he θ).prod
         ((countable_pi fun _ ↦ countable_range_restr he θ).prod
           (countable_pi fun _ ↦ countable_finset_lt θ))))).mono ?_
    rintro ⟨θ, γ, f, g, s⟩ ⟨⟨hf, hg, hs⟩, h⟩
    exact mem_biUnion (x := θ) (max_le_iff.mp h).1 ⟨rfl, (max_le_iff.mp h).2, hf, hg, hs⟩
  obtain ⟨F, hF, h⟩ := reflect_unbounded (P := {p : Params k l // Valid e p})
    (fun p ↦ max p.val.1 p.val.2.1)
    (fun ν ↦ ((hct ν).preimage Subtype.val_injective).mono
      fun q hq ↦ show Valid e q.val ∧ max q.val.1 q.val.2.1 ≤ ν from ⟨q.property, hq⟩)
    (fun p ↦ D p.val)
  exact ⟨F, hF, fun δ hδ p hp ↦ h δ hδ ⟨p,hp⟩⟩

/-- The equality extension step of Moore's argument for any number of columns. -/
theorem exists_step_eq (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ → Step e L A B Eq δ := by
  obtain ⟨F, hF, h⟩ := reflParams e he (k := k) (l := l) fun p ↦
    {δ' | ∃ a' ∈ A, Above δ' a' ∧ ∃ b' ∈ B, Above δ' b' ∧
      (∀ i, restr e p.1 (a' i) = p.2.2.1 i) ∧ (∀ j, restr e p.1 (b' j) = p.2.2.2.1 j) ∧
      (∀ j, L δ' (b' j) = p.2.2.2.2 j) ∧ (∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x) ∧
      ∀ i j ξ, p.1 < ξ → ξ < δ' → e (a' i) ξ = e (b' j) ξ}
  refine ⟨F, hF, fun δ hδ hcl a ha haδ b hb hbδ ↦ ?_⟩
  obtain ⟨θ, hθ, hθ'⟩ := exists_gt_of_finite hδ
    (S := (⋃ i, {ξ | ξ < δ ∧ e (a i) ξ ≠ e δ ξ}) ∪
      (⋃ j, {ξ | ξ < δ ∧ e (b j) ξ ≠ e δ ξ}) ∪ ⋃ j, ↑(L δ (b j)))
    (((finite_iUnion fun i ↦ he.finite_ne' (haδ i)).union
      (finite_iUnion fun j ↦ he.finite_ne' (hbδ j))).union
      (finite_iUnion fun j ↦ (L δ (b j)).finite_toSet))
    (by
      rintro x ((hx | hx) | hx)
      · obtain ⟨i, hi⟩ := mem_iUnion.1 hx; exact hi.1
      · obtain ⟨j, hj⟩ := mem_iUnion.1 hx; exact hj.1
      · obtain ⟨j, hj⟩ := mem_iUnion.1 hx; exact hL.lt_of_mem hδ.bot_lt hj)
  have hbnd : ∀ j, ∀ x ∈ L δ (b j), x < θ := fun j x hx ↦ hθ' x (.inr (mem_iUnion.2 ⟨j,hx⟩))
  have hag : ∀ i j ξ, θ < ξ → ξ < δ → e (a i) ξ = e (b j) ξ := by
    intro i j ξ hlo hhi
    have ha' : e (a i) ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm hlo (hθ' ξ (.inl (.inl (mem_iUnion.2 ⟨i,hhi,hne⟩))))
    have hb' : e (b j) ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm hlo (hθ' ξ (.inl (.inr (mem_iUnion.2 ⟨j,hhi,hne⟩))))
    exact ha'.trans hb'.symm
  obtain ⟨γ,hγ,hlim⟩ := hL.limit δ hδ θ hθ
  let p : Params k l := (θ,γ, fun i ↦ restr e θ (a i), fun j ↦ restr e θ (b j),fun j ↦ L δ (b j))
  have hunb := h δ hcl p ⟨fun _ ↦ ⟨_,rfl⟩,fun _ ↦ ⟨_,rfl⟩,hbnd⟩ (max_lt hθ hγ)
    ⟨a,ha,haδ,b,hb,hbδ,fun _ ↦ rfl,fun _ ↦ rfl,fun _ ↦ rfl,hlim,hag⟩
  obtain ⟨δ', ⟨a',ha',haa,b',hb',hbb,hra,hrb,hLb,hlim',hag'⟩, hlt⟩ :=
    not_bddAbove_iff.1 hunb δ
  have hP : ∀ x ∈ L δ δ', θ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγ hlt x hx,hL.lt_of_mem hδ.bot_lt hx⟩
  refine ⟨a',ha',fun i ↦ hlt.le.trans (haa i),b',hb',fun j ↦ hlt.le.trans (hbb j),
    L δ δ', hL.nonempty δ δ' hδ.bot_lt hlt,fun j ↦ ?_⟩
  have hsep : ∀ x ∈ L δ (b j), ∀ y ∈ L δ δ', x < y :=
    fun x hx y hy ↦ (hbnd j x hx).trans (hP y hy).1
  refine ⟨fun i ξ ⟨x,hx,hx'⟩ ↦ eq_of_restr_eq (hra i) (hx'.trans_lt (hbnd j x hx)),
    fun ξ ⟨x,hx,hx'⟩ ↦ eq_of_restr_eq (hrb j) (hx'.trans_lt (hbnd j x hx)),hsep,?_,
    fun ξ hξ i ↦ hag' i j ξ (hP ξ hξ).1 ((hP ξ hξ).2.trans hlt)⟩
  have ht : L δ' (b' j) = L δ (b j) := hLb j
  rw [hL.concat δ δ' _ hlt.le (hbb j) (ht ▸ hsep),Finset.union_comm,ht]

/-- The strict extension step. A limit of closure points allows all coordinates
on the left to dominate all coordinates on the right along the appended trace. -/
theorem exists_step_gt (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
        (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
        Step e L A B (· > ·) δ := by
  obtain ⟨F₁, hF₁, h₁⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {δ' | ∃ a₁ ∈ A, (∀ i, δ' ≤ a₁ i) ∧ (∀ i, restr e p.1 (a₁ i) = p.2.2.2.1 i) ∧
      ∀ i ξ, p.1 ≤ ξ → ξ < δ' → p.2.2.1 < e (a₁ i) ξ}
  -- The next reflection concerns the entire tuple.
  obtain ⟨F₂,hF₂,h₂⟩ := reflParams e he (k := 0) (l := l) fun p ↦
    {δ' | ∃ b' ∈ B, Above δ' b' ∧ (∀ j, restr e p.1 (b' j) = p.2.2.2.1 j) ∧
      (∀ j, L δ' (b' j) = p.2.2.2.2 j) ∧ ∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x}
  -- Moore's Claim 4.3: every limit `ν` closed under `F₁` has the property `E(ν)`
  have hE : ∀ ν, IsSuccLimit ν → ClosedUnder F₁ ν → ∀ a₀ ∈ A, (∀ i, ν ≤ a₀ i) →
      ∀ ν₀ < ν, ∀ ε n, ∃ a₁ ∈ A, (∀ i, ε ≤ a₁ i) ∧
        (∀ i ξ, ξ < ν₀ → e (a₁ i) ξ = e (a₀ i) ξ) ∧ ∀ i ξ, ν ≤ ξ → ξ < ε → n < e (a₁ i) ξ := by
    intro ν hν hcl a₀ ha₀ ha₀ν ν₀ hν₀ ε n
    obtain ⟨ν₁, hν₁ν, hν₁⟩ := exists_gt_of_finite hν
      (S := insert ν₀ (⋃ i, {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n}))
      ((finite_iUnion fun i ↦ (he.finite_le (a₀ i) n).subset (t := {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n})
        fun ξ hξ ↦ ⟨hξ.1.trans_le (ha₀ν i), hξ.2⟩).insert ν₀)
      (by
        rintro x (rfl | hx)
        · exact hν₀
        · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
          exact hi.1)
    have hν₀₁ : ν₀ < ν₁ := hν₁ ν₀ (mem_insert _ _)
    set p : Param k := (ν₁, ⊥, n, fun i ↦ restr e ν₁ (a₀ i), restr e ν₁ ν₁, ∅)
    have hp : ParamValid e p :=
      ⟨fun i ↦ restr_mem_range e ν₁ (a₀ i), restr_mem_range e ν₁ ν₁, by simp [p]⟩
    have hunb := h₁ ν hcl p hp (max_lt hν₁ν hν.bot_lt)
      ⟨a₀, ha₀, ha₀ν, fun i ↦ rfl, fun i ξ h1 h2 ↦ by
        by_contra hle
        exact absurd h1 (not_le.2 (hν₁ ξ (mem_insert_of_mem _
          (mem_iUnion.2 ⟨i, h2, not_lt.1 hle⟩))))⟩
    obtain ⟨δ', ⟨a₁, ha₁, ha₁δ', hra₁, hgt⟩, hεδ'⟩ := not_bddAbove_iff.1 hunb ε
    exact ⟨a₁, ha₁, fun i ↦ hεδ'.le.trans (ha₁δ' i),
      fun i ξ hξ ↦ eq_of_restr_eq (hra₁ i) (hξ.trans hν₀₁),
      fun i ξ h1 h2 ↦ hgt i ξ (hν₁ν.le.trans h1) (h2.trans hεδ')⟩
  -- The next reflection concerns the entire tuple.
  refine ⟨F₁ ⊔ F₂, fun ν ↦ (hF₁ ν).union (hF₂ ν), fun δ hδ hcl hcof a ha haδ b hb hbδ ↦ ?_⟩
  obtain ⟨β₀,hβδ,hβ⟩ := exists_gt_of_finite hδ (S := ⋃ j, ↑(L δ (b j)))
    (finite_iUnion fun j ↦ (L δ (b j)).finite_toSet)
    (fun x hx ↦ by obtain ⟨j,hj⟩ := mem_iUnion.1 hx; exact hL.lt_of_mem hδ.bot_lt hj)
  obtain ⟨θ,hβθ,hθ,hθlim,hθcl⟩ := hcof β₀ hβδ
  obtain ⟨γ,hγ,hlim⟩ := hL.limit δ hδ θ hθ
  have hbnd : ∀ j, ∀ x ∈ L δ (b j), x < β₀ := fun j x hx ↦ hβ x (mem_iUnion.2 ⟨j,hx⟩)
  let p : Params 0 l := (θ,γ,fun _ ↦ restr e θ θ,fun j ↦ restr e θ (b j),fun j ↦ L δ (b j))
  have hunb := h₂ δ (closedUnder_union.1 hcl).2 p
    ⟨fun _ ↦ ⟨_,rfl⟩,fun _ ↦ ⟨_,rfl⟩,fun j x hx ↦ (hbnd j x hx).trans hβθ⟩ (max_lt hθ hγ)
    ⟨b,hb,hbδ,fun _ ↦ rfl,fun _ ↦ rfl,hlim⟩
  obtain ⟨δ',⟨b',hb',hbb,hrb,hLb,hlim'⟩,hlt⟩ := not_bddAbove_iff.1 hunb δ
  have hP : ∀ x ∈ L δ δ', θ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγ hlt x hx,hL.lt_of_mem hδ.bot_lt hx⟩
  obtain ⟨a',ha',haa,hra,hgt⟩ := hE θ hθlim (closedUnder_union.1 hθcl).1 a ha
    (fun i ↦ hθ.le.trans (haδ i)) β₀ hβθ δ (Finset.univ.sup fun j ↦ (L δ δ').sup (e (b' j)))
  refine ⟨a',ha',haa,b',hb',fun j ↦ hlt.le.trans (hbb j),
    L δ δ', hL.nonempty δ δ' hδ.bot_lt hlt,fun j ↦ ?_⟩
  have hsep : ∀ x ∈ L δ (b j), ∀ y ∈ L δ δ', x < y :=
    fun x hx y hy ↦ ((hbnd j x hx).trans hβθ).trans (hP y hy).1
  refine ⟨fun i ξ ⟨x,hx,hx'⟩ ↦ hra i ξ (hx'.trans_lt (hbnd j x hx)),
    fun ξ ⟨x,hx,hx'⟩ ↦ eq_of_restr_eq (hrb j) ((hx'.trans_lt (hbnd j x hx)).trans hβθ),
    hsep,?_,fun ξ hξ i ↦ ?_⟩
  · have ht : L δ' (b' j) = L δ (b j) := hLb j
    rw [hL.concat δ δ' _ hlt.le (hbb j) (ht ▸ hsep),Finset.union_comm,ht]
  · exact (Finset.le_sup (f := e (b' j)) hξ).trans_lt
      ((Finset.le_sup (f := fun j ↦ (L δ δ').sup (e (b' j))) (Finset.mem_univ j)).trans_lt
        (hgt i ξ (hP ξ hξ).1.le (hP ξ hξ).2))

end TopologyByExample.OpenProblems.Solutions.Shani

end
end _Consolidated_018

-- Source: SmallSpaceHomeomorphisms.lean
section _Consolidated_019

/-!
# Homeomorphisms of some small spaces

Helpers for the open problems about homeomorphism groups of small spaces:

* `OpenExtension.homeomorphCongr`: a homeomorphism `X ≃ₜ Y` extends to the open extensions, fixing
  the new point;
* `ModifiedFort.equivCongr`: a bijection `X ≃ Y` together with a permutation of the two new points
  is a homeomorphism of modified Fort spaces (their topology does not depend on any topology of
  `X`);
* `homeomorphOfDiscrete`: every permutation of a discrete space is a homeomorphism;
* `finitelyManyOrbitsSpace_of_reps`: a space is in finitely many homeomorphism orbits as soon as
  some finite family of points meets every orbit.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

open TopologyByExample

section OpenExtension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The bijection of open extensions induced by a bijection of the underlying types. -/
def openExtensionEquiv (e : X ≃ Y) : OpenExtension X ≃ OpenExtension Y :=
  Equiv.optionCongr e

/-- The bijection induced by a homeomorphism is continuous. -/
theorem continuous_openExtensionEquiv (e : X ≃ₜ Y) :
    Continuous (openExtensionEquiv e.toEquiv) := by
  refine ⟨fun s hs ↦ ⟨?_, fun hp ↦ ?_⟩⟩
  · have : OpenExtension.some ⁻¹' (openExtensionEquiv e.toEquiv ⁻¹' s) =
        e ⁻¹' (OpenExtension.some ⁻¹' s) := rfl
    rw [this]
    exact hs.1.preimage e.continuous
  · have hs' := hs.2 hp
    rw [hs', preimage_univ]

/-- A homeomorphism `X ≃ₜ Y` extends to a homeomorphism of the open extensions fixing the new
point. -/
def openExtensionHomeomorph (e : X ≃ₜ Y) : OpenExtension X ≃ₜ OpenExtension Y where
  toEquiv := openExtensionEquiv e.toEquiv
  continuous_toFun := continuous_openExtensionEquiv e
  continuous_invFun := continuous_openExtensionEquiv e.symm

@[simp]
theorem openExtensionHomeomorph_point (e : X ≃ₜ Y) :
    openExtensionHomeomorph e OpenExtension.point = OpenExtension.point :=
  rfl

@[simp]
theorem openExtensionHomeomorph_some (e : X ≃ₜ Y) (x : X) :
    openExtensionHomeomorph e (OpenExtension.some x) = OpenExtension.some (e x) :=
  rfl

end OpenExtension

section ModifiedFort

variable {X Y : Type*}

/-- The bijection of modified Fort spaces induced by a bijection of the underlying types and a
permutation of the two new points. -/
def modifiedFortEquiv (e : X ≃ Y) (σ : Bool ≃ Bool) : ModifiedFort X ≃ ModifiedFort Y :=
  Equiv.sumCongr e σ

/-- The bijection induced by a bijection and a permutation of the new points is continuous. -/
theorem continuous_modifiedFortEquiv (e : X ≃ Y) (σ : Bool ≃ Bool) :
    Continuous (modifiedFortEquiv e σ) := by
  refine ⟨fun s hs b hb ↦ ?_⟩
  have hfin := hs (σ b) hb
  have : (ModifiedFort.some ⁻¹' (modifiedFortEquiv e σ ⁻¹' s))ᶜ =
      e ⁻¹' (ModifiedFort.some ⁻¹' s)ᶜ := rfl
  rw [this]
  exact hfin.preimage e.injective.injOn

/-- A bijection of the underlying types together with a permutation of the two new points is a
homeomorphism of modified Fort spaces. -/
def modifiedFortHomeomorph (e : X ≃ Y) (σ : Bool ≃ Bool) : ModifiedFort X ≃ₜ ModifiedFort Y where
  toEquiv := modifiedFortEquiv e σ
  continuous_toFun := continuous_modifiedFortEquiv e σ
  continuous_invFun := continuous_modifiedFortEquiv e.symm σ.symm

@[simp]
theorem modifiedFortHomeomorph_some (e : X ≃ Y) (σ : Bool ≃ Bool) (x : X) :
    modifiedFortHomeomorph e σ (ModifiedFort.some x) = ModifiedFort.some (e x) :=
  rfl

@[simp]
theorem modifiedFortHomeomorph_infty (e : X ≃ Y) (σ : Bool ≃ Bool) (b : Bool) :
    modifiedFortHomeomorph e σ (ModifiedFort.infty b) = ModifiedFort.infty (σ b) :=
  rfl

end ModifiedFort

/-- Every permutation of a discrete space is a homeomorphism. -/
def homeomorphOfDiscrete {X : Type*} [TopologicalSpace X] [DiscreteTopology X] (e : X ≃ X) :
    X ≃ₜ X where
  toEquiv := e
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

@[simp]
theorem homeomorphOfDiscrete_apply {X : Type*} [TopologicalSpace X] [DiscreteTopology X]
    (e : X ≃ X) (x : X) : homeomorphOfDiscrete e x = e x :=
  rfl

/-- If a finite family of points meets every homeomorphism orbit, there are finitely many
orbits. -/
theorem finitelyManyOrbitsSpace_of_reps {X : Type*} [TopologicalSpace X] {α : Type*} [Finite α]
    (r : α → X) (h : ∀ x : X, ∃ a, ∃ g : X ≃ₜ X, g (r a) = x) : FinitelyManyOrbitsSpace X := by
  refine ⟨Finite.of_surjective (fun a ↦ Quotient.mk (homeoOrbitSetoid X) (r a)) ?_⟩
  intro q
  induction q using Quotient.ind with
  | _ x =>
    obtain ⟨a, g, hg⟩ := h x
    exact ⟨a, Quotient.sound ⟨g, hg⟩⟩

section EitherOr

/-- The discrete real line. -/
abbrev DiscreteReal : Type := WithDiscreteTopology ℝ

/-- A bijection of `ℝ`, transported to the discrete real line. -/
def discreteRealEquiv (e : ℝ ≃ ℝ) : DiscreteReal ≃ DiscreteReal :=
  (WithTopology.equiv ℝ ⊥).trans (e.trans (WithTopology.equiv ℝ ⊥).symm)

@[simp]
theorem discreteRealEquiv_symm_apply (e : ℝ ≃ ℝ) (x : ℝ) :
    discreteRealEquiv e ((WithTopology.equiv ℝ ⊥).symm x) =
      (WithTopology.equiv ℝ ⊥).symm (e x) := by
  simp [discreteRealEquiv]

/-- The homeomorphism of `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool` induced by a
permutation of the discrete reals (extended by fixing the new point) and a permutation of
`Bool`. -/
def eitherOrHomeomorph (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool) :
    OpenExtension DiscreteReal ⊕ Bool ≃ₜ OpenExtension DiscreteReal ⊕ Bool :=
  Homeomorph.sumCongr (openExtensionHomeomorph (homeomorphOfDiscrete e)) (homeomorphOfDiscrete σ)

@[simp]
theorem eitherOrHomeomorph_inl_some (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool)
    (x : DiscreteReal) :
    eitherOrHomeomorph e σ (Sum.inl (OpenExtension.some x)) = Sum.inl (OpenExtension.some (e x)) :=
  rfl

@[simp]
theorem eitherOrHomeomorph_inl_point (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool) :
    eitherOrHomeomorph e σ (Sum.inl OpenExtension.point) = Sum.inl OpenExtension.point :=
  rfl

@[simp]
theorem eitherOrHomeomorph_inr (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool) (b : Bool) :
    eitherOrHomeomorph e σ (Sum.inr b) = Sum.inr (σ b) :=
  rfl

end EitherOr

end TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

end
end _Consolidated_019

-- Source: StickHomeomorphisms.lean
section _Consolidated_020

/-!
# Large and non-torsion homeomorphism groups of a few spaces

Shared lemmas for TBE-OP-5644, 5646, 5651, 5652, 5656, 5657, 5735, 5736, 5763 and 5765. We build
explicit families of autohomeomorphisms:

* of a space with an attached closed interval (`CWStick X x₀` and the tadpole), by reparametrizing
  the interval while fixing everything else;
* of the K-topology, from homeomorphisms of `ℝ` that are the identity on `(-∞, a]` for some
  `a ≥ 1`, hence fix the set `K` pointwise;
* of the long ray, by applying one order automorphism `t ↦ t ^ s` of `[0, 1)` in every segment;
* of the metric fan, by permuting the points of the first spine.

From these we read off that the homeomorphism groups are uncountable, infinite, non-abelian or
contain an element of infinite order. All arguments are short and standard; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

open Set Function Topology TopologyByExample
open scoped unitInterval

/-! ### General criteria -/

/-- An injective family of autohomeomorphisms indexed by an uncountable type shows that the
homeomorphism group is not countable. -/
theorem not_countableHomeomorphismGroup_of_injective {X ι : Type*} [TopologicalSpace X]
    [Uncountable ι] (F : ι → X ≃ₜ X) (hF : Injective F) : ¬CountableHomeomorphismGroup X :=
  fun h ↦ not_countable (α := ι) (haveI := h.out; hF.countable)

/-- An injective family of autohomeomorphisms indexed by an infinite type shows that the
homeomorphism group is not finite. -/
theorem not_finiteHomeomorphismGroup_of_injective {X ι : Type*} [TopologicalSpace X]
    [Infinite ι] (F : ι → X ≃ₜ X) (hF : Injective F) : ¬FiniteHomeomorphismGroup X :=
  fun h ↦ haveI := h.out; haveI := Finite.of_injective F hF; not_finite ι

/-- A homeomorphism group that is not countable is not finite. -/
theorem not_finiteHomeomorphismGroup_of_not_countable {X : Type*} [TopologicalSpace X]
    (h : ¬CountableHomeomorphismGroup X) : ¬FiniteHomeomorphismGroup X :=
  fun hf ↦ h ⟨haveI := hf.out; inferInstance⟩

/-- A homeomorphism with a point that no positive iterate returns to shows that the
homeomorphism group is not torsion. -/
theorem not_torsionHomeomorphismGroup_of {X : Type*} [TopologicalSpace X] (f : X ≃ₜ X) (x : X)
    (hx : ∀ n : ℕ, 0 < n → (f : X → X)^[n] x ≠ x) : ¬TorsionHomeomorphismGroup X := by
  intro h
  obtain ⟨n, hn, hid⟩ := h.out f
  exact hx n hn (by rw [hid]; rfl)

/-- The open interval `(0, 1)` is uncountable. -/
instance uncountable_Ioo_zero_one : Uncountable (Ioo (0 : ℝ) 1) := by
  rw [← not_countable_iff, Set.countable_coe_iff, Cardinal.Real.Ioo_countable_iff]
  norm_num

/-! ### A reparametrization of `[0, 1]` of infinite order -/

/-- The point `1 / 2` of the unit interval. -/
def halfI : I := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The piecewise-linear autohomeomorphism of `[0, 1]` fixing `0` and `1` and sending `1 / 2` to
`1 / 4`. -/
def quarterHomeo : I ≃ₜ I := intervalMidHomeo ⟨1 / 4, by norm_num, by norm_num⟩

theorem quarterHomeo_zero : quarterHomeo 0 = 0 := intervalMidHomeo_zero _

theorem quarterHomeo_apply_of_le {t : I} (ht : t.val ≤ 1 / 2) :
    (quarterHomeo t).val = t.val / 2 := by
  change (if t.val ≤ 1 / 2 then (2 * (1 / 4 : ℝ)) * t.val else _) = _
  rw [ite_eq_left ht]; ring

theorem quarterHomeo_iterate_half (n : ℕ) :
    ((quarterHomeo : I → I)^[n] halfI).val = 1 / 2 / 2 ^ n := by
  induction n with
  | zero => simp [halfI]
  | succ n ih =>
    rw [iterate_succ_apply', quarterHomeo_apply_of_le, ih, pow_succ, div_div]
    rw [ih]
    exact div_le_self (by norm_num) (one_le_pow₀ (by norm_num))

theorem quarterHomeo_iterate_half_ne {n : ℕ} (hn : 0 < n) :
    (quarterHomeo : I → I)^[n] halfI ≠ halfI := by
  intro h
  have h' := congrArg Subtype.val h
  rw [quarterHomeo_iterate_half] at h'
  change 1 / 2 / (2 : ℝ) ^ n = 1 / 2 at h'
  have h2 : (2 : ℝ) ^ n = 1 := by
    field_simp at h'
    linarith
  have : (1 : ℝ) < 2 ^ n := one_lt_pow₀ (by norm_num) hn.ne'
  linarith

/-! ### Spaces with an attached stick -/

section Stick

variable {X : Type*} [TopologicalSpace X] {x₀ : X}

theorem cwStickSlideRight_inr (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) :
    cwStickSlideRight (X := X) (x₀ := x₀) φ h0 (WedgeAt.inr t) = WedgeAt.inr (φ t) := by
  change WedgeAt.paste WedgeAt.inl (WedgeAt.inr ∘ φ) (WedgeAt.inr t) = _
  rw [WedgeAt.paste_inr _ _ (by simp [h0])]
  rfl

theorem cwStickSlideRight_iterate_inr (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) (n : ℕ) :
    (cwStickSlideRight (X := X) (x₀ := x₀) φ h0 : CWStick X x₀ → CWStick X x₀)^[n]
      (WedgeAt.inr t) = WedgeAt.inr ((φ : I → I)^[n] t) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, cwStickSlideRight_inr, iterate_succ_apply']

/-- Attaching a stick never gives a countable homeomorphism group. -/
theorem cwStick_not_countableHomeomorphismGroup :
    ¬CountableHomeomorphismGroup (CWStick X x₀) := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun r : Ioo (0 : ℝ) 1 ↦ cwStickSlideRight (intervalMidHomeo r) (intervalMidHomeo_zero r))
    fun r s hrs ↦ ?_
  have h := congrArg (fun k : CWStick X x₀ ≃ₜ CWStick X x₀ ↦ k (WedgeAt.inr halfI)) hrs
  simp only [cwStickSlideRight_inr] at h
  have h' := WedgeAt.inr_injective h
  rw [halfI, intervalMidHomeo_half, intervalMidHomeo_half] at h'
  have hv := congrArg Subtype.val h'
  exact Subtype.ext hv

/-- Attaching a stick never gives a torsion homeomorphism group. -/
theorem cwStick_not_torsionHomeomorphismGroup :
    ¬TorsionHomeomorphismGroup (CWStick X x₀) := by
  refine not_torsionHomeomorphismGroup_of (cwStickSlideRight quarterHomeo quarterHomeo_zero)
    (WedgeAt.inr halfI) fun n hn h ↦ quarterHomeo_iterate_half_ne hn ?_
  rw [cwStickSlideRight_iterate_inr] at h
  exact WedgeAt.inr_injective h

end Stick

/-! ### The tadpole -/

namespace TadpoleSlide

open Tadpole

/-- Reparametrize the stem of the tadpole by `φ`, fixing the loop. -/
def toFun (φ : I ≃ₜ I) : Tadpole → Tadpole
  | .branch => .branch
  | .loopPt r => .loopPt r
  | .stemPt r => stem (φ ⟨r.val, r.property.1.le, r.property.2⟩)

theorem toFun_stem (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) : toFun φ (stem t) = stem (φ t) := by
  by_cases ht : 0 < t.val
  · rw [stem_of_pos ht]; rfl
  · have : t = 0 := Subtype.ext (le_antisymm (not_lt.1 ht) t.property.1)
    subst this
    rw [stem_zero, h0, stem_zero]; rfl

theorem toFun_loop (φ : I ≃ₜ I) (t : I) : toFun φ (loop t) = loop t := by
  unfold loop; split_ifs <;> rfl

theorem continuous_toFun (φ : I ≃ₜ I) (h0 : φ 0 = 0) : Continuous (toFun φ) := by
  rw [continuous_iff]
  refine ⟨?_, ?_⟩
  · have : toFun φ ∘ loop = loop := funext (toFun_loop φ)
    rw [this]; exact continuous_loop
  · have : toFun φ ∘ stem = stem ∘ φ := funext (toFun_stem φ h0)
    rw [this]; exact continuous_stem.comp φ.continuous

theorem toFun_toFun (φ ψ : I ≃ₜ I) (h0 : φ 0 = 0) (hψ : ∀ t, ψ (φ t) = t) (x : Tadpole) :
    toFun ψ (toFun φ x) = x := by
  cases x with
  | branch => rfl
  | loopPt r => rfl
  | stemPt r =>
    change toFun ψ (stem (φ ⟨r.val, r.property.1.le, r.property.2⟩)) = _
    have hψ0 : ψ 0 = 0 := by simpa [h0] using hψ 0
    rw [toFun_stem ψ hψ0, hψ, stem_of_pos r.property.1]

/-- The autohomeomorphism of the tadpole reparametrizing the stem by a `0`-fixing `φ`. -/
def homeo (φ : I ≃ₜ I) (h0 : φ 0 = 0) : Tadpole ≃ₜ Tadpole where
  toFun := toFun φ
  invFun := toFun φ.symm
  left_inv := toFun_toFun φ φ.symm h0 φ.symm_apply_apply
  right_inv := toFun_toFun φ.symm φ (by rw [Homeomorph.symm_apply_eq, h0]) φ.apply_symm_apply
  continuous_toFun := continuous_toFun φ h0
  continuous_invFun := continuous_toFun φ.symm (by rw [Homeomorph.symm_apply_eq, h0])

theorem homeo_stem (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) : homeo φ h0 (stem t) = stem (φ t) :=
  toFun_stem φ h0 t

theorem homeo_iterate_stem (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) (n : ℕ) :
    (homeo φ h0 : Tadpole → Tadpole)^[n] (stem t) = stem ((φ : I → I)^[n] t) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, homeo_stem, iterate_succ_apply']

theorem stem_injOn {s t : I} (hs : 0 < s.val) (ht : 0 < t.val) (h : stem s = stem t) : s = t := by
  rw [stem_of_pos hs, stem_of_pos ht] at h
  injection h with h
  have hv := congrArg Subtype.val h
  exact Subtype.ext hv

end TadpoleSlide

/-- The tadpole does not have a countable homeomorphism group. -/
theorem tadpole_not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup Tadpole := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun r : Ioo (0 : ℝ) 1 ↦ TadpoleSlide.homeo (intervalMidHomeo r) (intervalMidHomeo_zero r))
    fun r s hrs ↦ ?_
  have h := congrArg (fun k : Tadpole ≃ₜ Tadpole ↦ k (Tadpole.stem halfI)) hrs
  simp only [TadpoleSlide.homeo_stem] at h
  rw [halfI, intervalMidHomeo_half, intervalMidHomeo_half] at h
  have h' := TadpoleSlide.stem_injOn r.property.1 s.property.1 h
  have hv := congrArg Subtype.val h'
  exact Subtype.ext hv

/-- The tadpole does not have a torsion homeomorphism group. -/
theorem tadpole_not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup Tadpole := by
  refine not_torsionHomeomorphismGroup_of (TadpoleSlide.homeo quarterHomeo quarterHomeo_zero)
    (Tadpole.stem halfI) fun n hn h ↦ quarterHomeo_iterate_half_ne hn ?_
  rw [TadpoleSlide.homeo_iterate_stem] at h
  refine TadpoleSlide.stem_injOn ?_ (by norm_num [halfI]) h
  rw [quarterHomeo_iterate_half]
  positivity

/-! ### The K-topology -/

namespace KHinge


/-- The map of `ℝ` that is the identity on `(-∞, a]` and multiplies distances by `c` on
`[a, ∞)`. -/
def hinge (a c x : ℝ) : ℝ := min x a + c * max (x - a) 0

theorem hinge_of_le {a c x : ℝ} (hx : x ≤ a) : hinge a c x = x := by
  simp [hinge, hx, sub_nonpos.2 hx]

theorem hinge_of_ge {a c x : ℝ} (hx : a ≤ x) : hinge a c x = a + c * (x - a) := by
  simp [hinge, hx, sub_nonneg.2 hx]

theorem hinge_hinge {a c : ℝ} (hc : 0 < c) (x : ℝ) : hinge a c⁻¹ (hinge a c x) = x := by
  rcases le_total x a with hx | hx
  · rw [hinge_of_le hx, hinge_of_le hx]
  · rw [hinge_of_ge hx, hinge_of_ge (le_add_of_nonneg_right (mul_nonneg hc.le (sub_nonneg.2 hx)))]
    field_simp
    ring

theorem continuous_hinge (a c : ℝ) : Continuous (hinge a c) :=
  (continuous_id.min continuous_const).add
    (continuous_const.mul ((continuous_id.sub continuous_const).max continuous_const))

theorem le_one_of_mem_kSet {x : ℝ} (hx : x ∈ KTopology.kSet) : x ≤ 1 := by
  obtain ⟨n, rfl⟩ := hx
  exact inv_le_one_of_one_le₀ (by linarith [n.cast_nonneg (α := ℝ)])

/-- A map of `KTopology` given by a map of `ℝ` fixing `K` pointwise, after a homeomorphism of `ℝ`
whose inverse fixes `K` pointwise, is continuous. -/
theorem continuous_conj (h : ℝ ≃ₜ ℝ) (hK : ∀ x ∈ KTopology.kSet, h.symm x = x) :
    Continuous (fun y : KTopology ↦ KTopology.toReal.symm (h (KTopology.toReal y))) := by
  rw [continuous_def]
  intro s hs
  obtain ⟨U, hU, B, hB, rfl⟩ := KTopology.isOpen_iff.1 hs
  refine KTopology.isOpen_iff.2 ⟨h ⁻¹' U, hU.preimage h.continuous, h ⁻¹' B, fun x hx ↦ ?_, rfl⟩
  have hx' : h x ∈ KTopology.kSet := hB hx
  have := hK _ hx'
  rw [h.symm_apply_apply] at this
  rw [this]; exact hx'

/-- The autohomeomorphism of `KTopology` given by `hinge a c`, for `1 ≤ a` and `0 < c`. -/
def homeo (a c : ℝ) (ha : 1 ≤ a) (hc : 0 < c) : KTopology ≃ₜ KTopology where
  toFun y := KTopology.toReal.symm (hinge a c (KTopology.toReal y))
  invFun y := KTopology.toReal.symm (hinge a c⁻¹ (KTopology.toReal y))
  left_inv y := hinge_hinge hc (KTopology.toReal y)
  right_inv y := by
    have := hinge_hinge (inv_pos.2 hc) (a := a) (KTopology.toReal y)
    rw [inv_inv] at this
    exact this
  continuous_toFun := by
    let h : ℝ ≃ₜ ℝ :=
      { toFun := hinge a c, invFun := hinge a c⁻¹, left_inv := hinge_hinge hc
        right_inv := fun x ↦ by simpa using hinge_hinge (inv_pos.2 hc) x
        continuous_toFun := continuous_hinge a c, continuous_invFun := continuous_hinge a c⁻¹ }
    exact continuous_conj h fun x hx ↦ hinge_of_le ((le_one_of_mem_kSet hx).trans ha)
  continuous_invFun := by
    let h : ℝ ≃ₜ ℝ :=
      { toFun := hinge a c⁻¹, invFun := hinge a c
        left_inv := fun x ↦ by simpa using hinge_hinge (inv_pos.2 hc) x
        right_inv := hinge_hinge hc
        continuous_toFun := continuous_hinge a c⁻¹, continuous_invFun := continuous_hinge a c }
    exact continuous_conj h fun x hx ↦ hinge_of_le ((le_one_of_mem_kSet hx).trans ha)

theorem toReal_homeo (a c : ℝ) (ha : 1 ≤ a) (hc : 0 < c) (y : KTopology) :
    KTopology.toReal (homeo a c ha hc y) = hinge a c (KTopology.toReal y) := rfl

end KHinge

/-- The K-topology does not have a countable homeomorphism group. -/
theorem kTopology_not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup KTopology := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun c : ℝ ↦ KHinge.homeo 2 (Real.exp c) (by norm_num) (Real.exp_pos c))
    fun c d hcd ↦ Real.exp_injective ?_
  have h : KHinge.hinge 2 (Real.exp c) 3 = KHinge.hinge 2 (Real.exp d) 3 :=
    congrArg (fun k : KTopology ≃ₜ KTopology ↦ KTopology.toReal (k (KTopology.toReal.symm 3))) hcd
  rw [KHinge.hinge_of_ge (by norm_num), KHinge.hinge_of_ge (by norm_num)] at h
  linarith

/-- The K-topology does not have an abelian homeomorphism group. -/
theorem kTopology_not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup KTopology := by
  intro hab
  have h : KHinge.hinge 2 2 (KHinge.hinge 1 2 2) = KHinge.hinge 1 2 (KHinge.hinge 2 2 2) :=
    congrArg (fun k : KTopology ≃ₜ KTopology ↦ KTopology.toReal (k (KTopology.toReal.symm 2)))
      (hab.out (KHinge.homeo 1 2 le_rfl two_pos) (KHinge.homeo 2 2 (by norm_num) two_pos))
  norm_num [KHinge.hinge] at h

/-! ### The long ray -/

namespace LongRaySlide

/-- The order automorphism `t ↦ t ^ s` of `[0, 1)`, for `s > 0`. -/
def icoPow (s : ℝ) (hs : 0 < s) : Ico (0 : ℝ) 1 ≃o Ico (0 : ℝ) 1 where
  toFun t := ⟨t.val ^ s, Real.rpow_nonneg t.property.1 s,
    Real.rpow_lt_one t.property.1 t.property.2 hs⟩
  invFun t := ⟨t.val ^ s⁻¹, Real.rpow_nonneg t.property.1 _,
    Real.rpow_lt_one t.property.1 t.property.2 (inv_pos.2 hs)⟩
  left_inv t := Subtype.ext (Real.rpow_rpow_inv t.property.1 hs.ne')
  right_inv t := Subtype.ext (Real.rpow_inv_rpow t.property.1 hs.ne')
  map_rel_iff' {t u} := Real.rpow_le_rpow_iff t.property.1 u.property.1 hs

/-- Apply an order automorphism of `[0, 1)` in every segment of the long ray. -/
def lexMap (e : Ico (0 : ℝ) 1 ≃o Ico (0 : ℝ) 1) : LongRay ≃o LongRay where
  toFun x := toLex ((ofLex x).1, e (ofLex x).2)
  invFun x := toLex ((ofLex x).1, e.symm (ofLex x).2)
  left_inv x := by simp
  right_inv x := by simp
  map_rel_iff' {x y} := by simp [Prod.Lex.le_iff]

end LongRaySlide

/-- The long ray does not have a countable homeomorphism group. -/
theorem longRay_not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup LongRay := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun c : ℝ ↦
      (LongRaySlide.lexMap (LongRaySlide.icoPow (Real.exp c) (Real.exp_pos c))).toHomeomorph)
    fun c d hcd ↦ Real.exp_injective ?_
  let x : LongRay := toLex ((ofLex (⊥ : LongRay)).1, icoHalf)
  have h := congrArg (fun k : LongRay ≃ₜ LongRay ↦ ((ofLex (k x)).2 : ℝ)) hcd
  change (1 / 2 : ℝ) ^ Real.exp c = (1 / 2 : ℝ) ^ Real.exp d at h
  exact (Real.rpow_right_inj (by norm_num) (by norm_num)).1 h

/-! ### The metric fan -/

namespace FanPerm

open MetricFan

open scoped Classical in
/-- Permute the points of the first spine of the metric fan by `p`, fixing everything else. -/
def toFun (p : Equiv.Perm ℕ) (x : MetricFan) : MetricFan :=
  if h : ∃ n, x = pt 0 n then pt 0 (p h.choose) else x

theorem toFun_pt_zero (p : Equiv.Perm ℕ) (n : ℕ) : toFun p (pt 0 n) = pt 0 (p n) := by
  have h : ∃ k, pt 0 n = pt 0 k := ⟨n, rfl⟩
  have hk := (pt_inj.1 h.choose_spec).2
  rw [toFun, dite_eq_left_of_eq_true (eq_true h)]
  exact congrArg (fun k ↦ pt 0 (p k)) hk.symm

theorem toFun_of_ne (p : Equiv.Perm ℕ) {x : MetricFan} (hx : ∀ n, x ≠ pt 0 n) :
    toFun p x = x :=
  by rw [toFun, dite_eq_right_of_eq_false (eq_false (not_exists.2 hx))]

theorem toFun_vertex (p : Equiv.Perm ℕ) : toFun p vertex = vertex :=
  toFun_of_ne p fun n h ↦ pt_ne_vertex 0 n h.symm

theorem toFun_pt_of_ne (p : Equiv.Perm ℕ) {m : ℕ} (hm : m ≠ 0) (n : ℕ) :
    toFun p (pt m n) = pt m n :=
  toFun_of_ne p fun _ h ↦ hm (pt_inj.1 h).1

theorem toFun_toFun (p : Equiv.Perm ℕ) (x : MetricFan) : toFun p.symm (toFun p x) = x := by
  rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
  · rw [toFun_vertex, toFun_vertex]
  · rcases eq_or_ne m 0 with rfl | hm
    · rw [toFun_pt_zero, toFun_pt_zero, Equiv.symm_apply_apply]
    · rw [toFun_pt_of_ne p hm, toFun_pt_of_ne _ hm]

theorem continuous_toFun (p : Equiv.Perm ℕ) : Continuous (toFun p) := by
  rw [continuous_def]
  intro s hs
  rw [isOpen_iff] at hs ⊢
  intro hv
  rw [mem_preimage, toFun_vertex] at hv
  obtain ⟨N, hN⟩ := hs hv
  refine ⟨N + 1, fun m n hm ↦ ?_⟩
  rw [mem_preimage, toFun_pt_of_ne p (by omega)]
  exact hN m n (by omega)

/-- The autohomeomorphism of the metric fan permuting the first spine by `p`. -/
def homeo (p : Equiv.Perm ℕ) : MetricFan ≃ₜ MetricFan where
  toFun := toFun p
  invFun := toFun p.symm
  left_inv := toFun_toFun p
  right_inv x := by simpa using toFun_toFun p.symm x
  continuous_toFun := continuous_toFun p
  continuous_invFun := continuous_toFun p.symm

theorem homeo_iterate_pt_zero (p : Equiv.Perm ℕ) (n k : ℕ) :
    (homeo p : MetricFan → MetricFan)^[n] (pt 0 k) = pt 0 ((p : ℕ → ℕ)^[n] k) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply', ih, iterate_succ_apply']
    exact toFun_pt_zero p _

/-- The permutation of `ℕ` corresponding to `n ↦ n + 1` on `ℤ`. -/
def shift : Equiv.Perm ℕ :=
  (Equiv.intEquivNat.symm.trans (Equiv.addRight (1 : ℤ))).trans Equiv.intEquivNat

theorem shift_apply (k : ℕ) :
    Equiv.intEquivNat.symm (shift k) = Equiv.intEquivNat.symm k + 1 := by
  simp [shift]

theorem shift_iterate (n k : ℕ) :
    Equiv.intEquivNat.symm ((shift : ℕ → ℕ)^[n] k) = Equiv.intEquivNat.symm k + n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply', shift_apply, ih]
    push_cast; ring

end FanPerm

/-- The metric fan does not have a finite homeomorphism group. -/
theorem metricFan_not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MetricFan := by
  refine not_finiteHomeomorphismGroup_of_injective
    (fun n : ℕ ↦ FanPerm.homeo (Equiv.swap 0 (n + 1))) fun n k hnk ↦ ?_
  have h := congrArg (fun f : MetricFan ≃ₜ MetricFan ↦ f (MetricFan.pt 0 0)) hnk
  change FanPerm.toFun (Equiv.swap 0 (n + 1)) (MetricFan.pt 0 0) =
    FanPerm.toFun (Equiv.swap 0 (k + 1)) (MetricFan.pt 0 0) at h
  rw [FanPerm.toFun_pt_zero, FanPerm.toFun_pt_zero, MetricFan.pt_inj] at h
  simpa using h.2

/-- The metric fan does not have a torsion homeomorphism group. -/
theorem metricFan_not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup MetricFan := by
  refine not_torsionHomeomorphismGroup_of (FanPerm.homeo FanPerm.shift) (MetricFan.pt 0 0)
    fun n hn h ↦ ?_
  rw [FanPerm.homeo_iterate_pt_zero, MetricFan.pt_inj] at h
  have := FanPerm.shift_iterate n 0
  rw [h.2] at this
  omega

end TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

end
end
end _Consolidated_020

-- Source: SubsequentialSplit.lean
section _Consolidated_021

/-!
# Splitting infinite clopen sets under subsequential completeness

Inside any infinite clopen set, extract disjoint nonempty clopen sets. The subsequential
completeness property gives a clopen closure of infinitely many even-indexed members.
The odd-indexed members lie outside the closure, so the two pieces are both infinite.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.SubsequentialSplit

variable {K : Type*} [TopologicalSpace K] [T2Space K] [ZeroDimensionalSpace K]

private theorem exists_clopens (U : Set K) (ho : IsOpen U) (hi : U.Infinite) :
    ∃ C : ℕ → Set K, (∀ n, IsClopen (C n)) ∧ (∀ n, (C n).Nonempty) ∧
      (∀ n, C n ⊆ U) ∧ Pairwise (fun m n => Disjoint (C m) (C n)) := by
  let : Infinite U := hi.to_subtype
  obtain ⟨W, hWi, hWo, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint U
  choose x hx using fun n => (hWi n).nonempty
  choose C hC hxC hCW using fun n =>
    exists_isClopen_mem_of_isOpen (ho.isOpenMap_subtypeVal _ (hWo n))
      (mem_image_of_mem Subtype.val (hx n))
  refine ⟨C, hC, fun n => ⟨(x n).val, hxC n⟩, ?_, ?_⟩
  · intro n y hy
    obtain ⟨z, -, rfl⟩ := hCW n hy
    exact z.property
  · intro m n h
    exact (disjoint_image_of_injective Subtype.val_injective (hd h)).mono (hCW m) (hCW n)

/-- An infinite clopen set in a zero-dimensional Hausdorff space with subsequential
completeness splits into two infinite clopen pieces. -/
theorem exists_split
    (hscp : ∀ S : ℕ → Set K, (∀ n, IsClopen (S n)) →
      Pairwise (fun m n => Disjoint (S m) (S n)) →
      ∃ M : Set ℕ, M.Infinite ∧ IsOpen (closure (⋃ n ∈ M, S n)))
    (U : Set K) (hU : IsClopen U) (hUi : U.Infinite) :
    ∃ V : Set K, IsClopen V ∧ V ⊆ U ∧ V.Infinite ∧ (U \ V).Infinite := by
  obtain ⟨C, hC, hne, hCU, hd⟩ := exists_clopens U hU.isOpen hUi
  choose x hx using hne
  have hinj : Injective x := fun i j he => hd.eq (not_disjoint_iff.mpr ⟨x i, hx i, he ▸ hx j⟩)
  obtain ⟨M, hMi, hMo⟩ := hscp (fun n => C (2 * n)) (fun n => hC _) (by
    intro m n h
    exact hd (by omega))
  let E := ⋃ n ∈ M, C (2 * n)
  have hEU : E ⊆ U := iUnion₂_subset fun n _ => hCU _
  refine ⟨closure E, ⟨isClosed_closure, hMo⟩, closure_minimal hEU hU.isClosed, ?_, ?_⟩
  · have he : Injective (fun n : ℕ => x (2 * n)) := hinj.comp (fun i j h => by omega)
    apply (hMi.image he.injOn).mono
    rintro _ ⟨n, hn, rfl⟩
    exact subset_closure (mem_iUnion₂.mpr ⟨n, hn, hx _⟩)
  · have ho : Injective (fun n : ℕ => x (2 * n + 1)) :=
      hinj.comp (fun i j h => by omega)
    apply (infinite_range_of_injective ho).mono
    rintro _ ⟨n, rfl⟩
    refine ⟨hCU _ (hx _), fun hz => ?_⟩
    have hEO : E ⊆ (C (2 * n + 1))ᶜ := by
      apply iUnion₂_subset
      intro i _
      exact Set.disjoint_left.mp (hd (show 2 * i ≠ 2 * n + 1 by omega))
    exact closure_minimal hEO (hC _).isOpen.isClosed_compl hz (hx _)

end TopologyByExample.OpenProblems.Solutions.SubsequentialSplit

end
end _Consolidated_021

-- Source: TbeOp0023/LogicRefinement.lean
section _Consolidated_022

/-!
# Polish refinements for actions on spaces of structures

One can make countably many closed sets clopen while preserving continuity of a group
action, provided the group permutes the sets and each translation of an index is locally
constant in the group variable. This applies to families indexed by finite tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.LogicRefinement

variable {X G I : Type*} [t : TopologicalSpace X] [TopologicalSpace G]

/-- Joint continuity of an action in a specified topology on the space acted on. -/
def Joint (act : G → X → X) (u : TopologicalSpace X) : Prop :=
  letI := u
  Continuous (uncurry act)

private theorem weaker {act : G → X → X} {u : TopologicalSpace X} (h : Joint act u)
    (htu : t ≤ u) : @Continuous _ _ (@instTopologicalSpaceProd G X _ t) u (uncurry act) := by
  have hid : Continuous[t, u] (id : X → X) := continuous_id_iff_le.mpr htu
  exact @Continuous.comp _ _ _ (@instTopologicalSpaceProd G X _ t)
    (@instTopologicalSpaceProd G X _ u) u id (uncurry act) h
    (@Continuous.prodMk G X _ _ u (@instTopologicalSpaceProd G X _ t) Prod.fst Prod.snd
      (@continuous_fst G X _ t)
      (@Continuous.comp _ _ _ (@instTopologicalSpaceProd G X _ t) t u _ _ hid
        (@continuous_snd G X _ t)))

/-- Take a common Polish refinement preserving joint continuity. -/
theorem combine [PolishSpace X] [Countable I] {act : G → X → X} (h : Joint act t)
    (u : I → TopologicalSpace X) (hle : ∀ i, u i ≤ t)
    (hp : ∀ i, @PolishSpace X (u i)) (ha : ∀ i, Joint act (u i)) :
    ∃ v : TopologicalSpace X, v ≤ t ∧ @PolishSpace X v ∧ Joint act v ∧ ∀ i, v ≤ u i := by
  let a := fun i : Option I => i.elim t u
  have hv : ∀ i, Joint act (a i) := Option.forall.mpr ⟨h, ha⟩
  refine ⟨⨅ i, a i, iInf_le a none, PolishSpace.iInf ⟨none, Option.forall.mpr ⟨le_rfl, hle⟩⟩
    (Option.forall.mpr ⟨‹PolishSpace X›, hp⟩), ?_, fun i => iInf_le a (some i)⟩
  let := ⨅ i, a i
  exact continuous_iInf_rng.mpr fun i => weaker (hv i) (iInf_le a i)

omit [TopologicalSpace G] in
/-- Split the space along a closed set. Continuity into the split space amounts to ordinary
continuity together with clopenness of the preimage. -/
private theorem split [PolishSpace X] {s : Set X} (hs : IsClosed s) :
    ∃ u : TopologicalSpace X, u ≤ t ∧ @PolishSpace X u ∧ @IsClopen X u s ∧
      ∀ (f : G × X → X) (v : TopologicalSpace (G × X)), Continuous[v, t] f →
        @IsClopen _ v (f ⁻¹' s) → Continuous[v, u] f := by
  classical
  let e : s ⊕ (sᶜ : Set X) ≃ X := Equiv.Set.sumCompl s
  have := hs.polishSpace
  have := hs.isOpen_compl.polishSpace
  let u := coinduced e instTopologicalSpaceSum
  let := t
  have le : u ≤ t := by
    rw [← continuous_iff_coinduced_le]
    exact continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩
  refine ⟨u, le, ?_, ⟨hs.mono le, ?_⟩, ?_⟩
  · unfold u
    rw [← e.induced_symm]
    exact e.symm.polishSpace_induced
  · rw [isOpen_coinduced, isOpen_sum_iff]
    simp [preimage_preimage, e]
  intro f v hf hfs
  let := v
  rw [continuous_def]
  intro b hb
  rw [isOpen_coinduced, isOpen_sum_iff] at hb
  obtain ⟨b₁, h₁, hb₁⟩ := isOpen_induced_iff.mp hb.1
  obtain ⟨b₂, h₂, hb₂⟩ := isOpen_induced_iff.mp hb.2
  have eq : b = (b₁ ∩ s) ∪ (b₂ ∩ sᶜ) := by
    ext x
    by_cases hx : x ∈ s
    · simpa [hx, e, iff_comm] using Set.ext_iff.mp hb₁ ⟨x, hx⟩
    · simpa [hx, e, iff_comm] using Set.ext_iff.mp hb₂ ⟨x, hx⟩
  rw [eq, preimage_union, preimage_inter, preimage_inter, preimage_compl]
  exact ((h₁.preimage hf).inter hfs.2).union ((h₂.preimage hf).inter hfs.1.isOpen_compl)

private theorem open_action {s : I → Set X} {act : G → X → X}
    (move : G → I → I) (hmove : ∀ g i, ∀ᶠ g' in 𝓝 g, move g' i = move g i)
    (heq : ∀ g i x, act g x ∈ s i ↔ x ∈ s (move g i))
    (hs : ∀ i, IsOpen (s i)) (i : I) : IsOpen (uncurry act ⁻¹' s i) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro ⟨g, x⟩ hx
  have h₁ := (continuous_fst : Continuous (Prod.fst : G × X → G)).continuousAt
    (x := (g, x)) (hmove g i)
  have h₂ := (hs (move g i)).mem_nhds ((heq g i x).mp hx)
  have h₃ := (continuous_snd : Continuous (Prod.snd : G × X → X)).continuousAt
    (x := (g, x)) h₂
  exact Filter.mem_of_superset (Filter.inter_mem h₁ h₃) fun ⟨a, b⟩ ⟨ha, hb⟩ =>
    (heq a i b).mpr (by rw [show move a i = move g i from ha]; exact hb)

/-- Make an equivariant family of closed sets clopen without losing joint continuity. -/
theorem refineClosed [PolishSpace X] [Countable I] {act : G → X → X}
    (s : I → Set X) (hs : ∀ i, IsClosed (s i)) (h : Joint act t)
    (move : G → I → I) (hmove : ∀ g i, ∀ᶠ g' in 𝓝 g, move g' i = move g i)
    (heq : ∀ g i x, act g x ∈ s i ↔ x ∈ s (move g i)) :
    ∃ v : TopologicalSpace X, v ≤ t ∧ @PolishSpace X v ∧ Joint act v ∧
      ∀ i, @IsClopen X v (s i) := by
  choose u hle hp hc hi using fun i => split (G := G) (hs i)
  let a := fun i : Option I => i.elim t u
  let v := ⨅ i, a i
  have le : v ≤ t := iInf_le a none
  have cv : ∀ i, @IsClopen X v (s i) := by
    intro i
    have l : v ≤ u i := iInf_le a (some i)
    exact ⟨(hc i).1.mono l, (hc i).2.mono l⟩
  refine ⟨v, le, PolishSpace.iInf ⟨none, Option.forall.mpr ⟨le_rfl, hle⟩⟩
    (Option.forall.mpr ⟨‹@PolishSpace X t›, hp⟩), ?_, cv⟩
  have hw := weaker h le
  apply (continuous_iInf_rng (t₂ := a)).mpr
  rintro (_ | i)
  · exact hw
  apply hi i _ _ hw
  refine ⟨isOpen_compl_iff.mp ?_, open_action (t := v) move hmove heq (fun j => (cv j).2) i⟩
  rw [← preimage_compl]
  exact open_action (t := v) (s := fun j => (s j)ᶜ) move hmove
    (fun g j x => not_congr (heq g j x)) (fun j => (cv j).1.isOpen_compl) i

end TopologyByExample.LogicRefinement

end
end _Consolidated_022

-- Source: TbeOp0265/PSpaceLift.lean
section _Consolidated_023

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.DowVanMillEDDowker.PSpaceLift`
-/

end _Consolidated_023

-- Source: TbeOp0265/RegularOpenStone.lean
section _Consolidated_024

/-!
# Compatibility shim

Re-exports `TopologyByExample.Spaces.DowVanMillEDDowker.RegularOpenStone`
-/

end _Consolidated_024

-- Source: TbeOp0276/MultiRecursion.lean
section _Consolidated_025

/-!
# A continuum-length recursion for several filters at once

This generalises the library's continuum-length linked-family recursion
(`TopologyByExample.Theorems.LinkedFilterRecursion`) from one filter to a finite family of filters
`F : Fin n → Filter α` sharing one linked matrix and one pool of columns. A *requirement* is an
arbitrary datum; the programme supplies a monotone predicate saying when a family of filters has
handled a requirement, together with a step lemma: any family that is independent on a nonempty set
`K` of columns can be strengthened, coordinatewise, so as to handle a given requirement while
remaining independent on `K` minus finitely many columns. Each proper initial segment of the
recursion consumes fewer than continuum many columns, so the recursion runs through all continuum
many stages without any regularity assumption on the continuum.

The structure of the recursion, and the proofs, are adapted from the single-filter version in
`TopologyByExample.Theorems.LinkedFilterRecursion` (a file written by Codex, OpenAI's AI model,
under the direction of David R. MacIver) and follow it closely.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.LinkedFilters

/-- The data retained after one stage of the multi-filter recursion. -/
structure MultiStage (n : ℕ) (ι α : Type) where
  /-- The filters after resolving this stage's requirement. -/
  filter : Fin n → Filter α
  /-- The finitely many columns consumed at this stage. -/
  spent : Finset ι

/-- The matrix, initial filter, requirements and step lemma of a multi-filter recursion. -/
structure MultiProgramme (n : ℕ) (ι α R : Type) where
  /-- The linked matrix. -/
  matrix : ι → ι → ℕ → Set α
  /-- The starting filter of every coordinate. -/
  initial : Filter α
  /-- All columns are initially independent. -/
  independent : Independent matrix initial univ
  /-- There are continuum many available columns. -/
  cardinal : #ι = 𝔠
  /-- The requirement assigned to each stage. -/
  requirement : Stage → R
  /-- When a family of filters has handled a requirement. -/
  handled : R → (Fin n → Filter α) → Prop
  /-- Handling survives strengthening every coordinate. -/
  handled_mono : ∀ r F G, handled r F → (∀ k, G k ≤ F k) → handled r G
  /-- Each requirement can be handled at the cost of finitely many columns. -/
  step : ∀ (r : R) (F : Fin n → Filter α) (K : Set ι), (∀ k, Independent matrix (F k) K) →
    K.Nonempty → ∃ G : Fin n → Filter α, ∃ D : Finset ι, (∀ k, G k ≤ F k) ∧ (D : Set ι) ⊆ K ∧
      (∀ k, Independent matrix (G k) (K \ D)) ∧ handled r G

variable {n : ℕ} {ι α R : Type}

/-- The columns consumed strictly before the current stage. -/
def multiUsedBefore {a : Stage} (old : Iio a → MultiStage n ι α) : Set ι :=
  ⋃ b : Iio a, ((old b).spent : Set ι)

/-- Finitely many columns per earlier stage cannot exhaust continuum many columns. -/
theorem multi_available_nonempty (hι : #ι = 𝔠) {a : Stage} (old : Iio a → MultiStage n ι α) :
    (multiUsedBefore old)ᶜ.Nonempty := by
  have hb : #(multiUsedBefore old) ≤ #(Iio a) * ℵ₀ :=
    (mk_iUnion_le (fun b : Iio a ↦ ((old b).spent : Set ι))).trans
      (by gcongr; exact ciSup_le' fun _ ↦ mk_le_aleph0)
  have hsmall : #(multiUsedBefore old) < 𝔠 := hb.trans_lt
    (mul_lt_of_lt aleph0_le_continuum (BernsteinRecursion.cardinal_initial a)
      aleph0_lt_continuum)
  obtain ⟨x, _, hx⟩ := BernsteinRecursion.exists_outside
    (C := (univ : Set ι)) (by simpa using hι) hsmall
  exact ⟨x, hx⟩

/-- The invariants needed from an earlier history. -/
structure MultiGoodHistory (p : MultiProgramme n ι α R) {a : Stage}
    (old : Iio a → MultiStage n ι α) : Prop where
  /-- Every earlier filter extends the initial filter. -/
  extends_initial : ∀ b k, (old b).filter k ≤ p.initial
  /-- Later filters extend earlier filters. -/
  antitone : ∀ b c, b ≤ c → ∀ k, (old c).filter k ≤ (old b).filter k
  /-- Every earlier filter supports all columns still available now. -/
  independent : ∀ b k, Independent p.matrix ((old b).filter k) (multiUsedBefore old)ᶜ

/-- The filter generated, in one coordinate, by the initial filter and the earlier chain. -/
def multiPastFilter (p : MultiProgramme n ι α R) {a : Stage} (old : Iio a → MultiStage n ι α)
    (k : Fin n) : Filter α :=
  ⨅ b : Option (Iio a), b.elim p.initial (fun b ↦ (old b).filter k)

/-- In each coordinate the earlier filters and the initial filter form a directed family. -/
theorem MultiGoodHistory.directed {p : MultiProgramme n ι α R} {a : Stage}
    {old : Iio a → MultiStage n ι α} (h : MultiGoodHistory p old) (k : Fin n) :
    Directed (· ≥ ·) (fun b : Option (Iio a) ↦
      b.elim p.initial (fun b ↦ (old b).filter k)) := by
  intro b c
  cases b with
  | none =>
    cases c with
    | none => exact ⟨none, le_rfl, le_rfl⟩
    | some c => exact ⟨some c, h.extends_initial c k, le_rfl⟩
  | some b =>
    cases c with
    | none => exact ⟨some b, le_rfl, h.extends_initial b k⟩
    | some c =>
      rcases le_total b c with hbc | hcb
      · exact ⟨some c, h.antitone b c hbc k, le_rfl⟩
      · exact ⟨some b, le_rfl, h.antitone c b hcb k⟩

/-- The filters at the start of a stage support every unconsumed column. -/
theorem MultiGoodHistory.past_independent {p : MultiProgramme n ι α R} {a : Stage}
    {old : Iio a → MultiStage n ι α} (h : MultiGoodHistory p old) (k : Fin n) :
    Independent p.matrix (multiPastFilter p old k) (multiUsedBefore old)ᶜ := by
  apply Independent.iInf _ (h.directed k)
  intro b
  cases b with
  | none => exact p.independent.restrict (subset_univ _)
  | some b => exact h.independent b k

/-- The guarantees supplied by one completed stage. -/
structure MultiStepProperty (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) (d : MultiStage n ι α) : Prop where
  /-- The new filters extend the initial one. -/
  extends_initial : ∀ k, d.filter k ≤ p.initial
  /-- The new filters extend every earlier filter. -/
  extends_past : ∀ b k, d.filter k ≤ (old b).filter k
  /-- All remaining columns are independent. -/
  independent : ∀ k, Independent p.matrix (d.filter k) (multiUsedBefore old ∪ d.spent)ᶜ
  /-- The current requirement has been resolved. -/
  handled : p.handled (p.requirement a) d.filter

/-- A valid earlier history can always be extended through its next requirement. -/
theorem MultiProgramme.exists_step (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) (h : MultiGoodHistory p old) :
    ∃ d : MultiStage n ι α, MultiStepProperty p a old d := by
  obtain ⟨G, D, hGF, _, hG, hU⟩ := p.step (p.requirement a) (multiPastFilter p old)
    _ h.past_independent (multi_available_nonempty p.cardinal old)
  refine ⟨⟨G, D⟩, ⟨fun k ↦ (hGF k).trans (iInf_le _ none),
    fun b k ↦ (hGF k).trans (iInf_le _ (some b)), fun k ↦ ?_, hU⟩⟩
  simpa only [sdiff_eq, compl_union] using hG k

/-- One recursion step; the fallback is unused on the constructed valid history. -/
def MultiProgramme.stepData (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) : MultiStage n ι α := by
  classical
  exact if h : MultiGoodHistory p old then (p.exists_step a old h).choose
    else ⟨fun _ ↦ p.initial, ∅⟩

/-- A valid input history receives the promised extension. -/
theorem MultiProgramme.stepData_spec (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) (h : MultiGoodHistory p old) :
    MultiStepProperty p a old (p.stepData a old) := by
  simpa only [MultiProgramme.stepData, dite_eq_left h] using (p.exists_step a old h).choose_spec

/-- The actual continuum-length sequence of filter extensions. -/
def MultiProgramme.stages (p : MultiProgramme n ι α R) : Stage → MultiStage n ι α :=
  wellFounded_lt.fix fun a old ↦ p.stepData a (fun b : Iio a ↦ old b b.property)

/-- The recursion equation at one stage. -/
theorem MultiProgramme.stages_eq (p : MultiProgramme n ι α R) (a : Stage) :
    p.stages a = p.stepData a (fun b : Iio a ↦ p.stages b) := by
  rw [MultiProgramme.stages, WellFounded.fix_eq]

/-- Every stage satisfies its extension, independence and requirement invariants. -/
theorem MultiProgramme.stages_spec (p : MultiProgramme n ι α R) (a : Stage) :
    MultiStepProperty p a (fun b : Iio a ↦ p.stages b) (p.stages a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage → Stage → Prop)).induction with
  | h a ih =>
    have hh : MultiGoodHistory p (fun b : Iio a ↦ p.stages b) := by
      constructor
      · intro b
        exact (ih b b.property).extends_initial
      · intro b c hbc k
        rcases lt_or_eq_of_le hbc with hbc | rfl
        · exact (ih c c.property).extends_past ⟨b, hbc⟩ k
        · exact le_rfl
      · intro b k
        apply ((ih b b.property).independent k).restrict
        intro x hx hbad
        rcases hbad with hbad | hbad
        · obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          have hca : (c.val : Stage) < a :=
            lt_trans (show (c.val : Stage) < b.val from c.property) b.property
          exact hx (mem_iUnion.mpr ⟨⟨c, hca⟩, hc⟩)
        · exact hx (mem_iUnion.mpr ⟨b, hbad⟩)
    rw [p.stages_eq a]
    exact p.stepData_spec a _ hh

/-- In each coordinate the filters form an antitone sequence. -/
theorem MultiProgramme.stages_antitone (p : MultiProgramme n ι α R) (k : Fin n) :
    Antitone (fun a ↦ (p.stages a).filter k) := by
  intro a b hab
  rcases lt_or_eq_of_le hab with hab | rfl
  · exact (p.stages_spec b).extends_past ⟨a, hab⟩ k
  · exact le_rfl

/-- The final filters are generated by all stages. -/
def MultiProgramme.result (p : MultiProgramme n ι α R) (k : Fin n) : Filter α :=
  ⨅ a, (p.stages a).filter k

/-- Each final filter is proper. -/
theorem MultiProgramme.result_neBot (p : MultiProgramme n ι α R) (k : Fin n) :
    NeBot (p.result k) := by
  apply iInf_neBot_of_directed' (p.stages_antitone k).directed_ge
  intro a
  exact ((p.stages_spec a).independent k).neBot

/-- Each final filter extends the initial filter. -/
theorem MultiProgramme.result_le_initial (p : MultiProgramme n ι α R) (k : Fin n) :
    p.result k ≤ p.initial :=
  (iInf_le _ (Classical.arbitrary Stage)).trans ((p.stages_spec _).extends_initial k)

/-- Every scheduled requirement is handled by the final filters. -/
theorem MultiProgramme.result_handles (p : MultiProgramme n ι α R) (a : Stage) :
    p.handled (p.requirement a) p.result :=
  p.handled_mono _ _ _ (p.stages_spec a).handled fun k ↦ iInf_le (fun a ↦ (p.stages a).filter k) a

end TopologyByExample.OpenProblems.Solutions.TbeOp0276

end
end _Consolidated_025

-- Source: TbeOp0328/Cardinality.lean
section _Consolidated_026

/-!
# Few elements are algebraic over a small subfield

If `S` is a subset of a field of characteristic zero with fewer than continuum many elements,
then fewer than continuum many elements are algebraic over the subalgebra generated by `S`.

This is a cardinality lemma for the transfinite construction of a totally disconnected
topological field that is not zero-dimensional (TBE-OP-0328).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- Fewer than `𝔠` elements of a field are algebraic over the `ℚ`-subalgebra generated by a set
of fewer than `𝔠` elements. -/
theorem mk_setOf_not_transcendental_lt {E : Type} [Field E] [Algebra ℚ E] {S : Set E}
    (hS : #S < 𝔠) : #{x : E | ¬ Transcendental (Algebra.adjoin ℚ S) x} < 𝔠 := by
  set F := IntermediateField.adjoin ℚ S
  have hF : #F < 𝔠 := by
    refine (IntermediateField.cardinalMk_adjoin_le ℚ S).trans_lt ?_
    simp only [Cardinal.mkRat, max_lt_iff]
    exact ⟨⟨aleph0_lt_continuum, hS⟩, aleph0_lt_continuum⟩
  have hC : #(algebraicClosure F E) < 𝔠 :=
    (Algebra.IsAlgebraic.cardinalMk_le_max F (algebraicClosure F E)).trans_lt
      (max_lt hF aleph0_lt_continuum)
  refine lt_of_le_of_lt ?_ hC
  refine Cardinal.mk_le_of_injective (f := fun x => (⟨x.val, ?_⟩ : algebraicClosure F E)) ?_
  · have hx : ¬ Transcendental F x.val := by
      rw [IntermediateField.transcendental_adjoin_iff]; exact x.property
    exact mem_algebraicClosure_iff.mpr (not_not.mp hx)
  · intro x y h
    exact Subtype.ext (congrArg Subtype.val h :)

/-- There are elements outside any given set of fewer than `𝔠` reals that are transcendental over
a given small set of reals. -/
theorem exists_transcendental_real_notMem {S Z : Set ℝ} (hS : #S < 𝔠) (hZ : #Z < 𝔠)
    {I : Set ℝ} (hI : #I = 𝔠) :
    ∃ a ∈ I, a ∉ Z ∧ Transcendental (Algebra.adjoin ℚ S) a := by
  by_contra! h
  have hsub : I ⊆ Z ∪ {x : ℝ | ¬ Transcendental (Algebra.adjoin ℚ S) x} := by
    intro a ha
    by_cases hz : a ∈ Z
    · exact Or.inl hz
    · exact Or.inr (h a ha hz)
  have := (Cardinal.mk_le_mk_of_subset hsub).trans (Cardinal.mk_union_le _ _)
  rw [hI] at this
  exact this.not_gt (add_lt_of_lt (aleph0_le_continuum) hZ (mk_setOf_not_transcendental_lt hS))

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end
end _Consolidated_026

-- Source: TbeOp1059/Basic.lean
section _Consolidated_027

/-!
# Shared definitions for the condensation counterexample

The set of eventually-false binary sequences, and nowhere separability of a space. These are
shared by the files that build a locally compact space condensing onto a separable space but not
onto a separable compact space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- The binary sequences that are eventually `false`. -/
def evZero : Set (ℕ → Bool) := {s | ∃ N, ∀ i, N ≤ i → s i = false}

/-- A space is nowhere separable if no nonempty open subset of it is separable. -/
def NowhereSeparable (K : Type*) [TopologicalSpace K] : Prop :=
  ∀ V : Set K, IsOpen V → V.Nonempty → ¬ IsSeparable V

end TopologyByExample.OpenProblems.Solutions.TbeOp1059

end
end _Consolidated_027
