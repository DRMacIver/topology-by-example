/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Fusion
public import TopologyByExample.Forcing.Miller.Stage
public import TopologyByExample.Forcing.Miller.ChainCondition
public import TopologyByExample.Forcing.TreeIteration.Basic
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# Countable-Support Iteration of Sacks Forcing

This module defines the length-`ω₂` countable-support iteration of Sacks forcing over a countable
transitive model `M`:

- `SacksForcesLe` and `sacksStageQP` / `sacksStageQle`: uniform bounded test and stage names inside
  the `laverNiceB` pool (since `rndBinSeqs ⊆ finSeqs ω`).
- `sacksIterSpec` and `sacksIterPoset`: the `CSIterSpec` and forcing poset of length `ω₂^M`.
- `sacksIterPoset_isProper` and `sacksIterPoset_hasAleph2CC`: properness and (under CH) the
  `ℵ₂`-chain condition.
- `sacksTreeIteration : TreeIteration`: wires Sacks into the generic `TreeIteration` fusion
  framework with `width n = 2 ^ (n - 1)`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-! ## Section 1: Uniform Order Test and Stage Names -/

section StageNames

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Bounded-formula test for `(S, T) ∈ sacksLe`, with parameters
`(S, T, rndBinSeqs, ∅, 1, finSeqs ω)`. -/
def SacksOrderOn (S T B e o F : ZFSet.{u}) : Prop :=
  (S ⊆ B ∧ SacksShapeOn S e o F) ∧ (T ⊆ B ∧ SacksShapeOn T e o F) ∧ S ⊆ T

theorem PureDelta0.sacksOrder : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    SacksOrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) :=
  ((subset 0 2).and (sacksShape.reindex (fun | 0 => 0 | i + 1 => i + 3))).and
    (((subset 1 2).and (sacksShape.reindex (fun | 0 => 1 | i + 1 => i + 3))).and (subset 0 1))

