/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Arc-connected spaces with a countable dispersion set are separable

In a nontrivial arc-connected space with a countable dispersion set `D`, every nonempty
open set meets an initial subinterval of an injective path, which cannot avoid `D`, so
`D` is dense.

Extracted from `TopologyByExample.OpenProblems.Solutions.FoldedLines` (written by Codex
under the direction of Evgenii Pavlov) by Gemini (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- Every arc-connected space with a countable dispersion set is separable. -/
theorem separableSpace_of_arcConnectedSpace_of_hasCountableDispersionSet
    {X : Type*} [TopologicalSpace X] [ArcConnectedSpace X]
    [d : HasCountableDispersionSet X] : SeparableSpace X := by
  cases subsingleton_or_nontrivial X
  · infer_instance
  obtain ⟨D, hc, hd⟩ := d.exists_set
  refine ⟨D, hc, dense_iff_inter_open.mpr ?_⟩
  rintro U ho ⟨x, hx⟩
  obtain ⟨y, hne⟩ := exists_ne x
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_injective_path _ _ hne.symm
  have h : p ⁻¹' U ∈ 𝓝 (0 : I) := (ho.preimage p.continuous).mem_nhds (by simpa using hx)
  obtain ⟨t, ht, hs⟩ := exists_Ico_subset_of_mem_nhds h ⟨1, zero_lt_one⟩
  by_contra hm
  have hsub : p '' Ico 0 t ⊆ Dᶜ := by
    rintro _ ⟨s, hst, rfl⟩ hD
    exact hm ⟨_, hs hst, hD⟩
  have ht' := hd _ hsub (isPreconnected_Ico.image _ p.continuous.continuousOn)
  obtain ⟨u, hu, hut⟩ := exists_between ht
  exact hu.ne (hp (ht' (mem_image_of_mem p ⟨le_rfl, ht⟩) (mem_image_of_mem p ⟨hu.le, hut⟩)))

end TopologyByExample
