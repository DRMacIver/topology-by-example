/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.Proper.CountableCover

/-!
# Uniform fusion and finite decisions in tree iterations

Each iterand comes with fusion orders and a bound on the number of colours
needed to narrow a predense antichain. The uniform bounded formula for a
fusion comparison permits the same comparison in any later extension.
Instances are local to a particular iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Environment for the bounded formula testing preservation of a fusion level.
The first two variables stand for the two trees. -/
def treeParams (n R T : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => R
  | 1 => T
  | 2 => ZFSet.omega
  | 3 => finSeqs ZFSet.omega
  | _ => n

/-- Data for an iteration of a fixed definable tree forcing along ω₂. -/
class TreeIteration where
  /-- The countable support iteration. -/
  spec (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier)
  /-- Every iterand is proper. -/
  proper (M : CTM.{u}) : CSIterAllProper M (spec M)
  /-- Single-coordinate forcing. -/
  poset (N : Set ZFSet.{u}) [TransitiveModel N] : ForcingPoset N
  /-- Every stage of the iteration evaluates to the designated forcing. -/
  eval (M : CTM.{u}) {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (spec M) (ZFSet.mem_insert_of_mem _ hξ)) G) :
    (csIterStageQ M (spec M) hξ).eval hG = poset (M.extend _ hG).carrier
  /-- The n-th fusion comparison. -/
  leAt (N : Set ZFSet.{u}) [TransitiveModel N] (n R T : ZFSet.{u}) : Prop
  /-- Every fusion refinement is a refinement. -/
  le {N : Set ZFSet.{u}} [TransitiveModel N] {n R T : ZFSet.{u}} :
    leAt N n R T → (poset N).Le R T
  /-- A tree preserves each of its own levels. -/
  refl {N : Set ZFSet.{u}} [TransitiveModel N] {n T : ZFSet.{u}} :
    T ∈ (poset N).P → leAt N n T T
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

namespace TreeIteration

variable [TreeIteration.{u}]

/-- The standard countable covering lemma applies to every initial segment. -/
theorem countable_cover (M : CTM.{u}) {ξ A C : ZFSet.{u}}
    (hξ : ξ ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (spec M) (ZFSet.mem_insert_of_mem _ hξ)) G)
    (hA : A ∈ M.carrier)
    (hC : C ∈ (M.extend _ hG).carrier) (hCA : C ⊆ A)
    (hc : IsCountableIn (M.extend _ hG).carrier C) :
    ∃ B ∈ M.carrier, IsCountableIn M.carrier B ∧ C ⊆ B :=
  proper_countable_cover M _ (csIter_isProper_of_shelahIH (spec M) _
    (csIter_shelah_extension _ (proper M) _)) hG hA hC hCA hc

end TreeIteration

end TopologyByExample.Forcing
