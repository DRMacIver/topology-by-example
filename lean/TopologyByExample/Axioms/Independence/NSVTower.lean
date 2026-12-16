/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.Club
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Forcing.Examples.OCAModel
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN

/-!
# NSV ccc towers: faithfulness, independence, and Model 6 joint consistency

The forcing library expresses the Nyikos–Soukup–Veličković tower principle (`NSV`) by the closed
first-order sentence `existsNSVTowerSentence` (`ExistsNSVTowerIn M`), and proves its full
syntactic independence of ZFC using Model 6 (`exists_ctm_model6_nsv_ma_aleph1`, where `MA(ℵ₁)` and
`NSV` hold together) and Model 8 (`exists_ctm_model8_oca_aleph1_ma_aleph1`, where `OCA(ℵ₁)` and
`MA(ℵ₁)` hold and `NSV` fails). Elsewhere `NSV` is the Lean proposition
`TopologyByExample.OrdinalCombinatorics.ExistsNSVTower`.

This file proves that the two agree in the ambient universe `Set.univ : Set ZFSet.{0}`
(`existsNSVTowerIn_univ_iff`), yielding:

* `existsNSVTowerIndependentOfZFC`: `IndependentOfZFC OrdinalCombinatorics.ExistsNSVTower`;
* `model6MAAndNSVConsistentWithZFC`: `ConsistentWithZFC (MartinsAxiomKappa (Cardinal.aleph 1) ∧
  OrdinalCombinatorics.ExistsNSVTower)` witnessed by Model 6.

