/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointFunctions

/-!
# The ideal as a closed subspace of a function space

At the special point a two-valued function is continuous precisely when
the opposite value occurs on a member of the ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] (I : System D) (b : Bool → Y)

/-- Evaluate a continuous function at a point of its domain. -/
theorem continuous_eval (d : I.Domain) : Continuous fun x : I.Functions Y ↦ x.val d :=
  (continuous_apply d).comp continuous_subtypeVal

/-- An indicator takes the first value at the special point and takes
the second value on its support. -/
def indicator (x : I.bits) : I.Functions Y := by
  let f : I.Domain → Y := fun d ↦ Option.elim d (b false) (fun i ↦ b (x.val i))
  refine ⟨f, I.continuous_iff.mpr fun V _ hV ↦ ?_⟩
  apply I.mono _ x.property
  intro d hd
  change b (x.val d) ∉ V at hd
  change x.val d = true
  cases he : x.val d
  · rw [he] at hd
    exact (hd hV).elim
  rfl

/-- The indicator map preserves the product subspace topology. -/
theorem isEmbedding_indicator [T2Space Y] (hb : Function.Injective b) :
    IsEmbedding (I.indicator b) := by
  have hc : Continuous (I.indicator b) := by
    refine Continuous.subtype_mk ?_ _
    refine continuous_pi fun d ↦ ?_
    cases d with
    | none => exact continuous_const
    | some d =>
      exact (continuous_of_discreteTopology : Continuous b).comp
        ((continuous_apply d).comp (continuous_subtypeVal (p := fun x ↦ x ∈ I.bits)))
  have he : IsEmbedding b :=
    (continuous_of_discreteTopology : Continuous b).isClosedEmbedding hb |>.isEmbedding
  let r (y : I.Functions Y) (d : D) := y.val (I.point d)
  have hr : Continuous r := continuous_pi fun d ↦ I.continuous_eval _
  have h : IsEmbedding (r ∘ I.indicator b) :=
    (IsEmbedding.piMap fun _ ↦ he).comp IsEmbedding.subtypeVal
  exact IsEmbedding.of_comp hc hr h

/-- The range consists exactly of the two-valued functions taking the
first value at the special point. -/
theorem range_indicator [T1Space Y] (hb : Function.Injective b) :
    range (I.indicator b) = {y : I.Functions Y | y.val I.star = b false} ∩
      ⋂ d : D, {y | y.val (I.point d) ∈ range b} := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨rfl, mem_iInter.mpr fun d ↦ ⟨x.val d, rfl⟩⟩
  rintro ⟨hn, hd⟩
  choose x hx using fun d ↦ (show y.val (I.point d) ∈ range b from mem_iInter.mp hd d)
  have hs : I.Small {d | x d = true} := by
    have hv : y.val I.star ∈ ({b true}ᶜ : Set Y) := by
      change y.val I.star = b false at hn
      rw [hn]
      exact fun h ↦ Bool.false_ne_true (hb h)
    apply I.mono _ (I.continuous_iff.mp y.property _ isClosed_singleton.isOpen_compl hv)
    intro d hd
    exact fun h ↦ h ((hx d).symm.trans (congrArg b hd))
  refine ⟨⟨x, hs⟩, Subtype.ext (funext fun d ↦ ?_)⟩
  cases d with
  | none => exact Eq.symm hn
  | some d => exact hx d

/-- The indicator map is a closed embedding for every Hausdorff target
containing two distinct points. -/
theorem isClosedEmbedding_indicator [T2Space Y] (hb : Function.Injective b) :
    IsClosedEmbedding (I.indicator b) := by
  refine ⟨I.isEmbedding_indicator b hb, ?_⟩
  rw [I.range_indicator b hb]
  exact (isClosed_eq (I.continuous_eval _) continuous_const).inter
    (isClosed_iInter fun d ↦ (finite_range b).isClosed.preimage (I.continuous_eval (I.point d)))

end System

end TopologyByExample.IdealPoint
