/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.Iterand.Names
import TopologyByExample.Forcing.Boolean.Equality

/-!
# Iterands of countable support iterations

A countable support iteration over a model `M` is given by operations which are defined in `M` and
assign to each stage `β` and each poset `P` the names for a poset in the extension by `P`. We
describe such an iterand by the following data, the structure `Iterand M`:

* a set of `P`-names for the conditions, definable from `P`;
* a definable relation `ForcesLe`, which says when `p ∈ P` forces that the condition named by `σ`
  is below the condition named by `τ`;
* the poset of the extension `M[G]`, which has this order between the values of the names.

Every condition of the poset must have a name in the given set, uniformly in the generic filter. We
define from these data the names for the set of conditions and for its order, and the countable
support iteration `Iterand.spec` of any length in `M`. At each stage the iterand is the given poset
of the preceding extension (`Iterand.eval_eq`), so it has all properties which this poset has in
all extensions (`Iterand.supplies_spec`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace ProperIteration

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- Whatever forcing precedes the iterand, its value in the generic extension satisfies `Φ`. -/
def Supplies (A : CSIterSpec M κ) (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) : Prop :=
  ∀ β ∈ κ, ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ Q : ForcedPosetData M P,
    Q.qP = A.stageQP β P.P P.le → Q.qLe = A.stageQle β P.P P.le →
    Q.qOne = A.stageQone β P.P P.le → ∀ K (hK : IsGeneric P K), Φ (M.extend P hK) (Q.eval hK)

/-- Two properties supplied by an iterand are supplied together. -/
theorem Supplies.and {A : CSIterSpec M κ} {Φ Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies A Φ) (h' : Supplies A Ψ) : Supplies A fun N Q ↦ Φ N Q ∧ Ψ N Q :=
  fun β hβ P ho Q h₁ h₂ h₃ K hK ↦
    ⟨h β hβ P ho Q h₁ h₂ h₃ K hK, h' β hβ P ho Q h₁ h₂ h₃ K hK⟩

/-- A supplied property may be weakened. -/
theorem Supplies.mono {A : CSIterSpec M κ} {Φ Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies A Φ) (hi : ∀ N Q, Φ N Q → Ψ N Q) : Supplies A Ψ :=
  fun β hβ P ho Q h₁ h₂ h₃ K hK ↦ hi _ _ (h β hβ P ho Q h₁ h₂ h₃ K hK)

/-- What an iterand supplies holds at each stage of the iteration. -/
theorem Supplies.stage {A : CSIterSpec M κ} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies A Φ) (γ : ZFSet.{u}) (hγ : γ ∈ κ) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M A (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M A hγ).eval hK) :=
  h γ hγ _ rfl _ (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ) (csIterStageQ_Qone _ hγ) K hK

end ProperIteration

/-! ### Stages at which two iterations agree -/

/-- The iterations `S` and `R` use the same names at the stage `β`. -/
structure SameStage {M : CTM.{u}} {κ : ZFSet.{u}} (S R : CSIterSpec M κ) (β : ZFSet.{u}) :
    Prop where
  qp : S.stageQP β = R.stageQP β
  qle : S.stageQle β = R.stageQle β
  qone : S.stageQone β = R.stageQone β

section SameStage

open ProperIteration

variable {M : CTM.{u}} {κ β : ZFSet.{u}} {S R T : CSIterSpec M κ}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- Each iteration agrees with itself. -/
theorem SameStage.refl (S : CSIterSpec M κ) (β : ZFSet.{u}) : SameStage S S β := ⟨rfl, rfl, rfl⟩

/-- Agreement of iterations at a stage is transitive. -/
theorem SameStage.trans (h : SameStage S R β) (h' : SameStage R T β) : SameStage S T β :=
  ⟨h.qp.trans h'.qp, h.qle.trans h'.qle, h.qone.trans h'.qone⟩

/-- What `R` supplies holds over every poset for the names which `S` uses at the stage `β`, if `S`
agrees with `R` there. -/
theorem SameStage.eval (h : SameStage S R β) (hR : Supplies R Φ) (hβ : β ∈ κ)
    (P : ForcingPoset M.carrier) (ho : P.one = ∅) (Q : ForcedPosetData M P)
    (h₁ : Q.qP = S.stageQP β P.P P.le) (h₂ : Q.qLe = S.stageQle β P.P P.le)
    (h₃ : Q.qOne = S.stageQone β P.P P.le) (K : Set ZFSet.{u}) (hK : IsGeneric P K) :
    Φ (M.extend P hK) (Q.eval hK) :=
  hR β hβ P ho Q (h₁.trans (congrFun₂ h.qp _ _)) (h₂.trans (congrFun₂ h.qle _ _))
    (h₃.trans (congrFun₂ h.qone _ _)) K hK

/-- What `R` supplies holds at the stages at which `S` agrees with `R`. -/
theorem SameStage.stage (h : SameStage S R β) (hR : Supplies R Φ) (hβ : β ∈ κ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M S hβ).eval hK) :=
  h.eval hR hβ _ rfl _ (csIterStageQ_QP _ hβ) (csIterStageQ_Qle _ hβ) (csIterStageQ_Qone _ hβ) K hK

