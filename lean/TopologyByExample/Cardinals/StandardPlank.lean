/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardFortissimoExamples
public import TopologyByExample.Cardinals.StandardLoopCube
public import TopologyByExample.Cardinals.StandardStoneSplit
public import TopologyByExample.Spaces.DieudonnePlankCardinality
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.OpenNatTychonoffPlank
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Planks with a Fortissimo factor

Tightness and π-character both have upper bound ℵ₁ for the plank on
the real numbers. Its cellularity and pseudocharacter reach the continuum.
We also compute the versions with ℵ₁ points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u v

open Set Cardinal Topology TopologicalSpace OnePoint

namespace TopologyByExample.Cardinals.Standard

/-- Rectangles from a pair of local π-bases give a local π-base of the product. -/
theorem piCharacter_prod_le {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {κ : Cardinal.{u}} (hx : piCharacter X ≤ κ) (hy : piCharacter Y ≤ κ) :
    piCharacter (X × Y) ≤ κ := by
  have hk := (aleph0_le_piCharacter _).trans hx
  rw [piCharacter_le_iff hk]
  rintro ⟨x, y⟩
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff hk).mp hx x
  obtain ⟨C, ⟨hp, hs⟩, hc⟩ := (piCharacter_le_iff hk).mp hy y
  refine ⟨range (fun p : B × C ↦ p.1.val ×ˢ p.2.val), ⟨?_, ?_⟩, mk_range_le.trans ?_⟩
  · rintro _ ⟨⟨⟨b, h⟩, ⟨c, h'⟩⟩, rfl⟩
    exact ⟨(ho b h).1.prod (hp c h').1, (ho b h).2.prod (hp c h').2⟩
  · intro W hw hxy
    obtain ⟨U, V, hu, hv, hx, hy, hs'⟩ := isOpen_prod_iff.mp hw x y hxy
    obtain ⟨b, h, he⟩ := hr U hu hx
    obtain ⟨c, h', he'⟩ := hs V hv hy
    exact ⟨_, mem_range_self (⟨b, h⟩, ⟨c, h'⟩), (prod_mono he he').trans hs'⟩
  · rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hb hc).trans_eq (mul_eq_self hk)

