/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Limit
public import TopologyByExample.Forcing.LaverHitting.SuccessorOrder
import TopologyByExample.Forcing.LaverHitting.SuccessorSwap
import all TopologyByExample.Forcing.LaverHitting.SuccessorTransfer
import all TopologyByExample.Forcing.LaverHitting.Successor
import all TopologyByExample.Forcing.PPoint.LimitMaster
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Guarded conditions at successor stages

Suppose that over a generic extension of an earlier stage, in which the columns of `H` meet all
members of the generic submodel which meet all rows, the iterand has guarded generic conditions
below each condition of the generic submodel. Then guarded generic conditions extend from the
earlier stage to the next one.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver, and its version for relations with
many rows in `ConvergenceModels`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit
open LaverHitting.Successor (stage steps project insert_le swap_mem common)

/-- Over a submodel all of whose members which meet all rows are met by the columns of `H`, the
poset has guarded generic conditions. -/
def OneStep (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) (θ N I J e H : ZFSet.{u}) :
    Prop :=
  Ctx V θ N I J e H → Q.P ∈ N → Q.le ∈ N → powersetIn V Q.P ∈ heredCardLtIn V θ →
    Hits I J e H N → ∀ T ∈ N, T ∈ Q.P →
      ∃ s, Q.Le s T ∧ IsNGenericIn V Q N s ∧ Guard I J e H Q N s

variable {M : CTM.{u}} {I J e H θ N D F q s t : ZFSet.{u}}

section TwoStep

variable {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)

/-- The second coordinates of a dense set of two-step conditions whose first coordinates belong
to the generic filter are dense. -/
private theorem swap_dense {D : ZFSet.{u}} (hd : D ∈ M.carrier) (hs : D ⊆ twoStepP M P Q)
    (hden : (twoStepPoset M P Q).IsDense D) :
    ∃ d, (∀ z, z ∈ d ↔ ∃ a b, ZFSet.pair a b ∈ D ∧ z = ZFSet.pair b a) ∧
      ∀ G (hG : IsGeneric P G), (Q.eval hG).IsDense (val G d) := by
  obtain ⟨θ, hθ, hr, hl, hh⟩ :=
    exists_regular_uncountable_cardinal_with (singleton_mem hd)
  have tr := heredCardLtIn_isTransitive hθ hr.1
  obtain ⟨N, -, hn, he⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem hθ) (singleton_mem hd)
    (fun _ hi ↦ tr _ hh hi) (isCountableIn_singleton hd)
  obtain ⟨d, -, -, -, -, hd', hdq⟩ := twoStep_swapDense_name M P Q hθ hr
    (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In hl) he (hn (ZFSet.mem_singleton.mpr rfl))
    hs hden
  exact ⟨d, hd', fun G hG ↦ (hdq G hG).2⟩

