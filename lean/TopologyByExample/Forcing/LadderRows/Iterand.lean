/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Poset
public import TopologyByExample.Forcing.TreePoset.Stage
public import TopologyByExample.Forcing.Miller.Stage
import all TopologyByExample.Forcing.TreePoset.Stage
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# The iterand uniformising a ladder system

We define the names for the poset uniformising a ladder system of the ground model in the form
required by countable support iterations. The construction is the one for the tree poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel
open TreePoset (powN pairN checkN mem_powN powN_mem mem_pairN pairN_mem mem_checkN
  checkN_mem isName_powN isName_pairN isName_checkN exists_powN Covers covers_checkN Uniform
  pair_mem_sep)

/-! ### Names for the conditions -/

section Pool

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The set of all triples `(d, n, k)`. -/
def tris : ZFSet.{u} := ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega) ZFSet.omega

/-- Names for triples `(f, y, k)`. -/
def cellN (P : ZFSet.{u}) : ZFSet.{u} :=
  pairN (powN M P (checkN (tris M))) (checkN (ZFSet.prod (aleph1In M) ZFSet.omega))

/-- Names for sets of triples `(f, y, k)`. -/
def pool (P : ZFSet.{u}) : ZFSet.{u} := powN M P (cellN M P)

variable {M} {P τ : ZFSet.{u}}

/-- The set of triples is in the model. -/
theorem tris_mem : tris M ∈ M := prod_mem (prod_mem aleph1In_mem omega_mem) omega_mem

/-- The set of names for triples is in the model. -/
theorem cellN_mem (hP : P ∈ M) : cellN M P ∈ M :=
  pairN_mem (powN_mem hP (checkN_mem tris_mem)) (checkN_mem (prod_mem aleph1In_mem omega_mem))

/-- The set of names is in the model. -/
theorem pool_mem (hP : P ∈ M) : pool M P ∈ M := powN_mem hP (cellN_mem hP)

/-- The set of names is uniformly definable from the forcing. -/
theorem definable_pool : Definable2 M (fun P y ↦ y = pool M P) := by
  have hP : DefTerm M (fun ρ ↦ ρ 0) := .var 0
  have h := TreePoset.defTerm_powN hP (TreePoset.defTerm_pairN (TreePoset.defTerm_powN hP
    (.const (checkN_mem (M := M) tris_mem)))
      (.const (checkN_mem (M := M) (prod_mem aleph1In_mem omega_mem))))
  exact (h.graph.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of `cellN M P` are names. -/
theorem isName_cellN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ cellN M P) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_powN hP (checkN_mem tris_mem) fun _ ↦ isName_checkN h0)
    (fun _ ↦ isName_checkN h0) hτ

/-- The elements of the pool are names. -/
theorem isName_pool (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ pool M P) : IsName P τ :=
  isName_powN hP (cellN_mem hP) (fun _ ↦ isName_cellN hP h0) hτ

end Pool

/-! ### Names for the iterand -/

section Names

variable (M : Set ZFSet.{u}) [TransitiveModel M] (x : ZFSet.{u})

