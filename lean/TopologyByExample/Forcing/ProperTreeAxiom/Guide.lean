/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Collapse.ToAlephOne
public import TopologyByExample.Forcing.Iteration.CS.ExtendGeneric
public import TopologyByExample.Forcing.LargeCardinals.StageClosure
public import TopologyByExample.Forcing.LargeCardinals.UltrapowerSets
public import TopologyByExample.Forcing.LargeCardinals.UltrapowerSubsets
public import TopologyByExample.Forcing.Names.MixTwo
public import TopologyByExample.Forcing.Names.PairFormula
public import TopologyByExample.Forcing.ProperForcingAxiom.Collapses
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
public import TopologyByExample.Forcing.ProperForcingAxiom.Graph
public import TopologyByExample.Forcing.ProperForcingAxiom.Holds
public import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
public import TopologyByExample.Forcing.ProperForcingAxiom.Lift
public import TopologyByExample.Forcing.ProperForcingAxiom.MixNames
public import TopologyByExample.Forcing.ProperForcingAxiom.Powers
public import TopologyByExample.Forcing.ProperForcingAxiom.Reflection
public import TopologyByExample.Forcing.ProperForcingAxiom.Size
public import TopologyByExample.Forcing.ProperForcingAxiom.StageFormulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Stages
public import TopologyByExample.Forcing.ProperForcingAxiom.Ultrapower
public import TopologyByExample.Forcing.ProperForcingAxiom.UltrapowerProper
public import TopologyByExample.Forcing.ProperTreeAxiom.Kept
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.OpenColouring.Statement
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A guide which uses only posets of a given class

The iteration for the proper forcing axiom is guided by a function `f`, whose values are triples
of names for posets. Given a formula, we replace `f` by a function `g` with `g β = f β` if stage `β`
of the iteration guided by `g` forces the formula of the triple `f β`, and `g β = ∅` otherwise. This
is a recursion, because stage `β` depends only on the values of `g` below `β`.

The defining clause of `g` is given by a formula, so that it passes through elementary embeddings.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

section Congruence

variable {M : CTM.{u}} {κ κ' f f' : ZFSet.{u}}