/-- A table for the two-step poset gives a table for the iterand in the generic submodel. -/
private theorem quotient (h : Ctx M.carrier θ N I J e H) (ho : P.one ∈ N)
    (hf : F ∈ N) (hs : F ⊆ ZFSet.prod (twoStepP M P Q) I) (hu : Table I J e (twoStepPoset M P Q) F)
    {K : Set ZFSet.{u}} (hk : IsGeneric P K) :
    ∃ Z ∈ genericSubmodel P N K, Table I J e (Q.eval hk) Z ∧
      ∀ a i, ZFSet.pair a i ∈ Z →
        ∃ p ∈ K, ∃ b, ZFSet.pair (ZFSet.pair p b) i ∈ F ∧ val K b = a := by
  obtain ⟨Y, hy, hyi⟩ := swap_mem h.model hf ho fun x hx ↦ by
    obtain ⟨z, hz, i, -, rfl⟩ := ZFSet.mem_prod.mp (hs hx)
    obtain ⟨p, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ⟨p, b, i, rfl⟩
  have hn : IsName P.P Y := isName_iff.mpr fun z hz ↦ by
    obtain ⟨p, b, i, hfi, rfl⟩ := (hyi z).mp hz
    obtain ⟨hp, hb, -⟩ := mem_twoStepP.mp (ZFSet.pair_mem_prod.mp (hs hfi)).1
    exact ⟨_, p, rfl, hp, isName_opairName P.one_mem_P (Q.B_names _ hb)
      (isName_check P.one_mem_P _)⟩
  refine ⟨val K Y, (mem_genericSubmodel_iff P hk.one_mem).mpr ⟨Y, hy, hn, rfl⟩, ?_, ?_⟩
  · intro R hr m hm
    let D := ZFSet.sep (fun x ↦ ∃ i ∈ I, ZFSet.pair m i ∈ e ∧ ZFSet.pair x i ∈ F) (twoStepP M P Q)
    have hd : D ∈ M.carrier := by
      have h1 := h.model.trans h.index
      have h2 := h.model.trans h.rel
      have h3 := h.model.trans hf
      have h4 := M.model.trans (h.model.trans h.rows) hm
      exact sep_mem_of_definable (by zfdef) (twoStepPoset M P Q).P_mem
    have hden : (twoStepPoset M P Q).IsDense D := by
      intro u hu'
      obtain ⟨i, hi, hrow, v, hv, hvu, he⟩ := hu u hu' m hm
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, i, hi, hrow, he⟩, hvu⟩
    obtain ⟨d, hd', hdq⟩ := swap_dense Q hd ZFSet.sep_subset hden
    obtain ⟨a, ha', har⟩ := hdq K hk R hr
    obtain ⟨b, p, hbp, hp, rfl⟩ := mem_val.mp ha'
    obtain ⟨_, _, hz, he⟩ := (hd' _).mp hbp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, i, hi, hrow, hfi⟩ := ZFSet.mem_sep.mp hz
    refine ⟨i, hi, hrow, _, har.mem_left, har,
      mem_val.mpr ⟨_, _, (hyi _).mpr ⟨_, _, i, hfi, rfl⟩, hp, ?_⟩⟩
    rw [val_opairName hk.one_mem, val_check hk.one_mem]
  intro a i hai
  obtain ⟨t, p, htp, hp, he⟩ := mem_val.mp hai
  obtain ⟨_, b, j, hfi, hz⟩ := (hyi _).mp htp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
  rw [val_opairName hk.one_mem, val_check hk.one_mem] at he
  obtain ⟨hba, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨_, hp, b, hfi, hba⟩

/-- The requirements on the last coordinate. -/
def Coord {V : Set ZFSet.{u}} [TransitiveModel V] (I J e H : ZFSet.{u}) (Q : ForcingPoset V)
    (N s t : ZFSet.{u}) : Prop :=
  IsNGenericIn V Q N s ∧ (t ∈ Q.P → Q.Le s t) ∧ Guard I J e H Q N s

private def Raw (A L N s t I J e H w : ZFSet.{u}) : Prop :=
  (s ∈ A ∧ ∀ D ∈ N, (D ⊆ A ∧ ∀ u ∈ A, ∃ d ∈ D, ZFSet.pair d u ∈ L) →
    ∀ v ∈ A, ZFSet.pair v s ∈ L →
      ∃ a ∈ D, a ∈ N ∧ ∃ w ∈ A, ZFSet.pair w v ∈ L ∧ ZFSet.pair w a ∈ L) ∧
  (t ∈ A → ZFSet.pair s t ∈ L) ∧
  ∀ D ∈ N, (∀ R ∈ A, ∀ m ∈ J, ∃ i ∈ I, ZFSet.pair m i ∈ e ∧ ∃ a ∈ A,
    ZFSet.pair a R ∈ L ∧ ZFSet.pair a i ∈ D) →
    ∀ n ∈ w, ∀ r ∈ A, ZFSet.pair r s ∈ L →
      ∃ v ∈ A, ZFSet.pair v r ∈ L ∧ ∃ a ∈ A, ZFSet.pair v a ∈ L ∧
        ∃ i ∈ I, ZFSet.pair a i ∈ D ∧ ZFSet.pair n i ∈ H

private theorem raw_iff {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    Raw Q.P Q.le N s t I J e H ZFSet.omega ↔ Coord I J e H Q N s t := by
  refine and_congr (and_congr_right fun _ ↦ forall₂_congr fun D _ ↦ ?_) Iff.rfl
  constructor
  · intro h hs hd v hv
    obtain ⟨a, ha, hn, hw⟩ := h ⟨hs, hd⟩ v hv.mem_left hv
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, hn⟩, hw⟩
  · intro h hsd v _ hv
    obtain ⟨a, ha, hw⟩ := h hsd.1 hsd.2 v hv
    exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hw⟩

private theorem raw_formula : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Raw (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9)) := by
  open PureDelta0 in
    exact pureDelta0_isNGeneric.and (((mem 4 0).imp (pair_mem 3 4 1)).and
      (ball 2 ((delta0_table 6 7 8 1 2 0).imp
        (ball 10 (ball 2 ((pair_mem 0 6 4).imp
          (bex 3 ((pair_mem 0 1 5).and (bex 4 ((pair_mem 1 0 6).and
            (bex 10 ((pair_mem 1 0 5).and (pair_mem 4 0 14)))))))))))))

private noncomputable def args (I J e H N s t : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => Q.qP
  | 1 => Q.qLe
  | 2 => genericSubmodelName P N
  | 3 => s
  | 4 => t
  | 5 => check P.one I
  | 6 => check P.one J
  | 7 => check P.one e
  | 8 => check P.one H
  | _ => check P.one ZFSet.omega

/-- One name chooses a coordinate with the requirements in all extensions. -/
private theorem mix (h : Ctx M.carrier θ N I J e H) (ht : t ∈ M.carrier) (htn : IsName P.P t)
    (hq : q ∈ P.P) (hx : ∀ G (hg : IsGeneric P G), q ∈ G → ∃ y,
      Coord I J e H (Q.eval hg) (genericSubmodel P N G) y (val G t)) :
    ∃ s ∈ Q.B, ForcesMem P q s Q.qP ∧ ∀ G (hg : IsGeneric P G), q ∈ G →
      Coord I J e H (Q.eval hg) (genericSubmodel P N G) (val G s) (val G t) := by
  obtain ⟨φ, -, hφ⟩ := raw_formula.{u}
  have hN := h.model.elem.1
  have hck {x : ZFSet.{u}} (hx : x ∈ M.carrier) := check_mem P.one_mem hx
  have h1 := h.model.trans h.index
  have h2 := h.model.trans h.rows
  have h3 := h.model.trans h.rel
  have h5 : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let Φ r s := Forces P φ r (args Q I J e H N s t)
  have hm {s} (hs : s ∈ Q.B) (i : ℕ) : args Q I J e H N s t i ∈ M.carrier := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [Q.Q_P_mem, Q.Q_le_mem, genericSubmodelName_mem P hN, trans Q.B_mem hs, ht, hck h1,
      hck h2, hck h3, hck h.hits, hck h5]
  have he {s} (hs : s ∈ Q.B) (i : ℕ) : IsName P.P (args Q I J e H N s t i) := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [Q.Q_P_name, Q.Q_le_name, isName_genericSubmodelName P N, Q.B_names _ hs, htn,
      isName_check P.one_mem_P _, isName_check P.one_mem_P _, isName_check P.one_mem_P _,
      isName_check P.one_mem_P _, isName_check P.one_mem_P _]
  have hdef : Definable2 M.carrier Φ := by
    let f : ℕ → ℕ := fun
      | 0 => 9 | 1 => 0 | 2 => 1 | 3 => 2 | 4 => 10 | 5 => 3 | 6 => 4 | 7 => 5 | 8 => 6
      | 9 => 7 | _ => 8
    have h := (((((((((((definable_forces P φ).reindex f).spec Q.Q_P_mem).spec Q.Q_le_mem).spec
      (genericSubmodelName_mem P hN)).spec ht).spec (hck h1)).spec (hck h2)).spec
        (hck h3)).spec (hck h.hits)).spec (hck h5))
    refine h.of_iff fun ρ _ ↦ ?_
    apply iff_of_eq
    change Forces P φ _ _ = Forces P φ _ _
    congr 1
    funext i
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
  have hi {s G} (hs : s ∈ Q.B) (hg : IsGeneric P G) :
      Coord I J e H (Q.eval hg) (genericSubmodel P N G) (val G s) (val G t) ↔
      ∃ r ∈ G, Φ r s := by
    rw [← truth_lemma hg φ (hm hs) (he hs),
      hφ (genericExtension M.carrier P.P G) (M.extend P hg).model.trans
        (val G ∘ args Q I J e H N s t)
        (fun i ↦ ⟨_, hm hs i, he hs i, rfl⟩), ← raw_iff]
    simp only [Function.comp_apply, args, val_check hg.one_mem, genericSubmodel, Q.eval_P,
      Q.eval_le]
  have hd (r) (hr : r ∈ P.P) (hrq : P.Le r q) :
      ∃ v ∈ P.P, P.Le v r ∧ ∃ s ∈ Q.B, Φ v s := by
    obtain ⟨G, hg, hrg⟩ := exists_generic M P hr
    obtain ⟨y, hy⟩ := hx G hg (hg.upward hrg hq hrq)
    have hym : y ∈ (M.extend P hg).carrier := trans (Q.eval hg).P_mem hy.1.1
    obtain ⟨σ, hσ, hσn, hv⟩ := hym
    obtain ⟨a, ha, haf⟩ := (truth_mem hg hσ Q.Q_P_mem hσn Q.Q_P_name).mp
      (by rw [hv, ← Q.eval_P hg]; exact hy.1.1)
    obtain ⟨s, hs, hse⟩ := Q.B_full a (hg.subset ha) σ hσ hσn haf
    have heq : val G s = y := ((truth_eq hg (trans Q.B_mem hs) hσ (Q.B_names _ hs) hσn).mpr
      ⟨a, ha, hse⟩).trans hv
    obtain ⟨b, hb, hf⟩ := (hi hs hg).mp (heq.symm ▸ hy)
    obtain ⟨v, hv, hvr, hvb⟩ := hg.directed hrg hb
    exact ⟨v, hg.subset hv, hvr, s, hs, Forces.mono hf hvb⟩
  obtain ⟨A, μ, ha, haa, hspec, hpred, hμ, hμn⟩ :=
    mixName_exists M P hq Q.B_mem Q.B_names hdef hd
  have hall {G} (hg : IsGeneric P G) (hqg : q ∈ G) :
      Coord I J e H (Q.eval hg) (genericSubmodel P N G) (val G μ) (val G t) := by
    obtain ⟨a, hag, ham⟩ := LaverHitting.generic_meets hg hqg ha haa.1 hpred
    obtain ⟨-, s, hs, hf, heq⟩ := hspec a ham
    rw [(truth_eq hg hμ (trans Q.B_mem hs) hμn (Q.B_names _ hs)).mpr ⟨a, hag, heq⟩]
    exact (hi hs hg).mpr ⟨a, hag, hf⟩
  have hmem : ForcesMem P q μ Q.qP :=
    (forcesMem_iff_forall_generic M P hq hμ Q.Q_P_mem hμn Q.Q_P_name).mpr fun G hg hqg ↦ by
      rw [← Q.eval_P hg]
      exact (hall hg hqg).1.1
  obtain ⟨s, hs, heq⟩ := Q.B_full q hq μ hμ hμn hmem
  have hfinal (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      Coord I J e H (Q.eval hg) (genericSubmodel P N G) (val G s) (val G t) := by
    rw [(truth_eq hg (trans Q.B_mem hs) hμ (Q.B_names _ hs) hμn).mpr ⟨q, hqg, heq⟩]
    exact hall hg hqg
  refine ⟨s, hs, ?_, hfinal⟩
  refine (forcesMem_iff_forall_generic M P hq (trans Q.B_mem hs) Q.Q_P_mem
    (Q.B_names _ hs) Q.Q_P_name).mpr fun G hg hqg ↦ ?_
  rw [← Q.eval_P hg]
  exact (hfinal G hg hqg).1.1

/-- The generic submodel has the parameters of the preservation theorem. -/
theorem Ctx.extend (h : Ctx M.carrier θ N I J e H) (hproper : IsProperIn M.carrier P)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hpN : P.P ∈ N) (hlN : P.le ∈ N)
    (ho : P.one ∈ N) (hq : IsNGenericIn M.carrier P N q) {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    (hqg : q ∈ G) : Ctx (M.extend P hg).carrier θ (genericSubmodel P N G) I J e H := by
  have hck {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel P N G :=
    (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, h.model.check_mem ho hx,
      isName_check P.one_mem_P _, val_check hg.one_mem _⟩
  refine ⟨⟨subset_genericExtension P hg.one_mem h.model.mem,
    isRegularCardinalIn_of_mem_heredCardLtIn M P h.model.mem h.model.regular h.model.omega
      (h.model.elem.2.2.1 hpN) hg, ?_,
    elemSubmodel_generic_extension M P h.model.mem h.model.regular h.model.omega hpow h.model.elem
      hpN hlN hq hg hqg⟩, hck h.index, hck h.rows, hck h.rel,
    subset_genericExtension P hg.one_mem h.hits, fun n i hi ↦ hck (h.sub n i hi), h.full⟩
  rw [proper_preserves_aleph1 M P hproper hg]
  exact h.model.large

/-- Above a guarded generic condition we choose the next coordinate. -/
private theorem coordinate (h : Ctx M.carrier θ N I J e H)
    (hp : powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (ha : twoStepP M P Q ∈ N) (hb : twoStepLe M P Q ∈ N)
    (hpN : P.P ∈ N) (hlN : P.le ∈ N) (hoN : P.one ∈ N)
    (hq : IsNGenericIn M.carrier P N q) (hguard : Guard I J e H P N q)
    (ht : t ∈ N) (htn : IsName P.P t) (hproper : IsProperIn M.carrier P)
    (hstep : ∀ G (hg : IsGeneric P G), q ∈ G →
      OneStep (M.extend P hg).carrier (Q.eval hg) θ (genericSubmodel P N G) I J e H) :
    ∃ s, ZFSet.pair q s ∈ twoStepP M P Q ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q s) ∧
      ∀ G (hg : IsGeneric P G), q ∈ G →
        Coord I J e H (Q.eval hg) (genericSubmodel P N G) (val G s) (val G t) := by
  have hm := h.model
  obtain ⟨A, haM, han, hinj, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M P Q hm.mem hm.regular hm.omega hm.elem ha
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M P Q hm.mem hm.regular hm.omega hm.elem hb hoN P.one_mem_P
      P.le_one hmem hav
  have hpH := hm.elem.2.2.1 hpN
  have hpow := twoStep_powerset_P_mem_heredCardLtIn M P Q hm.mem hm.regular hm.omega hpH hp
  have hs (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      ∃ y, Coord I J e H (Q.eval hg) (genericSubmodel P N G) y (val G t) := by
    have hG := h.extend hproper hpow hpN hlN hoN hq hg hqg
    have he := hG.model.elem
    have hc : (Q.eval hg).P ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨A, haN, han, hav G hg⟩
    have hd : (Q.eval hg).le ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨L, hl, hln, hlv G hg⟩
    have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M P Q hm.mem hm.regular hm.omega hp haM han
      hinj hmem hg hG.model.regular (he.2.2.1 hc) (hav G hg)
    have main {x : ZFSet.{u}} (hx : x ∈ genericSubmodel P N G) (hxQ : x ∈ (Q.eval hg).P) :=
      hstep G hg hqg hG hc hd hpowQ (hguard.hits h hpow hpN hlN hoN hg hqg) x hx hxQ
    by_cases hv : val G t ∈ (Q.eval hg).P
    · obtain ⟨y, hy, hygen, hyhit⟩ :=
        main ((mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, ht, htn, rfl⟩) hv
      exact ⟨y, hygen, fun _ ↦ hy, hyhit⟩
    obtain ⟨x, hxN, hxQ⟩ := hG.model.pick hc ⟨_, (Q.eval hg).one_mem_P⟩
    obtain ⟨y, -, hygen, hyhit⟩ := main hxN hxQ
    exact ⟨y, hygen, fun e ↦ (hv e).elim, hyhit⟩
  obtain ⟨s, hS, hf, hg⟩ := mix Q h (hm.trans ht) htn hq.1 hs
  have hpair : ZFSet.pair q s ∈ twoStepP M P Q := mem_twoStepP.mpr ⟨hq.1, hS, hf⟩
  exact ⟨s, hpair, twoStep_isNGeneric_of_forced M P Q hm.mem hm.regular hm.omega hp hm.elem
    hpN hlN hpair hq (fun G hG hqG ↦ (hg G hG hqG).1), hg⟩

/-- Densely below the chosen two-step condition one can witness a hit. -/
private theorem transfer (h : Ctx M.carrier θ N I J e H) (ho : P.one ∈ N)
    (hf : F ∈ N) (hs : F ⊆ ZFSet.prod (twoStepP M P Q) I)
    (hu : Table I J e (twoStepPoset M P Q) F)
    (hg : ∀ K (hk : IsGeneric P K), q ∈ K →
      Coord I J e H (Q.eval hk) (genericSubmodel P N K) (val K s) (val K t))
    {u d n : ZFSet.{u}} (hn : n ∈ ZFSet.omega)
    (hle : (twoStepPoset M P Q).Le (ZFSet.pair u d) (ZFSet.pair q s)) :
    ∃ p σ a b, (twoStepPoset M P Q).Le (ZFSet.pair p σ) (ZFSet.pair u d) ∧
      (twoStepPoset M P Q).Le (ZFSet.pair p σ) (ZFSet.pair a b) ∧
      ∃ i ∈ I, ZFSet.pair (ZFSet.pair a b) i ∈ F ∧ ZFSet.pair n i ∈ H := by
  obtain ⟨hud, hqs, huq, hds⟩ := twoStepPoset_le_iff.mp hle
  obtain ⟨K, hk, huk⟩ := exists_generic M P huq.mem_left
  have hqk := hk.upward huk huq.mem_right huq
  have hd := (mem_twoStepP.mp hud).2.1
  have hS := (mem_twoStepP.mp hqs).2.1
  have hval : (Q.eval hk).Le (val K d) (val K s) := by
    change ZFSet.pair _ _ ∈ (Q.eval hk).le
    rw [Q.eval_le hk, ← val_opairName hk.one_mem]
    exact (truth_mem hk (opairName_mem P.one_mem (trans Q.B_mem hd) (trans Q.B_mem hS))
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names _ hd) (Q.B_names _ hS))
      Q.Q_le_name).mpr ⟨u, huk, hds⟩
  obtain ⟨Z, he, heu, heq⟩ := quotient Q h ho hf hs hu hk
  obtain ⟨v, hv, hvd, x, -, hvx, i, hi, hxi, hni⟩ :=
    (hg K hk hqk).2.2 Z he heu n hn _ hval.mem_left hval
  obtain ⟨a, hak, b, hfi, rfl⟩ := heq x i hxi
  obtain ⟨hab, -⟩ := ZFSet.pair_mem_prod.mp (hs hfi)
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  obtain ⟨p, σ, hp, hpa, -⟩ := common Q hk huk hak hud hab ⟨v, hv, hvd, hvx⟩
    (check_mem P.one_mem (singleton_mem h0)) (isName_check P.one_mem_P _) ZFSet.omega_zero
    (by rw [val_check hk.one_mem]; exact ZFSet.mem_singleton.mpr rfl)
  exact ⟨p, σ, a, b, hp, hpa, i, hi, hfi, hni⟩

end TwoStep

section Stages

variable {κ γ β p r : ZFSet.{u}} (S : CSIterSpec M κ) (hγ : γ ∈ κ)
  (hγ1 : insert γ γ ∈ insert κ κ)

/-- Pull back a table along insertion of the last coordinate. -/
private theorem pullback (h : Ctx M.carrier θ N I J e H) (hg : γ ∈ N) (ha : (P S hγ1).P ∈ N)
    (hb : (steps S hγ).P ∈ N) (hd : D ∈ N) (hu : Table I J e (P S hγ1) D) :
    ∃ F ∈ N, F ⊆ ZFSet.prod (steps S hγ).P I ∧ Table I J e (steps S hγ) F ∧
      ∀ u σ i, ZFSet.pair (ZFSet.pair u σ) i ∈ F →
        ZFSet.pair (insert (ZFSet.pair γ σ) u) i ∈ D := by
  let F := ZFSet.sep (fun x ↦ ∃ z ∈ (steps S hγ).P, ∃ i ∈ I, x = ZFSet.pair z i ∧
    ∃ u σ, z = ZFSet.pair u σ ∧ ∃ p ∈ (P S hγ1).P, (∀ x ∈ p, x = ZFSet.pair γ σ ∨ x ∈ u) ∧
      ZFSet.pair γ σ ∈ p ∧ (∀ x ∈ u, x ∈ p) ∧ ZFSet.pair p i ∈ D) (ZFSet.prod (steps S hγ).P I)
  have hF : F ∈ N := by
    refine h.model.sep (h.prod hb h.index) (.bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and
      (.bex_pair 1 (.bex 7 ((PureDelta0.ball 0 ((PureDelta0.isPair 10 2 0).or
        (PureDelta0.mem 0 3))).and ((PureDelta0.pair_mem 9 1 0).and
          ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and (PureDelta0.pair_mem 0 3 10)))))))))
      [(steps S hγ).P, I, (P S hγ1).P, γ, D] (by simp [ha, hb, hg, hd, h.index])
      fun _ _ ↦ Iff.rfl
  refine ⟨F, hF, ZFSet.sep_subset, ?_, ?_⟩
  · intro z hz m hm
    obtain ⟨u, -, σ, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
      (show z ∈ twoStepP M (stage S hγ) (csIterStageQ M S hγ) from hz))
    obtain ⟨hp, -, -⟩ := csIter_succ_insert S hγ hγ1 hz
    obtain ⟨i, hi, hrow, d, hd', hdp, hdi⟩ := hu _ hp m hm
    obtain ⟨hle, he⟩ := project S hγ hγ1 hdp hz
    refine ⟨i, hi, hrow, _, hle.mem_left, hle, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hle.mem_left, hi⟩, _, hle.mem_left, _, hi, rfl, _, _, rfl,
        insert (ZFSet.pair γ (apply d γ)) (restrict d γ), by rwa [he], ?_⟩⟩
    exact ⟨fun _ hx ↦ ZFSet.mem_insert_iff.mp hx, ZFSet.mem_insert _ _,
      fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx, by rwa [he]⟩
  intro u σ i hie
  obtain ⟨-, _, -, _, -, he, a, b, hr, p, -, hx, hb', ha', hpi⟩ := ZFSet.mem_sep.mp hie
  obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.trans hr)
  have hep : p = insert (ZFSet.pair γ σ) u := by
    ext x
    rw [ZFSet.mem_insert_iff]
    exact ⟨hx x, fun hor ↦ hor.elim (fun heq ↦ heq ▸ hb') (ha' x)⟩
  rwa [← hep]

