/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardTightNovak
public import TopologyByExample.Cardinals.StandardNovakCharacter
public import TopologyByExample.Cardinals.StandardStoneSplit
public import TopologyByExample.Cardinals.StandardStoneCofinite
public import TopologyByExample.Cardinals.StandardSequentialFan
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Doubling points of the two Novák spaces

The two open sheets transfer the local bases and the isolating families.
In the countable modification, the original character is still a lower
bound. Trace a neighbourhood on a countable dense set, take its old
closure, and then its interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open WithOrigins CountableModification NovakSpace

section

variable {X : Type} [TopologicalSpace X]

/-- Character cannot decrease under countable modification of a regular separable space. -/
theorem character_le_modification [RegularSpace X] {D : Set X} (hd : Dense D)
    (hc : D.Countable) : character X ≤ character (CountableModification X) := by
  have hk := aleph0_le_character (CountableModification X)
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff
    (X := CountableModification X) hk).mp le_rfl (of x)
  let V (b : Set (CountableModification X)) := interior (closure (D ∩ of ⁻¹' b))
  refine ⟨V '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨b, hB, rfl⟩
    have hn : x ∉ closure (D \ (of ⁻¹' b)) := by
      intro h
      exact (ho b hB).1 (D \ (of ⁻¹' b)) (hc.mono sdiff_subset)
        (fun _ hm ↦ hm.2) h (ho b hB).2
    refine ⟨isOpen_interior, interior_maximal ?_ isClosed_closure.isOpen_compl hn⟩
    intro y hy
    have ht : D ⊆ (D ∩ of ⁻¹' b) ∪ (D \ (of ⁻¹' b)) := by
      intro z hz
      exact (em (of z ∈ b)).imp (fun h ↦ ⟨hz, h⟩) (fun h ↦ ⟨hz, h⟩)
    have h := closure_mono ht (hd y)
    rw [closure_union] at h
    exact h.resolve_right hy
  intro U hU hx
  obtain ⟨W, hw, hW, hs⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  have hix : x ∈ interior W := mem_interior_iff_mem_nhds.mpr hw
  obtain ⟨b, hB, hbs⟩ := hr (of.symm ⁻¹' interior W)
    (isOpen_interior.preimage continuous_symm) hix
  refine ⟨V b, mem_image_of_mem _ hB, interior_subset.trans ((closure_minimal ?_ hW).trans hs)⟩
  exact fun y hy ↦ interior_subset (hbs hy.2)

omit [TopologicalSpace X] in
private theorem mk_double {p : X} {k : Cardinal} (hk : ℵ₀ ≤ k) (hx : #X = k) :
    #(WithOrigins X p Bool) = k := by
  refine le_antisymm ?_ (hx.ge.trans (mk_le_of_injective (chart_injective false)))
  have h : Function.Surjective (fun q : X × Bool ↦ (mk q.1 q.2 : WithOrigins X p Bool)) := by
    intro x
    obtain ⟨y, i, rfl⟩ := exists_mk x
    exact ⟨(y, i), rfl⟩
  refine (mk_le_of_surjective h).trans ?_
  rw [mk_prod, lift_id, lift_id, hx]
  exact (mul_le_mul' le_rfl (mk_le_aleph0.trans hk)).trans_eq (mul_eq_self hk)

theorem lindelofDegree_le_double {p : X} :
    lindelofDegree X ≤ lindelofDegree (WithOrigins X p Bool) :=
  lindelofDegree_le_of_continuous_surjective continuous_proj fun x ↦ ⟨mk x false, rfl⟩

variable [T1Space X] {p : X}

theorem double_character : character (WithOrigins X p Bool) = character X := by
  refine le_antisymm ?_ (character_le_inducing (isOpenEmbedding_chart false).isInducing)
  have hk := aleph0_le_character X
  rw [character_le_iff hk]
  intro x
  obtain ⟨y, i, rfl⟩ := exists_mk x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := X) hk).mp le_rfl y
  refine ⟨Set.image (chart i) '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨b, h, rfl⟩
    exact ⟨isOpenMap_chart i _ (ho _ h).1, mem_image_of_mem _ (ho _ h).2⟩
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage (continuous_chart i)) hx
  exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩

theorem double_pseudocharacter :
    pseudocharacter (WithOrigins X p Bool) = pseudocharacter X := by
  refine le_antisymm ?_ (pseudocharacter_le_of_injective
    (continuous_chart false) (chart_injective false))
  have hk := aleph0_le_pseudocharacter X
  rw [pseudocharacter_le_iff hk]
  intro x
  obtain ⟨y, i, rfl⟩ := exists_mk x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := X) hk).mp le_rfl y
  let f : X → WithOrigins X p Bool := chart i
  refine ⟨insert (range f) (Set.image f '' B), ?_, ?_, mk_insert_le.trans
    ((add_le_add (mk_image_le.trans hb) (one_lt_aleph0.le.trans hk)).trans_eq (add_eq_self hk))⟩
  · rintro _ (rfl | ⟨b, h, rfl⟩)
    · exact (isOpenEmbedding_chart _).isOpen_range
    · exact isOpenMap_chart _ _ (ho _ h)
  rw [sInter_insert]
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_range_self y, mem_sInter.mpr ?_⟩)
  · rintro _ ⟨⟨z, rfl⟩, hz⟩
    apply congrArg f
    rw [← mem_singleton_iff, ← he]
    refine mem_sInter.mpr fun b h ↦ ?_
    obtain ⟨w, hw, heq⟩ := mem_sInter.mp hz _ (mem_image_of_mem _ h)
    exact chart_injective i heq ▸ hw
  · rintro _ ⟨b, h, rfl⟩
    exact mem_image_of_mem f (mem_sInter.mp (he.symm ▸ mem_singleton y) _ h)

theorem double_piWeight_le {k : Cardinal} (hw : piWeight X ≤ k) :
    piWeight (WithOrigins X p Bool) ≤ k := by
  have hk := (aleph0_le_piWeight X).trans hw
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piWeight_le_iff hk).mp hw
  let V := fun q : Bool × B ↦ (chart q.1 '' q.2.val : Set (WithOrigins X p Bool))
  refine (piWeight_le_iff hk).mpr ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans ?_⟩
  · rintro _ ⟨q, rfl⟩
    exact ⟨isOpenMap_chart q.1 _ (ho _ q.2.property).1, (ho _ q.2.property).2.image _⟩
  · intro U hu hn
    obtain ⟨x, hx⟩ := hn
    obtain ⟨y, i, rfl⟩ := exists_mk x
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage (continuous_chart i)) ⟨y, hx⟩
    exact ⟨_, mem_range_self (i, (⟨b, hB⟩ : B)), image_subset_iff.mpr hs⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans hk) hb).trans_eq (mul_eq_self hk)

