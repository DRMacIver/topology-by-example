/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Successor
public import TopologyByExample.Forcing.LaverHitting.Witness
import all TopologyByExample.Forcing.LaverHitting.Rows
import all TopologyByExample.Forcing.PPoint.LimitMaster
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Families preserved by countable support iterations with row preserving iterands

Let e be a relation on ω in the ground model with nonempty rows. A family F of sets of natural
numbers catches the rows of e if for each sequence of sets, each meeting all rows of e, some
member of F meets every set of the sequence. For suitable relations this says that a set of
reals is not meagre, or that a family of functions is unbounded. We show that such a family
from an intermediate model of a countable support iteration of proper row preserving posets
keeps the property in the final model. Nothing is assumed about cardinal arithmetic.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel PPointLimit
open LaverHitting (Parameters exists_parameters name_later)
open LaverHitting.Successor (stage)

/-- Each set in the sequence D meets every row of e. -/
def Sequence (w e D : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∀ m ∈ w, ∃ i ∈ w, ZFSet.pair m i ∈ e ∧ ZFSet.pair n i ∈ D

/-- The set B meets every set in the sequence D. -/
def MeetsAll (w D B : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∃ i ∈ w, ZFSet.pair n i ∈ D ∧ i ∈ B

/-- For each sequence in V of sets meeting all rows of e, some member of F meets every set of
the sequence. -/
def CatchesRows (V : Set ZFSet.{u}) (w e F : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, Sequence w e D → ∃ B ∈ F, MeetsAll w D B

private theorem def_sequence (w e D : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Sequence (ρ w) (ρ e) (ρ D)) :=
  .ball w (.ball (w + 1) (.bex (w + 2)
    ((PureDelta0.pair_mem 1 0 (e + 3)).and (PureDelta0.pair_mem 2 0 (D + 3)))))

private theorem def_meetsAll (w D B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ MeetsAll (ρ w) (ρ D) (ρ B)) :=
  .ball w (.bex (w + 1) ((PureDelta0.pair_mem 1 0 (D + 2)).and (PureDelta0.mem 0 (B + 2))))

private theorem def_catchesRows (w e F : ℕ) :
    PureFormula (fun V ρ ↦ CatchesRows V (ρ w) (ρ e) (ρ F)) :=
  PureFormula.all ((def_sequence (w + 1) (e + 1) 0).toPureFormula.imp
    (PureDelta0.bex (F + 1) (def_meetsAll (w + 2) 1 0)).toPureFormula)

/-- The rows of e are nonempty. -/
def NonemptyRows (e : ZFSet.{u}) : Prop :=
  e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
    ZFSet.pair m i ∈ e

/-- One member of the family meets all suitable sets in a given countable set. -/
theorem CatchesRows.countable {V : Set ZFSet.{u}} [TransitiveModel V] {e F N : ZFSet.{u}}
    (h : CatchesRows V ZFSet.omega e F) (he : e ∈ V) (hne : NonemptyRows e) (hn : N ∈ V)
    (hc : IsCountableIn V N) : ∃ B ∈ F, ∀ W ∈ N, MeetsSet e W → ∃ i ∈ W, i ∈ B := by
  obtain ⟨g, hg, hi⟩ := hc
  have hf := isFunction_of_isFunc hi.1
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  let R (n i : ZFSet.{u}) := ∀ X ∈ N, ZFSet.pair X n ∈ g → MeetsSet e X → i ∈ X
  have hms : Definable1 V (MeetsSet e) :=
    (((PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 1
      (PureDelta0.pair_mem 1 0 4)))).toDefinable1 (M := V) [ZFSet.omega, e]
        (by simp [hω, he])).of_iff fun _ _ ↦ Iff.rfl
  have hd : Definable2 V R := DefinablePred.ball_const trans hn
    ((Delta0Pred.pair_mem_const trans nonempty hg 0 1).toDefinable.imp
      (hms.imp (Delta0Pred.mem nonempty 2 0).toDefinable))
  let D := ZFSet.pairSep R ZFSet.omega ZFSet.omega
  have hab {n i : ZFSet.{u}} : ZFSet.pair n i ∈ D ↔ n ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ R n i := by
    unfold D
    rw [ZFSet.mem_pairSep]
    refine ⟨?_, fun ⟨hn, hi, hr⟩ ↦ ⟨n, hn, i, hi, rfl, hr⟩⟩
    rintro ⟨x, hx, y, hy, heq, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hx, hy, hr⟩
  obtain ⟨B, hb, hB⟩ := h D (pairSep_mem hd hω hω) fun n hn m hm ↦ by
    by_cases hx : ∃ X ∈ N, ZFSet.pair X n ∈ g ∧ MeetsSet e X
    · obtain ⟨X, hX, hgX, hmX⟩ := hx
      obtain ⟨i, hi', hie⟩ := hmX.2 m hm
      refine ⟨i, hmX.1 hi', hie, hab.mpr ⟨hn, hmX.1 hi', fun Y hY hgY _ ↦ ?_⟩⟩
      exact hi.apply_inj hX hY ((apply_eq_of_mem hf hgX).trans (apply_eq_of_mem hf hgY).symm) ▸ hi'
    obtain ⟨i, hi', hie⟩ := hne.2 m hm
    exact ⟨i, hi', hie, hab.mpr ⟨hn, hi', fun X hX hgX hmX ↦ (hx ⟨X, hX, hgX, hmX⟩).elim⟩⟩
  refine ⟨B, hb, fun X hX hmX ↦ ?_⟩
  obtain ⟨i, -, hiD, hiB⟩ := hB _ (apply_mem_codomain hi.1 hX)
  exact ⟨i, (hab.mp hiD).2.2 X hX
    (pair_apply_mem hf ((dom_eq_of_isFunc hi.1).symm ▸ hX)) hmX, hiB⟩

section Truth

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- A property of names given by one formula which holds in a generic extension is forced by a
condition in the generic filter. -/
theorem exists_forces (hG : IsGeneric P G) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hr : PureFormula R) {ρ : ℕ → ZFSet.{u}} (hm : ∀ i, ρ i ∈ M.carrier)
    (hn : ∀ i, IsName P.P (ρ i)) (h : R (M.extend P hG).carrier (val G ∘ ρ)) :
    ∃ p ∈ G, ∀ K, ∀ hK : IsGeneric P K, p ∈ K → R (M.extend P hK).carrier (val K ∘ ρ) := by
  obtain ⟨φ, hφ⟩ := hr.exists_formula
  have tr {K} (hK : IsGeneric P K) : R (M.extend P hK).carrier (val K ∘ ρ) ↔
      ∃ p ∈ K, Forces P φ p ρ :=
    (hφ _ (M.extend P hK).model.trans (val K ∘ ρ)
      (fun j ↦ ⟨_, hm j, hn j, rfl⟩)).symm.trans (truth_lemma hK φ hm hn)
  obtain ⟨p, hp, hf⟩ := (tr hG).mp h
  exact ⟨p, hp, fun _ hK hp' ↦ (tr hK).mpr ⟨p, hp', hf⟩⟩

/-- The assignment of three names and names for ω and e. -/
noncomputable def names (P : ForcingPoset M.carrier) (e a b c : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => a
  | 1 => b
  | 2 => c
  | 3 => check P.one ZFSet.omega
  | _ => check P.one e

variable {e a b c σ N : ZFSet.{u}}

private theorem localize (hG : IsGeneric P G) (he : e ∈ M.carrier)
    (ha : a ∈ M.carrier) (hna : IsName P.P a) (hb : b ∈ M.carrier) (hnb : IsName P.P b)
    (hc : c ∈ M.carrier) (hnc : IsName P.P c)
    {R : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : PureFormula fun V ρ ↦ R V (ρ 3) (ρ 4) (ρ 0) (ρ 1) (ρ 2))
    (h : R (M.extend P hG).carrier ZFSet.omega e (val G a) (val G b) (val G c)) :
    ∃ p ∈ G, ∀ K, ∀ hK : IsGeneric P K, p ∈ K →
      R (M.extend P hK).carrier ZFSet.omega e (val K a) (val K b) (val K c) := by
  have hv {K} (hK : IsGeneric P K) (x : ZFSet.{u}) : val K (check P.one x) = x :=
    val_check hK.one_mem x
  obtain ⟨p, hp, hf⟩ := exists_forces hG hr (ρ := names P e a b c)
    (by rintro (_ | _ | _ | _ | _) <;>
      first | assumption | exact check_mem P.one_mem omega_mem | exact check_mem P.one_mem he)
    (by rintro (_ | _ | _ | _ | _) <;> first | assumption | exact isName_check P.one_mem_P _)
    (by simpa only [Function.comp_apply, names, hv hG] using h)
  exact ⟨p, hp, fun K hK h ↦ by
    simpa only [Function.comp_apply, names, hv hK] using hf K hK h⟩

/-- The table on P with the same rows as e for every generic filter. -/
def constTable (e : ZFSet.{u}) : ZFSet.{u} := ZFSet.prod {∅} e

theorem pair_constTable {m i p : ZFSet.{u}} :
    ZFSet.pair p (ZFSet.pair m i) ∈ constTable e ↔ p = ∅ ∧ ZFSet.pair m i ∈ e := by
  rw [constTable, ZFSet.pair_mem_prod, ZFSet.mem_singleton]

theorem evaluates_constTable (hne : NonemptyRows e) (h : (∅ : ZFSet.{u}) ∈ G) {e' : ZFSet.{u}}
    (hev : Evaluates G (constTable e) e') : e' = e := by
  have key (x : ZFSet.{u}) (hx : x ∈ ZFSet.prod ZFSet.omega ZFSet.omega) : x ∈ e' ↔ x ∈ e := by
    obtain ⟨m, hm, i, hi, rfl⟩ := ZFSet.mem_prod.mp hx
    rw [hev.2 m hm i hi]
    exact ⟨fun ⟨c, _, hc⟩ ↦ (pair_constTable.mp hc).2,
      fun h' ↦ ⟨_, h, pair_constTable.mpr ⟨rfl, h'⟩⟩⟩
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (key x (hev.1 hx)).mp hx, fun hx ↦ (key x (hne.1 hx)).mpr hx⟩

theorem meetsRows_constTable (h : (∅ : ZFSet.{u}) ∈ G) {W : ZFSet.{u}} :
    MeetsRows G (constTable e) W ↔ MeetsSet e W := by
  refine and_congr Iff.rfl (forall₂_congr fun m _ ↦ exists_congr fun i ↦ and_congr Iff.rfl ?_)
  exact ⟨fun ⟨c, _, hc⟩ ↦ (pair_constTable.mp hc).2,
    fun h' ↦ ⟨_, h, pair_constTable.mpr ⟨rfl, h'⟩⟩⟩

/-- One name meets on a cone all suitable sets of the generic submodel. -/
private theorem local_witness (hG : IsGeneric P G) (ho : P.one = ∅) (he : e ∈ M.carrier)
    (hne : NonemptyRows e) (hs : σ ∈ M.carrier) (hns : IsName P.P σ)
    (hn : N ∈ M.carrier) (hc : IsCountableIn M.carrier N)
    (hh : CatchesRows (M.extend P hG).carrier ZFSet.omega e (val G σ)) :
    ∃ τ ∈ M.carrier, IsName P.P τ ∧ ∃ q ∈ G,
      (∀ K, IsGeneric P K → q ∈ K → val K τ ∈ val K σ) ∧ HitAt M P N (constTable e) τ q := by
  obtain ⟨B, hb, hit⟩ := hh.countable (subset_genericExtension P hG.one_mem he) hne
    (genericSubmodel_mem P hn hG) (genericSubmodel_isCountableIn P hn hc hG)
  have hm : val G σ ∈ (M.extend P hG).carrier := ⟨_, hs, hns, rfl⟩
  obtain ⟨τ, ht, hnt, h⟩ := (M.extend P hG).model.trans hm hb
  subst B
  obtain ⟨q, hq, hx⟩ := localize hG he hs hns ht hnt (genericSubmodelName_mem P hn)
    (isName_genericSubmodelName P N)
    (R := fun _ w e F B A ↦ B ∈ F ∧ ∀ X ∈ A,
      (X ⊆ w ∧ ∀ m ∈ w, ∃ i ∈ X, ZFSet.pair m i ∈ e) → ∃ i ∈ X, i ∈ B)
    ((PureDelta0.mem 1 0).and (.ball 2 (((PureDelta0.subset 0 4).and
      (.ball 4 (.bex 1 (PureDelta0.pair_mem 1 0 7)))).imp
        (.bex 0 (PureDelta0.mem 0 3))))).toPureFormula ⟨hb, hit⟩
  exact ⟨τ, ht, hnt, q, hq, fun K hK h ↦ (hx K hK h).1, fun K hK h W hW hWm ↦
    (hx K hK h).2 W hW ((meetsRows_constTable (ho ▸ hK.one_mem)).mp hWm)⟩

end Truth

variable {M : CTM.{u}} {κ α β F e : ZFSet.{u}} {S : CSIterSpec M κ}

private theorem prefix_val {P σ : ZFSet.{u}} {G : Set ZFSet.{u}} (hs : IsName P σ) :
    val {p | p ∈ P ∧ p ∈ G} σ = val G σ := by
  refine (val_eq_of_inter_eq ?_ hs).symm
  ext p
  exact and_comm

/-- The row of a sequence in a submodel belongs to the submodel. -/
private theorem row_mem {V : Set ZFSet.{u}} [TransitiveModel V] {θ N D n : ZFSet.{u}}
    (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (hw : ZFSet.omega ∈ θ)
    (hn : IsCountableElemSubmodel V N (heredCardLtIn V θ)) (hD : D ∈ N) (hnω : n ∈ ZFSet.omega) :
    ZFSet.sep (fun i ↦ ZFSet.pair n i ∈ D) ZFSet.omega ∈ N := by
  refine elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn
    (elemSubmodel_omega_mem hθ hr hw hn.2.2 ⟨_, hD⟩) (PureDelta0.pair_mem 1 0 2)
    [n, D] ?_ fun _ _ ↦ Iff.rfl
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl)
  exacts [elemSubmodel_omega_subset hθ hr hw hn.2.2 ⟨_, hD⟩ hnω, hD]

/-- A countable support iteration of proper posets which preserve the rows of e keeps every
family in an intermediate model which catches the rows of e. -/
theorem CatchesRows.preserved (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (he : e ∈ M.carrier) (hne : NonemptyRows e)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowPreservingFor (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e)
    (hb : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hba : β ⊆ α)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (hf : F ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (hh : CatchesRows (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier
      ZFSet.omega e F) :
    CatchesRows (M.extend _ hG).carrier ZFSet.omega e F := by
  let P := csIterPoset M S hb
  let Q := csIterPoset M S hα
  have hpre := csIter_generic_restrict S hb hα hba hG
  have hE : constTable e ∈ M.carrier := prod_mem (singleton_mem (empty_mem _)) he
  obtain ⟨σ, hs, hn, rfl⟩ := hf
  obtain ⟨a, ha, hgood⟩ := localize (R := fun V w e F _ _ ↦ CatchesRows V w e F) hpre he hs hn
    hs hn hs hn (def_catchesRows 3 4 0) hh
  rw [prefix_val hn]
  intro D hD htests
  obtain ⟨δ, hd, hnd, rfl⟩ := hD
  by_contra hfail
  have hn' : IsName Q.P σ := name_later (S := S) (hk := hb) (hl := hα) hba hn
  obtain ⟨b, hbG, hbad⟩ := localize
    (R := fun _ w e F D _ ↦ Sequence w e D ∧ ¬ ∃ B ∈ F, MeetsAll w D B) hG he hs hn' hd hnd
    hs hn' ((def_sequence 3 4 1).and (PureDelta0.bex 0 (def_meetsAll 4 2 0)).not).toPureFormula
      ⟨htests, hfail⟩
  obtain ⟨p, hpg, hpa, hpb⟩ := hG.directed ha.2 hbG
  have hres : P.Le (restrict p β) a := by
    have ha' := (mem_csIterP S hb).mp ha.1
    have h := csIter_le_restrict S hb hα hpa
    rwa [CSIter.restrict_self ha'.2.1 ha'.2.2.1] at h
  -- Put the relation into the submodel together with the name for the sequence.
  obtain ⟨θ, N, h⟩ := exists_parameters M P Q (csIter_mem_M S hb) (hG.subset hpg)
    (pair_mem hd hE)
  have hw := h.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In h.large
  obtain ⟨hdN, hEN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 h.name
  have hP := csIter_isProper_of_shelahIH S hb (csIter_shelah_extension S hproper hb)
  obtain ⟨t, ht, htp, hg⟩ := hP θ h.mem h.regular h.large h.prefixPower N h.elem
    h.prefixSet h.prefixOrder _ hres.mem_left h.restriction
  obtain ⟨L, hL, htL⟩ := exists_generic M P ht
  obtain ⟨τ, hτ, hnt, s, hsL, hval, hit⟩ := local_witness hL rfl he hne hs hn h.elem.1
    h.elem.2.1 (hgood L hL (hL.upward htL ha.1 (htp.trans hres)))
  obtain ⟨q, hq, hqt, hqs⟩ := hL.directed htL hsL
  have hgen : IsNGenericIn M.carrier P N q :=
    ⟨hL.subset hq, fun D hD hd he s hsq ↦ hg.2 D hD hd he s (hsq.trans hqt)⟩
  have hrows : Rows S hb N (constTable e) := by
    refine ⟨hEN, fun c m i hc ↦ (pair_constTable.mp hc).1 ▸ P.one_mem_P, fun R hR m hm ↦ ?_⟩
    obtain ⟨i, hi, hie⟩ := hne.2 m hm
    exact ⟨i, hi, R, .refl hR, _, P.one_mem_P, P.le_one R hR, pair_constTable.mpr ⟨rfl, hie⟩⟩
  have hext : ConditionalExtension M S (constTable e) hα :=
    conditionalExtension_of_rows S hproper hlim (fun γ hγ K hK e' hev ↦ by
      rw [evaluates_constTable hne hK.one_mem hev]
      exact hrow γ hγ K hK) hα
  obtain ⟨r, ⟨hrq, hng, hr⟩, hkeep⟩ := hext h.mem h.regular h.large h.power h.elem
    h.fullSet h.fullOrder hb hba h.index hrows hgen.1 hgen hτ hnt
    (fun K hK hk ↦ hit K hK (hK.upward hk (hL.subset hsL) hqs)) h.cond (hG.subset hpg)
  have hrr := csIter_le_restrict_self S hb hα hba hng.1
  rw [hrq] at hrr
  have hrp := hr r hng.1 (.refl hng.1) (hrr.trans (lift_le hα hba (hqt.trans htp)))
  obtain ⟨K, hK, hrK⟩ := exists_generic M Q hng.1
  have hqK : q ∈ K := hK.upward hrK hrr.mem_right hrr
  have hv := hval _ (csIter_generic_restrict S hb hα hba hK)
    ⟨hL.subset hsL, hK.upward hrK (lift_le hα hba hqs).mem_right
      (hrr.trans (lift_le hα hba hqs))⟩
  rw [prefix_val hnt, prefix_val hn] at hv
  obtain ⟨htests', hnone⟩ := hbad _ hK (hK.upward hrK (hG.subset hbG) (hrp.trans hpb))
  refine hnone ⟨_, hv, fun n hn ↦ ?_⟩
  -- The rows of the sequence belong to the generic submodel.
  have hel := elemSubmodel_generic_extension M Q h.mem h.regular hw h.power h.elem
    h.fullSet h.fullOrder hng hK hrK
  have hreg := isRegularCardinalIn_of_mem_heredCardLtIn M Q h.mem h.regular hw
    (h.elem.2.2.1 h.fullSet) hK
  obtain ⟨i, hi, hiB⟩ := hkeep K hK hrK _ (row_mem (V := (M.extend Q hK).carrier)
    (subset_genericExtension Q hK.one_mem h.mem) hreg hw hel
    ((mem_genericSubmodel_iff Q hK.one_mem).mpr ⟨_, hdN, hnd, rfl⟩) hn)
    ((meetsRows_constTable hK.one_mem).mpr ⟨ZFSet.sep_subset, fun m hm ↦ by
      obtain ⟨i, hi, hie, hiD⟩ := htests' n hn m hm
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hiD⟩, hie⟩⟩)
  obtain ⟨hi, hiD⟩ := ZFSet.mem_sep.mp hi
  exact ⟨i, hi, hiD, hiB⟩

end TopologyByExample.Forcing.RowHitting