/-- The name parameters for the bounded Sacks order formula. -/
def sacksTestEnv (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | 2 => check ∅ rndBinSeqs.{u}
  | 3 => check ∅ ∅
  | 4 => check ∅ (zfNat.{u} 1)
  | _ => check ∅ (finSeqs ZFSet.omega.{u})

/-- Uniform forcing predicate for the Sacks order at an iteration stage. -/
def SacksForcesLe (M : Set ZFSet.{u}) (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (PureDelta0.sacksOrder.{u}).exists_formula.choose p (sacksTestEnv σ τ)

theorem DefinablePred.sacksForcesLe (P le p σ τ : ℕ) :
    DefinablePred M (fun ρ => SacksForcesLe M (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  have he := empty_mem M
  have h1 : zfNat.{u} 1 ∈ M := trans omega_mem (zfNat_mem_omega 1)
  have h := uniformForces (M := M) (PureDelta0.sacksOrder.{u}).exists_formula.choose
    (P + 4) (le + 4) (p + 4)
    (fun | 0 => σ + 4 | 1 => τ + 4 | 2 => 0 | 3 => 1 | 4 => 2 | _ => 3)
  refine ((((h.spec (check_mem he rndBinSeqs_mem)).spec (check_mem he he)).spec
    (check_mem he h1)).spec (check_mem he (finSeqs_mem_of_mem omega_mem))).of_iff fun ρ _ => ?_
  unfold SacksForcesLe
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ | _ | _ | _ <;> rfl

/-- The uniform test recovers the Sacks order after evaluating names in a generic extension. -/
theorem sacksForcesLe_iff (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ τ : ZFSet.{u}}
    (hσ : σ ∈ M.carrier) (hτ : τ ∈ M.carrier) (hσn : IsName P.P σ) (hτn : IsName P.P τ) :
    (∃ p ∈ G, SacksForcesLe M.carrier P.P P.le p σ τ) ↔
      (sacksPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) := by
  have he := empty_mem M.carrier
  have h1 : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hρ : ∀ i, sacksTestEnv σ τ i ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _ | _)
    · exact hσ
    · exact hτ
    · exact check_mem he rndBinSeqs_mem
    · exact check_mem he he
    · exact check_mem he h1
    · exact check_mem he (finSeqs_mem_of_mem omega_mem)
  have hn : ∀ i, IsName P.P (sacksTestEnv σ τ i) := by
    rintro (_ | _ | _ | _ | _ | _)
    · exact hσn
    · exact hτn
    · exact isName_check (ho ▸ P.one_mem_P) _
    · exact isName_check (ho ▸ P.one_mem_P) _
    · exact isName_check (ho ▸ P.one_mem_P) _
    · exact isName_check (ho ▸ P.one_mem_P) _
  have ht := truth_lemma hG (PureDelta0.sacksOrder.{u}).exists_formula.choose hρ hn
  have hm (i) : (val G ∘ sacksTestEnv σ τ) i ∈ (M.extend P hG).carrier :=
    ⟨_, hρ i, hn i, rfl⟩
  have hr := PureDelta0.sacksOrder.{u}.exists_formula.choose_spec.2
    (M.extend P hG).carrier trans _ hm
  refine Iff.trans (exists_congr fun p => and_congr_right fun hp =>
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans ?_)
  apply hr.trans
  simp only [Function.comp_apply, sacksTestEnv, val_check (ho ▸ hG.one_mem)]
  rw [sacksPoset_le_iff]
  exact ⟨fun ⟨hs, ht, h⟩ => ⟨⟨hm 0, hs⟩, ⟨hm 1, ht⟩, h⟩,
    fun ⟨hs, ht, h⟩ => ⟨hs.2, ht.2, h⟩⟩

/-- `check ∅ rndBinSeqs` belongs to the `laverNiceB` pool whenever `P.one = ∅`. -/
theorem check_rndBinSeqs_mem_laverNiceB (P : ForcingPoset M) (ho : P.one = ∅) :
    check (∅ : ZFSet.{u}) rndBinSeqs.{u} ∈ laverNiceB M P.P P.le := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  refine (mem_laverNiceB P.P_mem).mpr ⟨check_mem h0M rndBinSeqs_mem, fun z hz => ?_,
    fun _ _ _ _ _ _ h1 h2 hne => ?_⟩
  · obtain ⟨s, hs, rfl⟩ := mem_check.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_finSeqsCkImg.mpr ⟨s, rndBinSeqs_subset_finSeqs hs, rfl⟩, h0P⟩
  · obtain ⟨_, _, hE1⟩ := mem_check.mp h1
    obtain ⟨_, _, hE2⟩ := mem_check.mp h2
    exact (hne ((ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm)).elim

/-- A name for the Sacks trees in the next generic extension. -/
def sacksStageQP (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p => SacksForcesLe M P le p τ τ) (laverNiceB M P le) P

/-- A name for the Sacks order in the next generic extension. -/
def sacksStageQle (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  let B := laverNiceB M P le
  ZFSet.pairSep (fun z p => ∃ σ ∈ B, ∃ τ ∈ B,
    z = opairName ∅ σ τ ∧ SacksForcesLe M P le p σ τ) (opairNameAmbient M B) P

variable {P le : ZFSet.{u}}

theorem sacksStageQP_mem (hP : P ∈ M) (hl : le ∈ M) : sacksStageQP M P le ∈ M := by
  refine pairSep_mem ?_ (laverNiceB_mem hP hl) hP
  exact ((DefinablePred.sacksForcesLe 0 1 3 2 2).spec hP).spec hl

theorem sacksStageQle_mem (hP : P ∈ M) (hl : le ∈ M) : sacksStageQle M P le ∈ M := by
  have hb := laverNiceB_mem hP hl
  refine pairSep_mem ?_ (opairNameAmbient_mem hb) hP
  exact DefinablePred.bex_const trans hb (DefinablePred.bex_const trans hb
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      (((DefinablePred.sacksForcesLe 0 1 5 3 2).spec hP).spec hl)))

theorem mem_sacksStageQle (hP : P ∈ M) (hl : le ∈ M) {z : ZFSet.{u}} :
    z ∈ sacksStageQle M P le ↔ ∃ σ ∈ laverNiceB M P le, ∃ τ ∈ laverNiceB M P le,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ SacksForcesLe M P le p σ τ := by
  rw [sacksStageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, opairName_mem_ambient (laverNiceB_mem hP hl) hσ hτ, p, hp, rfl, σ, hσ, τ, hτ,
      rfl, h⟩

theorem definable_sacksStageQP (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => ρ 2 = sacksStageQP M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem sacksStageQP_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 3
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (DefinablePred.sacksForcesLe 4 5 0 1 1)))))).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, sacksStageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ => he ▸ h, fun h => ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩

theorem definable_sacksStageQle (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => ρ 2 = sacksStageQle M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem sacksStageQle_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 4 ((DefinablePred.pairOpairName 4 2 1 0).and
      (DefinablePred.sacksForcesLe 5 6 0 2 1))))))).of_iff fun ρ hρ => ?_
  rw [mem_sacksStageQle (hρ 1) (hρ 2)]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ => he ▸ h, fun h => ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩

