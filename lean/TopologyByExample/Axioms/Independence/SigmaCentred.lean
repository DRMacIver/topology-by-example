/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Forcing.Bridge.Poset
public import TopologyByExample.Forcing.Examples.SuslinNSVModel
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV

/-!
# `MA(σ-centred)` and `σ`-centred NSV towers: faithfulness and independence

This file bridges two `σ`-centred forcing axioms from the forcing library into
`TopologyByExample.Axioms.Independence`:

1. **`MA(σ-centred)`** (`martinAxiomSigmaCentredSentence` / `MartinAxiomSigmaCentredIn` ↔
   `SetTheory.MartinsAxiomSigmaCentredFull`):
   * `isSigmaCentredIn_univPosetOfPreorder`: a `σ`-centred Lean preorder with `⊥` yields a
     `σ`-centred forcing poset in `Set.univ`.
   * `isSigmaCentred_conditions_of_isSigmaCentredIn_univ`: a `σ`-centred forcing poset in
     `Set.univ` has `σ`-centred `Conditions`.
   * `martinAxiomSigmaCentredIn_univ_iff` and `satisfies_martinAxiomSigmaCentredSentence_univ_iff`.
   * `martinAxiomSigmaCentredIndependentOfZFC`: `IndependentOfZFC MartinsAxiomSigmaCentredFull`
     (Model 1 vs Model 2).

2. **`σ`-centred NSV towers (`NSV_σ`)** (`existsSigmaCentredNSVTowerSentence` /
   `ExistsSigmaCentredNSVTowerIn` ↔ `OrdinalCombinatorics.ExistsSigmaCentredNSVTower`):
   * `nsvIsSigmaCentredIn_univ_iff`: `nsvIsSigmaCentredIn Set.univ poset` agrees with
     `SetTheory.IsSigmaCentred poset.Conditions`.
   * `existsSigmaCentredNSVTowerIn_univ_iff` and
     `satisfies_existsSigmaCentredNSVTowerSentence_univ_iff` (reusing `nsvPosetOrderIso` from
     `NSVTower.lean`).
   * `existsSigmaCentredNSVTowerIndependentOfZFC`:
     `IndependentOfZFC ExistsSigmaCentredNSVTower` (Model 6b vs Model 8).

3. **Flagship joint-model consistency bundles**:
   * `model6bConsistentWithZFC`: Model 6b (`ExistsBinarySouslinTree ∧
     MartinsAxiomSigmaCentredFull ∧ ¬CH ∧ 𝔠 = ℵ₂ ∧ 2^{ℵ₁} = 𝔠 ∧ ExistsSigmaCentredNSVTower`).
   * `model7aConsistentWithZFC`: Model 7a (`ExistsBinarySouslinTree ∧
     MartinsAxiomSigmaCentredFull ∧ ¬CH ∧ 𝔠 = ℵ₂`).

