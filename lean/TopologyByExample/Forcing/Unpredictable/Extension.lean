/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Coordinate
import all TopologyByExample.Forcing.Iteration.CountableSupport
import all TopologyByExample.Forcing.ProperIteration.Extension
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.Unpredictable.Trace

/-!
# Extending conditions which the twins follow

Let `x` be a stage of a countable support iteration whose iterands satisfy Shelah's isomorphism
condition and are determined, from `x` on, by the models over which they are taken. Let `K` be a
countable elementary submodel and `q` a `K`-generic condition at the stage `x`, such that the
image of a generic filter containing `q` under the given involution contains the same conditions of
`K`. Then `q` extends to a condition of each later stage in `K` with the same property for the
twins at that stage, below a given condition of `K`.

The successor step adapts the successor step of the master theorem for iterations of posets with
the isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit ProperIteration LaverHitting.Successor

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {α b c x γ θ K W p q : ZFSet.{u}}

/-- The successor step. -/
private theorem succ_step (hAll : AllPic S) (hI : Invariant S x) (hx : x ∈ insert κ κ)
    (F : Flip (P S hx)) (H : Model M.carrier θ K)
    (hW : ∀ c (hc : c ∈ insert κ κ) q, ZFSet.pair c q ∈ W ↔
      c ∈ b ∧ x ⊆ c ∧ q ∈ (P S hc).P ∧ Follows S hx F hc K q)
    (hγ : γ ∈ κ) (hγ1In : insert γ γ ∈ insert κ κ) (hγ1b : insert γ γ ∈ b) (hγN : γ ∈ K)
    (hIH : Ext S θ K W (ZFSet.mem_insert_of_mem κ hγ)) : Ext S θ K W hγ1In := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hγIn := ZFSet.mem_insert_of_mem κ hγ
  have hγM : γ ∈ M.carrier := hTrans S.κ_mem hγ
  have hγ1M : insert γ γ ∈ M.carrier := TransitiveModel.insert_mem hγM hγM
  have hγSub : γ ⊆ insert γ γ := fun x hx => ZFSet.mem_insert_of_mem γ hx
  let Pγ := csIterPoset M S hγIn
  let Pγ1 := csIterPoset M S hγ1In
  let Qγ := csIterStageQ M S hγ
  intro β q p_dot hPowγ1H hPγ1N hLeγ1N hβ hβSub hβN hqP hqGen hqW hpN hpName hFM
  have hθM := H.mem
  have hθReg := H.regular
  have h1θ := H.large
  have hEl := H.elem
  have hWθ := H.omega
  by_cases hβEq : β = insert γ γ
  · subst hβEq
    have hqRestr : restrict q (insert γ γ) = q := by
      have hqS := (mem_csIterP S hγ1In).mp hqP
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hz
        exact ⟨hz, δ, hqS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
    exact ⟨q, hqP, hqRestr, hqGen, hqW, fun δ hδ hδNot => (hδNot hδ).elim⟩
  have hβγ : β ⊆ γ := fun x hx => by
    have hx1 := hβSub hx
    rcases ZFSet.mem_insert_iff.mp hx1 with hEq | hxγ
    · exfalso; apply hβEq
      ext z; refine ⟨fun hz => hβSub hz, fun hz => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with hEqZ | hzγ
      · exact hEqZ.symm ▸ hEq ▸ hx
      · exact (csIter_isOrdinal S hβ).isTransitive γ (hEq ▸ hx) hzγ
    · exact hxγ
  obtain ⟨hPγN, hLeγN, hPowγH⟩ :=
    csIter_reflect_stage S hθM hθReg hγ1In hPowγ1H hEl hPγ1N hLeγ1N hγIn hγSub hγN
  obtain ⟨h2PN, h2LeN, hPow2H⟩ := csIter_reflect_twoStep S hθM hθReg hWθ hγ1In hPowγ1H hEl
    hPγ1N hLeγ1N (ZFSet.mem_insert γ γ) hγN
  obtain ⟨p_dot', hp'K, hp'Name, hp'Val⟩ := csIter_restrict_name_in_submodel S hθM hθReg hWθ
    hγ1In hPowγ1H hEl hPγ1N hLeγ1N hβ hβSub hβN hγN hpN hpName
  have hFM' : CSIterForcesMemP M S hβ hγIn q p_dot' := fun G hG hqG => by
    obtain ⟨hvP, hvR⟩ := hFM G hG hqG
    rw [hp'Val G hG hvP, restrict_restrict_of_subset hβγ]
    exact ⟨csIterP_restrict_mem S (S.κ_ord.mem hγ) hγM hγ1M hvP, hvR⟩
  obtain ⟨r₀, hr₀P, hr₀R, hr₀Gen, hr₀W, hr₀CL⟩ := hIH hPowγH hPγN hLeγN hβ hβγ hβN
    hqP hqGen hqW hp'K hp'Name hFM'
  have hr₀Force : ∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G →
      let Gβ := { p | p ∈ (csIterPoset M S hβ).P ∧ p ∈ G }
      val Gβ p_dot ∈ Pγ1.P ∧ restrict (val Gβ p_dot) γ ∈ G := by
    intro G hG hr₀G
    let Gβ := { p | p ∈ (csIterPoset M S hβ).P ∧ p ∈ G }
    have hGβ : IsGeneric (csIterPoset M S hβ) Gβ := csIter_generic_restrict S hβ hγIn hβγ hG
    have hqGβ : q ∈ Gβ := ⟨hqP, hr₀R ▸ hG.upward hr₀G
      (csIterP_mono S (csIter_mem_M S hβ) hγM hβγ
        (csIterP_restrict_mem S (csIter_isOrdinal S hβ) (csIter_mem_M S hβ) hγM hr₀P))
      (csIter_le_restrict_self S hβ hγIn hβγ hr₀P)⟩
    have hvP := (hFM Gβ hGβ hqGβ).1
    have hv'G := csIter_forces_mem_G_of_coord_le S hβ hγIn hβγ hr₀P
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp'K)).1 hp'Name
      (hr₀R.symm ▸ hFM') hr₀CL hG hr₀G
    rw [hp'Val Gβ hGβ hvP] at hv'G
    exact ⟨hvP, hv'G⟩
  obtain ⟨τ₀, hτ₀B, hr₀τ₀Mem, hτ₀NG, hτ₀Eq⟩ := csIter_succ_coord_name S hθM hθReg hWθ hγ hγ1In
    hPowγ1H hEl hPγ1N hLeγ1N hγN hβ hβγ hβN hr₀P hr₀Gen hpN hpName hr₀Force
  obtain ⟨-, hxβ, -, -⟩ := (hW β hβ q).mp hqW
  have hxγ : x ⊆ γ := hxβ.trans hβγ
  obtain ⟨hγb, -, -, hr₀F⟩ := (hW γ hγIn r₀).mp hr₀W
  have hγx : γ ∉ x := fun h ↦ ZFSet.mem_irrefl γ (hxγ h)
  obtain ⟨τ, hτB, hr₀τMem, hr₀τLe, hr₀τGen, hτM⟩ := exists_coord_twin hI hx F H hγ hγ1In hxγ hγN
    hPow2H hPγN hLeγN h2PN h2LeN
    (csIter_isProper_of_shelahIH S hγIn (csIter_shelah_extension S hAll.proper hγIn))
    hr₀Gen hr₀F hτ₀B hτ₀NG hr₀τ₀Mem (fun G hG _ => hAll γ hγ G hG)
  have hPairMem : ZFSet.pair r₀ τ ∈ twoStepP M Pγ Qγ := mem_twoStepP.mpr ⟨hr₀P, hτB, hr₀τMem⟩
  obtain ⟨hrP, hrRestrγ, hrAppγ⟩ := csIter_succ_insert S hγ hγ1In hPairMem
  let r := insert (ZFSet.pair γ τ) r₀
  have hrRestrβ : restrict r β = q := by rw [← restrict_restrict_of_subset hβγ, hrRestrγ, hr₀R]
  have hrGen : IsNGenericIn M.carrier Pγ1 K r :=
    csIter_succ_isNGeneric_of_twoStep S hθM hθReg hWθ hγ hγ1In hEl hγN h2PN hPairMem hr₀τGen
  have hrCL : CSIterCoordLe M S hβ hγ1In r p_dot := by
    intro δ hδ1 hδβ; dsimp only; intro K hK hrδK hδd
    rcases ZFSet.mem_insert_iff.mp hδ1 with hEq | hδγ
    · subst δ; rw [hrRestrγ] at hrδK
      have hrγIn : γ ∈ dom r := mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩
      refine ⟨hrγIn, ?_⟩
      rw [hrAppγ, ← hτ₀Eq K hK hrδK hδd]
      change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
      rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
      exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hτB) (hTrans Qγ.B_mem hτ₀B))
        Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names τ hτB) (Qγ.B_names τ₀ hτ₀B))
        Qγ.Q_le_name).mpr ⟨r₀, hrδK, hr₀τLe⟩
    · have hδSub : δ ⊆ γ := (S.κ_ord.mem hγ).isTransitive δ hδγ
      have hrδEq : restrict r δ = restrict r₀ δ := by
        rw [← restrict_restrict_of_subset hδSub, hrRestrγ]
      rw [hrδEq] at hrδK
      have hβSubδ : β ⊆ δ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S hβ)
          ((S.κ_ord.mem hγ).mem hδγ) with h | rfl | h
        · exact ((S.κ_ord.mem hγ).mem hδγ).isTransitive β h
        · exact fun _ hx => hx
        · exact (hδβ h).elim
      let Kβ := { p | p ∈ (csIterPoset M S hβ).P ∧ p ∈ K }
      have hKβ : IsGeneric (csIterPoset M S hβ) Kβ := csIter_generic_restrict S hβ _ hβSubδ hK
      have hqKβ : q ∈ Kβ := by
        have hr₀δR : restrict (restrict r₀ δ) β = q := by
          rw [restrict_restrict_of_subset hβSubδ, hr₀R]
        exact ⟨hqP, hr₀δR ▸ hK.upward hrδK (csIterP_mono S (csIter_mem_M S hβ)
          (hTrans hγM hδγ) hβSubδ (csIterP_restrict_mem S (csIter_isOrdinal S hβ)
            (csIter_mem_M S hβ) (hTrans hγM hδγ) (hK.subset hrδK)))
          (csIter_le_restrict_self S hβ _ hβSubδ (hK.subset hrδK))⟩
      have hvP := (hFM Kβ hKβ hqKβ).1
      have hδd' : δ ∈ dom (val Kβ p_dot') := by
        rw [hp'Val Kβ hKβ hvP]
        obtain ⟨valδ, hδv⟩ := mem_dom.mp hδd
        exact mem_dom.mpr ⟨valδ, mem_restrict.mpr ⟨hδv, δ, hδγ, valδ, rfl⟩⟩
      obtain ⟨hδr₀, hLeδ⟩ := hr₀CL δ hδγ hδβ K hK hrδK hδd'
      have hAppR : apply r δ = apply r₀ δ := apply_eq_of_mem ((mem_csIterP S hγ1In).mp hrP).2.1
        (ZFSet.mem_insert_of_mem _ (pair_apply_mem ((mem_csIterP S hγIn).mp hr₀P).2.1 hδr₀))
      have hAppV : apply (val Kβ p_dot') δ = apply (val Kβ p_dot) δ := by
        rw [hp'Val Kβ hKβ hvP]
        exact apply_eq_of_mem ((mem_csIterP S hγIn).mp
          (csIterP_restrict_mem S (S.κ_ord.mem hγ) hγM hγ1M hvP)).2.1
          (mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP S hγ1In).mp hvP).2.1 hδd,
            δ, hδγ, apply (val Kβ p_dot) δ, rfl⟩)
      refine ⟨by obtain ⟨v, hv⟩ := mem_dom.mp hδr₀
                 exact mem_dom.mpr ⟨v, ZFSet.mem_insert_of_mem _ hv⟩, ?_⟩
      rw [hAppR, ← hAppV]; exact hLeδ
  refine ⟨r, hrP, hrRestrβ, hrGen, (hW _ hγ1In _).mpr ⟨hγ1b, hxγ.trans hγSub, hrP,
    fun A A' hA hrA p hpK hpA ↦ ?_⟩, hrCL⟩
  have hγs := ZFSet.mem_insert γ γ
  have hpP := hA.left.subset hpA
  have hpS := (mem_csIterP S hγ1In).mp hpP
  have hup := upTo_generic hγIn hγSub hA.left
  obtain ⟨B, hB⟩ := exists_twin hI hx F γ hγIn hxγ _ hup
  obtain rfl := hA.restrict_eq hxγ hγSub hB
  have hr₀G : r₀ ∈ upTo S hγIn A :=
    hrRestrγ ▸ restrict_mem_generic hγIn hγSub hA.left hrA
  obtain ⟨h1, h2⟩ := (mem_succ_iff hγ hA.left hpP).mp hpA
  have hpγK : restrict p γ ∈ K := H.restrict_mem hpK hγN
  refine (mem_succ_iff hγ hA.right hpP).mpr ⟨hr₀F _ _ hB hr₀G _ hpγK h1, fun hd ↦ ?_⟩
  have hrd : γ ∈ dom r := mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩
  have h3 := ((mem_succ_iff hγ hA.left hrP).mp hrA).2 hrd
  have hn := (coord_name hγ1In hγs hpP hd hγIn).2
  rw [hrAppγ, ← val_upTo (hc := hγIn) A (Qγ.B_names τ hτB)] at h3
  have h2 := h2 hd
  rw [← val_upTo (hc := hγIn) A hn] at h2
  rw [← hA.coord γ hγs hγx, ← val_upTo (hc := hγIn) A' hn]
  have hH := coord_generic hγ hA.left
  obtain ⟨v, hv, hv1, hv2⟩ := hH.directed h3 h2
  have hle := hτM _ hup hr₀G _ hB p hpK hpP hd h1 v hv1 hv2
  exact hH.upward hv hle.mem_right hle

/-- The extension property at all stages of the submodel below `b`. -/
private theorem extension (hAll : AllPic S) (hI : Invariant S x) (hx : x ∈ insert κ κ)
    (F : Flip (P S hx)) (H : Model M.carrier θ K) (hb : b ∈ insert κ κ) (hWM : W ∈ M.carrier)
    (hW : ∀ c (hc : c ∈ insert κ κ) q, ZFSet.pair c q ∈ W ↔
      c ∈ b ∧ x ⊆ c ∧ q ∈ (P S hc).P ∧ Follows S hx F hc K q) :
    ∀ α (hα : α ∈ insert κ κ), α ∈ b → α ∈ K → Ext S θ K W hα := by
  have := M.model
  have hbo := csIter_isOrdinal S hb
  refine PartitionForcing.stage_induction ?_ ?_ ?_ S
  · intro h _ _ β q p_dot _ _ _ hβ hβα _ hqP hqGen hqW _ _ _
    obtain rfl : β = ∅ := (ZFSet.eq_empty β).mpr fun z hz ↦ ZFSet.notMem_empty z (hβα hz)
    exact ⟨q, hqP, res_self hqP, hqGen, hqW, fun δ hδ ↦ (ZFSet.notMem_empty δ hδ).elim⟩
  · intro γ hγ hs ih hsb hsK
    have hγK := pred_mem H.mem H.regular H.elem (S.κ_ord.mem hγ) hsK
    intro β q p_dot
    exact succ_step hAll hI hx F H hW hγ hs hsb hγK
      (ih (hbo.isTransitive _ hsb (ZFSet.mem_insert γ γ)) hγK)
  · intro α hα hne hlim ih hαb hαK
    have hαo := csIter_isOrdinal S hα
    intro β q p_dot
    refine limit_step S H.mem H.regular H.large H.elem hWM hα hlim (fun r hr h ↦ ?_)
      fun δ hδ hδK ↦ ih δ hδ _ (hbo.isTransitive α hαb hδ) hδK
    have hr' : ∀ γ ∈ K, γ ∈ α → ∃ β ∈ K, β ∈ α ∧ γ ∈ β ∧ x ⊆ β ∧
        ∀ hβ : β ∈ insert κ κ, Follows S hx F hβ K (restrict r β) := fun γ hγK hγ ↦ by
      obtain ⟨β, hβK, hβ, hγβ, hβW⟩ := h γ hγK hγ
      have hβi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hα hβ)
      obtain ⟨-, h1, -, h2⟩ := (hW β hβi _).mp hβW
      exact ⟨β, hβK, hβ, hγβ, h1, fun _ ↦ h2⟩
    obtain ⟨γ, hγK, hγ⟩ := H.pick hαK ((ZFSet.eq_empty_or_nonempty α).resolve_left hne)
    obtain ⟨β, -, hβ, -, hxβ, -⟩ := hr' γ hγK hγ
    exact (hW α hα r).mpr ⟨hαb, hxβ.trans (hαo.isTransitive β hβ), hr, follows_limit H hI hr'⟩

/-- **Extension of a condition which the twins follow.** -/
theorem exists_follows (hAll : AllPic S) (hI : Invariant S x) (hx : x ∈ insert κ κ)
    (F : Flip (P S hx)) (H : Model M.carrier θ K) (hα : α ∈ κ) {hc : c ∈ insert κ κ}
    (hxc : x ⊆ c) (hcα : c ⊆ α) (hαK : α ∈ K) (hcK : c ∈ K)
    (hpow : powersetIn M.carrier (P S (ZFSet.mem_insert_of_mem κ hα)).P ∈
      heredCardLtIn M.carrier θ)
    (hP : (P S (ZFSet.mem_insert_of_mem κ hα)).P ∈ K)
    (hL : (P S (ZFSet.mem_insert_of_mem κ hα)).le ∈ K)
    (hq : IsNGenericIn M.carrier (P S hc) K q) (hqF : Follows S hx F hc K q)
    (hpK : p ∈ K) (hp : p ∈ (P S (ZFSet.mem_insert_of_mem κ hα)).P)
    (hqp : (P S hc).Le q (restrict p c)) :
    ∃ r ∈ (P S (ZFSet.mem_insert_of_mem κ hα)).P, restrict r c = q ∧
      IsNGenericIn M.carrier (P S (ZFSet.mem_insert_of_mem κ hα)) K r ∧
      Follows S hx F (ZFSet.mem_insert_of_mem κ hα) K r ∧
      ∀ A, IsGeneric (P S (ZFSet.mem_insert_of_mem κ hα)) A → r ∈ A → p ∈ A := by
  have := M.model
  have hαi := ZFSet.mem_insert_of_mem κ hα
  have hκi := ZFSet.mem_insert κ κ
  have hcκ := hcα.trans (S.κ_ord.isTransitive α hα)
  have hcb : c ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S hc) (S.κ_ord.mem hα)
      with h | rfl | h
    · exact S.κ_ord.isTransitive α hα h
    · exact hα
    · exact (ZFSet.mem_irrefl α (hcα h)).elim
  obtain ⟨W, hWM, hW⟩ := exists_follows_set hI hx F hκi (hxc.trans hcκ) H.elem.1
  have h0K : ∅ ∈ K := elemSubmodel_empty_mem H.mem H.regular H.omega H.elem.2.2 ⟨_, hP⟩
  have hck : check ∅ p ∈ K := H.check_mem h0K hpK
  have hcn : IsName (P S hc).P (check ∅ p) := isName_check (P S hc).one_mem_P p
  have hFM : CSIterForcesMemP M S hc hαi q (check ∅ p) := fun G hG hqG ↦ by
    rw [val_check (show (∅ : ZFSet.{u}) ∈ G from hG.one_mem) p]
    exact ⟨hp, hG.upward hqG hqp.mem_right hqp⟩
  obtain ⟨r, hr, hrx, hrg, hrW, hrL⟩ := extension hAll hI hx F H hκi hWM hW α hαi hα hαK
    hpow hP hL hc hcα hcK hq.1 hq ((hW c hc q).mpr ⟨hcb, hxc, hq.1, hqF⟩) hck hcn hFM
  refine ⟨r, hr, hrx, hrg, ((hW α hαi r).mp hrW).2.2.2, fun A hA hrA ↦ ?_⟩
  have h := csIter_forces_mem_G_of_coord_le S hc hαi hcα hr (H.trans hck) hcn (hrx.symm ▸ hFM)
    hrL hA hrA
  rwa [val_check (show ∅ ∈ {p | p ∈ (P S hc).P ∧ p ∈ A} from
    (upTo_generic hc hcα hA).one_mem) p] at h

end TopologyByExample.Forcing.Unpredictable
