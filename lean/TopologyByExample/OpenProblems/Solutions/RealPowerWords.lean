/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.RealPowerDiagonal
public import Mathlib.Algebra.Group.Subgroup.Pointwise

/-!
# Metrizable subspaces cannot generate the real power of weight ℵ₁

Each length of signed words in a metrizable generating set is parametrized by a
first-countable space of weight at most ℵ₁. The coordinate diagonal misses a point
of the product simultaneously for all word lengths.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Cardinal Function TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.RealPowerWords
open RealPowerDiagonal RealPowerBasis

/-- A basis of size at most ℵ₁. -/
def SmallBasis (X : Type) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ ℵ₁

/-- Products preserve the bound on the basis cardinality. -/
theorem SmallBasis.prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : SmallBasis X) (hY : SmallBasis Y) : SmallBasis (X × Y) := by
  obtain ⟨B, hb, hB⟩ := hX
  obtain ⟨C, hc, hC⟩ := hY
  exact ⟨_, hb.prod hc, mk_image2_le.trans
    ((mul_le_mul' hB hC).trans (Cardinal.mul_eq_self aleph0_lt_aleph_one.le).le)⟩

/-- Second-countable spaces satisfy the same bound. -/
theorem smallBasis_second (X : Type) [TopologicalSpace X] [SecondCountableTopology X] :
    SmallBasis X :=
  ⟨_, isBasis_countableBasis X,
    (mk_le_aleph0_iff.2 (countable_countableBasis X).to_subtype).trans aleph0_lt_aleph_one.le⟩

/-- Every subspace of this real power has a small basis. -/
theorem smallBasis_subspace {I : Type} (hI : #I = ℵ₁) (A : Set (I → ℝ)) : SmallBasis A := by
  have : Infinite I := Cardinal.infinite_iff.mpr (hI ▸ aleph0_lt_aleph_one.le)
  obtain ⟨B, hB, hcard⟩ := realPowerBasis I
  exact ⟨_, hB.induced Subtype.val, mk_image_le.trans (hcard.trans hI.le)⟩

/-- A continuous parametrization of a collection of words by a space of small weight. -/
structure Param (I : Type) where
  /-- Space of parameters. -/
  X : Type
  /-- Topology on the parameter space. -/
  [top : TopologicalSpace X]
  /-- A countable local basis is available at each parameter. -/
  [fc : FirstCountableTopology X]
  /-- The global basis bound. -/
  small : SmallBasis X
  /-- Value of the word at a parameter. -/
  val : X → I → ℝ
  /-- Continuous dependence on the parameters. -/
  cont : Continuous val

attribute [instance] Param.top Param.fc

/-- Independent parameters for a sum of two words. -/
def Param.add {I : Type} (P Q : Param I) : Param I where
  X := P.X × Q.X
  small := P.small.prod Q.small
  val w := P.val w.1 + Q.val w.2
  cont := (P.cont.comp continuous_fst).add (Q.cont.comp continuous_snd)

/-- The zero word with its one-point parameter space. -/
def emptyWord (I : Type) : Param I where
  X := Unit
  small := smallBasis_second _
  val _ := 0
  cont := continuous_const

/-- Words formed by summing exactly `n` letters from `P`. -/
def words {I : Type} (P : Param I) : ℕ → Param I
  | 0 => emptyWord I
  | n + 1 => P.add (words P n)

/-- No metrizable subspace generates the full additive product on ℵ₁ coordinates. -/
theorem not_generates {I : Type} (hI : #I = ℵ₁) (A : Set (I → ℝ)) [MetrizableSpace A] :
    ∃ g, g ∉ AddSubgroup.closure A := by
  let P : Param I := {
    X := ℤ × A
    small := (smallBasis_second ℤ).prod (smallBasis_subspace hI A)
    val := fun p ↦ p.1 • p.2.val
    cont := by fun_prop }
  let W := words P
  obtain ⟨g, hg⟩ := misses_point hI (fun n ↦ (W n).X) (fun n ↦ (W n).small)
    (fun n ↦ (W n).val) (fun n ↦ (W n).cont)
  refine ⟨g, fun h ↦ ?_⟩
  suffices hword : ∃ n x, (W n).val x = g by
    obtain ⟨n, x, hx⟩ := hword
    exact hg n x hx
  clear hg
  induction h using AddSubgroup.closure_induction_left with
  | zero => exact ⟨0, (), rfl⟩
  | add_left a ha y _ ih =>
    obtain ⟨n, x, rfl⟩ := ih
    exact ⟨n + 1, ((1, ⟨a, ha⟩), x), by change (1 : ℤ) • a + _ = _; simp [W]⟩
  | neg_add_cancel a ha y _ ih =>
    obtain ⟨n, x, rfl⟩ := ih
    exact ⟨n + 1, ((-1, ⟨a, ha⟩), x), by change (-1 : ℤ) • a + _ = _; simp [W]⟩

/-- The sum of two metrizable subspaces misses a point of the full product. -/
theorem not_sum {I : Type} (hI : #I = ℵ₁) (A B : Set (I → ℝ))
    [MetrizableSpace A] [MetrizableSpace B] :
    ∃ g, ∀ (a : A) (b : B), a.val + b.val ≠ g := by
  let f (x : A × B) := x.1.val + x.2.val
  have hf : Continuous f := (continuous_subtypeVal.comp continuous_fst).add
    (continuous_subtypeVal.comp continuous_snd)
  obtain ⟨g, hg⟩ := misses_point hI (fun _ ↦ A × B)
    (fun _ ↦ (smallBasis_subspace hI A).prod (smallBasis_subspace hI B))
    (fun _ ↦ f) (fun _ ↦ hf)
  exact ⟨g, fun a b ↦ hg 0 (a, b)⟩

open ArhangelskiiTkachenkoGroups1

/-- Negative answer to the metrizable generating-set case of Problem 4.6.5. -/
theorem noMetrizableGenerators : ¬ At465RealPowerOmegaOneMetrizableGeneratingSubspace := by
  intro h
  obtain ⟨A, hA, hgen⟩ := h (aleph.{0} 1).out (mk_out _)
  obtain ⟨g, hg⟩ := not_generates (mk_out ℵ₁) A
  exact hg (hgen _ AddSubgroup.subset_closure g)

/-- Negative answer to the metrizable sum question, Problem 4.6.7. -/
theorem noMetrizableSum : ¬ At467RealPowerOmegaOneMetrizableSelfGrasp := by
  intro h
  obtain ⟨A, B, hA, hB, hsum⟩ := h (aleph.{0} 1).out (mk_out _)
  obtain ⟨g, hg⟩ := not_sum (mk_out ℵ₁) A B
  obtain ⟨a, ha, b, hb, hab⟩ := hsum g
  exact hg ⟨a, ha⟩ ⟨b, hb⟩ hab

end TopologyByExample.OpenProblems.Solutions.RealPowerWords