What these bundles certify is the consistency or independence of the set-theoretic sentences; they
do not certify the independence of any statement merely proved in Lean from those propositions
(see `TopologyByExample.Forcing.Bridge.Basic`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal TopologyByExample

namespace TopologyByExample.Forcing

open SetTheory

/-! ### Bridging `TopologyByExample.OmegaOne` and `aleph1In Set.univ` -/

/-- Order isomorphism between `TopologyByExample.OmegaOne = (ω₁).ToType` and the elements of
`aleph1In Set.univ`. -/
def spaceOmegaOneIso :
    TopologyByExample.OmegaOne ≃o {x : ZFSet.{0} // x ∈ aleph1In (Set.univ : Set ZFSet.{0})} :=
  aleph1InUnivOrderIso

theorem spaceOmegaOneIso_mem_iff {a b : TopologyByExample.OmegaOne} :
    (spaceOmegaOneIso a : ZFSet.{0}) ∈ (spaceOmegaOneIso b : ZFSet.{0}) ↔ a < b :=
  aleph1InUnivOrderIso_mem_iff

theorem exists_spaceOmegaOneIso_eq {α : ZFSet.{0}}
    (hα : α ∈ aleph1In (Set.univ : Set ZFSet.{0})) :
    ∃ a : TopologyByExample.OmegaOne, (spaceOmegaOneIso a : ZFSet.{0}) = α :=
  ⟨spaceOmegaOneIso.symm ⟨α, hα⟩, by simp⟩

/-- Order isomorphism identifying `TopologyByExample.OmegaOne` with `OrdinalCombinatorics.OmegaOne`,
both of which are order isomorphic to `aleph1In Set.univ`. -/
def spaceOmegaOneEquivComb :
    TopologyByExample.OmegaOne ≃o OrdinalCombinatorics.OmegaOne :=
  spaceOmegaOneIso.trans (toZFSetOrderIsoOfEq aleph1In_univ_eq_omegaOneOrd).symm

theorem toZFSetOrderIso_spaceOmegaOneEquivComb (a : TopologyByExample.OmegaOne) :
    (toZFSetOrderIso omegaOneOrd (spaceOmegaOneEquivComb a) : ZFSet.{0}) =
      (spaceOmegaOneIso a : ZFSet.{0}) := by
  have h := (toZFSetOrderIsoOfEq aleph1In_univ_eq_omegaOneOrd).apply_symm_apply (spaceOmegaOneIso a)
  simpa only [spaceOmegaOneEquivComb, OrderIso.trans_apply, coe_toZFSetOrderIsoOfEq] using
    congrArg Subtype.val h

/-- Transfer a club subset of `TopologyByExample.OmegaOne` to `ZFSet.{0}`. -/
def codeSpaceClub (C : Set TopologyByExample.OmegaOne) : ZFSet.{0} :=
  (setEquivSubset omegaOneOrd (spaceOmegaOneEquivComb '' C) : ZFSet.{0})

theorem codeSpaceClub_subset_aleph1In (C : Set TopologyByExample.OmegaOne) :
    codeSpaceClub C ⊆ aleph1In (Set.univ : Set ZFSet.{0}) := by
  rw [aleph1In_univ_eq_omegaOneOrd]
  exact (setEquivSubset omegaOneOrd (spaceOmegaOneEquivComb '' C)).property

@[simp]
theorem spaceOmegaOneIso_mem_codeSpaceClub_iff {C : Set TopologyByExample.OmegaOne}
    {a : TopologyByExample.OmegaOne} :
    (spaceOmegaOneIso a : ZFSet.{0}) ∈ codeSpaceClub C ↔ a ∈ C := by
  rw [← toZFSetOrderIso_spaceOmegaOneEquivComb, codeSpaceClub,
    toZFSetOrderIso_mem_setEquivSubset_iff]
  exact ⟨fun ⟨b, hb, hba⟩ => spaceOmegaOneEquivComb.injective hba ▸ hb,
    fun ha => ⟨a, ha, rfl⟩⟩

theorem isClubIn_univ_codeSpaceClub_iff {C : Set TopologyByExample.OmegaOne} :
    IsClubIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C) ↔ IsClub C := by
  rw [codeSpaceClub, isClubIn_univ_iff]
  constructor
  · intro ⟨hdir, hcof⟩
    refine ⟨fun S hSC hSne hSdir a ha => ?_, fun a => ?_⟩
    · have hmem : spaceOmegaOneEquivComb a ∈ spaceOmegaOneEquivComb '' C := by
        refine hdir (Set.image_mono hSC) (hSne.image _)
          (hSdir.mono_comp spaceOmegaOneEquivComb.monotone) ⟨?_, ?_⟩
        · rintro _ ⟨x, hx, rfl⟩
          exact spaceOmegaOneEquivComb.monotone (ha.1 hx)
        · intro y hy
          have hle : a ≤ spaceOmegaOneEquivComb.symm y := ha.2 fun x hx =>
            spaceOmegaOneEquivComb.le_symm_apply.mpr (hy ⟨x, hx, rfl⟩)
          exact spaceOmegaOneEquivComb.le_symm_apply.mp hle
      obtain ⟨c, hcC, hcEq⟩ := hmem
      exact (spaceOmegaOneEquivComb.injective hcEq) ▸ hcC
    · obtain ⟨b, ⟨c, hcC, rfl⟩, hab⟩ := hcof (spaceOmegaOneEquivComb a)
      exact ⟨c, hcC, spaceOmegaOneEquivComb.le_iff_le.mp hab⟩
  · intro ⟨hdir, hcof⟩
    refine ⟨fun S hSC hSne hSdir b hb => ?_, fun b => ?_⟩
    · let S' : Set TopologyByExample.OmegaOne := spaceOmegaOneEquivComb.symm '' S
      have hS'C : S' ⊆ C := by
        rintro _ ⟨y, hyS, rfl⟩
        obtain ⟨c, hcC, rfl⟩ := hSC hyS
        simpa using hcC
      have hmem : spaceOmegaOneEquivComb.symm b ∈ C := by
        refine hdir hS'C (hSne.image _)
          (hSdir.mono_comp spaceOmegaOneEquivComb.symm.monotone) ⟨?_, ?_⟩
        · rintro _ ⟨y, hy, rfl⟩
          exact spaceOmegaOneEquivComb.symm.monotone (hb.1 hy)
        · intro x hx
          have hle : b ≤ spaceOmegaOneEquivComb x := hb.2 fun y hy =>
            spaceOmegaOneEquivComb.symm_apply_le.mp (hx ⟨y, hy, rfl⟩)
          exact spaceOmegaOneEquivComb.symm_apply_le.mpr hle
      exact ⟨spaceOmegaOneEquivComb.symm b, hmem, spaceOmegaOneEquivComb.apply_symm_apply b⟩
    · obtain ⟨c, hcC, hbc⟩ := hcof (spaceOmegaOneEquivComb.symm b)
      exact ⟨spaceOmegaOneEquivComb c, ⟨c, hcC, rfl⟩,
        by simpa using spaceOmegaOneEquivComb.monotone hbc⟩

/-! ### Coding increasing `ω₁`-towers and NSV posets in `Set.univ` -/

/-- Code a Lean function `A : TopologyByExample.OmegaOne → Set ℕ` as a `ZFSet` function
`aleph1In Set.univ → 𝒫(ω)`. -/
def codeOmegaOneTower (A : TopologyByExample.OmegaOne → Set ℕ) : ZFSet.{0} :=
  funGraph (aleph1In (Set.univ : Set ZFSet.{0})) fun x =>
    codeSetNat (A (spaceOmegaOneIso.symm x))

theorem isFunc_codeOmegaOneTower (A : TopologyByExample.OmegaOne → Set ℕ) :
    ZFSet.IsFunc (aleph1In (Set.univ : Set ZFSet.{0}))
      (TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega)
      (codeOmegaOneTower A) :=
  isFunc_funGraph fun _ => codeSetNat_mem_powerset_omega _

@[simp]
theorem apply_codeOmegaOneTower (A : TopologyByExample.OmegaOne → Set ℕ)
    (a : TopologyByExample.OmegaOne) :
    apply (codeOmegaOneTower A) (spaceOmegaOneIso a : ZFSet.{0}) = codeSetNat (A a) := by
  rw [codeOmegaOneTower, apply_funGraph _ (spaceOmegaOneIso a).property,
    OrderIso.symm_apply_apply]

theorem isIncOmega1TowerIn_codeOmegaOneTower_iff
    {A : TopologyByExample.OmegaOne → Set ℕ} :
    IsIncOmega1TowerIn (Set.univ : Set ZFSet.{0}) (codeOmegaOneTower A) ↔
      OrdinalCombinatorics.IsIncreasingOmega1Tower A := by
  rw [IsIncOmega1TowerIn, OrdinalCombinatorics.IsIncreasingOmega1Tower,
    and_iff_right (isFunc_codeOmegaOneTower A)]
  refine and_congr ?_ ?_
  · constructor
    · intro h a
      have := h _ (spaceOmegaOneIso a).property
      rwa [apply_codeOmegaOneTower, isInfiniteSubOmega_codeSetNat_iff] at this
    · intro h α hα
      obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hα
      rw [apply_codeOmegaOneTower, isInfiniteSubOmega_codeSetNat_iff]
      exact h a
  · constructor
    · intro h a b hab
      obtain ⟨h1, h2⟩ := h _ (spaceOmegaOneIso a).property _ (spaceOmegaOneIso b).property
        (spaceOmegaOneIso_mem_iff.mpr hab)
      rw [apply_codeOmegaOneTower, apply_codeOmegaOneTower, almostSubset_codeSetNat_iff] at h1 h2
      exact ⟨h1, h2⟩
    · intro h α hα β hβ hαβ
      obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hα
      obtain ⟨b, rfl⟩ := exists_spaceOmegaOneIso_eq hβ
      obtain ⟨h1, h2⟩ := h a b (spaceOmegaOneIso_mem_iff.mp hαβ)
      rw [apply_codeOmegaOneTower, apply_codeOmegaOneTower, almostSubset_codeSetNat_iff,
        almostSubset_codeSetNat_iff]
      exact ⟨h1, h2⟩

/-- Code an element of `OrdinalCombinatorics.nsvTriples C` as a `ZFSet` triple `((ξ, α), k)`. -/
def codeNsvTriple {C : Set TopologyByExample.OmegaOne}
    (t : OrdinalCombinatorics.nsvTriples C) : ZFSet.{0} :=
  ZFSet.pair
    (ZFSet.pair (spaceOmegaOneIso t.val.1 : ZFSet.{0})
      (spaceOmegaOneIso t.val.2.1 : ZFSet.{0}))
    (zfNat.{0} t.val.2.2)

theorem codeNsvTriple_injective {C : Set TopologyByExample.OmegaOne} :
    Function.Injective (codeNsvTriple (C := C)) := by
  intro t₁ t₂ h
  obtain ⟨h12, hk⟩ := ZFSet.pair_inj.mp h
  obtain ⟨hξ, hα⟩ := ZFSet.pair_inj.mp h12
  refine Subtype.ext (Prod.ext ?_ (Prod.ext ?_ ?_))
  · exact spaceOmegaOneIso.injective (Subtype.ext hξ)
  · exact spaceOmegaOneIso.injective (Subtype.ext hα)
  · exact zfNat_injective hk

theorem codeNsvTriple_mem {C : Set TopologyByExample.OmegaOne}
    (t : OrdinalCombinatorics.nsvTriples C) :
    codeNsvTriple t ∈ nsvTriplesIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C) := by
  refine mem_nsvTriplesIn.mpr ⟨_, (spaceOmegaOneIso t.val.1).property,
    _, (spaceOmegaOneIso t.val.2.1).property, zfNat.{0} t.val.2.2, zfNat_mem_omega _,
    rfl, spaceOmegaOneIso_mem_iff.mpr t.property.1, fun β hβ ⟨h1, h2⟩ => ?_⟩
  have hβA : β ∈ aleph1In (Set.univ : Set ZFSet.{0}) := codeSpaceClub_subset_aleph1In C hβ
  obtain ⟨b, rfl⟩ := exists_spaceOmegaOneIso_eq hβA
  have hbC : b ∈ C := spaceOmegaOneIso_mem_codeSpaceClub_iff.mp hβ
  have hlt : t.val.1 < b := spaceOmegaOneIso_mem_iff.mp h1
  have hle : b ≤ t.val.2.1 := by
    rcases h2 with hlt2 | heq2
    · exact (spaceOmegaOneIso_mem_iff.mp hlt2).le
    · exact (spaceOmegaOneIso.injective (Subtype.ext heq2)).le
  exact t.property.2 b hbC ⟨hlt, hle⟩

