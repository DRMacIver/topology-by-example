/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Pieces
public import TopologyByExample.Forcing.Miller.Stage
public import TopologyByExample.Forcing.Miller.ChainCondition
public import TopologyByExample.Forcing.TreeIteration.Basic
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# The countable support iteration of Mathias forcing

Conditions of Mathias forcing are coded by sets of finite sequences, so the iterands have names
among the nice names for such sets. This gives the iteration of length `ω₂`, its chain condition
over a model of CH, and its fusion orders.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Mathias

section StageNames

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The name parameters for the bounded formula of the Mathias order. -/
def mathiasTestEnv (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | 2 => check ∅ (finSeqs ZFSet.omega.{u})
  | _ => check ∅ ZFSet.omega.{u}

/-- The order of Mathias forcing is given by a bounded formula. -/
theorem mathiasOrder_pure : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    OrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := delta0_orderOn 0 1 2 3

/-- Uniform forcing predicate for the Mathias order at an iteration stage. -/
def MathiasForcesLe (M : Set ZFSet.{u}) (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le mathiasOrder_pure.{u}.exists_formula.choose p (mathiasTestEnv σ τ)

/-- The formula which forces the order between two names is definable. -/
theorem DefinablePred.mathiasForcesLe (P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ MathiasForcesLe M (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  have he := empty_mem M
  have h := uniformForces (M := M) mathiasOrder_pure.{u}.exists_formula.choose
    (P + 2) (le + 2) (p + 2) (fun | 0 => σ + 2 | 1 => τ + 2 | 2 => 0 | _ => 1)
  refine ((h.spec (check_mem he (finSeqs_mem_of_mem omega_mem))).spec
    (check_mem he omega_mem)).of_iff fun ρ _ ↦ ?_
  unfold MathiasForcesLe
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ | _ <;> rfl

/-- The uniform test gives the Mathias order after evaluating names in a generic extension. -/
theorem mathiasForcesLe_iff (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ τ : ZFSet.{u}}
    (hσ : σ ∈ M.carrier) (hτ : τ ∈ M.carrier) (hσn : IsName P.P σ) (hτn : IsName P.P τ) :
    (∃ p ∈ G, MathiasForcesLe M.carrier P.P P.le p σ τ) ↔
      (mathiasPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) := by
  have he := empty_mem M.carrier
  have hρ : ∀ i, mathiasTestEnv σ τ i ∈ M.carrier := by
    rintro (_ | _ | _ | _)
    · exact hσ
    · exact hτ
    · exact check_mem he (finSeqs_mem_of_mem omega_mem)
    · exact check_mem he omega_mem
  have hn : ∀ i, IsName P.P (mathiasTestEnv σ τ i) := by
    rintro (_ | _ | _ | _)
    · exact hσn
    · exact hτn
    · exact isName_check (ho ▸ P.one_mem_P) _
    · exact isName_check (ho ▸ P.one_mem_P) _
  have ht := truth_lemma hG mathiasOrder_pure.{u}.exists_formula.choose hρ hn
  have hm (i) : (val G ∘ mathiasTestEnv σ τ) i ∈ (M.extend P hG).carrier :=
    ⟨_, hρ i, hn i, rfl⟩
  have hr := mathiasOrder_pure.{u}.exists_formula.choose_spec.2
    (M.extend P hG).carrier trans _ hm
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans ?_)
  apply hr.trans
  simp only [Function.comp_apply, mathiasTestEnv, val_check (ho ▸ hG.one_mem)]
  exact (orderOn_iff (hm 0) (hm 1)).trans mem_mathiasLe.symm

/-- The canonical name of the largest condition is a nice name. -/
theorem check_top_mem_laverNiceB (P : ForcingPoset M) (ho : P.one = ∅) :
    check (∅ : ZFSet.{u}) (code ∅ ZFSet.omega) ∈ laverNiceB M P.P P.le := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  refine (mem_laverNiceB P.P_mem).mpr ⟨check_mem h0M (code_mem h0M omega_mem), fun z hz ↦ ?_,
    fun _ _ _ _ _ _ h1 h2 hne ↦ ?_⟩
  · obtain ⟨s, hs, rfl⟩ := mem_check.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_finSeqsCkImg.mpr ⟨s, ZFSet.sep_subset hs, rfl⟩, h0P⟩
  · obtain ⟨_, _, hE1⟩ := mem_check.mp h1
    obtain ⟨_, _, hE2⟩ := mem_check.mp h2
    exact (hne ((ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm)).elim

/-- A name for the set of Mathias conditions in the next generic extension. -/
def mathiasStageQP (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ MathiasForcesLe M P le p τ τ) (laverNiceB M P le) P

/-- A name for the Mathias order in the next generic extension. -/
def mathiasStageQle (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  let B := laverNiceB M P le
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ B, ∃ τ ∈ B,
    z = opairName ∅ σ τ ∧ MathiasForcesLe M P le p σ τ) (opairNameAmbient M B) P

variable {P le : ZFSet.{u}}

/-- The name of the iterand belongs to the ground model. -/
theorem mathiasStageQP_mem (hP : P ∈ M) (hl : le ∈ M) : mathiasStageQP M P le ∈ M := by
  refine pairSep_mem ?_ (laverNiceB_mem hP hl) hP
  exact ((DefinablePred.mathiasForcesLe 0 1 3 2 2).spec hP).spec hl

/-- The name of the order of the iterand belongs to the ground model. -/
theorem mathiasStageQle_mem (hP : P ∈ M) (hl : le ∈ M) : mathiasStageQle M P le ∈ M := by
  have hb := laverNiceB_mem hP hl
  refine pairSep_mem ?_ (opairNameAmbient_mem hb) hP
  exact DefinablePred.bex_const trans hb (DefinablePred.bex_const trans hb
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      (((DefinablePred.mathiasForcesLe 0 1 5 3 2).spec hP).spec hl)))

/-- The members of the name of the order. -/
theorem mem_mathiasStageQle (hP : P ∈ M) (hl : le ∈ M) {z : ZFSet.{u}} :
    z ∈ mathiasStageQle M P le ↔ ∃ σ ∈ laverNiceB M P le, ∃ τ ∈ laverNiceB M P le,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ MathiasForcesLe M P le p σ τ := by
  rw [mathiasStageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, opairName_mem_ambient (laverNiceB_mem hP hl) hσ hτ, p, hp, rfl, σ, hσ, τ, hτ,
      rfl, h⟩

/-- The name of the iterand is definable from the preceding forcing. -/
theorem definable_mathiasStageQP (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ ↦ ρ 2 = mathiasStageQP M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem mathiasStageQP_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 3
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (DefinablePred.mathiasForcesLe 4 5 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, mathiasStageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩

/-- The name of the order is definable from the preceding forcing. -/
theorem definable_mathiasStageQle (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ ↦ ρ 2 = mathiasStageQle M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem mathiasStageQle_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 4 ((DefinablePred.pairOpairName 4 2 1 0).and
      (DefinablePred.mathiasForcesLe 5 6 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_mathiasStageQle (hρ 1) (hρ 2)]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩

end StageNames

section StageEval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include ho

/-- The name of the iterand is a name. -/
theorem isName_mathiasStageQP : IsName P.P (mathiasStageQP M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_of_mem_laverNiceB P ho hτ⟩

/-- The name of the order of the iterand is a name. -/
theorem isName_mathiasStageQle : IsName P.P (mathiasStageQle M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := (mem_mathiasStageQle P.P_mem P.le_mem).mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P)
    (isName_of_mem_laverNiceB P ho hs) (isName_of_mem_laverNiceB P ho ht)⟩

include hG

/-- Every Mathias condition of the generic extension has a nice name. -/
theorem exists_niceName_mathias {p : ZFSet.{u}} (hp : p ∈ mathiasP (M.extend P hG).carrier) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, val G τ = p := by
  have hs : p ⊆ finSeqs ZFSet.omega := by
    obtain ⟨s, A, -, rfl⟩ := mem_mathiasP.mp hp
    exact ZFSet.sep_subset
  obtain ⟨σ, hm, hn, rfl⟩ := trans mathiasP_mem hp
  obtain ⟨τ, ht, hv⟩ := exists_laverNiceB_equiv M P ho hm hn
  refine ⟨τ, ht, (hv G hG).trans (ZFSet.ext fun _ ↦ ?_)⟩
  rw [ZFSet.mem_inter]
  exact ⟨And.left, fun hx ↦ ⟨hx, hs hx⟩⟩

/-- The forced order between nice names, in terms of the generic extensions. -/
theorem mathiasForcesLe_iff_nice {σ τ : ZFSet.{u}} (hs : σ ∈ laverNiceB M.carrier P.P P.le)
    (ht : τ ∈ laverNiceB M.carrier P.P P.le) :
    (∃ p ∈ G, MathiasForcesLe M.carrier P.P P.le p σ τ) ↔
      (mathiasPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) :=
  mathiasForcesLe_iff M P ho hG ((mem_laverNiceB P.P_mem).mp hs).1
    ((mem_laverNiceB P.P_mem).mp ht).1 (isName_of_mem_laverNiceB P ho hs)
    (isName_of_mem_laverNiceB P ho ht)

/-- The name of the iterand evaluates to the Mathias conditions of the extension. -/
theorem val_mathiasStageQP :
    val G (mathiasStageQP M.carrier P.P P.le) = mathiasP (M.extend P hG).carrier := by
  ext T
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, q, -, he, hf⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ((mathiasForcesLe_iff_nice M P ho hG hs hs).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, ht, rfl⟩ := exists_niceName_mathias M P ho hG h
    obtain ⟨p, hg, hf⟩ := (mathiasForcesLe_iff_nice M P ho hG ht ht).mpr
      ((mathiasPoset (M.extend P hG).carrier).le_refl _ h)
    exact ⟨τ, p, ZFSet.mem_pairSep.mpr ⟨τ, ht, p, hG.subset hg, rfl, hf⟩, hg, rfl⟩

/-- The name of the order evaluates to the order of Mathias forcing in the extension. -/
theorem val_mathiasStageQle :
    val G (mathiasStageQle M.carrier P.P P.le) = mathiasLe (M.extend P hG).carrier := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := (mem_mathiasStageQle P.P_mem P.le_mem).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (mathiasForcesLe_iff_nice M P ho hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨-, S, T, rfl, -⟩ := ZFSet.mem_sep.mp hz
    have hl : (mathiasPoset (M.extend P hG).carrier).Le S T := hz
    obtain ⟨σ, hs, rfl⟩ := exists_niceName_mathias M P ho hG hl.mem_left
    obtain ⟨τ, ht, rfl⟩ := exists_niceName_mathias M P ho hG hl.mem_right
    obtain ⟨p, hg, hf⟩ := (mathiasForcesLe_iff_nice M P ho hG hs ht).mpr hz
    exact ⟨_, p, (mem_mathiasStageQle P.P_mem P.le_mem).mpr
      ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg, val_opairName he⟩

end StageEval

variable (M : CTM.{u})

/-- The Mathias iterand over a forcing whose top element is `∅`. -/
def mathiasStageForced (P : ForcingPoset M.carrier) (ho : P.one = ∅) : ForcedPosetData M P where
  B := laverNiceB M.carrier P.P P.le
  qP := mathiasStageQP M.carrier P.P P.le
  qLe := mathiasStageQle M.carrier P.P P.le
  qOne := check ∅ (code ∅ ZFSet.omega)
  B_mem := laverNiceB_mem P.P_mem P.le_mem
  Q_P_mem := mathiasStageQP_mem P.P_mem P.le_mem
  Q_le_mem := mathiasStageQle_mem P.P_mem P.le_mem
  Q_one_mem := check_mem (empty_mem _) (code_mem (empty_mem _) omega_mem)
  B_names := fun _ ht ↦ isName_of_mem_laverNiceB P ho ht
  Q_P_name := isName_mathiasStageQP M P ho
  Q_le_name := isName_mathiasStageQle M P ho
  Q_one_name := isName_check (ho ▸ P.one_mem_P) _
  Q_one_mem_B := check_top_mem_laverNiceB P ho
  evalPoset := fun {G} hG ↦ ⟨mathiasPoset (M.extend P hG).carrier,
    (val_mathiasStageQP M P ho hG).symm, (val_mathiasStageQle M P ho hG).symm,
    (val_check (ho ▸ hG.one_mem) _).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_laverNiceB_equiv M P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr ((mem_laverNiceB P.P_mem).mp ht).1 hs
      (isName_of_mem_laverNiceB P ho ht) hsn).mpr fun G hG hg ↦ ?_⟩
    have hm := (truth_mem hG hs (mathiasStageQP_mem P.P_mem P.le_mem) hsn
      (isName_mathiasStageQP M P ho)).mpr ⟨r, hg, hf⟩
    rw [val_mathiasStageQP M P ho hG, mem_mathiasP] at hm
    obtain ⟨s, A, -, he⟩ := hm
    rw [hval G hG]
    ext x
    rw [ZFSet.mem_inter]
    exact ⟨And.left, fun hx ↦ ⟨hx, ZFSet.sep_subset (he ▸ hx)⟩⟩

/-- The specification of the countable support iteration of Mathias forcing of length `ω₂`. -/
def mathiasIterSpec : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := fun _ ↦ laverNiceB M.carrier
  stageQP := fun _ ↦ mathiasStageQP M.carrier
  stageQle := fun _ ↦ mathiasStageQle M.carrier
  stageQone := fun _ _ _ ↦ check ∅ (code ∅ ZFSet.omega)
  stageB_mem := fun _ _ _ _ ↦ laverNiceB_mem
  stageQP_mem := fun _ _ _ _ ↦ mathiasStageQP_mem
  stageQle_mem := fun _ _ _ _ ↦ mathiasStageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ check_mem (empty_mem _) (code_mem (empty_mem _) omega_mem)
  stageB_def := (definable_laverNiceB M.carrier).reindex (· + 1)
  stageQP_def := (definable_mathiasStageQP M.carrier).reindex (· + 1)
  stageQle_def := (definable_mathiasStageQle M.carrier).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨mathiasStageForced M P ho, rfl, rfl, rfl, rfl⟩

/-- The countable support iteration of Mathias forcing of length `ω₂`. -/
def mathiasIterPoset : ForcingPoset M.carrier :=
  csIterPoset M (mathiasIterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand evaluates to Mathias forcing of the preceding extension. -/
theorem mathiasIterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (mathiasIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (mathiasIterSpec M) hγ).eval hK = mathiasPoset (M.extend _ hK).carrier := by
  let P := csIterPoset M (mathiasIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let Q := csIterStageQ M (mathiasIterSpec M) hγ
  have hp : (Q.eval hK).P = mathiasP (M.extend P hK).carrier := by
    rw [Q.eval_P hK, csIterStageQ_QP]
    exact val_mathiasStageQP M P rfl hK
  have hl : (Q.eval hK).le = mathiasLe (M.extend P hK).carrier := by
    rw [Q.eval_le hK, csIterStageQ_Qle]
    exact val_mathiasStageQle M P rfl hK
  have ho : (Q.eval hK).one = code ∅ ZFSet.omega.{u} := by
    rw [Q.eval_one hK, csIterStageQ_Qone]
    exact val_check (show (∅ : ZFSet.{u}) ∈ K from hK.one_mem) _
  change Q.eval hK = _
  cases h : Q.eval hK
  simp only [h] at hp hl ho
  subst hp hl ho
  rfl

/-- All iterands of the Mathias iteration are proper. -/
theorem mathiasIterSpec_allProper : CSIterAllProper M (mathiasIterSpec M) := by
  intro γ hγ K hK
  rw [mathiasIterStageQ_eval M hγ hK]
  exact mathiasPoset_isProper

/-- The iteration of Mathias forcing is proper. -/
theorem mathiasIterPoset_isProper : IsProperIn M.carrier (mathiasIterPoset M) :=
  csIter_isProper _ (mathiasIterSpec_allProper M)

/-- The iterands are invariant under the isomorphisms used for the chain condition. -/
theorem mathiasIterSpec_isoFixed : CSIterStageIsoFixed M (mathiasIterSpec M) := by
  apply csIterStageIsoFixed_of_finSeqs
  intro γ hγ K hK T ht
  rw [mathiasIterStageQ_eval M hγ hK] at ht
  obtain ⟨s, A, -, rfl⟩ := mem_mathiasP.mp ht
  exact ZFSet.sep_subset

/-- Over a model of CH, the iteration of Mathias forcing has the `ℵ₂`-chain condition. -/
theorem mathiasIterPoset_hasAleph2CC (hCH : CHIn M.carrier) :
    HasAleph2CC M.carrier (mathiasIterPoset M) :=
  (hasKappaCC_aleph2In_iff _).mp
    (csIter_hasAleph2CC_of_ch _ hCH (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M))

/-- Over CH, all initial segments of the iteration satisfy the `ℵ₂`-chain condition. -/
theorem mathiasIter_stage_hasAleph2CC (hCH : CHIn M.carrier)
    {γ : ZFSet.{u}} (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasAleph2CC M.carrier (csIterPoset M (mathiasIterSpec M) hγ) :=
  csIter_stage_hasAleph2CC _ (mathiasIterPoset_hasAleph2CC M hCH) hγ

/-- The fusion orders of the iteration of Mathias forcing. -/
@[instance_reducible] def mathiasTreeIteration : TreeIteration.{u} where
  spec := mathiasIterSpec
  proper := mathiasIterSpec_allProper
  poset := mathiasPoset
  eval := fun N {_} hξ {_} hG ↦ mathiasIterStageQ_eval N hξ hG
  leAt N _ := LeAt N
  le h := h.le
  refl h := LeAt.refl h
  test ρ := LeAtOn (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)
  pure := delta0_leAtOn 0 1 2 3 4
  test_iff {N} _ {_ _ _} hr ht := leAtOn_iff (trans (mathiasPoset N).P_mem hr)
    (trans (mathiasPoset N).P_mem ht)
  fusion hs hf hd := fusion_bound hs hf hd
  width n := 2 ^ n
  narrow := fun {_} [_] {_ _} hT n hA ha hd {_} [_] D ↦ Mathias.narrow hT n hA ha hd D

end TopologyByExample.Forcing
