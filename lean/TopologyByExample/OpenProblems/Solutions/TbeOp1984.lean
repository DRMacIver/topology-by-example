/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.Solutions.TbeOp1984.HyperspaceLimits
import TopologyByExample.Spaces.CombSpace
import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# A metric continuum homeomorphic to its nonempty hyperspace

Problem TBE-OP-1984 (M. M. Marjanović and S. Todorčević; S. Todorčević, *Topics in Topology*,
Ch. IV, §27, Ex. 9(2)) asks whether the Hilbert cube is the only nondegenerate metric continuum
`X` that is exponentially complete, that is, homeomorphic to its hyperspace `exp X` of nonempty
closed sets with the Vietoris topology. It is not. Let `E` be the comb space, `P₀ = exp E` and
`Pₙ₊₁ = exp Pₙ`. The union map `exp (exp E) → exp E` is a continuous surjection, and applying
`exp` to it repeatedly gives continuous surjections `Pₙ₊₁ → Pₙ`. The hyperspace functor commutes
with inverse limits of compact metric spaces, so the inverse limit `X` of this sequence is
homeomorphic to `exp X`. It is a nondegenerate metric continuum mapping onto `exp E`; since local
connectedness passes to quotients and from `exp E` to `E`, the comb would be locally connected if
`X` were, so `X` is not a Hilbert cube.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1984

open SequentialInverseLimit

private abbrev H (T : Type) [TopologicalSpace T] := NonemptyCompacts T

private def flatten {T : Type} [TopologicalSpace T] (A : H (H T)) : H T :=
  ⟨⟨⋃ C ∈ A, (C : Set T), NonemptyCompacts.isCompact_biUnion_coe_of_isCompact A.isCompact⟩, by
    obtain ⟨C, hC⟩ := A.nonempty
    obtain ⟨x, hx⟩ := C.nonempty
    exact ⟨x, mem_iUnion₂.mpr ⟨C, hC, hx⟩⟩⟩

private theorem continuous_flatten {T : Type} [TopologicalSpace T] :
    Continuous (flatten (T := T)) := by
  let : TopologicalSpace (Set T) := TopologicalSpace.vietoris T
  apply NonemptyCompacts.isEmbedding_coe.continuous_iff.mpr
  apply vietoris.continuous_iff.mpr
  have he (S : Set T) : ((SetLike.coe : H T → Set T) ∘ flatten) ⁻¹' S.powerset =
      {A : H (H T) | (A : Set (H T)) ⊆ {B : H T | (B : Set T) ⊆ S}} := by
    ext A
    change (⋃ C ∈ A, (C : Set T)) ⊆ S ↔ _
    simp only [iUnion_subset_iff]
    rfl
  exact ⟨fun U hU => he U ▸ NonemptyCompacts.isOpen_subsets_of_isOpen
    (NonemptyCompacts.isOpen_subsets_of_isOpen hU),
    fun F hF => he F ▸ NonemptyCompacts.isClosed_subsets_of_isClosed
      (NonemptyCompacts.isClosed_subsets_of_isClosed hF)⟩

private theorem surjective_flatten {T : Type} [TopologicalSpace T] :
    Surjective (flatten (T := T)) := by
  intro B
  refine ⟨{B}, SetLike.ext fun x => ?_⟩
  change x ∈ ⋃ C ∈ ({B} : H (H T)), (C : Set T) ↔ x ∈ B
  simp

private structure Stage where
  space : Type
  [metric : MetricSpace space]
  [compact : CompactSpace space]
  [connected : ConnectedSpace space]

attribute [local instance] Stage.metric Stage.compact Stage.connected

private def stage : ℕ → Stage
  | 0 => ⟨H CombSpace⟩
  | n + 1 => ⟨H (stage n).space⟩

private abbrev P (n : ℕ) := (stage n).space

private def bond : (n : ℕ) → C(P (n + 1), P n)
  | 0 => ⟨flatten, continuous_flatten⟩
  | n + 1 => expMap (bond n)

private theorem onto_bond (n : ℕ) : Surjective (bond n) := by
  induction n with
  | zero => exact surjective_flatten
  | succ n ih => exact surjective_expMap (bond n) ih

private abbrev X := Limit (X := P) bond
private abbrev Tail := Limit (X := fun n => P (n + 1)) (fun n => bond (n + 1))

private def dropHead : X ≃ₜ Tail where
  toFun x := ⟨fun n => x.val (n + 1), fun n => x.property (n + 1)⟩
  invFun x := ⟨Nat.rec (motive := P) (bond 0 (x.val 0)) (fun n _ => x.val n), by
    rintro (n | n)
    · rfl
    · exact x.property n⟩
  left_inv x := Subtype.ext (funext (fun n => by cases n with
    | zero => exact x.property 0
    | succ => rfl))
  right_inv _ := rfl
  continuous_toFun := (continuous_pi fun n => (projection bond (n + 1)).continuous).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    rintro (n | n)
    · exact (bond 0).continuous.comp (projection _ 0).continuous
    · exact (projection _ n).continuous

private def catalogueHomeo {T : Type} [TopologicalSpace T] [CompactSpace T] [T2Space T] :
    VietorisHyperspace T ≃ₜ H T where
  toFun A := ⟨⟨A.val, A.property.1.isCompact⟩, A.property.2⟩
  invFun A := ⟨A, A.isCompact.isClosed, A.nonempty⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_invFun := by
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact NonemptyCompacts.isOpen_subsets_of_isOpen hU
    · exact NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU
  continuous_toFun := by
    apply continuous_induced_rng.mpr
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact isOpen_generateFrom_of_mem (.inl ⟨U, hU, rfl⟩)
    · exact isOpen_generateFrom_of_mem (.inr ⟨U, hU, rfl⟩)

/-- A nondegenerate metric continuum homeomorphic to its hyperspace need not be a Hilbert cube. -/
theorem disproved :
    ¬ PorterWoodsMonkSetTheory.ExponentiallyCompleteMetricContinuumIsHilbertCube := by
  intro h
  have onto := surjective_projection (X := P) bond onto_bond 0
  have : Nontrivial X := onto.nontrivial (α := X) (β := H CombSpace)
  have hX : IsMetricContinuum X := ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩,
    inferInstance⟩
  let e : H X ≃ₜ Tail := expLimitHomeo (P := P) bond
  obtain ⟨c⟩ := h X hX inferInstance ⟨catalogueHomeo.trans (e.trans dropHead.symm)⟩
  have : LocallyPathConnectedSpace (Icc (0 : ℝ) 1) :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : LocallyConnectedSpace X := c.symm.isQuotientMap.isCoinducing.locallyConnectedSpace
  have : LocallyConnectedSpace (H CombSpace) :=
    (Topology.IsQuotientMap.of_surjective_continuous onto (projection bond 0).continuous
      ).isCoinducing.locallyConnectedSpace
  exact CombSpace.not_locallyConnectedSpace (NonemptyCompacts.locallyConnectedSpace_iff.mp this)

end TopologyByExample.OpenProblems.Solutions.TbeOp1984
