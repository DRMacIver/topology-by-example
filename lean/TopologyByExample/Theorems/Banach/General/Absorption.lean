/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.SquarePair
public import TopologyByExample.Theorems.Banach.General.ClosedGraph

/-!
# Absorption of a Banach space by a metrizable vector space

Suppose the base absorbs a sequence of lines and the first projection
of its square is a near-homeomorphism. A Banach space containing
the base as a retract can then be absorbed whenever it embeds in the
base. Adding real coordinates makes the embedding closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Frechet

universe u v w z

open Shrinking

variable {X E : Type u} [TopologicalSpace X] [IsCompletelyMetrizableSpace X]

/-- The two approximations required by the disk construction follow
from the self-projection and an embedding of the fibre. -/
theorem projectionData_of_embedding [TopologicalSpace E] [IsCompletelyMetrizableSpace E]
    (hl : X × Lines ≃ₜ X) (hs : IsNearHomeomorphism (@Prod.fst X X))
    {k : E → X} (hk : IsEmbedding k) : ProjectionData X E := by
  let := metrizableSpaceMetric X
  obtain ⟨g, hg⟩ := exists_closed_graph hk
  have hh := hl.isClosedEmbedding.comp hg
  refine ⟨isNearHomeomorphism_fst_factor hl.symm homeomorph_realPower_interval.some, ?_⟩
  intro U ho hd
  obtain ⟨e, he⟩ := hs U ho hd
  let f := Prod.map (@id X) (hl ∘ fun y ↦ (k y, g y))
  exact ⟨e ∘ f, e.isClosedEmbedding.comp (IsClosedEmbedding.id.prodMap hh), fun p ↦ he (f p)⟩

variable [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- A topological retract of a Banach space satisfying the two
approximation hypotheses absorbs that Banach space. -/
theorem near_fst_banach_of_retract (hi : ¬ FiniteDimensional ℝ E)
    (h : ProjectionData X E) {i : X → E} {j : E → X} (hc : Continuous i)
    (hd : Continuous j) (hr : LeftInverse j i) :
    IsNearHomeomorphism (@Prod.fst X E) := by
  let := upgradeIsCompletelyMetrizable X
  have : Nontrivial E := nontrivial_of_infinite hi
  obtain ⟨b, hb⟩ := banach_unitBall_pair hi
  have hn := near_fst_disk h hc hd hr b hb
  obtain ⟨a⟩ := banach_closedBall_homeomorph hi 0 zero_lt_one
  let d := (Homeomorph.refl X).prodCongr a.symm
  intro U ho he
  obtain ⟨e, hu⟩ := hn U ho he
  exact ⟨d.trans e, fun p ↦ hu (d p)⟩

/-- The two spaces are homeomorphic when the Banach space absorbs
the base and embeds in it. -/
theorem homeomorph_of_banach_absorption (hi : ¬ FiniteDimensional ℝ E)
    (hl : X × Lines ≃ₜ X) (hs : IsNearHomeomorphism (@Prod.fst X X))
    {k : E → X} (hk : IsEmbedding k) (a : E × X ≃ₜ E) : Nonempty (X ≃ₜ E) := by
  let i : X → E := fun x ↦ a (0, x)
  let j : E → X := Prod.snd ∘ a.symm
  have hc : Continuous i := a.continuous.comp (continuous_const.prodMk continuous_id)
  have hd : Continuous j := continuous_snd.comp a.symm.continuous
  have hr : LeftInverse j i := fun x ↦ congrArg Prod.snd (a.symm_apply_apply (0, x))
  have hn := near_fst_banach_of_retract hi (projectionData_of_embedding hl hs hk) hc hd hr
  obtain ⟨e, -⟩ := hn univ isOpen_univ fun _ ↦ mem_univ _
  exact ⟨(e.symm.trans (Homeomorph.prodComm X E)).trans a⟩

end TopologyByExample.Banach
