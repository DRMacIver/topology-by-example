/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.KernelAction
public import TopologyByExample.Theorems.Banach.Reflexivity.KernelExtension
public import TopologyByExample.Theorems.Banach.Reflexivity.CompactOrbit

/-!
# Reflexive representability of separable groups with a stable norm

The orbit of evaluation at zero lies in the weakly compact family of
kernel extensions. Applying equivariant interpolation yields an
isometric representation on a real reflexive Banach space, with an
orbit embedding the original group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach.HasStableNorm

universe u

variable {E : Type u} [NormedAddCommGroup E]

/-- The evaluation orbit is contained in the family of extended kernels. -/
theorem act_origin_eq (h : HasStableNorm E) (x : Multiplicative E) :
    (action E).act x (origin E) = h.extendEval (point x.toAdd) := by
  refine ContinuousMap.ext fun z ↦ ?_
  rw [act_origin, h.extendEval_comm, h.extendEval_point]

variable [SeparableSpace E]

/-- A stable norm makes the evaluation orbit relatively weakly compact. -/
theorem isCompact_weak_orbit (h : HasStableNorm E) :
    IsCompact (closure (toWeakSpace ℝ C(Hull E, ℝ) ''
      range (fun x : Multiplicative E ↦ (action E).act x (origin E)))) := by
  refine h.isCompact_weak_extendEval.of_isClosed_subset isClosed_closure
    (closure_minimal ?_ h.isCompact_weak_extendEval.isClosed)
  rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
  exact ⟨point x.toAdd, congrArg (toWeakSpace ℝ _) (h.act_origin_eq x).symm⟩

/-- Every separable normed group with a stable norm embeds as an orbit
of a strongly continuous isometric representation on a reflexive space. -/
theorem exists_reflexive_orbit (h : HasStableNorm E) :
    ∃ (V : Type u) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V)
      (π : StrongLinearAction (Multiplicative E) V) (v : V), IsReflexive V ∧
        IsEmbedding (fun g ↦ π.act g v) :=
  (action E).exists_reflexive_orbit h.isCompact_weak_orbit isEmbedding_act_origin

/-- Every separable normed group with a stable norm is reflexively representable. -/
theorem exists_reflexive_representation (h : HasStableNorm E) :
    ∃ (V : Type u) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V)
      (π : StrongLinearAction (Multiplicative E) V), IsReflexive V ∧
        IsEmbedding (fun g ↦ (π.act g : V → V)) := by
  obtain ⟨V, _, _, π, v, hV, hv⟩ := h.exists_reflexive_orbit
  exact ⟨V, inferInstance, inferInstance, π, hV, π.isEmbedding_of_orbit hv⟩

end TopologyByExample.Banach.HasStableNorm
