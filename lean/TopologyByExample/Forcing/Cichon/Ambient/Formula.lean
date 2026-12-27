/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.UniformForces
public import TopologyByExample.Forcing.FormulaMeta.Expresses

/-!
# A single formula for forcing over any transitive model

Strengthen the definability argument of `Forcing.Miller.Uniform`
to give the same formula for every transitive model. The variables
include the carrier and order of the forcing poset. This lets us
compare forcing before and after an elementary collapse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

namespace Expresses

/-- An internal closed set of names witnesses the predicate of being a name. -/
theorem isName (P t : ℕ) :
    Expresses.{u} (fun _ ρ => IsName (ρ P) (ρ t)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ (t + 1) ∈ ρ 0 ∧ IsNameSet (ρ (P + 1)) (ρ 0)) :=
    (PureDelta0.mem (t + 1) 0).and (.ball 0 (.ball 0
      (.bex 2 (.bex (P + 4) (.isPair 1 0 2)))))
  refine (of_pure h.toPureFormula.ex).of_iff fun N _ ρ hρ _ => ?_
  exact ⟨fun ⟨_, _, hx, hs⟩ => hs.isName hx, IsName.exists_nameSet_mem (hρ P) (hρ t)⟩

/-- Assign a given formula the five arguments of an atomic forcing assertion. -/
private theorem atomic (φ : ZFFormula) (P le p a b : ℕ) :
    Expresses.{u} (fun N ρ => Realize N φ
      (fun | 0 => ρ P | 1 => ρ le | 2 => ρ p | 3 => ρ a | _ => ρ b)) := by
  let f : ℕ → ℕ := fun | 0 => P | 1 => le | 2 => p | 3 => a | _ => b
  refine ⟨φ.reindex f, fun N _ ρ _ _ => ?_⟩
  rw [realize_reindex]
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ | _ | _ <;> rfl

/-- For each fixed formula, a first-order definition of forcing uniform in
the model, poset, condition and assignment. -/
theorem uniformForces (φ : ZFFormula) (P le p : ℕ) (σ : ℕ → ℕ) :
    Expresses.{u} (fun N ρ => UniformForces N (ρ P) (ρ le) φ (ρ p) (ρ ∘ σ)) := by
  induction φ generalizing P le p σ with
  | mem i j =>
    exact atomic (Classical.choose exists_formula_forcesMem_model.{u}) P le p (σ i) (σ j)
  | eq i j =>
    exact atomic (Classical.choose exists_formula_forcesEq_model.{u}) P le p (σ i) (σ j)
  | and φ ψ hφ hψ => exact (hφ P le p σ).and (hψ P le p σ)
  | not φ ih =>
    exact (of_delta (PureDelta0.mem p P)).and (ball (H := fun _ => True) P
      ((of_delta (PureDelta0.pair_mem 0 (p + 1) (le + 1))).imp
        (ih (P + 1) (le + 1) 0 (fun i => σ i + 1)).not))
  | ex φ ih =>
    have h : Expresses.{u} (fun N ρ => UniformForces N (ρ (P + 3)) (ρ (le + 3)) φ (ρ 1)
        (envCons (ρ 0) (fun i => ρ (σ i + 3)))) := by
      refine (ih (P + 3) (le + 3) 1 (fun | 0 => 0 | i + 1 => σ i + 3)).of_iff
        fun _ _ _ _ _ => ?_
      apply Iff.of_eq
      apply congrArg
      funext i
      cases i <;> rfl
    exact (of_delta (PureDelta0.mem p P)).and (ball (H := fun _ => True) P
      ((of_delta (PureDelta0.pair_mem 0 (p + 1) (le + 1))).imp
        (bex (P + 1) ((of_delta (PureDelta0.pair_mem 0 1 (le + 2))).and
          (ex ((isName (P + 3) 0).and h))))))

end Expresses

end TopologyByExample.Forcing.Reflection