/-- Tightness in the first factor and character in the second bound product tightness. -/
theorem tightness_prod_le {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {κ : Cardinal.{u}} (hx : tightness X ≤ κ) (hy : character Y ≤ κ) :
    tightness (X × Y) ≤ κ := by
  have hk := (aleph0_le_tightness _).trans hx
  rw [tightness_le_iff hk]
  rintro D ⟨x, y⟩ hd
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp hy y
  have select (b : B) : ∃ A ⊆ D, #A ≤ κ ∧ A ⊆ Prod.snd ⁻¹' b.val ∧
      x ∈ closure (Prod.fst '' A) := by
    let E := D ∩ Prod.snd ⁻¹' b.val
    have hx' : x ∈ closure (Prod.fst '' E) := by
      refine mem_closure_iff.mpr fun U hu hx ↦ ?_
      obtain ⟨p, hp, hpD⟩ := mem_closure_iff.mp hd _ (hu.prod (ho _ b.property).1)
        ⟨hx, (ho _ b.property).2⟩
      exact ⟨_, hp.1, p, ⟨hpD, hp.2⟩, rfl⟩
    obtain ⟨T, ht, htk, hxt⟩ := (tightness_le_iff hk).mp hx _ _ hx'
    have hex (t : T) : ∃ p ∈ E, p.1 = t.val := ht t.property
    choose f hf he using hex
    refine ⟨range f, range_subset_iff.mpr (fun t ↦ (hf t).1), mk_range_le.trans htk,
      range_subset_iff.mpr (fun t ↦ (hf t).2), closure_mono ?_ hxt⟩
    exact fun t h ↦ ⟨_, mem_range_self (⟨t, h⟩ : T), he ⟨t, h⟩⟩
  choose A hs hc ht hx' using select
  refine ⟨⋃ b, A b, iUnion_subset hs, (mk_iUnion_le _).trans
    ((mul_le_mul' hb (ciSup_le' hc)).trans_eq (mul_eq_self hk)), mem_closure_iff.mpr ?_⟩
  intro W hw hxy
  obtain ⟨U, V, hu, hv, hx, hy, hs'⟩ := isOpen_prod_iff.mp hw x y hxy
  obtain ⟨v, h, he⟩ := hr V hv hy
  let b : B := ⟨v, h⟩
  obtain ⟨_, hp, p, hpA, rfl⟩ := mem_closure_iff.mp (hx' b) _ hu hx
  exact ⟨p, hs' ⟨hp, he (ht b hpA)⟩, mem_iUnion.mpr ⟨b, hpA⟩⟩

private def fortCongr {X : Type u} {Y : Type v} (e : X ≃ Y) :
    Fortissimo X ≃ₜ Fortissimo Y where
  toEquiv := e.optionCongr
  continuous_toFun := continuous_def.mpr fun _ h ↦ Fortissimo.isOpen_iff.mpr fun hp ↦
    (Fortissimo.isOpen_iff.mp h hp).preimage e.injective
  continuous_invFun := continuous_def.mpr fun _ h ↦ Fortissimo.isOpen_iff.mpr fun hp ↦
    (Fortissimo.isOpen_iff.mp h hp).preimage e.symm.injective

private abbrev SeqOrd := Iio (Ordinal.omega0 + 1 : Ordinal.{0})

private theorem weight_seqOrd : weight SeqOrd = ℵ₀ := by
  have : SecondCountableTopology (OnePoint ℕ) :=
    weight_eq_aleph0_iff.mp ((weight_onePoint _).trans (weight_eq_aleph0_iff.mpr inferInstance))
  exact weight_eq_aleph0_iff.mpr
    TychonoffPlank.natHomeomorphIio.symm.isEmbedding.secondCountableTopology

private def plankHomeo (X : Type) :
    Fortissimo (ULift.{1} X) × SeqOrd ≃ₜ Fortissimo X × SeqOrd :=
  (fortCongr Equiv.ulift).prodCongr (Homeomorph.refl _)

private theorem mk_liftReal : #(ULift.{1} ℝ) = 𝔠 := by
  rw [mk_uLift, mk_real, lift_continuum]

theorem cellularity_dieudonne :
    𝔠 ≤ cellularity (Fortissimo ℝ × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  rw [← cellularity_homeomorph (plankHomeo ℝ)]
  exact (mk_liftReal.ge.trans (fortissimo_cellularity _)).trans
    (cellularity_le_of_continuous_surjective continuous_fst
      (fun x ↦ ⟨(x, TychonoffPlank.natHomeomorphIio ∞), rfl⟩))

theorem pseudocharacter_dieudonne :
    𝔠 ≤ pseudocharacter (Fortissimo ℝ × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  rw [← pseudocharacter_homeomorph (plankHomeo ℝ)]
  exact (mk_liftReal.ge.trans (mk_le_of_injective Fortissimo.some_injective)).trans
    ((fortissimo_pseudocharacter _).trans (pseudocharacter_le_of_injective
      (continuous_id.prodMk (continuous_const (y := TychonoffPlank.natHomeomorphIio ∞)))
      (fun _ _ h ↦ congrArg Prod.fst h)))

theorem tightness_dieudonne :
    tightness (Fortissimo ℝ × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ≤ ℵ₁ := by
  rw [← tightness_homeomorph (plankHomeo ℝ)]
  exact tightness_prod_le (fortissimo_tightness _) ((character_le_weight _).trans
    (weight_seqOrd.trans_le aleph0_lt_aleph_one.le))

theorem piCharacter_dieudonne :
    piCharacter (Fortissimo ℝ × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = ℵ₁ := by
  rw [← piCharacter_homeomorph (plankHomeo ℝ)]
  have hp : piCharacter (Fortissimo (ULift.{1} ℝ)) = ℵ₁ := fortissimo_piCharacter
  exact le_antisymm (piCharacter_prod_le hp.le ((piCharacter_le_character _).trans
    ((character_le_weight _).trans (weight_seqOrd.trans_le aleph0_lt_aleph_one.le))))
    (hp.ge.trans (piCharacter_le_of_isOpenMap isOpenMap_fst continuous_fst
      (fun x ↦ ⟨(x, TychonoffPlank.natHomeomorphIio ∞), rfl⟩)))

theorem weight_dieudonneOne : weight DieudonnePlankCardinality.AlephOnePlank ≤ ℵ₁ := by
  have : Nonempty SeqOrd := ⟨TychonoffPlank.natHomeomorphIio ∞⟩
  have hs : #(ULift.{1} FortissimoCardinalities.AlephOne) ≤ ℵ₁ := by
    rw [mk_uLift, mk_toType, Ordinal.card_omega, lift_aleph, Ordinal.lift_one]
  rw [← weight_homeomorph (plankHomeo FortissimoCardinalities.AlephOne), weight_prod]
  exact max_le (fortissimo_weight aleph0_lt_aleph_one.le hs (CountableCover.alephOne hs))
    (weight_seqOrd.trans_le aleph0_lt_aleph_one.le)

theorem piCharacter_dieudonneOne : ℵ₁ ≤ piCharacter DieudonnePlankCardinality.AlephOnePlank :=
  aleph_one_le_piCharacter_of_isOpenMap isOpenMap_fst continuous_fst
    (fun x ↦ ⟨(x, TychonoffPlank.natHomeomorphIio ∞), rfl⟩) fortissimo_one_piCharacter.ge

theorem weight_deletedDieudonne : weight DeletedDieudonnePlank ≤ ℵ₁ := by
  refine (weight_subtype_le _).trans ?_
  rw [weight_prod, weight_onePoint ℕ]
  exact max_le (fortissimo_weight aleph0_lt_aleph_one.le mk_omegaOne.le
    (CountableCover.alephOne mk_omegaOne.le))
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)

theorem piCharacter_deletedDieudonne : ℵ₁ ≤ piCharacter DeletedDieudonnePlank :=
  fortissimo_piCharacter.ge.trans (piCharacter_le_of_isOpenMap
    (isOpenMap_fst.comp isOpen_compl_singleton.isOpenMap_subtypeVal)
    (continuous_fst.comp continuous_subtypeVal)
    (fun x ↦ ⟨DeletedDieudonnePlank.mkNat x 0, rfl⟩))

theorem mk_openNatTychonoff : #OpenNatTychonoffPlank = ℵ₁ := by
  change #((Option OmegaOne × Option ℕ) ⊕ ℕ) = _
  rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_option, mk_option, mk_omegaOne,
    mk_nat, add_eq_max aleph0_lt_aleph_one.le, max_eq_left (one_le_aleph0.trans
      aleph0_lt_aleph_one.le), add_eq_max le_rfl, max_eq_left one_le_aleph0,
    Cardinal.mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero,
    add_eq_max aleph0_lt_aleph_one.le, max_eq_left aleph0_lt_aleph_one.le]

theorem weight_openNatTychonoff : weight OpenNatTychonoffPlank ≤ ℵ₁ := by
  refine (weight_openNat_le _).trans ?_
  rw [weight_prod, weight_onePoint ℕ]
  exact max_le weight_omegaOnePlusOne
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)

theorem piCharacter_openNatTychonoff : ℵ₁ ≤ piCharacter OpenNatTychonoffPlank :=
  piCharacter_omegaOnePlusOne.trans ((piCharacter_le_of_isOpenMap
    isOpenMap_fst continuous_fst Prod.fst_surjective).trans
    (piCharacter_le_openEmbedding OpenNatExtension.isOpenEmbedding_inl))

assert_standard_axioms tightness_prod_le
assert_standard_axioms piCharacter_dieudonne
assert_standard_axioms pseudocharacter_dieudonne
assert_standard_axioms weight_dieudonneOne
assert_standard_axioms piCharacter_deletedDieudonne
assert_standard_axioms piCharacter_openNatTychonoff

end TopologyByExample.Cardinals.Standard
