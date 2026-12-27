/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.Iteration.UniformForces
public import TopologyByExample.Forcing.Miller.Tree

/-!
# The countable support iteration of Miller forcing

The conditions of the iterand at a stage are the nice names for subsets of the set of all finite
sequences which are forced to be Miller trees. One bounded formula tests both the carrier and the
order. The evaluation of the iterand is Miller forcing of the model at that stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-! ### Uniformly testing forced inclusion of Miller conditions

One bounded formula tests both the carrier and the order. Applying it
to a name twice tests membership in the carrier alone. -/

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A bounded test for a pair in the Miller order. -/
def MillerOrderOn (S T e F w : ZFSet.{u}) : Prop :=
  (S ⊆ F ∧ MillerShapeOn S e F w) ∧ (T ⊆ F ∧ MillerShapeOn T e F w) ∧ S ⊆ T

theorem PureDelta0.millerOrder : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerOrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  ((subset 0 3).and (millerShape.reindex (fun | 0 => 0 | i + 1 => i + 2))).and
    (((subset 1 3).and (millerShape.reindex (· + 1))).and (subset 0 1))

/-- The name parameters of the bounded Miller order formula. -/
def millerTestEnv (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | 2 => check ∅ ∅
  | 3 => check ∅ (finSeqs ZFSet.omega)
  | _ => check ∅ ZFSet.omega

/-- A uniform forcing predicate for the Miller order at an iteration stage. -/
def MillerForcesLe (M : Set ZFSet.{u}) (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (PureDelta0.millerOrder.{u}).exists_formula.choose p (millerTestEnv σ τ)

theorem DefinablePred.millerForcesLe (P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ MillerForcesLe M (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  have he := empty_mem M
  have hw : ZFSet.omega ∈ M := omega_mem
  have h := (uniformForces (M := M) (PureDelta0.millerOrder.{u}).exists_formula.choose
    (P + 3) (le + 3) (p + 3)
    (fun | 0 => σ + 3 | 1 => τ + 3 | 2 => 0 | 3 => 1 | _ => 2))
  refine (((h.spec (check_mem he he)).spec (check_mem he
    (finSeqs_mem_of_mem hw))).spec (check_mem he hw)).of_iff fun ρ _ ↦ ?_
  unfold MillerForcesLe
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ | _ | _ <;> rfl

/-- The uniform test recovers the actual order after evaluating names. -/
theorem millerForcesLe_iff (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ τ : ZFSet.{u}}
    (hσ : σ ∈ M.carrier) (hτ : τ ∈ M.carrier) (hσn : IsName P.P σ) (hτn : IsName P.P τ) :
    (∃ p ∈ G, MillerForcesLe M.carrier P.P P.le p σ τ) ↔
      (millerPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) := by
  have he := empty_mem M.carrier
  have hρ : ∀ i, millerTestEnv σ τ i ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _)
    · exact hσ
    · exact hτ
    · exact check_mem he he
    · exact check_mem he (finSeqs_mem_of_mem omega_mem)
    · exact check_mem he omega_mem
  have hn : ∀ i, IsName P.P (millerTestEnv σ τ i) := by
    rintro (_ | _ | _ | _ | _)
    · exact hσn
    · exact hτn
    · exact isName_check (ho ▸ P.one_mem_P) _
    · exact isName_check (ho ▸ P.one_mem_P) _
    · exact isName_check (ho ▸ P.one_mem_P) _
  have ht := truth_lemma hG (PureDelta0.millerOrder.{u}).exists_formula.choose hρ hn
  have hm (i) : (val G ∘ millerTestEnv σ τ) i ∈ (M.extend P hG).carrier :=
    ⟨_, hρ i, hn i, rfl⟩
  have hr := PureDelta0.millerOrder.{u}.exists_formula.choose_spec.2
    (M.extend P hG).carrier trans _ hm
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans ?_)
  apply hr.trans
  simp only [Function.comp_apply, millerTestEnv, val_check (ho ▸ hG.one_mem)]
  rw [millerPoset_le_iff]
  exact ⟨fun ⟨hs, ht, h⟩ ↦ ⟨⟨hm 0, hs⟩, ⟨hm 1, ht⟩, h⟩,
    fun ⟨hs, ht, h⟩ ↦ ⟨hs.2, ht.2, h⟩⟩

end

/-! ### Names of the carrier and order of a Miller iterand

Use the same pool of nice names for subsets of the full tree as in
the Laver iteration. The test for a name to denote a condition is the
order test on two copies of that name. -/

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {P le : ZFSet.{u}}

/-- A name for the Miller trees in the next extension. -/
def millerStageQP (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ MillerForcesLe M P le p τ τ) (laverNiceB M P le) P

/-- A name for inclusion restricted to the Miller trees in the next extension. -/
def millerStageQle (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  let B := laverNiceB M P le
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ B, ∃ τ ∈ B,
    z = opairName ∅ σ τ ∧ MillerForcesLe M P le p σ τ) (opairNameAmbient M B) P

theorem millerStageQP_mem (hP : P ∈ M) (hl : le ∈ M) : millerStageQP M P le ∈ M := by
  refine pairSep_mem ?_ (laverNiceB_mem hP hl) hP
  exact ((DefinablePred.millerForcesLe 0 1 3 2 2).spec hP).spec hl

theorem millerStageQle_mem (hP : P ∈ M) (hl : le ∈ M) : millerStageQle M P le ∈ M := by
  have hb := laverNiceB_mem hP hl
  refine pairSep_mem ?_ (opairNameAmbient_mem hb) hP
  exact DefinablePred.bex_const trans hb (DefinablePred.bex_const trans hb
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      (((DefinablePred.millerForcesLe 0 1 5 3 2).spec hP).spec hl)))

theorem mem_millerStageQle (hP : P ∈ M) (hl : le ∈ M) {z : ZFSet.{u}} :
    z ∈ millerStageQle M P le ↔ ∃ σ ∈ laverNiceB M P le, ∃ τ ∈ laverNiceB M P le,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ MillerForcesLe M P le p σ τ := by
  rw [millerStageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, opairName_mem_ambient (laverNiceB_mem hP hl) hσ hτ, p, hp, rfl, σ, hσ, τ, hτ,
      rfl, h⟩

theorem definable_millerStageQP (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ ↦ ρ 2 = millerStageQP M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem millerStageQP_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 3
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (DefinablePred.millerForcesLe 4 5 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, millerStageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩
theorem definable_millerStageQle (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ ↦ ρ 2 = millerStageQle M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem millerStageQle_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 4 ((DefinablePred.pairOpairName 4 2 1 0).and
      (DefinablePred.millerForcesLe 5 6 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_millerStageQle (hρ 1) (hρ 2)]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩

end

/-! ### Evaluation of the Miller iterand -/

section

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include ho

theorem isName_millerStageQP : IsName P.P (millerStageQP M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_of_mem_laverNiceB P ho hτ⟩

theorem isName_millerStageQle : IsName P.P (millerStageQle M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := (mem_millerStageQle P.P_mem P.le_mem).mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P)
    (isName_of_mem_laverNiceB P ho hs) (isName_of_mem_laverNiceB P ho ht)⟩

include hG

/-- Every Miller tree of the extension is represented in the pool. -/
theorem exists_niceName_miller {T : ZFSet.{u}} (hT : IsMillerTree (M.extend P hG).carrier T) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, val G τ = T := by
  obtain ⟨σ, hm, hn, rfl⟩ := hT.1
  obtain ⟨τ, ht, hv⟩ := exists_laverNiceB_equiv M P ho hm hn
  refine ⟨τ, ht, (hv G hG).trans (ZFSet.ext fun _ ↦ ?_)⟩
  rw [ZFSet.mem_inter]
  exact ⟨And.left, fun hx ↦ ⟨hx, hT.2.1 hx⟩⟩

theorem millerForcesLe_iff_nice {σ τ : ZFSet.{u}} (hs : σ ∈ laverNiceB M.carrier P.P P.le)
    (ht : τ ∈ laverNiceB M.carrier P.P P.le) :
    (∃ p ∈ G, MillerForcesLe M.carrier P.P P.le p σ τ) ↔
      (millerPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) :=
  millerForcesLe_iff M P ho hG ((mem_laverNiceB P.P_mem).mp hs).1
    ((mem_laverNiceB P.P_mem).mp ht).1 (isName_of_mem_laverNiceB P ho hs)
    (isName_of_mem_laverNiceB P ho ht)

theorem val_millerStageQP :
    val G (millerStageQP M.carrier P.P P.le) = millerP (M.extend P hG).carrier := by
  ext T
  rw [mem_val, mem_millerP]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, q, -, he, hf⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (millerPoset_le_iff.mp ((millerForcesLe_iff_nice M P ho hG hs hs).mp
      ⟨p, hg, hf⟩)).1
  · intro h
    obtain ⟨τ, ht, rfl⟩ := exists_niceName_miller M P ho hG h
    obtain ⟨p, hg, hf⟩ := (millerForcesLe_iff_nice M P ho hG ht ht).mpr
      (millerPoset_le_iff.mpr ⟨h, h, fun _ hx ↦ hx⟩)
    exact ⟨τ, p, ZFSet.mem_pairSep.mpr ⟨τ, ht, p, hG.subset hg, rfl, hf⟩, hg, rfl⟩

theorem val_millerStageQle :
    val G (millerStageQle M.carrier P.P P.le) = millerLe (M.extend P hG).carrier := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := (mem_millerStageQle P.P_mem P.le_mem).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (millerForcesLe_iff_nice M P ho hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨-, S, T, rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨hS, hT, -⟩ := mem_millerLe.mp hz
    obtain ⟨σ, hs, rfl⟩ := exists_niceName_miller M P ho hG hS
    obtain ⟨τ, ht, rfl⟩ := exists_niceName_miller M P ho hG hT
    obtain ⟨p, hg, hf⟩ := (millerForcesLe_iff_nice M P ho hG hs ht).mpr hz
    exact ⟨_, p, (mem_millerStageQle P.P_mem P.le_mem).mpr
      ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg, val_opairName he⟩

end

/-! ### The countable-support iteration of Miller forcing

Reuse the nice names for subsets of the finite sequences from the
Laver iteration. A tree in an extension is a subset of the full tree,
so that passing to a nice name preserves it.

The specification adapts the Laver iteration by Gemini (Google's AI model)
and Codex (OpenAI's AI model). -/

section

variable (M : CTM.{u})

/-- The Miller iterand over a forcing whose top is the empty set. -/
def millerStageForced (P : ForcingPoset M.carrier) (ho : P.one = ∅) : ForcedPosetData M P where
  B := laverNiceB M.carrier P.P P.le
  qP := millerStageQP M.carrier P.P P.le
  qLe := millerStageQle M.carrier P.P P.le
  qOne := check ∅ (finSeqs ZFSet.omega)
  B_mem := laverNiceB_mem P.P_mem P.le_mem
  Q_P_mem := millerStageQP_mem P.P_mem P.le_mem
  Q_le_mem := millerStageQle_mem P.P_mem P.le_mem
  Q_one_mem := check_mem (empty_mem _) (finSeqs_mem_of_mem omega_mem)
  B_names := fun _ ht ↦ isName_of_mem_laverNiceB P ho ht
  Q_P_name := isName_millerStageQP M P ho
  Q_le_name := isName_millerStageQle M P ho
  Q_one_name := isName_check (ho ▸ P.one_mem_P) _
  Q_one_mem_B := check_finSeqs_mem_laverNiceB P ho
  evalPoset := fun {G} hG ↦ ⟨millerPoset (M.extend P hG).carrier,
    (val_millerStageQP M P ho hG).symm, (val_millerStageQle M P ho hG).symm,
    (val_check (ho ▸ hG.one_mem) _).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_laverNiceB_equiv M P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr ((mem_laverNiceB P.P_mem).mp ht).1 hs
      (isName_of_mem_laverNiceB P ho ht) hsn).mpr fun G hG hg ↦ ?_⟩
    have hm := (truth_mem hG hs (millerStageQP_mem P.P_mem P.le_mem) hsn
      (isName_millerStageQP M P ho)).mpr ⟨r, hg, hf⟩
    rw [val_millerStageQP M P ho hG, mem_millerP] at hm
    rw [hval G hG]
    ext x
    rw [ZFSet.mem_inter]
    exact ⟨And.left, fun hx ↦ ⟨hx, hm.2.1 hx⟩⟩

/-- The specification of the length-`ω₂` Miller iteration. -/
def millerIterSpec : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := fun _ ↦ laverNiceB M.carrier
  stageQP := fun _ ↦ millerStageQP M.carrier
  stageQle := fun _ ↦ millerStageQle M.carrier
  stageQone := fun _ _ _ ↦ check ∅ (finSeqs ZFSet.omega)
  stageB_mem := fun _ _ _ _ ↦ laverNiceB_mem
  stageQP_mem := fun _ _ _ _ ↦ millerStageQP_mem
  stageQle_mem := fun _ _ _ _ ↦ millerStageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ check_mem (empty_mem _) (finSeqs_mem_of_mem omega_mem)
  stageB_def := (definable_laverNiceB M.carrier).reindex (· + 1)
  stageQP_def := (definable_millerStageQP M.carrier).reindex (· + 1)
  stageQle_def := (definable_millerStageQle M.carrier).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨millerStageForced M P ho, rfl, rfl, rfl, rfl⟩

/-- The length-`ω₂` countable-support Miller iteration. -/
def millerIterPoset : ForcingPoset M.carrier :=
  csIterPoset M (millerIterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand evaluates to Miller forcing in the preceding extension. -/
theorem millerIterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (millerIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (millerIterSpec M) hγ).eval hK = millerPoset (M.extend _ hK).carrier := by
  let P := csIterPoset M (millerIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let Q := csIterStageQ M (millerIterSpec M) hγ
  have hp : (Q.eval hK).P = millerP (M.extend P hK).carrier := by
    rw [Q.eval_P hK, csIterStageQ_QP]
    exact val_millerStageQP M P rfl hK
  have hl : (Q.eval hK).le = millerLe (M.extend P hK).carrier := by
    rw [Q.eval_le hK, csIterStageQ_Qle]
    exact val_millerStageQle M P rfl hK
  have ho : (Q.eval hK).one = finSeqs ZFSet.omega := by
    rw [Q.eval_one hK, csIterStageQ_Qone]
    exact val_check (show (∅ : ZFSet.{u}) ∈ K from hK.one_mem) _
  change Q.eval hK = _
  cases h : Q.eval hK
  simp only [h] at hp hl ho
  subst hp hl ho
  rfl

end

end TopologyByExample.Forcing
