/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Open decompositions identifying countably many pairs

An open continuous map identifying a pair has a nonempty open set of points
in nonsingleton fibers. In TBE-OP-2889 this contradicts the Baire theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.LelekOpenPairing

/-- The openness hypothesis in TBE-OP-2889 rules out even the first identification. -/
theorem uniqueness :
    HoustonAndNadlerContinua.MayerLelekFanContinuousEndpointPairIdentificationUnique := by
  intro L Y₁ Y₂ _ _ _ f g a b c d hl hf _ _ _ hd ha hb _ he
  obtain ⟨_, hcomp, _, ht⟩ := hl.1.1.1.1
  have hne : a 0 ≠ b 0 := fun h ↦
    disjoint_left.mp hd (mem_range_self 0) ⟨0, h.symm⟩
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ := t2_separation hne
  have hop : IsOpen (f ⁻¹' (f '' U) ∩ V) :=
    ((hf.2.2.1 U hu).preimage hf.2.1).inter hv
  have hnon : (f ⁻¹' (f '' U) ∩ V).Nonempty :=
    ⟨b 0, ⟨a 0, hau, (he _ _).mpr (.inr ⟨0, .inl ⟨rfl, rfl⟩⟩)⟩, hbv⟩
  have hden : Dense (⋂ x ∈ range a ∪ range b, ({x} : Set L)ᶜ) := by
    refine dense_biInter_of_isOpen (fun _ _ ↦ isClosed_singleton.isOpen_compl)
      ((countable_range a).union (countable_range b)) ?_
    intro x _
    refine dense_compl_singleton_iff_not_open.mpr fun ho ↦ ?_
    obtain ⟨_, hxa, rfl⟩ := ha.exists_mem_open ho (singleton_nonempty _)
    obtain ⟨_, hxb, rfl⟩ := hb.exists_mem_open ho (singleton_nonempty _)
    exact disjoint_left.mp hd hxa hxb
  obtain ⟨z, hz, ⟨u, hu', heq⟩, hv'⟩ := hden.exists_mem_open hop hnon
  exfalso
  apply mem_iInter₂.mp hz z _ rfl
  rcases (he _ _).mp heq with rfl | ⟨n, ⟨_, rfl⟩ | ⟨_, rfl⟩⟩
  · exact (disjoint_left.mp huv hu' hv').elim
  · exact .inr (mem_range_self n)
  · exact .inl (mem_range_self n)

end TopologyByExample.OpenProblems.Resolved.LelekOpenPairing
