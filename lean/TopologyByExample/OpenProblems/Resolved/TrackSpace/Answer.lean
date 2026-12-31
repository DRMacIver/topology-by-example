/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Orbit
import Mathlib.Tactic

/-!
# Homogenizing an action on a compact space

For any compact Hausdorff G-space, take the graph of the action on
the enlarged space. The orbit of a labelled point with its quotient
topology contains an equivariantly embedded copy of the original
space. The subgroup is the stabilizer of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

open Opit2Ch38To55

variable {X G : Type} [TopologicalSpace X] [CompactSpace X] [Group G]

/-- Stabilizer of the chosen base point. -/
def stabilizer (b : X) : Subgroup (Larger G X) where
  carrier := {p | p.2 (place b) = place b}
  one_mem' := rfl
  mul_mem' {p _q} hp hq := (congrArg p.2 hq).trans hp
  inv_mem' {p} hp := (congrArg p.2.symm hp).symm.trans (p.2.symm_apply_apply _)

theorem same_coset (b : X) (p r : Larger G X) :
    p.2 (place b) = r.2 (place b) ↔ p⁻¹ * r ∈ stabilizer b := by
  change _ ↔ p.2.symm (r.2 (place b)) = place b
  rw [p.2.symm_apply_eq, eq_comm]

/-- TBE-OP-1547. Every compact Hausdorff G-space is homogenizable. -/
theorem op1547 : MegrelishviliEveryCompactGSpaceHomogenizable := by
  intro G X _ _ _ act _ _ _ _ ha
  rcases isEmpty_or_nonempty X with h | ⟨⟨b⟩⟩
  · refine ⟨G, G, inferInstance, inferInstance, inferInstance, MonoidHom.id G, ⊥, id,
      fun x ↦ isEmptyElim x, inferInstance, inferInstance, IsEmbedding.id,
      isClosed_singleton, IsQuotientMap.id, ?_, ?_, fun _ x ↦ isEmptyElim x⟩
    · simp [inv_mul_eq_one]
    · exact (continuous_of_discreteTopology.isClosedEmbedding (fun x ↦ isEmptyElim x)).isEmbedding
  let P := Larger G X
  let v : P → Arena X := fun p ↦ p.2 (place b)
  have cv : Continuous v := (continuous_value _).comp continuous_snd
  let Q := range v
  let q : P → Q := rangeFactorization v
  let : TopologicalSpace Q := .coinduced q inferInstance
  have hq : IsQuotientMap q := ⟨⟨rfl⟩, rangeFactorization_surjective⟩
  let e : X → Q := fun x ↦ ⟨place x, reachable (G := G) b x⟩
  have he (x : X) (p : P) : e x = q p ↔ place x = p.2 (place b) := Subtype.ext_iff
  have ce := orbit_continuous b q hq e he
  have cval : Continuous (fun z : Q ↦ z.val) := hq.continuous_iff.mpr cv
  refine ⟨P, Q, inferInstance, inferInstance, inferInstance, graph ha, stabilizer b, q, e,
    inferInstance, inferInstance, graph_embedding ha, isClosed_eq cv continuous_const, hq,
    fun p r ↦ Subtype.ext_iff.trans (same_coset b p r), ?_, ?_⟩
  · exact IsEmbedding.of_comp ce cval
      (continuous_place.isClosedEmbedding injective_place).isEmbedding
  · intro g x p hp
    exact (he _ _).mpr ((graph_place ha g x).symm.trans
      (congrArg (graph ha g).2 ((he x p).mp hp)))

end TopologyByExample.OpenProblems.Resolved.TrackSpace
