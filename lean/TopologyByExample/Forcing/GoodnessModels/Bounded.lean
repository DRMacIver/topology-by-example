/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.TreePoset.Model

/-!
# Bounded formulas with terms

A term is built from variables by ordered pairs. The tactic `bounded` proves that a
predicate is given by a bounded formula from the shape of the predicate, where equations and
memberships may contain terms. It is used to find sets in elementary submodels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels.Bounded

open Forcing

/-- For each choice of variables, the equation between a variable and the term is bounded. -/
def Term (t : (ℕ → ZFSet.{u}) → ZFSet.{u}) : Prop :=
  ∀ (f : ℕ → ℕ) (i : ℕ), PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ i = t (fun n ↦ ρ (f n)))

namespace Term

variable {a b t : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem var (k : ℕ) : Term (fun ρ : ℕ → ZFSet.{u} ↦ ρ k) := fun f i ↦ .eq i (f k)

theorem pair (ha : Term a) (hb : Term b) :
    Term (fun ρ ↦ ZFSet.pair (a ρ) (b ρ)) := by
  intro f i
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ y ∈ ρ i, ∃ x ∈ y, ∃ y' ∈ ρ i, ∃ x' ∈ y',
      ρ i = ZFSet.pair x x' ∧ x = a (fun n ↦ ρ (f n)) ∧ x' = b (fun n ↦ ρ (f n))) :=
    .bex i (.bex 0 (.bex (i + 2) (.bex 0 (.and (.isPair 2 0 (i + 4))
      (.and (ha (fun n ↦ f n + 4) 2) (hb (fun n ↦ f n + 4) 0))))))
  refine h.of_iff fun ρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨-, -, x, -, -, -, x', -, h1, rfl, rfl⟩
    exact h1
  · refine ⟨{a fun n ↦ ρ (f n)}, ?_, _, ZFSet.mem_singleton.mpr rfl,
      {a fun n ↦ ρ (f n), b fun n ↦ ρ (f n)}, ?_, _, ZFSet.mem_pair.mpr (.inr rfl), h, rfl, rfl⟩
    · simp [h, ZFSet.pair]
    · simp [h, ZFSet.pair]

/-- Membership of a term in a variable. -/
theorem mem (ht : Term t) (m : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ t ρ ∈ ρ m) :=
  (PureDelta0.bex m (ht (fun n ↦ n + 1) 0)).of_iff fun _ ↦
    ⟨fun ⟨_, h, h'⟩ ↦ (show _ = _ from h') ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩

/-- An equation between a variable and a term. -/
theorem eq (ht : Term t) (i : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ i = t ρ) :=
  ht (fun n ↦ n) i

end Term

/-- A bounded existential quantifier, in a form suitable for unification. -/
theorem bex (k : ℕ) {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureDelta0 (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureDelta0 (fun ρ ↦ ∃ x ∈ ρ k, Q x ρ) :=
  (PureDelta0.bex k hQ).of_iff fun _ ↦ Iff.rfl

/-- A bounded universal quantifier, in a form suitable for unification. -/
theorem ball (k : ℕ) {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureDelta0 (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureDelta0 (fun ρ ↦ ∀ x ∈ ρ k, Q x ρ) :=
  (PureDelta0.ball k hQ).of_iff fun _ ↦ Iff.rfl

/-- Prove that a predicate is given by a bounded formula. -/
macro "bounded" : tactic => `(tactic| repeat' ((try beta_reduce); first
  | with_reducible exact PureDelta0.mem _ _
  | with_reducible exact PureDelta0.eq _ _
  | with_reducible exact PureDelta0.subset _ _
  | with_reducible exact PureDelta0.isUnion _ _ _
  | with_reducible exact Bounded.Term.var _
  | with_reducible refine Bounded.Term.pair ?_ ?_
  | with_reducible refine Bounded.bex _ ?_
  | with_reducible refine Bounded.ball _ ?_
  | with_reducible refine PureDelta0.and ?_ ?_
  | with_reducible refine PureDelta0.or ?_ ?_
  | with_reducible refine PureDelta0.iff ?_ ?_
  | with_reducible refine PureDelta0.not ?_
  | with_reducible refine Bounded.Term.mem ?_ _
  | with_reducible refine Bounded.Term.eq ?_ _
  | with_reducible refine PureDelta0.imp ?_ ?_))

end TopologyByExample.GoodnessModels.Bounded
