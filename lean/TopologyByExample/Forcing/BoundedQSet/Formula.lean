/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Nice
public import TopologyByExample.Forcing.PartitionForcing.Names
public import TopologyByExample.Forcing.Miller.ChainCondition
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# Iterands given by a formula and a bookkeeping function

Consider posets whose conditions are subsets of a fixed set `X` of the ground model and whose order
is given by one formula, with parameters from the ground model, a set given by a bookkeeping
function, and the generic filter of the preceding iteration. We define the countable support
iteration of length `ω₂` which uses these posets. The conditions have nice names, so they are small
if `X` has size at most `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration TreePoset

/-- The assignment for the formula of an iterand: the two conditions are the variables `0` and `1`,
the set given by the bookkeeping is the variable `9` and the generic filter is the variable `10`. -/
def assign (a : ℕ → ZFSet.{u}) (c g σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | 2 => a 2
  | 3 => a 3
  | 4 => a 4
  | 6 => a 6
  | 7 => a 7
  | 8 => a 8
  | 9 => c
  | 10 => g
  | 11 => a 11
  | 12 => a 12
  | 13 => a 13
  | _ => a 5

/-- Posets of subsets of a set of the ground model whose order is given by a formula. -/
structure Described (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The formula for the order. -/
  form : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  /-- The parameters of the formula. -/
  par : ℕ → ZFSet.{u}
  /-- The set which includes all conditions. -/
  X : ZFSet.{u}
  /-- The largest condition. -/
  one : ZFSet.{u}
  pure : PureFormula form
  par_mem : ∀ i, par i ∈ M
  X_mem : X ∈ M
  one_mem : one ∈ M
  one_subset : one ⊆ X
  /-- The poset in a larger model. -/
  poset : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N → ∀ {c g : ZFSet.{u}}, c ∈ N → g ∈ N →
    ForcingPoset N
  poset_one : ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}} (hc : c ∈ N)
    (hg : g ∈ N), (poset N hN hc hg).one = one
  poset_subset : ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}}
    (hc : c ∈ N) (hg : g ∈ N), ∀ p ∈ (poset N hN hc hg).P, p ⊆ X
  form_iff : ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}} (hc : c ∈ N)
    (hg : g ∈ N), ∀ σ ∈ N, ∀ τ ∈ N,
      form N (assign par c g σ τ) ↔ (poset N hN hc hg).Le σ τ

namespace Described

variable {M : Set ZFSet.{u}} [TransitiveModel M] (E : Described M)

/-- The nice names for subsets of `X`. -/
def names (P le : ZFSet.{u}) : ZFSet.{u} := niceN M (checkN E.X) P le

/-- The set of nice names belongs to the model. -/
theorem names_mem {P le : ZFSet.{u}} (hP : P ∈ M) (hl : le ∈ M) : E.names P le ∈ M :=
  niceN_mem (checkN_mem E.X_mem) hP hl

/-- The set of nice names is definable. -/
theorem definable_names : DefinablePred M fun ρ ↦ ρ 2 = E.names (ρ 0) (ρ 1) :=
  definable_niceN (checkN_mem E.X_mem)

/-- The names used in the formula. -/
def env (P c σ τ : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  assign (fun i ↦ check ∅ (E.par i)) (check ∅ c) (gDot P ∅) σ τ

/-- The condition `p` forces that `σ` is below `τ` in the forcing given by the set `c`. -/
def ForcesLe (P le c p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le E.pure.exists_formula.choose p (E.env P c σ τ)

/-- The positions of the names among the variables. -/
private def place (σ τ : ℕ) : ℕ → ℕ
  | 0 => σ + 13
  | 1 => τ + 13
  | 2 => 9
  | 3 => 8
  | 4 => 7
  | 6 => 5
  | 7 => 4
  | 8 => 3
  | 9 => 11
  | 10 => 10
  | 11 => 2
  | 12 => 1
  | 13 => 0
  | _ => 6

/-- The forcing relation for the order of the iterands is definable. -/
theorem definable_forcesLe {b : ZFSet.{u}} (hb : b ∈ M) (β P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ E.ForcesLe (ρ P) (ρ le) (entry b (ρ β)) (ρ p) (ρ σ) (ρ τ)) := by
  have he := empty_mem M
  have hck := definable2_check (M := M) he
  have hC (i : ℕ) : check ∅ (E.par i) ∈ M := check_mem he (E.par_mem i)
  have h := DefinablePred.uniformForces (M := M) E.pure.exists_formula.choose
    (P + 13) (le + 13) (p + 13) (place σ τ)
  have h' := (((((h.spec (hC 13)).spec (hC 12)).spec (hC 11)).spec (hC 8)).spec (hC 7))
  replace h' := (((((h'.spec (hC 6)).spec (hC 5)).spec (hC 4)).spec (hC 3)).spec (hC 2))
  refine (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    ((((definable_gDot (M := M)).reindex (fun | 0 => 0 | _ => P + 3))).and
      ((hck.reindex (fun | 0 => 2 | _ => 1)).and
        (((definable_entry hb).reindex (fun | 0 => 2 | _ => β + 3)).and h')))))).of_iff
      fun ρ hρ ↦ ?_
  have key (g d : ZFSet.{u}) (hg : g = gDot (ρ P) ∅) (hd : d = check ∅ (entry b (ρ β))) :
      (envCons (check ∅ (E.par 13)) <| envCons (check ∅ (E.par 12)) <|
        envCons (check ∅ (E.par 11)) <| envCons (check ∅ (E.par 8)) <|
        envCons (check ∅ (E.par 7)) <| envCons (check ∅ (E.par 6)) <|
        envCons (check ∅ (E.par 5)) <| envCons (check ∅ (E.par 4)) <|
        envCons (check ∅ (E.par 3)) <| envCons (check ∅ (E.par 2)) <|
        envCons g <| envCons d <| envCons (entry b (ρ β)) ρ) ∘ place σ τ =
        E.env (ρ P) (entry b (ρ β)) (ρ σ) (ρ τ) := by
    subst hg hd
    funext i
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
  constructor
  · rintro ⟨c, -, d, -, g, -, hg, hd, hc, h⟩
    have hc' : c = entry b (ρ β) := hc
    subst hc'
    unfold ForcesLe
    rw [← key g d hg hd]
    exact h
  · intro h
    refine ⟨_, entry_mem hb (hρ β), _, check_mem he (entry_mem hb (hρ β)), gDot (ρ P) ∅, ?_, rfl,
      rfl, rfl, ?_⟩
    · have hck' : Definable2 M fun y x ↦ y = check ∅ x :=
        (hck.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
      have hcm : ∀ x ∈ M, check ∅ x ∈ M := fun _ ↦ check_mem he
      obtain ⟨A, hA, hAi⟩ := replacement_of_definable
        (P := fun p y ↦ y = ZFSet.pair (check ∅ p) p) (by zfdef [hck', hcm]) (hρ P)
        (fun p hp ↦ ⟨_, ⟨pair_mem (hcm p (trans (hρ P) hp)) (trans (hρ P) hp), rfl⟩,
          fun y hy ↦ hy.2⟩)
      convert hA using 1
      ext z
      rw [mem_gDot, hAi]
      constructor
      · rintro ⟨p, hp, rfl⟩
        exact ⟨pair_mem (hcm p (trans (hρ P) hp)) (trans (hρ P) hp), p, hp, rfl⟩
      · exact fun ⟨_, p, hp, h⟩ ↦ ⟨p, hp, h⟩
    · unfold ForcesLe at h
      rw [← key _ _ rfl rfl] at h
      exact h

section StageNames

variable {b β P le : ZFSet.{u}}

/-- A name for the conditions at stage `β`. -/
def stageQP (b β P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ E.ForcesLe P le (entry b β) p τ τ) (E.names P le) P

/-- A name for the order at stage `β`. -/
def stageQle (b β P le : ZFSet.{u}) : ZFSet.{u} :=
  let B := E.names P le
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ B, ∃ τ ∈ B,
    z = opairName ∅ σ τ ∧ E.ForcesLe P le (entry b β) p σ τ) (opairNameAmbient M B) P

/-- The name for the conditions belongs to the model. -/
theorem stageQP_mem (hb : b ∈ M) (hβ : β ∈ M) (hP : P ∈ M) (hl : le ∈ M) :
    E.stageQP b β P le ∈ M := by
  refine pairSep_mem ?_ (E.names_mem hP hl) hP
  exact (((E.definable_forcesLe hb 0 1 2 4 3 3).spec hβ).spec hP |>.reindex
    (fun | 0 => 0 | n + 1 => n + 1)).spec hl |>.of_iff fun _ _ ↦ Iff.rfl

/-- The name for the order belongs to the model. -/
theorem stageQle_mem (hb : b ∈ M) (hβ : β ∈ M) (hP : P ∈ M) (hl : le ∈ M) :
    E.stageQle b β P le ∈ M := by
  have hB := E.names_mem hP hl
  refine pairSep_mem ?_ (opairNameAmbient_mem hB) hP
  exact DefinablePred.bex_const trans hB (DefinablePred.bex_const trans hB
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      ((((E.definable_forcesLe hb 0 1 2 6 4 3).spec hβ).spec hP).spec hl)))

/-- The members of the name for the order. -/
theorem mem_stageQle (hP : P ∈ M) (hl : le ∈ M) {z : ZFSet.{u}} :
    z ∈ E.stageQle b β P le ↔ ∃ σ ∈ E.names P le, ∃ τ ∈ E.names P le,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ E.ForcesLe P le (entry b β) p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, opairName_mem_ambient (E.names_mem hP hl) hσ hτ, p, hp, rfl, σ, hσ, τ, hτ,
      rfl, h⟩

/-- An operation with values in the model is definable if membership in its values is. -/
private theorem eq_value {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hm : ∀ β P le, β ∈ M → P ∈ M → le ∈ M → F β P le ∈ M)
    (hd : DefinablePred M (fun ρ ↦ ρ 0 ∈ F (ρ 1) (ρ 2) (ρ 3))) :
    DefinablePred M (fun ρ ↦ ρ 3 = F (ρ 0) (ρ 1) (ρ 2)) := by
  refine (DefinablePred.all ((DefinablePred.mem nonempty 0 4).iff hd)).of_iff fun ρ hρ ↦ ?_
  change (∀ x ∈ M, x ∈ ρ 3 ↔ x ∈ F (ρ 0) (ρ 1) (ρ 2)) ↔ _
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 3) hx)).mp hx, fun hx ↦
      (h x (trans (hm _ _ _ (hρ 0) (hρ 1) (hρ 2)) hx)).mpr hx⟩
  · intro h x _
    rw [h]

/-- The name for the conditions is definable from the stage and its poset. -/
theorem definable_stageQP (hb : b ∈ M) :
    DefinablePred M (fun ρ ↦ ρ 3 = E.stageQP b (ρ 0) (ρ 1) (ρ 2)) := by
  apply eq_value fun β P le hβ hP hl ↦ E.stageQP_mem hb hβ hP hl
  have hB := E.definable_names.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)
  refine (DefinablePred.ex (hB.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 4
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (E.definable_forcesLe hb 4 5 6 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, stageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, E.names_mem (hρ 2) (hρ 3), rfl, h⟩⟩

/-- The name for the order is definable from the stage and its poset. -/
theorem definable_stageQle (hb : b ∈ M) :
    DefinablePred M (fun ρ ↦ ρ 3 = E.stageQle b (ρ 0) (ρ 1) (ρ 2)) := by
  apply eq_value fun β P le hβ hP hl ↦ E.stageQle_mem hb hβ hP hl
  have hB := E.definable_names.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)
  refine (DefinablePred.ex (hB.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 5 ((DefinablePred.pairOpairName 4 2 1 0).and
      (E.definable_forcesLe hb 5 6 7 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [E.mem_stageQle (hρ 2) (hρ 3)]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, E.names_mem (hρ 2) (hρ 3), rfl, h⟩⟩

/-- A nice name is a name. -/
theorem isName_names (P : ForcingPoset M) (ho : P.one = ∅) {τ : ZFSet.{u}}
    (hτ : τ ∈ E.names P.P P.le) : IsName P.P τ := by
  rw [isName_iff]
  intro z hz
  obtain ⟨-, hs⟩ := (mem_powN P.P_mem (checkN_mem E.X_mem)).mp
    (ZFSet.mem_sep.mp (show τ ∈ niceN M _ _ _ from hτ)).1
  obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  obtain ⟨x, -, rfl⟩ := mem_checkN.mp hc
  exact ⟨_, p, rfl, hp, isName_check (ho ▸ P.one_mem_P) x⟩

/-- The canonical name of the largest condition is nice. -/
theorem check_one_mem (P : ForcingPoset M) (ho : P.one = ∅) :
    check ∅ E.one ∈ E.names P.P P.le := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  change _ ∈ niceN M _ _ _
  refine ZFSet.mem_sep.mpr ⟨(mem_powN P.P_mem (checkN_mem E.X_mem)).mpr
    ⟨check_mem (empty_mem M) E.one_mem, fun z hz ↦ ?_⟩, fun _ _ _ _ _ _ h1 h2 hne ↦ ?_⟩
  · obtain ⟨s, hs, rfl⟩ := mem_check.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_checkN.mpr ⟨s, E.one_subset hs, rfl⟩, h0P⟩
  · obtain ⟨_, _, hE1⟩ := mem_check.mp h1
    obtain ⟨_, _, hE2⟩ := mem_check.mp h2
    exact (hne ((ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm)).elim

end StageNames

section StageEval

variable {M : CTM.{u}} (E : Described M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
  {b β : ZFSet.{u}}

include ho in
/-- The set `stageQP` is a name. -/
theorem isName_stageQP : IsName P.P (E.stageQP b β P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, E.isName_names P ho hτ⟩

include ho in
/-- The set `stageQle` is a name. -/
theorem isName_stageQle : IsName P.P (E.stageQle b β P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := (E.mem_stageQle P.P_mem P.le_mem).mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P)
    (E.isName_names P ho hs) (E.isName_names P ho ht)⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hb : b ∈ M.carrier) (hβ : β ∈ M.carrier)

/-- The forcing used at stage `β`. -/
abbrev stagePoset : ForcingPoset (M.extend P hG).carrier :=
  E.poset (M.extend P hG).carrier (subset_genericExtension P hG.one_mem)
    (subset_genericExtension P hG.one_mem (entry_mem hb hβ))
    (genericSet_mem_genericExtension P hG.toIsFilter)

include ho hG hb hβ

/-- The truth lemma for the order of the iterand at stage `β`. -/
theorem forcesLe_iff {σ τ : ZFSet.{u}} (hσ : σ ∈ E.names P.P P.le) (hτ : τ ∈ E.names P.P P.le) :
    (∃ p ∈ G, E.ForcesLe P.P P.le (entry b β) p σ τ) ↔
      (E.stagePoset P hG hb hβ).Le (val G σ) (val G τ) := by
  have he := empty_mem M.carrier
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hσn := E.isName_names P ho hσ
  have hτn := E.isName_names P ho hτ
  have hB := E.names_mem P.P_mem P.le_mem
  have hgd := gDot_mem P
  rw [ho] at hgd
  let ν := E.env P.P (entry b β) σ τ
  have hp (i) : check ∅ (E.par i) ∈ M.carrier := check_mem he (E.par_mem i)
  have hρ : ∀ i, ν i ∈ M.carrier := by
    intro i
    unfold ν env assign
    split
    exacts [trans hB hσ, trans hB hτ, hp _, hp _, hp _, hp _, hp _, hp _,
      check_mem he (entry_mem hb hβ), hgd, hp _, hp _, hp _, hp _]
  have hn : ∀ i, IsName P.P (ν i) := by
    intro i
    unfold ν env assign
    split
    any_goals exact isName_check h0P _
    exacts [hσn, hτn, isName_gDot h0P]
  have ht := truth_lemma hG E.pure.exists_formula.choose hρ hn
  have hm (i) : (val G ∘ ν) i ∈ (M.extend P hG).carrier := ⟨_, hρ i, hn i, rfl⟩
  have hr := E.pure.exists_formula.choose_spec (M.extend P hG).carrier trans _ hm
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans ?_)
  apply hr.trans
  have hg := val_gDot (poset := P) hG.toIsFilter
  rw [ho] at hg
  have hval : val G ∘ ν = assign E.par (entry b β) (genericSet P G) (val G σ) (val G τ) := by
    funext i
    unfold ν env assign
    simp only [Function.comp_apply]
    split <;> first | rfl | exact val_check h0 _ | exact hg
  rw [hval]
  exact E.form_iff _ _ _ _ _ (hm 0) _ (hm 1)

/-- Every condition of the iterand has a nice name. -/
theorem exists_niceName {T : ZFSet.{u}} (hT : T ∈ (E.stagePoset P hG hb hβ).P) :
    ∃ τ ∈ E.names P.P P.le, val G τ = T := by
  obtain ⟨σ, hm, hn, rfl⟩ := trans (E.stagePoset P hG hb hβ).P_mem hT
  obtain ⟨τ, ht, hv⟩ := exists_niceN M P ho E.X_mem hm hn
  exact ⟨τ, ht, hv G hG (E.poset_subset _ _ _ _ _ hT)⟩

/-- The name for the conditions is evaluated to the set of conditions. -/
theorem val_stageQP :
    val G (E.stageQP b β P.P P.le) = (E.stagePoset P hG hb hβ).P := by
  ext T
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, q, -, he, hf⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ((E.forcesLe_iff P ho hG hb hβ hs hs).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, ht, rfl⟩ := E.exists_niceName P ho hG hb hβ h
    obtain ⟨p, hg, hf⟩ := (E.forcesLe_iff P ho hG hb hβ ht ht).mpr (.refl h)
    exact ⟨τ, p, ZFSet.mem_pairSep.mpr ⟨τ, ht, p, hG.subset hg, rfl, hf⟩, hg, rfl⟩

/-- The name for the order is evaluated to the order. -/
theorem val_stageQle :
    val G (E.stageQle b β P.P P.le) = (E.stagePoset P hG hb hβ).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := (E.mem_stageQle P.P_mem P.le_mem).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (E.forcesLe_iff P ho hG hb hβ hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨S, hS, T, hT, rfl⟩ := ZFSet.mem_prod.mp ((E.stagePoset P hG hb hβ).le_subset hz)
    obtain ⟨σ, hs, rfl⟩ := E.exists_niceName P ho hG hb hβ hS
    obtain ⟨τ, ht, rfl⟩ := E.exists_niceName P ho hG hb hβ hT
    obtain ⟨p, hg, hf⟩ := (E.forcesLe_iff P ho hG hb hβ hs ht).mpr hz
    exact ⟨_, p, (E.mem_stageQle P.P_mem P.le_mem).mpr
      ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg, val_opairName he⟩

end StageEval

section Spec

variable {M : CTM.{u}} (E : Described M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iterand at stage `β`. -/
def stageForced {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
    (ho : P.one = ∅) : ForcedPosetData M P where
  B := E.names P.P P.le
  qP := E.stageQP b β P.P P.le
  qLe := E.stageQle b β P.P P.le
  qOne := check ∅ E.one
  B_mem := E.names_mem P.P_mem P.le_mem
  Q_P_mem := E.stageQP_mem hb hβ P.P_mem P.le_mem
  Q_le_mem := E.stageQle_mem hb hβ P.P_mem P.le_mem
  Q_one_mem := check_mem (empty_mem _) E.one_mem
  B_names := fun _ ht ↦ E.isName_names P ho ht
  Q_P_name := E.isName_stageQP P ho
  Q_le_name := E.isName_stageQle P ho
  Q_one_name := isName_check (ho ▸ P.one_mem_P) _
  Q_one_mem_B := E.check_one_mem P ho
  evalPoset := fun {G} hG ↦ ⟨E.stagePoset P hG hb hβ,
    (E.val_stageQP P ho hG hb hβ).symm, (E.val_stageQle P ho hG hb hβ).symm,
    (E.poset_one _ _ _ _).trans (val_check (ho ▸ hG.one_mem) _).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_niceN M P ho E.X_mem hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr
      (trans (E.names_mem P.P_mem P.le_mem) ht) hs
      (E.isName_names P ho ht) hsn).mpr fun G hG hg ↦ hval G hG ?_⟩
    have hm := (truth_mem hG hs (E.stageQP_mem hb hβ P.P_mem P.le_mem) hsn
      (E.isName_stageQP P ho)).mpr ⟨r, hg, hf⟩
    rw [E.val_stageQP P ho hG hb hβ] at hm
    exact E.poset_subset _ _ _ _ _ hm

/-- The iteration of length `ω₂` with bookkeeping function `b`. -/
def spec : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := fun _ ↦ E.names
  stageQP := E.stageQP b
  stageQle := E.stageQle b
  stageQone := fun _ _ _ ↦ check ∅ E.one
  stageB_mem := fun _ _ _ _ ↦ E.names_mem
  stageQP_mem := fun _ _ _ ↦ E.stageQP_mem hb
  stageQle_mem := fun _ _ _ ↦ E.stageQle_mem hb
  stageQone_mem := fun _ _ _ _ _ _ ↦ check_mem (empty_mem _) E.one_mem
  stageB_def := E.definable_names.reindex (· + 1)
  stageQP_def := E.definable_stageQP hb
  stageQle_def := E.definable_stageQle hb
  stage_forced := fun _ hβ P ho ↦
    ⟨E.stageForced hb (trans aleph2In_mem hβ) P ho, rfl, rfl, rfl, rfl⟩

/-- Over every poset, the iterand is the forcing given by the bookkeeping. -/
theorem eval_eq {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
    (ho : P.one = ∅) (Q : ForcedPosetData M P) (h₁ : Q.qP = (E.spec hb).stageQP β P.P P.le)
    (h₂ : Q.qLe = (E.spec hb).stageQle β P.P P.le)
    (h₃ : Q.qOne = (E.spec hb).stageQone β P.P P.le) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    Q.eval hK = E.stagePoset P hK hb hβ := by
  have hp := (Q.eval_P hK).trans ((congrArg (val K) h₁).trans (E.val_stageQP P ho hK hb hβ))
  have hl := (Q.eval_le hK).trans ((congrArg (val K) h₂).trans (E.val_stageQle P ho hK hb hβ))
  have h1 : (Q.eval hK).one = (E.stagePoset P hK hb hβ).one :=
    ((Q.eval_one hK).trans ((congrArg (val K) h₃).trans (val_check (ho ▸ hK.one_mem) _))).trans
      (E.poset_one _ _ _ _).symm
  revert hp hl h1
  generalize Q.eval hK = A
  generalize E.stagePoset P hK hb hβ = B
  intro hp hl h1
  cases A
  cases B
  simp only at hp hl h1
  subst hp hl h1
  rfl

/-- A property of the posets in all models which contain `M` is supplied by the iterands. -/
theorem supplies_spec {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}} (hc : c ∈ N.carrier)
      (hg : g ∈ N.carrier), Φ N (E.poset N.carrier hN hc hg)) : Supplies (E.spec hb) Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  rw [E.eval_eq hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK]
  exact h (M.extend P hK) _ _ _

end Spec

/-- Nice names for subsets of a set of size at most `ℵ₁` are small. -/
theorem names_small {M : CTM.{u}} (E : Described M.carrier) {P : ForcingPoset M.carrier}
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier)
    (hXs : E.X ⊆ PartitionForcing.Small M.carrier)
    (hX : HasInjectionIn M.carrier E.X (aleph1In M.carrier)) :
    E.names P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  intro τ hτ
  have hP := P.P_mem
  have hC := checkN_mem E.X_mem
  obtain ⟨hτ, hanti⟩ := ZFSet.mem_sep.mp (show τ ∈ niceN M.carrier _ _ _ from hτ)
  obtain ⟨hτV, hτs⟩ := (mem_powN hP hC).mp hτ
  have h1 := aleph1In_mem (M := M.carrier)
  have hpow := powersetIn_mem hP
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hC1 : HasInjectionIn M.carrier (checkN E.X) (aleph1In M.carrier) := by
    have hck : Definable2 M.carrier fun y x ↦ y = check ∅ x :=
      ((definable2_check (M := M.carrier) (empty_mem _)).reindex (fun | 0 => 1 | _ => 0)).of_iff
        fun _ _ ↦ Iff.rfl
    obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
      (P := fun z y ↦ z = check ∅ y) hC E.X_mem hck fun z hz ↦ mem_checkN.mp hz
    refine hasInjectionIn_trans hC E.X_mem h1 ⟨F, hF, hFf, fun z hz z' hz' c _ h h' ↦ ?_⟩ hX
    have hn := isFunction_of_isFunc hFf
    rw [hFs z hz, hFs z' hz', apply_eq_of_mem hn h, apply_eq_of_mem hn h']
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun c A ↦ ∀ q ∈ P.P, q ∈ A ↔ ZFSet.pair c q ∈ τ) hC hpow (by zfdef) (fun c hc ↦ by
      have hcV := trans hC hc
      exact ⟨ZFSet.sep (fun q ↦ ZFSet.pair c q ∈ τ) P.P, (mem_powersetIn hP).mpr
        ⟨sep_mem_of_definable (by zfdef) hP, ZFSet.sep_subset⟩,
        fun q hq ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hq, h⟩⟩⟩)
  have hU := sUnion_mem (ran_mem hF)
  have hU1 : HasInjectionIn M.carrier (ZFSet.sUnion (ran F)) (aleph1In M.carrier) :=
    hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In hsub hC hC1 hF
      (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf) fun c hc ↦ by
        obtain ⟨hA, hAP⟩ := (mem_powersetIn hP).mp (apply_mem_codomain hFf hc)
        refine hcc _ hA ⟨hAP, fun p hp q hq hne ↦ ?_⟩
        exact hanti c hc p (hAP hp) q (hAP hq) ((hFs c hc p (hAP hp)).mp hp)
          ((hFs c hc q (hAP hq)).mp hq) hne
  have hprod := prod_mem hC hU
  refine small_of_subset hτV (fun z hz ↦ ?_) (hasInjectionIn_trans hτV hprod h1
    (hasInjectionIn_of_subset hτV fun z hz ↦ ?_) (hasInjectionIn_trans hprod (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hC hU h1 h1 hC1 hU1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)))
  · obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
    obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hc
    exact small_pair (small_check (hXs hx)) (hs hq)
  · obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
    refine ZFSet.pair_mem_prod.mpr ⟨hc, ZFSet.mem_sUnion.mpr ⟨apply F c, mem_ran.mpr ⟨c,
      pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hc)⟩, ?_⟩⟩
    exact (hFs c hc q hq).mpr hz

end Described

end TopologyByExample.Forcing.BoundedQSet
