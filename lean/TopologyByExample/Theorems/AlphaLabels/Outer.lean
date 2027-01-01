/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Graph

/-!
# Compact countable subsets of first countable spaces

Finitely many choices from countable local bases form a countable
outer base for the subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.Alpha.Labels

theorem countable_outer {K : Type*} [TopologicalSpace K] [FirstCountableTopology K]
    {F : Set K} (hf : IsCompact F) (hc : F.Countable) : (𝓝ˢ F).IsCountablyGenerated := by
  have : Countable F := hc
  choose b hb he using fun x : F ↦ (nhds_basis_opens x.val).exists_antitone_subbasis
  let U (s : Finset (F × ℕ)) := ⋃ i ∈ s, b i.1 i.2
  have ho (s) : IsOpen (U s) := isOpen_biUnion fun i _ ↦ (hb i.1 i.2).2
  have h : (𝓝ˢ F).HasBasis (fun s ↦ F ⊆ U s) U := by
    refine ⟨fun W ↦ ⟨fun hw ↦ ?_, ?_⟩⟩
    · choose g hg using fun x : F ↦ (he x).mem_iff.mp (mem_nhdsSet_iff_forall.mp hw _ x.property)
      have hF : F ⊆ ⋃ x : F, b x (g x) := fun a ha ↦
        mem_iUnion.mpr ⟨⟨a, ha⟩, (hb _ _).1⟩
      obtain ⟨s, hs⟩ := hf.elim_finite_subcover _ (fun x ↦ (hb x _).2) hF
      let := Classical.typeDecidableEq (F × ℕ)
      refine ⟨s.image (fun x ↦ (x, g x)), hs.trans ?_, ?_⟩
      · exact iUnion₂_subset fun x hx ↦ subset_iUnion₂_of_subset (x, g x)
          (Finset.mem_image.mpr ⟨x, hx, rfl⟩) Subset.rfl
      refine iUnion₂_subset fun i hi ↦ ?_
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hi
      exact hg x
    rintro ⟨s, hs, he⟩
    exact mem_of_superset ((ho s).mem_nhdsSet.mpr hs) he
  exact h.isCountablyGenerated

end TopologyByExample.Alpha.Labels
