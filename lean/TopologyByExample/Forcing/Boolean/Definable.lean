/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Substitution
public import TopologyByExample.Forcing.Boolean.Language
public import TopologyByExample.Forcing.Iteration.UniformForces

/-!
# A definable forcing relation with arbitrary parameters

When a forcing order varies inside the ground model, even its carrier
and order relation may be definable expressions. The same assertion
can be used as a Boolean value for a fixed order, as a predicate on
generics, and as a relation inside a ground-model recursion. All
three interpretations use the formula witnessing `TreePoset.Uniform`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A L p : (ℕ → ZFSet.{u}) → ZFSet.{u}} {e : (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}}

theorem DefinablePred.uniformForces_terms (φ : ZFFormula)
    (ha : DefTerm V A) (hl : DefTerm V L) (hp : DefTerm V p) (he : DefTerms V e) :
    DefinablePred V fun ρ ↦ UniformForces V (A ρ) (L ρ) φ (p ρ) (e ρ) :=
  (uniformForces φ 0 1 2 (· + 3)).substitute (.cons ha (.cons hl (.cons hp he)))

namespace TreePoset.Uniform

variable {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
  (hR : Uniform R)

/-- The assertion forced by a condition, with order and names specified
by their set codes. This predicate is defined even on arbitrary codes. -/
def Forced (V : Set ZFSet.{u}) (A L p : ZFSet.{u}) (e : ℕ → ZFSet.{u}) : Prop :=
  UniformForces V A L hR.choose p e

theorem forced_def (ha : DefTerm V A) (hl : DefTerm V L) (hp : DefTerm V p)
    (he : DefTerms V e) :
    DefinablePred V fun ρ ↦ hR.Forced V (A ρ) (L ρ) (p ρ) (e ρ) :=
  .uniformForces_terms hR.choose ha hl hp he

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {q : ZFSet.{u}}
  {σ : ℕ → ZFSet.{u}} (hm : ∀ i, σ i ∈ M.carrier) (hn : ∀ i, IsName P.P (σ i))

theorem forced_iff_le (τ : ℕ → P.Name) (hq : q ∈ P.P) :
    hR.Forced M.carrier P.P P.le q (fun i ↦ (τ i).code) ↔
      P.atCondition hq ≤ P.boolean τ R hR := by
  rw [P.atCondition_le_boolean, Forced, uniformForces_iff_forces P _
    (TransitiveModel.trans P.P_mem hq) (fun i ↦ (τ i).mem),
    forces_iff_forall_generic M P _ hq (fun i ↦ (τ i).mem) (fun i ↦ (τ i).isName)]
  exact forall₂_congr fun _ hg ↦ forall_congr' fun _ ↦
    hR.choose_spec (M.extend P hg).carrier _ (fun i ↦ (τ i).eval_mem hg)

include hm hn

theorem forced_iff (hq : q ∈ P.P) :
    hR.Forced M.carrier P.P P.le q σ ↔
      ∀ G, ∀ hg : IsGeneric P G, q ∈ G → R (M.extend _ hg).carrier (val G ∘ σ) := by
  let τ (i : ℕ) : P.Name := ⟨σ i, hm i, hn i⟩
  exact (hR.forced_iff_le τ hq).trans (P.atCondition_le_boolean τ hq R hR)

theorem forced_top_iff :
    hR.Forced M.carrier P.P P.le P.one σ ↔
      ∀ G, ∀ hg : IsGeneric P G, R (M.extend _ hg).carrier (val G ∘ σ) :=
  (hR.forced_iff hm hn P.one_mem_P).trans
    (forall₂_congr fun _ hg ↦ imp_iff_right hg.one_mem)

theorem truth {G} (hg : IsGeneric P G) :
    R (M.extend _ hg).carrier (val G ∘ σ) ↔ ∃ q ∈ G, hR.Forced M.carrier P.P P.le q σ := by
  have he := hR.choose_spec (M.extend _ hg).carrier (val G ∘ σ) fun i ↦
    ⟨σ i, hm i, hn i, rfl⟩
  refine he.symm.trans ((truth_lemma hg hR.choose hm hn).trans ?_)
  exact exists_congr fun _ ↦ and_congr_right fun hq ↦
    (uniformForces_iff_forces P _ (trans P.P_mem (hg.subset hq)) hm).symm

end TreePoset.Uniform

end TopologyByExample.Forcing
