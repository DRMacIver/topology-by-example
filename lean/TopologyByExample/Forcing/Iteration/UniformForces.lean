/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Extension.Axioms
public import TopologyByExample.Forcing.Forces.Formula

/-!
# Uniform definability of forcing for first-order formulas

The first three variables of the forcing formula give the carrier, ordering and condition.
Reindexing the remaining variables gives a formula for any assignment of names. The same
formula serves both definability over one ground and uniformity across grounds.

The atomic predicates used by countable-support iterations are the specialisations to
equality and membership. We also give definability rules for names, values and ordered pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The atomic forcing formulas were written by Gemini (Google's AI model) under his direction.
The uniform forcing argument was revised by Codex (OpenAI's AI model) working under the
direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Weak forcing with the carrier and order regarded as set parameters.
On an actual forcing poset and internal arguments this agrees with `Forces`. -/
def UniformForces (M : Set ZFSet.{u}) (P le : ZFSet.{u}) (φ : ZFFormula)
    (p : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Realize M φ.forcesF (envCons P (envCons le (envCons p ρ)))

theorem uniformForces_iff_forces (P : ForcingPoset M) (φ : ZFFormula)
    {p : ZFSet.{u}} (hp : p ∈ M) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    UniformForces M P.P P.le φ p ρ ↔ Forces P φ p ρ :=
  -- Keep the named argument used by callers of the inductive presentation.
  let _ := hp
  realize_forcesF P φ hρ

/-- Assign the three forcing parameters and the names to arbitrary free variables. -/
theorem PureFormula.uniformForces (φ : ZFFormula) (P le p : ℕ) (σ : ℕ → ℕ) :
    PureFormula.{u} fun M ρ ↦ UniformForces M (ρ P) (ρ le) φ (ρ p) (ρ ∘ σ) := by
  let f : ℕ → ℕ := fun | 0 => P | 1 => le | 2 => p | n + 3 => σ n
  refine ⟨φ.forcesF.reindex f, fun T _ ρ _ ↦ ?_⟩
  rw [realize_reindex]
  refine Iff.of_eq (congrArg (Realize T φ.forcesF) ?_)
  funext n
  rcases n with _ | _ | _ | n <;> rfl

/-- Parameter-free `ZFFormula` expressing `ForcesEq poset p a b` over any `[TransitiveModel M]`
uniformly in `poset.P, poset.le` (indices: `0=P, 1=le, 2=p, 3=a, 4=b`). -/
theorem exists_formula_forcesEq_model :
    ∃ φ : ZFFormula, ∀ {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
      {p a b : ZFSet.{u}}, p ∈ M → a ∈ M → b ∈ M → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = a → ρ 4 = b → (∀ i, ρ i ∈ M) →
      (Realize M φ ρ ↔ ForcesEq poset p a b) := by
  refine ⟨forcesEqF 0 1 2 3 4, fun {M} _ poset {p a b} _ _ _ ρ hP hL hp ha hb hρ ↦ ?_⟩
  rw [← hp, ← ha, ← hb]
  exact realize_forcesEqF poset hP hL (hρ 3) (hρ 4)

/-- Parameter-free `ZFFormula` expressing `ForcesMem poset p σ τ` over any `[TransitiveModel M]`
uniformly in `poset.P, poset.le` (indices: `0=P, 1=le, 2=p, 3=σ, 4=τ`). -/
theorem exists_formula_forcesMem_model :
    ∃ φ : ZFFormula, ∀ {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
      {p σ τ : ZFSet.{u}}, p ∈ M → σ ∈ M → τ ∈ M → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = σ → ρ 4 = τ → (∀ i, ρ i ∈ M) →
      (Realize M φ ρ ↔ ForcesMem poset p σ τ) := by
  refine ⟨forcesMemF 0 1 2 3 4, fun {M} _ poset {p σ τ} _ _ _ ρ hP hL hp hσ hτ hρ ↦ ?_⟩
  rw [← hp, ← hσ, ← hτ]
  exact realize_forcesMemF poset hP hL (hρ 3) (hρ 4)

/-- Equality as a two-name instance of the uniform forcing formula. -/
def UniformForcesEq (M : Set ZFSet.{u}) (P le p a b : ZFSet.{u}) : Prop :=
  UniformForces M P le (.eq 0 1) p (fun | 0 => a | _ => b)

/-- Membership as a two-name instance of the uniform forcing formula. -/
def UniformForcesMem (M : Set ZFSet.{u}) (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (.mem 0 1) p (fun | 0 => σ | _ => τ)

theorem uniformForcesEq_iff_forcesEq (poset : ForcingPoset M) {p a b : ZFSet.{u}}
    (hp : p ∈ M) (ha : a ∈ M) (hb : b ∈ M) :
    UniformForcesEq M poset.P poset.le p a b ↔ ForcesEq poset p a b :=
  uniformForces_iff_forces poset (.eq 0 1) hp (ρ := fun | 0 => a | _ => b)
    (fun | 0 => ha | _ + 1 => hb)

theorem uniformForcesMem_iff_forcesMem (poset : ForcingPoset M) {p σ τ : ZFSet.{u}}
    (hp : p ∈ M) (hσ : σ ∈ M) (hτ : τ ∈ M) :
    UniformForcesMem M poset.P poset.le p σ τ ↔ ForcesMem poset p σ τ :=
  uniformForces_iff_forces poset (.mem 0 1) hp (ρ := fun | 0 => σ | _ => τ)
    (fun | 0 => hσ | _ + 1 => hτ)

/-- Supply two names after the carrier, ordering and condition. -/
theorem PureFormula.uniformForces_pair (φ : ZFFormula) :
    PureFormula.{u} fun V ρ ↦
      UniformForces V (ρ 0) (ρ 1) φ (ρ 2) (fun | 0 => ρ 3 | _ => ρ 4) := by
  refine (PureFormula.uniformForces φ 0 1 2 (fun | 0 => 3 | _ => 4)).of_iff fun V _ ρ _ ↦
    Iff.of_eq (congrArg (UniformForces V (ρ 0) (ρ 1) φ (ρ 2)) ?_)
  funext n
  cases n <;> rfl

theorem definable5_uniformForcesEq :
    DefinablePred M (fun ρ ↦ UniformForcesEq M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  (PureFormula.uniformForces_pair (.eq 0 1)).toDefinablePred

theorem definable5_uniformForcesMem :
    DefinablePred M (fun ρ ↦ UniformForcesMem M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  (PureFormula.uniformForces_pair (.mem 0 1)).toDefinablePred

/-- Definability of being a name when the poset is also a variable. -/
theorem DefinablePred.isName (P τ : ℕ) : DefinablePred M (fun ρ ↦ IsName (ρ P) (ρ τ)) := by
  have h : PureFormula.{u} (fun T ρ ↦ Realize T (.isNameF P τ) ρ) :=
    ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  exact h.toDefinablePred.of_iff fun _ hρ ↦ realize_isNameF (hρ P) (hρ τ)

/-- Definability of forcing with a variable poset, condition and environment. -/
theorem DefinablePred.uniformForces (φ : ZFFormula) (P le p : ℕ) (σ : ℕ → ℕ) :
    DefinablePred M (fun ρ ↦ UniformForces M (ρ P) (ρ le) φ (ρ p) (ρ ∘ σ)) :=
  (PureFormula.uniformForces φ P le p σ).toDefinablePred

/-- A uniformly definable membership predicate defines its set-valued function. -/
theorem DefinablePred.eq_value_of_mem {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hm : ∀ {a b}, a ∈ M → b ∈ M → F a b ∈ M)
    (hd : DefinablePred M (fun ρ ↦ ρ 0 ∈ F (ρ 1) (ρ 2))) :
    DefinablePred M (fun ρ ↦ ρ 2 = F (ρ 0) (ρ 1)) := by
  refine (all ((mem nonempty 0 3).iff hd)).of_iff fun ρ hρ ↦ ?_
  change (∀ x ∈ M, x ∈ ρ 2 ↔ x ∈ F (ρ 0) (ρ 1)) ↔ _
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 2) hx)).mp hx,
      fun hx ↦ (h x (trans (hm (hρ 0) (hρ 1)) hx)).mpr hx⟩
  · intro he x _
    rw [he]

/-- Definability of a pair whose first member is the name of an ordered pair. -/
theorem DefinablePred.pairOpairName (z σ τ p : ℕ) :
    DefinablePred M (fun ρ ↦ ρ z = ZFSet.pair (opairName ∅ (ρ σ) (ρ τ)) (ρ p)) := by
  have he := empty_mem M
  have hop := (definable3_opairName he).reindex (fun | 0 => σ + 1 | 1 => τ + 1 | _ => 0)
  refine (DefinablePred.ex (hop.and
    (PureDelta0.isPair 0 (p + 1) (z + 1)).toDefinablePred)).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, opairName_mem he (hρ σ) (hρ τ), rfl, h⟩⟩

end TopologyByExample.Forcing
