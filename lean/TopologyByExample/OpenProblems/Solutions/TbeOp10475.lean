/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Spaces.RealUltrafilterPoint

/-!
# A dispersion space of cardinality `𝔠` and weight above `𝔠` (TBE-OP-10475)

Some ultrafilter `𝒰` on `ℝ` has no base indexed by `ℝ`; it is free, since a principal
ultrafilter has a one-set base. Adjoin to the discrete space `ℝ` one point whose neighbourhoods
trace members of `𝒰` on `ℝ`. Every real is a clopen singleton, so this space is totally
disconnected, and any basis of size at most `𝔠` would yield a base of `𝒰` indexed by `ℝ`, so its
weight exceeds `𝔠`. Its open extension has cardinality `𝔠`, has a dispersion point (the added
point), and still has weight above `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10475

open OpenProblems.FrontierMined

/-- TBE-OP-10475: some space of cardinality `𝔠` with a dispersion point has weight above `𝔠`. -/
theorem curated100Frontier10475 : Curated100Frontier10475 := by
  obtain ⟨𝒰, h𝒰⟩ := exists_ultrafilter_no_real_base
  have hfree : ∀ x, ({x}ᶜ : Set ℝ) ∈ 𝒰 := fun x ↦ by
    by_contra hx
    have hx' : ({x} : Set ℝ) ∈ 𝒰 := Ultrafilter.compl_notMem_iff.1 hx
    obtain ⟨A, hA, hnot⟩ := h𝒰 (fun _ ↦ {x}) fun _ ↦ hx'
    obtain ⟨y, hyx, hyA⟩ := Ultrafilter.nonempty_of_mem (inter_mem hx' hA)
    rw [mem_singleton_iff.1 hyx] at hyA
    exact hnot 0 (singleton_subset_iff.2 hyA)
  have := RealUltrafilterPoint.totallyDisconnectedSpace hfree
  refine ⟨OpenExtension (RealUltrafilterPoint 𝒰), inferInstance, ?_,
    OpenExtension.hasDispersionPoint_iff.2 this, fun hw ↦ ?_⟩
  · change #(Option (Option ℝ)) = 𝔠
    rw [mk_option, mk_option, mk_real, add_assoc, one_add_one_eq_two, continuum_add_ofNat]
  · obtain ⟨g, hg, hbase⟩ :=
      RealUltrafilterPoint.exists_base_of_weight (OpenExtension.weight_iff.1 hw)
    obtain ⟨A, hA, hnot⟩ := h𝒰 g hg
    obtain ⟨i, hi⟩ := hbase A hA
    exact hnot i hi

end TopologyByExample.OpenProblems.Solutions.TbeOp10475