/-- An iteration supplies a property if at each stage it agrees with an iteration which does. -/
theorem ProperIteration.supplies_of_sameStage
    (h : ∀ β ∈ κ, ∃ R, SameStage S R β ∧ Supplies R Φ) : Supplies S Φ :=
  fun β hβ ↦ let ⟨_, hs, hR⟩ := h β hβ; hs.eval hR hβ

end SameStage

/-- Names, uniformly definable in a model `M`, for a poset in each extension of `M`. -/
structure Iterand (M : CTM.{u}) where
  /-- The names for the conditions in the extension by the poset `P` with the order `le`. -/
  names : (P le : ZFSet.{u}) → ZFSet.{u}
  /-- The condition `p` forces that `σ` is below `τ` in the iterand at stage `β`. -/
  ForcesLe : (β P le p σ τ : ZFSet.{u}) → Prop
  /-- A name for the largest condition. -/
  one : ZFSet.{u}
  /-- The iterand at stage `β`, in the extension by `P`. -/
  poset : ∀ {β}, β ∈ M.carrier → ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ {G : Set ZFSet.{u}}
    (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier
  names_mem : ∀ {P le}, P ∈ M.carrier → le ∈ M.carrier → names P le ∈ M.carrier
  definable_names : DefinablePred M.carrier fun ρ ↦ ρ 2 = names (ρ 0) (ρ 1)
  isName_names : ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ τ ∈ names P.P P.le, IsName P.P τ
  definable_forcesLe : DefinablePred M.carrier fun ρ ↦
    ForcesLe (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)
  forcesLe_iff : ∀ {β} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G), ∀ σ ∈ names P.P P.le, ∀ τ ∈ names P.P P.le,
      (∃ p ∈ G, ForcesLe β P.P P.le p σ τ) ↔ (poset hβ P ho hG).Le (val G σ) (val G τ)
  one_mem : one ∈ M.carrier
  one_mem_names : ∀ P : ForcingPoset M.carrier, P.one = ∅ → one ∈ names P.P P.le
  poset_one : ∀ {β} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G), (poset hβ P ho hG).one = val G one
  exists_name : ∀ {β} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅),
    ∀ σ ∈ M.carrier, IsName P.P σ → ∃ τ ∈ names P.P P.le, ∀ {G : Set ZFSet.{u}}
      (hG : IsGeneric P G), val G σ ∈ (poset hβ P ho hG).P → val G τ = val G σ

namespace Iterand

variable {M : CTM.{u}} (I : Iterand M) {β P le : ZFSet.{u}}

/-- The relation `ForcesLe` is definable, with any variables. -/
theorem definable_forcesLe_vars (β P le p σ τ : ℕ) : DefinablePred M.carrier fun ρ ↦
    I.ForcesLe (ρ β) (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ) :=
  I.definable_forcesLe.reindex fun | 0 => β | 1 => P | 2 => le | 3 => p | 4 => σ | _ => τ

/-! ### The names for the iterand -/

/-- A name for the set of conditions at stage `β`. -/
def stageQP (β P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ I.ForcesLe β P le p τ τ) (I.names P le) P

/-- A name for the order at stage `β`. -/
def stageQle (β P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ I.names P le, ∃ τ ∈ I.names P le,
    z = opairName ∅ σ τ ∧ I.ForcesLe β P le p σ τ) (pairN (I.names P le) (I.names P le)) P

