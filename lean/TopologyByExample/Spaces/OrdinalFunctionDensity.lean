/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionObstruction
public import TopologyByExample.Spaces.OrdinalFunctionIndices
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.TinyBundle001

/-!
# Density in the ambient product

Finite interpolation gives density in the full product. This transfers
the countable chain condition from arbitrary powers of separable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G]

/-- Continuous functions are dense among all functions on the closed ordinal. -/
theorem dense : DenseRange (PointwiseFunctionSpace.toFun (X := Domain α) (Y := G)) := by
  intro f
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨D, hd, hD⟩ := finite_agreement IsInducing.id (ho.mem_nhds hu)
  obtain ⟨g, hg⟩ := interpolate hd f
  exact ⟨g.toFun, hD _ hg, g, rfl⟩

theorem ccc [SeparableSpace G] :
    ∀ S : Set (Set (Space α G)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_of_isDenseInducing
    ⟨PointwiseFunctionSpace.isEmbedding_toFun.isInducing, dense α G⟩
    (ccc_pi_of_separable (Y := fun _ ↦ G))

/-- Lower bound from a cover by finite sets. -/
theorem cover_bound {I A : Type} {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hA : #A ≤ κ)
    {F : A → Set I} (hf : ∀ a, (F a).Finite) (hc : ∀ i, ∃ a, i ∈ F a) : #I ≤ κ := by
  have he : (⋃ a, F a) = Set.univ := eq_univ_of_forall fun i ↦ mem_iUnion.mpr (hc i)
  rw [← mk_univ (α := I), ← he]
  exact (mk_iUnion_le _).trans ((mul_le_mul' hA
    (ciSup_le' fun a ↦ (hf a).countable.le_aleph0.trans hκ)).trans_eq (mul_eq_self hκ))

end TopologyByExample.OrdinalFunction
