/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Spaces.OrdinalFan
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Vaughan's space and its two-apex quotient

The ordinal fan has countable π-character. Each apex is approached along
one sequence of isolated points. At a limit column one can approach from
successor columns on the same row. Removing the other apex and each of
the countably many closed rows exhibits each apex as a Gδ point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter Order

namespace TopologyByExample.Cardinals.Standard

open VaughanSpace OrdinalFan

private def vaughanCode : VaughanSpace → OmegaOne × (ℕ ⊕ Bool)
  | pt a n => (a, .inl n)
  | tip a _ => (a, .inr (tipColour a))
  | top a _ c => (a, .inr c)

private theorem vaughanCode_injective : Function.Injective vaughanCode := by
  rintro (⟨a, m⟩ | ⟨a, h⟩ | ⟨a, h, c⟩) (⟨b, n⟩ | ⟨b, k⟩ | ⟨b, k, d⟩) he <;>
    simp only [vaughanCode, Prod.mk.injEq, Sum.inl.injEq, Sum.inr.injEq,
      reduceCtorEq, and_false] at he <;> grind

theorem mk_vaughan : #VaughanSpace = ℵ₁ := by
  refine le_antisymm ((mk_le_of_injective vaughanCode_injective).trans ?_) ?_
  · rw [mk_prod, lift_id, lift_id, mk_omegaOne]
    exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le)
  rw [← mk_omegaOne]
  exact mk_le_of_injective (f := fun a ↦ pt a 0) fun _ _ h ↦ congrArg rank h

theorem mk_ordinalFan : #OrdinalFan = ℵ₁ := by
  refine le_antisymm ((mk_le_of_surjective surjective_collapse).trans_eq mk_vaughan) ?_
  rw [← mk_omegaOne]
  exact mk_le_of_injective (f := fun a ↦ grid a 0) fun _ _ h ↦ (grid.inj h).1

private theorem open_grid {a : OmegaOne} (ha : ¬IsSuccLimit a) (n : ℕ) :
    IsOpen ({grid a n} : Set OrdinalFan) := by
  apply isOpen_coinduced.mpr
  have he : collapse ⁻¹' {grid a n} = {pt a n} := by
    ext x
    cases x <;> simp [collapse]
  rw [he, ← basic_pt_of_not_isSuccLimit ha n (⊥, 0)]
  exact isOpen_basic (isIndex_bot _ _)

theorem piCharacter_ordinalFan : piCharacter OrdinalFan ≤ ℵ₀ := by
  apply piCharacter_le_of_closure le_rfl
  rintro (⟨a, i⟩ | ⟨c⟩) hn
  · have ha : IsSuccLimit a := by_contra fun h ↦ hn (open_grid h i)
    let f (b : OmegaOne) := grid (succ b) i
    refine ⟨f '' Iio a, le_aleph0_iff_set_countable.mpr ((OmegaOne.countable_Iio a).image f),
      ?_, mem_closure_iff.mpr ?_⟩
    · rintro _ ⟨b, _, rfl⟩
      exact open_grid (not_isSuccLimit_succ b) i
    intro U hu hx
    obtain ⟨k, hk, hs⟩ := (hasBasis_nhds (pt a i)).mem_iff.mp
      ((hu.preimage continuous_collapse).mem_nhds (show pt a i ∈ collapse ⁻¹' U from hx))
    have h := hk.lt ha
    exact ⟨f k.1, hs (show pt (succ k.1) i ∈ basic (pt a i) k from
      ⟨_, rfl, fun _ ↦ ⟨lt_succ _, (ha.succ_lt h).le⟩, fun hn ↦ (hn ha).elim⟩),
      mem_image_of_mem f h⟩
  · obtain ⟨a, _, ha, rfl⟩ := exists_gt_tipColour ⊥ c
    refine ⟨range (grid a), le_aleph0_iff_set_countable.mpr (countable_range _), ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact open_grid ha n
    exact mem_closure_of_tendsto
      ((continuous_collapse.tendsto _).comp (tendsto_pt_tip a ha))
      (Eventually.of_forall fun n ↦ mem_range_self n)

private theorem open_row (a : OmegaOne) (i : ℕ) :
    IsOpen ((fun b ↦ grid b i) '' Iic a) := by
  apply isOpen_coinduced.mpr
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨b, hb, h⟩ := hx
  cases x with
  | tip | top => cases h
  | pt c j =>
    obtain ⟨rfl, rfl⟩ := grid.inj h
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ 0) fun y hy ↦ ?_
    obtain ⟨d, rfl⟩ := exists_pt_of_mem_basic_pt hy
    exact ⟨d, (rank_le_of_mem_basic hy).trans hb, rfl⟩

private theorem grid_gdelta (a : OmegaOne) (i : ℕ) : IsGδ ({grid a i} : Set OrdinalFan) := by
  let U := (fun b ↦ grid b i) '' Iic a
  have ho : IsOpen U := open_row a i
  have hc : (U \ {grid a i}).Countable :=
    ((OmegaOne.countable_Iic a).image (fun b ↦ grid b i)).mono sdiff_subset
  have he : U ∩ (U \ {grid a i})ᶜ = {grid a i} := by
    have hx : grid a i ∈ U := mem_image_of_mem _ (mem_Iic.mpr le_rfl)
    ext x
    simp only [mem_inter_iff, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff]
    grind
  exact he ▸ ho.isGδ.inter hc.isGδ_compl

private theorem closed_row (i : ℕ) : IsClosed (range fun a ↦ grid a i) := by
  have he : (range fun a ↦ grid a i) = collapse '' (range fun a ↦ pt a i) :=
    range_comp collapse (fun a ↦ pt a i)
  rw [he]
  apply isClosedMap_collapse
  refine isClosed_of_forall fun y hy ↦ ?_
  obtain ⟨k, hk, hd⟩ := exists_basic_subset_ne_pt (i := i) (y := y)
    (fun a h ↦ hy ⟨a, h.symm⟩)
  exact ⟨k, hk, fun z hz ⟨a, h⟩ ↦ hd z hz a h.symm⟩

theorem pseudocharacter_ordinalFan : pseudocharacter OrdinalFan = ℵ₀ := by
  rw [pseudocharacter_eq_aleph0_iff]
  rintro (⟨a, i⟩ | ⟨c⟩)
  · exact grid_gdelta _ _
  have he : ({apex c} : Set OrdinalFan) =
      {apex (!c)}ᶜ ∩ ⋂ i : ℕ, (range fun a ↦ grid a i)ᶜ := by
    ext x
    cases x with
    | grid a i => simp
    | apex b => cases c <;> cases b <;> simp
  rw [he]
  exact isClosed_singleton.isOpen_compl.isGδ.inter
    (IsGδ.iInter_of_isOpen fun i ↦ (closed_row i).isOpen_compl)

assert_standard_axioms mk_ordinalFan
assert_standard_axioms piCharacter_ordinalFan
assert_standard_axioms pseudocharacter_ordinalFan

end TopologyByExample.Cardinals.Standard
