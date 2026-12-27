/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.Model.Separation
public import TopologyByExample.Forcing.PPoint.CH
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Uniform formulas built from variables

The tactic `pure_terms` proves that a formula in the variables, with membership, inclusion, ordered
pairs and triples as atoms, is one formula for all transitive models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Separation for a predicate of the first variable. -/
theorem sep_mem' {P : ZFSet.{u} → Prop} {a : ZFSet.{u}} (ha : a ∈ N)
    (hP : DefinablePred N (fun ρ ↦ P (ρ 0))) : ZFSet.sep P a ∈ N :=
  sep_mem_of_definable hP ha

/-! ### Uniform formulas -/

/-- Existential quantification over the model keeps a formula uniform. -/
theorem pure_ex {Q : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureFormula (fun T ρ ↦ Q T (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureFormula (fun T ρ ↦ ∃ x ∈ T, Q T x ρ) :=
  hQ.ex.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Universal quantification over the model keeps a formula uniform. -/
theorem pure_all {Q : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureFormula (fun T ρ ↦ Q T (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureFormula (fun T ρ ↦ ∀ x ∈ T, Q T x ρ) :=
  hQ.all.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Existential quantification over a variable keeps a formula uniform. -/
theorem pure_bex (k : ℕ) {Q : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureFormula (fun T ρ ↦ Q T (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureFormula (fun T ρ ↦ ∃ x ∈ ρ k, Q T x ρ) :=
  (hQ.bex k).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Universal quantification over a variable keeps a formula uniform. -/
theorem pure_ball (k : ℕ) {Q : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureFormula (fun T ρ ↦ Q T (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureFormula (fun T ρ ↦ ∀ x ∈ ρ k, Q T x ρ) :=
  (hQ.ball k).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Membership of a triple of variables in a variable is uniform. -/
theorem pure_triple (i j k l : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
      ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k)) ∈ ρ l) := by
  refine (((PureDelta0.isPair (j + 1) (k + 1) 0).toPureFormula.and
    (PureDelta0.pair_mem (i + 1) 0 (l + 1)).toPureFormula).ex).of_iff fun T hT ρ hρ ↦ ?_
  refine ⟨fun ⟨w, _, h, h'⟩ ↦ ?_, fun h ↦ ⟨ZFSet.pair (ρ j) (ρ k), ?_, rfl, h⟩⟩
  · change w = ZFSet.pair (ρ j) (ρ k) at h
    exact h ▸ h'
  have h₂ : ({ρ i, ZFSet.pair (ρ j) (ρ k)} : ZFSet.{u}) ∈
      ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k)) := by simp [ZFSet.pair]
  exact hT (hT (hT (hρ l) h) h₂) (by simp)

/-- Prove that a formula built from variables is uniformly definable. -/
macro (name := pureTerms) "pure_terms" : tactic => `(tactic| repeat' first
  | with_reducible refine pure_ex ?_
  | with_reducible refine pure_all ?_
  | with_reducible refine pure_bex _ ?_
  | with_reducible refine pure_ball _ ?_
  | with_reducible refine PureFormula.and ?_ ?_
  | with_reducible refine PureFormula.or ?_ ?_
  | with_reducible refine PureFormula.not ?_
  | with_reducible refine PureFormula.imp ?_ ?_
  | with_reducible exact pure_triple _ _ _ _
  | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
  | with_reducible exact (PureDelta0.mem _ _).toPureFormula
  | with_reducible exact (PureDelta0.subset _ _).toPureFormula
  | with_reducible exact (PureDelta0.isEmpty _).toPureFormula)

end TopologyByExample.Forcing.CanjarIteration
