/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Tree forcings with fusion orders

A tree forcing is given in every transitive model by the same definition. It comes with a sequence
of fusion orders, whose descending sequences have lower bounds. A condition can be refined, keeping
its `n`-th level, so that only a bounded number of colours of a coloured antichain remain. The
comparison at a level is given by a bounded formula, so it means the same in all models.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Environment for the bounded formula testing preservation of a fusion level.
The first two variables stand for the two trees. -/
def treeParams (n R T : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => R
  | 1 => T
  | 2 => ZFSet.omega
  | 3 => finSeqs ZFSet.omega
  | _ => n

/-- A definable tree forcing with fusion orders. -/
class TreeFusion where
  /-- The forcing in a model. -/
  poset (N : Set ZFSet.{u}) [TransitiveModel N] : ForcingPoset N
  /-- The n-th fusion comparison. -/
  leAt (N : Set ZFSet.{u}) [TransitiveModel N] (n R T : ZFSet.{u}) : Prop
  /-- Every fusion refinement is a refinement. -/
  le {N : Set ZFSet.{u}} [TransitiveModel N] {n R T : ZFSet.{u}} :
    leAt N n R T → (poset N).Le R T
  /-- Absolute test for a fusion comparison on two conditions. -/
  test : (ℕ → ZFSet.{u}) → Prop
  /-- The test uses only bounded quantifiers. -/
  pure : PureDelta0 test
  /-- Interpretation of the bounded test. -/
  test_iff {N : Set ZFSet.{u}} [TransitiveModel N] {n R T : ZFSet.{u}}
    (hr : R ∈ (poset N).P) (ht : T ∈ (poset N).P) :
    test (treeParams n R T) ↔ leAt N n R T
  /-- Internal fusion sequences have lower bounds. -/
  fusion {N : Set ZFSet.{u}} [TransitiveModel N] {s : ZFSet.{u}} (hs : s ∈ N)
    (hf : ZFSet.IsFunc ZFSet.omega (poset N).P s)
    (hd : ∀ n ∈ ZFSet.omega, leAt N n (apply s (insert n n)) (apply s n)) :
    ∃ T ∈ (poset N).P, ∀ n ∈ ZFSet.omega, leAt N n T (apply s n)
  /-- Bound on the number of colours at a fusion level. -/
  width : ℕ → ℕ
  /-- A refinement preserving level n has compatible members in a countable
  subfamily using at most the prescribed number of colours. -/
  narrow {N : Set ZFSet.{u}} [TransitiveModel N] {T A : ZFSet.{u}} (hT : T ∈ (poset N).P)
    (n : ℕ) (hA : A ∈ N) (ha : (poset N).IsAntichain A)
    (hd : IsPredenseBelow (poset N) A T)
    {ι : Type} [Finite ι] (D : ι → ZFSet.{u}) (hD : ∀ i, D i ∈ N)
    (hs : ∀ i, D i ⊆ A) (hcov : ∀ a ∈ A, ∃ i, a ∈ D i) :
    ∃ S, leAt N (zfNat n) S T ∧
      ∃ C ∈ N, IsCountableIn N C ∧ ∃ f : Fin (width n) → ι,
        ∀ a ∈ A, (poset N).Compat S a → a ∈ C ∧ ∃ j, a ∈ D (f j)

namespace TreeFusion

variable [TreeFusion.{u}] {V : Set ZFSet.{u}} [TransitiveModel V] {n R T : ZFSet.{u}}

/-- The bounded test for a fusion comparison. -/
def AtLevel (n R T : ZFSet.{u}) : Prop := test (treeParams n R T)

theorem definable_atLevel : Definable3 V (AtLevel.{u}) := by
  let e : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0
  have h := (pure.{u}.reindex e).toDefinable3 (M := V)
    [ZFSet.omega, finSeqs ZFSet.omega] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl)
      exacts [omega_mem, finSeqs_mem_of_mem omega_mem])
  refine h.of_iff fun ρ _ ↦ iff_of_eq (congrArg test (funext fun i ↦ ?_))
  rcases i with _ | _ | _ | _ | i <;> rfl

theorem atLevel_iff (hR : R ∈ (poset V).P) (hT : T ∈ (poset V).P) :
    AtLevel n R T ↔ leAt V n R T := test_iff hR hT

end TreeFusion

end TopologyByExample.Forcing
