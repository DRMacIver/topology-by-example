/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThinSets.Principle
public import TopologyByExample.Axioms.RothbergerTower
import TopologyByExample.Cardinals.StandardDominatingOne
import TopologyByExample.Theorems.PseudoIntersectionCompactness
import TopologyByExample.Theorems.ThinSets.Upper
import TopologyByExample.Theorems.TowerPerfectlyNormal

/-!
# Thin sets from a large tower number

When the tower number exceeds `ℵ₁`, so do the bounding and pseudointersection numbers.
The former gives almost upper bounds. The latter produces infinite thin subsets from the
finite intersection property on a countable set. This leaves just one condition on the
rows beyond containing their respective indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.ThinSets

open Set Filter Cardinal CardinalCharacteristics

variable {R : OmegaOne → Set OmegaOne}

/-- A countable set with no finite row cover has an infinite thin subset if
the pseudointersection number exceeds `ℵ₁`. -/
theorem thin_of_lt_pseudoIntersectionNumber (hp : ℵ₁ < pseudoIntersectionNumber)
    (hr : ∀ i, i ∈ R i) (c : Set OmegaOne) (hc : c.Countable) (hn : ¬ RowCovered R c) :
    ∃ d ⊆ c, d.Infinite ∧ RowThin R d := by
  have := hc.to_subtype
  have h (t : Finset OmegaOne) : ∃ x : c, ∀ i ∈ t, x.val ∉ R i := by
    by_contra! he
    exact hn ⟨t, t.finite_toSet, fun x hx ↦ he ⟨x, hx⟩⟩
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber
    (Cardinals.Standard.mk_omegaOne.trans_lt hp) (fun i (x : c) ↦ x.val ∉ R i) h
  let v : ℕ → OmegaOne := fun n ↦ (u n).val
  have hv (i) : ∀ᶠ n in atTop, v n ∉ R i := hu i
  refine ⟨range v, range_subset_iff.mpr fun n ↦ (u n).property, fun hfin ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨n, hn⟩ := ((eventually_all_finite hfin).mpr fun i _ ↦ hv i).exists
    exact hn _ (mem_range_self n) (hr _)
  · obtain ⟨k, hk⟩ := eventually_atTop.mp (hv i)
    refine ((finite_Iio k).image v).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun h ↦ hk n h hn, rfl⟩

/-- With a large tower number it suffices to find a countable part of each uncountable
set that cannot be covered by finitely many rows. -/
theorem exists_thin_of_lt_towerNumber (ht : ℵ₁ < towerNumber) (hti : ThinSetPrinciple)
    (hr : ∀ i, i ∈ R i)
    (hu : ∀ b : Set OmegaOne, ¬ b.Countable → ∃ c ⊆ b, c.Countable ∧ ¬ RowCovered R c) :
    ∃ b : Set OmegaOne, ¬ b.Countable ∧ RowThin R b :=
  hti R ⟨hr, upper (ht.trans_le towerNumber_le_boundingNumber) R,
    thin_of_lt_pseudoIntersectionNumber
      (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber ht) hr, hu⟩

end TopologyByExample.ThinSets