What these bundles certify is the independence/consistency of the underlying set-theoretic
sentences. They do not certify the independence of statements merely proved in Lean from those
hypotheses (see `TopologyByExample.Forcing.Bridge.Basic`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open SetTheory OrdinalCombinatorics SuslinLine

/-! ### Helper transfers for `IsSigmaCentred` -/

private theorem isSigmaCentred_of_orderIso {α β : Type*} [Preorder α] [Preorder β]
    (e : α ≃o β) (h : IsSigmaCentred α) : IsSigmaCentred β := by
  obtain ⟨C, hCcnt, hCcent, hCcov⟩ := h
  refine ⟨(fun c => e '' c) '' C, hCcnt.image _, ?_, ?_⟩
  · rintro _ ⟨c, hcC, rfl⟩ F hF
    classical
    let F' : Finset α := F.image e.symm
    have hF' : (F' : Set α) ⊆ c := by
      intro a ha
      obtain ⟨b, hbF, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp ha)
      obtain ⟨a', ha'c, hba'⟩ := hF (Finset.mem_coe.mpr hbF)
      rw [← hba', e.symm_apply_apply]
      exact ha'c
    obtain ⟨p, hp⟩ := hCcent c hcC F' hF'
    refine ⟨e p, fun b hb => ?_⟩
    have hle := hp (e.symm b) (Finset.mem_image.mpr ⟨b, hb, rfl⟩)
    simpa using e.monotone hle
  · ext b
    simp only [Set.mem_sUnion, Set.mem_image, Set.mem_univ, iff_true]
    have hb : e.symm b ∈ ⋃₀ C := by rw [hCcov]; trivial
    obtain ⟨c, hcC, hmem⟩ := Set.mem_sUnion.mp hb
    exact ⟨e '' c, ⟨c, hcC, rfl⟩, e.symm b, hmem, e.apply_symm_apply b⟩

private theorem isSigmaCentred_withBot {P : Type*} [Preorder P] (h : IsSigmaCentred P) :
    IsSigmaCentred (WithBot P) := by
  obtain ⟨C, hCcnt, hCcent, hCcov⟩ := h
  refine ⟨insert {(⊥ : WithBot P)} ((fun c : Set P => ((↑) : P → WithBot P) '' c) '' C),
    (hCcnt.image _).insert _, ?_, ?_⟩
  · rintro s (rfl | ⟨c, hcC, rfl⟩) F hF
    · refine ⟨⊥, fun x hx => ?_⟩
      have hmem : x = ⊥ := hF (Finset.mem_coe.mpr hx)
      exact hmem ▸ le_rfl
    · classical
      let F' : Finset P := F.preimage ((↑) : P → WithBot P)
        (fun a _ b _ hab => WithBot.coe_injective hab)
      have hF' : (F' : Set P) ⊆ c := by
        intro a ha
        have haF : (a : WithBot P) ∈ F := Finset.mem_preimage.mp (Finset.mem_coe.mp ha)
        obtain ⟨a', ha'c, hEq⟩ := hF (Finset.mem_coe.mpr haF)
        exact WithBot.coe_injective hEq ▸ ha'c
      obtain ⟨p, hp⟩ := hCcent c hcC F' hF'
      refine ⟨(p : WithBot P), fun x hx => ?_⟩
      obtain ⟨a, hac, rfl⟩ := hF (Finset.mem_coe.mpr hx)
      exact WithBot.coe_le_coe.mpr (hp a (Finset.mem_preimage.mpr hx))
  · ext x
    simp only [Set.mem_sUnion, Set.mem_insert_iff, Set.mem_image, Set.mem_univ, iff_true]
    cases x with
    | bot => exact ⟨{⊥}, Or.inl rfl, rfl⟩
    | coe a =>
      have ha : a ∈ ⋃₀ C := by rw [hCcov]; trivial
      obtain ⟨c, hcC, hac⟩ := Set.mem_sUnion.mp ha
      exact ⟨((↑) : P → WithBot P) '' c, Or.inr ⟨c, hcC, rfl⟩, a, hac, rfl⟩

/-! ### Faithfulness of `IsSigmaCentredIn` and `MartinAxiomSigmaCentredIn` -/

/-- A `σ`-centred Lean preorder with a least element yields a `σ`-centred forcing poset in
`Set.univ`. -/
theorem isSigmaCentredIn_univPosetOfPreorder {P : Type} [Preorder P] [OrderBot P]
    (h : IsSigmaCentred P) :
    IsSigmaCentredIn (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P) := by
  obtain ⟨C, hCcnt, hCcent, hCcov⟩ := h
  refine ⟨codeFamily C, Set.mem_univ _, ?_, ?_, ?_⟩
  · rw [isCountableIn_univ_iff]
    exact (card_codeFamily_le C).trans (Cardinal.le_aleph0_iff_set_countable.mpr hCcnt)
  · intro X hX
    obtain ⟨c, hcC, rfl⟩ := mem_codeFamily.mp hX
    refine ⟨fun x hx => ?_, fun F _ hFc hFfin => ?_⟩
    · obtain ⟨a, _, rfl⟩ := mem_codeSet.mp hx
      exact preorderCode_mem_preorderConditions a
    · rw [isFiniteIn_univ_iff] at hFfin
      let S : Set P := {a | preorderCode a ∈ F}
      have hSfin : S.Finite := by
        refine Set.Finite.of_finite_image (f := preorderCode) ?_ preorderCode_injective.injOn
        refine hFfin.subset fun x hx => ?_
        obtain ⟨a, haS, rfl⟩ := hx
        exact haS
      have hSsub : (hSfin.toFinset : Set P) ⊆ c := by
        intro a ha
        have haF : preorderCode a ∈ F := hSfin.mem_toFinset.mp (Finset.mem_coe.mp ha)
        exact preorderCode_mem_codeSet_iff.mp (hFc haF)
      obtain ⟨p, hp⟩ := hCcent c hcC hSfin.toFinset hSsub
      refine ⟨preorderCode p, preorderCode_mem_preorderConditions p, fun x hx => ?_⟩
      obtain ⟨a, _, rfl⟩ := mem_codeSet.mp (hFc hx)
      exact univPosetOfPreorder_le_iff.mpr (hp a (hSfin.mem_toFinset.mpr hx))
  · intro x hx
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hx
    have ha : a ∈ ⋃₀ C := by rw [hCcov]; trivial
    obtain ⟨c, hcC, hac⟩ := Set.mem_sUnion.mp ha
    exact ⟨codeSet c, mem_codeFamily.mpr ⟨c, hcC, rfl⟩, preorderCode_mem_codeSet_iff.mpr hac⟩

