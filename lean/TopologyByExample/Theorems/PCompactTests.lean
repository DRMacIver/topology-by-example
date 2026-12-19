/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.PSpaces

/-!
# Compact Hausdorff tests on P-spaces

Each continuous map from a compact Hausdorff space into a P-space pulls arbitrary
intersections of opens back to open sets. If such maps detect openness, the topology
of the P-space is Alexandrov.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PSpace

variable {X : Type*} [TopologicalSpace X] [PSpace X]

/-- An intersection of any family of opens in a P-space pulls back to an open set
under a continuous map from a compact Hausdorff space. -/
theorem isOpen_preimage_sInter {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → X} (hf : Continuous f) {S : Set (Set X)} (hS : ∀ s ∈ S, IsOpen s) :
    IsOpen (f ⁻¹' ⋂₀ S) := by
  classical
  rw [isOpen_iff_mem_nhds]
  intro x hx
  by_contra hbad
  let N := {V : Set K // x ∈ V ∧ IsOpen V}
  have shrink (U : N) : ∃ s ∈ S, ∃ V : N,
      ¬ (U : Set K) ⊆ f ⁻¹' s ∧ closure (V : Set K) ⊆ (U : Set K) ∩ f ⁻¹' s := by
    have : ∃ s ∈ S, ¬ (U : Set K) ⊆ f ⁻¹' s := by
      by_contra! h
      exact hbad (Filter.mem_of_superset (U.property.2.mem_nhds U.property.1)
        fun y hy ↦ mem_sInter.mpr fun s hs ↦ h s hs hy)
    obtain ⟨s, hs, hU⟩ := this
    obtain ⟨V, hV, hsub⟩ := (nhds_basis_opens x).nhds_closure.mem_iff.mp
      ((U.property.2.inter ((hS s hs).preimage hf)).mem_nhds
        ⟨U.property.1, mem_sInter.mp hx s hs⟩)
    exact ⟨s, hs, ⟨V, hV⟩, hU, hsub⟩
  choose s hs next hmiss hstep using shrink
  let v : ℕ → N := fun n ↦ next^[n] ⟨univ, mem_univ _, isOpen_univ⟩
  have step (n : ℕ) : closure (v (n + 1) : Set K) ⊆ (v n : Set K) ∩ f ⁻¹' s (v n) := by
    simpa only [v, Function.iterate_succ_apply'] using hstep (v n)
  let B := f ⁻¹' ⋂ n, s (v n)
  have hB : IsOpen B := (PSpace.isOpen_iInter _ fun n ↦ hS _ (hs (v n))).preimage hf
  let F (n : ℕ) := closure (v n : Set K) \ B
  have hF (n : ℕ) : IsClosed (F n) := isClosed_closure.sdiff hB
  have hn (n : ℕ) : (F n).Nonempty := by
    obtain ⟨y, hy, hys⟩ := not_subset.mp (hmiss (v n))
    exact ⟨y, subset_closure hy, fun h ↦ hys (mem_iInter.mp h n)⟩
  have hd (n : ℕ) : F (n + 1) ⊆ F n := fun y hy ↦
    ⟨subset_closure (step n hy.1).1, hy.2⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed F hd hn
    (hF 0).isCompact hF
  exact (mem_iInter.mp hy 0).2 (mem_iInter.mpr fun n ↦
    (step n (mem_iInter.mp hy (n + 1)).1).2)

/-- Every compactly generated P-space is Alexandrov. -/
theorem alexandrovDiscrete [CompactlyGeneratedSpace X] : AlexandrovDiscrete X :=
  ⟨fun _ hS ↦ CompactlyGeneratedSpace.isOpen' fun _ _ _ _ _ hf ↦
    isOpen_preimage_sInter hf hS⟩

end TopologyByExample.PSpace
