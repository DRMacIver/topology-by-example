/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinementProperties

/-!
# Local bases in the α-topology of a space with dense isolated points

A single nowhere dense deletion at each point accounts for all possible
deletions there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NowhereDenseRefinement

variable {X : Type*} [TopologicalSpace X]

/-- With dense isolated points the α-topology preserves first countability. -/
theorem firstCountable [FirstCountableTopology X] (h : DenseIsolatedPoints X) :
    FirstCountableTopology (NowhereDenseRefinement X) := by
  let D := {x : X | IsOpen ({x} : Set X)}
  have ho : IsOpen D := isOpen_iff_mem_nhds.mpr fun x hx ↦
    mem_of_superset ((show IsOpen ({x} : Set X) from hx).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)
  have hn : IsNowhereDense Dᶜ := (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, h⟩).2
  constructor
  intro x
  obtain ⟨B, hB, hb⟩ := (nhds_basis_opens (forget x)).exists_antitone_subbasis
  let E := Dᶜ \ {forget x}
  have he : IsNowhereDense E := hn.mono sdiff_subset
  let A (n : ℕ) := forget ⁻¹' (B n \ E)
  refine HasBasis.isCountablyGenerated (p := fun _ ↦ True) (s := A) ⟨fun W ↦ ⟨?_, ?_⟩⟩
  · intro hw
    obtain ⟨V, hv, hx, F, hf, hx', hs⟩ := IdealRefinement.mem_nhds_iff.mp hw
    obtain ⟨n, hnv⟩ := hb.mem_iff.mp (hv.mem_nhds hx)
    have sub : F ⊆ E := by
      intro y hy
      refine ⟨?_, fun hxy ↦ hx' ((show y = forget x from hxy) ▸ hy)⟩
      intro hy'
      obtain ⟨z, hz, hz'⟩ := codense F hf _ hy' (singleton_nonempty y)
      exact hz' ((show z = y from hz).symm ▸ hy)
    exact ⟨n, trivial, (preimage_mono (sdiff_subset_sdiff hnv sub)).trans hs⟩
  rintro ⟨n, -, hs⟩
  exact IdealRefinement.mem_nhds_iff.mpr
    ⟨B n, (hB n).2, (hB n).1, E, he, fun he ↦ he.2 rfl, hs⟩

end TopologyByExample.NowhereDenseRefinement
