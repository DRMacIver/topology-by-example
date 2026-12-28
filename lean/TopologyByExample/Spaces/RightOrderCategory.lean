/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.CompletelyBaire

/-!
# Countable ordinals with the right order topology

Only countably many basic rays pass through a point. A closed subspace
contains the supremum of any sequence of its points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RightOrderTopologies

local notation "R" => WithUpper OmegaOne

/-- The strict rays through a point have countably many possible endpoints. -/
theorem pointCountable_omegaOne : HasPointCountableBase R := by
  refine ⟨_, IsUpper.isTopologicalBasis_insert_univ_subbasis, fun x ↦ ?_⟩
  have hc : (Iic x).Countable := OmegaOne.countable_Iic (WithUpper.ofUpper x)
  refine ((hc.image fun a ↦ (Iic a)ᶜ).insert univ).mono ?_
  rintro _ ⟨(rfl | ⟨a, rfl⟩), hx⟩
  · exact .inl rfl
  have ha : a < x := lt_of_not_ge (show ¬x ≤ a from hx)
  exact .inr ⟨a, ha.le, rfl⟩

private theorem bound {F : Set R} (hf : IsClosed F) (u : ℕ → F) :
    ∃ b : F, ∀ n, u n ≤ b := by
  let a (n : ℕ) := WithUpper.ofUpper (u n).val
  have ha := OmegaOne.bddAbove_of_countable (countable_range a)
  let x := WithUpper.toUpper (⨆ n, a n)
  have hx : x ∈ F := by
    by_contra hn
    rcases IsUpper.exists_Ioi_subset_of_mem_nhds (hf.isOpen_compl.mem_nhds hn) with
      ⟨y, hy, hs⟩ | he
    · obtain ⟨n, hn⟩ := (lt_ciSup_iff ha).mp
        (show WithUpper.ofUpper y < ⨆ n, a n from hy)
      exact hs (show (u n).val ∈ Ioi y from hn) (u n).property
    exact (show (u 0).val ∈ Fᶜ from he.symm ▸ mem_univ _) (u 0).property
  exact ⟨⟨x, hx⟩, fun n ↦ le_ciSup ha n⟩

/-- Sequences of points chosen from relatively open sets have a common upper bound. -/
theorem completelyBaire_omegaOne : CompletelyBaire R := by
  intro F hf
  have upper {U : Set F} (hu : IsOpen U) : IsUpperSet U := by
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    exact fun _ _ h hx ↦ IsUpper.isUpperSet_of_isOpen hv h hx
  constructor
  intro V ho hd
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  choose u hm hv using fun n ↦ (hd n).inter_open_nonempty U hu hn
  obtain ⟨b, hb⟩ := bound hf u
  exact ⟨b, upper hu (hb 0) (hm 0), mem_iInter.mpr fun n ↦ upper (ho n) (hb n) (hv n)⟩

end TopologyByExample.RightOrderTopologies