end StageNames

/-! ## Section 2: Stage Evaluation, Iteration Specification, Properness, and ℵ₂-c.c. -/

section StageEval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include ho

theorem isName_sacksStageQP : IsName P.P (sacksStageQP M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_of_mem_laverNiceB P ho hτ⟩

theorem isName_sacksStageQle : IsName P.P (sacksStageQle M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := (mem_sacksStageQle P.P_mem P.le_mem).mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P)
    (isName_of_mem_laverNiceB P ho hs) (isName_of_mem_laverNiceB P ho ht)⟩

include hG

/-- Every Sacks tree in the generic extension has a nice name in `laverNiceB`. -/
theorem exists_niceName_sacks {T : ZFSet.{u}} (hT : IsSacksTree (M.extend P hG).carrier T) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, val G τ = T := by
  obtain ⟨σ, hm, hn, rfl⟩ := hT.1
  obtain ⟨τ, ht, hv⟩ := exists_laverNiceB_equiv M P ho hm hn
  refine ⟨τ, ht, (hv G hG).trans (ZFSet.ext fun _ => ?_)⟩
  rw [ZFSet.mem_inter]
  exact ⟨And.left, fun hx => ⟨hx, rndBinSeqs_subset_finSeqs (hT.2.1 hx)⟩⟩

theorem sacksForcesLe_iff_nice {σ τ : ZFSet.{u}} (hs : σ ∈ laverNiceB M.carrier P.P P.le)
    (ht : τ ∈ laverNiceB M.carrier P.P P.le) :
    (∃ p ∈ G, SacksForcesLe M.carrier P.P P.le p σ τ) ↔
      (sacksPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) :=
  sacksForcesLe_iff M P ho hG ((mem_laverNiceB P.P_mem).mp hs).1
    ((mem_laverNiceB P.P_mem).mp ht).1 (isName_of_mem_laverNiceB P ho hs)
    (isName_of_mem_laverNiceB P ho ht)

theorem val_sacksStageQP :
    val G (sacksStageQP M.carrier P.P P.le) = sacksP (M.extend P hG).carrier := by
  ext T
  rw [mem_val, mem_sacksP]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, q, -, he, hf⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (sacksPoset_le_iff.mp ((sacksForcesLe_iff_nice M P ho hG hs hs).mp
      ⟨p, hg, hf⟩)).1
  · intro h
    obtain ⟨τ, ht, rfl⟩ := exists_niceName_sacks M P ho hG h
    obtain ⟨p, hg, hf⟩ := (sacksForcesLe_iff_nice M P ho hG ht ht).mpr
      (sacksPoset_le_iff.mpr ⟨h, h, fun _ hx => hx⟩)
    exact ⟨τ, p, ZFSet.mem_pairSep.mpr ⟨τ, ht, p, hG.subset hg, rfl, hf⟩, hg, rfl⟩

theorem val_sacksStageQle :
    val G (sacksStageQle M.carrier P.P P.le) = sacksLe (M.extend P hG).carrier := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := (mem_sacksStageQle P.P_mem P.le_mem).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (sacksForcesLe_iff_nice M P ho hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨-, S, T, rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨hS, hT, -⟩ := mem_sacksLe.mp hz
    obtain ⟨σ, hs, rfl⟩ := exists_niceName_sacks M P ho hG hS
    obtain ⟨τ, ht, rfl⟩ := exists_niceName_sacks M P ho hG hT
    obtain ⟨p, hg, hf⟩ := (sacksForcesLe_iff_nice M P ho hG hs ht).mpr hz
    exact ⟨_, p, (mem_sacksStageQle P.P_mem P.le_mem).mpr
      ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg, val_opairName he⟩

end StageEval

variable (M : CTM.{u})

/-- The Sacks iterand over a forcing whose top element is `∅`. -/
def sacksStageForced (P : ForcingPoset M.carrier) (ho : P.one = ∅) : ForcedPosetData M P where
  B := laverNiceB M.carrier P.P P.le
  qP := sacksStageQP M.carrier P.P P.le
  qLe := sacksStageQle M.carrier P.P P.le
  qOne := check ∅ rndBinSeqs.{u}
  B_mem := laverNiceB_mem P.P_mem P.le_mem
  Q_P_mem := sacksStageQP_mem P.P_mem P.le_mem
  Q_le_mem := sacksStageQle_mem P.P_mem P.le_mem
  Q_one_mem := check_mem (empty_mem _) rndBinSeqs_mem
  B_names := fun _ ht => isName_of_mem_laverNiceB P ho ht
  Q_P_name := isName_sacksStageQP M P ho
  Q_le_name := isName_sacksStageQle M P ho
  Q_one_name := isName_check (ho ▸ P.one_mem_P) _
  Q_one_mem_B := check_rndBinSeqs_mem_laverNiceB P ho
  evalPoset := fun {G} hG => ⟨sacksPoset (M.extend P hG).carrier,
    (val_sacksStageQP M P ho hG).symm, (val_sacksStageQle M P ho hG).symm,
    (val_check (ho ▸ hG.one_mem) _).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_laverNiceB_equiv M P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr ((mem_laverNiceB P.P_mem).mp ht).1 hs
      (isName_of_mem_laverNiceB P ho ht) hsn).mpr fun G hG hg => ?_⟩
    have hm := (truth_mem hG hs (sacksStageQP_mem P.P_mem P.le_mem) hsn
      (isName_sacksStageQP M P ho)).mpr ⟨r, hg, hf⟩
    rw [val_sacksStageQP M P ho hG, mem_sacksP] at hm
    rw [hval G hG]
    ext x
    rw [ZFSet.mem_inter]
    exact ⟨And.left, fun hx => ⟨hx, rndBinSeqs_subset_finSeqs (hm.2.1 hx)⟩⟩

/-- The specification of the length-`ω₂` countable-support Sacks iteration. -/
def sacksIterSpec : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := fun _ => laverNiceB M.carrier
  stageQP := fun _ => sacksStageQP M.carrier
  stageQle := fun _ => sacksStageQle M.carrier
  stageQone := fun _ _ _ => check ∅ rndBinSeqs.{u}
  stageB_mem := fun _ _ _ _ => laverNiceB_mem
  stageQP_mem := fun _ _ _ _ => sacksStageQP_mem
  stageQle_mem := fun _ _ _ _ => sacksStageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ => check_mem (empty_mem _) rndBinSeqs_mem
  stageB_def := (definable_laverNiceB M.carrier).reindex (· + 1)
  stageQP_def := (definable_sacksStageQP M.carrier).reindex (· + 1)
  stageQle_def := (definable_sacksStageQle M.carrier).reindex (· + 1)
  stage_forced := fun _ _ P ho => ⟨sacksStageForced M P ho, rfl, rfl, rfl, rfl⟩

/-- The length-`ω₂` countable-support Sacks iteration poset. -/
def sacksIterPoset : ForcingPoset M.carrier :=
  csIterPoset M (sacksIterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand evaluates to Sacks forcing in the preceding extension. -/
theorem sacksIterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (sacksIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (sacksIterSpec M) hγ).eval hK = sacksPoset (M.extend _ hK).carrier := by
  let P := csIterPoset M (sacksIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let Q := csIterStageQ M (sacksIterSpec M) hγ
  have hp : (Q.eval hK).P = sacksP (M.extend P hK).carrier := by
    rw [Q.eval_P hK, csIterStageQ_QP]
    exact val_sacksStageQP M P rfl hK
  have hl : (Q.eval hK).le = sacksLe (M.extend P hK).carrier := by
    rw [Q.eval_le hK, csIterStageQ_Qle]
    exact val_sacksStageQle M P rfl hK
  have ho : (Q.eval hK).one = rndBinSeqs.{u} := by
    rw [Q.eval_one hK, csIterStageQ_Qone]
    exact val_check (show (∅ : ZFSet.{u}) ∈ K from hK.one_mem) _
  change Q.eval hK = _
  cases h : Q.eval hK
  simp only [h] at hp hl ho
  subst hp hl ho
  rfl

theorem sacksIterSpec_allProper : CSIterAllProper M (sacksIterSpec M) := by
  intro γ hγ K hK
  rw [sacksIterStageQ_eval M hγ hK]
  exact sacksPoset_isProper

/-- The countable-support Sacks iteration is proper. -/
theorem sacksIterPoset_isProper : IsProperIn M.carrier (sacksIterPoset M) :=
  csIter_isProper _ (sacksIterSpec_allProper M)

theorem sacksIterSpec_isoFixed : CSIterStageIsoFixed M (sacksIterSpec M) := by
  apply csIterStageIsoFixed_of_finSeqs
  intro γ hγ K hK T ht
  rw [sacksIterStageQ_eval M hγ hK] at ht
  exact (mem_sacksP.mp ht).subset_finSeqs

/-- Under CH, the countable-support Sacks iteration has the `ℵ₂`-chain condition. -/
theorem sacksIterPoset_hasAleph2CC (hCH : CHIn M.carrier) :
    HasAleph2CC M.carrier (sacksIterPoset M) :=
  (hasKappaCC_aleph2In_iff _).mp
    (csIter_hasAleph2CC_of_ch _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M))

theorem sacksIter_stage_hasAleph2CC (hCH : CHIn M.carrier)
    {γ : ZFSet.{u}} (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasAleph2CC M.carrier (csIterPoset M (sacksIterSpec M) hγ) :=
  csIter_stage_hasAleph2CC _ (sacksIterPoset_hasAleph2CC M hCH) hγ

/-- Uniform fusion, narrowing, and definability instance for the Sacks iteration. -/
@[instance_reducible] def sacksTreeIteration : TreeIteration.{u} where
  spec := sacksIterSpec
  proper := sacksIterSpec_allProper
  poset := sacksPoset
  eval := fun N {_} hξ {_} hG => sacksIterStageQ_eval N hξ hG
  leAt := SacksLeAt
  le h := h.le
  refl h := SacksLeAt.refl (mem_sacksP.mp h)
  test ρ := ρ 0 ⊆ ρ 1 ∧ SacksKeepOn (ρ 2) (ρ 3) (ρ 4) (ρ 0) (ρ 1)
  pure := (PureDelta0.subset 0 1).and (PureDelta0.sacksKeepOn 2 3 4 0 1)
  test_iff hr ht :=
    ⟨fun h => ⟨sacksPoset_le_iff.mpr ⟨mem_sacksP.mp hr, mem_sacksP.mp ht, h.1⟩, h.2⟩,
      fun h => ⟨h.subset, h.2⟩⟩
  fusion hs hf hd := sacks_fusion hs hf hd
  width := sacksWidth
  narrow := fun {_} [_] {_ _} hT n hA ha hd {_} [_] D =>
    sacks_narrow_antichain (mem_sacksP.mp hT) n hA ha hd D

end TopologyByExample.Forcing