/-- If `poset` is `σ`-centred in `Set.univ`, then `poset.Conditions` is `σ`-centred as a Lean
preorder. -/
theorem isSigmaCentred_conditions_of_isSigmaCentredIn_univ
    {poset : ForcingPoset (Set.univ : Set ZFSet.{0})}
    (h : IsSigmaCentredIn (Set.univ : Set ZFSet.{0}) poset) :
    IsSigmaCentred poset.Conditions := by
  obtain ⟨𝒞, -, h𝒞cnt, h𝒞cent, h𝒞cov⟩ := h
  rw [isCountableIn_univ_iff] at h𝒞cnt
  have h𝒞SetCnt : (𝒞 : Set ZFSet.{0}).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    have h1 : #((𝒞 : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card 𝒞) :=
      ZFSet.cardinalMk_coe_sort
    rw [h1, ← Cardinal.lift_aleph0.{1, 0}, Cardinal.lift_le]
    exact h𝒞cnt
  let piece (C : ZFSet.{0}) : Set poset.Conditions := {p | p.val ∈ C}
  refine ⟨piece '' (𝒞 : Set ZFSet.{0}), h𝒞SetCnt.image piece, ?_, ?_⟩
  · rintro _ ⟨C, hC𝒞, rfl⟩ F hF
    let F_zf : ZFSet.{0} := ZFSet.range fun x : F => x.val.val
    have hF_sub : F_zf ⊆ C := by
      intro x hx
      obtain ⟨⟨p, hpF⟩, rfl⟩ := ZFSet.mem_range.mp hx
      exact hF (Finset.mem_coe.mpr hpF)
    have hF_fin : IsFiniteIn (Set.univ : Set ZFSet.{0}) F_zf := by
      rw [isFiniteIn_univ_iff]
      have hcoe : (F_zf : Set ZFSet.{0}) = (fun p : poset.Conditions => p.val) '' (F : Set _) := by
        ext x
        simp only [SetLike.mem_coe, F_zf, ZFSet.mem_range, Set.mem_image]
        exact ⟨fun ⟨⟨p, hp⟩, hpx⟩ => ⟨p, hp, hpx⟩, fun ⟨p, hp, hpx⟩ => ⟨⟨p, hp⟩, hpx⟩⟩
      rw [hcoe]
      exact F.finite_toSet.image _
    obtain ⟨q, hqP, hqLe⟩ := (h𝒞cent C hC𝒞).2 F_zf (Set.mem_univ _) hF_sub hF_fin
    refine ⟨⟨q, hqP⟩, fun p hpF => hqLe p.val (ZFSet.mem_range.mpr ⟨⟨p, hpF⟩, rfl⟩)⟩
  · ext p
    simp only [Set.mem_sUnion, Set.mem_image, Set.mem_univ, iff_true]
    obtain ⟨C, hC𝒞, hpC⟩ := h𝒞cov p.val p.property
    exact ⟨piece C, ⟨C, hC𝒞, rfl⟩, hpC⟩