theorem exists_codeNsvTriple_eq {C : Set TopologyByExample.OmegaOne} {x : ZFSet.{0}}
    (hx : x ∈ nsvTriplesIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C)) :
    ∃ t : OrdinalCombinatorics.nsvTriples C, codeNsvTriple t = x := by
  obtain ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, hDisj⟩ := mem_nsvTriplesIn.mp hx
  obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hξ
  obtain ⟨b, rfl⟩ := exists_spaceOmegaOneIso_eq hα
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨⟨(a, b, n), spaceOmegaOneIso_mem_iff.mp hξα, fun c hc ⟨hac, hcb⟩ => ?_⟩, rfl⟩
  refine hDisj _ (spaceOmegaOneIso_mem_codeSpaceClub_iff.mpr hc)
    ⟨spaceOmegaOneIso_mem_iff.mpr hac, ?_⟩
  rcases lt_or_eq_of_le hcb with hlt | rfl
  · exact Or.inl (spaceOmegaOneIso_mem_iff.mpr hlt)
  · exact Or.inr rfl

/-- Code a finite set of Lean NSV triples as a `ZFSet`. -/
def codeNsvFinset {C : Set TopologyByExample.OmegaOne}
    (F : Finset (OrdinalCombinatorics.nsvTriples C)) : ZFSet.{0} :=
  ZFSet.range fun t : F => codeNsvTriple t.val