private theorem guard_insert (h : Ctx M.carrier θ N I J e H)
    (hgn : γ ∈ N) (ha : (P S hγ1).P ∈ N) (hb : (steps S hγ).P ∈ N)
    (hpair : ZFSet.pair q s ∈ (steps S hγ).P)
    (hg : ∀ K (hk : IsGeneric (stage S hγ) K), q ∈ K →
      Coord I J e H ((csIterStageQ M S hγ).eval hk) (genericSubmodel (stage S hγ) N K)
        (val K s) (val K t)) :
    Guard I J e H (P S hγ1) N (insert (ZFSet.pair γ s) q) := by
  have ho : (stage S hγ).one ∈ N :=
    elemSubmodel_empty_mem h.model.mem h.model.regular h.model.omega h.model.elem.2.2 ⟨_, ha⟩
  intro D hd hu n hn v _ hv
  obtain ⟨F, hf, hs, hfu, hfi⟩ := pullback S hγ hγ1 h hgn ha hb hd hu
  obtain ⟨hle, he⟩ := project S hγ hγ1 hv hpair
  obtain ⟨u, σ, a, b, huv, hua, i, hi, hif, hni⟩ :=
    transfer (csIterStageQ M S hγ) h ho hf hs hfu hg hn hle
  have hv' := insert_le S hγ hγ1 huv
  rw [he] at hv'
  have ha' := insert_le S hγ hγ1 hua
  exact ⟨_, hv'.mem_left, hv', _, ha'.mem_right, ha', i, hi, hfi a b i hif, hni⟩

