/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.MixedControl
public import TopologyByExample.Theorems.ProjectiveFree.PairCover

/-!
# Hereditary Lindelöfness of a mixed product

A countable choice of covering sets leaves at worst countably
many rows and columns, which are hereditarily Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

variable {i j : Fin 3}

/-- The mixed products are hereditarily Lindelöf, whereas the
equal-factor products are merely Lindelöf. -/
theorem mixed (h : i ≠ j) : HereditarilyLindelofSpace (P.X i × P.X j) := by
  have := (P.part i).presentation.hereditarily_lindelof
  have := (P.part j).presentation.hereditarily_lindelof
  refine ⟨fun A _ ↦ isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨b,J,hJ,hb⟩ := P.mixed_control h U ho
  have hc : IsLindelof (A \ ⋃ k ∈ J, U k) := by
    refine countable_lines_in_product
      (K := {x | (P.part i).tree.height x ≤ b})
      (L := {y | (P.part j).tree.height y ≤ b})
      ((SouslinDowker.ofBinary (P.part i).tree).countable_below b)
      ((SouslinDowker.ofBinary (P.part j).tree).countable_below b) ?_
    rintro x y ⟨hm,hn⟩
    by_cases hx : (P.part i).tree.height x ≤ b
    · exact Or.inl hx
    by_cases hy : (P.part j).tree.height y ≤ b
    · exact Or.inr hy
    obtain ⟨k,hk,hs⟩ := hb x y (le_of_not_ge hx) (le_of_not_ge hy) (hcov hm)
    exact (hn (mem_iUnion₂.mpr ⟨k,hk,hs x y ((P.part i).tree.prefix_refl _)
      ((P.part j).tree.prefix_refl _) (le_of_not_ge hx) (le_of_not_ge hy)⟩)).elim
  obtain ⟨K,hK,hk⟩ := hc.elim_countable_subcover U ho (fun _ hp ↦ hcov hp.1)
  refine ⟨J ∪ K,hJ.union hK,fun p hp ↦ ?_⟩
  by_cases h : p ∈ ⋃ k ∈ J, U k
  · obtain ⟨k,hk,hp'⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨k,Or.inl hk,hp'⟩
  obtain ⟨k,hk,hp'⟩ := mem_iUnion₂.mp (hk ⟨hp,h⟩)
  exact mem_iUnion₂.mpr ⟨k,Or.inr hk,hp'⟩

end Family

end TopologyByExample.ProjectiveParity
