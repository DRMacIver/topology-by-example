/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module

public import NilBohr.AlweissJoining

/-!
# Towers of commuting circle extensions

At each stage the circle acts transitively on every fiber and commutes
with the dynamics. Freeness and minimality of the ambient spaces are not
required.
-/

@[expose] public section
noncomputable section
namespace NilBohr.Alweiss

def CircleStep (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (T : X ≃ₜ X) (S : Y ≃ₜ Y) : Prop :=
  ∃ (p : X → Y) (τ : UnitAddCircle → X → X), Continuous p ∧
    (∀ x, p (T x) = S (p x)) ∧ Continuous (Function.uncurry τ) ∧
    (∀ x, τ 0 x = x) ∧ (∀ a b x, τ (a+b) x = τ a (τ b x)) ∧
    (∀ a x, τ a (T x) = T (τ a x)) ∧
    (∀ x y, p x = p y → ∃ a, τ a x = y)

inductive CircleTower : ℕ → (X : Type) → [TopologicalSpace X] → (X ≃ₜ X) → Prop
  | base {X : Type} [TopologicalSpace X] [Subsingleton X] (T : X ≃ₜ X) : CircleTower 0 X T
  | step {k : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
      [CompactSpace Y] [T2Space Y] {T : X ≃ₜ X} {S : Y ≃ₜ Y}
      (h : CircleStep X Y T S) (hY : CircleTower k Y S) : CircleTower (k + 1) X T

end NilBohr.Alweiss
