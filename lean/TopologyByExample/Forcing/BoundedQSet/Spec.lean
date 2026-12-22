/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Mixed
public import TopologyByExample.Forcing.PartitionForcing.Names
public import TopologyByExample.Forcing.Miller.ChainCondition
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# The iteration with two kinds of tasks

We define the countable support iteration of length `ω₂` in which each stage forces with the
poset for the task given by a bookkeeping function. The iterands are proper, and under the
continuum hypothesis the iteration has the `ℵ₂`-chain condition. The construction follows that in
`Forcing/PartitionForcing/Spec`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

/-- The sets of the ground model used by the coding forcings. -/
structure Ground (M : Set ZFSet.{u}) where
  /-- The tower. -/
  B : ZFSet.{u}
  /-- The almost disjoint family. -/
  A : ZFSet.{u}
  /-- The code for pairs. -/
  e : ZFSet.{u}
  memB : B ∈ M
  memA : A ∈ M
  meme : e ∈ M

variable {M : Set ZFSet.{u}} [TransitiveModel M] (D : Ground M)

/-- The constants of the formula. -/
def consts (D : Ground M) : ℕ → ZFSet.{u}
  | 11 => D.B
  | 12 => D.A
  | 13 => D.e
  | i => constants (aleph1In M) i

/-- The constants of the formula belong to the model. -/
theorem consts_mem (i : ℕ) : consts D i ∈ M := by
  unfold consts
  split
  exacts [D.memB, D.memA, D.meme, constants_mem aleph1In_mem i]

