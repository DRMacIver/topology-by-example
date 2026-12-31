/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.WeakBaseLimits
import Mathlib.Tactic.TypeStar

/-!
# Symmetric weak bases in Fréchet–Urysohn spaces

Local Hausdorffness or finite covering dimension makes every weak
basic set absorb convergent sequences. For a symmetric weak base
this gives semimetrizability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open Develop

variable {X : Type*} [TopologicalSpace X] [Symmetrizable X] [FrechetUrysohnSpace X]

private theorem semi_of_absorption
    (h : LocallyHausdorffSpace X ∨ FiniteDimensionalSpace X) : Semi X := by
  obtain ⟨B, hr, hs, ha, -, ho⟩ := Symmetrizable.out (X := X)
  have : T1Space X := Develop.t1
  let F (x : X) (n : ℕ) := B n x
  have hF : WeakLimits.Absorbs F := by
    rcases h with h | h
    · exact WeakLimits.absorbs_local ha ho fun x n ↦ hr n x
    · exact WeakLimits.absorbs_bounded ha ho (fun x n ↦ hr n x) WeakLimits.bounded_of_dimension
  refine ⟨inferInstance, B, hs, fun x ↦ ?_⟩
  have hb (n : ℕ) : B n x ∈ 𝓝 x := by
    by_contra hn
    have hcl : x ∈ closure (B n x)ᶜ := by
      rwa [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
    obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hcl
    have hs : range f ⊆ (B n x)ᶜ := range_subset_iff.mpr hf
    exact WeakLimits.infinite_range ht (fun hx ↦ hs hx (hr n x))
      ((hF (WeakLimits.range_converges ht) n).subset fun _ hz ↦ ⟨hz, hs hz⟩)
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := (ho V).mp hv x hx
    exact ⟨n, trivial, hn.trans hs⟩
  exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (hb n) hn

/-- Local Hausdorffness makes the symmetric balls into neighbourhoods. -/
theorem semi_of_local [LocallyHausdorffSpace X] : Semi X :=
  semi_of_absorption (.inl inferInstance)

/-- Finite covering dimension makes the symmetric balls into neighbourhoods. -/
theorem semi_of_dimension [FiniteDimensionalSpace X] : Semi X :=
  semi_of_absorption (.inr inferInstance)

end TopologyByExample.LineBridges
