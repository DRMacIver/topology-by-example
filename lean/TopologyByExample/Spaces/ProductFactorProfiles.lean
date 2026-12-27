/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CollapsedBernsteinProducts
public import TopologyByExample.Spaces.CountableSubsetsOmegaOne
import all TopologyByExample.Spaces.CountableSubsetsOmegaOne
public import TopologyByExample.Operators.FrechetSelectionProducts
public import TopologyByExample.Theorems.PSpaces

/-!
# Two factors of nonsequential and non-countably metacompact products

Strong selection fails on the collapsed Bernstein set. The space of
countable subsets of ω₁ is an uncountable P-space without isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- The product with the original Bernstein set rules out strong selection. -/
theorem CollapsedBernstein.not_stronglyFrechetUrysohn :
    ¬ StronglyFrechetUrysohn CollapsedBernstein.Space := by
  intro h
  have := (h.prod (Y := BernsteinPlane.carrier)).frechet
  exact not_sequential_prod inferInstance

namespace CountableSubsetsOmegaOne

/-- Countably many initial segments fit inside a single initial segment. -/
theorem pSpace : PSpace CountableSubsetsOmegaOne := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  intro x hx
  choose a ha using fun n ↦ hu n x (mem_iInter.mp hx n)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨b, fun y hy ↦ mem_iInter.mpr fun n ↦ ha n ?_⟩
  exact fun i hi ↦ hy i (hi.trans (hb (mem_range_self n)))

/-- The union of countably many points would be bounded in ω₁. -/
theorem not_countable : ¬ Countable CountableSubsetsOmegaOne := by
  intro h
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (countable_iUnion fun x : CountableSubsetsOmegaOne ↦ x.countable)
  obtain ⟨a, ha⟩ := exists_gt b
  exact ha.not_ge (hb (mem_iUnion.mpr ⟨⟨{a}, countable_singleton a⟩, mem_singleton a⟩))

/-- Every basic neighbourhood permits an extra point beyond its cutoff. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint CountableSubsetsOmegaOne := by
  rintro ⟨x, hx⟩
  obtain ⟨a, ha⟩ := hx x (mem_singleton x)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable x.countable
  obtain ⟨c, hc⟩ := exists_gt (max a b)
  let y : CountableSubsetsOmegaOne := ⟨insert c x.carrier, x.countable.insert c⟩
  have hy : y ∈ basicNhd x a := by
    intro i hi
    have hne : i ≠ c := (hi.trans_lt ((le_max_left _ _).trans_lt hc)).ne
    exact mem_insert_iff.trans (or_iff_right hne)
  have he : y = x := ha hy
  have hm : c ∈ y.carrier := mem_insert _ _
  exact hc.not_ge ((hb (he ▸ hm)).trans (le_max_right _ _))

end CountableSubsetsOmegaOne

end TopologyByExample
