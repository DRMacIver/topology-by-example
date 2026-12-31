/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047

/-!
# Disjoint crossings in indecomposable continua

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open scoped Function

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [ConnectedSpace X] [Nontrivial X]

/-- Every composant contains a compact connected set meeting both
of two prescribed nonempty open sets. -/
theorem composant_crossing (h : IndecomposableSpace X)
    {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hu' : U.Nonempty) (hv' : V.Nonempty)
    (x : X) : ∃ A ⊆ composant x, IsCompact A ∧ IsConnected A ∧
      (A ∩ U).Nonempty ∧ (A ∩ V).Nonempty := by
  obtain ⟨y, hy, hy'⟩ := (dense_composant x).inter_open_nonempty _ hu hu'
  obtain ⟨z, hz, hz'⟩ := (dense_composant x).inter_open_nonempty _ hv hv'
  obtain ⟨A, ha, ha', hp, hyr, hzr⟩ := h.mem_composant_trans (mem_composant_symm hy') hz'
  refine ⟨A, ?_, ha, ⟨⟨y, hyr⟩, ha'⟩, ⟨y, hyr, hy⟩, z, hzr, hz⟩
  exact fun w hw ↦ h.mem_composant_trans hy' ⟨A, ha, ha', hp, hyr, hw⟩

/-- These crossings can be taken simultaneously in all composants. -/
theorem disjoint_crossings (h : IndecomposableSpace X)
    {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hu' : U.Nonempty) (hv' : V.Nonempty) :
    ∃ A : h.Composants → Set X, Pairwise (Disjoint on A) ∧
      ∀ i, IsCompact (A i) ∧ IsConnected (A i) ∧ (A i ∩ U).Nonempty ∧
        (A i ∩ V).Nonempty := by
  choose A ha ha' using fun i : h.Composants ↦
    composant_crossing h hu hv hu' hv' (Quotient.out i)
  refine ⟨A, ?_, ha'⟩
  intro i j hij
  refine disjoint_left.mpr fun z hi hj ↦ hij ?_
  have he : Quotient.out j ∈ composant (Quotient.out i) :=
    h.mem_composant_trans (ha i hi) (mem_composant_symm (ha j hj))
  exact (Quotient.out_eq i).symm.trans ((Quotient.sound he).trans (Quotient.out_eq j))

end TopologyByExample.PlanarLipschitz