/-- Stage `α` of the iteration depends only on the guide below `α`. -/
theorem pfaIter_stage_congr (hκ : κ ∈ M.carrier) (hκo : ZFSet.IsOrdinal κ) (hf : f ∈ M.carrier)
    (hf' : f' ∈ M.carrier) (hF : IsFunction f) (hF' : IsFunction f') (α : ZFSet.{u})
    (hα : α ∈ M.carrier) (hαo : ZFSet.IsOrdinal α)
    (h : ∀ β ∈ α, ∀ y, ZFSet.pair β y ∈ f ↔ ZFSet.pair β y ∈ f') :
    csIterP M (pfaIterSpec M hκ hκo hf) α = csIterP M (pfaIterSpec M hκ hκo hf') α ∧
      csIterLe M (pfaIterSpec M hκ hκo hf) α = csIterLe M (pfaIterSpec M hκ hκo hf') α := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    let S := pfaIterSpec M hκ hκo hf
    let S' := pfaIterSpec M hκ hκo hf'
    have ih (β) (hβ : β ∈ α) := ih β hβ (trans hα hβ) (hαo.mem hβ)
      fun γ hγ ↦ h γ (hαo.isTransitive.mem_trans hγ hβ)
    have hs (β) (hβ : β ∈ α) (P le : ZFSet.{u}) :
        S.stageB β P le = S'.stageB β P le ∧ S.stageQP β P le = S'.stageQP β P le ∧
          S.stageQle β P le = S'.stageQle β P le := by
      change pfaStageB M.carrier f β P le = pfaStageB M.carrier f' β P le ∧
        pfaStageQP M.carrier f β P le = pfaStageQP M.carrier f' β P le ∧
        pfaStageQle M.carrier f β P le = pfaStageQle M.carrier f' β P le
      by_cases hg : PFAStageGood M.carrier f β P le
      · obtain ⟨-, QP, Qle, Qone, hm, hg⟩ := hg
        obtain ⟨h1, h2, -, h3⟩ := pfaStageGood_eq hF hm hg
        obtain ⟨h1', h2', -, h3'⟩ := pfaStageGood_eq hF' ((h β hβ _).mp hm) hg
        exact ⟨h3.trans h3'.symm, h1.trans h1'.symm, h2.trans h2'.symm⟩
      · have hg' : ¬ PFAStageGood M.carrier f' β P le := fun ⟨_, QP, Qle, Qone, hm, h'⟩ ↦
          hg ⟨hF, QP, Qle, Qone, (h β hβ _).mpr hm, h'⟩
        obtain ⟨h1, h2, -, h3⟩ := pfaStageNotGood_eq hg
        obtain ⟨h1', h2', -, h3'⟩ := pfaStageNotGood_eq hg'
        exact ⟨h3.trans h3'.symm, h1.trans h1'.symm, h2.trans h2'.symm⟩
    have hP : csIterP M S α = csIterP M S' α := by
      ext p
      rw [mem_csIterP_raw S hα, mem_csIterP_raw S' hα]
      refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun hd ↦
        and_congr_right fun _ ↦ forall₂_congr fun β hβ ↦ ?_
      rw [(ih β (hd hβ)).1, (ih β (hd hβ)).2, (hs β (hd hβ) _ _).1, (hs β (hd hβ) _ _).2.1]
    refine ⟨hP, ?_⟩
    have hsub (S : CSIterSpec M κ) :
        csIterLe M S α ⊆ ZFSet.prod (csIterP M S α) (csIterP M S α) := by
      unfold csIterLe csIterStepLe
      exact ZFSet.sep_subset
    have key (p q : ZFSet.{u}) :
        ZFSet.pair p q ∈ csIterLe M S α ↔ ZFSet.pair p q ∈ csIterLe M S' α := by
      rw [mem_csIterLe_raw S hα, mem_csIterLe_raw S' hα, hP]
      refine and_congr_right fun _ ↦ and_congr_right fun hq ↦ and_congr_right fun _ ↦
        forall₂_congr fun β hβ ↦ ?_
      have hd := ((mem_csIterP_raw S' hα).mp hq).2.2.1 hβ
      rw [(ih β hd).1, (ih β hd).2, (hs β hd _ _).2.2]
    ext z
    constructor
    · intro hz
      obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (hsub S hz)
      exact (key p q).mp hz
    · intro hz
      obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (hsub S' hz)
      exact (key p q).mpr hz

end Congruence

section Clause

/-- The value of `f` at `β` is a triple of names, and the poset which `g` gives at `β` forces `ψ` of
the triple and `w`. The variable `e` stands for the empty set. -/
def Allowed (ψ : ZFFormula) (T : Set ZFSet.{u}) (g f β w e : ZFSet.{u}) : Prop :=
  ∃ P ∈ T, ∃ le ∈ T, ∃ A ∈ T, ∃ L ∈ T, ∃ o ∈ T, ∃ s ∈ T, ∃ t ∈ T, ∃ y ∈ T,
    s = ZFSet.pair P le ∧ ZFSet.pair β s ∈ g ∧ t = ZFSet.pair A L ∧ y = ZFSet.pair t o ∧
      ZFSet.pair β y ∈ f ∧ Realize T (forcesF ψ) (envCons P (envCons le (envCons e
        (envCons A (envCons L (envCons o (envCons w fun _ ↦ e)))))))

theorem allowed_def (ψ : ZFFormula) : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    Allowed ψ T (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  refine PureFormula.of_iff (.ex (.ex (.ex (.ex (.ex (.ex (.ex (.ex (.and
    (PureDelta0.isPair 7 6 2).toPureFormula (.and (PureDelta0.pair_mem 10 2 8).toPureFormula
    (.and (PureDelta0.isPair 5 4 1).toPureFormula (.and (PureDelta0.isPair 1 3 0).toPureFormula
    (.and (PureDelta0.pair_mem 10 0 9).toPureFormula
    (PureFormula.realize (forcesF ψ)
      (fun | 0 => 7 | 1 => 6 | 2 => 12 | 3 => 5 | 4 => 4 | 5 => 3 | 6 => 11 | _ => 12)
      )))))))))))))) fun T _ ρ _ ↦ ?_
  refine exists_congr fun P ↦ and_congr_right fun _ ↦ exists_congr fun le ↦ and_congr_right fun _ ↦
    exists_congr fun A ↦ and_congr_right fun _ ↦ exists_congr fun L ↦ and_congr_right fun _ ↦
    exists_congr fun o ↦ and_congr_right fun _ ↦ exists_congr fun s ↦ and_congr_right fun _ ↦
    exists_congr fun t ↦ and_congr_right fun _ ↦ exists_congr fun y ↦ and_congr_right fun _ ↦
    and_congr Iff.rfl (and_congr Iff.rfl (and_congr Iff.rfl (and_congr Iff.rfl
      (and_congr Iff.rfl ?_))))
  refine iff_of_eq (congrArg _ (funext fun i ↦ ?_))
  rcases i with _ | _ | _ | _ | _ | _ | _ | i <;> rfl

/-- The parameters of the formula for the graph of the iteration, and a further parameter. -/
def guideEnv (w : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons trivB (envCons trivQP (envCons trivQle (envCons ZFSet.omega.{u} (envCons w fun _ ↦ ∅))))

theorem guideEnv_mem {T : Set ZFSet.{u}} [TransitiveModel T] {w : ZFSet.{u}} (hw : w ∈ T) (i : ℕ) :
    guideEnv w i ∈ T := by
  have h0 := TransitiveModel.empty_mem T
  rcases i with _ | _ | _ | _ | _ | i
  exacts [trivB_mem, trivQP_mem, trivQle_mem, omega_mem, hw, h0]

/-- The set `β` is allowed by the graph of the iteration of length `κ` guided by `r`. The last
argument contains the parameters. -/
def AllowedBy (ψ : ZFFormula) (T : Set ZFSet.{u}) (β r κ f : ZFSet.{u}) (c : ℕ → ZFSet.{u}) :
    Prop :=
  ∃ g ∈ T, Realize T isPfaIterGraphF (envCons κ (envCons r (envCons g (envCons (c 0)
    (envCons (c 1) (envCons (c 2) (envCons (c 3) fun _ ↦ c 5))))))) ∧ Allowed ψ T g f β (c 4) (c 5)

theorem allowedBy_def (ψ : ZFFormula) : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    AllowedBy ψ T (ρ 0) (ρ 1) (ρ 2) (ρ 3) (fun n ↦ ρ (n + 4)) := by
  refine PureFormula.of_iff (.ex (.and (PureFormula.realize isPfaIterGraphF
    (fun | 0 => 3 | 1 => 2 | 2 => 0 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | _ => 10))
    ((allowed_def ψ).reindex
      (fun | 0 => 0 | 1 => 4 | 2 => 1 | 3 => 9 | _ => 10)))) fun T _ ρ _ ↦ ?_
  refine exists_congr fun g ↦ and_congr_right fun _ ↦ and_congr ?_ Iff.rfl
  refine iff_of_eq (congrArg _ (funext fun i ↦ ?_))
  rcases i with _ | _ | _ | _ | _ | _ | _ | i <;> rfl

/-- The clause which defines the new guide `g` from `f`: all allowed values of `f` are taken. -/
def Closed (ψ : ZFFormula) (T : Set ZFSet.{u}) (κ g f : ZFSet.{u}) (c : ℕ → ZFSet.{u}) : Prop :=
  ∀ β ∈ κ, ∀ y ∈ T, ZFSet.pair β y ∈ f → AllowedBy ψ T β g κ f c → ZFSet.pair β y ∈ g

theorem closed_def (ψ : ZFFormula) : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    Closed ψ T (ρ 0) (ρ 1) (ρ 2) (fun n ↦ ρ (n + 3)) :=
  PureFormula.of_iff (.ball 0 (.all (.imp (PureDelta0.pair_mem 1 0 4).toPureFormula
    (.imp ((allowedBy_def ψ).reindex (fun | 0 => 1 | 1 => 3 | 2 => 2 | 3 => 4 | n + 4 => n + 5))
      (PureDelta0.pair_mem 1 0 3).toPureFormula)))) fun _ _ _ _ ↦ Iff.rfl

end Clause

section Model

variable {M : CTM.{u}} {κ f w : ZFSet.{u}} {ψ : ZFFormula}

/-- The graph of the iteration at `β` decides whether `β` is allowed. -/
theorem allowedBy_iff (hκ : κ ∈ M.carrier) (hκo : ZFSet.IsOrdinal κ) {r : ZFSet.{u}}
    (hr : r ∈ M.carrier) (hf : f ∈ M.carrier) {β : ZFSet.{u}} (hβ : β ∈ κ) :
    AllowedBy ψ M.carrier β r κ f (guideEnv w) ↔
      ∃ A L o, ZFSet.pair β (ZFSet.pair (ZFSet.pair A L) o) ∈ f ∧
        Realize M.carrier (forcesF ψ) (envCons (csIterP M (pfaIterSpec M hκ hκo hr) β)
          (envCons (csIterLe M (pfaIterSpec M hκ hκo hr) β) (envCons ∅
            (envCons A (envCons L (envCons o (envCons w fun _ ↦ ∅))))))) := by
  let S := pfaIterSpec M hκ hκo hr
  have hβM := trans hκ hβ
  constructor
  · rintro ⟨g, hg, hG, P, -, le, -, A, -, L, -, o, -, _, -, _, -, _, -, rfl, hP, rfl, rfl, h, hF⟩
    obtain rfl := eq_pfaIterFullGraph_of_realize M hκ hκo hr hg hG
    obtain ⟨α, -, h'⟩ := (mem_pfaIterFullGraph hκ hκo hr).mp hP
    obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨A, L, o, h, hF⟩
  · rintro ⟨A, L, o, h, hF⟩
    obtain ⟨hA, hL, ho⟩ := triple_components_mem hf h
    exact ⟨_, pfaIterFullGraph_mem M hκ hκo hr, realize_isPfaIterGraphF_self M hκ hκo hr,
      _, csIterP_mem S hβM, _, csIterLe_mem S hβM, A, hA, L, hL, o, ho, _,
      pair_mem (csIterP_mem S hβM) (csIterLe_mem S hβM), _, pair_mem hA hL, _,
      pair_mem (pair_mem hA hL) ho, rfl, (mem_pfaIterFullGraph hκ hκo hr).mpr
        ⟨β, ZFSet.mem_insert_of_mem κ hβ, rfl⟩, rfl, rfl, h, hF⟩

/-- One step of the recursion for the new guide. -/
def guideStep (ψ : ZFFormula) (M : Set ZFSet.{u}) (κ f w β r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : ∃ y, ZFSet.pair β y ∈ f ∧ AllowedBy ψ M β r κ f (guideEnv w) then h.choose else ∅

theorem guideStep_eq_iff (hF : IsFunction f) {T : Set ZFSet.{u}} {β r y : ZFSet.{u}} :
    y = guideStep ψ T κ f w β r ↔ (ZFSet.pair β y ∈ f ∧ AllowedBy ψ T β r κ f (guideEnv w)) ∨
      (¬ (∃ y, ZFSet.pair β y ∈ f ∧ AllowedBy ψ T β r κ f (guideEnv w)) ∧ y = ∅) := by
  unfold guideStep
  split_ifs with h
  · refine ⟨fun hy ↦ .inl (hy ▸ h.choose_spec), ?_⟩
    rintro (h' | h')
    · exact hF.2 _ _ _ h'.1 h.choose_spec.1
    · exact (h'.1 h).elim
  · exact ⟨fun hy ↦ .inr ⟨h, hy⟩, fun h' ↦ h'.elim (fun h' ↦ (h ⟨y, h'⟩).elim) And.right⟩

theorem definable_guideStep (hκ : κ ∈ M.carrier) (hf : f ∈ M.carrier) (hF : IsFunction f)
    (hw : w ∈ M.carrier) :
    Definable3 M.carrier fun β r y ↦ y = guideStep ψ M.carrier κ f w β r := by
  have h : Definable2 M.carrier fun β r ↦ AllowedBy ψ M.carrier β r κ f (guideEnv w) := by
    obtain ⟨χ, hχ⟩ := (allowedBy_def.{u} ψ).exists_formula
    refine ⟨χ.reindex (fun | 0 => 0 | 1 => 2 | n + 2 => 2 * n + 1),
      envCons κ (envCons f (guideEnv w)), ?_, fun ρ hρ ↦ ?_⟩
    · rintro (_ | _ | i)
      exacts [hκ, hf, guideEnv_mem hw i]
    rw [realize_reindex, hχ M.carrier TransitiveModel.trans]
    · refine iff_of_eq ?_
      simp only [Function.comp_apply]
      rw [show interleave ρ (envCons κ (envCons f (guideEnv w))) 0 = ρ 0 from interleave_even _ _ 0,
        show interleave ρ (envCons κ (envCons f (guideEnv w))) 2 = ρ 1 from interleave_even _ _ 1]
      simp only [interleave_odd, envCons_zero, envCons_succ]
    · have hc (i : ℕ) : envCons κ (envCons f (guideEnv w)) i ∈ M.carrier := by
        rcases i with _ | _ | i
        exacts [hκ, hf, guideEnv_mem hw i]
      have hm (i : ℕ) : interleave ρ (envCons κ (envCons f (guideEnv w))) i ∈ M.carrier := by
        unfold interleave
        split_ifs
        exacts [hρ _, hc _]
      exact fun i ↦ hm _
  have h' : Definable3 M.carrier fun β r y ↦
      (ZFSet.pair β y ∈ f ∧ AllowedBy ψ M.carrier β r κ f (guideEnv w)) ∨
      (¬ (∃ y ∈ M.carrier, ZFSet.pair β y ∈ f ∧
        AllowedBy ψ M.carrier β r κ f (guideEnv w)) ∧ y = ∅) := by
    zfdef [h]
  refine DefinablePred.of_iff h' fun ρ _ ↦ ?_
  refine Iff.trans ?_ (guideStep_eq_iff hF).symm
  refine or_congr_right (and_congr_left fun _ ↦ not_congr (exists_congr fun y ↦ ?_))
  exact ⟨And.right, fun h ↦ ⟨oca_snd_mem_of_pair_mem (trans hf h.1), h⟩⟩

/-- **The new guide.** For every guide `f` there is a guide `g` whose value at `β` is `f β` if stage
`β` of the iteration guided by `g` forces the formula, and `∅` otherwise. -/
theorem exists_guide (ψ : ZFFormula) (hκ : κ ∈ M.carrier) (hκo : ZFSet.IsOrdinal κ)
    (hf : f ∈ M.carrier) {V : ZFSet.{u}} (hfV : ZFSet.IsFunc κ V f) (hV : ∅ ∈ V)
    (hw : w ∈ M.carrier) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc κ V g ∧ Closed ψ M.carrier κ g f (guideEnv w) ∧
      ∀ β ∈ κ, ∀ y, ZFSet.pair β y ∈ g →
        y = ∅ ∨ (ZFSet.pair β y ∈ f ∧ AllowedBy ψ M.carrier β g κ f (guideEnv w)) := by
  have hF := isFunction_of_isFunc hfV
  let G := guideStep ψ M.carrier κ f w
  have hG (β r : ZFSet.{u}) : G β r = ∅ ∨ ZFSet.pair β (G β r) ∈ f := by
    rcases (guideStep_eq_iff hF).mp (rfl : G β r = _) with h | h
    exacts [.inr h.1, .inl h.2]
  have hGM (β) (_ : β ∈ M.carrier) (r) (_ : r ∈ M.carrier) : G β r ∈ M.carrier := by
    rcases hG β r with h | h
    · exact h ▸ TransitiveModel.empty_mem _
    · exact oca_snd_mem_of_pair_mem (trans hf h)
  have hd := definable_guideStep (ψ := ψ) hκ hf hF hw
  let g := wfRecGraph G κ
  have hg : g ∈ M.carrier := wfRecGraph_mem hGM hd hκ
  have hmem {a β y : ZFSet.{u}} : ZFSet.pair β y ∈ wfRecGraph G a ↔ β ∈ a ∧ y = wfRec G β := by
    rw [mem_wfRecGraph]
    constructor
    · rintro ⟨β', hβ, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨hβ, rfl⟩
    · rintro ⟨hβ, rfl⟩
      exact ⟨β, hβ, rfl⟩
  have hfun (a : ZFSet.{u}) : IsFunction (wfRecGraph G a) :=
    ⟨fun p hp ↦ let ⟨y, _, h⟩ := mem_wfRecGraph.mp hp; ⟨_, _, h⟩,
      fun _ _ _ h h' ↦ (hmem.mp h).2.trans (hmem.mp h').2.symm⟩
  have hgV : ZFSet.IsFunc κ V g := by
    refine ⟨fun p hp ↦ ?_, fun β hβ ↦ ⟨_, hmem.mpr ⟨hβ, rfl⟩, fun y hy ↦ (hmem.mp hy).2⟩⟩
    obtain ⟨β, hβ, rfl⟩ := mem_wfRecGraph.mp hp
    refine ZFSet.pair_mem_prod.mpr ⟨hβ, ?_⟩
    rw [wfRec_eq]
    rcases hG β (wfRecGraph G β) with h | h
    · exact h ▸ hV
    · exact (ZFSet.pair_mem_prod.mp (hfV.1 h)).2
  have hall {β : ZFSet.{u}} (hβ : β ∈ κ) :
      AllowedBy ψ M.carrier β (wfRecGraph G β) κ f (guideEnv w) ↔
      AllowedBy ψ M.carrier β g κ f (guideEnv w) := by
    have hr : wfRecGraph G β ∈ M.carrier := wfRecGraph_mem hGM hd (trans hκ hβ)
    rw [allowedBy_iff hκ hκo hr hf hβ, allowedBy_iff hκ hκo hg hf hβ]
    obtain ⟨h1, h2⟩ := pfaIter_stage_congr hκ hκo hr hg (hfun β) (hfun κ) β (trans hκ hβ)
      (hκo.mem hβ) fun γ hγ y ↦ by
        rw [hmem, hmem]
        exact and_congr_left fun _ ↦ iff_of_true hγ (hκo.isTransitive.mem_trans hγ hβ)
    rw [h1, h2]
  have hval {β y : ZFSet.{u}} (hβ : β ∈ κ) : ZFSet.pair β y ∈ g ↔
      (ZFSet.pair β y ∈ f ∧ AllowedBy ψ M.carrier β g κ f (guideEnv w)) ∨
      (¬ (∃ y, ZFSet.pair β y ∈ f ∧ AllowedBy ψ M.carrier β g κ f (guideEnv w)) ∧ y = ∅) := by
    rw [hmem, and_iff_right hβ, wfRec_eq, guideStep_eq_iff hF, hall hβ]
  exact ⟨g, hg, hgV, fun β hβ y _ hy h ↦ (hval hβ).mpr (.inl ⟨hy, h⟩),
    fun β hβ y hy ↦ ((hval hβ).mp hy).symm.imp And.right id⟩

end Model

end TopologyByExample.Forcing
