/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequenceApex.Basic
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# No countable fan tightness at an accumulation point

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

variable {I X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
  [FirstCountableTopology Z] [T2Space Z]
  {j : X → Z} {s : X → I → ℕ → Z}

namespace Trace

omit [FirstCountableTopology Z] in
/-- Finite selections from shrinking ambient neighbourhoods have no new
ambient limit away from the centre. -/
private theorem closed_selections {x : Z} {U B : ℕ → Set Z}
    (ha : Antitone U) (hb : ∀ V ∈ 𝓝 x, ∃ n, U n ⊆ V)
    (hs : ∀ n, B n ⊆ U n) (hf : ∀ n, (B n).Finite) :
    IsClosed (insert x (⋃ n, B n)) := by
  refine isClosed_of_closure_subset fun z hz ↦ ?_
  by_cases h : z = x
  · exact Or.inl h
  obtain ⟨V, W, hv, hw, hz', hx, hd⟩ := t2_separation h
  obtain ⟨N, hn⟩ := hb W (hw.mem_nhds hx)
  have he : (⋃ n ∈ Iio N, B n).Finite := (finite_Iio N).biUnion fun n _ ↦ hf n
  suffices z ∈ ⋃ n ∈ Iio N, B n by
    obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp this
    exact Or.inr (mem_iUnion.mpr ⟨n, hn⟩)
  apply he.isClosed.closure_subset
  refine mem_closure_iff.mpr fun O ho hm ↦ ?_
  obtain ⟨y, ⟨hy, hy'⟩, hB⟩ := mem_closure_iff.mp hz _ (ho.inter hv) ⟨hm, hz'⟩
  have hne := disjoint_left.mp hd hy'
  obtain ⟨n, hn'⟩ := mem_iUnion.mp (hB.resolve_left fun h ↦ hne (h.symm ▸ hx))
  exact ⟨_, hy, mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun hn'' ↦ hne
    (hn (ha hn'' (hs n hn'))), hn'⟩⟩

/-- In a first countable Hausdorff ambient space the only traces with
countable fan tightness are discrete. -/
theorem discrete (h : Trace j s) (hf : FanTightness .fin X) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  by_contra ho
  have hx : x ∈ closure ({x}ᶜ : Set X) := by
    rw [closure_compl, mem_compl_iff]
    exact fun hm ↦ ho (isOpen_iff_mem_nhds.mpr fun y hy ↦
      (show y = x from hy).symm ▸ mem_interior_iff_mem_nhds.mp hm)
  obtain ⟨U, ha, hb⟩ := (𝓝 (j x)).exists_antitone_seq
  let A (n : ℕ) := {x}ᶜ ∩ j ⁻¹' U n
  have hac (n : ℕ) : x ∈ closure (A n) := by
    have hu : j ⁻¹' U n ∈ 𝓝 x := h.continuous.continuousAt (hb.mpr ⟨n, Subset.rfl⟩)
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨y, ⟨hy, hy'⟩, hn⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hv hu)
    exact ⟨y, hy, hn, hy'⟩
  obtain ⟨B, hs, he, hc⟩ := hf.out x A hac
  have hB (n : ℕ) : (B n).Finite := he n
  have hl : IsClosed (j '' insert x (⋃ n, B n)) := by
    rw [image_insert_eq, image_iUnion]
    exact closed_selections ha (fun _ hv ↦ hb.mp hv)
      (fun n ↦ image_subset_iff.mpr fun _ hy ↦ (hs n hy).2) (fun n ↦ (hB n).image _)
  obtain ⟨O, ho, ho'⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp
    (h.external hl).2 x (mem_insert _ _)
  have hm : x ∈ O := (show x ∈ O ∩ insert x (⋃ n, B n) by rw [ho']; rfl).1
  obtain ⟨y, hy, hB⟩ := mem_closure_iff.mp hc _ ho hm
  have hy' : y ∈ ({x} : Set X) := ho' ▸ ⟨hy, Or.inr hB⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hB
  exact (hs n hn).1 hy'

end Trace

end TopologyByExample.SequenceApex
