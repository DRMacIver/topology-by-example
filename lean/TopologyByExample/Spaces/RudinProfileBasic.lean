/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinCollectionwiseNormal
public import TopologyByExample.Spaces.RudinCardinality
public import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.Category

/-!
# Basic additional properties of Rudin's space

The least point is isolated. Disjoint coordinate intervals indexed by `ω₁`
show that the countable chain condition fails. The cardinality and the Dowker
obstruction supply the remaining elementary negative facts used in the profile.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The first uncountable ordinal bounds every coordinate from below. -/
theorem omegaOne_le_ordinal (x : Space) (n : ℕ) : ω₁ ≤ ordinal (x.coord n) := by
  simpa only [Cardinal.ord_aleph] using
    (Cardinal.ord_le.2 (Cardinal.aleph_one_le_iff.2
      ((uncountable_cofinality x n).trans_le (Ordinal.cof_le_card _))))

/-- The constant `ω₁` point is isolated. -/
theorem isOpen_singleton_constantOmegaOne : IsOpen ({constantOmegaOne} : Set Space) := by
  have he : box zero constantOmegaOne.coord = {constantOmegaOne} := by
    apply Subset.antisymm
    · intro x hx
      apply mem_singleton_iff.2
      apply Space.ext
      funext n
      apply ordinal_injective
      apply le_antisymm
      · exact ordinal_le_ordinal.2 ((hx n).2)
      · simpa only [constantOmegaOne, ordinal_coordinate] using omegaOne_le_ordinal x n
    · exact singleton_subset_iff.2 (mem_box_zero_self constantOmegaOne)
  exact he ▸ isOpen_box zero constantOmegaOne.coord

instance : HasIsolatedPoint Space := ⟨⟨constantOmegaOne, isOpen_singleton_constantOmegaOne⟩⟩

instance : Infinite Space := by
  apply Cardinal.aleph0_le_mk_iff.1
  exact Cardinal.aleph0_le_continuum.trans continuum_le_cardinal

instance : Nontrivial Space := inferInstance

/-- Rudin's space is not fully T₄. -/
theorem not_fullyT4Space : ¬FullyT4Space Space := by
  intro h
  let := h
  exact not_countablyParacompactSpace FullyT4Space.countablyParacompactSpace

/-- Its cardinality is never less than the continuum. -/
theorem not_cardinality_less_than_continuum : ¬Cardinal.mk Space < Cardinal.continuum :=
  continuum_le_cardinal.not_gt

/-- An ordinal below `ω₁` determines a disjoint nonempty coordinate interval. -/
def chainInterval (a : Index 0) : Set Space :=
  {x | ω₁ * a.toOrd < ordinal (x.coord 1) ∧ ordinal (x.coord 1) ≤ inflate a.toOrd}

/-- The interval endpoints lie below the second coordinate bound. -/
theorem inflate_index_lt (a : Index 0) : inflate a.toOrd < Ordinal.omega 2 := by
  apply Ordinal.isPrincipal_mul_omega
  · exact Ordinal.omega_strictMono (by norm_num)
  · exact (Cardinal.isSuccLimit_omega 2).add_one_lt
      (a.toOrd.property.trans (Ordinal.omega_strictMono (by norm_num)))

/-- Each interval is open. -/
theorem isOpen_chainInterval (a : Index 0) : IsOpen (chainInterval a) := by
  let l : Coordinate 1 := coordinate 1 (ω₁ * a.toOrd)
    ((mul_le_mul_right le_self_add ω₁).trans (inflate_index_lt a).le)
  let u : Coordinate 1 := coordinate 1 (inflate a.toOrd) (inflate_index_lt a).le
  have hl : ordinal l = ω₁ * a.toOrd := ordinal_coordinate _ _ _
  have hu : ordinal u = inflate a.toOrd := ordinal_coordinate _ _ _
  convert (isClopen_coordinate_le 1 l).isClosed.isOpen_compl.inter
    (isClopen_coordinate_le 1 u).isOpen using 1
  ext x
  simp only [chainInterval, mem_inter_iff, mem_compl_iff, mem_ofPred_eq,
    ← ordinal_le_ordinal, hl, hu, not_le]

/-- Every interval contains a point of uniform cofinality `ω₁`. -/
theorem chainInterval_nonempty (a : Index 0) : (chainInterval a).Nonempty := by
  let u : Coordinate 1 := coordinate 1 (inflate a.toOrd) (inflate_index_lt a).le
  have hu : ℵ₀ < (ordinal u).cof := by
    rw [show ordinal u = inflate a.toOrd from ordinal_coordinate _ _ _, cof_inflate]
    exact Cardinal.aleph0_lt_aleph_one
  refine ⟨replaceCoordinate constantOmegaOne 1 u hu, ?_⟩
  change ω₁ * a.toOrd < ordinal u ∧ ordinal u ≤ inflate a.toOrd
  rw [show ordinal u = inflate a.toOrd from ordinal_coordinate _ _ _]
  exact ⟨mul_lt_mul_of_pos_left (lt_add_one _) (Ordinal.omega_pos _), le_rfl⟩

/-- The coordinate intervals indexed by distinct countable ordinals are disjoint. -/
theorem pairwiseDisjoint_chainInterval :
    Pairwise (fun a b ↦ Disjoint (chainInterval a) (chainInterval b)) := by
  intro a b hab
  rw [disjoint_left]
  intro x hxa hxb
  have contradiction_of_lt {a b : Index 0} (hab : a < b)
      (ha : x ∈ chainInterval a) (hb : x ∈ chainInterval b) : False := by
    have hle : inflate a.toOrd ≤ ω₁ * b.toOrd :=
      mul_le_mul_right (by
        exact Order.succ_le_of_lt (Ordinal.ToType.mk.symm.strictMono hab)) ω₁
    exact (hb.1.trans_le (ha.2.trans hle)).false
  rcases lt_or_gt_of_ne hab with h | h
  · exact contradiction_of_lt h hxa hxb
  · exact contradiction_of_lt h hxb hxa

/-- Rudin's space fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hinj : Function.Injective chainInterval := by
    intro a b he
    by_contra hab
    obtain ⟨x, hx⟩ := chainInterval_nonempty a
    exact disjoint_left.1 (pairwiseDisjoint_chainInterval hab) hx (he ▸ hx)
  have hc := h (range chainInterval) (by
    rintro _ ⟨a, rfl⟩; exact ⟨isOpen_chainInterval a, chainInterval_nonempty a⟩) (by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact pairwiseDisjoint_chainInterval (fun he ↦ hab (he ▸ rfl)))
  have hc' : (univ : Set (Index 0)).Countable :=
    countable_of_injective_of_countable_image hinj.injOn (by simpa using hc)
  have : Countable (Index 0) := countable_univ_iff.1 hc'
  have hle := Cardinal.mk_le_aleph0 (α := Index 0)
  have : Cardinal.aleph 1 ≤ ℵ₀ := by simpa only [cardinal_index, Nat.cast_zero, zero_add] using hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge this

end TopologyByExample.RudinDowker