theorem mem_codeNsvFinset_iff {C : Set TopologyByExample.OmegaOne}
    {F : Finset (OrdinalCombinatorics.nsvTriples C)} {x : ZFSet.{0}} :
    x ∈ codeNsvFinset F ↔ ∃ t ∈ F, codeNsvTriple t = x := by
  rw [codeNsvFinset, ZFSet.mem_range]
  exact ⟨fun ⟨⟨t, ht⟩, h⟩ => ⟨t, ht, h⟩, fun ⟨t, ht, h⟩ => ⟨⟨t, ht⟩, h⟩⟩

theorem codeNsvFinset_mem_nsvFinSubsetsIn {C : Set TopologyByExample.OmegaOne}
    (F : Finset (OrdinalCombinatorics.nsvTriples C)) :
    codeNsvFinset F ∈
      nsvFinSubsetsIn (Set.univ : Set ZFSet.{0})
        (nsvTriplesIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C)) := by
  refine (mem_nsvFinSubsetsIn (Set.mem_univ _)).mpr ⟨Set.mem_univ _, fun x hx => ?_, ?_⟩
  · obtain ⟨t, -, rfl⟩ := mem_codeNsvFinset_iff.mp hx
    exact codeNsvTriple_mem t
  · rw [isFiniteIn_univ_iff]
    have hcoe : (codeNsvFinset F : Set ZFSet.{0}) =
        codeNsvTriple '' (F : Set (OrdinalCombinatorics.nsvTriples C)) := by
      ext x
      simp only [SetLike.mem_coe, mem_codeNsvFinset_iff, Set.mem_image]
    rw [hcoe]
    exact F.finite_toSet.image codeNsvTriple

