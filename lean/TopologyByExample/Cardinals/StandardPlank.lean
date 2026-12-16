/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCofinality
public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Cardinals.StandardLoopCube
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardStoneSplit
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.DieudonnePlankCardinality
public import TopologyByExample.Spaces.OpenNatTychonoffPlank
public import TopologyByExample.Spaces.SparseTwin033
public import TopologyByExample.Theorems.SparseTwin046

/-!
# `TopologyByExample.Cardinals.StandardPlank`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardFortissimo
section _Consolidated_001

/-!
# Fortissimo spaces

At the added point a local basis must omit each countable subset
of the isolated points. A local π-base has a different requirement.
Singletons from any ℵ₁ isolated points suffice, but a countable family
can always be defeated by removing one isolated point from each open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Fortissimo TopologicalSpace

variable {X : Type u}

theorem fortissimo_cellularity (X : Type u) :
    #X ≤ cellularity (Fortissimo X) :=
  mk_le_cellularity_of_isolated some_injective isOpen_singleton_some

theorem fortissimo_complement {U : Set (Fortissimo X)} (ho : IsOpen U) (h : point ∈ U) :
    Uᶜ.Countable := by
  have hc := (Fortissimo.isOpen_iff.mp ho h).image Fortissimo.some
  rw [← preimage_compl, image_some_preimage_some (by simpa using h)] at hc
  exact hc

theorem fortissimo_pseudocharacter (X : Type u) :
    #(Fortissimo X) ≤ pseudocharacter (Fortissimo X) :=
  mk_le_pseudocharacter point fun _ ↦ fortissimo_complement

theorem fortissimo_tightness (X : Type u) : tightness (Fortissimo X) ≤ ℵ₁ := by
  apply tightness_le_aleph_one
  intro x hn
  cases x with
  | point => exact fun _ ↦ fortissimo_complement
  | coe x => exact (hn (isOpen_singleton_some x)).elim

theorem fortissimo_piCharacter [Uncountable X] : piCharacter (Fortissimo X) = ℵ₁ := by
  apply le_antisymm
  · apply piCharacter_le_of_closure aleph0_lt_aleph_one.le
    intro x hn
    cases x with
    | coe x => exact (hn (isOpen_singleton_some x)).elim
    | point =>
      obtain ⟨D, hd⟩ := le_mk_iff_exists_set.mp
        (aleph_one_le_iff.mpr (aleph0_lt_mk (α := X)))
      refine ⟨Fortissimo.some '' D, mk_image_le.trans_eq hd, ?_, point_mem_closure ?_⟩
      · rintro _ ⟨x, _, rfl⟩
        exact isOpen_singleton_some x
      exact fun hc ↦ (aleph_one_le_iff.mp hd.ge).not_ge (le_aleph0_iff_set_countable.mpr hc)
  apply aleph_one_le_iff.mpr
  by_contra! h
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp h point
  have he (b : B) : ∃ x : X, (x : Fortissimo X) ∈ b.val := by
    obtain ⟨y, hy⟩ := (ho _ b.property).2
    cases y with
    | coe x => exact ⟨x, hy⟩
    | point =>
      have hc := Fortissimo.isOpen_iff.mp (ho _ b.property).1 hy
      by_contra! hn
      exact _root_.not_countable (α := X)
        (countable_univ_iff.mp (hc.mono fun x _ ↦ hn x))
  choose f hf using he
  have : Countable B := mk_le_aleph0_iff.mp hb
  have hc := (countable_range f).image Fortissimo.some
  have hop := (isClosed_of_countable (hc.preimage some_injective)).isOpen_compl
  obtain ⟨b, hB, hsub⟩ := hr _ hop (by simp)
  exact hsub (hf ⟨b, hB⟩) (mem_image_of_mem _ (mem_range_self _))

/-- A cofinal family of countable sets gives the weight upper bound. -/
theorem fortissimo_weight {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hx : #X ≤ κ)
    (h : CountableCover X κ) : weight (Fortissimo X) ≤ κ := by
  obtain ⟨B, hb, hc, hr⟩ := h
  let f (b : Set X) := (Fortissimo.some '' b)ᶜ
  let g (x : X) := ({(x : Fortissimo X)} : Set (Fortissimo X))
  refine (weight_le_iff hk).mpr ⟨f '' B ∪ range g,
    isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨b, hB, rfl⟩ | ⟨x, rfl⟩)
    · exact (isClosed_of_countable
        (((hc _ hB).image Fortissimo.some).preimage some_injective)).isOpen_compl
    exact isOpen_singleton_some x
  · intro y U hy ho
    cases y with
    | coe x => exact ⟨_, Or.inr (mem_range_self x), rfl, singleton_subset_iff.mpr hy⟩
    | point =>
      obtain ⟨b, hB, hsub⟩ := hr _ (Fortissimo.isOpen_iff.mp ho hy)
      refine ⟨_, Or.inl (mem_image_of_mem _ hB), ?_, fun z hz ↦ ?_⟩
      · simp [f]
      cases z with
      | point => exact hy
      | coe x => exact by_contra fun hn ↦ hz (mem_image_of_mem _ (hsub hn))
  exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hb)
    (mk_range_le.trans hx)).trans_eq (add_eq_self hk))

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardFortissimoExamples
section _Consolidated_002

