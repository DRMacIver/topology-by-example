/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSymmetry.Bounds
public import TopologyByExample.Forcing.CaptureModels.Ready
public import TopologyByExample.Forcing.CaptureSchedule.Realised
import TopologyByExample.Forcing.Examples.SigmaCentredPart1
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.CapturePatterns.Chain
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.CaptureStart.Prepared

/-!
# Factoring the symmetric preparation into tokens, discrete slots, and the prediction plan

Over any ground model satisfying CH, diamond, and `2^ℵ₁ > ℵ₂` (`PowerBase`), a generic
for `symPrep M.carrier κ hκ` (`κ = ω₂^M`) splits into:
1. A generic `G_tok` on `Add(ω₁, κ)`, producing an extension `M_tok` with CH, diamond,
   unchanged `ω₁, ω₂, ω₃`, and `ω₃ ↪ P(ω₁)`, plus an equivariant token bijection
   `tok : κ ↔ tokSet ⊆ P(ω₁)`.
2. A generic `G_prep` on `prep^{M_tok}(κ) = prep^M(κ)`, giving the coherent pattern
   system `S` on `κ` with `HasCCC (S.poset κ)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal CaptureStart
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {κ : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A ground model hypothesis for the large-power Souslin-hypothesis models:
CH, `⋄`, and `2^ℵ₁ > ℵ₂`. -/
structure PowerBase (M : CTM.{u}) : Prop where
  /-- The continuum hypothesis holds. -/
  ch : CHIn M.carrier
  /-- Jensen's diamond holds. -/
  diamond : DiamondIn M.carrier
  /-- `2^ℵ₁` is strictly larger than `ℵ₂`. -/
  large : ¬ HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)

/-- From `¬ (P(ω₁) ↪ ω₂)` we obtain `ω₃ ↪ P(ω₁)`. -/
theorem PowerBase.aleph3_inj (h : PowerBase M) :
    HasInjectionIn M.carrier (alephNatIn M.carrier 3)
      (powersetIn M.carrier (aleph1In M.carrier)) :=
  hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem aleph1In_mem)
    aleph2In_mem h.large

/-- Existence of a countable transitive model satisfying `PowerBase`. -/
theorem exists_powerBase : ∃ M : CTM.{u}, PowerBase M := by
  obtain ⟨N, hc⟩ := exists_ctm_ch_constructible.{u}
  have h₃ := alephNatIn_mem (M := N.carrier) 3
  let Q := addOmega1Poset N.carrier _ h₃
  obtain ⟨H, hH, -⟩ := exists_generic N Q Q.one_mem_P
  let M := N.extend Q hH
  have hcl := addOmega1Poset_isCountablyClosed h₃
  have hcc := addOmega1Poset_aleph2_cc_of_ch hc h₃
  have h3 : alephNatIn M.carrier 3 = alephNatIn N.carrier 3 :=
    aleph2CC_and_countablyClosed_preserves_alephNat N Q hcl hcc hH 3
  have hd := addOmega1Poset_forces_diamondIn N h₃
    (omega_subset_alephNatIn 3 ZFSet.omega_zero) hH
  have hlarge : ¬ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier) := fun hinj ↦ by
    have hinj3 : HasInjectionIn M.carrier (alephNatIn M.carrier 3)
        (powersetIn M.carrier (aleph1In M.carrier)) := by
      rw [h3]
      exact addOmega1Poset_adds_kappa_subsets N h₃ hH
    have hcomp := hasInjectionIn_trans (alephNatIn_mem 3)
      (powersetIn_mem aleph1In_mem) aleph2In_mem hinj3 hinj
    exact not_hasInjectionIn_cardSuccIn (M := M.carrier) aleph2In_mem hcomp
  exact ⟨M, ⟨diamondIn_implies_chIn hd, hd, hlarge⟩⟩

/-- Adding no new countable subsets preserves `prep D false` literally. -/
theorem prep_eq_of_noNew {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {D : ZFSet.{u}} (hDV : D ∈ V) (hsub : V ⊆ W)
    (hno : ∀ A ∈ V, ∀ X ∈ W, X ⊆ A → IsCountableIn W X → X ∈ V) :
    let hDW : D ∈ W := hsub hDV
    prep hDW false = (prep hDV false).lift (N := W) hsub := by
  have hno_c (A : ZFSet.{u}) (hAV : A ∈ V) (X : ZFSet.{u}) (hXW : X ∈ W) (hXA : X ⊆ A)
      (hcW : IsCountableIn W X) : IsCountableIn V X := by
    have hXV := hno A hAV X hXW hXA hcW
    rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x₀, hx₀⟩
    · exact isCountableIn_empty
    · obtain ⟨f, hfW, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hXW omega_mem hx₀ hcW
      have hf_sub : f ⊆ ZFSet.prod ZFSet.omega A := fun z hz ↦ by
        obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfs.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hXA hx⟩
      have hf_cnt : IsCountableIn W f := by
        let g := ZFSet.pairSep (fun z n ↦ ∃ x ∈ X, z = ZFSet.pair n x) f ZFSet.omega
        have hgm : g ∈ W := pairSep_mem (by zfdef) hfW omega_mem
        refine isCountableIn_of_hasInjectionIn hfW omega_mem ⟨g, hgm, ?_⟩
          (hasInjectionIn_refl omega_mem)
        refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ n _ h₁ h₂ ↦ ?_⟩
        · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfs.1.1 hz)
          refine ⟨n, Filling.pair_mem_pairSep.mpr ⟨hz, hn, x, hx, rfl⟩, fun m hm ↦ ?_⟩
          obtain ⟨x', -, he⟩ := (Filling.pair_mem_pairSep.mp hm).2.2
          exact (ZFSet.pair_inj.mp he).1.symm
        · obtain ⟨x₁, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
          obtain ⟨x₂, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
          have hn := (ZFSet.pair_mem_prod.mp (hfs.1.1 hz₁)).1
          have he := (hfs.1.2 n hn).choose_spec.2
          exact congrArg (ZFSet.pair n) ((he x₁ hz₁).trans (he x₂ hz₂).symm)
      have hfV := hno (ZFSet.prod ZFSet.omega A) (prod_mem omega_mem hAV) f hfW hf_sub hf_cnt
      exact hasInjectionIn_of_hasSurjectionIn hXV omega_mem ⟨f, hfV, hfs⟩
  have h_ass_eq : assignments W D false = assignments V D false := by
    ext s
    rw [mem_assignments (hsub hDV), mem_assignments hDV]
    constructor
    · rintro ⟨hsm, hss, hsf, hsc⟩
      have hd_sub : dom s ⊆ D := fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact (ZFSet.pair_mem_prod.mp (hss hy)).1
      have hscV : IsCountableIn V (dom s) := hno_c D hDV (dom s) (dom_mem hsm) hd_sub hsc
      have hs_cnt : IsCountableIn W s := by
        let g := ZFSet.pairSep (fun z x ↦ ∃ y ∈ ZFSet.omega, z = ZFSet.pair x y) s (dom s)
        have hgm : g ∈ W := pairSep_mem (by zfdef) hsm (dom_mem hsm)
        refine isCountableIn_of_hasInjectionIn hsm (dom_mem hsm) ⟨g, hgm, ?_⟩ hsc
        refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ x _ h₁ h₂ ↦ ?_⟩
        · obtain ⟨x, y, rfl⟩ := hsf.1 z hz
          have hy := (ZFSet.pair_mem_prod.mp (hss hz)).2
          refine ⟨x, Filling.pair_mem_pairSep.mpr ⟨hz, mem_dom.mpr ⟨y, hz⟩, y, hy, rfl⟩,
            fun x' hx' ↦ ?_⟩
          obtain ⟨y', -, he⟩ := (Filling.pair_mem_pairSep.mp hx').2.2
          exact (ZFSet.pair_inj.mp he).1.symm
        · obtain ⟨y₁, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
          obtain ⟨y₂, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
          exact congrArg (ZFSet.pair x) (hsf.2 x y₁ y₂ hz₁ hz₂)
      exact ⟨hno _ (prod_mem hDV omega_mem) s hsm hss hs_cnt, hss, hsf, hscV⟩
    · rintro ⟨hsm, hss, hsf, hsc⟩
      exact ⟨hsub hsm, hss, hsf, ⟨hsc.choose, hsub hsc.choose_spec.1, hsc.choose_spec.2⟩⟩
  have hP_eq : families W D false = families V D false := by
    ext a
    rw [mem_families (hsub hDV), mem_families hDV, h_ass_eq]
    constructor
    · rintro ⟨ham, has, hac, hcoh⟩
      exact ⟨hno _ (assignments_mem hDV) a ham has hac, has,
        hno_c _ (assignments_mem hDV) a ham has hac, hcoh⟩
    · rintro ⟨ham, has, hac, hcoh⟩
      exact ⟨hsub ham, has, ⟨hac.choose, hsub hac.choose_spec.1, hac.choose_spec.2⟩, hcoh⟩
  have hL_eq : (prep (hsub hDV) false).le = ((prep hDV false).lift (N := W) hsub).le := by
    ext z
    simp only [prep, extensions, ForcingPoset.lift, ZFSet.mem_pairSep, hP_eq]
  have hP' : (prep (hsub hDV) false).P = ((prep hDV false).lift (N := W) hsub).P := hP_eq
  have h1 : (prep (hsub hDV) false).one = ((prep hDV false).lift (N := W) hsub).one := rfl
  dsimp only
  cases h : prep (hsub hDV) false
  cases h' : (prep hDV false).lift (N := W) hsub
  simp only [h, h'] at hP' hL_eq h1
  subst hP'; subst hL_eq; subst h1
  rfl

/-- Swap the factors of a product generic. -/
theorem swap_prod_generic {P Q : ForcingPoset M.carrier}
    (hG : IsGeneric (prodPoset P Q) G) :
    let G₁ := (prodInl P Q).preimage G
    let G₂ := (prodInr P Q).preimage G
    ∃ hswap : IsGeneric (prodPoset Q P) (joint G₂ G₁),
      (M.extend (prodPoset Q P) hswap).carrier = (M.extend (prodPoset P Q) hG).carrier := by
  let G₁ := (prodInl P Q).preimage G
  let G₂ := (prodInr P Q).preimage G
  obtain ⟨h₁, h₂, hsplit⟩ := prod_generic_split hG
  have hswap : IsGeneric (prodPoset Q P) (joint G₂ G₁) := by
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · rintro z ⟨q, hq, p, hp, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨h₂.subset hq, h₁.subset hp⟩
    · exact mem_joint.mpr ⟨h₂.one_mem, h₁.one_mem⟩
    · rintro x y ⟨q₁, hq₁, p₁, hp₁, rfl⟩ hy hle
      obtain ⟨q₂, hq₂, p₂, hp₂, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨hlq, hlp⟩ := prodPoset_le_iff.mp hle
      exact mem_joint.mpr ⟨h₂.upward hq₁ hq₂ hlq, h₁.upward hp₁ hp₂ hlp⟩
    · rintro x y ⟨q₁, hq₁, p₁, hp₁, rfl⟩ ⟨q₂, hq₂, p₂, hp₂, rfl⟩
      obtain ⟨q, hq, hq1, hq2⟩ := h₂.directed hq₁ hq₂
      obtain ⟨p, hp, hp1, hp2⟩ := h₁.directed hp₁ hp₂
      exact ⟨ZFSet.pair q p, mem_joint.mpr ⟨hq, hp⟩,
        prodPoset_le_iff.mpr ⟨hq1, hp1⟩, prodPoset_le_iff.mpr ⟨hq2, hp2⟩⟩
    · intro D hDm hDd
      let D' := ZFSet.sep (fun z ↦ ZFSet.pair (snd z) (fst z) ∈ D) (ZFSet.prod P.P Q.P)
      have hD'm : D' ∈ M.carrier := by
        have hd : Definable1 M.carrier (fun z ↦ ∃ a ∈ M.carrier, a = snd z ∧
            ∃ b ∈ M.carrier, b = fst z ∧ ZFSet.pair a b ∈ D) := by
          zfdef [definable_fst (V := M.carrier), definable_snd (V := M.carrier)]
        have heq : D' = ZFSet.sep (fun z ↦ ∃ a ∈ M.carrier, a = snd z ∧
            ∃ b ∈ M.carrier, b = fst z ∧ ZFSet.pair a b ∈ D) (ZFSet.prod P.P Q.P) := by
          ext z; rw [ZFSet.mem_sep, ZFSet.mem_sep]
          refine and_congr_right fun hz ↦ ?_
          have hzM := TransitiveModel.trans (prod_mem P.P_mem Q.P_mem) hz
          constructor
          · exact fun h ↦ ⟨snd z, snd_mem hzM, rfl, fst z, fst_mem hzM, rfl, h⟩
          · rintro ⟨_, -, rfl, _, -, rfl, h⟩; exact h
        rw [heq]
        exact sep_mem_of_definable hd (prod_mem P.P_mem Q.P_mem)
      have hD'd : (prodPoset P Q).IsDense D' := fun z hz ↦ by
        obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨w, hwD, hwle⟩ := hDd (ZFSet.pair q p) (ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩)
        obtain ⟨q', hq', p', hp', rfl⟩ := ZFSet.mem_prod.mp hwle.mem_left
        obtain ⟨hlq, hlp⟩ := prodPoset_le_iff.mp hwle
        refine ⟨ZFSet.pair p' q', ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hq'⟩, by simpa [fst_pair, snd_pair] using hwD⟩,
          prodPoset_le_iff.mpr ⟨hlp, hlq⟩⟩
      obtain ⟨z, hzG, hzD'⟩ := hG.meets_dense D' hD'm hD'd
      obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hzG)
      obtain ⟨hp1, hq2⟩ := (hsplit p q).mp hzG
      exact ⟨ZFSet.pair q p, mem_joint.mpr ⟨hq2, hp1⟩,
        by simpa [fst_pair, snd_pair] using (ZFSet.mem_sep.mp hzD').2⟩
  refine ⟨hswap, Set.Subset.antisymm ?_ ?_⟩
  · let W := (M.extend (prodPoset P Q) hG).carrier
    let htr : TransitiveModel W := (M.extend (prodPoset P Q) hG).model
    have hMW : M.carrier ⊆ W := subset_genericExtension (prodPoset P Q) hG.one_mem
    have hGset : genericSet (prodPoset P Q) G ∈ W :=
      genericSet_mem_genericExtension (prodPoset P Q) hG.toIsFilter
    have hS : genericSet (prodPoset Q P) (joint G₂ G₁) ∈ W := by
      have hd : Definable1 W (fun z ↦
          ∃ w ∈ genericSet (prodPoset P Q) G,
            ∃ a ∈ W, a = snd w ∧ ∃ b ∈ W, b = fst w ∧ z = ZFSet.pair a b) := by
        zfdef [definable_fst (V := W), definable_snd (V := W)]
      have heq : genericSet (prodPoset Q P) (joint G₂ G₁) =
          ZFSet.sep (fun z ↦ ∃ w ∈ genericSet (prodPoset P Q) G,
            ∃ a ∈ W, a = snd w ∧ ∃ b ∈ W, b = fst w ∧ z = ZFSet.pair a b)
            (ZFSet.prod Q.P P.P) := by
        ext z; rw [ZFSet.mem_sep, mem_genericSet hswap.subset]
        constructor
        · rintro ⟨q, hq, p, hp, rfl⟩
          have hwG := (hsplit p q).mpr ⟨hp, hq⟩
          have hwM := hMW (TransitiveModel.trans (M := M.carrier)
            (prod_mem P.P_mem Q.P_mem) (hG.subset hwG))
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨h₂.subset hq, h₁.subset hp⟩, ZFSet.pair p q,
            (mem_genericSet hG.subset).mpr hwG,
            q, by simpa [snd_pair] using snd_mem hwM, (snd_pair p q).symm,
            p, by simpa [fst_pair] using fst_mem hwM, (fst_pair p q).symm, rfl⟩
        · rintro ⟨-, w, hw, a, -, rfl, b, -, rfl, rfl⟩
          have hwG := (mem_genericSet hG.subset).mp hw
          obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hwG)
          simp only [fst_pair, snd_pair]
          obtain ⟨hp, hq⟩ := (hsplit p q).mp hwG
          exact mem_joint.mpr ⟨hq, hp⟩
      rw [heq]
      exact sep_mem_of_definable hd (hMW (prod_mem Q.P_mem P.P_mem))
    exact genericExtension_subset_of_mem _ hswap.subset hMW hS
  · let W := (M.extend (prodPoset Q P) hswap).carrier
    let htr : TransitiveModel W := (M.extend (prodPoset Q P) hswap).model
    have hMW : M.carrier ⊆ W := subset_genericExtension (prodPoset Q P) hswap.one_mem
    have hGset : genericSet (prodPoset Q P) (joint G₂ G₁) ∈ W :=
      genericSet_mem_genericExtension (prodPoset Q P) hswap.toIsFilter
    have hS : genericSet (prodPoset P Q) G ∈ W := by
      have hd : Definable1 W (fun z ↦
          ∃ w ∈ genericSet (prodPoset Q P) (joint G₂ G₁),
            ∃ a ∈ W, a = snd w ∧ ∃ b ∈ W, b = fst w ∧ z = ZFSet.pair a b) := by
        zfdef [definable_fst (V := W), definable_snd (V := W)]
      have heq : genericSet (prodPoset P Q) G =
          ZFSet.sep (fun z ↦ ∃ w ∈ genericSet (prodPoset Q P) (joint G₂ G₁),
            ∃ a ∈ W, a = snd w ∧ ∃ b ∈ W, b = fst w ∧ z = ZFSet.pair a b)
            (ZFSet.prod P.P Q.P) := by
        ext z; rw [ZFSet.mem_sep, mem_genericSet hG.subset]
        constructor
        · intro hz
          obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hz)
          obtain ⟨hp1, hq2⟩ := (hsplit p q).mp hz
          have hwS : ZFSet.pair q p ∈ joint G₂ G₁ := mem_joint.mpr ⟨hq2, hp1⟩
          have hwM := hMW (TransitiveModel.trans (M := M.carrier)
            (prod_mem Q.P_mem P.P_mem) (hswap.subset hwS))
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, ZFSet.pair q p,
            (mem_genericSet hswap.subset).mpr hwS,
            p, by simpa [snd_pair] using snd_mem hwM, (snd_pair q p).symm,
            q, by simpa [fst_pair] using fst_mem hwM, (fst_pair q p).symm, rfl⟩
        · rintro ⟨-, w, hw, a, -, rfl, b, -, rfl, rfl⟩
          have hwS := (mem_genericSet hswap.subset).mp hw
          obtain ⟨q, hq, p, hp, rfl⟩ := hwS
          simp only [fst_pair, snd_pair]
          exact (hsplit p q).mpr ⟨hp, hq⟩
      rw [heq]
      exact sep_mem_of_definable hd (hMW (prod_mem P.P_mem Q.P_mem))
    exact genericExtension_subset_of_mem _ hG.subset hMW hS

/-- Split a `symPrep` generic into `G_tok` first, then `G_prep` over `M_tok`, with
identical extension carrier and `S : System M_prep.carrier κ B false` having ccc. -/
theorem factor_symPrep_tok_first (_hP : PowerBase M)
    {G : Set ZFSet.{u}} (hG : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    let κ := aleph2In M.carrier
    let hκ : κ ∈ M.carrier := aleph2In_mem
    let G_prep := (prodInl (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
    let G_tok := (prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
    ∃ (hGt : IsGeneric (tokPoset M.carrier κ hκ) G_tok),
      let M_tok := M.extend (tokPoset M.carrier κ hκ) hGt
      ∃ (hGp : IsGeneric
          (prep (V := M_tok.carrier) (subset_genericExtension _ hGt.one_mem hκ) false) G_prep),
        (M_tok.extend _ hGp).carrier = (M.extend _ hG).carrier ∧
        DiamondIn M_tok.carrier ∧
        HasCCC (M_tok.extend _ hGp).carrier
          ((generic_system (M := M_tok) hGp).poset
            (subset_genericExtension _ hGp.one_mem
              (subset_genericExtension _ hGt.one_mem hκ))) := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  let P₁ := prep hκ false
  let P₂ := tokPoset M.carrier κ hκ
  let G_prep := (prodInl P₁ P₂).preimage G
  let G_tok := (prodInr P₁ P₂).preimage G
  obtain ⟨hGp₀, hGt, -⟩ := split_symPrep_generic hG
  obtain ⟨hswap, hswap_eq⟩ := swap_prod_generic hG
  have hGp_later := second_generic hGt hGp₀ hswap
  have hje := joint_extension hGt hGp_later
  let htr_t : TransitiveModel (M.extend P₂ hGt).carrier := (M.extend P₂ hGt).model
  have hsub_t : M.carrier ⊆ (M.extend P₂ hGt).carrier := subset_genericExtension P₂ hGt.one_mem
  have hno_t : ∀ A ∈ M.carrier, ∀ Y ∈ (M.extend P₂ hGt).carrier, Y ⊆ A →
      IsCountableIn (M.extend P₂ hGt).carrier Y → Y ∈ M.carrier := fun A hA Y hY hs hc ↦
    (old_countable (addOmega1Poset_isCountablyClosed hκ) hGt hA hY hs hc).1
  have hprep_eq := prep_eq_of_noNew hκ hsub_t hno_t
  have hGp : IsGeneric (prep (hsub_t hκ) false) G_prep := by
    rw [hprep_eq]; exact hGp_later
  have hcarrier : ((M.extend P₂ hGt).extend _ hGp).carrier = (M.extend _ hG).carrier := by
    have heq : ((M.extend P₂ hGt).extend _ hGp).carrier =
        ((M.extend P₂ hGt).extend _ hGp_later).carrier := by
      have hPe : (prep (hsub_t hκ) false).P =
          ((prep hκ false).lift (N := (M.extend P₂ hGt).carrier) hsub_t).P :=
        congrArg ForcingPoset.P hprep_eq
      change genericExtension _ (prep (hsub_t hκ) false).P G_prep =
        genericExtension _ ((prep hκ false).lift (N := (M.extend P₂ hGt).carrier) hsub_t).P G_prep
      rw [hPe]
    rw [heq, ← hje, hswap_eq]
    rfl
  have hd_t : DiamondIn (M.extend P₂ hGt).carrier :=
    addOmega1Poset_forces_diamondIn M hκ
      (isOrdinal_aleph2In.mem_trans ZFSet.omega_zero
        (isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In)) hGt
  let htr_p : TransitiveModel ((M.extend P₂ hGt).extend _ hGp).carrier :=
    ((M.extend P₂ hGt).extend _ hGp).model
  have hccc : HasCCC ((M.extend P₂ hGt).extend _ hGp).carrier
      ((generic_system hGp).poset (subset_genericExtension _ hGp.one_mem (hsub_t hκ))) :=
    poset_ccc hGp _
  exact ⟨hGt, hGp, hcarrier, hd_t, hccc⟩

end TopologyByExample.Forcing.CaptureSymmetry
