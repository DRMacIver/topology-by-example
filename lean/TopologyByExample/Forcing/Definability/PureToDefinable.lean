/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Predicates defined by formulas without parameters

A predicate which is given by one formula without parameters in all transitive classes is definable
in every transitive model. This also gives bounded quantifiers over domains and ranges and
the two quantifiers which decompose a pair. The uniform forcing predicates are defined in
`Iteration/UniformForces`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
Codex (OpenAI's AI model) moved the forcing predicates to the iteration library under
the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Every `PureFormula` predicate yields a parameter-free `DefinablePred M`. -/
theorem PureFormula.toDefinablePred {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    DefinablePred M (P M) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨φ.reindex (fun n => 2 * n), fun _ => ∅, fun _ => TransitiveModel.empty_mem M,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (fun _ => ∅) ∘ (fun n => 2 * n) = ρ :=
    funext fun n => interleave_even ρ (fun _ => ∅) n
  rw [hcomp]
  exact (hφ M (TransitiveModel.trans (M := M)) ρ hρ).symm

/-- `DefinablePred` combinator: bounded existential over `ran (ρ k)`. -/
theorem DefinablePred.bex_ran_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ x ∈ ran (ρ k), P (envCons x ρ)) :=
  have hTrans := TransitiveModel.trans (M := M)
  (DefinablePred.ex ((PureDelta0.mem_ran 0 (k + 1)).toDefinablePred.and hP)).of_iff
    fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨x, _, hx, hPx⟩ => ⟨x, hx, hPx⟩,
        fun ⟨x, hx, hPx⟩ => ⟨x, hTrans (ran_mem (hρ k)) hx, hx, hPx⟩⟩

/-- `DefinablePred` combinator: bounded universal over `ran (ρ k)`. -/
theorem DefinablePred.ball_ran_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ ran (ρ k), P (envCons x ρ)) :=
  (DefinablePred.bex_ran_ k hP.not).not.of_iff fun _ _ => by simp only [mem_ran, not_exists,
      not_and, not_not, forall_exists_index]

/-- `DefinablePred` combinator: bounded universal over `dom (ρ k)`. -/
theorem DefinablePred.ball_dom_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ dom (ρ k), P (envCons x ρ)) :=
  have hTrans := TransitiveModel.trans (M := M)
  (DefinablePred.all ((PureDelta0.mem_dom 0 (k + 1)).toDefinablePred.imp hP)).of_iff
    fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun h x hx => h x (hTrans (dom_mem (hρ k)) hx) hx, fun h x _ hx => h x hx⟩

/-- `DefinablePred` combinator: existential pair decomposition of `ρ k`. -/
theorem DefinablePred.bex_pair_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ a b, ρ k = ZFSet.pair a b ∧ P (envCons b (envCons a ρ))) :=
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  (DefinablePred.ex (DefinablePred.ex
    ((Delta0Pred.isPair hTrans hNe 1 0 (k + 2)).toDefinable.and hP))).of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨a, _, b, _, hEq, h⟩ => ⟨a, b, hEq, h⟩,
     fun ⟨a, b, hEq, h⟩ => ⟨a, hTrans (hTrans (hEq ▸ hρ k) (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl),
       b, hTrans (hTrans (hEq ▸ hρ k) (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl)), hEq, h⟩⟩

/-- `DefinablePred` combinator: universal pair decomposition of `ρ k`. -/
theorem DefinablePred.ball_pair_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ a b, ρ k = ZFSet.pair a b → P (envCons b (envCons a ρ))) :=
  (DefinablePred.bex_pair_ k hP.not).not.of_iff fun _ _ => by simp only [not_exists, not_and,
      not_not]

end TopologyByExample.Forcing
