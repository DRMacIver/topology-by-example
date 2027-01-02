/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Reflection
public import TopologyByExample.Theorems.Transversal.History
import all TopologyByExample.Theorems.Transversal.Reflection
import all TopologyByExample.Theorems.Transversal.FullCover
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.CompactGameBounds

/-!
# Compact tests for both dichotomies

Countable cofinality for the traces of compact sets, support by support,
is enough. This holds for hemicompact spaces and also, under a compact
bound hypothesis, for strategic k-Menger spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

open CoverGames CompactTests

variable {X : Type*} [TopologicalSpace X] {P : Set X → Prop}

/-- A countable list containing the compact traces controls convergence.
The list may depend on the countable set being tested. -/
theorem coversConvergence_of_traces
    (h : ∀ D : Set X, D.Countable → ∃ B : ℕ → Set X, (∀ n, P (B n)) ∧
      ∀ K : Set X, IsCompact K → ∃ n, K ∩ D ⊆ B n) : CoversConvergence P := by
  classical
  intro x D hd hx
  obtain ⟨B, hp, hb⟩ := h D hd
  obtain ⟨m, hm⟩ := hb _ (isCompact_singleton (x := x))
  let L n := if x ∈ B n then B n else B m
  refine ⟨L, fun A ha hl ↦ ?_, fun n ↦ ?_⟩
  · have ht : Tendsto (Subtype.val : A → X) cofinite (𝓝 x) := by
      intro W hw
      exact mem_cofinite.mpr (((hl W hw).preimage Subtype.val_injective.injOn).subset
        fun z hz ↦ ⟨z.property, hz⟩)
    obtain ⟨n, hn⟩ := hb _ ht.isCompact_insert_range_of_cofinite
    have he : L n = B n := ite_eq_left (hn ⟨.inl rfl, hx⟩)
    refine ⟨n, ?_⟩
    rw [he]
    exact finite_empty.subset fun z hz ↦
      (hz.2 (hn ⟨.inr ⟨⟨z, hz.1⟩, rfl⟩, ha hz.1⟩)).elim
  unfold L
  split
  · exact ⟨by assumption, hp n⟩
  · exact ⟨hm ⟨rfl, hx⟩, hp m⟩

/-- Both dichotomies on a hemicompact space can be tested on its compacta. -/
theorem hemicompact [h : Hemicompact X] : CoversConvergence (X := X) IsCompact := by
  obtain ⟨K, hk, hc⟩ := h.out
  apply coversConvergence_of_traces
  refine fun D _ ↦ ⟨K, hk, fun A ha ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc A ha
  exact ⟨n, inter_subset_left.trans hn⟩

/-- In a strategic k-Menger space it suffices to check relatively compact subspaces. -/
theorem strategic (h : Wins .compact .fin .history X) :
    CoversConvergence (X := X) (fun V ↦ WayBelowOpen V univ) :=
  coversConvergence_of_traces fun _ hd ↦ relative_cofinal_on h hd

/-- With compact upper bounds we may test the compact subspaces. -/
theorem strategic_compact (h : Wins .compact .fin .history X) (hb : CompactBounds X) :
    CoversConvergence (X := X) IsCompact :=
  coversConvergence_of_traces fun _ hd ↦ compact_cofinal_on h hb hd

/-- Paracompactness supplies compact upper bounds by taking closures. -/
theorem strategic_paracompact [ParacompactSpace X] (h : Wins .compact .fin .history X) :
    CoversConvergence (X := X) IsCompact :=
  strategic_compact h fun _ hv ↦ ⟨_, hv.isCompact_closure_of_paracompact, subset_closure⟩

end TopologyByExample.Alpha.Transversal
