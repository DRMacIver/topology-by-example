/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermDense

/-!
# Realising the full group as a closed subspace

Record a permutation and its inverse. The two inverse equations define
a closed set because their failure is detected at finitely many input
and output coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

/-- Discrete-valued functions on the set being permuted. -/
abbrev Functions := d.I → WithDiscreteTopology d.I

/-- Read the forward and backward coordinates. -/
def pair (g : d.Space) : d.Functions × d.Functions :=
  (d.code g, d.code g⁻¹)

theorem pair_embedding : IsEmbedding d.pair :=
  IsEmbedding.of_comp (d.embedding.continuous.prodMk
    (d.embedding.continuous.comp continuous_inv)) continuous_fst d.embedding

/-- The second function is a left inverse of the first. -/
def leftInverse := {p : d.Functions × d.Functions |
  ∀ x, p.2 (p.1 x).ofTopology = WithTopology.toTopology ⊥ x}

theorem inverse_closed : IsClosed d.leftInverse := by
  have he : d.leftInverse = ⋂ x, {p : d.Functions × d.Functions |
      p.2 (p.1 x).ofTopology = WithTopology.toTopology ⊥ x} :=
    Set.ext fun _ ↦ by rw [mem_iInter]; rfl
  rw [he]
  refine isClosed_iInter fun x ↦ isClosed_eq ?_ continuous_const
  apply continuous_iff_continuousAt.mpr
  intro p
  have hm : ∀ᶠ q : d.Functions × d.Functions in 𝓝 p, q.1 x = p.1 x :=
    ((continuous_apply x).comp continuous_fst).continuousAt
      ((isOpen_discrete _).mem_nhds (mem_singleton _))
  refine ((continuous_apply (p.1 x).ofTopology).comp continuous_snd).continuousAt
    |>.congr_of_eventuallyEq ?_
  filter_upwards [hm] with q hq
  rw [hq]
  rfl

theorem pair_closed (h : d.Full) : IsClosedEmbedding d.pair := by
  refine ⟨d.pair_embedding, ?_⟩
  have he : range d.pair = d.leftInverse ∩ Prod.swap ⁻¹' d.leftInverse := by
    ext p
    constructor
    · rintro ⟨g, rfl⟩
      exact ⟨fun x ↦ congrArg (WithTopology.toTopology ⊥) ((d.act g).symm_apply_apply x),
        fun x ↦ congrArg (WithTopology.toTopology ⊥) ((d.act g).apply_symm_apply x)⟩
    rintro ⟨h₁, h₂⟩
    let f : Equiv.Perm d.I :=
      { toFun := fun x ↦ (p.1 x).ofTopology
        invFun := fun x ↦ (p.2 x).ofTopology
        left_inv := fun x ↦ congrArg (WithTopology.ofTopology) (h₁ x)
        right_inv := fun x ↦ congrArg (WithTopology.ofTopology) (h₂ x) }
    exact ⟨d.ofPerm f (h f), rfl⟩
  rw [he]
  exact d.inverse_closed.inter (d.inverse_closed.preimage continuous_swap)

end Data

end TopologyByExample.PointwisePerm