/-- The names used in the formula. -/
def names (D : Ground M) (P c σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | 9 => check ∅ c
  | 10 => gDot P ∅
  | i => check ∅ (consts D i)

/-- The condition `p` forces that `σ` is below `τ` in the forcing for the task `c`. -/
def ForcesLe (D : Ground M) (P le c p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le pure_mixOn.{u}.exists_formula.choose p (names D P c σ τ)

/-- The positions of the names among the variables. -/
private def place (σ τ : ℕ) : ℕ → ℕ
  | 0 => σ + 13
  | 1 => τ + 13
  | 2 => 9
  | 3 => 8
  | 4 => 7
  | 5 => 6
  | 6 => 5
  | 7 => 4
  | 9 => 11
  | 10 => 10
  | 11 => 2
  | 12 => 1
  | 13 => 0
  | _ => 3

/-- The forcing relation for the order of the iterands is definable. -/
theorem definable_forcesLe {b : ZFSet.{u}} (hb : b ∈ M) (β P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ ForcesLe D (ρ P) (ρ le) (entry b (ρ β)) (ρ p) (ρ σ) (ρ τ)) := by
  have he := empty_mem M
  have hck := definable2_check (M := M) he
  have hC (i : ℕ) : check ∅ (consts D i) ∈ M :=
    check_mem he (consts_mem D i)
  have h := DefinablePred.uniformForces (M := M) pure_mixOn.{u}.exists_formula.choose
    (P + 13) (le + 13) (p + 13) (place σ τ)
  have h' := (((((h.spec (hC 13)).spec (hC 12)).spec (hC 11)).spec (hC 8)).spec (hC 7))
  replace h' := (((((h'.spec (hC 6)).spec (hC 5)).spec (hC 4)).spec (hC 3)).spec (hC 2))
  refine (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    ((((definable_gDot (M := M)).reindex (fun | 0 => 0 | _ => P + 3))).and
      ((hck.reindex (fun | 0 => 2 | _ => 1)).and
        (((definable_entry hb).reindex (fun | 0 => 2 | _ => β + 3)).and h')))))).of_iff
      fun ρ hρ ↦ ?_
  have key (g d : ZFSet.{u}) (hg : g = gDot (ρ P) ∅) (hd : d = check ∅ (entry b (ρ β))) :
      (envCons (check ∅ (consts D 13)) <| envCons (check ∅ (consts D 12)) <|
        envCons (check ∅ (consts D 11)) <| envCons (check ∅ (consts D 8)) <|
        envCons (check ∅ (consts D 7))
        <| envCons (check ∅ (consts D 6)) <| envCons (check ∅
          (consts D 5)) <| envCons (check ∅ (consts D 4)) <|
          envCons (check ∅ (consts D 3)) <| envCons (check ∅
          (consts D 2)) <| envCons g <| envCons d <| envCons (entry b (ρ β)) ρ) ∘
        place σ τ =
        names D (ρ P) (entry b (ρ β)) (ρ σ) (ρ τ) := by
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
def stageQP (D : Ground M) (b β P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ ForcesLe D P le (entry b β) p τ τ) (laverNiceB M P le) P

/-- A name for the order at stage `β`. -/
def stageQle (D : Ground M) (b β P le : ZFSet.{u}) : ZFSet.{u} :=
  let B := laverNiceB M P le
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ B, ∃ τ ∈ B,
    z = opairName ∅ σ τ ∧ ForcesLe D P le (entry b β) p σ τ) (opairNameAmbient M B) P

/-- The name for the conditions belongs to the model. -/
theorem stageQP_mem (hb : b ∈ M) (hβ : β ∈ M) (hP : P ∈ M) (hl : le ∈ M) :
    stageQP D b β P le ∈ M := by
  refine pairSep_mem ?_ (laverNiceB_mem hP hl) hP
  exact (((definable_forcesLe D hb 0 1 2 4 3 3).spec hβ).spec hP |>.reindex
    (fun | 0 => 0 | n + 1 => n + 1)).spec hl |>.of_iff fun _ _ ↦ Iff.rfl

/-- The name for the order belongs to the model. -/
theorem stageQle_mem (hb : b ∈ M) (hβ : β ∈ M) (hP : P ∈ M) (hl : le ∈ M) :
    stageQle D b β P le ∈ M := by
  have hB := laverNiceB_mem hP hl
  refine pairSep_mem ?_ (opairNameAmbient_mem hB) hP
  exact DefinablePred.bex_const trans hB (DefinablePred.bex_const trans hB
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      ((((definable_forcesLe D hb 0 1 2 6 4 3).spec hβ).spec hP).spec hl)))

/-- The members of the name for the order. -/
theorem mem_stageQle (hP : P ∈ M) (hl : le ∈ M) {z : ZFSet.{u}} :
    z ∈ stageQle D b β P le ↔ ∃ σ ∈ laverNiceB M P le, ∃ τ ∈ laverNiceB M P le,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ ForcesLe D P le (entry b β) p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, opairName_mem_ambient (laverNiceB_mem hP hl) hσ hτ, p, hp, rfl, σ, hσ, τ, hτ,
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
    DefinablePred M (fun ρ ↦ ρ 3 = stageQP D b (ρ 0) (ρ 1) (ρ 2)) := by
  apply eq_value fun β P le hβ hP hl ↦ stageQP_mem D hb hβ hP hl
  have hB := (definable_laverNiceB M).reindex (fun | 0 => 3 | 1 => 4 | _ => 0)
  refine (DefinablePred.ex (hB.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 4
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (definable_forcesLe D hb 4 5 6 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, stageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 2) (hρ 3), rfl, h⟩⟩

/-- The name for the order is definable from the stage and its poset. -/
theorem definable_stageQle (hb : b ∈ M) :
    DefinablePred M (fun ρ ↦ ρ 3 = stageQle D b (ρ 0) (ρ 1) (ρ 2)) := by
  apply eq_value fun β P le hβ hP hl ↦ stageQle_mem D hb hβ hP hl
  have hB := (definable_laverNiceB M).reindex (fun | 0 => 3 | 1 => 4 | _ => 0)
  refine (DefinablePred.ex (hB.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 5 ((DefinablePred.pairOpairName 4 2 1 0).and
      (definable_forcesLe D hb 5 6 7 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_stageQle D (hρ 2) (hρ 3)]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 2) (hρ 3), rfl, h⟩⟩

end StageNames

section StageEval

variable (M : CTM.{u}) (D : Ground M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
  {b β : ZFSet.{u}}

include ho in
/-- The set `stageQP` is a name. -/
theorem isName_stageQP : IsName P.P (stageQP D b β P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_of_mem_laverNiceB P ho hτ⟩

include ho in
/-- The set `stageQle` is a name. -/
theorem isName_stageQle : IsName P.P (stageQle D b β P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := (mem_stageQle D P.P_mem P.le_mem).mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P)
    (isName_of_mem_laverNiceB P ho hs) (isName_of_mem_laverNiceB P ho ht)⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hb : b ∈ M.carrier) (hβ : β ∈ M.carrier)

/-- The forcing used at stage `β`. -/
abbrev stagePoset : ForcingPoset (M.extend P hG).carrier :=
  mixPoset (M.extend P hG).carrier (subset_genericExtension P hG.one_mem aleph1In_mem)
    (subset_genericExtension P hG.one_mem D.memB) (subset_genericExtension P hG.one_mem D.memA)
    (subset_genericExtension P hG.one_mem D.meme)
    (subset_genericExtension P hG.one_mem (entry_mem hb hβ))
    (genericSet_mem_genericExtension P hG.toIsFilter)

include ho hG hb hβ

/-- The truth lemma for the order of the iterand at stage `β`. -/
theorem forcesLe_iff {σ τ : ZFSet.{u}} (hσ : σ ∈ laverNiceB M.carrier P.P P.le)
    (hτ : τ ∈ laverNiceB M.carrier P.P P.le) :
    (∃ p ∈ G, ForcesLe D P.P P.le (entry b β) p σ τ) ↔
      (stagePoset M D P hG hb hβ).Le (val G σ) (val G τ) := by
  have he := empty_mem M.carrier
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hσn := isName_of_mem_laverNiceB P ho hσ
  have hτn := isName_of_mem_laverNiceB P ho hτ
  have hgd := gDot_mem P
  rw [ho] at hgd
  let ν := names D P.P (entry b β) σ τ
  have hρ : ∀ i, ν i ∈ M.carrier := by
    intro i
    unfold ν names
    split
    · exact ((mem_laverNiceB P.P_mem).mp hσ).1
    · exact ((mem_laverNiceB P.P_mem).mp hτ).1
    · exact check_mem he (entry_mem hb hβ)
    · exact hgd
    · exact check_mem he (consts_mem D _)
  have hn : ∀ i, IsName P.P (ν i) := by
    intro i
    unfold ν names
    split
    · exact hσn
    · exact hτn
    · exact isName_check h0P _
    · exact isName_gDot h0P
    · exact isName_check h0P _
  have ht := truth_lemma hG pure_mixOn.{u}.exists_formula.choose hρ hn
  have hm (i) : (val G ∘ ν) i ∈ (M.extend P hG).carrier := ⟨_, hρ i, hn i, rfl⟩
  have hr := pure_mixOn.{u}.exists_formula.choose_spec (M.extend P hG).carrier trans _ hm
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans ?_)
  apply hr.trans
  have hg := val_gDot (poset := P) hG.toIsFilter
  rw [ho] at hg
  have h9 : (val G ∘ ν) 9 = entry b β := val_check h0 _
  have h10 : (val G ∘ ν) 10 = genericSet P G := hg
  have h11 : (val G ∘ ν) 11 = D.B := val_check h0 _
  have h12 : (val G ∘ ν) 12 = D.A := val_check h0 _
  have h13 : (val G ∘ ν) 13 = D.e := val_check h0 _
  refine (mixOn_iff (I := aleph1In M.carrier) hm (hI := subset_genericExtension P hG.one_mem
    aleph1In_mem) (hB := hm 11) (hA := hm 12) (he := hm 13) (hc := hm 9) (hg := hm 10)
      fun i h2 h8 ↦ ?_).trans ?_
  · have : ν i = check ∅ (constants (aleph1In M.carrier) i) := by
      unfold ν names consts
      split <;> first | omega | (split <;> first | rfl | omega)
    change val G (ν i) = _
    rw [this, val_check h0]
  · unfold stagePoset
    simp only [h9, h10, h11, h12, h13]
    rfl

/-- Every condition of the iterand has a nice name. -/
theorem exists_niceName {T : ZFSet.{u}} (hT : T ∈ (stagePoset M D P hG hb hβ).P) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, val G τ = T := by
  obtain ⟨σ, hm, hn, rfl⟩ := trans (stagePoset M D P hG hb hβ).P_mem hT
  obtain ⟨τ, ht, hv⟩ := exists_laverNiceB_equiv M P ho hm hn
  refine ⟨τ, ht, (hv G hG).trans (ZFSet.ext fun _ ↦ ?_)⟩
  rw [ZFSet.mem_inter]
  exact ⟨And.left, fun hx ↦ ⟨hx, rndBinSeqs_subset_finSeqs (mixPoset_subset hT hx)⟩⟩

/-- The name for the conditions is evaluated to the set of conditions. -/
theorem val_stageQP :
    val G (stageQP D b β P.P P.le) = (stagePoset M D P hG hb hβ).P := by
  ext T
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, q, -, he, hf⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ((forcesLe_iff M D P ho hG hb hβ hs hs).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, ht, rfl⟩ := exists_niceName M D P ho hG hb hβ h
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M D P ho hG hb hβ ht ht).mpr (.refl h)
    exact ⟨τ, p, ZFSet.mem_pairSep.mpr ⟨τ, ht, p, hG.subset hg, rfl, hf⟩, hg, rfl⟩

/-- The name for the order is evaluated to the order. -/
theorem val_stageQle :
    val G (stageQle D b β P.P P.le) = (stagePoset M D P hG hb hβ).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := (mem_stageQle D P.P_mem P.le_mem).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (forcesLe_iff M D P ho hG hb hβ hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨S, hS, T, hT, rfl⟩ := ZFSet.mem_prod.mp ((stagePoset M D P hG hb hβ).le_subset hz)
    obtain ⟨σ, hs, rfl⟩ := exists_niceName M D P ho hG hb hβ hS
    obtain ⟨τ, ht, rfl⟩ := exists_niceName M D P ho hG hb hβ hT
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M D P ho hG hb hβ hs ht).mpr hz
    exact ⟨_, p, (mem_stageQle D P.P_mem P.le_mem).mpr
      ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg, val_opairName he⟩

end StageEval

/-- The largest tree has a nice name. -/
theorem check_mem_niceName {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (ho : P.one = ∅) : check (∅ : ZFSet.{u}) rndBinSeqs.{u} ∈ laverNiceB M P.P P.le := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  refine (mem_laverNiceB P.P_mem).mpr ⟨check_mem (empty_mem M) rndBinSeqs_mem, fun z hz ↦ ?_,
    fun _ _ _ _ _ _ h1 h2 hne ↦ ?_⟩
  · obtain ⟨s, hs, rfl⟩ := mem_check.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_finSeqsCkImg.mpr ⟨s, rndBinSeqs_subset_finSeqs hs, rfl⟩, h0P⟩
  · obtain ⟨_, _, hE1⟩ := mem_check.mp h1
    obtain ⟨_, _, hE2⟩ := mem_check.mp h2
    exact (hne ((ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm)).elim

variable (M : CTM.{u}) (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iterand at stage `β`. -/
def stageForced {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
    (ho : P.one = ∅) : ForcedPosetData M P where
  B := laverNiceB M.carrier P.P P.le
  qP := stageQP D b β P.P P.le
  qLe := stageQle D b β P.P P.le
  qOne := check ∅ rndBinSeqs.{u}
  B_mem := laverNiceB_mem P.P_mem P.le_mem
  Q_P_mem := stageQP_mem D hb hβ P.P_mem P.le_mem
  Q_le_mem := stageQle_mem D hb hβ P.P_mem P.le_mem
  Q_one_mem := check_mem (empty_mem _) rndBinSeqs_mem
  B_names := fun _ ht ↦ isName_of_mem_laverNiceB P ho ht
  Q_P_name := isName_stageQP M D P ho
  Q_le_name := isName_stageQle M D P ho
  Q_one_name := isName_check (ho ▸ P.one_mem_P) _
  Q_one_mem_B := check_mem_niceName P ho
  evalPoset := fun {G} hG ↦ ⟨stagePoset M D P hG hb hβ,
    (val_stageQP M D P ho hG hb hβ).symm, (val_stageQle M D P ho hG hb hβ).symm,
    mixPoset_one.trans (val_check (ho ▸ hG.one_mem) _).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_laverNiceB_equiv M P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr ((mem_laverNiceB P.P_mem).mp ht).1 hs
      (isName_of_mem_laverNiceB P ho ht) hsn).mpr fun G hG hg ↦ ?_⟩
    have hm := (truth_mem hG hs (stageQP_mem D hb hβ P.P_mem P.le_mem) hsn
      (isName_stageQP M D P ho)).mpr ⟨r, hg, hf⟩
    rw [val_stageQP M D P ho hG hb hβ] at hm
    rw [hval G hG]
    ext x
    rw [ZFSet.mem_inter]
    exact ⟨And.left, fun hx ↦ ⟨hx, rndBinSeqs_subset_finSeqs (mixPoset_subset hm hx)⟩⟩

/-- The iteration of length `ω₂` with bookkeeping function `b`. -/
def spec : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := fun _ ↦ laverNiceB M.carrier
  stageQP := stageQP D b
  stageQle := stageQle D b
  stageQone := fun _ _ _ ↦ check ∅ rndBinSeqs.{u}
  stageB_mem := fun _ _ _ _ ↦ laverNiceB_mem
  stageQP_mem := fun _ _ _ ↦ stageQP_mem D hb
  stageQle_mem := fun _ _ _ ↦ stageQle_mem D hb
  stageQone_mem := fun _ _ _ _ _ _ ↦ check_mem (empty_mem _) rndBinSeqs_mem
  stageB_def := (definable_laverNiceB M.carrier).reindex (· + 1)
  stageQP_def := definable_stageQP D hb
  stageQle_def := definable_stageQle D hb
  stage_forced := fun _ hβ P ho ↦
    ⟨stageForced M D hb (trans aleph2In_mem hβ) P ho, rfl, rfl, rfl, rfl⟩

/-- Every iterand is the forcing for the family given by the bookkeeping. -/
theorem stage_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (spec M D hb) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (spec M D hb) hγ).eval hK =
      stagePoset M D _ hK hb (trans aleph2In_mem hγ) := by
  let P := csIterPoset M (spec M D hb) (ZFSet.mem_insert_of_mem _ hγ)
  let Q := csIterStageQ M (spec M D hb) hγ
  have hγM : γ ∈ M.carrier := trans aleph2In_mem hγ
  have hp : (Q.eval hK).P = (stagePoset M D P hK hb hγM).P := by
    rw [Q.eval_P hK, csIterStageQ_QP]
    exact val_stageQP M D P rfl hK hb hγM
  have hl : (Q.eval hK).le = (stagePoset M D P hK hb hγM).le := by
    rw [Q.eval_le hK, csIterStageQ_Qle]
    exact val_stageQle M D P rfl hK hb hγM
  have ho : (Q.eval hK).one = rndBinSeqs.{u} := by
    rw [Q.eval_one hK, csIterStageQ_Qone]
    exact val_check (show (∅ : ZFSet.{u}) ∈ K from hK.one_mem) _
  have ho' : (stagePoset M D P hK hb hγM).one = rndBinSeqs.{u} := mixPoset_one
  rw [← ho'] at ho
  change Q.eval hK = stagePoset M D P hK hb hγM
  revert hp hl ho
  generalize Q.eval hK = A
  generalize stagePoset M D P hK hb hγM = B
  intro hp hl ho
  cases A
  cases B
  simp only at hp hl ho
  subst hp hl ho
  rfl

/-- The first uncountable ordinal of the ground model is an index set in every extension. -/
theorem isIndex_extend {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsIndex (M.extend P hG).carrier (aleph1In M.carrier) := by
  refine ⟨isOrdinal_aleph1In, fun i hi ↦ ?_⟩
  obtain ⟨f, hf, h⟩ := isCountableIn_of_mem_aleph1In hi
  exact ⟨f, subset_genericExtension P hG.one_mem hf, h⟩

/-- All iterands are proper. -/
theorem spec_proper : CSIterAllProper M (spec M D hb) := fun γ hγ K hK ↦ by
  rw [stage_eval M D hb hγ hK]
  exact mixPoset_isProper (isIndex_extend M hK)

/-- The iterands consist of sets of finite sequences, so isomorphisms fix them. -/
theorem spec_isoFixed : CSIterStageIsoFixed M (spec M D hb) := by
  apply csIterStageIsoFixed_of_finSeqs
  intro γ hγ K hK T ht
  rw [stage_eval M D hb hγ hK] at ht
  exact fun _ hx ↦ rndBinSeqs_subset_finSeqs (mixPoset_subset ht hx)

/-- The iteration as a poset. -/
abbrev iter : ForcingPoset M.carrier := csIterPoset M (spec M D hb) (ZFSet.mem_insert _ _)

/-- The iteration is proper. -/
theorem iter_proper : IsProperIn M.carrier (iter M D hb) := csIter_isProper _ (spec_proper M D hb)

/-- Under the continuum hypothesis the iteration has the `ℵ₂`-chain condition. -/
theorem iter_cc (hCH : CHIn M.carrier) : HasAleph2CC M.carrier (iter M D hb) :=
  (hasKappaCC_aleph2In_iff _).mp
    (csIter_hasAleph2CC_of_ch _ hCH (spec_proper M D hb) (spec_isoFixed M D hb))

end TopologyByExample.Forcing.BoundedQSet
