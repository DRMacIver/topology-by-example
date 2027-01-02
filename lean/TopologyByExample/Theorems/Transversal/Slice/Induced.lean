/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Character
public import TopologyByExample.Theorems.Transversal.Product.Inducing
import TopologyByExample.Operators.ProductTransfers
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable cs*-character and the unrestricted full dichotomy

An inducing map pulls a countable cs*-network back to a network after
adjoining a single set for converging sets with finite image. Applying
this to countably many indiscrete copies allows arbitrary overlaps of
the rows in the full transversal test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha.Transversal.Slice

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable cs*-character lifts along any map inducing the topology. -/
theorem csStar_of_inducing {f : X → Y} (hf : IsInducing f) (h : CountableCsStar Y) :
    CountableCsStar X := by
  intro x
  obtain ⟨L, hl, hw⟩ := h (f x)
  let K := {y | ∀ V ∈ 𝓝 (f x), y ∈ V}
  refine ⟨insert (f ⁻¹' K) (Set.preimage f '' L), (hl.image _).insert _, ?_⟩
  intro U hu hx S hi hs
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  rcases (f '' S).finite_or_infinite with he | he
  · refine ⟨_, mem_insert _ _, fun _ hz ↦ hz V (hv.mem_nhds hx), ?_⟩
    intro hn
    have hfin (y : Y) (_ : y ∈ f '' S) : {z ∈ S | f z = y}.Finite := by
      by_cases hy : y ∈ K
      · exact hn.subset fun _ hz ↦ ⟨show f _ ∈ K from hz.2.symm ▸ hy, hz.1⟩
      change ¬∀ V ∈ 𝓝 (f x), y ∈ V at hy
      push Not at hy
      obtain ⟨W, hw, hy⟩ := hy
      exact (hs _ (hf.continuous.continuousAt.preimage_mem_nhds hw)).subset
        fun z hz ↦ ⟨hz.1, fun hz' ↦ hy (hz.2 ▸ (show f z ∈ W from hz'))⟩
    exact hi ((he.biUnion hfin).subset fun z hz ↦
      mem_iUnion₂.mpr ⟨f z, mem_image_of_mem _ hz, hz, rfl⟩)
  obtain ⟨W, hm, hsub, hin⟩ := hw V hv hx _ he (hs.map hf.continuous)
  refine ⟨_, mem_insert_of_mem _ (mem_image_of_mem _ hm), preimage_mono hsub, ?_⟩
  apply Infinite.of_image f
  refine hin.mono ?_
  rintro _ ⟨hw', z, hz, rfl⟩
  exact ⟨z, ⟨hw', hz⟩, rfl⟩

/-- Countable cs*-character suffices for the full dichotomy with arbitrary overlaps. -/
theorem unrestricted_of_csStar (h : CountableCsStar X) :
    UnrestrictedFullTransversalDichotomy X := by
  apply full_indiscreteCountableProd_iff.mp
  exact (CountableCsStar.transversal
    (csStar_of_inducing isInducing_fst_of_indiscreteTopology h)).1

end TopologyByExample.Alpha.Transversal.Slice
