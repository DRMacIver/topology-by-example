/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Wide
public import TopologyByExample.Forcing.PartitionForcing.Different.Code
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# One step of the iteration for codes of wide trees

If a forcing has guarded generic conditions for a countable elementary submodel, then so does each
isomorphic forcing, as long as the isomorphism belongs to the submodel. The isomorphism from the
wide trees to their codes is defined from the enumeration of the nodes. So the forcing with codes of
wide trees has guarded generic conditions for the submodels which contain this enumeration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski BoundedQSet PartitionForcing PartitionTight
open PartitionForcing.Different

/-! ### Isomorphic forcings -/

section Transfer

variable {M : CTM.{u}} {Q Q' : ForcingPoset M.carrier} {θ N I J E H e : ZFSet.{u}}

/-- Guarded generic conditions are carried along an isomorphism in the submodel. -/
theorem OneStep.of_copy (hc : Copy Q Q' e) (heN : e ∈ N) (hP : Q.P ∈ N) (hL : Q.le ∈ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ)
    (hS : OneStep M.carrier Q θ N I J E H) : OneStep M.carrier Q' θ N I J E H := by
  intro h hP' hL' _ hhit p' hpN' hp'
  have hm := h.model
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hfun := isFunction_of_isFunc hc.func
  have hforth {x y} (hxN : x ∈ N) (hxy : ZFSet.pair x y ∈ e) : y ∈ N := by
    obtain ⟨z, hzN, hz⟩ := hm.pick (hm.section_mem hP' heN hxN)
      ⟨y, ZFSet.mem_sep.mpr ⟨(hc.mem_P hxy).2, hxy⟩⟩
    exact hfun.2 _ _ _ (ZFSet.mem_sep.mp hz).2 hxy ▸ hzN
  obtain ⟨p, hpN, hpe⟩ : ∃ x ∈ N, ZFSet.pair x p' ∈ e := by
    obtain ⟨x, hx⟩ := hc.surj p' hp'
    obtain ⟨x, hxN, hx⟩ := hm.pick (sep_mem_model hm hP (R := fun x ↦ ZFSet.pair x p' ∈ e)
      (by bdef hne)) ⟨x, ZFSet.mem_sep.mpr ⟨(hc.mem_P hx).1, hx⟩⟩
    exact ⟨x, hxN, (ZFSet.mem_sep.mp hx).2⟩
  obtain ⟨q, hqp, ⟨hq, hg⟩, hgu⟩ := hS h hP hL hpow hhit p hpN (hc.mem_P hpe).1
  obtain ⟨q', hqe⟩ := hc.image hq
  refine ⟨q', (hc.le _ _ _ _ hqe hpe).mp hqp, ⟨(hc.mem_P hqe).2, fun D' hD' hs hd r' hr' ↦ ?_⟩,
    fun D' hD' hT n hn r' hr' hrq ↦ ?_⟩
  · have hD : ZFSet.sep (fun x ↦ ∃ y ∈ D', ZFSet.pair x y ∈ e) Q.P ∈ N :=
      sep_mem_model hm hP (by bdef hne)
    obtain ⟨r, hre⟩ := hc.surj r' hr'.mem_left
    obtain ⟨a, ha, z, hz, hzr, hza⟩ := hg _ hD ZFSet.sep_subset (fun x hx ↦ by
      obtain ⟨y, hy⟩ := hc.image hx
      obtain ⟨d, hd, hdy⟩ := hd y (hc.mem_P hy).2
      obtain ⟨c, hce⟩ := hc.surj d (hs hd)
      exact ⟨c, ZFSet.mem_sep.mpr ⟨(hc.mem_P hce).1, d, hd, hce⟩, (hc.le _ _ _ _ hce hy).mpr hdy⟩)
      r ((hc.le _ _ _ _ hre hqe).mpr hr')
    obtain ⟨ha, haN⟩ := ZFSet.mem_inter.mp ha
    obtain ⟨-, d, hd, hda⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨z', hz'⟩ := hc.image hz
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hforth haN hda⟩, z', (hc.mem_P hz').2,
      (hc.le _ _ _ _ hz' hre).mp hzr, (hc.le _ _ _ _ hz' hda).mp hza⟩
  · have hPI := Model.prod_mem hm hP h.index
    let D := ZFSet.sep (fun w ↦ ∃ a ∈ Q.P, ∃ i ∈ I, w = ZFSet.pair a i ∧ ∃ y ∈ Q'.P,
      ZFSet.pair a y ∈ e ∧ ZFSet.pair y i ∈ D') (ZFSet.prod Q.P I)
    have hD : D ∈ N := by
      have hI := h.index
      exact sep_mem_model hm hPI (by bdef hne)
    have hDi {a i} : ZFSet.pair a i ∈ D ↔ a ∈ Q.P ∧ i ∈ I ∧ ∃ y ∈ Q'.P, ZFSet.pair a y ∈ e ∧
        ZFSet.pair y i ∈ D' := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, a', ha, i', hi, heq, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact ⟨ha, hi, h⟩
      · exact fun ⟨ha, hi, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩, a, ha, i, hi, rfl, h⟩
    have hDT : Table I J E Q D := by
      intro R hR m hmJ
      obtain ⟨R', hRe⟩ := hc.image hR
      obtain ⟨i, hi, hmi, a', ha', haR, hai⟩ := hT R' (hc.mem_P hRe).2 m hmJ
      obtain ⟨a, hae⟩ := hc.surj a' ha'
      exact ⟨i, hi, hmi, a, (hc.mem_P hae).1, (hc.le _ _ _ _ hae hRe).mpr haR,
        hDi.mpr ⟨(hc.mem_P hae).1, hi, a', ha', hae, hai⟩⟩
    obtain ⟨r, hre⟩ := hc.surj r' hr'
    obtain ⟨v, hv, hvr, a, ha, hva, i, hi, hai, hni⟩ := hgu D hD hDT n hn r (hc.mem_P hre).1
      ((hc.le _ _ _ _ hre hqe).mpr hrq)
    obtain ⟨-, -, a', ha', hae, hai⟩ := hDi.mp hai
    obtain ⟨v', hve⟩ := hc.image hv
    exact ⟨v', (hc.mem_P hve).2, (hc.le _ _ _ _ hve hre).mp hvr, a', ha',
      (hc.le _ _ _ _ hve hae).mp hva, i, hi, hai, hni⟩

end Transfer

/-! ### The codes of wide trees -/

section Wide

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N J : ZFSet.{u}}

/-- There are infinitely many wide trees. -/
private theorem omega_injects : HasInjectionIn V ZFSet.omega.{u} (widePoset V).P := by
  have hP := (widePoset V).P_mem
  have hf := full_mem (V := V)
  have hcd (i : ℕ) : DefTerm V (fun ρ ↦ subtreeAt full.{u} (ρ i)) :=
    DefTerm.subtreeAt (.const hf) (.var i)
  let R (c i : ZFSet.{u}) : Prop := ∃ t ∈ full.{u}, dom t = insert (insert i i) (insert i i) ∧
    c = subtreeAt full.{u} t
  let S := ZFSet.sep (fun c ↦ ∃ i ∈ ZFSet.omega.{u}, R c i) (widePoset V).P
  have hS : S ∈ V := sep_mem_of_definable (by unfold R; zfdef [hcd 0]) hP
  have huniq {c i j} (hi : i ∈ ZFSet.omega.{u}) (hj : j ∈ ZFSet.omega.{u}) (h : R c i)
      (h' : R c j) : i = j := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨t, ht, hd, rfl⟩ := h
    obtain ⟨t', ht', hd', he⟩ := h'
    have hl : lh t = m + 2 := lh_eq (full_sub ht) hd
    have hl' : lh t' = n + 2 := lh_eq (full_sub ht') hd'
    have key {m n : ℕ} {t t' : ZFSet.{u}} (ht : t ∈ full.{u}) (ht' : t' ∈ full.{u})
        (hl : lh t = m + 2) (hl' : lh t' = n + 2) (he : subtreeAt full.{u} t =
        subtreeAt full.{u} t') :
        ¬ m < n := by
      intro hmn
      have hs := full_sub ht
      have hs' := full_sub ht'
      have hall (k : ℕ) (hk : k ≤ lh t) : snoc t (zfNat k) ⊆ t' := by
        obtain ⟨hv, htv, hlv⟩ := (mem_succs (fun _ h ↦ h) hs).mp (snoc_full ht hk)
        have := (mem_subtreeAt.mp (he ▸ mem_subtreeAt.mpr ⟨hv, .inr htv⟩ :
          snoc t (zfNat k) ∈ subtreeAt full.{u} t')).2
        exact sub_of_comparable (full_sub hv) hs' this (by omega)
      have h0 := hall 0 (Nat.zero_le _) (mem_snoc.mpr (.inl rfl))
      have h1 := hall 1 (by omega) (mem_snoc.mpr (.inl rfl))
      obtain ⟨_, -, hF⟩ := mem_finSeqs.mp hs'
      have := zfNat_injective ((isFunction_of_isFunc hF).2 _ _ _ h0 h1)
      omega
    have h1 := key ht ht' hl hl' he
    have h2 := key ht' ht hl' hl he.symm
    rw [show m = n by omega]
  refine hasInjectionIn_trans omega_mem hS hP (hasInjectionIn_of_hasSurjectionIn omega_mem
    hS ⟨ZFSet.pairSep R S ZFSet.omega, pairSep_mem (by unfold R; zfdef [hcd 0]) hS omega_mem, ?_⟩)
    (hasInjectionIn_of_subset hS ZFSet.sep_subset)
  have hi {c i} : ZFSet.pair c i ∈ ZFSet.pairSep R S ZFSet.omega ↔
      c ∈ S ∧ i ∈ ZFSet.omega ∧ R c i := by
    constructor
    · intro h
      obtain ⟨_, h1, _, h2, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨h1, h2, h⟩
    · exact fun ⟨h1, h2, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h1, _, h2, rfl, h⟩
  refine ⟨⟨fun z hz ↦ ?_, fun c hc ↦ ?_⟩, fun i hiω ↦ ?_⟩
  · obtain ⟨_, h1, _, h2, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩
  · obtain ⟨-, i, hiω, h⟩ := ZFSet.mem_sep.mp hc
    exact ⟨i, hi.mpr ⟨hc, hiω, h⟩, fun j hj ↦
      huniq (hi.mp hj).2.1 hiω (hi.mp hj).2.2 h⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hiω
    obtain ⟨s, hs⟩ := (isWide_full (V := V)).ne
    obtain ⟨t, ht, hst, hl⟩ : ∃ t ∈ full.{u}, True ∧ lh t = n + 2 := by
      obtain ⟨r, hr, hsr, hl⟩ := (isWide_full (V := V)).exists_above hs
        (le_max_left (lh s) (n + 2))
      obtain ⟨t, ht, htr, hl⟩ := exists_cut (full_sub hr) (hl ▸ le_max_right (lh s) (n + 2))
      exact ⟨t, full_down hr ht htr, trivial, hl⟩
    have h : R (subtreeAt full.{u} t) (zfNat n) :=
      ⟨t, ht, by rw [dom_eq (full_sub ht), hl]; rfl, rfl⟩
    have hcS : subtreeAt full.{u} t ∈ S := ZFSet.mem_sep.mpr ⟨widePoset_mem.mpr
      (isWide_full.cone ht), _, hiω, h⟩
    exact ⟨_, hcS, hi.mpr ⟨hcS, hiω, h⟩⟩

variable {M : CTM.{u}}

/-- An isomorphism of forcings, as a bounded relation. -/
private def CopyIn (P L o P' L' o' R e : ZFSet.{u}) : Prop :=
  (∀ z ∈ e, z ∈ R) ∧
  (∀ x ∈ P, ∃ y ∈ P', ZFSet.pair x y ∈ e ∧ ∀ y' ∈ P', ZFSet.pair x y' ∈ e → y' = y) ∧
  (∀ y ∈ P', ∃ x ∈ P, ZFSet.pair x y ∈ e) ∧
  (∀ x ∈ P, ∀ x' ∈ P, ∀ y ∈ P', ZFSet.pair x y ∈ e → ZFSet.pair x' y ∈ e → x = x') ∧
  ZFSet.pair o o' ∈ e ∧
  ∀ x ∈ P, ∀ x' ∈ P, ∀ y ∈ P', ∀ y' ∈ P', ZFSet.pair x y ∈ e → ZFSet.pair x' y' ∈ e →
    (ZFSet.pair x x' ∈ L → ZFSet.pair y y' ∈ L') ∧ (ZFSet.pair y y' ∈ L' → ZFSet.pair x x' ∈ L)

/-- If there is an isomorphism, then there is one in each submodel containing the forcings. -/
private theorem exists_copy_mem {Q Q' : ForcingPoset V} {e : ZFSet.{u}} (hm : Model V θ N)
    (hc : Copy Q Q' e) (hP : Q.P ∈ N) (hL : Q.le ∈ N) (ho : Q.one ∈ N) (hP' : Q'.P ∈ N)
    (hL' : Q'.le ∈ N) (ho' : Q'.one ∈ N) : ∃ e ∈ N, Copy Q Q' e := by
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hR := Model.prod_mem hm hP hP'
  have hin : CopyIn Q.P Q.le Q.one Q'.P Q'.le Q'.one (ZFSet.prod Q.P Q'.P) e := by
    refine ⟨fun z hz ↦ hc.func.1 hz, fun x hx ↦ ?_, fun y hy ↦ ?_, fun x _ x' _ y _ ↦
      hc.inj x x' y, hc.one, fun x _ x' _ y _ y' _ h h' ↦ (iff_def.mp (hc.le _ _ _ _ h h'))⟩
    · obtain ⟨y, hy, h⟩ := hc.func.2 x hx
      exact ⟨y, (hc.mem_P hy).2, hy, fun y' _ h' ↦ h y' h'⟩
    · obtain ⟨x, hx⟩ := hc.surj y hy
      exact ⟨x, (hc.mem_P hx).1, hx⟩
  obtain ⟨e, heN, h0, h1, h2, h3, h4, h5⟩ := exists_mem_model hm hR
    (R := CopyIn Q.P Q.le Q.one Q'.P Q'.le Q'.one (ZFSet.prod Q.P Q'.P))
    (by unfold CopyIn; bdef hne) hc.mem hc.func.1 hin
  have hp {x y} (h : ZFSet.pair x y ∈ e) : x ∈ Q.P ∧ y ∈ Q'.P := ZFSet.pair_mem_prod.mp (h0 _ h)
  refine ⟨e, heN, hm.trans heN, ⟨fun z hz ↦ h0 z hz, fun x hx ↦ ?_⟩, fun y hy ↦ ?_,
    fun x x' y h h' ↦ h3 x (hp h).1 x' (hp h').1 y (hp h).2 h h', h4,
    fun x x' y y' h h' ↦ iff_def.mpr (h5 x (hp h).1 x' (hp h').1 y (hp h).2 y' (hp h').2 h h')⟩
  · obtain ⟨y, -, hy, h⟩ := h1 x hx
    exact ⟨y, hy, fun y' hy' ↦ h y' (hp hy').2 hy'⟩
  · obtain ⟨x, -, hx⟩ := h2 y hy
    exact ⟨x, hx⟩

/-- **The forcing with codes of wide trees has guarded generic conditions**, for submodels which
contain the enumeration of the nodes. -/
theorem oneStep_code_wide {W : CTM.{u}} {B T L : ZFSet.{u}}
    (hJ : IsInjection full.{u} ZFSet.omega J) (hJM : J ∈ M.carrier) (hW : M.carrier ⊆ W.carrier)
    (hT : T ∈ W.carrier) (hB : ∀ i ∈ aleph1In W.carrier, ∀ j ∈ i, Ev fun k ↦
      ZFSet.pair i k ∈ B → ZFSet.pair j k ∈ B) (hBN : B ∈ N) (hJN : J ∈ N) :
    OneStep W.carrier ((wideBounded M hJM).poset hW) θ N (graded W.carrier) (rows W.carrier)
      (rel W.carrier T) (hitSet W.carrier T B N (Model.height W.carrier N) L) := by
  intro h hP' hL' hpow'
  set Q' := (wideBounded M hJM).poset hW with hQ'
  have hm := h.model
  have hne : ∃ a, a ∈ N := ⟨_, hP'⟩
  obtain ⟨e, hc⟩ := exists_copy hJ hJM hW
  have hω := hm.omega_mem hP'
  have hS : natSeqs.{u} ∈ N :=
    elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2 hω hω
  have hf : full.{u} ∈ N := by
    unfold full
    simp only [ZFSet.subset_def]
    exact sep_mem_model hm hS (by bdef hne)
  have hi : HasInjectionIn W.carrier (widePoset W.carrier).P Q'.P :=
    ⟨e, hc.mem, hc.func, fun x _ x' _ y _ ↦ hc.inj x x' y⟩
  have hPf : powersetIn W.carrier full.{u} ∈ N := ProperIteration.powerset_mem hm Q'.P_mem hpow' hf
    (hasInjectionIn_trans full_mem omega_mem Q'.P_mem ⟨J, hW hJM, hJ⟩
      (hasInjectionIn_trans omega_mem (widePoset _).P_mem Q'.P_mem omega_injects hi))
  have hP : (widePoset W.carrier).P ∈ N := by
    have : (widePoset W.carrier).P = ZFSet.sep (fun T ↦ ∃ x ∈ Q'.P, ∀ s ∈ full.{u},
        (s ∈ T → ∀ i ∈ x, ¬ ZFSet.pair s i ∈ J) ∧ ((∀ i ∈ x, ¬ ZFSet.pair s i ∈ J) → s ∈ T))
        (powersetIn W.carrier full.{u}) := by
      ext T
      rw [ZFSet.mem_sep, mem_powersetIn full_mem, widePoset_mem]
      constructor
      · intro hT
        have ht := treeOf_codeOf hJ hT.sub
        refine ⟨⟨hT.mem, hT.sub⟩, codeOf J T, (mem_code_iff hJ hJM hW).mpr
          ⟨codeOf_mem (hW hJM) hT.mem, fun i hi ↦ ?_, ht.symm ▸ hT⟩, fun s hs ↦ ?_⟩
        · obtain ⟨-, s, hs, -, h⟩ := ZFSet.mem_sep.mp hi
          exact ⟨s, hs, h⟩
        · have : s ∈ T ↔ Keeps J (codeOf J T) s := by
            conv_lhs => rw [← ht]
            exact mem_treeOf.trans (and_iff_right hs)
          exact iff_def.mp this
      · rintro ⟨⟨-, hTf⟩, x, hx, h⟩
        obtain rfl : T = treeOf J x := ZFSet.ext fun s ↦
          ⟨fun hs ↦ mem_treeOf.mpr ⟨hTf hs, (h s (hTf hs)).1 hs⟩, fun hs ↦
            (h s (mem_treeOf.mp hs).1).2 (mem_treeOf.mp hs).2⟩
        exact ((mem_code_iff hJ hJM hW).mp hx).2.2
    rw [this]
    exact sep_mem_model hm hPf (by bdef hne)
  have hL : (widePoset W.carrier).le ∈ N := by
    have hPP := Model.prod_mem hm hP hP
    have : (widePoset W.carrier).le = ZFSet.sep (fun z ↦ ∃ S ∈ (widePoset W.carrier).P,
        ∃ T ∈ (widePoset W.carrier).P, z = ZFSet.pair S T ∧ ∀ x ∈ S, x ∈ T)
        (ZFSet.prod (widePoset W.carrier).P (widePoset W.carrier).P) := by
      ext z
      rw [ZFSet.mem_sep]
      constructor
      · intro hz
        have hzP := (widePoset W.carrier).le_subset hz
        obtain ⟨S, hS, T, hT, rfl⟩ := ZFSet.mem_prod.mp hzP
        exact ⟨hzP, S, hS, T, hT, rfl, fun _ h ↦ (widePoset_le.mp hz).2.2 h⟩
      · rintro ⟨-, S, hS, T, hT, rfl, h⟩
        exact widePoset_le.mpr ⟨widePoset_mem.mp hS, widePoset_mem.mp hT, fun _ hx ↦ h _ hx⟩
    rw [this]
    exact sep_mem_model hm hPP (by bdef hne)
  obtain ⟨e, heN, hc⟩ := exists_copy_mem hm hc hP hL hf hP' hL'
    (elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne)
  exact (oneStep_wide hT hB hBN).of_copy hc heN hP hL
    (hm.elem.2.2.1 (ProperIteration.powerset_mem hm Q'.P_mem hpow' hP hi)) h hP' hL' hpow'

end Wide

end TopologyByExample.Forcing.GradedFull
