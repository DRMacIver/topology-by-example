/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.OffCoordinate
public import TopologyByExample.Forcing.ProperIteration.Master
import all TopologyByExample.Forcing.ProperIteration.Master
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.Splice

/-!
# The master theorem for one pair of submodels

The master theorem for a frame of isomorphic submodels holds if all iterands are proper and satisfy
the isomorphism condition for the liftings of the given isomorphism only.

The successor step adapts the corresponding step for proper iterations written by Gemini
(Google's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)}
  {θ N₁ N₂ h i j : ZFSet.{u}}

/-- The iterands at the stages of `N₁` below `i` satisfy the isomorphism condition for the liftings
of `h` to the generic extensions of `N₁` and `N₂`. -/
def LiftsPic (spec : CSIterSpec M (aleph2In M.carrier)) (θ N₁ N₂ h i : ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ aleph2In M.carrier), γ ∈ i → γ ∈ N₁ → ∀ q,
    IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) N₁ q →
    ∀ G (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) G), q ∈ G →
    ∀ g', IsoPair (M.extend _ hG).carrier θ
      (genericSubmodel (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) N₁ G)
      (genericSubmodel (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) N₂ G) g' →
    (∀ σ ∈ N₁, IsName (csIterP M spec γ) σ → apply g' (val G σ) = val G (apply h σ)) →
      PicFor ((csIterStageQ M spec hγ).eval hG) θ
        (genericSubmodel (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) N₁ G) g'

namespace Frame

variable (F : Frame spec θ N₁ N₂ h i j)

include F

/-- The successor step for conditions moving the generic filters. -/
private theorem succ_step_of_lifts (hprop : CSIterAllProper M spec)
    (hL : LiftsPic spec θ N₁ N₂ h i) {W γ : ZFSet.{u}}
    (hW : ∀ β r, ZFSet.pair β r ∈ W ↔ β ∈ insert i i ∧
      r ∈ csIterP M spec (aleph2In M.carrier) ∧ MovesUpTo spec N₁ h i β r)
    (hγ : γ ∈ aleph2In M.carrier)
    (hγ1In : insert γ γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hγ1i : insert γ γ ∈ insert i i) (hγi : γ ∈ i) (hγN : γ ∈ N₁)
    (hIH : Ext spec θ N₁ W (ZFSet.mem_insert_of_mem _ hγ)) : Ext spec θ N₁ W hγ1In := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
  have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  have hγ1M : insert γ γ ∈ M.carrier := TransitiveModel.insert_mem hγM hγM
  have hγSub : γ ⊆ insert γ γ := fun x hx => ZFSet.mem_insert_of_mem γ hx
  let Pγ := csIterPoset M spec hγIn
  let Pγ1 := csIterPoset M spec hγ1In
  let Qγ := csIterStageQ M spec hγ
  intro β q p_dot hPowγ1H hPγ1N hLeγ1N hβ hβSub hβN hqP hqGen hqW hpN hpName hFM
  have hθM := F.iso.mem
  have hθReg := F.iso.regular
  have h1θ := F.iso.large
  have hEl := F.iso.left
  have hWθ := F.iso.omega
  by_cases hβEq : β = insert γ γ
  · subst hβEq
    have hqRestr : restrict q (insert γ γ) = q := by
      have hqS := (mem_csIterP spec hγ1In).mp hqP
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
      · exact (csIter_isOrdinal spec hβ).isTransitive γ (hEq ▸ hx) hzγ
    · exact hxγ
  obtain ⟨hPγN, hLeγN, hPowγH⟩ :=
    csIter_reflect_stage spec hθM hθReg hγ1In hPowγ1H hEl hPγ1N hLeγ1N hγIn hγSub hγN
  obtain ⟨h2PN, h2LeN, hPow2H⟩ := csIter_reflect_twoStep spec hθM hθReg hWθ hγ1In hPowγ1H hEl
    hPγ1N hLeγ1N (ZFSet.mem_insert γ γ) hγN
  obtain ⟨p_dot', hp'N₁, hp'Name, hp'Val⟩ := csIter_restrict_name_in_submodel spec hθM hθReg hWθ
    hγ1In hPowγ1H hEl hPγ1N hLeγ1N hβ hβSub hβN hγN hpN hpName
  have hFM' : CSIterForcesMemP M spec hβ hγIn q p_dot' := fun G hG hqG => by
    obtain ⟨hvP, hvR⟩ := hFM G hG hqG
    rw [hp'Val G hG hvP, restrict_restrict_of_subset hβγ]
    exact ⟨csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hvP, hvR⟩
  obtain ⟨r₀, hr₀P, hr₀R, hr₀Gen, hr₀W, hr₀CL⟩ := hIH hPowγH hPγN hLeγN hβ hβγ hβN
    hqP hqGen hqW hp'N₁ hp'Name hFM'
  have hr₀Force : ∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G →
      let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
      val Gβ p_dot ∈ Pγ1.P ∧ restrict (val Gβ p_dot) γ ∈ G := by
    intro G hG hr₀G
    let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
    have hGβ : IsGeneric (csIterPoset M spec hβ) Gβ := csIter_generic_restrict spec hβ hγIn hβγ hG
    have hqGβ : q ∈ Gβ := ⟨hqP, hr₀R ▸ hG.upward hr₀G
      (csIterP_mono spec (csIter_mem_M spec hβ) hγM hβγ
        (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) (csIter_mem_M spec hβ) hγM hr₀P))
      (csIter_le_restrict_self spec hβ hγIn hβγ hr₀P)⟩
    have hvP := (hFM Gβ hGβ hqGβ).1
    have hv'G := csIter_forces_mem_G_of_coord_le spec hβ hγIn hβγ hr₀P
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp'N₁)).1 hp'Name
      (hr₀R.symm ▸ hFM') hr₀CL hG hr₀G
    rw [hp'Val Gβ hGβ hvP] at hv'G
    exact ⟨hvP, hv'G⟩
  obtain ⟨τ₀, hτ₀B, hr₀τ₀Mem, hτ₀NG, hτ₀Eq⟩ := csIter_succ_coord_name spec hθM hθReg hWθ hγ hγ1In
    hPowγ1H hEl hPγ1N hLeγ1N hγN hβ hβγ hβN hr₀P hr₀Gen hpN hpName hr₀Force
  have hr₀M := ((hW _ _).mp hr₀W).2.2
  have hr₀S := (mem_csIterP spec hγIn).mp hr₀P
  have hr₀γ : restrict r₀ γ = r₀ := CSIter.restrict_self hr₀S.2.1 hr₀S.2.2.1
  obtain ⟨hhP, hhL⟩ := F.fix_stage hγi hγN
  have hγN₂ := F.mem₂ hγi hγN
  obtain ⟨h2PN₂, h2LeN₂, -⟩ := csIter_reflect_twoStep spec hθM hθReg hWθ (ZFSet.mem_insert _ _)
    F.pow F.iso.right F.poset₂ F.order₂ hγ hγN₂
  have hMv : Moves Pγ N₁ h r₀ := by
    have := hr₀M γ hγ hγi hγN fun _ hx ↦ hx
    rwa [hr₀γ] at this
  obtain ⟨τ, hτB, hr₀τMem, hr₀τLe, hr₀τGen, hτM⟩ := exists_coord_of_lift M Pγ Qγ F.iso rfl
    hPow2H hPγN hLeγN hhP hhL h2PN h2LeN (F.fix _ h2PN h2PN₂) (F.fix _ h2LeN h2LeN₂)
    (csIter_isProper_of_shelahIH spec hγIn
      (csIter_shelah_extension spec hprop hγIn))
    hr₀Gen hMv hτ₀B hτ₀NG hr₀τ₀Mem (hL γ hγ hγi hγN r₀ hr₀Gen)
  have hPairMem : ZFSet.pair r₀ τ ∈ twoStepP M Pγ Qγ := mem_twoStepP.mpr ⟨hr₀P, hτB, hr₀τMem⟩
  obtain ⟨hrP, hrRestrγ, hrAppγ⟩ := csIter_succ_insert spec hγ hγ1In hPairMem
  let r := insert (ZFSet.pair γ τ) r₀
  have hrRestrβ : restrict r β = q := by rw [← restrict_restrict_of_subset hβγ, hrRestrγ, hr₀R]
  have hrGen : IsNGenericIn M.carrier Pγ1 N₁ r :=
    csIter_succ_isNGeneric_of_twoStep spec hθM hθReg hWθ hγ hγ1In hEl hγN h2PN hPairMem hr₀τGen
  have hrCL : CSIterCoordLe M spec hβ hγ1In r p_dot := by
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
    · have hδSub : δ ⊆ γ := (spec.κ_ord.mem hγ).isTransitive δ hδγ
      have hrδEq : restrict r δ = restrict r₀ δ := by
        rw [← restrict_restrict_of_subset hδSub, hrRestrγ]
      rw [hrδEq] at hrδK
      have hβSubδ : β ⊆ δ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec hβ)
          ((spec.κ_ord.mem hγ).mem hδγ) with h | rfl | h
        · exact ((spec.κ_ord.mem hγ).mem hδγ).isTransitive β h
        · exact fun _ hx => hx
        · exact (hδβ h).elim
      let Kβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ K }
      have hKβ : IsGeneric (csIterPoset M spec hβ) Kβ := csIter_generic_restrict spec hβ _ hβSubδ hK
      have hqKβ : q ∈ Kβ := by
        have hr₀δR : restrict (restrict r₀ δ) β = q := by
          rw [restrict_restrict_of_subset hβSubδ, hr₀R]
        exact ⟨hqP, hr₀δR ▸ hK.upward hrδK (csIterP_mono spec (csIter_mem_M spec hβ)
          (hTrans hγM hδγ) hβSubδ (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ)
            (csIter_mem_M spec hβ) (hTrans hγM hδγ) (hK.subset hrδK)))
          (csIter_le_restrict_self spec hβ _ hβSubδ (hK.subset hrδK))⟩
      have hvP := (hFM Kβ hKβ hqKβ).1
      have hδd' : δ ∈ dom (val Kβ p_dot') := by
        rw [hp'Val Kβ hKβ hvP]
        obtain ⟨valδ, hδv⟩ := mem_dom.mp hδd
        exact mem_dom.mpr ⟨valδ, mem_restrict.mpr ⟨hδv, δ, hδγ, valδ, rfl⟩⟩
      obtain ⟨hδr₀, hLeδ⟩ := hr₀CL δ hδγ hδβ K hK hrδK hδd'
      have hAppR : apply r δ = apply r₀ δ := apply_eq_of_mem ((mem_csIterP spec hγ1In).mp hrP).2.1
        (ZFSet.mem_insert_of_mem _ (pair_apply_mem ((mem_csIterP spec hγIn).mp hr₀P).2.1 hδr₀))
      have hAppV : apply (val Kβ p_dot') δ = apply (val Kβ p_dot) δ := by
        rw [hp'Val Kβ hKβ hvP]
        exact apply_eq_of_mem ((mem_csIterP spec hγIn).mp
          (csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hvP)).2.1
          (mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP spec hγ1In).mp hvP).2.1 hδd,
            δ, hδγ, apply (val Kβ p_dot) δ, rfl⟩)
      refine ⟨by obtain ⟨v, hv⟩ := mem_dom.mp hδr₀
                 exact mem_dom.mpr ⟨v, ZFSet.mem_insert_of_mem _ hv⟩, ?_⟩
      rw [hAppR, ← hAppV]; exact hLeδ
  have hr2 := csIterP_mono spec hγ1M aleph2In_mem (csIter_subset_kappa spec hγ1In) hrP
  have hγr : MovesUpTo spec N₁ h i γ r := by
    intro δ hδ hδi hδN hs
    rw [← restrict_restrict_of_subset hs, hrRestrγ]
    exact hr₀M δ hδ hδi hδN hs
  have hmoves : MovesUpTo spec N₁ h i (insert γ γ) r := by
    intro δ hδ hδi hδN hs
    by_cases hsγ : δ ⊆ γ
    · exact hγr δ hδ hδi hδN hsγ
    obtain rfl : δ = insert γ γ := by
      refine ZFSet.ext fun x ↦ ⟨fun hx ↦ hs hx, fun hx ↦ ?_⟩
      have hγδ : γ ∈ δ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (spec.κ_ord.mem hγ) (spec.κ_ord.mem hδ)
          with h | rfl | h
        · exact h
        · exact (hsγ fun _ hx ↦ hx).elim
        · exact (hsγ ((spec.κ_ord.mem hγ).isTransitive _ h)).elim
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hγδ
      · exact (spec.κ_ord.mem hδ).isTransitive _ hγδ hx
    have hrS := (mem_csIterP spec hγ1In).mp hrP
    rw [CSIter.restrict_self hrS.2.1 hrS.2.2.1]
    refine F.moves_of_coord hδi hδN hrP fun ε hε hεγ hεN ↦ ?_
    rcases ZFSet.mem_insert_iff.mp hεγ with rfl | hεγ
    · refine .inr ⟨mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩, fun K hK hrK σ hσ hn hσP v hv hvσ ↦ ?_⟩
      rw [hrRestrγ] at hrK
      rw [hrAppγ] at hv
      exact hτM K hK hrK σ hσ hn hσP v hv hvσ
    · refine .inl fun δ hδ hδi hδN hsδ ↦ hγr δ hδ hδi hδN fun x hx ↦ ?_
      rcases ZFSet.mem_insert_iff.mp (hsδ hx) with rfl | hx
      · exact hεγ
      · exact (spec.κ_ord.mem hγ).isTransitive _ hεγ hx
  exact ⟨r, hrP, hrRestrβ, hrGen, (hW _ _).mpr ⟨hγ1i, hr2, hmoves⟩, hrCL⟩

/-- **The master theorem.** If all iterands are proper and satisfy the isomorphism condition for
the lifted isomorphisms, every condition of the first submodel at a stage `α ∈ N₁` up to `i` has a
generic extension which moves the generic filters at all stages of `N₁` below `i` and up to `α`. -/
theorem exists_master_of_lifts (hprop : CSIterAllProper M spec)
    (hL : LiftsPic spec θ N₁ N₂ h i) {α p : ZFSet.{u}} (hα : α ∈ insert i i) (hαN : α ∈ N₁)
    (hα2 : α ∈ aleph2In M.carrier) (hp : p ∈ csIterP M spec α) (hpN : p ∈ N₁) :
    ∃ r, (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα2)).Le r p ∧
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα2)) N₁ r ∧
      MovesUpTo spec N₁ h i α r := by
  have := M.model
  obtain ⟨W, hWM, hW⟩ := F.exists_moving
  have hω := isOrdinal_aleph2In (M := M.carrier)
  have hiS : ZFSet.IsOrdinal (insert i i) := ZFSet.isOrdinal_succ F.ord_i
  have hle {β} (hβ : β ∈ insert i i) : β ⊆ i := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβ
    · exact hx
    · exact F.ord_i.isTransitive _ hβ hx
  have hmem {β} (hβ : β ∈ aleph2In M.carrier) (hs : β ⊆ i) : β ∈ insert i i := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hω.mem hβ) F.ord_i with h | rfl | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  have hκ {β} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (hs : β ⊆ i) :
      β ∈ aleph2In M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβ
    · exact (ZFSet.mem_irrefl _ (hs F.left)).elim
    · exact hβ
  have hext : Ext spec θ N₁ W (ZFSet.mem_insert_of_mem _ hα2) :=
    extension spec (W := W) (δ := i) F.iso.mem F.iso.regular F.iso.large F.iso.left hWM
    (fun γ hγ hγ1 hs hγN hE ↦ F.succ_step_of_lifts hprop hL hW hγ hγ1 (hmem (hκ hγ1 hs) hs)
      (hs (ZFSet.mem_insert _ _)) hγN hE)
    (fun α hα hs hαN hl r hr H ↦ by
      have hα2 := hκ hα hs
      have hαM : α ∈ M.carrier := trans aleph2In_mem hα2
      have hb {γ} (hγN : γ ∈ N₁) (hγα : γ ∈ α) : MovesUpTo spec N₁ h i γ r := by
        obtain ⟨β, -, hβα, hγβ, hβW⟩ := H γ hγN hγα
        intro δ hδ hδi hδN hsδ
        have hsβ : δ ⊆ β := fun x hx ↦
          ((hω.mem hα2).mem hβα).isTransitive _ hγβ (hsδ hx)
        rw [← restrict_restrict_of_subset hsβ]
        exact ((hW _ _).mp hβW).2.2 δ hδ hδi hδN hsβ
      refine (hW _ _).mpr ⟨hmem hα2 hs, csIterP_mono spec hαM aleph2In_mem
        (hω.isTransitive _ hα2) hr, fun γ hγ hγi hγN hγs ↦ ?_⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous (hω.mem hγ) (hω.mem hα2) with hγα | rfl | h'
      · exact hb hγN hγα γ hγ hγi hγN fun _ hx ↦ hx
      · have hrS := (mem_csIterP spec hα).mp hr
        rw [CSIter.restrict_self hrS.2.1 hrS.2.2.1]
        exact F.moves_of_coord hγi hγN hr fun δ hδ hδα hδN ↦ .inl
          (hb (F.succ_mem (hs hδα) hδN).2 (hl δ hδα))
      · exact (ZFSet.mem_irrefl _ (hγs h')).elim)
    (ZFSet.mem_insert_of_mem _ hα2) (hle hα) hαN
  obtain ⟨hPN, hLN, hpow⟩ := F.stage₁ (ZFSet.mem_insert_of_mem _ hα2) hαN
  have h0 : ZFSet.pair ∅ ∅ ∈ W := by
    have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier :=
      hω.isTransitive _ aleph1In_mem_aleph2In (isOrdinal_aleph1In.isTransitive _
        omega_mem_aleph1In ZFSet.omega_zero)
    have h0P := empty_mem_csIterP spec (α := aleph2In M.carrier) aleph2In_mem
    refine (hW _ _).mpr ⟨hmem h02 (ZFSet.empty_subset _), h0P, fun γ hγ _ _ hs ↦ ?_⟩
    obtain rfl : γ = ∅ := (ZFSet.eq_empty γ).mpr fun x hx ↦ ZFSet.notMem_empty x (hs hx)
    intro a ha haP v hv hva
    have hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
    have hemp {u} (hu : u ∈ csIterP M spec ∅) : u = ∅ := by
      have huS := (mem_csIterP spec hγIn).mp hu
      refine (ZFSet.eq_empty u).mpr fun z hz ↦ ?_
      obtain ⟨γ, v, rfl⟩ := huS.2.1.1 z hz
      exact ZFSet.notMem_empty γ (huS.2.2.1 (mem_dom.mpr ⟨v, hz⟩))
    have hN0 := hemp haP
    subst hN0
    have hc : (∅ : ZFSet.{u}) ∈ heredCardLtIn M.carrier (aleph1In M.carrier) :=
      heredCardLtIn_isTransitive aleph1In_mem isCardinalIn_aleph1In _
        (omega_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In)
        ZFSet.omega_zero
    rwa [F.iso.fix ha hc]
  obtain ⟨r, hrp, hrg, hrW⟩ := hext.exists_le F.iso.mem F.iso.regular F.iso.large F.iso.left
    hpow hPN hLN h0 hp hpN
  exact ⟨r, hrp, hrg, ((hW _ _).mp hrW).2.2⟩

/-- At a stage below `i` there is a condition which is generic for both submodels and forces the
isomorphism to respect the generic filter. -/
theorem exists_agree_of_lifts {α p : ZFSet.{u}} (hprop : CSIterAllProper M spec)
    (hL : LiftsPic spec θ N₁ N₂ h i)
    (hα : α ∈ aleph2In M.carrier) (hαi : α ∈ i) (hα₁ : α ∈ N₁) (hp : p ∈ csIterP M spec α)
    (hp₁ : p ∈ N₁) :
    ∃ r, (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)).Le r p ∧
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) N₁ r ∧
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) N₂ r ∧
      ∀ K, IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) K → r ∈ K →
        ∀ a ∈ N₁, a ∈ csIterP M spec α → (a ∈ K ↔ apply h a ∈ K) := by
  have := M.model
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let P := csIterPoset M spec hα'
  obtain ⟨r, hr, hg, hm⟩ := F.exists_master_of_lifts hprop hL
    (ZFSet.mem_insert_of_mem _ hαi) hα₁ hα hp hp₁
  have hS₁ := F.stage₁ hα' hα₁
  have hf := F.fix_stage hαi hα₁
  have hrS := (mem_csIterP spec hα').mp hr.mem_left
  have hmv : Moves P N₁ h (restrict r α) := hm α hα hαi hα₁ fun _ h ↦ h
  rw [CSIter.restrict_self hrS.2.1 hrS.2.2.1] at hmv
  have h2 : IsNGenericIn M.carrier P N₂ r :=
    generic_right (Q := P) F.iso hS₁.1 hS₁.2.1 hf.1 hf.2 hg hmv
  refine ⟨r, hr, hg, h2, fun K hK hrK a ha haP ↦ ?_⟩
  have e₁ : P.P ∈ N₁ := hS₁.1
  have e₂ : P.le ∈ N₁ := hS₁.2.1
  have e₃ : apply h P.le = P.le := hf.2
  exact agree_of_moves (Q := P) (q := r) (G := K) F.iso e₁ e₂ e₃ hg hmv hK hrK a haP ha

end Frame

end TopologyByExample.Forcing.ProperIteration
