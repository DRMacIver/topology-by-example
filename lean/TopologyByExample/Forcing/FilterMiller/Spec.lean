/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Poset
public import TopologyByExample.Forcing.Iteration.SequenceIterands
public import TopologyByExample.Forcing.Miller.Proper
public import TopologyByExample.Forcing.Miller.Spec
import TopologyByExample.Forcing.Examples.LaverModel

/-!
# The iteration of the forcing with big families

Conditions are coded by sets of finite sequences, so the iterands have names among the nice names
for such sets. This gives the countable support iteration of length `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace FilterMiller

open TransitiveModel

section StageNames

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The name parameters for the bounded formula of the order. -/
def testEnv (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | n + 2 => check ∅ (par n)

/-- Uniform forcing predicate for the order at an iteration stage. -/
def ForcesLe (M : Set ZFSet.{u}) (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le orderOn_pure.{u}.exists_formula.choose p (testEnv σ τ)

/-- The formula which forces the order between two names is definable. -/
theorem definable_forcesLe (P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ ForcesLe M (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  have h := DefinablePred.uniformForces (M := M) orderOn_pure.{u}.exists_formula.choose
    0 1 2 (fun | 0 => 3 | 1 => 4 | n + 2 => n + 5)
  have h' := (h.fix (fun i ↦ check_mem (empty_mem M) (par_mem i)) 5).reindex
    (fun | 0 => P | 1 => le | 2 => p | 3 => σ | _ => τ)
  refine h'.of_iff fun ρ _ ↦ ?_
  unfold ForcesLe
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | i
  · rfl
  · rfl
  · simp [testEnv]

/-- The uniform test gives the order after evaluating names in a generic extension. -/
theorem forcesLe_iff (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ τ : ZFSet.{u}}
    (hσ : σ ∈ M.carrier) (hτ : τ ∈ M.carrier) (hσn : IsName P.P σ) (hτn : IsName P.P τ) :
    (∃ p ∈ G, ForcesLe M.carrier P.P P.le p σ τ) ↔
      (fmPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) := by
  have he := empty_mem M.carrier
  have hρ : ∀ i, testEnv σ τ i ∈ M.carrier := by
    rintro (_ | _ | i)
    · exact hσ
    · exact hτ
    · exact check_mem he (par_mem i)
  have hn : ∀ i, IsName P.P (testEnv σ τ i) := by
    rintro (_ | _ | i)
    · exact hσn
    · exact hτn
    · exact isName_check (ho ▸ P.one_mem_P) _
  have ht := truth_lemma hG orderOn_pure.{u}.exists_formula.choose hρ hn
  have hm (i) : (val G ∘ testEnv σ τ) i ∈ (M.extend P hG).carrier :=
    ⟨_, hρ i, hn i, rfl⟩
  have hr := orderOn_pure.{u}.exists_formula.choose_spec.2
    (M.extend P hG).carrier trans _ hm
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans ?_)
  have hv : val G ∘ testEnv σ τ = env (val G σ) (val G τ) := by
    funext i
    rcases i with _ | _ | i
    · rfl
    · rfl
    · exact val_check (ho ▸ hG.one_mem) _
  apply hr.trans
  rw [hv]
  exact (pair_mem_fmLe_iff (hm 0) (hm 1)).symm

/-- The canonical name of the largest condition is a nice name. -/
theorem check_top_mem_laverNiceB (P : ForcingPoset M) (ho : P.one = ∅) :
    check (∅ : ZFSet.{u}) (cd topPre) ∈ laverNiceB M P.P P.le := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  refine (mem_laverNiceB P.P_mem).mpr ⟨check_mem h0M realP_top.cd, fun z hz ↦ ?_,
    fun _ _ _ _ _ _ h1 h2 hne ↦ ?_⟩
  · obtain ⟨s, hs, rfl⟩ := mem_check.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_finSeqsCkImg.mpr ⟨s, ZFSet.sep_subset hs, rfl⟩, h0P⟩
  · obtain ⟨_, _, hE1⟩ := mem_check.mp h1
    obtain ⟨_, _, hE2⟩ := mem_check.mp h2
    exact (hne ((ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm)).elim

/-- A name for the set of conditions in the next generic extension. -/
def stageQP (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ ForcesLe M P le p τ τ) (laverNiceB M P le) P

/-- A name for the order in the next generic extension. -/
def stageQle (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  let B := laverNiceB M P le
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ B, ∃ τ ∈ B,
    z = opairName ∅ σ τ ∧ ForcesLe M P le p σ τ) (opairNameAmbient M B) P

variable {P le : ZFSet.{u}}

/-- The name of the iterand belongs to the ground model. -/
theorem stageQP_mem (hP : P ∈ M) (hl : le ∈ M) : stageQP M P le ∈ M := by
  refine pairSep_mem ?_ (laverNiceB_mem hP hl) hP
  exact ((definable_forcesLe 0 1 3 2 2).spec hP).spec hl

/-- The name of the order of the iterand belongs to the ground model. -/
theorem stageQle_mem (hP : P ∈ M) (hl : le ∈ M) : stageQle M P le ∈ M := by
  have hb := laverNiceB_mem hP hl
  refine pairSep_mem ?_ (opairNameAmbient_mem hb) hP
  exact DefinablePred.bex_const trans hb (DefinablePred.bex_const trans hb
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      (((definable_forcesLe 0 1 5 3 2).spec hP).spec hl)))

/-- The members of the name of the order. -/
theorem mem_stageQle (hP : P ∈ M) (hl : le ∈ M) {z : ZFSet.{u}} :
    z ∈ stageQle M P le ↔ ∃ σ ∈ laverNiceB M P le, ∃ τ ∈ laverNiceB M P le,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ ForcesLe M P le p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, opairName_mem_ambient (laverNiceB_mem hP hl) hσ hτ, p, hp, rfl, σ, hσ, τ, hτ,
      rfl, h⟩

/-- The name of the iterand is definable from the preceding forcing. -/
theorem definable_stageQP (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ ↦ ρ 2 = stageQP M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem stageQP_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 3
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (definable_forcesLe 4 5 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, stageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩

/-- The name of the order is definable from the preceding forcing. -/
theorem definable_stageQle (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ ↦ ρ 2 = stageQle M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem stageQle_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 4 ((DefinablePred.pairOpairName 4 2 1 0).and
      (definable_forcesLe 5 6 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_stageQle (hρ 1) (hρ 2)]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩

end StageNames

section StageEval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include ho

/-- The name of the iterand is a name. -/
theorem isName_stageQP : IsName P.P (stageQP M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_of_mem_laverNiceB P ho hτ⟩

/-- The name of the order of the iterand is a name. -/
theorem isName_stageQle : IsName P.P (stageQle M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := (mem_stageQle P.P_mem P.le_mem).mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P)
    (isName_of_mem_laverNiceB P ho hs) (isName_of_mem_laverNiceB P ho ht)⟩

include hG

/-- Every condition of the generic extension has a nice name. -/
theorem exists_niceName {p : ZFSet.{u}} (hp : p ∈ fmP (M.extend P hG).carrier) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, val G τ = p := by
  have hs : p ⊆ finSeqs ZFSet.omega := by
    obtain ⟨q, o, -, -, rfl⟩ := mem_fmP.mp hp
    exact cd_subset q
  obtain ⟨σ, hm, hn, rfl⟩ := trans fmP_mem hp
  obtain ⟨τ, ht, hv⟩ := exists_laverNiceB_equiv M P ho hm hn
  refine ⟨τ, ht, (hv G hG).trans (ZFSet.ext fun _ ↦ ?_)⟩
  rw [ZFSet.mem_inter]
  exact ⟨And.left, fun hx ↦ ⟨hx, hs hx⟩⟩

/-- The forced order between nice names, in terms of the generic extensions. -/
theorem forcesLe_iff_nice {σ τ : ZFSet.{u}} (hs : σ ∈ laverNiceB M.carrier P.P P.le)
    (ht : τ ∈ laverNiceB M.carrier P.P P.le) :
    (∃ p ∈ G, ForcesLe M.carrier P.P P.le p σ τ) ↔
      (fmPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) :=
  forcesLe_iff M P ho hG ((mem_laverNiceB P.P_mem).mp hs).1
    ((mem_laverNiceB P.P_mem).mp ht).1 (isName_of_mem_laverNiceB P ho hs)
    (isName_of_mem_laverNiceB P ho ht)

/-- The name of the iterand evaluates to the conditions of the extension. -/
theorem val_stageQP :
    val G (stageQP M.carrier P.P P.le) = fmP (M.extend P hG).carrier := by
  ext T
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, q, -, he, hf⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ((forcesLe_iff_nice M P ho hG hs hs).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, ht, rfl⟩ := exists_niceName M P ho hG h
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff_nice M P ho hG ht ht).mpr
      ((fmPoset (M.extend P hG).carrier).le_refl _ h)
    exact ⟨τ, p, ZFSet.mem_pairSep.mpr ⟨τ, ht, p, hG.subset hg, rfl, hf⟩, hg, rfl⟩

/-- The name of the order evaluates to the order of the forcing with big families in the
extension. -/
theorem val_stageQle :
    val G (stageQle M.carrier P.P P.le) = fmLe (M.extend P hG).carrier := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := (mem_stageQle P.P_mem P.le_mem).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (forcesLe_iff_nice M P ho hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨S, -, T, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    have hl : (fmPoset (M.extend P hG).carrier).Le S T := hz
    obtain ⟨σ, hs, rfl⟩ := exists_niceName M P ho hG hl.mem_left
    obtain ⟨τ, ht, rfl⟩ := exists_niceName M P ho hG hl.mem_right
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff_nice M P ho hG hs ht).mpr hz
    exact ⟨_, p, (mem_stageQle P.P_mem P.le_mem).mpr
      ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg, val_opairName he⟩

end StageEval

variable (M : CTM.{u})

/-- The iterand over a forcing whose top element is `∅`. -/
def stageForced (P : ForcingPoset M.carrier) (ho : P.one = ∅) : ForcedPosetData M P where
  B := laverNiceB M.carrier P.P P.le
  qP := stageQP M.carrier P.P P.le
  qLe := stageQle M.carrier P.P P.le
  qOne := check ∅ (cd topPre)
  B_mem := laverNiceB_mem P.P_mem P.le_mem
  Q_P_mem := stageQP_mem P.P_mem P.le_mem
  Q_le_mem := stageQle_mem P.P_mem P.le_mem
  Q_one_mem := check_mem (empty_mem _) (realP_top.cd)
  B_names := fun _ ht ↦ isName_of_mem_laverNiceB P ho ht
  Q_P_name := isName_stageQP M P ho
  Q_le_name := isName_stageQle M P ho
  Q_one_name := isName_check (ho ▸ P.one_mem_P) _
  Q_one_mem_B := check_top_mem_laverNiceB P ho
  evalPoset := fun {G} hG ↦ ⟨fmPoset (M.extend P hG).carrier,
    (val_stageQP M P ho hG).symm, (val_stageQle M P ho hG).symm,
    (val_check (ho ▸ hG.one_mem) _).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_laverNiceB_equiv M P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr ((mem_laverNiceB P.P_mem).mp ht).1 hs
      (isName_of_mem_laverNiceB P ho ht) hsn).mpr fun G hG hg ↦ ?_⟩
    have hm := (truth_mem hG hs (stageQP_mem P.P_mem P.le_mem) hsn
      (isName_stageQP M P ho)).mpr ⟨r, hg, hf⟩
    rw [val_stageQP M P ho hG, mem_fmP] at hm
    obtain ⟨q, o, -, -, he⟩ := hm
    rw [hval G hG]
    ext x
    rw [ZFSet.mem_inter]
    exact ⟨And.left, fun hx ↦ ⟨hx, ZFSet.sep_subset (he ▸ hx)⟩⟩

/-- The specification of the countable support iteration of length `ω₂` of the forcing with big
families. -/
def iterSpec : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := fun _ ↦ laverNiceB M.carrier
  stageQP := fun _ ↦ stageQP M.carrier
  stageQle := fun _ ↦ stageQle M.carrier
  stageQone := fun _ _ _ ↦ check ∅ (cd topPre)
  stageB_mem := fun _ _ _ _ ↦ laverNiceB_mem
  stageQP_mem := fun _ _ _ _ ↦ stageQP_mem
  stageQle_mem := fun _ _ _ _ ↦ stageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ check_mem (empty_mem _) (realP_top.cd)
  stageB_def := (definable_laverNiceB M.carrier).reindex (· + 1)
  stageQP_def := (definable_stageQP M.carrier).reindex (· + 1)
  stageQle_def := (definable_stageQle M.carrier).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨stageForced M P ho, rfl, rfl, rfl, rfl⟩

/-- The countable support iteration of length `ω₂` of the forcing with big families. -/
def iterPoset : ForcingPoset M.carrier :=
  csIterPoset M (iterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand evaluates to the forcing with big families of the preceding extension. -/
theorem iterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (iterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (iterSpec M) hγ).eval hK = fmPoset (M.extend _ hK).carrier := by
  let P := csIterPoset M (iterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let Q := csIterStageQ M (iterSpec M) hγ
  have hp : (Q.eval hK).P = fmP (M.extend P hK).carrier := by
    rw [Q.eval_P hK, csIterStageQ_QP]
    exact val_stageQP M P rfl hK
  have hl : (Q.eval hK).le = fmLe (M.extend P hK).carrier := by
    rw [Q.eval_le hK, csIterStageQ_Qle]
    exact val_stageQle M P rfl hK
  have ho : (Q.eval hK).one = cd.{u} topPre := by
    rw [Q.eval_one hK, csIterStageQ_Qone]
    exact val_check (show (∅ : ZFSet.{u}) ∈ K from hK.one_mem) _
  change Q.eval hK = _
  cases h : Q.eval hK
  simp only [h] at hp hl ho
  subst hp hl ho
  rfl

/-- The iterands are invariant under the isomorphisms used for the chain condition. -/
theorem iterSpec_isoFixed : CSIterStageIsoFixed M (iterSpec M) := by
  apply csIterStageIsoFixed_of_finSeqs
  intro γ hγ K hK T ht
  rw [iterStageQ_eval M hγ hK] at ht
  obtain ⟨q, o, -, -, rfl⟩ := mem_fmP.mp ht
  exact cd_subset q

end FilterMiller

end TopologyByExample.Forcing