end

theorem novak_weight : weight Carrier ≤ 𝔠 :=
  (weight_subtype_le _).trans (by
    simpa only [mk_nat, two_power_aleph0] using weight_ultrafilter_le ℕ)

private theorem hp : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) := aleph0_le_continuum.trans (cantor _).le

theorem doubleNovak_size : #DoubleNovak.Space = 2 ^ 𝔠 := mk_double hp cardinal_carrier

theorem doubleNovak_spread : 𝔠 ≤ spread DoubleNovak.Space :=
  novak_spread.trans (spread_le_of_isEmbedding (isOpenEmbedding_chart false).isEmbedding)

theorem doubleNovak_tightness : 𝔠 ≤ tightness DoubleNovak.Space :=
  novak_tightness.trans (tightness_le_of_isEmbedding (isOpenEmbedding_chart false).isEmbedding)

theorem doubleNovak_lindelofDegree : 𝔠 ≤ lindelofDegree DoubleNovak.Space :=
  novak_lindelofDegree.trans lindelofDegree_le_double

theorem doubleNovak_pseudocharacter : 𝔠 ≤ pseudocharacter DoubleNovak.Space :=
  novak_pseudocharacter.trans_eq double_pseudocharacter.symm

theorem doubleNovak_weight : weight DoubleNovak.Space ≤ 𝔠 := by
  obtain ⟨B, hb, hc⟩ := (weight_le_iff aleph0_le_continuum).mp novak_weight
  let V := fun q : Bool × B ↦ (chart q.1 '' q.2.val : Set DoubleNovak.Space)
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨q, rfl⟩
    exact isOpenMap_chart q.1 _ (hb.isOpen q.2.property)
  · intro x U hx ho
    obtain ⟨y, i, rfl⟩ := exists_mk x
    obtain ⟨b, hB, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show y ∈ chart i ⁻¹' U from hx) (ho.preimage (continuous_chart i))
    exact ⟨_, mem_range_self (i, (⟨b, hB⟩ : B)), mem_image_of_mem _ hy, image_subset_iff.mpr hs⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) hc).trans_eq
    (mul_eq_self aleph0_le_continuum)

