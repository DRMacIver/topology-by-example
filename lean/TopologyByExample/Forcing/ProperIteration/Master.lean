/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Extension
public import TopologyByExample.Forcing.ProperIteration.Frame
import TopologyByExample.Forcing.Iteration.Splice

/-!
# Generic conditions moving the generic filters of an iteration

In a frame of isomorphic submodels `N₁`, `N₂` for a countable support iteration whose iterands
satisfy the isomorphism condition, every condition of `N₁` at a stage of `N₁` up to `i` has a
generic extension that moves the generic filters at all stages of `N₁` below `i`. In particular,
an extension of a condition `a ∈ N₁` below `i` is also an extension of `h a` below `i`.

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

/-- The restrictions of `r` to the stages of `N` below `i` and up to `β` move the generic
filters along `h`. -/
def MovesUpTo (spec : CSIterSpec M (aleph2In M.carrier)) (N h i β r : ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ aleph2In M.carrier), γ ∈ i → γ ∈ N → γ ⊆ β →
    Moves (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) N h (restrict r γ)

private def Raw (z g N i h : ZFSet.{u}) : Prop :=
  ∀ β r, z = ZFSet.pair β r → ∀ γ ∈ N, γ ∈ i → (∀ x ∈ γ, x ∈ β) →
    ∀ γ' p, ZFSet.pair γ' p ∈ g → γ' = γ → ∀ A L, p = ZFSet.pair A L → ∀ s ∈ A,
      ((∀ z ∈ s, z ∈ r ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ γ) ∧
        ∀ z ∈ r, (∃ x y, z = ZFSet.pair x y ∧ x ∈ γ) → z ∈ s) →
      ∀ a b, ZFSet.pair a b ∈ h → a ∈ N → a ∈ A → ∀ v ∈ A, ZFSet.pair v s ∈ L →
        ZFSet.pair v a ∈ L → ZFSet.pair v b ∈ L

private theorem raw_formula : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Raw (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  open PureDelta0 in
    exact ball_pair 0 (ball 4 ((mem 0 6).imp ((ball 0 (mem 0 3)).imp (ball_pair_mem 4
      ((eq 1 2).imp (ball_pair 0 (ball 1 (((ball 0 ((mem 0 7).and (bex_pair 0 (mem 1 8)))).and
        (ball 6 ((bex_pair 0 (mem 1 8)).imp (mem 0 1)))).imp (ball_pair_mem 12
          ((mem 1 12).imp ((mem 1 4).imp (ball 4 ((pair_mem 0 3 4).imp
            ((pair_mem 0 2 4).imp (pair_mem 0 1 4)))))))))))))))

private theorem raw_iff (F : Frame spec θ N₁ N₂ h i j) {β r : ZFSet.{u}}
    (hr : r ∈ csIterP M spec (aleph2In M.carrier)) :
    Raw (ZFSet.pair β r) (csIterGraph M spec) N₁ i h ↔ MovesUpTo spec N₁ h i β r := by
  have := M.model
  have hhf := isFunction_of_isFunc F.iso.iso.1.1.1
  have hR {s γ : ZFSet.{u}} : ((∀ z ∈ s, z ∈ r ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ γ) ∧
      ∀ z ∈ r, (∃ x y, z = ZFSet.pair x y ∧ x ∈ γ) → z ∈ s) ↔ s = restrict r γ := by
    constructor
    · rintro ⟨h₁, h₂⟩
      ext z
      rw [mem_restrict]
      exact ⟨fun hz ↦ ⟨(h₁ z hz).1, let ⟨x, y, he, hx⟩ := (h₁ z hz).2; ⟨x, hx, y, he⟩⟩,
        fun ⟨hz, x, hx, y, he⟩ ↦ h₂ z hz ⟨x, y, he, hx⟩⟩
    · rintro rfl
      exact ⟨fun z hz ↦ let ⟨hz, x, hx, y, he⟩ := mem_restrict.mp hz; ⟨hz, x, y, he, hx⟩,
        fun z hz ⟨x, y, he, hx⟩ ↦ mem_restrict.mpr ⟨hz, x, hx, y, he⟩⟩
  constructor
  · intro H γ hγ hγi hγN hs a ha haP v hv hva
    exact H β r rfl γ hγN hγi (fun x hx ↦ hs hx) γ _
      ((pair_mem_wfRecGraph_csIter spec).mpr ⟨ZFSet.mem_insert_of_mem _ hγ, rfl, rfl⟩) rfl
      _ _ rfl _ (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hγ) (trans aleph2In_mem hγ)
        aleph2In_mem hr) (hR.mpr rfl) a _
      (pair_apply_mem hhf ((dom_eq_of_isFunc F.iso.iso.1.1.1).symm ▸ ha)) ha haP v hv.mem_left
      hv hva
  · rintro H _ _ he γ hγN hγi hs _ _ hg rfl A L rfl s hsA hs' a b hab ha haP v _ hv hva
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hg
    obtain rfl := hR.mp hs'
    rw [← apply_eq_of_mem hhf hab]
    exact H _ (F.idx hγi) hγi hγN (fun x hx ↦ hs x hx) a ha haP v hv hva

