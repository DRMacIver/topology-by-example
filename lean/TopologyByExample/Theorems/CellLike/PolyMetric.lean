/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PolyGap
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# A Lebesgue number in sum distance

Use the maximum metric on the finite coordinate cube and
bound it above by the sum of coordinate changes.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- The inherited maximum metric. -/
abbrev metric (P : Type) [PartialOrder P] [Fintype P] : MetricSpace (Poly P) :=
  MetricSpace.induced (fun x : Poly P ↦ x.weight)
    (fun _ _ h ↦ ext (congrFun h)) inferInstance

theorem metrizable (P : Type) [PartialOrder P] [Fintype P] :
    TopologicalSpace.MetrizableSpace (Poly P) := by
  have h : Topology.IsEmbedding (fun x : Poly P ↦ x.weight) :=
    ⟨⟨rfl⟩, fun _ _ e ↦ ext (congrFun e)⟩
  exact h.metrizableSpace

theorem lebesgue {ι : Type*} {K : Set (Poly P)} (hK : IsCompact K)
    {U : ι → Set (Poly P)} (ho : ∀ i, IsOpen (U i)) (hc : K ⊆ ⋃ i, U i) :
    ∃ δ > 0, ∀ x ∈ K, ∃ i, ∀ y, gap x y < δ → y ∈ U i := by
  let := metric P
  have hd (x y : Poly P) : dist y x ≤ gap x y := by
    rw [dist_comm]
    change dist x.weight y.weight ≤ gap x y
    exact (dist_pi_le_iff (gap_nonneg x y)).mpr fun i ↦
      (Real.dist_eq _ _).trans_le (weight_gap x y i)
  obtain ⟨δ, hδ, h⟩ := lebesgue_number_lemma_of_metric hK ho hc
  refine ⟨δ, hδ, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := h x hx
  exact ⟨i, fun y hy ↦ hi ((hd x y).trans_lt hy)⟩

end Poly

end TopologyByExample.CellLike