theorem codeNsvFinset_subset_iff {C : Set TopologyByExample.OmegaOne}
    {F G : Finset (OrdinalCombinatorics.nsvTriples C)} :
    codeNsvFinset F ⊆ codeNsvFinset G ↔ F ⊆ G := by
  constructor
  · intro h t ht
    obtain ⟨t', ht', heq⟩ := mem_codeNsvFinset_iff.mp (h (mem_codeNsvFinset_iff.mpr ⟨t, ht, rfl⟩))
    exact codeNsvTriple_injective heq ▸ ht'
  · intro h x hx
    obtain ⟨t, ht, rfl⟩ := mem_codeNsvFinset_iff.mp hx
    exact mem_codeNsvFinset_iff.mpr ⟨t, h ht, rfl⟩

theorem codeNsvBasicSet_eq (A : TopologyByExample.OmegaOne → Set ℕ)
    (a b : TopologyByExample.OmegaOne) (k : ℕ) :
    nsvBasicSet (codeOmegaOneTower A) (spaceOmegaOneIso a : ZFSet.{0})
        (spaceOmegaOneIso b : ZFSet.{0}) (zfNat.{0} k) =
      codeSetNat (OrdinalCombinatorics.nsvBasicSet A a b k) := by
  ext x
  rw [nsvBasicSet_mem_iff, apply_codeOmegaOneTower, apply_codeOmegaOneTower]
  constructor
  · rintro ⟨hb, ha, hk⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hb)
    rw [zfNat_mem_codeSetNat_iff] at hb ha ⊢
    refine ⟨⟨hb, ha⟩, ?_⟩
    rw [Finset.mem_coe, Finset.mem_range]
    intro hlt
    exact hk (zfNat_mem_iff.mpr hlt)
  · intro hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hx)
    rw [zfNat_mem_codeSetNat_iff] at hx
    refine ⟨zfNat_mem_codeSetNat_iff.mpr hx.1.1,
      fun h => hx.1.2 (zfNat_mem_codeSetNat_iff.mp h),
      fun h => hx.2 (Finset.mem_coe.mpr (Finset.mem_range.mpr (zfNat_mem_iff.mp h)))⟩

