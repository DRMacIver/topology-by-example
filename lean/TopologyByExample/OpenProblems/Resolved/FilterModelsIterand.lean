/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsPreserve
public import TopologyByExample.Forcing.TreePoset.Stage
public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.Boolean.Label.Choice
public import TopologyByExample.Forcing.Iteration.Iterand.Names
import all TopologyByExample.Forcing.TreePoset.Stage
import all TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Cardinals.FiniteSequences

/-!
# The forcing with big families and promises as an iterand

For a forcing `P` in `M` we define names for the forcing with big families and promises of `M[G]`,
uniformly in `P`. This gives a countable support iteration of any length, in which each iterand
is this forcing of the model reached. The construction follows the library's iteration of the
forcing with big families and promises for partitions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.TreePoset Forcing.Iterand
  Forcing.ProperIteration

/-- The formula of the order gives the order of the forcing in each model. -/
theorem leU_iff_le {V : Set ZFSet.{u}} [TransitiveModel V] {x y : ZFSet.{u}} (hx : x ∈ V)
    (hy : y ∈ V) : LeU V (env' x y) ↔ (poset V).Le x y :=
  (leU_iff hx hy).trans mem_order.symm

section Names

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- Names for all codes of pairs. -/
def pairsN (P : ZFSet.{u}) : ZFSet.{u} := powN M P (checkN (finSeqs ZFSet.omega.{u}))

/-- Names for all sets of subsets of `ω`. -/
def familiesN (P : ZFSet.{u}) : ZFSet.{u} := powN M P (powN M P (checkN ZFSet.omega.{u}))

/-- Names for all conditions. -/
def condN (P : ZFSet.{u}) : ZFSet.{u} :=
  pairN (pairsN M P) (pairN (checkN {con.{u}}) (familiesN M P))

variable {M} {P le τ z : ZFSet.{u}}

/-- The set of names for codes of pairs is in the model. -/
theorem pairsN_mem (hP : P ∈ M) : pairsN M P ∈ M :=
  powN_mem hP (checkN_mem (finSeqs_mem_of_mem omega_mem))

/-- The set of names for families is in the model. -/
theorem familiesN_mem (hP : P ∈ M) : familiesN M P ∈ M :=
  powN_mem hP (powN_mem hP (checkN_mem omega_mem))

/-- The set of names for conditions is in the model. -/
theorem condN_mem (hP : P ∈ M) : condN M P ∈ M :=
  pairN_mem (pairsN_mem hP) (pairN_mem (checkN_mem (singleton_mem con_mem)) (familiesN_mem hP))

/-- The set of names for conditions is definable from the forcing. -/
theorem definable_condN : Definable2 M (fun P y ↦ y = condN M P) := by
  have hP : DefTerm M (fun ρ ↦ ρ 0) := .var 0
  have h1 := defTerm_powN hP (.const (checkN_mem (M := M) (finSeqs_mem_of_mem omega_mem)))
  have h2 := defTerm_powN hP (defTerm_powN hP (.const (checkN_mem (M := M) omega_mem)))
  have h3 := defTerm_pairN h1 (defTerm_pairN
    (.const (checkN_mem (M := M) (singleton_mem con_mem))) h2)
  exact (h3.graph.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of `familiesN` are names. -/
theorem isName_familiesN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ familiesN M P) : IsName P τ :=
  isName_powN hP (powN_mem hP (checkN_mem omega_mem)) (fun _ ↦ isName_powN hP
    (checkN_mem omega_mem) fun _ ↦ isName_checkN h0) hτ

/-- The elements of `condN` are names. -/
theorem isName_condN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ condN M P) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_powN hP (checkN_mem (finSeqs_mem_of_mem omega_mem))
    fun _ ↦ isName_checkN h0)
    (fun _ ↦ isName_pairN h0 (fun _ ↦ isName_checkN h0) fun _ ↦ isName_familiesN hP h0) hτ