/-- The members of the name for the set of conditions. -/
theorem pair_mem_stageQP {τ p : ZFSet.{u}} :
    ZFSet.pair τ p ∈ I.stageQP β P le ↔ τ ∈ I.names P le ∧ p ∈ P ∧ I.ForcesLe β P le p τ τ := by
  rw [stageQP, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, hτ, _, hp, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hτ, hp, h⟩
  · exact fun ⟨hτ, hp, h⟩ ↦ ⟨τ, hτ, p, hp, rfl, h⟩

/-- The members of the name for the order. -/
theorem mem_stageQle {z : ZFSet.{u}} :
    z ∈ I.stageQle β P le ↔ ∃ σ ∈ I.names P le, ∃ τ ∈ I.names P le,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ I.ForcesLe β P le p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, mem_pairN.mpr ⟨σ, hσ, τ, hτ, rfl⟩, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩

/-- The name for the set of conditions belongs to the model. -/
theorem stageQP_mem (hβ : β ∈ M.carrier) (hP : P ∈ M.carrier) (hl : le ∈ M.carrier) :
    I.stageQP β P le ∈ M.carrier :=
  pairSep_mem ((((I.definable_forcesLe_vars 0 1 2 4 3 3).spec hβ).spec hP).spec hl |>.of_iff
    fun _ _ ↦ Iff.rfl) (I.names_mem hP hl) hP

/-- The name for the order belongs to the model. -/
theorem stageQle_mem (hβ : β ∈ M.carrier) (hP : P ∈ M.carrier) (hl : le ∈ M.carrier) :
    I.stageQle β P le ∈ M.carrier := by
  have hB := I.names_mem hP hl
  refine pairSep_mem ?_ (pairN_mem hB hB) hP
  exact DefinablePred.bex_const trans hB (DefinablePred.bex_const trans hB
    (((definable3_opairName (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)).and
        ((((I.definable_forcesLe_vars 0 1 2 6 4 3).spec hβ).spec hP).spec hl)))

/-- The name for the set of conditions is definable from the stage and its poset. -/
theorem definable_stageQP :
    DefinablePred M.carrier (fun ρ ↦ ρ 3 = I.stageQP (ρ 0) (ρ 1) (ρ 2)) := by
  apply eq_value I.stageQP_mem
  have hB := I.definable_names.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)
  refine (DefinablePred.ex (hB.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 4
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (I.definable_forcesLe_vars 4 5 6 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, stageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, I.names_mem (hρ 2) (hρ 3), rfl, h⟩⟩

/-- The name for the order is definable from the stage and its poset. -/
theorem definable_stageQle :
    DefinablePred M.carrier (fun ρ ↦ ρ 3 = I.stageQle (ρ 0) (ρ 1) (ρ 2)) := by
  apply eq_value I.stageQle_mem
  have hB := I.definable_names.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)
  refine (DefinablePred.ex (hB.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 5 ((DefinablePred.pairOpairName 4 2 1 0).and
      (I.definable_forcesLe_vars 5 6 7 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [I.mem_stageQle]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, I.names_mem (hρ 2) (hρ 3), rfl, h⟩⟩

/-! ### Evaluation -/

section Eval

variable (P : ForcingPoset M.carrier) (ho : P.one = ∅)

include ho

/-- The set `stageQP` is a name. -/
theorem isName_stageQP : IsName P.P (I.stageQP β P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, I.isName_names P ho τ hτ⟩

/-- The set `stageQle` is a name. -/
theorem isName_stageQle : IsName P.P (I.stageQle β P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hσ, τ, hτ, p, hp, rfl, -⟩ := I.mem_stageQle.mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P) (I.isName_names P ho σ hσ)
    (I.isName_names P ho τ hτ)⟩

variable (hβ : β ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- Every condition of the iterand has a name in the given set. -/
theorem exists_val_eq {x : ZFSet.{u}} (hx : x ∈ (I.poset hβ P ho hG).P) :
    ∃ τ ∈ I.names P.P P.le, val G τ = x := by
  obtain ⟨σ, hσ, hn, rfl⟩ := trans (I.poset hβ P ho hG).P_mem hx
  obtain ⟨τ, hτ, h⟩ := I.exists_name hβ P ho σ hσ hn
  exact ⟨τ, hτ, h hG hx⟩

/-- The value of the name for the set of conditions. -/
theorem val_stageQP : val G (I.stageQP β P.P P.le) = (I.poset hβ P ho hG).P := by
  ext x
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨hτ, -, hf⟩ := I.pair_mem_stageQP.mp hp
    exact ((I.forcesLe_iff hβ P ho hG τ hτ τ hτ).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, hτ, rfl⟩ := I.exists_val_eq P ho hβ hG h
    obtain ⟨p, hg, hf⟩ := (I.forcesLe_iff hβ P ho hG τ hτ τ hτ).mpr (.refl h)
    exact ⟨τ, p, I.pair_mem_stageQP.mpr ⟨hτ, hG.subset hg, hf⟩, hg, rfl⟩

/-- The value of the name for the order. -/
theorem val_stageQle : val G (I.stageQle β P.P P.le) = (I.poset hβ P ho hG).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hσ, τ, hτ, q, -, h, hf⟩ := I.mem_stageQle.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (I.forcesLe_iff hβ P ho hG σ hσ τ hτ).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((I.poset hβ P ho hG).le_subset hz)
    obtain ⟨σ, hσ, rfl⟩ := I.exists_val_eq P ho hβ hG hx
    obtain ⟨τ, hτ, rfl⟩ := I.exists_val_eq P ho hβ hG hy
    obtain ⟨p, hg, hf⟩ := (I.forcesLe_iff hβ P ho hG σ hσ τ hτ).mpr hz
    exact ⟨_, p, I.mem_stageQle.mpr ⟨σ, hσ, τ, hτ, p, hG.subset hg, rfl, hf⟩, hg,
      val_opairName he⟩

/-- An iterand with the names defined here is the given poset of the extension. -/
theorem eval_eq (Q : ForcedPosetData M P) (h₁ : Q.qP = I.stageQP β P.P P.le)
    (h₂ : Q.qLe = I.stageQle β P.P P.le) (h₃ : Q.qOne = I.one) :
    Q.eval hG = I.poset hβ P ho hG :=
  ForcingPoset.ext_fields ((Q.eval_P hG).trans (h₁ ▸ I.val_stageQP P ho hβ hG))
    ((Q.eval_le hG).trans (h₂ ▸ I.val_stageQle P ho hβ hG))
    ((Q.eval_one hG).trans (h₃ ▸ (I.poset_one hβ P ho hG).symm))

end Eval

/-- The iterand at stage `β`, in the form needed in a countable support iteration. -/
def forced (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅) :
    ForcedPosetData M P where
  B := I.names P.P P.le
  qP := I.stageQP β P.P P.le
  qLe := I.stageQle β P.P P.le
  qOne := I.one
  B_mem := I.names_mem P.P_mem P.le_mem
  Q_P_mem := I.stageQP_mem hβ P.P_mem P.le_mem
  Q_le_mem := I.stageQle_mem hβ P.P_mem P.le_mem
  Q_one_mem := I.one_mem
  B_names := I.isName_names P ho
  Q_P_name := I.isName_stageQP P ho
  Q_le_name := I.isName_stageQle P ho
  Q_one_name := I.isName_names P ho _ (I.one_mem_names P ho)
  Q_one_mem_B := I.one_mem_names P ho
  evalPoset := fun hG ↦ ⟨I.poset hβ P ho hG, (I.val_stageQP P ho hβ hG).symm,
    (I.val_stageQle P ho hβ hG).symm, I.poset_one hβ P ho hG⟩
  B_full := by
    intro r hr σ hσ hσn hf
    obtain ⟨τ, hτ, h⟩ := I.exists_name hβ P ho σ hσ hσn
    refine ⟨τ, hτ, (forcesEq_iff_forall_generic M P hr (trans (I.names_mem P.P_mem P.le_mem) hτ)
      hσ (I.isName_names P ho τ hτ) hσn).mpr fun G hG hrG ↦ h hG ?_⟩
    have hm := (truth_mem hG hσ (I.stageQP_mem hβ P.P_mem P.le_mem) hσn
      (I.isName_stageQP P ho)).mpr ⟨r, hrG, hf⟩
    rwa [I.val_stageQP P ho hβ hG] at hm

variable {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hκo : ZFSet.IsOrdinal κ)

/-- **The countable support iteration** of length `κ` of the iterand. -/
def spec : CSIterSpec M κ where
  κ_mem := hκ
  κ_ord := hκo
  stageB := fun _ ↦ I.names
  stageQP := I.stageQP
  stageQle := I.stageQle
  stageQone := fun _ _ _ ↦ I.one
  stageB_mem := fun _ _ _ _ ↦ I.names_mem
  stageQP_mem := fun _ _ _ ↦ I.stageQP_mem
  stageQle_mem := fun _ _ _ ↦ I.stageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ I.one_mem
  stageB_def := I.definable_names.reindex (· + 1)
  stageQP_def := I.definable_stageQP
  stageQle_def := I.definable_stageQle
  stage_forced := fun _ hβ P ho ↦ ⟨I.forced (trans hκ hβ) P ho, rfl, rfl, rfl, rfl⟩

/-- At a stage at which an iteration agrees with that of `I`, the iterand is the given poset. -/
theorem eval_of_sameStage {S : CSIterSpec M κ} (h : SameStage S (I.spec hκ hκo) β) (hβ : β ∈ κ)
    {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M S hβ).eval hK = I.poset (trans hκ hβ) _ rfl hK :=
  I.eval_eq _ rfl _ hK _ ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _))

/-- At each stage of the iteration the iterand is the given poset. -/
theorem stage_eval_eq (hβ : β ∈ κ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (I.spec hκ hκo) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (I.spec hκ hκo) hβ).eval hK = I.poset (trans hκ hβ) _ rfl hK :=
  I.eval_of_sameStage hκ hκo (.refl _ _) hβ hK

/-- A property of the poset in all extensions is supplied by the iterand. -/
theorem supplies_spec {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ {β} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
      {G : Set ZFSet.{u}} (hG : IsGeneric P G), Φ (M.extend P hG) (I.poset hβ P ho hG)) :
    ProperIteration.Supplies (I.spec hκ hκo) Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  rw [I.eval_eq P ho (trans hκ hβ) hK Q h₁ h₂ h₃]
  exact h _ P ho hK

end Iterand

end TopologyByExample.Forcing