/-- `MartinAxiomSigmaCentredIn` evaluated in `Set.univ : Set ZFSet.{0}` agrees with
`SetTheory.MartinsAxiomSigmaCentredFull`. -/
theorem martinAxiomSigmaCentredIn_univ_iff :
    MartinAxiomSigmaCentredIn (Set.univ : Set ZFSet.{0}) ↔ MartinsAxiomSigmaCentredFull := by
  constructor
  · intro hMA κ hκ
    rw [martinsAxiomSigmaCentred_iff_cofinal]
    intro P _ hPne hPsc D hD hDκ
    obtain ⟨p₀⟩ := hPne
    by_cases hDempty : D = ∅
    · refine ⟨{q | q ≤ p₀}, ⟨⟨p₀, le_rfl⟩, fun a ha b hb => ⟨p₀, le_rfl, ha, hb⟩,
        fun a b hba ha => hba.trans ha⟩, fun d hd => (hDempty ▸ hd).elim⟩
    · let D' : Set (Set (WithBot P)) := (fun d : Set P => ((↑) : P → WithBot P) '' d) '' D
      have hD'cof : ∀ d' ∈ D', IsCofinal d' := by
        rintro _ ⟨d, hdD, rfl⟩ x
        cases x with
        | bot =>
          obtain ⟨q, hqd, _⟩ := hD d hdD p₀
          exact ⟨(q : WithBot P), ⟨q, hqd, rfl⟩, bot_le⟩
        | coe a =>
          obtain ⟨q, hqd, haq⟩ := hD d hdD a
          exact ⟨(q : WithBot P), ⟨q, hqd, rfl⟩, WithBot.coe_le_coe.mpr haq⟩
      have hD'lt : #D' < Cardinal.continuum.{0} :=
        (Cardinal.mk_image_le.trans hDκ).trans_lt hκ
      have hSC : IsSigmaCentredIn (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder (WithBot P)) :=
        isSigmaCentredIn_univPosetOfPreorder (isSigmaCentred_withBot hPsc)
      have hNoInj : ¬ HasInjectionIn (Set.univ : Set ZFSet.{0})
          (TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega) (codeFamily D') := by
        rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, not_le]
        exact (card_codeFamily_le D').trans_lt hD'lt
      have hDense : ∀ X ∈ codeFamily D', (univPosetOfPreorder (WithBot P)).IsDense X := by
        intro X hX
        obtain ⟨d', hd', rfl⟩ := mem_codeFamily.mp hX
        exact isDense_codeSet (hD'cof d' hd')
      obtain ⟨H, -, hHP, _, hup, hdir, hmeet⟩ :=
        hMA (univPosetOfPreorder (WithBot P)) hSC (codeFamily D') (Set.mem_univ _) hNoInj hDense
      let G : Set P := {a | preorderCode (a : WithBot P) ∈ H}
      refine ⟨G, ⟨?_, ?_, ?_⟩, fun d hdD => ?_⟩
      · obtain ⟨d₀, hd₀D⟩ := Set.ne_empty_iff_nonempty.mp hDempty
        obtain ⟨x, hxH, hxd₀⟩ :=
          hmeet _ (mem_codeFamily.mpr ⟨_, ⟨d₀, hd₀D, rfl⟩, rfl⟩)
        obtain ⟨y, ⟨a, _, rfl⟩, rfl⟩ := mem_codeSet.mp hxd₀
        exact ⟨a, hxH⟩
      · intro a ha b hb
        obtain ⟨r, hrH, hra, hrb⟩ :=
          hdir (preorderCode (a : WithBot P)) ha (preorderCode (b : WithBot P)) hb
        obtain ⟨z, rfl⟩ := mem_preorderConditions.mp (hHP hrH)
        cases z with
        | bot =>
          have hbot := univPosetOfPreorder_le_iff.mp hra
          exact (WithBot.not_coe_le_bot a hbot).elim
        | coe c =>
          exact ⟨c, hrH, WithBot.coe_le_coe.mp (univPosetOfPreorder_le_iff.mp hra),
            WithBot.coe_le_coe.mp (univPosetOfPreorder_le_iff.mp hrb)⟩
      · intro a b hba ha
        exact hup _ ha _ (preorderCode_mem_preorderConditions (b : WithBot P))
          (univPosetOfPreorder_le_iff.mpr (WithBot.coe_le_coe.mpr hba))
      · obtain ⟨x, hxH, hxd⟩ := hmeet _ (mem_codeFamily.mpr ⟨_, ⟨d, hdD, rfl⟩, rfl⟩)
        obtain ⟨_, ⟨a, had, rfl⟩, rfl⟩ := mem_codeSet.mp hxd
        exact ⟨a, hxH, had⟩
  · intro hMA poset hSC 𝒟 _ hNoInj hDense
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, not_le] at hNoInj
    have hPsc : IsSigmaCentred poset.Conditions :=
      isSigmaCentred_conditions_of_isSigmaCentredIn_univ hSC
    let e : poset.Conditions ≃ Shrink.{0} poset.Conditions := equivShrink poset.Conditions
    let : Preorder (Shrink.{0} poset.Conditions) := Preorder.lift e.symm
    let eIso : poset.Conditions ≃o Shrink.{0} poset.Conditions :=
      { toEquiv := e
        map_rel_iff' := by
          intro a b
          change e.symm (e a) ≤ e.symm (e b) ↔ a ≤ b
          rw [e.symm_apply_apply, e.symm_apply_apply] }
    let mkC (x : ZFSet.{0}) (hx : x ∈ poset.P) : poset.Conditions := ⟨x, hx⟩
    have : Nonempty (Shrink.{0} poset.Conditions) := ⟨e (mkC poset.one poset.one_mem_P)⟩
    have hShrinkSC : IsSigmaCentred (Shrink.{0} poset.Conditions) :=
      isSigmaCentred_of_orderIso eIso hPsc
    let toSet (X : ZFSet.{0}) : Set (Shrink.{0} poset.Conditions) :=
      {x | (e.symm x).val ∈ X}
    let D : Set (Set (Shrink.{0} poset.Conditions)) := toSet '' (𝒟 : Set ZFSet.{0})
    have hD_cof : ∀ d ∈ D, IsCofinal d := by
      rintro _ ⟨X, hX𝒟, rfl⟩ x
      obtain ⟨q, hqX, hqLe⟩ := hDense X hX𝒟 (e.symm x).val (e.symm x).property
      refine ⟨e (mkC q hqLe.mem_left), ?_, ?_⟩
      · change (e.symm (e (mkC q hqLe.mem_left))).val ∈ X
        rw [e.symm_apply_apply]
        exact hqX
      · change e.symm x ≤ e.symm (e (mkC q hqLe.mem_left))
        rw [e.symm_apply_apply]
        exact hqLe
    have hD_card : #D ≤ ZFSet.card 𝒟 := by
      have hle : Cardinal.lift.{1, 0} #D ≤ #((𝒟 : Set ZFSet.{0})) := by
        simpa [D] using Cardinal.mk_image_le_lift (f := toSet) (s := (𝒟 : Set ZFSet.{0}))
      have hcard : #((𝒟 : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card 𝒟) :=
        ZFSet.cardinalMk_coe_sort
      exact Cardinal.lift_le.mp (hle.trans_eq hcard)
    have hMAκ :=
      (martinsAxiomSigmaCentred_iff_cofinal (ZFSet.card 𝒟)).mp (hMA (ZFSet.card 𝒟) hNoInj)
    obtain ⟨G, ⟨⟨g, hg⟩, hdir, hlow⟩, hmeet⟩ := hMAκ (Shrink.{0} poset.Conditions) hShrinkSC D
      hD_cof hD_card
    have hone : e (mkC poset.one poset.one_mem_P) ∈ G := by
      have hle : e (mkC poset.one poset.one_mem_P) ≤ g := by
        change e.symm (e (mkC poset.one poset.one_mem_P)) ≤ e.symm g
        rw [e.symm_apply_apply]
        exact poset.le_one (e.symm g).val (e.symm g).property
      exact hlow hle hg
    refine ⟨ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, e (mkC x hx) ∈ G) poset.P,
      Set.mem_univ _, ZFSet.sep_subset, ZFSet.mem_sep.mpr ⟨poset.one_mem_P, _, hone⟩, ?_, ?_, ?_⟩
    · intro p hp q hq hpq
      obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
      have hle : e (mkC q hq) ≤ e (mkC p hpP) := by
        change e.symm (e (mkC q hq)) ≤ e.symm (e (mkC p hpP))
        rw [e.symm_apply_apply, e.symm_apply_apply]
        exact hpq
      exact ZFSet.mem_sep.mpr ⟨hq, hq, hlow hle hpG⟩
    · intro p hp q hq
      obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, hqP, hqG⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨z, hzG, hpz, hqz⟩ := hdir _ hpG _ hqG
      refine ⟨(e.symm z).val, ZFSet.mem_sep.mpr ⟨(e.symm z).property, (e.symm z).property, ?_⟩,
        ?_, ?_⟩
      · have hmk : mkC (e.symm z).val (e.symm z).property = e.symm z := rfl
        rw [hmk, e.apply_symm_apply]
        exact hzG
      · have h1 : e.symm (e (mkC p hpP)) ≤ e.symm z := hpz
        rw [e.symm_apply_apply] at h1
        exact h1
      · have h2 : e.symm (e (mkC q hqP)) ≤ e.symm z := hqz
        rw [e.symm_apply_apply] at h2
        exact h2
    · intro X hX
      obtain ⟨x, hxG, hxX⟩ := hmeet (toSet X) ⟨X, hX, rfl⟩
      have hmk : mkC (e.symm x).val (e.symm x).property = e.symm x := rfl
      refine ⟨(e.symm x).val,
        ZFSet.mem_sep.mpr ⟨(e.symm x).property, (e.symm x).property, ?_⟩, hxX⟩
      rw [hmk, e.apply_symm_apply]
      exact hxG

/-- The sentence `martinAxiomSigmaCentredSentence`, read in the universe `ZFSet.{0}`, says
`SetTheory.MartinsAxiomSigmaCentredFull`. -/
theorem satisfies_martinAxiomSigmaCentredSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) martinAxiomSigmaCentredSentence ↔
      MartinsAxiomSigmaCentredFull :=
  satisfies_martinAxiomSigmaCentredSentence_iff.trans martinAxiomSigmaCentredIn_univ_iff