private theorem master_insert (h : Model M.carrier θ N) (hgn : γ ∈ N) (hb : (steps S hγ).P ∈ N)
    (hβ : β ∈ insert κ κ) (hbg : β ⊆ γ) (hp : p ∈ (P S hγ1).P)
    (hm : Master (stage S hγ) N β r (restrict p γ) q)
    (ht : γ ∈ dom p → t = apply p γ) (hpair : ZFSet.pair q s ∈ (steps S hγ).P)
    (hgen : IsNGenericIn M.carrier (steps S hγ) N (ZFSet.pair q s))
    (hg : ∀ K (hk : IsGeneric (stage S hγ) K), q ∈ K →
      Coord I J e H ((csIterStageQ M S hγ).eval hk) (genericSubmodel (stage S hγ) N K)
        (val K s) (val K t)) :
    Master (P S hγ1) N β r p (insert (ZFSet.pair γ s) q) := by
  have hi := ZFSet.mem_insert_of_mem κ hγ
  obtain ⟨-, hr, he⟩ := csIter_succ_insert S hγ hγ1 hpair
  refine ⟨by rw [← restrict_restrict_of_subset hbg, hr, hm.1],
    csIter_succ_isNGeneric_of_twoStep S h.mem h.regular h.omega hγ hγ1 h.elem hgn hb
      hpair hgen, fun v hv hve hvp ↦ ?_⟩
  have hvq := csIter_le_restrict S hi hγ1 hve
  rw [hr] at hvq
  have hvβ := proj_le hi hvp (lift_le hi hbg (ForcingPoset.Le.refl (res_mem hβ hp))).mem_left
  have hvc := hm.2.2 _ hvq.mem_left hvq (by rwa [restrict_restrict_of_subset hbg])
  refine le_of_tail hv hp hvc ?_
  intro δ hd hn hδ _ K hk hvk
  have heq : δ = γ := (ZFSet.mem_insert_iff.mp hd).resolve_right hn
  subst δ
  obtain ⟨hdv, hlev⟩ := eval_le hve hd (mem_dom.mpr ⟨s, ZFSet.mem_insert _ _⟩) hk hvk
  rw [he] at hlev
  have hqk := hk.upward hvk hvq.mem_right hvq
  have hpk := hk.upward hvk hvc.mem_right hvc
  have hs := (hg K hk hqk).2.1
  rw [ht hδ] at hs
  refine ⟨hdv, hlev.trans (hs ?_)⟩
  let Q := csIterStageQ M S hγ
  obtain ⟨ha, hf⟩ := ((mem_csIterP S hγ1).mp hp).2.2.2.2 γ hd hδ
  rw [Q.eval_P hk]
  exact (truth_mem hk (trans Q.B_mem ha) Q.Q_P_mem (Q.B_names _ ha) Q.Q_P_name).mpr
    ⟨_, hpk, hf⟩