namespace Frame

variable (F : Frame spec θ N₁ N₂ h i j)

include F

/-- The pairs of a stage up to `i` and a condition which moves the generic filters up to this
stage form a set in the ground model. -/
theorem exists_moving : ∃ W ∈ M.carrier, ∀ β r, ZFSet.pair β r ∈ W ↔
    β ∈ insert i i ∧ r ∈ csIterP M spec (aleph2In M.carrier) ∧ MovesUpTo spec N₁ h i β r := by
  have := M.model
  have hi : i ∈ M.carrier := trans aleph2In_mem F.left
  have hd := raw_formula.toDefinable1 (M := M.carrier) [csIterGraph M spec, N₁, i, h] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [csIterGraph_mem spec, F.iso.left.1, hi, F.iso.map_mem])
  refine ⟨_, sep_mem_of_definable hd (prod_mem (insert_mem hi hi)
    (csIterP_mem spec aleph2In_mem)), fun β r ↦ ?_⟩
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
  exact and_congr_right fun _ ↦ and_congr_right fun hr ↦ raw_iff F hr

/-- A condition moves the filter at a stage below `i` as soon as it does so at each coordinate,
either because the restriction to the next stage moves the filter or directly. -/
theorem moves_of_coord {α r : ZFSet.{u}} (hα : α ∈ i) (hαN : α ∈ N₁)
    (hr : r ∈ csIterP M spec α)
    (H : ∀ δ (hδ : δ ∈ aleph2In M.carrier), δ ∈ α → δ ∈ N₁ →
      MovesUpTo spec N₁ h i (insert δ δ) r ∨ δ ∈ dom r ∧
        ∀ K (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hδ)) K),
          restrict r δ ∈ K → ∀ σ ∈ N₁, IsName (csIterP M spec δ) σ →
          val K σ ∈ ((csIterStageQ M spec hδ).eval hK).P →
          ∀ v, ((csIterStageQ M spec hδ).eval hK).Le v (val K (apply r δ)) →
            ((csIterStageQ M spec hδ).eval hK).Le v (val K σ) →
            ((csIterStageQ M spec hδ).eval hK).Le v (val K (apply h σ))) :
    Moves (csIterPoset M spec (ZFSet.mem_insert_of_mem _ (F.idx hα))) N₁ h r := by
  have := M.model
  have hT := trans (M := M.carrier)
  have hω := isOrdinal_aleph2In (M := M.carrier)
  have hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (F.idx hα)
  intro a ha haP v hvr hva
  have hhaP := F.map_cond hα hαN ha haP
  have hαM := hT aleph2In_mem (F.idx hα)
  have hvS := (mem_csIterP spec hαIn).mp hvr.mem_left
  have haS := (mem_csIterP spec hαIn).mp haP
  have hhaS := (mem_csIterP spec hαIn).mp hhaP
  have hrS := (mem_csIterP spec hαIn).mp hr
  have key (δ) (hδα : δ ∈ α) (hd : δ ∈ dom (apply h a)) : δ ∈ dom v ∧
      ForcesMem (csIterPoset M spec (ZFSet.mem_insert_of_mem _ (F.idx (F.ord_i.isTransitive _
        hα hδα)))) (restrict v δ) (opairName ∅ (apply v δ) (apply (apply h a) δ))
        (csIterStageQ M spec (F.idx (F.ord_i.isTransitive _ hα hδα))).qLe := by
    have hδi := F.ord_i.isTransitive _ hα hδα
    have hδ2 := F.idx hδi
    have hδIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hδ2
    obtain ⟨hδN, -, hda⟩ := F.dom_image ha (csIterP_mono spec hαM aleph2In_mem
      (hω.isTransitive _ (F.idx hα)) haP) hd ((hω.mem F.right).isTransitive _ F.lt hδi)
    obtain ⟨hs, hsN⟩ := F.succ_mem hδi hδN
    have hsIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (F.idx hs)
    have hle {x y} (hxy : (csIterPoset M spec hαIn).Le x y) (ε)
        (hε : ε ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :=
      csIter_le_restrict spec hε hαIn hxy
    have hRP {x} (hx : x ∈ csIterP M spec α) (ε) (hε : ε ∈ aleph2In M.carrier) :
        restrict x ε ∈ csIterP M spec ε :=
      csIterP_restrict_mem spec (hω.mem hε) (hT aleph2In_mem hε) hαM hx
    rcases H δ hδ2 hδα hδN with hm | ⟨hdr, hc⟩
    · obtain ⟨haR, hhR⟩ := F.map_restrict hs hsN ha
      have := hm _ (F.idx hs) hs hsN (fun _ hx ↦ hx) _ haR (hRP haP _ (F.idx hs)) _
        (hle hvr _ hsIn) (hle hva _ hsIn)
      rw [hhR] at this
      exact coord_of_le hδ2 hsIn hvS.2.1 hhaS.2.1 this hd
    · obtain ⟨-, -, hsub, hca⟩ := (csIterPoset_le_iff spec hαIn).mp hva
      have hcr := ((csIterPoset_le_iff spec hαIn).mp hvr).2.2.2 δ hδα hdr
      have hdv := hsub hda
      refine ⟨hdv, ?_⟩
      let P := csIterPoset M spec hδIn
      let Q := csIterStageQ M spec hδ2
      have hvB := (hvS.2.2.2.2 δ hδα hdv).1
      have haB := (haS.2.2.2.2 δ hδα hda)
      have hhB := (hhaS.2.2.2.2 δ hδα hd).1
      have hrB := (hrS.2.2.2.2 δ hδα hdr).1
      have hea : apply (apply h a) δ = apply h (apply a δ) ∧ apply a δ ∈ N₁ := by
        have := (csIter_pic_dom_and_app spec F.iso.mem F.iso.regular F.iso.omega F.pow F.iso.left
          F.iso.right F.iso.iso F.fix F.init F.poset₁ F.order₁ F.poset₂ F.order₂ F.left F.right
          F.lt hαN hα ha haP).2.2 δ hda
        exact ⟨this.2.2.2.1, this.2.2.1⟩
      refine (forcesMem_iff_forall_generic M P (hRP hvr.mem_left δ hδ2)
        (opairName_mem P.one_mem (hT Q.B_mem hvB) (hT Q.B_mem hhB)) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names _ hvB) (Q.B_names _ hhB))
        Q.Q_le_name).mpr fun K hK hvK ↦ ?_
      have hle' {b} (hb : b ∈ Q.B)
          (hf : ForcesMem P (restrict v δ) (opairName ∅ (apply v δ) b) Q.qLe) :
          (Q.eval hK).Le (val K (apply v δ)) (val K b) := by
        change ZFSet.pair _ _ ∈ (Q.eval hK).le
        rw [Q.eval_le hK, ← val_opairName hK.one_mem]
        exact (truth_mem hK (opairName_mem P.one_mem (hT Q.B_mem hvB) (hT Q.B_mem hb))
          Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names _ hvB) (Q.B_names _ hb))
          Q.Q_le_name).mpr ⟨_, hvK, hf⟩
      have hla := hle' haB.1 (hca δ hδα hda)
      have hrK : restrict r δ ∈ K := hK.upward hvK (hRP hr δ hδ2) (hle hvr _ hδIn)
      have := hc K hK hrK (apply a δ) hea.2 (Q.B_names _ haB.1) hla.mem_right _
        (hle' hrB hcr) hla
      rw [val_opairName hK.one_mem, ← Q.eval_le hK, hea.1]
      exact this
  refine (csIterPoset_le_iff spec hαIn).mpr ⟨hvr.mem_left, hhaP, fun δ hδ ↦ ?_, fun δ hδα hd ↦ ?_⟩
  · exact (key δ (hhaS.2.2.1 hδ) hδ).1
  · exact (key δ hδα hd).2

/-- An extension of a condition of the first submodel below `i` which moves the generic filters
extends the image of the condition below `i`. -/
theorem le_image {a r : ZFSet.{u}} (ha : a ∈ N₁)
    (haP : a ∈ csIterP M spec (aleph2In M.carrier)) (hm : MovesUpTo spec N₁ h i i r)
    (hr : (csIterPoset M spec (ZFSet.mem_insert_of_mem _ F.left)).Le r (restrict a i)) :
    (csIterPoset M spec (ZFSet.mem_insert_of_mem _ F.left)).Le r (restrict (apply h a) i) := by
  have := M.model
  have hT := trans (M := M.carrier)
  have hω := isOrdinal_aleph2In (M := M.carrier)
  have hiIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) F.left
  have h2In := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hiM := hT aleph2In_mem F.left
  have hha : apply h a ∈ csIterP M spec (aleph2In M.carrier) := by
    rw [← F.fix _ F.poset₁ F.poset₂]
    exact (F.iso.iso.2 a ha _ F.poset₁).mp haP
  have haS := (mem_csIterP spec h2In).mp haP
  have hhaS := (mem_csIterP spec h2In).mp hha
  have hrS := (mem_csIterP spec hiIn).mp hr.mem_left
  have hhR := csIterP_restrict_mem spec F.ord_i hiM aleph2In_mem hha
  have key (δ) (hδi : δ ∈ i) (hd : δ ∈ dom (apply h a)) : δ ∈ dom r ∧
      ForcesMem (csIterPoset M spec (ZFSet.mem_insert_of_mem _ (F.idx hδi)))
        (restrict r δ) (opairName ∅ (apply r δ) (apply (apply h a) δ))
        (csIterStageQ M spec (F.idx hδi)).qLe := by
    obtain ⟨hδN, -, hda⟩ := F.dom_image ha haP hd ((hω.mem F.right).isTransitive _ F.lt hδi)
    obtain ⟨hs, hsN⟩ := F.succ_mem hδi hδN
    have hsIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (F.idx hs)
    have hsub : insert δ δ ⊆ i := F.ord_i.isTransitive _ hs
    obtain ⟨haR, hhR⟩ := F.map_restrict hs hsN ha
    have hle := csIter_le_restrict spec hsIn hiIn hr
    rw [restrict_restrict_of_subset hsub] at hle
    have := hm _ (F.idx hs) hs hsN hsub _ haR hle.mem_right _
      ((csIterPoset M spec hsIn).le_refl _ hle.mem_left) hle
    rw [hhR] at this
    exact coord_of_le (F.idx hδi) hsIn hrS.2.1 hhaS.2.1 this hd
  refine (csIterPoset_le_iff spec hiIn).mpr ⟨hr.mem_left, hhR, fun δ hδ ↦ ?_, fun δ hδi hd ↦ ?_⟩
  · rw [dom_restrict] at hδ
    obtain ⟨hd, hδi⟩ := ZFSet.mem_inter.mp hδ
    exact (key δ hδi hd).1
  · rw [dom_restrict] at hd
    have hd' := (ZFSet.mem_inter.mp hd).1
    rw [apply_restrict hhaS.2.1 hd' hδi]
    exact (key δ hδi hd').2

/-- The successor step for conditions moving the generic filters. -/
private theorem succ_step (hprop : CSIterAllProper M spec)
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
  obtain ⟨τ, hτB, hr₀τMem, hr₀τLe, hr₀τGen, hτM⟩ := exists_coord M Pγ Qγ F.iso rfl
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
theorem exists_master (hprop : CSIterAllProper M spec)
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
    (fun γ hγ hγ1 hs hγN hE ↦ F.succ_step hprop hL hW hγ hγ1 (hmem (hκ hγ1 hs) hs)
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

end Frame

end TopologyByExample.Forcing.ProperIteration