/-- **ZFC independence of `MA(σ-centred)`**: `martinAxiomSigmaCentredSentence`, which in `ZFSet.{0}`
says `SetTheory.MartinsAxiomSigmaCentredFull`, holds in Model 1 (and Model 7a) and fails in
Model 2. -/
def martinAxiomSigmaCentredIndependentOfZFC :
    IndependentOfZFC MartinsAxiomSigmaCentredFull where
  sentence := martinAxiomSigmaCentredSentence
  isSentence := isSentence_martinAxiomSigmaCentredSentence
  faithful := satisfies_martinAxiomSigmaCentredSentence_univ_iff
  model := let ⟨M, _, _, h, _⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr h⟩
  model_not := let ⟨M, _, _, h, _⟩ := exists_ctm_model2_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomSigmaCentredSentence_iff.mp hsat)⟩

/-! ### Faithfulness and independence of `ExistsSigmaCentredNSVTower` -/

/-- `nsvIsSigmaCentredIn Set.univ poset` agrees with `SetTheory.IsSigmaCentred poset.Conditions`. -/
theorem nsvIsSigmaCentredIn_univ_iff {poset : ForcingPoset (Set.univ : Set ZFSet.{0})} :
    nsvIsSigmaCentredIn (Set.univ : Set ZFSet.{0}) poset ↔ IsSigmaCentred poset.Conditions := by
  constructor
  · rintro ⟨f, -, hfFunc, hCent⟩
    let fiber (n : ℕ) : Set poset.Conditions :=
      {p | ZFSet.pair p.val (zfNat.{0} n) ∈ f}
    refine ⟨Set.range fiber, Set.countable_range fiber, ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩ F hF
      let F_zf : ZFSet.{0} := ZFSet.range fun x : F => x.val.val
      have hF_mem : F_zf ∈ nsvFinSubsetsIn (Set.univ : Set ZFSet.{0}) poset.P := by
        refine (mem_nsvFinSubsetsIn (Set.mem_univ _)).mpr ⟨Set.mem_univ _, ?_, ?_⟩
        · intro x hx
          obtain ⟨⟨p, _⟩, rfl⟩ := ZFSet.mem_range.mp hx
          exact p.property
        · rw [isFiniteIn_univ_iff]
          have hcoe : (F_zf : Set ZFSet.{0}) =
              (fun p : poset.Conditions => p.val) '' (F : Set _) := by
            ext x
            simp only [SetLike.mem_coe, F_zf, ZFSet.mem_range, Set.mem_image]
            exact ⟨fun ⟨⟨p, hp⟩, hpx⟩ => ⟨p, hp, hpx⟩, fun ⟨p, hp, hpx⟩ => ⟨⟨p, hp⟩, hpx⟩⟩
          rw [hcoe]
          exact F.finite_toSet.image _
      have hF_fib : ∀ p ∈ F_zf, ZFSet.pair p (zfNat.{0} n) ∈ f := by
        intro x hx
        obtain ⟨⟨p, hpF⟩, rfl⟩ := ZFSet.mem_range.mp hx
        exact hF (Finset.mem_coe.mpr hpF)
      obtain ⟨r, hrP, hrLe⟩ := hCent (zfNat.{0} n) (zfNat_mem_omega n) F_zf hF_mem hF_fib
      exact ⟨⟨r, hrP⟩, fun p hpF => hrLe p.val (ZFSet.mem_range.mpr ⟨⟨p, hpF⟩, rfl⟩)⟩
    · ext p
      simp only [Set.mem_sUnion, Set.mem_range, Set.mem_univ, iff_true]
      obtain ⟨y, hpy, _⟩ := hfFunc.2 p.val p.property
      have hyW : y ∈ ZFSet.omega.{0} := (ZFSet.pair_mem_prod.mp (hfFunc.1 hpy)).2
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hyW
      exact ⟨fiber n, ⟨n, rfl⟩, hpy⟩
  · intro hSC
    obtain ⟨C, hCcnt, hCcent, hCcov⟩ := hSC
    have hCne : C.Nonempty := by
      have h1 : (⟨poset.one, poset.one_mem_P⟩ : poset.Conditions) ∈ ⋃₀ C := by
        rw [hCcov]; trivial
      obtain ⟨c, hcC, _⟩ := Set.mem_sUnion.mp h1
      exact ⟨c, hcC⟩
    obtain ⟨enum, henum⟩ := hCcnt.exists_eq_range hCne
    have hex : ∀ p : {x : ZFSet.{0} // x ∈ poset.P},
        ∃ n : ℕ, (⟨p.val, p.property⟩ : poset.Conditions) ∈ enum n := fun p => by
      have hp : (⟨p.val, p.property⟩ : poset.Conditions) ∈ ⋃₀ C := by rw [hCcov]; trivial
      obtain ⟨c, hcC, hpc⟩ := Set.mem_sUnion.mp hp
      rw [henum] at hcC
      obtain ⟨n, rfl⟩ := hcC
      exact ⟨n, hpc⟩
    let pick (p : {x : ZFSet.{0} // x ∈ poset.P}) : ℕ := (hex p).choose
    have hpick : ∀ (p : {x : ZFSet.{0} // x ∈ poset.P}),
        (⟨p.val, p.property⟩ : poset.Conditions) ∈ enum (pick p) := fun p => (hex p).choose_spec
    let f : ZFSet.{0} := funGraph poset.P fun p => zfNat.{0} (pick p)
    refine ⟨f, Set.mem_univ _, isFunc_funGraph fun p => zfNat_mem_omega (pick p),
      fun wn hwn F hFmem hFfib => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
    obtain ⟨-, hFsub, hFfin⟩ := (mem_nsvFinSubsetsIn (Set.mem_univ _)).mp hFmem
    rw [isFiniteIn_univ_iff] at hFfin
    let S : Set poset.Conditions := {p | p.val ∈ F}
    have hSfin : S.Finite := by
      refine Set.Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
      refine hFfin.subset fun x hx => ?_
      obtain ⟨p, hpS, rfl⟩ := hx
      exact hpS
    have hSsub : (hSfin.toFinset : Set poset.Conditions) ⊆ enum n := by
      intro p hp
      have hpF : p.val ∈ F := hSfin.mem_toFinset.mp (Finset.mem_coe.mp hp)
      have hpair := hFfib p.val hpF
      obtain ⟨hpP, heq⟩ := pair_mem_funGraph.mp hpair
      have hneq : pick ⟨p.val, hpP⟩ = n := zfNat_injective heq
      rw [← hneq]
      exact hpick ⟨p.val, hpP⟩
    have henumC : enum n ∈ C := henum ▸ Set.mem_range_self n
    obtain ⟨r, hr⟩ := hCcent (enum n) henumC hSfin.toFinset hSsub
    refine ⟨r.val, r.property, fun x hxF => ?_⟩
    exact hr ⟨x, hFsub hxF⟩ (hSfin.mem_toFinset.mpr hxF)

/-- `ExistsSigmaCentredNSVTowerIn` evaluated in `Set.univ : Set ZFSet.{0}` agrees with
`OrdinalCombinatorics.ExistsSigmaCentredNSVTower`. -/
theorem existsSigmaCentredNSVTowerIn_univ_iff :
    ExistsSigmaCentredNSVTowerIn (Set.univ : Set ZFSet.{0}) ↔ ExistsSigmaCentredNSVTower := by
  constructor
  · rintro ⟨A, hAM, hAtow, hAsc⟩
    let A' : TopologyByExample.OmegaOne → Set ℕ := fun a =>
      decodeSetNat (apply A (spaceOmegaOneIso a : ZFSet.{0}))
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
    have hSC := nsvIsSigmaCentredIn_univ_iff.mp
      (hAsc (codeSpaceClub C) (Set.mem_univ _) (isClubIn_univ_codeSpaceClub_iff.mpr hC))
    rw [← hAeq] at hSC
    exact isSigmaCentred_of_orderIso (nsvPosetOrderIso A' C).symm hSC
  · rintro ⟨A, hAtow, hAsc⟩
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
    rw [nsvIsSigmaCentredIn_univ_iff]
    exact isSigmaCentred_of_orderIso (nsvPosetOrderIso A C')
      (hAsc C' (isClubIn_univ_codeSpaceClub_iff.mp hC))

/-- The sentence `existsSigmaCentredNSVTowerSentence`, read in the universe `ZFSet.{0}`, says
`OrdinalCombinatorics.ExistsSigmaCentredNSVTower`. -/
theorem satisfies_existsSigmaCentredNSVTowerSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsSigmaCentredNSVTowerSentence ↔
      ExistsSigmaCentredNSVTower :=
  satisfies_existsSigmaCentredNSVTowerSentence.trans existsSigmaCentredNSVTowerIn_univ_iff

/-- **ZFC independence of `ExistsSigmaCentredNSVTower`**: `existsSigmaCentredNSVTowerSentence`,
which in `ZFSet.{0}` says `OrdinalCombinatorics.ExistsSigmaCentredNSVTower`, holds in Model 6b and
fails in Model 8. -/
def existsSigmaCentredNSVTowerIndependentOfZFC :
    IndependentOfZFC ExistsSigmaCentredNSVTower where
  sentence := existsSigmaCentredNSVTowerSentence
  isSentence := isSentence_existsSigmaCentredNSVTowerSentence
  faithful := satisfies_existsSigmaCentredNSVTowerSentence_univ_iff
  model := by
    obtain ⟨M, -, -, -, -, -, hNSVSC⟩ := exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
    exact ⟨M, satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩
  model_not := by
    obtain ⟨M, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, hNotNSV⟩ :=
      exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
    exact ⟨M, fun h => hNotNSV (existsSigmaCentredNSVTowerIn_implies_existsNSVTowerIn
      (satisfies_existsSigmaCentredNSVTowerSentence.mp h))⟩

/-! ### Flagship joint-model consistency bundles (Models 6b and 7a) -/

/-- **Model 6b (`ST + MA(σ-c.) + ¬CH + c = ℵ₂ + 2^{ℵ₁} = c + NSV_σ`)**: a single countable
transitive model of ZFC satisfies all six axioms simultaneously. -/
def model6bConsistentWithZFC :
    ConsistentWithZFC
      (ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
        ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
        Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
        (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0} ∧
        ExistsSigmaCentredNSVTower) :=
  binarySouslinTreeIndependentOfZFC.toConsistentWithZFC.and
    (martinAxiomSigmaCentredIndependentOfZFC.toConsistentWithZFC.and
      (chIndependentOfZFC.neg.toConsistentWithZFC.and
        (continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and
          (powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC.and
            existsSigmaCentredNSVTowerIndependentOfZFC.toConsistentWithZFC
            (by
              obtain ⟨M, _, _, _, _, hPow, hNSVSC⟩ :=
                exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
              exact ⟨M, satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
                satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩))
          (by
            obtain ⟨M, _, _, _, hC2, hPow, hNSVSC⟩ :=
              exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
            exact ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
              satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
              satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩))
        (by
          obtain ⟨M, _, _, hNotCH, hC2, hPow, hNSVSC⟩ :=
            exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
          exact ⟨M, fun h => hNotCH (satisfies_chSentence_iff.mp h),
            satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
            satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
            satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩))
      (by
        obtain ⟨M, _, hMASC, hNotCH, hC2, hPow, hNSVSC⟩ :=
          exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
        exact ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr hMASC,
          fun h => hNotCH (satisfies_chSentence_iff.mp h),
          satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
          satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
          satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩))
    (by
      obtain ⟨M, hST, hMASC, hNotCH, hC2, hPow, hNSVSC⟩ :=
        exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
      exact ⟨M, satisfies_existsBinarySouslinTreeSentence_iff.mpr hST,
        satisfies_martinAxiomSigmaCentredSentence_iff.mpr hMASC,
        fun h => hNotCH (satisfies_chSentence_iff.mp h),
        satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
        satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
        satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩)

/-- **Model 7a (`ST + MA(σ-c.) + ¬CH + c = ℵ₂`)**: a countable transitive model of ZFC satisfies
`ExistsBinarySouslinTree`, `MartinsAxiomSigmaCentredFull`, `¬CH`, and `𝔠 = ℵ₂` together. -/
def model7aConsistentWithZFC :
    ConsistentWithZFC
      (ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
        ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
        Cardinal.continuum.{0} = Cardinal.aleph 2) :=
  binarySouslinTreeIndependentOfZFC.toConsistentWithZFC.and
    (martinAxiomSigmaCentredIndependentOfZFC.toConsistentWithZFC.and
      (chIndependentOfZFC.neg.toConsistentWithZFC.and
        continuumEqAleph2IndependentOfZFC.toConsistentWithZFC
        (by
          obtain ⟨M, _, _, hNotCH, hC2, _⟩ := exists_ctm_model7a_st_ma_sigma_centred.{0}
          exact ⟨M, fun h => hNotCH (satisfies_chSentence_iff.mp h),
            satisfies_continuumEqAleph2Sentence_iff.mpr hC2⟩))
      (by
        obtain ⟨M, _, hMASC, hNotCH, hC2, _⟩ := exists_ctm_model7a_st_ma_sigma_centred.{0}
        exact ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr hMASC,
          fun h => hNotCH (satisfies_chSentence_iff.mp h),
          satisfies_continuumEqAleph2Sentence_iff.mpr hC2⟩))
    (by
      obtain ⟨M, hST, hMASC, hNotCH, hC2, _⟩ := exists_ctm_model7a_st_ma_sigma_centred.{0}
      exact ⟨M, satisfies_existsBinarySouslinTreeSentence_iff.mpr hST,
        satisfies_martinAxiomSigmaCentredSentence_iff.mpr hMASC,
        fun h => hNotCH (satisfies_chSentence_iff.mp h),
        satisfies_continuumEqAleph2Sentence_iff.mpr hC2⟩)

end TopologyByExample.Forcing