theorem doubleNovak_piWeight : piWeight DoubleNovak.Space ≤ ℵ₀ :=
  double_piWeight_le novak_piWeight

theorem tightNovak_size : #TightNovak.Space = 2 ^ 𝔠 := cardinal_carrier

theorem tightNovak_character : 𝔠 ≤ character TightNovak.Space :=
  novak_tightness.trans ((tightness_le_character _).trans
    (character_le_modification novakNat_dense (countable_range _)))

theorem tightNovak_pseudocharacter : pseudocharacter TightNovak.Space ≤ 𝔠 :=
  (pseudocharacter_le_of_injective continuous_symm of.symm.injective).trans
    ((pseudocharacter_le_character _).trans ((character_le_weight _).trans novak_weight))

theorem tightNovak_piWeight : piWeight TightNovak.Space ≤ ℵ₀ := by
  apply piWeight_le_of_sequence (of ∘ novakNat)
  · intro n
    have he : of.symm ⁻¹' {novakNat n} = ({of (novakNat n)} : Set TightNovak.Space) := by
      ext x
      exact of.symm_apply_eq
    rw [Function.comp_apply, ← he]
    exact (novakNat_open n).preimage continuous_symm
  intro U ho hn
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, rfl⟩ := of.surjective x
  have h := (mem_closure_countable (countable_range novakNat)).mpr (novakNat_dense y)
  obtain ⟨_, hu, _, ⟨n, rfl⟩, rfl⟩ := mem_closure_iff.mp h U ho hx
  exact ⟨n, hu⟩

theorem doubleTightNovak_size : #DoubleTightNovak.Space = 2 ^ 𝔠 := mk_double hp tightNovak_size

theorem doubleTightNovak_character : 𝔠 ≤ character DoubleTightNovak.Space :=
  tightNovak_character.trans_eq double_character.symm

theorem doubleTightNovak_pseudocharacter : pseudocharacter DoubleTightNovak.Space ≤ 𝔠 :=
  double_pseudocharacter.le.trans tightNovak_pseudocharacter

theorem doubleTightNovak_piWeight : piWeight DoubleTightNovak.Space ≤ ℵ₀ :=
  double_piWeight_le tightNovak_piWeight

theorem doubleTightNovak_spread : (2 : Cardinal) ^ 𝔠 ≤ spread DoubleTightNovak.Space :=
  tightNovak_spread.trans (spread_le_of_isEmbedding (isOpenEmbedding_chart false).isEmbedding)

theorem doubleTightNovak_lindelofDegree :
    (2 : Cardinal) ^ 𝔠 ≤ lindelofDegree DoubleTightNovak.Space :=
  tightNovak_lindelofDegree.trans lindelofDegree_le_double

assert_standard_axioms doubleNovak_weight
assert_standard_axioms doubleTightNovak_pseudocharacter
assert_standard_axioms doubleTightNovak_character
assert_standard_axioms doubleTightNovak_piWeight

end TopologyByExample.Cardinals.Standard