/-- In the universe `Set.univ`, `HasCCC Set.univ poset` agrees with
`SetTheory.CCC poset.Conditions`. -/
theorem hasCCC_univ_iff_ccc_conditions {poset : ForcingPoset (Set.univ : Set ZFSet.{0})} :
    HasCCC (Set.univ : Set ZFSet.{0}) poset ↔ CCC poset.Conditions := by
  constructor
  · intro h A hA
    exact ForcingPoset.countable_of_hasCCC_univ h A fun a ha b hb hne hc =>
      hA a ha b hb hne hc
  · intro h A _ hA
    let A' : Set poset.Conditions := {a | a.val ∈ A}
    have hA' : A'.Countable := by
      refine h A' fun a ha b hb hne ⟨r, har, hbr⟩ => ?_
      exact hA.2 a.val ha b.val hb (fun he => hne (Subtype.ext he)) ⟨r.val, r.property, har, hbr⟩
    have hcoe : (A : Set ZFSet.{0}) = Subtype.val '' A' := by
      ext x
      constructor
      · intro hx
        exact ⟨⟨x, hA.1 hx⟩, hx, rfl⟩
      · rintro ⟨a, ha, rfl⟩
        exact ha
    rw [isCountableIn_univ_iff]
    have h1 : #(A : Set ZFSet.{0}) = Cardinal.lift.{1, 0} (ZFSet.card A) :=
      ZFSet.cardinalMk_coe_sort
    have h2 : #(A : Set ZFSet.{0}) ≤ Cardinal.lift.{1, 0} ℵ₀ := by
      rw [hcoe, Cardinal.lift_aleph0]
      exact Cardinal.le_aleph0_iff_set_countable.mpr (hA'.image Subtype.val)
    rw [h1] at h2
    exact Cardinal.lift_le.mp h2

/-- Order isomorphism between the Lean NSV poset `OrdinalCombinatorics.nsvPoset A C` and the
conditions preorder of the forcing-library NSV poset `nsvPoset Set.univ (codeOmegaOneTower A)
(codeSpaceClub C)`. -/
def nsvPosetOrderIso (A : TopologyByExample.OmegaOne → Set ℕ)
    (C : Set TopologyByExample.OmegaOne) :
    OrdinalCombinatorics.nsvPoset A C ≃o
      (nsvPoset (Set.univ : Set ZFSet.{0}) (codeOmegaOneTower A) (codeSpaceClub C)
        (Set.mem_univ _) (Set.mem_univ _)).Conditions := by
  classical
  let poset := nsvPoset (Set.univ : Set ZFSet.{0}) (codeOmegaOneTower A) (codeSpaceClub C)
    (Set.mem_univ _) (Set.mem_univ _)
  have hDisjIff : ∀ (F₀ F₁ : Finset (OrdinalCombinatorics.nsvTriples C)),
      NSVDisjoint (codeOmegaOneTower A) (codeNsvFinset F₀) (codeNsvFinset F₁) ↔
        ∀ t₀ ∈ F₀, ∀ t₁ ∈ F₁,
          Disjoint (OrdinalCombinatorics.nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2)
            (OrdinalCombinatorics.nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2) := by
    intro F₀ F₁
    constructor
    · intro h t₀ ht₀ t₁ ht₁
      rw [Set.disjoint_left]
      intro n hn₀ hn₁
      have hz₀ : zfNat.{0} n ∈ nsvBasicSet (codeOmegaOneTower A)
          (spaceOmegaOneIso t₀.val.1 : ZFSet.{0}) (spaceOmegaOneIso t₀.val.2.1 : ZFSet.{0})
          (zfNat.{0} t₀.val.2.2) := by
        rw [codeNsvBasicSet_eq]
        exact zfNat_mem_codeSetNat_iff.mpr hn₀
      have hz₁ : zfNat.{0} n ∈ nsvBasicSet (codeOmegaOneTower A)
          (spaceOmegaOneIso t₁.val.1 : ZFSet.{0}) (spaceOmegaOneIso t₁.val.2.1 : ZFSet.{0})
          (zfNat.{0} t₁.val.2.2) := by
        rw [codeNsvBasicSet_eq]
        exact zfNat_mem_codeSetNat_iff.mpr hn₁
      exact h _ (mem_codeNsvFinset_iff.mpr ⟨t₀, ht₀, rfl⟩)
        _ (mem_codeNsvFinset_iff.mpr ⟨t₁, ht₁, rfl⟩)
        _ _ _ rfl _ _ _ rfl _ hz₀ hz₁
    · intro h x₀ hx₀ x₁ hx₁ ξ₀ α₀ k₀ hx₀Eq ξ₁ α₁ k₁ hx₁Eq z hz₀ hz₁
      obtain ⟨t₀, ht₀, rfl⟩ := mem_codeNsvFinset_iff.mp hx₀
      obtain ⟨t₁, ht₁, rfl⟩ := mem_codeNsvFinset_iff.mp hx₁
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp hx₀Eq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      obtain ⟨h11, rfl⟩ := ZFSet.pair_inj.mp hx₁Eq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h11
      rw [codeNsvBasicSet_eq] at hz₀ hz₁
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hz₀)
      exact Set.disjoint_left.mp (h t₀ ht₀ t₁ ht₁)
        (zfNat_mem_codeSetNat_iff.mp hz₀) (zfNat_mem_codeSetNat_iff.mp hz₁)
  have hDecodeFin : ∀ (F : ZFSet.{0}),
      F ∈ nsvFinSubsetsIn (Set.univ : Set ZFSet.{0})
          (nsvTriplesIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C)) →
      ∃ G : Finset (OrdinalCombinatorics.nsvTriples C), codeNsvFinset G = F := by
    intro F hF
    obtain ⟨-, hFsub, hFfin⟩ := (mem_nsvFinSubsetsIn (Set.mem_univ _)).mp hF
    have hFin : (F : Set ZFSet.{0}).Finite := isFiniteIn_univ_iff.mp hFfin
    let S : Set (OrdinalCombinatorics.nsvTriples C) := {t | codeNsvTriple t ∈ F}
    have hSfin : S.Finite := hFin.preimage fun t₁ _ t₂ _ h => codeNsvTriple_injective h
    refine ⟨hSfin.toFinset, ?_⟩
    ext x
    rw [mem_codeNsvFinset_iff]
    constructor
    · rintro ⟨t, ht, rfl⟩
      exact hSfin.mem_toFinset.mp ht
    · intro hx
      obtain ⟨t, rfl⟩ := exists_codeNsvTriple_eq (hFsub hx)
      exact ⟨t, hSfin.mem_toFinset.mpr hx, rfl⟩
  let toFun : OrdinalCombinatorics.nsvPoset A C → poset.Conditions := fun p =>
    ⟨ZFSet.pair (codeNsvFinset p.val.1) (codeNsvFinset p.val.2),
      (mem_nsvPoset_P (Set.mem_univ _) (Set.mem_univ _)).mpr
        ⟨_, codeNsvFinset_mem_nsvFinSubsetsIn p.val.1,
         _, codeNsvFinset_mem_nsvFinSubsetsIn p.val.2,
         rfl, (hDisjIff p.val.1 p.val.2).mpr p.property⟩⟩
  have hbij : Function.Bijective toFun := by
    constructor
    · intro p q hpq
      have hpq' : ZFSet.pair (codeNsvFinset p.val.1) (codeNsvFinset p.val.2) =
          ZFSet.pair (codeNsvFinset q.val.1) (codeNsvFinset q.val.2) := congrArg Subtype.val hpq
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpq'
      refine Subtype.ext (Prod.ext ?_ ?_)
      · exact Finset.Subset.antisymm (codeNsvFinset_subset_iff.mp (h1 ▸ fun _ h => h))
          (codeNsvFinset_subset_iff.mp (h1.symm ▸ fun _ h => h))
      · exact Finset.Subset.antisymm (codeNsvFinset_subset_iff.mp (h2 ▸ fun _ h => h))
          (codeNsvFinset_subset_iff.mp (h2.symm ▸ fun _ h => h))
    · intro y
      obtain ⟨F₀, hF₀, F₁, hF₁, hyEq, hDisj⟩ :=
        (mem_nsvPoset_P (Set.mem_univ _) (Set.mem_univ _)).mp y.property
      obtain ⟨G₀, rfl⟩ := hDecodeFin F₀ hF₀
      obtain ⟨G₁, rfl⟩ := hDecodeFin F₁ hF₁
      exact ⟨⟨(G₀, G₁), (hDisjIff G₀ G₁).mp hDisj⟩, Subtype.ext hyEq.symm⟩
  let e : OrdinalCombinatorics.nsvPoset A C ≃ poset.Conditions := Equiv.ofBijective toFun hbij
  exact
    { toEquiv := e
      map_rel_iff' := fun {p q} => by
        change poset.Le (toFun q).val (toFun p).val ↔ p.val.1 ⊆ q.val.1 ∧ p.val.2 ⊆ q.val.2
        rw [nsvPoset_le_iff (Set.mem_univ _) (Set.mem_univ _) (toFun q).property (toFun p).property,
          codeNsvFinset_subset_iff, codeNsvFinset_subset_iff] }

