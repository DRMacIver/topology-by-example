/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Sequences
import Mathlib.Topology.Separation.Regular

/-!
# Compact Hausdorff tests for spaces with countable pseudocharacter

Only the image of the approximating sequence has to converge. Compactness
of the test space turns the countably many closed neighbourhoods at a test
point into control of every neighbourhood of its image.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Filter Topology

namespace TopologyByExample

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- Pull a sequentially closed set back along a compact Hausdorff probe.
No separation axiom on the target is needed. -/
theorem isClosed_preimage_of_isSeqClosed_of_gdeltaPoints
    {K : Type v} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → X} (hf : Continuous f) (hg : ∀ x : X, IsGδ ({x} : Set X))
    {A : Set X} (ha : IsSeqClosed A) : IsClosed (f ⁻¹' A) := by
  refine isClosed_of_closure_subset fun t ht ↦ ?_
  obtain ⟨U, ho, hu⟩ := (hg (f t)).eq_iInter_nat
  have hm (n : ℕ) : f t ∈ U n := mem_iInter.mp (hu ▸ mem_singleton (f t)) n
  choose C hc hcl hs using fun n ↦
    exists_mem_nhds_isClosed_subset ((ho n).preimage hf |>.mem_nhds (x := t) (hm n))
  have pick (n : ℕ) : ∃ b, f b ∈ A ∧ ∀ i ≤ n, b ∈ C i := by
    have hmem : t ∈ ⋂ i ∈ Finset.range (n + 1), interior (C i) :=
      mem_iInter₂.mpr fun i _ ↦ mem_interior_iff_mem_nhds.mpr (hc i)
    obtain ⟨b, hb, hba⟩ := mem_closure_iff.mp ht _
      (isOpen_biInter_finset fun _ _ ↦ isOpen_interior) hmem
    exact ⟨b, hba, fun i hi ↦ interior_subset
      (mem_iInter₂.mp hb i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi)))⟩
  choose b hb hbc using pick
  suffices Tendsto (fun n ↦ f (b n)) atTop (𝓝 (f t)) from ha hb this
  rw [tendsto_nhds]
  intro V hv htV
  have cover : (f ⁻¹' V)ᶜ ⊆ ⋃ i, (C i)ᶜ := by
    intro y hy
    by_contra h
    have he : f y ∈ ({f t} : Set X) := by
      rw [hu]
      exact mem_iInter.mpr fun i ↦ hs i (by
        by_contra hi
        exact h (mem_iUnion.mpr ⟨i, hi⟩))
    exact hy (show f y ∈ V from (mem_singleton_iff.mp he).symm ▸ htV)
  obtain ⟨s, hsub⟩ := (hv.preimage hf).isClosed_compl.isCompact.elim_finite_subcover
    (fun i ↦ (C i)ᶜ) (fun i ↦ (hcl i).isOpen_compl) cover
  refine (eventually_ge_atTop (s.sup id)).mono fun n hn ↦ ?_
  by_contra h
  obtain ⟨i, hi, hni⟩ := mem_iUnion₂.mp (hsub (show b n ∈ (f ⁻¹' V)ᶜ from h))
  exact hni (hbc n i ((Finset.le_sup (f := id) hi).trans hn))

/-- Compact generation and countable pseudocharacter imply sequentiality. -/
theorem sequential_of_compactlyGenerated_gdeltaPoints [CompactlyGeneratedSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : SequentialSpace X := by
  refine ⟨fun _ ha ↦ CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦ ?_⟩
  exact isClosed_preimage_of_isSeqClosed_of_gdeltaPoints hf hg ha

end TopologyByExample
