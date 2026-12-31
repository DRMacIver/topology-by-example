/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PointwiseCountableType

/-!
# Countably paracompact R₁ spaces of pointwise countable type

Countable paracompactness lets us pass from separating the individual
points of a closed set from a compact set of countable character to
separating the two sets. In an R₁ space this yields regularity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountablyParacompactSpace

variable {X : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]

/-- Use decreasing closed obstructions to separating a compact witness
from a closed set. -/
theorem separate_of_outer_character {K F : Set X} (hk : IsCompact K)
    (hb : (𝓝ˢ K).IsCountablyGenerated) (hf : IsClosed F)
    (hs : ∀ y ∈ F, SeparatedNhds {y} K) : SeparatedNhds K F := by
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  let A (n : ℕ) := closure (B n) ∩ F
  have ha (n : ℕ) : IsClosed (A n) := isClosed_closure.inter hf
  have hm : Antitone A := fun _ _ h ↦ inter_subset_inter_left _ (closure_mono (hh.antitone h))
  have he : ⋂ n, A n = ∅ := by
    refine eq_empty_of_forall_notMem fun y hy ↦ ?_
    obtain ⟨U, V, hu, hv, hyU, hKV, hUV⟩ := hs y (mem_iInter.mp hy 0).2
    obtain ⟨n, hn⟩ := hh.mem_iff.mp (hv.mem_nhdsSet.mpr hKV)
    exact disjoint_left.mp (hUV.closure_right hu) (hyU rfl) (closure_mono hn (mem_iInter.mp hy n).1)
  obtain ⟨G, hg, hs, hmono, hG⟩ := exists_open_iInter_closure_eq_empty ha hm he
  have hcov : K ⊆ ⋃ i, (closure (G i))ᶜ := by
    rw [← compl_iInter, hG, compl_empty]
    exact subset_univ _
  have hmon : Monotone (fun i ↦ (closure (G i))ᶜ) := fun _ _ h ↦
    compl_subset_compl.mpr (closure_mono (hmono h))
  obtain ⟨i, hi⟩ := hk.elim_directed_cover _ (fun _ ↦ isClosed_closure.isOpen_compl)
    hcov hmon.directed_le
  obtain ⟨k, hk⟩ := hh.mem_iff.mp (isClosed_closure.isOpen_compl.mem_nhdsSet.mpr hi)
  let n := max i k
  refine ⟨B n, (closure (B n))ᶜ, (ho n).1, isClosed_closure.isOpen_compl,
    (ho n).2, fun y hy hyB ↦ ?_, disjoint_compl_right.mono_left subset_closure⟩
  have hyG := hs i ⟨closure_mono (hh.antitone (le_max_left i k)) hyB, hy⟩
  obtain ⟨z, hzG, hzB⟩ := mem_closure_iff.mp hyB _ (hg i) hyG
  exact hk (hh.antitone (le_max_right i k) hzB) (subset_closure hzG)

/-- Compact sets have compact closure in a preregular space. -/
theorem regular_of_type [R1Space X] (h : PointwiseCountableType X) : RegularSpace X := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x s hs
  obtain ⟨O, hOs, ho, hxO⟩ := mem_nhds_iff.mp hs
  obtain ⟨K, hx, hk, hb⟩ := h x
  have hF : IsClosed (closure K ∩ Oᶜ) := isClosed_closure.inter ho.isClosed_compl
  have hd : Disjoint ({x} : Set X) (closure K ∩ Oᶜ) :=
    disjoint_singleton_left.mpr fun he ↦ he.2 hxO
  obtain ⟨U, V, hu, hv, hxu, hfv, huv⟩ := SeparatedNhds.of_isCompact_isCompact_isClosed
    isCompact_singleton (hk.closure.inter_right ho.isClosed_compl) hF hd
  have hf : IsClosed (closure U ∩ Oᶜ) := isClosed_closure.inter ho.isClosed_compl
  have hsep (y : X) (hy : y ∈ closure U ∩ Oᶜ) : SeparatedNhds {y} K := by
    have hyK : y ∉ closure K := fun h ↦
      disjoint_left.mp (huv.closure_left hv) hy.1 (hfv ⟨h, hy.2⟩)
    exact (SeparatedNhds.of_isCompact_isCompact_isClosed isCompact_singleton hk.closure
      isClosed_closure (disjoint_singleton_left.mpr hyK)).mono Subset.rfl subset_closure
  obtain ⟨W, T, hw, ht, hkw, hft, hwt⟩ := separate_of_outer_character hk hb hf hsep
  refine ⟨closure (U ∩ W), mem_of_superset ((hu.inter hw).mem_nhds ⟨hxu rfl, hkw hx⟩)
    subset_closure, isClosed_closure, fun y hy ↦ hOs (by_contra fun hn ↦ ?_)⟩
  exact disjoint_left.mp (hwt.closure_left ht) (closure_mono inter_subset_right hy)
    (hft ⟨closure_mono inter_subset_left hy, hn⟩)

end TopologyByExample.CountablyParacompactSpace
