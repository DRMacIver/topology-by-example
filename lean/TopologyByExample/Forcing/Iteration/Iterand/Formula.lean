/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.Iteration.Iterand.Basic
import TopologyByExample.Forcing.Definability.Tail

/-!
# Orders of iterands given by one formula

Let the order of the iterand be given by one formula in all extensions of a model `M`. The formula
may use parameters from `M`, the set which a bookkeeping function gives for the stage, and the
generic filter of the preceding iteration. Then the relation which says that a condition forces
`σ ≤ τ` is definable in `M`, and it satisfies the truth lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Iterand

open TransitiveModel PartitionForcing

/-- The assignment for the formula of an iterand: the two conditions are the variables `0` and `1`,
the set given by the bookkeeping is the variable `9` and the generic filter is the variable `10`.
The other variables are the parameters `a i`. -/
def assign (a : ℕ → ZFSet.{u}) (c g σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | 9 => c
  | 10 => g
  | i => a i

/-- A function is applied to all values of the assignment. -/
theorem comp_assign (f : ZFSet.{u} → ZFSet.{u}) (a : ℕ → ZFSet.{u}) (c g σ τ : ZFSet.{u}) :
    f ∘ assign a c g σ τ = assign (f ∘ a) (f c) (f g) (f σ) (f τ) := by
  funext i
  rw [Function.comp_apply, assign.eq_def, assign.eq_def]
  split <;> rfl

/-- A formula, uniform in all transitive models, with parameters in `M`. -/
structure OrderFormula (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The formula for the order. -/
  form : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop
  /-- The parameters. -/
  par : ℕ → ZFSet.{u}
  uniform : TreePoset.Uniform form
  par_mem : ∀ i, par i ∈ M

namespace OrderFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (F : OrderFormula M)

/-- The names used in the formula. -/
def env (P c σ τ : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  assign (fun i ↦ check ∅ (F.par i)) (check ∅ c) (gDot P ∅) σ τ

/-- The condition `p` forces that `σ` is below `τ` in the iterand at stage `β`, where `b` is the
bookkeeping function. -/
def ForcesLe (b β P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (Classical.choose F.uniform) p (F.env P (entry b β) σ τ)

/-- The forcing relation for the order of the iterand is definable. -/
theorem definable_forcesLe {b : ZFSet.{u}} (hb : b ∈ M) : DefinablePred M fun ρ ↦
    F.ForcesLe b (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  have he := empty_mem M
  let f : ℕ → ℕ := fun | 0 => 7 | 1 => 8 | 9 => 1 | 10 => 0 | i => i + 9
  have h := (DefinablePred.uniformForces (M := M) (Classical.choose F.uniform) 4 5 6 f)
  replace h := DefinablePred.spec_tail h 9 (ν := fun i ↦ check ∅ (F.par i)) fun i ↦
    check_mem he (F.par_mem i)
  refine (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    ((definable_gDot.reindex (fun | 0 => 0 | _ => 4)).and
      (((definable2_check he).reindex (fun | 0 => 2 | _ => 1)).and
        (((definable_entry hb).reindex (fun | 0 => 2 | _ => 3)).and h)))))).of_iff fun ρ hρ ↦ ?_
  have key (g d c : ZFSet.{u}) (hg : g = gDot (ρ 1) ∅) (hd : d = check ∅ c) :
      (fun i ↦ if i < 9 then envCons g (envCons d (envCons c ρ)) i else
        check ∅ (F.par (i - 9))) ∘ f = F.env (ρ 1) c (ρ 4) (ρ 5) := by
    subst hg hd
    funext i
    simp only [f, env, assign, Function.comp_apply]
    split <;> rfl
  constructor
  · rintro ⟨c, -, d, -, g, -, hg, hd, hc, h⟩
    have hc' : c = entry b (ρ 0) := hc
    subst hc'
    unfold ForcesLe
    rw [← key g d (entry b (ρ 0)) hg hd]
    exact h
  · intro h
    unfold ForcesLe at h
    rw [← key _ _ _ rfl rfl] at h
    exact ⟨_, entry_mem hb (hρ 0), _, check_mem he (entry_mem hb (hρ 0)), _, gDot_mem_of_mem (hρ 1),
      rfl, rfl, rfl, h⟩

end

variable {M : CTM.{u}} (F : OrderFormula M.carrier)

section Truth

variable {b β : ZFSet.{u}} (hb : b ∈ M.carrier) (hβ : β ∈ M.carrier)
  (P : ForcingPoset M.carrier) (ho : P.one = ∅) {r σ τ : ZFSet.{u}} (hσ : σ ∈ M.carrier)
  (hσn : IsName P.P σ) (hτ : τ ∈ M.carrier) (hτn : IsName P.P τ)

include hb hβ hσ hτ in
/-- The names used in the formula belong to the model. -/
theorem env_mem (i : ℕ) : F.env P.P (entry b β) σ τ i ∈ M.carrier := by
  have he := empty_mem M.carrier
  unfold env assign
  split
  exacts [hσ, hτ, check_mem he (entry_mem hb hβ), gDot_mem_of_mem P.P_mem,
    check_mem he (F.par_mem _)]

include ho hσn hτn in
/-- The names used in the formula are names for the preceding forcing. -/
theorem isName_env (i : ℕ) : IsName P.P (F.env P.P (entry b β) σ τ i) := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  unfold env assign
  split
  exacts [hσn, hτn, isName_check h0P _, isName_gDot h0P, isName_check h0P _]

include hb hβ ho hσ hσn hτ hτn

/-- The formula in the extension, for the values of the names. -/
theorem realize_env {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    Realize (M.extend P hG).carrier (Classical.choose F.uniform)
      (val G ∘ F.env P.P (entry b β) σ τ) ↔ F.form (M.extend P hG).carrier
        (assign F.par (entry b β) (genericSet P G) (val G σ) (val G τ)) := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have hg := val_gDot (poset := P) hG.toIsFilter
  rw [ho] at hg
  have hval : val G ∘ F.env P.P (entry b β) σ τ =
      assign F.par (entry b β) (genericSet P G) (val G σ) (val G τ) := by
    rw [env, comp_assign, hg, val_check h0]
    exact congrArg (assign · _ _ _ _) (funext fun i ↦ val_check h0 _)
  rw [← hval]
  exact Classical.choose_spec F.uniform (M.extend P hG).carrier _ fun i ↦
    ⟨_, F.env_mem hb hβ P hσ hτ i, F.isName_env P ho hσn hτn i, rfl⟩

/-- A condition `r` forces that `σ` is below `τ` in the iterand if and only if the formula holds for
the values of `σ` and `τ` in all extensions by generic filters which contain `r`. -/
theorem forcesLe_iff_forall (hr : r ∈ P.P) :
    F.ForcesLe b β P.P P.le r σ τ ↔ ∀ G (hG : IsGeneric P G), r ∈ G →
      F.form (M.extend P hG).carrier
        (assign F.par (entry b β) (genericSet P G) (val G σ) (val G τ)) := by
  have hρ := F.env_mem hb hβ P hσ hτ
  exact (uniformForces_iff_forces P _ (trans P.P_mem hr) hρ).trans
    ((forces_iff_forall_generic M P _ hr hρ (F.isName_env P ho hσn hτn)).trans
      (forall₃_congr fun G hG _ ↦ F.realize_env hb hβ P ho hσ hσn hτ hτn hG))

end Truth

/-- The truth lemma for the order of the iterand at stage `β`. -/
theorem forcesLe_iff {b β : ZFSet.{u}} (hb : b ∈ M.carrier) (hβ : β ∈ M.carrier)
    (P : ForcingPoset M.carrier) (ho : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {σ τ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) (hτ : τ ∈ M.carrier)
    (hτn : IsName P.P τ) :
    (∃ p ∈ G, F.ForcesLe b β P.P P.le p σ τ) ↔ F.form (M.extend P hG).carrier
      (assign F.par (entry b β) (genericSet P G) (val G σ) (val G τ)) := by
  have hρ := F.env_mem hb hβ P hσ hτ
  exact (exists_congr fun p ↦ and_congr_right fun hp ↦ uniformForces_iff_forces P _
    (trans P.P_mem (hG.subset hp)) hρ).trans ((truth_lemma hG _ hρ
      (F.isName_env P ho hσn hτn)).symm.trans (F.realize_env hb hβ P ho hσ hσn hτ hτn hG))

end OrderFormula

end TopologyByExample.Forcing.Iterand
