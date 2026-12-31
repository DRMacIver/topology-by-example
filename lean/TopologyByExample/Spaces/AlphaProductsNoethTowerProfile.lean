/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethTowerAlpha
public import TopologyByExample.Spaces.AlphaProductsNoethTowerTests
public import TopologyByExample.Theorems.NetworkValues

/-!
# A countable network and Baire category for the ordinal rows

The auxiliary Cantor coordinates yield a continuous parametrisation
of all the nodes by a second-countable space. Nonempty opens are
cocountable, giving hyperconnectedness and the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Alpha.NoethTower

/-- Adding countable rows to the countable ordinals gives cardinality ℵ₁. -/
theorem size : #Point = ℵ₁ := by
  change #(Option ((Ordinal.omega 1).ToType × Finset ℕ)) = _
  rw [mk_option, mk_prod, lift_id, lift_id, mk_toType, Ordinal.card_omega,
    mk_finset_of_infinite, mk_nat, mul_aleph0_eq aleph0_lt_aleph_one.le]
  exact Cardinal.add_eq_left aleph0_lt_aleph_one.le (one_le_aleph0.trans aleph0_lt_aleph_one.le)

/-- Every nonempty open set is cocountable. -/
theorem large {U : Set Point} (hu : IsOpen U) (hn : U.Nonempty) : Uᶜ.Countable := by
  obtain ⟨F, hf, -, hs⟩ := presentation.basic hu hn.choose_spec
  refine (hf.countable.biUnion (t := fun i _ ↦ piece i) ?_).mono hs
  rintro (i | x) _
  · exact (body_countable i).image cell
  exact countable_singleton x

private theorem meet {U V : Set Point} (hu : Uᶜ.Countable) (hv : Vᶜ.Countable) :
    (U ∩ V).Nonempty := by
  by_contra hn
  have hc : (univ : Set Point).Countable := by
    refine (hu.union hv).mono ?_
    intro x _
    exact or_iff_not_imp_left.mpr fun h h' ↦ hn ⟨x, not_not.mp h, h'⟩
  have : Countable Point := countable_univ_iff.mp hc
  exact aleph0_lt_aleph_one.not_ge (size ▸ (mk_le_aleph0 (α := Point)))

instance : PreirreducibleSpace Point where
  isPreirreducible_univ _ _ hu hv hn hm := by
    obtain ⟨a, ha, hb⟩ := meet (large hu (hn.mono inter_subset_right))
      (large hv (hm.mono inter_subset_right))
    exact ⟨a, trivial, ha, hb⟩

instance : BaireSpace Point where
  baire_property U ho hd := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ meet (large hv hn) ?_
    rw [compl_iInter]
    exact countable_iUnion fun n ↦ large (ho n) (hd n).nonempty

/-- A bijection from nodes to their Cantor codes. -/
def codes := Equiv.ofInjective paint paint_inj

theorem coded_continuous : Continuous (cell ∘ codes.symm) := by
  have hi : Injective (cell ∘ codes.symm) := cell_inj.comp codes.symm.injective
  apply presentation.continuous
  rintro (i | z)
  · have he : (cell ∘ codes.symm) ⁻¹' piece (.inl i) =
        (Subtype.val : range paint → Palette) ⁻¹' insert i.1.2 (paint '' body i) := by
      ext c
      change cell (codes.symm c) ∈ cell '' body i ↔ c.val ∈ insert i.1.2 (paint '' body i)
      have hi' : cell (codes.symm c) ∈ cell '' body i ↔ codes.symm c ∈ body i := by
        constructor
        · rintro ⟨x, hx, he⟩
          exact cell_inj he ▸ hx
        exact fun hx ↦ mem_image_of_mem _ hx
      rw [hi', palette_iff i]
      change (codes (codes.symm c)).val ∈ insert i.1.2 (paint '' body i) ↔ _
      rw [Equiv.apply_symm_apply]
    rw [he]
    exact (palette_compact i).isClosed.preimage continuous_subtypeVal
  exact ((finite_singleton z).preimage hi.injOn).isClosed

/-- The space has a countable network. -/
theorem network : CountableNetwork Point := by
  apply CountableNetwork.of_two_pieces coded_continuous
    (continuous_const (X := Unit) (y := apex))
  refine eq_univ_of_forall fun z ↦ ?_
  rcases cases_point z with rfl | ⟨x, rfl⟩
  · exact .inr ⟨(), rfl⟩
  exact .inl ⟨codes x, congrArg cell (codes.symm_apply_apply x)⟩

end TopologyByExample.Alpha.NoethTower