/-- **The successor step.** -/
theorem extends_succ (h : Ctx M.carrier θ N I J e H) (hproper : CSIterAllProper M S)
    (hS : Stage S hγ1 θ N) (hgn : γ ∈ N)
    (hstep : ∀ K (hK : IsGeneric (stage S hγ) K),
      (∃ q ∈ K, IsNGenericIn M.carrier (stage S hγ) N q) →
      OneStep (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) θ
        (genericSubmodel (stage S hγ) N K) I J e H)
    (ih : Extends S N I J e H (ZFSet.mem_insert_of_mem _ hγ)) : Extends S N I J e H hγ1 := by
  intro β q p hβ hsub hbn hqg hguard hpn hp
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hm := h.model
  by_cases he : β = insert γ γ
  · subst β
    exact ⟨q, ⟨res_self hqg.1, hqg, fun _ _ _ hle ↦ by rwa [res_self hp] at hle⟩, hguard⟩
  have hbg : β ⊆ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp (hsub hx) with rfl | hxg
    · apply False.elim
      apply he
      ext z
      refine ⟨fun hz ↦ hsub hz, fun hz ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hx
      exact (csIter_isOrdinal S hβ).isTransitive _ hx hz'
    exact hxg
  have hgs : γ ⊆ insert γ γ := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  have hSγ := hS.earlier hm hi hgs hgn
  obtain ⟨hb, hc, hw''⟩ := csIter_reflect_twoStep S hm.mem hm.regular hm.omega hγ1 hS.power hm.elem
    hS.carrier hS.order (ZFSet.mem_insert γ γ) hgn
  obtain ⟨r, hr, hrg⟩ := ih hβ hbg hbn hqg hguard (hm.restrict_mem hpn hgn) (res_mem hi hp)
  obtain ⟨t, ht, htn, hte⟩ := LaverHitting.prescribed S hγ hγ1 hm hgn hpn hp
  have ho : (stage S hγ).one ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hSγ.carrier⟩
  obtain ⟨s, hpair, hgen, hgood⟩ := coordinate (csIterStageQ M S hγ) h hw'' hb hc hSγ.carrier
    hSγ.order ho hr.2.1 hrg ht htn
    (csIter_isProper_of_shelahIH S hi (csIter_shelah_extension S hproper hi))
    fun K hK hrK ↦ hstep K hK ⟨r, hrK, hr.2.1⟩
  exact ⟨_, master_insert S hγ hγ1 hm hgn hb hβ hbg hp hr hte hpair hgen hgood,
    guard_insert S hγ hγ1 h hgn hS.carrier hb hpair hgood⟩