/-- The names occurring in the statement `σ ≤ τ`. -/
def testEnv (x σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | _ => check ∅ x

/-- The condition `p` forces `σ ≤ τ` in the iterand. -/
def ForcesLe (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (Classical.choose uniform_le.{u}) p (testEnv x σ τ)

variable {M x} in
/-- Forcing `σ ≤ τ` is definable, with the forcing as a variable. -/
theorem definable_forcesLe (hx : x ∈ M) (P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ ForcesLe M x (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  have h := DefinablePred.uniformForces (M := M) (Classical.choose uniform_le.{u}) (P + 1)
    (le + 1) (p + 1) (fun | 0 => σ + 1 | 1 => τ + 1 | _ => 0)
  refine (h.spec (check_mem (empty_mem M) hx)).of_iff fun ρ _ ↦ ?_
  unfold ForcesLe
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ <;> rfl

/-- A name for the conditions of the iterand. -/
def stageQP (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ ForcesLe M x P le p τ τ) (pool M P) P

/-- A name for the order of the iterand. -/
def stageQle (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ pool M P, ∃ τ ∈ pool M P,
    z = opairName ∅ σ τ ∧ ForcesLe M x P le p σ τ) (pairN (pool M P) (pool M P)) P

variable {M x} (hx : x ∈ M) {P le : ZFSet.{u}}

include hx in
/-- The name of the conditions is in the model. -/
theorem stageQP_mem (hP : P ∈ M) (hl : le ∈ M) : stageQP M x P le ∈ M := by
  refine pairSep_mem ?_ (pool_mem hP) hP
  exact (((definable_forcesLe hx 0 1 3 2 2).spec hP).spec hl).of_iff fun _ _ ↦ Iff.rfl

include hx in
/-- The name of the order is in the model. -/
theorem stageQle_mem (hP : P ∈ M) (hl : le ∈ M) : stageQle M x P le ∈ M := by
  have hb := pool_mem hP
  refine pairSep_mem ?_ (pairN_mem hb hb) hP
  exact (DefinablePred.bex_const trans hb (DefinablePred.bex_const trans hb
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      (((definable_forcesLe hx 0 1 5 3 2).spec hP).spec hl)))).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of the name of the order. -/
theorem mem_stageQle {z : ZFSet.{u}} :
    z ∈ stageQle M x P le ↔ ∃ σ ∈ pool M P, ∃ τ ∈ pool M P,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ ForcesLe M x P le p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, mem_pairN.mpr ⟨σ, hσ, τ, hτ, rfl⟩, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩

include hx in
/-- The name of the conditions is definable from the forcing. -/
theorem definable_stageQP : DefinablePred M (fun ρ ↦ ρ 2 = stageQP M x (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem (stageQP_mem hx)
  have hb := (definable_pool (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 3
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (definable_forcesLe hx 4 5 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, stageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, pool_mem (hρ 1), rfl, h⟩⟩

include hx in
/-- The name of the order is definable from the forcing. -/
theorem definable_stageQle : DefinablePred M (fun ρ ↦ ρ 2 = stageQle M x (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem (stageQle_mem hx)
  have hb := (definable_pool (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 4 ((DefinablePred.pairOpairName 4 2 1 0).and
      (definable_forcesLe hx 5 6 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_stageQle]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, pool_mem (hρ 1), rfl, h⟩⟩

end Names

/-! ### Evaluation -/

section Eval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅) (x : ZFSet.{u})

include ho

/-- `stageQP` is a name. -/
theorem isName_stageQP : IsName P.P (stageQP M.carrier x P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_pool P.P_mem (ho ▸ P.one_mem_P) hτ⟩

/-- `stageQle` is a name. -/
theorem isName_stageQle : IsName P.P (stageQle M.carrier x P.P P.le) := by
  have h0 := ho ▸ P.one_mem_P
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := mem_stageQle.mp hz
  exact ⟨_, p, rfl, hp, isName_opairName h0 (isName_pool P.P_mem h0 hs)
    (isName_pool P.P_mem h0 ht)⟩

/-- The parameter has the right first component. -/
def IsParam (x : ZFSet.{u}) : Prop := ∃ E L, x = param (aleph1In M.carrier) E L

variable {x} (hx : x ∈ M.carrier) (hxp : IsParam M x)

/-- Every name for a condition of the iterand is equivalent to one in the pool. -/
theorem exists_pool {σ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) (hxp : IsParam M x) :
    ∃ τ ∈ pool M.carrier P.P, ∀ G (hG : IsGeneric P G),
      val G σ ∈ (ladderPoset (M.extend P hG).carrier x).P → val G τ = val G σ := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  obtain ⟨τ, hτ, hv⟩ := exists_powN M P (PureDelta0.mem 0 1) (cellN_mem P.P_mem)
    (fun _ ↦ isName_cellN P.P_mem h0P) hσ hσn
  refine ⟨τ, hτ, fun G hG hm ↦ ZFSet.ext fun z ↦ (hv G hG z).trans
    ⟨fun ⟨_, _, _, h⟩ ↦ h, fun hz ↦ ?_⟩⟩
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  obtain ⟨hV, hc⟩ := mem_conds.mp hm
  rcases hc with hc | ⟨-, ⟨E, L, hxe, hg⟩, -⟩
  · exact (ZFSet.notMem_empty _ (hc ▸ hz)).elim
  obtain ⟨E₀, L₀, hx₀⟩ := hxp
  have h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier :=
    (ZFSet.pair_inj.mp (hxe.symm.trans hx₀)).1
  have hcov : Covers G (cellN M.carrier P.P) (cells (M.extend P hG).carrier) := by
    refine Covers.pair h0 ((covers_checkN M ho hG (tris M.carrier)).pow M hG (checkN_mem tris_mem)
      (fun _ ↦ isName_checkN h0P) (Y := powersetIn (M.extend P hG).carrier (tris M.carrier))
      fun y hy ↦ ?_) (covers_checkN M ho hG _) fun z hz ↦ ?_
    · have ht : tris M.carrier ∈ (M.extend P hG).carrier :=
        subset_genericExtension _ hG.one_mem tris_mem
      exact (mem_powersetIn ht).mp hy
    · rw [cells, h1] at hz
      exact hz
  obtain ⟨ρ, hρ, he⟩ := hcov z (hg.subset_cells hV hz)
  exact ⟨ρ, hρ, he, hz⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include hG hx

/-- The truth lemma for the order between names in the pool. -/
theorem forcesLe_iff {σ τ : ZFSet.{u}} (hσ : σ ∈ pool M.carrier P.P)
    (hτ : τ ∈ pool M.carrier P.P) : (∃ p ∈ G, ForcesLe M.carrier x P.P P.le p σ τ) ↔
      (ladderPoset (M.extend P hG).carrier x).Le (val G σ) (val G τ) := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hB := pool_mem (M := M.carrier) P.P_mem
  have hρ (i) : testEnv x σ τ i ∈ M.carrier := by
    rcases i with _ | _ | _
    exacts [trans hB hσ, trans hB hτ, check_mem (empty_mem _) hx]
  have hn (i) : IsName P.P (testEnv x σ τ i) := by
    rcases i with _ | _ | _
    exacts [isName_pool P.P_mem h0P hσ, isName_pool P.P_mem h0P hτ, isName_check h0P _]
  have ht := truth_lemma hG (Classical.choose uniform_le.{u}) hρ hn
  have hr := (Classical.choose_spec uniform_le.{u}) (M.extend P hG).carrier
    (val G ∘ testEnv x σ τ) fun i ↦ ⟨_, hρ i, hn i, rfl⟩
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans (hr.trans ?_))
  change (ladderPoset _ (val G (check ∅ x))).Le _ _ ↔ _
  rw [val_check (ho ▸ hG.one_mem)]
  rfl

include hxp

omit hx in
/-- Every condition of the evaluated iterand has a name in the pool. -/
theorem exists_name {y : ZFSet.{u}}
    (hy : y ∈ (ladderPoset (M.extend P hG).carrier x).P) :
    ∃ τ ∈ pool M.carrier P.P, val G τ = y := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := trans (ladderPoset _ _).P_mem hy
  obtain ⟨τ, hτ, h⟩ := exists_pool M P ho hσ hσn hxp
  exact ⟨τ, hτ, h G hG hy⟩

/-- The value of the name of the conditions. -/
theorem val_stageQP : val G (stageQP M.carrier x P.P P.le) =
    (ladderPoset (M.extend P hG).carrier x).P := by
  ext x
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨hτ, -, hf⟩ := pair_mem_sep.mp hp
    exact ((forcesLe_iff M P ho hx hG hτ hτ).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, hτ, rfl⟩ := exists_name M P ho hxp hG h
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M P ho hx hG hτ hτ).mpr (.refl h)
    exact ⟨τ, p, pair_mem_sep.mpr ⟨hτ, hG.subset hg, hf⟩, hg, rfl⟩

/-- The value of the name of the order. -/
theorem val_stageQle : val G (stageQle M.carrier x P.P P.le) =
    (ladderPoset (M.extend P hG).carrier x).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := mem_stageQle.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (forcesLe_iff M P ho hx hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((ladderPoset _ _).le_subset hz)
    obtain ⟨σ, hs, rfl⟩ := exists_name M P ho hxp hG ha
    obtain ⟨τ, ht, rfl⟩ := exists_name M P ho hxp hG hb
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M P ho hx hG hs ht).mpr hz
    exact ⟨_, p, mem_stageQle.mpr ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg,
      val_opairName he⟩

end Eval

/-- The empty set is a name in the pool. -/
theorem empty_mem_pool {M : Set ZFSet.{u}} [TransitiveModel M] {P : ZFSet.{u}} (hP : P ∈ M) :
    ∅ ∈ pool M P := (mem_powN hP (cellN_mem hP)).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩

/-- The value of the empty name. -/
theorem val_empty {G : Set ZFSet.{u}} : val G (∅ : ZFSet.{u}) = ∅ :=
  (ZFSet.eq_empty _).mpr fun x hx ↦ by
    obtain ⟨_, _, h, -⟩ := mem_val.mp hx
    exact ZFSet.notMem_empty _ h

/-- **The iterand.** The poset of the extension by `P`, in the form needed in a countable support
iteration. -/
def ladderForced (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅) {x : ZFSet.{u}}
    (hx : x ∈ M.carrier) (hxp : IsParam M x) : ForcedPosetData M P where
  B := pool M.carrier P.P
  qP := stageQP M.carrier x P.P P.le
  qLe := stageQle M.carrier x P.P P.le
  qOne := ∅
  B_mem := pool_mem P.P_mem
  Q_P_mem := stageQP_mem hx P.P_mem P.le_mem
  Q_le_mem := stageQle_mem hx P.P_mem P.le_mem
  Q_one_mem := empty_mem _
  B_names := fun _ ↦ isName_pool P.P_mem (ho ▸ P.one_mem_P)
  Q_P_name := isName_stageQP M P ho x
  Q_le_name := isName_stageQle M P ho x
  Q_one_name := isName_pool P.P_mem (ho ▸ P.one_mem_P) (empty_mem_pool P.P_mem)
  Q_one_mem_B := empty_mem_pool P.P_mem
  evalPoset := fun {_} hG ↦ ⟨ladderPoset (M.extend P hG).carrier x,
    (val_stageQP M P ho hx hxp hG).symm, (val_stageQle M P ho hx hxp hG).symm,
    val_empty.symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_pool M P ho hs hsn hxp
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr (trans (pool_mem P.P_mem) ht) hs
      (isName_pool P.P_mem (ho ▸ P.one_mem_P) ht) hsn).mpr fun G hG hg ↦ hval G hG ?_⟩
    have hm := (truth_mem hG hs (stageQP_mem hx P.P_mem P.le_mem) hsn
      (isName_stageQP M P ho x)).mpr ⟨r, hg, hf⟩
    rwa [val_stageQP M P ho hx hxp hG] at hm

/-- Two posets with the same order and largest element are equal. -/
private theorem poset_ext {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ForcingPoset V}
    (hP : A.P = B.P) (hl : A.le = B.le) (ho : A.one = B.one) : A = B := by
  cases A
  cases B
  simp only at hP hl ho
  subst hP hl ho
  rfl

/-- An iterand with the names defined here is the poset of the extension. -/
theorem eval_eq_ladderPoset {M : CTM.{u}} {P : ForcingPoset M.carrier} (ho : P.one = ∅)
    {x : ZFSet.{u}} (hx : x ∈ M.carrier) (hxp : IsParam M x)
    (Q : ForcedPosetData M P) (hQP : Q.qP = stageQP M.carrier x P.P P.le)
    (hQle : Q.qLe = stageQle M.carrier x P.P P.le) (hQo : Q.qOne = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    Q.eval hG = ladderPoset (M.extend P hG).carrier x := by
  refine poset_ext ?_ ?_ ?_
  · rw [Q.eval_P hG, hQP, val_stageQP M P ho hx hxp hG]
  · rw [Q.eval_le hG, hQle, val_stageQle M P ho hx hxp hG]
  · rw [Q.eval_one hG, hQo, val_empty]
    rfl

/-- The countable support iteration of the poset, of any length in the model. An iteration which
mixes this poset with others can use the same operations at its own stages. -/
def iterSpec (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)
    {x : ZFSet.{u}} (hx : x ∈ M.carrier) (hxp : IsParam M x) : CSIterSpec M κ where
  κ_mem := hκ
  κ_ord := ho
  stageB := fun _ P _ ↦ pool M.carrier P
  stageQP := fun _ ↦ stageQP M.carrier x
  stageQle := fun _ ↦ stageQle M.carrier x
  stageQone := fun _ _ _ ↦ ∅
  stageB_mem := fun _ _ _ _ hP _ ↦ pool_mem hP
  stageQP_mem := fun _ _ _ _ ↦ stageQP_mem hx
  stageQle_mem := fun _ _ _ _ ↦ stageQle_mem hx
  stageQone_mem := fun _ _ _ _ _ _ ↦ empty_mem _
  stageB_def := (definable_pool (M := M.carrier)).reindex (fun | 0 => 1 | _ => 3)
  stageQP_def := (definable_stageQP (M := M.carrier) hx).reindex (· + 1)
  stageQle_def := (definable_stageQle (M := M.carrier) hx).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨ladderForced M P ho hx hxp, rfl, rfl, rfl, rfl⟩

end TopologyByExample.Forcing.LadderPoset