/-- `ExistsNSVTowerIn` evaluated in the ambient universe `Set.univ : Set ZFSet.{0}` agrees with
`TopologyByExample.OrdinalCombinatorics.ExistsNSVTower`. -/
theorem existsNSVTowerIn_univ_iff :
    ExistsNSVTowerIn (Set.univ : Set ZFSet.{0}) ↔ OrdinalCombinatorics.ExistsNSVTower := by
  constructor
  · rintro ⟨A, _, hAtow, hAccc⟩
    let A' : TopologyByExample.OmegaOne → Set ℕ :=
      fun a => decodeSetNat (apply A (spaceOmegaOneIso a : ZFSet.{0}))
    have hAeq : codeOmegaOneTower A' = A := by
      have hFun := isFunction_of_isFunc hAtow.1
      ext p
      constructor
      · intro hp
        obtain ⟨⟨α, hα⟩, rfl⟩ := ZFSet.mem_range.mp hp
        have hmem := pair_apply_mem hFun ((dom_eq_of_isFunc hAtow.1).symm ▸ hα)
        have hsub : apply A α ⊆ ZFSet.omega := (hAtow.2.1 α hα).1
        have hval : codeSetNat (A' (spaceOmegaOneIso.symm ⟨α, hα⟩)) = apply A α := by
          dsimp only [A']
          rw [OrderIso.apply_symm_apply, codeSetNat_decodeSetNat hsub]
        simpa [hval] using hmem
      · intro hp
        obtain ⟨α, hα, y, -, rfl⟩ := ZFSet.mem_prod.mp (hAtow.1.1 hp)
        have hval : apply A α = y := apply_eq_of_mem hFun hp
        have hsub : apply A α ⊆ ZFSet.omega := (hAtow.2.1 α hα).1
        refine pair_mem_funGraph.mpr ⟨hα, ?_⟩
        dsimp only [A']
        rw [OrderIso.apply_symm_apply, codeSetNat_decodeSetNat hsub, hval]
    refine ⟨A', isIncOmega1TowerIn_codeOmegaOneTower_iff.mp (hAeq ▸ hAtow), fun C hC => ?_⟩
    have hCCC := hasCCC_univ_iff_ccc_conditions.mp
      (hAccc (codeSpaceClub C) (Set.mem_univ _) (isClubIn_univ_codeSpaceClub_iff.mpr hC))
    rw [← hAeq] at hCCC
    exact CCC.of_orderIso (nsvPosetOrderIso A' C) hCCC
  · rintro ⟨A, hAtow, hAccc⟩
    refine ⟨codeOmegaOneTower A, Set.mem_univ _,
      isIncOmega1TowerIn_codeOmegaOneTower_iff.mpr hAtow, fun C _ hC => ?_⟩
    have hCsub : C ⊆ omegaOneOrd.toZFSet := aleph1In_univ_eq_omegaOneOrd ▸ hC.1
    let C' : Set TopologyByExample.OmegaOne :=
      spaceOmegaOneEquivComb.symm '' ((setEquivSubset omegaOneOrd).symm ⟨C, hCsub⟩)
    have hCeq : codeSpaceClub C' = C := by
      have himg : spaceOmegaOneEquivComb '' C' = (setEquivSubset omegaOneOrd).symm ⟨C, hCsub⟩ := by
        ext b
        simp only [C', Set.mem_image]
        exact ⟨fun ⟨_, ⟨z, hz, rfl⟩, hzb⟩ => by
            have hzb' : z = b := by simpa using hzb
            exact hzb' ▸ hz,
          fun hb => ⟨spaceOmegaOneEquivComb.symm b, ⟨b, hb, rfl⟩, by simp⟩⟩
      rw [codeSpaceClub, himg]
      exact congrArg Subtype.val ((setEquivSubset omegaOneOrd).apply_symm_apply ⟨C, hCsub⟩)
    rw [← hCeq] at hC ⊢
    rw [hasCCC_univ_iff_ccc_conditions]
    exact CCC.of_orderIso (nsvPosetOrderIso A C').symm
      (hAccc C' (isClubIn_univ_codeSpaceClub_iff.mp hC))

theorem satisfies_existsNSVTowerSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsNSVTowerSentence ↔
      OrdinalCombinatorics.ExistsNSVTower :=
  satisfies_existsNSVTowerSentence.trans existsNSVTowerIn_univ_iff

/-! ### ZFC independence and Model 6 joint consistency -/

/-- The sentence `existsNSVTowerSentence`, which in `ZFSet.{0}` says
`OrdinalCombinatorics.ExistsNSVTower`, is independent of ZFC (witnessed by Model 6 and Model 8). -/
def existsNSVTowerIndependentOfZFC :
    IndependentOfZFC OrdinalCombinatorics.ExistsNSVTower where
  sentence := existsNSVTowerSentence
  isSentence := isSentence_existsNSVTowerSentence
  faithful := satisfies_existsNSVTowerSentence_univ_iff
  model := by
    obtain ⟨M, -, -, -, -, -, -, -, -, -, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
    exact ⟨M, satisfies_existsNSVTowerSentence.mpr hNSV⟩
  model_not := by
    obtain ⟨M, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, hNotNSV⟩ :=
      exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
    exact ⟨M, fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h)⟩

/-- **Model 6 (`MA(ℵ₁) + NSV`)**: `MartinsAxiomKappa (Cardinal.aleph 1)` and
`OrdinalCombinatorics.ExistsNSVTower` hold simultaneously in a countable transitive model of ZFC. -/
def model6MAAndNSVConsistentWithZFC :
    ConsistentWithZFC
      (MartinsAxiomKappa (Cardinal.aleph 1) ∧ OrdinalCombinatorics.ExistsNSVTower) :=
  martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and
    existsNSVTowerIndependentOfZFC.toConsistentWithZFC
    (by
      obtain ⟨M, hMA, -, -, -, -, -, -, -, -, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
      exact ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
        satisfies_existsNSVTowerSentence.mpr hNSV⟩)

end TopologyByExample.Forcing
