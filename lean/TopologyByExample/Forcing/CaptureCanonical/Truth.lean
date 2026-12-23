/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureFormula.Operations
public import TopologyByExample.Forcing.CaptureIteration.Mix

/-!
# Uniform definitions of the forcing relation in successive universes

When the forcing order is itself constructed in a generic extension,
both the parameters and the universe of the forcing relation vary.
A single formula works throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCanonical

open TransitiveModel TreePoset CaptureFormula CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {R : Requirement.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- A name has a set of subnames closed under passing to entries. -/
theorem name : Uniform.{u} fun _ _ ρ ↦ IsName (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ A ∈ V, ρ 1 ∈ A ∧ IsNameSet (ρ 0) A := by
    unfold IsNameSet
    uform
  exact h.of_iff fun _ _ _ hρ ↦ ⟨fun ⟨_, _, hx, ha⟩ ↦ ha.isName hx,
    IsName.exists_nameSet_mem (hρ 0) (hρ 1)⟩

/-- The atomic forcing relation for equality has no parameters. -/
theorem equal : Uniform.{u} fun V _ ρ ↦
    UniformForcesEq V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  let φ := Classical.choose exists_formula_forcesEq_model.{u}
  have h : Uniform.{u} fun V _ ρ ↦ Realize V φ ρ := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  refine (h.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4)).of_iff
    fun _ _ _ _ ↦ Iff.of_eq (congrArg (Realize _ φ) ?_)
  funext i
  rcases i with _ | _ | _ | _ | _ <;> rfl

/-- The atomic forcing relation for membership has no parameters. -/
theorem belongs : Uniform.{u} fun V _ ρ ↦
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
  | eq i j => exact equal.reindex (fun | 0 => A | 1 => L | 2 => p | 3 => σ i | _ => σ j)
  | mem i j => exact belongs.reindex (fun | 0 => A | 1 => L | 2 => p | 3 => σ i | _ => σ j)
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
        ((Uniform.bounded (PureDelta0.pair_mem 0 1 (L+2))).and (ex ?_)))))
    refine ((name.reindex (fun | 0 => A+3 | _ => 0))).and ?_
    refine (h (A+3) (L+3) 1 (fun | 0 => 0 | i+1 => σ i + 3)).of_iff
      fun _ _ _ _ ↦ Iff.of_eq (congrArg _ ?_)
    funext i
    cases i <;> rfl

/-- The four-name forcing test as a predicate in the surrounding universe. -/
theorem forced (R : Requirement.{u}) (A L p a b c d : ℕ) :
    Uniform.{u} fun V _ ρ ↦ R.Forced V (ρ A) (ρ L) (ρ p) (ρ a) (ρ b) (ρ c) (ρ d) := by
  refine (forcing R.uniform.choose A L p (fun | 0 => a | 1 => b | 2 => c | _ => d)).of_iff
    fun _ _ _ _ ↦ Iff.of_eq (congrArg _ ?_)
  funext i
  rcases i with _ | _ | _ | _ <;> rfl

end TopologyByExample.Forcing.CaptureCanonical