/-- **Guarded conditions for iterations.** Let `N` be a countable elementary submodel containing a
countable support iteration of proper posets, and suppose that the columns of `H` meet the members
of `N` which meet all rows. If this property of `N[K]` can be kept at each stage in `N`, then below
each condition in `N` there is a guarded generic condition. -/
theorem exists_guarded (h : Ctx M.carrier θ N I J e H) (hproper : CSIterAllProper M S)
    (hS : Stage S (ZFSet.mem_insert κ κ) θ N) (hκN : κ ∈ N) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hhit : Hits I J e H N)
    (hstep : ∀ γ (hγ : γ ∈ κ), γ ∈ N → ∀ K (hK : IsGeneric (stage S hγ) K),
      (∃ q ∈ K, IsNGenericIn M.carrier (stage S hγ) N q) →
      OneStep (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) θ
        (genericSubmodel (stage S hγ) N K) I J e H)
    (hpN : p ∈ N) (hp : p ∈ (P S (ZFSet.mem_insert κ κ)).P) :
    ∃ r, (P S (ZFSet.mem_insert κ κ)).Le r p ∧
      IsNGenericIn M.carrier (P S (ZFSet.mem_insert κ κ)) N r ∧
      Guard I J e H (P S (ZFSet.mem_insert κ κ)) N r := by
  have hm := h.model
  have hκo := csIter_isOrdinal S (ZFSet.mem_insert κ κ)
  have h0 : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, h.index⟩
  have h0κ : (∅ : ZFSet.{u}) ∈ insert κ κ := by
    rcases hκo.mem_trichotomous ZFSet.isOrdinal_empty with h | h | h
    · exact (ZFSet.notMem_empty _ h).elim
    · exact ZFSet.mem_insert_iff.mpr (.inl h.symm)
    · exact ZFSet.mem_insert_of_mem _ h
  have hE {x : ZFSet.{u}} (hx : x ∈ (P S h0κ).P) : x = ∅ := by
    rw [← res_self (hk := h0κ) hx]
    refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
    obtain ⟨-, a, ha, -⟩ := mem_restrict.mp hz
    exact ZFSet.notMem_empty _ ha
  have h1 : (∅ : ZFSet.{u}) ∈ (P S h0κ).P := (P S h0κ).one_mem_P
  have hle {x y : ZFSet.{u}} (hx : x ∈ (P S h0κ).P) (hy : y ∈ (P S h0κ).P) :
      (P S h0κ).Le x y := by
    rw [hE hx, hE hy]
    exact .refl h1
  have hS0 := hS.earlier hm h0κ (ZFSet.empty_subset κ) h0
  obtain ⟨r, hr, hrg⟩ := extends_of_succ S h hS hκN hlim (fun γ hγ hγN ih ↦
      extends_succ S hγ (ZFSet.mem_insert_of_mem _ (hlim γ hγ)) h hproper
        (hS.earlier hm _ (hκo.isTransitive _ (hlim γ hγ))
          (elemSubmodel_insert_mem hm.mem hm.regular hm.omega hm.elem.2.2 hγN hγN)) hγN
        (hstep γ hγ hγN) ih) (ZFSet.mem_insert κ κ) hκN h0κ (ZFSet.empty_subset κ) h0
    (q := ∅) ⟨h1, fun D hD hDs hDd v hv ↦ by
      obtain ⟨d, hd, hdN⟩ := hm.pick hD (by
        obtain ⟨d, hd, -⟩ := hDd ∅ h1
        exact ⟨d, hd⟩)
      exact ⟨d, ZFSet.mem_inter.mpr ⟨hdN, hd⟩, v, hv.mem_left, .refl hv.mem_left,
        hle hv.mem_left (hDs hdN)⟩⟩
    (fun D hD hT n hn v hv _ ↦ by
      have hW : ZFSet.sep (fun i ↦ ZFSet.pair ∅ i ∈ D) I ∈ N := hm.section_mem h.index hD h0
      obtain ⟨i, hi, hni⟩ := hhit _ hW ⟨ZFSet.sep_subset, fun m hm' ↦ by
        obtain ⟨i, hi, hrow, a, ha, -, h⟩ := hT ∅ h1 m hm'
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hE ha ▸ h⟩, hrow⟩⟩ n hn
      obtain ⟨hi, hiD⟩ := ZFSet.mem_sep.mp hi
      exact ⟨v, hv, .refl hv, ∅, h1, hle hv h1, i, hi, hiD, hni⟩) hpN hp
  refine ⟨r, hr.2.2 r hr.2.1.1 (.refl hr.2.1.1) ?_, hr.2.1, hrg⟩
  rw [hE (res_mem h0κ hp)]
  exact (P S (ZFSet.mem_insert κ κ)).le_one r hr.2.1.1

end Stages

end TopologyByExample.Forcing.GradedFull
