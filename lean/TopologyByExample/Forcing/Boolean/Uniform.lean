/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Definable
public import TopologyByExample.Forcing.Capture.Frame.Formula.Terms
public import TopologyByExample.Forcing.Iteration.UniformForces

/-!
# Writing forcing assertions inside another forcing language

The ground universe, the order, the condition and all the names may
vary. A single formula defines forcing with these arguments, so an
iterand can itself be specified by a forcing assertion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset.Uniform

open TransitiveModel

open CaptureFormula

/-- A name has a set of subnames closed under passing to entries. -/
theorem isName : Uniform.{u} fun _ _ ρ ↦ IsName (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ A ∈ V, ρ 1 ∈ A ∧ IsNameSet (ρ 0) A := by
    unfold IsNameSet
    uform
  exact h.of_iff fun _ _ _ hρ ↦ ⟨fun ⟨_, _, hx, ha⟩ ↦ ha.isName hx,
    IsName.exists_nameSet_mem (hρ 0) (hρ 1)⟩

/-- The atomic forcing relation for equality has no parameters. -/
theorem forcesEq : Uniform.{u} fun V _ ρ ↦
    UniformForcesEq V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  let φ := Classical.choose exists_formula_forcesEq_model.{u}
  have h : Uniform.{u} fun V _ ρ ↦ Realize V φ ρ := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  refine (h.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4)).of_iff
    fun _ _ _ _ ↦ Iff.of_eq (congrArg (Realize _ φ) ?_)
  funext i
  rcases i with _ | _ | _ | _ | _ <;> rfl

/-- The atomic forcing relation for membership has no parameters. -/
theorem forcesMem : Uniform.{u} fun V _ ρ ↦
    UniformForcesMem V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  let φ := Classical.choose exists_formula_forcesMem_model.{u}
  have h : Uniform.{u} fun V _ ρ ↦ Realize V φ ρ := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  refine (h.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4)).of_iff
    fun _ _ _ _ ↦ Iff.of_eq (congrArg (Realize _ φ) ?_)
  funext i
  rcases i with _ | _ | _ | _ | _ <;> rfl

/-- Uniformity of forcing with the carrier and order as variables. -/
theorem forcing (φ : ZFFormula) (A L p : ℕ) (σ : ℕ → ℕ) :
    Uniform.{u} fun V _ ρ ↦ UniformForces V (ρ A) (ρ L) φ (ρ p) (ρ ∘ σ) := by
  induction φ generalizing A L p σ with
  | eq i j => exact forcesEq.reindex (fun | 0 => A | 1 => L | 2 => p | 3 => σ i | _ => σ j)
  | mem i j => exact forcesMem.reindex (fun | 0 => A | 1 => L | 2 => p | 3 => σ i | _ => σ j)
  | and _ _ h g => exact (h A L p σ).and (g A L p σ)
  | not φ h =>
    simp only [UniformForces]
    refine (Uniform.bounded (PureDelta0.mem p A)).and (ball (.var A) (imp
      (.bounded (PureDelta0.pair_mem 0 (p+1) (L+1))) ?_))
    exact (h (A+1) (L+1) 0 (fun i ↦ σ i + 1)).not
  | ex φ h =>
    simp only [UniformForces]
    refine (Uniform.bounded (PureDelta0.mem p A)).and (ball (.var A) (imp
      (.bounded (PureDelta0.pair_mem 0 (p+1) (L+1))) (bex (.var (A+1))
        ((Uniform.bounded (PureDelta0.pair_mem 0 1 (L+2))).and (CaptureFormula.ex ?_)))))
    refine ((isName.reindex (fun | 0 => A+3 | _ => 0))).and ?_
    refine (h (A+3) (L+3) 1 (fun | 0 => 0 | i+1 => σ i + 3)).of_iff
      fun _ _ _ _ ↦ Iff.of_eq (congrArg _ ?_)
    funext i
    cases i <;> rfl

variable {A L p : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
  {e : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}}
  {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}

/-- Express a forcing assertion on terms, with arbitrary names as parameters. -/
theorem forced_terms (h : Uniform R) (ha : Term A) (hl : Term L) (hp : Term p) (he : Terms e) :
    Uniform fun V _ ρ ↦ h.Forced V (A V ρ) (L V ρ) (p V ρ) (e V ρ) := by
  have hh := (forcing h.choose 0 1 2 (· + 3)).substitute
    (.cons ha (.cons hl (.cons hp he)))
  exact hh.of_iff fun _ _ _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.TreePoset.Uniform
