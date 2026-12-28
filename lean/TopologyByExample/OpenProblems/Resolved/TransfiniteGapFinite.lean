/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapBinary
public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapTest
public import TopologyByExample.OpenProblems.Resolved.Thresholds
public import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
public import Mathlib.Analysis.SpecialFunctions.Sigmoid
import Mathlib.Tactic

/-!
# Finite stages with arbitrarily many extra binary obstructions

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open ClosedUnions

/-- Finite real coordinates, rescaled to the unit interval. -/
def Eucl (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (K : Type) (_ : Finite K) (e : X → K → I), Continuous e ∧ Function.Injective e

namespace Eucl
variable {X Y J : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restrict coordinates to any subset. -/
theorem sub (h : Eucl X) (S : Set X) : Eucl S := by
  obtain ⟨K, hk, e, he, hi⟩ := h
  exact ⟨K, hk, e ∘ Subtype.val, he.comp continuous_subtypeVal, hi.comp Subtype.val_injective⟩

/-- Combine coordinates in a product. -/
theorem prod (h : Eucl X) (h' : Eucl Y) : Eucl (X × Y) := by
  obtain ⟨K, hk, e, he, hi⟩ := h
  obtain ⟨L, hl, f, hf, hj⟩ := h'
  refine ⟨K ⊕ L, inferInstance, fun p ↦ Sum.elim (e p.1) (f p.2),
    continuous_pi fun i ↦ ?_, fun p q hp ↦ Prod.ext (hi ?_) (hj ?_)⟩
  · cases i with
    | inl i => exact (continuous_apply i).comp (he.comp continuous_fst)
    | inr i => exact (continuous_apply i).comp (hf.comp continuous_snd)
  · exact funext fun k ↦ congrFun hp (.inl k)
  · exact funext fun l ↦ congrFun hp (.inr l)

/-- Finite powers. -/
theorem power [Finite J] (h : Eucl X) : Eucl (J → X) := by
  obtain ⟨K, hk, e, he, hi⟩ := h
  exact ⟨J × K, inferInstance, fun x jk ↦ e (x jk.1) jk.2,
    continuous_pi fun jk ↦ (continuous_apply jk.2).comp (he.comp (continuous_apply jk.1)),
    fun x y hxy ↦ funext fun j ↦ hi (funext fun k ↦ congrFun hxy (j, k))⟩

/-- Compress the real line. -/
theorem real : Eucl ℝ :=
  ⟨Unit, inferInstance, fun x _ ↦ unitInterval.sigmoid x,
    continuous_pi fun _ ↦ unitInterval.continuous_sigmoid, fun _ _ h ↦
      unitInterval.sigmoid_strictMono.injective (congrFun h ())⟩

/-- The six sheets have finite dimension. -/
theorem six : Eucl Z := (real.power.prod
  (real.power.prod real.power.power.power.power)).sub base

/-- Coordinates yield a finite cutting bound and a metric on a compact space. -/
theorem finite [CompactSpace X] (h : Eucl X) :
    MetrizableSpace X ∧ ∃ k, Cut (k + 1) (univ : Set X) := by
  obtain ⟨K, hk, e, he, hi⟩ := h
  let _ := Fintype.ofFinite K
  let a := (Fintype.equivFin K).symm
  have h' : IsEmbedding (fun x i ↦ e x (a i)) :=
    (Continuous.isClosedEmbedding (continuous_pi fun i ↦ (continuous_apply _).comp he)
      (fun x y hxy ↦ hi (funext fun k ↦ by
        obtain ⟨i, rfl⟩ := a.surjective k
        exact congrFun hxy i))).isEmbedding
  have := h'.metrizableSpace
  exact ⟨this, _, JoinRaise.cut_univ_iff_small.mpr
    (TierS.Op0081.smallInductiveDimLe_of_embedding h' (JoinRaise.small_cube _))⟩

end Eucl

/-- Successively install the first k graph factors with n fine tests each. -/
theorem install (n k : ℕ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Z),
      CompactSpace X ∧ Eucl X ∧ Stage f ∧ Keeps f ∧ ∀ i < k, Split f n i := by
  induction k with
  | zero =>
    refine ⟨Z, inferInstance, id, inferInstance, Eucl.six,
      ⟨continuous_id, Function.surjective_id, fun z ↦ ?_⟩, keeps_id, by simp⟩
    exact isPreconnected_singleton
  | succ k ih =>
    obtain ⟨X, t, f, hc, he, hf, hk, hs⟩ := ih
    let S := tests k
    let T := batch n
    refine ⟨Join.total f S T, inferInstance, f ∘ Join.project f S T,
      isCompact_iff_compactSpace.mp (Join.compact_total f S T hf.cont),
      (he.prod (Eucl.real.prod Eucl.real.power)).sub _, Join.stage f S T hf,
      Join.keeps hf hk S T, fun i hi ↦ ?_⟩
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with h|rfl
    · exact (hs i h).comp (Join.continuous_project _ _ _)
    · exact Join.split hf.cont n i

open Lists

/-- A compact space with n pairs of binary separation requirements and k interval tests. -/
theorem cylinders (n k : ℕ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Z) (u : Fin k → X → I),
      CompactSpace X ∧ Eucl X ∧ Continuous f ∧ (∀ i, Continuous (u i)) ∧
      (∀ i < n, Split f n i) ∧ Test u (embed (pull f obstruction)) := by
  induction k with
  | zero =>
    obtain ⟨X, t, f, hc, he, hf, hk, hs⟩ := install n n
    exact ⟨X, t, f, Fin.elim0, hc, he, hf.cont, fun i ↦ Fin.elim0 i, hs,
      test_zero hk.nonexact _⟩
  | succ k ih =>
    obtain ⟨X, t, f, u, hc, he, hf, hu, hs, ht⟩ := ih
    refine ⟨X × I, inferInstance, f ∘ Prod.fst, longer u, inferInstance,
      he.prod (Eucl.real.sub _), hf.comp continuous_fst, ?_,
      fun i hi ↦ (hs i hi).comp continuous_fst, test_cylinder hf hu ht⟩
    intro i
    cases i using Fin.cases with
    | zero => exact continuous_snd
    | succ i => exact (hu i).comp continuous_fst

end TopologyByExample.OpenProblems.Resolved.Gap