/-!
# Four sizes of Fortissimo space

For ℵ₁ and ℵ₂ use cofinal families on initial segments. For the
continuum and its power set all countable sequences already fit
inside a family of the required cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open FortissimoCardinalities

theorem fortissimo_one_weight : weight (Fortissimo AlephOne) ≤ ℵ₁ := by
  have h : #AlephOne ≤ ℵ₁ := by rw [mk_toType, Ordinal.card_omega]
  exact fortissimo_weight aleph0_lt_aleph_one.le h (CountableCover.alephOne h)

theorem fortissimo_one_piCharacter : piCharacter (Fortissimo AlephOne) = ℵ₁ := by
  let : Uncountable AlephOne := alephOne_uncountable
  exact fortissimo_piCharacter

private theorem mk_two : #AlephTwo = aleph 2 := by rw [mk_toType, Ordinal.card_omega]

theorem fortissimo_two_weight : weight (Fortissimo AlephTwo) ≤ aleph 2 :=
  fortissimo_weight (aleph0_le_aleph _) mk_two.le (CountableCover.alephTwo mk_two.le)

theorem fortissimo_two_cellularity : aleph 2 ≤ cellularity (Fortissimo AlephTwo) :=
  mk_two.ge.trans (fortissimo_cellularity AlephTwo)

theorem fortissimo_two_pseudocharacter :
    #(Fortissimo AlephTwo) ≤ pseudocharacter (Fortissimo AlephTwo) :=
  fortissimo_pseudocharacter AlephTwo

theorem fortissimo_two_tightness : tightness (Fortissimo AlephTwo) ≤ ℵ₁ :=
  fortissimo_tightness _

theorem fortissimo_two_piCharacter : piCharacter (Fortissimo AlephTwo) = ℵ₁ := by
  let : Uncountable AlephTwo := alephTwo_uncountable
  exact fortissimo_piCharacter

theorem fortissimo_real_cellularity : (𝔠 : Cardinal.{0}) ≤ cellularity (Fortissimo ℝ) :=
  mk_real.ge.trans (fortissimo_cellularity ℝ)

theorem fortissimo_real_pseudocharacter : #(Fortissimo ℝ) ≤ pseudocharacter (Fortissimo ℝ) :=
  fortissimo_pseudocharacter ℝ

theorem fortissimo_real_tightness : tightness (Fortissimo ℝ) ≤ ℵ₁ :=
  fortissimo_tightness _

theorem fortissimo_real_piCharacter : piCharacter (Fortissimo ℝ) = ℵ₁ :=
  fortissimo_piCharacter

private theorem mk_power : #(Set ℝ) = 2 ^ 𝔠 := by rw [mk_set, mk_real]

theorem fortissimo_power_weight : weight (Fortissimo (Set ℝ)) ≤ 2 ^ 𝔠 := by
  apply fortissimo_weight (aleph0_le_continuum.trans (cantor 𝔠).le) mk_power.le
  apply CountableCover.of_power
  rw [mk_power, ← power_mul, mul_aleph0_eq aleph0_le_continuum]

theorem fortissimo_power_cellularity : 2 ^ 𝔠 ≤ cellularity (Fortissimo (Set ℝ)) :=
  mk_power.ge.trans (fortissimo_cellularity _)

theorem fortissimo_power_pseudocharacter :
    #(Fortissimo (Set ℝ)) ≤ pseudocharacter (Fortissimo (Set ℝ)) :=
  fortissimo_pseudocharacter _

theorem fortissimo_power_tightness : tightness (Fortissimo (Set ℝ)) ≤ ℵ₁ :=
  fortissimo_tightness _

theorem fortissimo_power_piCharacter : piCharacter (Fortissimo (Set ℝ)) = ℵ₁ := by
  let : Uncountable (Set ℝ) := FortissimoTwoToC.uncountable
  exact fortissimo_piCharacter

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardPlank
section _Consolidated_003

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

end
end _Consolidated_003