/-- The names occurring in the statement `σ ≤ τ`. -/
def testEnv (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | n + 2 => check ∅ (env' ∅ ∅ (n + 2))

variable (M) in
/-- The condition `p` forces `σ ≤ τ` in the iterand. -/
def ForcesLe (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (Classical.choose uniform_leU.{u}) p (testEnv σ τ)

/-- Forcing `σ ≤ τ` is definable, with the forcing as a variable. -/
theorem definable_forcesLe (P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ ForcesLe M (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  have h := DefinablePred.uniformForces (M := M) (Classical.choose uniform_leU.{u})
    0 1 2 (fun | 0 => 3 | 1 => 4 | n + 2 => n + 5)
  have h' := (h.fix (fun i ↦ check_mem (empty_mem M) (env'_mem (empty_mem M) (empty_mem M)
    (i + 2))) 5).reindex (fun | 0 => P | 1 => le | 2 => p | 3 => σ | _ => τ)
  refine h'.of_iff fun ρ _ ↦ ?_
  unfold ForcesLe
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | i
  · rfl
  · rfl
  · simp [testEnv]

variable (M) in
/-- A name for the conditions of the iterand. -/
def stageQP (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ ForcesLe M P le p τ τ) (condN M P) P

variable (M) in
/-- A name for the order of the iterand. -/
def stageQle (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ condN M P, ∃ τ ∈ condN M P,
    z = opairName ∅ σ τ ∧ ForcesLe M P le p σ τ) (pairN (condN M P) (condN M P)) P

/-- The name of the conditions is in the model. -/
theorem stageQP_mem (hP : P ∈ M) (hl : le ∈ M) : stageQP M P le ∈ M := by
  refine pairSep_mem ?_ (condN_mem hP) hP
  exact (((definable_forcesLe 0 1 3 2 2).spec hP).spec hl).of_iff fun _ _ ↦ Iff.rfl

/-- The name of the order is in the model. -/
theorem stageQle_mem (hP : P ∈ M) (hl : le ∈ M) : stageQle M P le ∈ M := by
  have hb := condN_mem hP
  refine pairSep_mem ?_ (pairN_mem hb hb) hP
  exact (DefinablePred.bex_const trans hb (DefinablePred.bex_const trans hb
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      (((definable_forcesLe 0 1 5 3 2).spec hP).spec hl)))).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of the name of the order. -/
theorem mem_stageQle : z ∈ stageQle M P le ↔ ∃ σ ∈ condN M P, ∃ τ ∈ condN M P,
    ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ ForcesLe M P le p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, mem_pairN.mpr ⟨σ, hσ, τ, hτ, rfl⟩, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩

/-- The name of the conditions is definable from the forcing. -/
theorem definable_stageQP : DefinablePred M (fun ρ ↦ ρ 2 = stageQP M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem stageQP_mem
  have hb := (definable_condN (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 3
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (definable_forcesLe 4 5 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, stageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, condN_mem (hρ 1), rfl, h⟩⟩

/-- The name of the order is definable from the forcing. -/
theorem definable_stageQle : DefinablePred M (fun ρ ↦ ρ 2 = stageQle M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem stageQle_mem
  have hb := (definable_condN (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 4 ((DefinablePred.pairOpairName 4 2 1 0).and
      (definable_forcesLe 5 6 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_stageQle]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, condN_mem (hρ 1), rfl, h⟩⟩

end Names

/-! ### Evaluation -/

section Eval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)

include ho

/-- `stageQP` is a name. -/
theorem isName_stageQP : IsName P.P (stageQP M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_condN P.P_mem (ho ▸ P.one_mem_P) hτ⟩

/-- `stageQle` is a name. -/
theorem isName_stageQle : IsName P.P (stageQle M.carrier P.P P.le) := by
  have h0 := ho ▸ P.one_mem_P
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := mem_stageQle.mp hz
  exact ⟨_, p, rfl, hp, isName_opairName h0 (isName_condN P.P_mem h0 hs)
    (isName_condN P.P_mem h0 ht)⟩

/-- Every name for a condition of the iterand is equivalent to one in the set of names. -/
theorem exists_condN {σ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) :
    ∃ τ ∈ condN M.carrier P.P, ∀ G (hG : IsGeneric P G),
      val G σ ∈ (poset (M.extend P hG).carrier).P → val G τ = val G σ := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hfst : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a F, ρ 1 = ZFSet.pair a F ∧ ρ 0 ∈ a) :=
    .bex_pair 1 (PureDelta0.mem 2 1)
  have hsnd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a u, ρ 1 = ZFSet.pair a u ∧
      ∃ c F, u = ZFSet.pair c F ∧ ρ 0 ∈ F) :=
    .bex_pair 1 (.bex_pair 0 (PureDelta0.mem 4 0))
  have hS := checkN_mem (M := M.carrier) (finSeqs_mem_of_mem omega_mem)
  have hW := checkN_mem (M := M.carrier) omega_mem
  have hR := powN_mem (M := M.carrier) P.P_mem hW
  have hRn := fun τ ↦ isName_powN (M := M.carrier) (τ := τ) P.P_mem hW fun _ ↦ isName_checkN h0P
  obtain ⟨τ₁, hτ₁, hv₁⟩ := exists_powN M P hfst hS (fun _ ↦ isName_checkN h0P) hσ hσn
  obtain ⟨τ₂, hτ₂, hv₂⟩ := exists_powN M P hsnd hR hRn hσ hσn
  refine ⟨_, mem_pairN.mpr ⟨τ₁, hτ₁, _, mem_pairN.mpr ⟨check ∅ con, mem_checkN.mpr
    ⟨con, ZFSet.mem_singleton.mpr rfl, rfl⟩, τ₂, hτ₂, rfl⟩, rfl⟩, fun G hG hm ↦ ?_⟩
  obtain ⟨p, 𝒜, he, hp⟩ := mem_P.mp hm
  have hcS := covers_checkN M ho hG (finSeqs ZFSet.omega.{u})
  have hcR : Covers G (powN M.carrier P.P (checkN ZFSet.omega)) (reals (M.extend P hG).carrier) :=
    (covers_checkN M ho hG ZFSet.omega).pow M hG hW (fun _ ↦ isName_checkN h0P)
      fun y hy ↦ mem_reals.mp hy
  have hG0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  rw [val_opairName hG0, val_opairName hG0, val_check hG0, he, code']
  congr 1
  · ext x
    rw [hv₁ G hG]
    constructor
    · rintro ⟨_, _, _, _, _, h, hx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans h)
      exact hx
    · intro hx
      obtain ⟨ρ, hρ, h⟩ := hcS x (cd_subset p hx)
      exact ⟨ρ, hρ, h, _, _, he, hx⟩
  · congr 1
    ext x
    rw [hv₂ G hG]
    constructor
    · rintro ⟨_, _, _, _, _, h, _, _, h', hx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans h)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      exact hx
    · intro hx
      obtain ⟨ρ, hρ, h⟩ := hcR x ((mem_promises.mp hp.good.rows.mem_promises).2 hx)
      exact ⟨ρ, hρ, h, _, _, he, _, _, rfl, hx⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include hG

/-- The truth lemma for the order between names of conditions. -/
theorem forcesLe_iff {σ τ : ZFSet.{u}} (hσ : σ ∈ condN M.carrier P.P)
    (hτ : τ ∈ condN M.carrier P.P) : (∃ p ∈ G, ForcesLe M.carrier P.P P.le p σ τ) ↔
      (poset (M.extend P hG).carrier).Le (val G σ) (val G τ) := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hB := condN_mem (M := M.carrier) P.P_mem
  have hρ (i) : testEnv σ τ i ∈ M.carrier := by
    rcases i with _ | _ | i
    exacts [trans hB hσ, trans hB hτ, check_mem (empty_mem _) (env'_mem (empty_mem _)
      (empty_mem _) (i + 2))]
  have hn (i) : IsName P.P (testEnv σ τ i) := by
    rcases i with _ | _ | i
    exacts [isName_condN P.P_mem h0P hσ, isName_condN P.P_mem h0P hτ, isName_check h0P _]
  have ht := truth_lemma hG (Classical.choose uniform_leU.{u}) hρ hn
  have hm (i) : (val G ∘ testEnv σ τ) i ∈ (M.extend P hG).carrier := ⟨_, hρ i, hn i, rfl⟩
  have hr := (Classical.choose_spec uniform_leU.{u}) (M.extend P hG).carrier
    (val G ∘ testEnv σ τ) hm
  have hv : val G ∘ testEnv σ τ = env' (val G σ) (val G τ) := by
    funext i
    rcases i with _ | _ | i
    · rfl
    · rfl
    · exact val_check (ho ▸ hG.one_mem) _
  rw [hv] at hr
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans ?_)
  rw [hv]
  exact hr.trans (leU_iff_le (hm 0) (hm 1))

/-- Every condition of the evaluated iterand has a name. -/
theorem exists_name {x : ZFSet.{u}} (hx : x ∈ (poset (M.extend P hG).carrier).P) :
    ∃ τ ∈ condN M.carrier P.P, val G τ = x := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := trans (poset _).P_mem hx
  obtain ⟨τ, hτ, h⟩ := exists_condN M P ho hσ hσn
  exact ⟨τ, hτ, h G hG hx⟩

/-- The value of the name of the conditions. -/
theorem val_stageQP : val G (stageQP M.carrier P.P P.le) =
    (poset (M.extend P hG).carrier).P := by
  ext x
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨hτ, -, hf⟩ := pair_mem_sep.mp hp
    exact ((forcesLe_iff M P ho hG hτ hτ).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, hτ, rfl⟩ := exists_name M P ho hG h
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M P ho hG hτ hτ).mpr (.refl h)
    exact ⟨τ, p, pair_mem_sep.mpr ⟨hτ, hG.subset hg, hf⟩, hg, rfl⟩

/-- The value of the name of the order. -/
theorem val_stageQle : val G (stageQle M.carrier P.P P.le) =
    (poset (M.extend P hG).carrier).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := mem_stageQle.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (forcesLe_iff M P ho hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((poset _).le_subset hz)
    obtain ⟨σ, hs, rfl⟩ := exists_name M P ho hG hx
    obtain ⟨τ, ht, rfl⟩ := exists_name M P ho hG hy
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M P ho hG hs ht).mpr hz
    exact ⟨_, p, mem_stageQle.mpr ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg,
      val_opairName he⟩

end Eval

/-- A name for the largest condition. -/
def stageOne : ZFSet.{u} :=
  opairName ∅ (check ∅ (cd topPre)) (opairName ∅ (check ∅ con) ∅)

/-- The name of the largest condition is in the model. -/
theorem stageOne_mem {M : Set ZFSet.{u}} [TransitiveModel M] : stageOne.{u} ∈ M :=
  opairName_mem (empty_mem M) (check_mem (empty_mem M) realP_top.cd)
    (opairName_mem (empty_mem M) (check_mem (empty_mem M) con_mem) (empty_mem M))

/-- The name of the largest condition is in the set of names. -/
theorem stageOne_mem_condN {M : Set ZFSet.{u}} [TransitiveModel M] {P : ZFSet.{u}} (hP : P ∈ M)
    (h0 : ∅ ∈ P) : stageOne.{u} ∈ condN M P := by
  refine mem_pairN.mpr ⟨_, (mem_powN hP (checkN_mem (finSeqs_mem_of_mem omega_mem))).mpr
    ⟨check_mem (empty_mem M) realP_top.cd, fun z hz ↦ ?_⟩, _, mem_pairN.mpr ⟨_, mem_checkN.mpr
      ⟨con, ZFSet.mem_singleton.mpr rfl, rfl⟩, ∅, (mem_powN hP (powN_mem hP
        (checkN_mem omega_mem))).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩, rfl⟩, rfl⟩
  obtain ⟨y, hy, rfl⟩ := mem_check.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨mem_checkN.mpr ⟨y, cd_subset _ hy, rfl⟩, h0⟩

/-- The value of the name of the largest condition. -/
theorem val_stageOne {G : Set ZFSet.{u}} (h0 : ∅ ∈ G) :
    val G stageOne.{u} = code' topPre ∅ := by
  have he : val G (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
    obtain ⟨_, _, h, -⟩ := mem_val.mp hx
    exact ZFSet.notMem_empty _ h
  rw [stageOne, val_opairName h0, val_opairName h0, he, val_check h0, val_check h0, code']

/-- **The iterand.** The forcing with big families and promises of the extension by `P`, in the
form needed in a countable support iteration. -/
def forcedData (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅) :
    ForcedPosetData M P where
  B := condN M.carrier P.P
  qP := stageQP M.carrier P.P P.le
  qLe := stageQle M.carrier P.P P.le
  qOne := stageOne
  B_mem := condN_mem P.P_mem
  Q_P_mem := stageQP_mem P.P_mem P.le_mem
  Q_le_mem := stageQle_mem P.P_mem P.le_mem
  Q_one_mem := stageOne_mem
  B_names := fun _ ↦ isName_condN P.P_mem (ho ▸ P.one_mem_P)
  Q_P_name := isName_stageQP M P ho
  Q_le_name := isName_stageQle M P ho
  Q_one_name := isName_condN P.P_mem (ho ▸ P.one_mem_P)
    (stageOne_mem_condN P.P_mem (ho ▸ P.one_mem_P))
  Q_one_mem_B := stageOne_mem_condN P.P_mem (ho ▸ P.one_mem_P)
  evalPoset := fun {_} hG ↦ ⟨poset (M.extend P hG).carrier,
    (val_stageQP M P ho hG).symm, (val_stageQle M P ho hG).symm,
    (val_stageOne (ho ▸ hG.one_mem)).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_condN M P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr (trans (condN_mem P.P_mem) ht) hs
      (isName_condN P.P_mem (ho ▸ P.one_mem_P) ht) hsn).mpr fun G hG hg ↦ hval G hG ?_⟩
    have hm := (truth_mem hG hs (stageQP_mem P.P_mem P.le_mem) hsn
      (isName_stageQP M P ho)).mpr ⟨r, hg, hf⟩
    rwa [val_stageQP M P ho hG] at hm

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The countable support iteration of the forcing with big families and promises, of any length
in the model. -/
def spec : CSIterSpec M κ where
  κ_mem := hκ
  κ_ord := ho
  stageB := fun _ P _ ↦ condN M.carrier P
  stageQP := fun _ ↦ stageQP M.carrier
  stageQle := fun _ ↦ stageQle M.carrier
  stageQone := fun _ _ _ ↦ stageOne
  stageB_mem := fun _ _ _ _ hP _ ↦ condN_mem hP
  stageQP_mem := fun _ _ _ _ ↦ stageQP_mem
  stageQle_mem := fun _ _ _ _ ↦ stageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ stageOne_mem
  stageB_def := (definable_condN (M := M.carrier)).reindex (fun | 0 => 1 | _ => 3)
  stageQP_def := (definable_stageQP (M := M.carrier)).reindex (· + 1)
  stageQle_def := (definable_stageQle (M := M.carrier)).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨forcedData M P ho, rfl, rfl, rfl, rfl⟩

private theorem poset_ext {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ForcingPoset V}
    (hP : A.P = B.P) (hl : A.le = B.le) (ho : A.one = B.one) : A = B := by
  cases A
  cases B
  simp only at hP hl ho
  subst hP hl ho
  rfl

/-- The iterand is the forcing with big families and promises of the model reached. -/
theorem supplies_poset :
    Supplies (spec M hκ ho) fun N Q ↦ Q = poset N.carrier := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  refine poset_ext ?_ ?_ ?_
  · exact (Q.eval_P hK).trans (h₁ ▸ val_stageQP M P ho hK)
  · exact (Q.eval_le hK).trans (h₂ ▸ val_stageQle M P ho hK)
  · exact (Q.eval_one hK).trans (h₃ ▸ val_stageOne (ho ▸ hK.one_mem))

/-- The iterand satisfies the isomorphism condition. -/
theorem supplies_isPicIn : Supplies (spec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  (supplies_poset M hκ ho).mono fun _ _ h ↦ h ▸ poset_isPicIn

/-- The iterand preserves P-points. -/
theorem supplies_preservesPPoints : Supplies (spec M hκ ho) PreservesPPoints :=
  (supplies_poset M hκ ho).mono fun _ _ h ↦ h ▸ preservesPPoints_poset

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
