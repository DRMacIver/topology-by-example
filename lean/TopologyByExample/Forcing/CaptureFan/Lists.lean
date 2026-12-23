/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Class

/-!
# Lists for ultrafilter limits

For arrays having a finite alphabet at each column, we require a single large set of rows
on which the values at each column are either the ultrafilter limit or in a prescribed
short list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel PartitionForcing CreatureQSet

/-- A family indexed by natural numbers of elements of the product of the sections of `F`. -/
def Rows (X F J : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ∃ x ∈ X, ZFSet.pair j x ∈ F ∧ ZFSet.pair k (ZFSet.pair j x) ∈ J ∧
      ∀ y ∈ X, ZFSet.pair k (ZFSet.pair j y) ∈ J → y = x

/-- On the set `A` every entry is listed in `S` or occurs on a large set of rows. -/
def Lists (U X J A S : ZFSet.{u}) : Prop :=
  A ∈ U ∧ ∀ k ∈ A, ∀ j ∈ ZFSet.omega.{u}, ∀ x ∈ X, ZFSet.pair k (ZFSet.pair j x) ∈ J →
    ZFSet.pair j x ∈ S ∨ ∃ B ∈ U, ∀ l ∈ B, ZFSet.pair l (ZFSet.pair j x) ∈ J

/-- The lists requirement on the filter, for given classes of widths and bounds. -/
def HasLists {M : Set ZFSet.{u}} [TransitiveModel M] (𝒲 : WidthClass M)
    (𝓑 : (ℕ → ℕ) → Prop) (V : Set ZFSet.{u}) (U : ZFSet.{u}) : Prop :=
  ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width M c γ → Grows c → (∀ n, 1 ≤ c n) → 𝒲.Wide c →
    ∀ X ∈ M, ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega X → BoundedIn 𝓑 F →
      ∀ J ∈ V, Rows X F J → ∃ A S, Slim V X c S ∧ Lists U X J A S

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X F U : ZFSet.{u}}

/-- Arrays of elements of the product are definable. -/
theorem definable_rows (hX : X ∈ V) (hF : F ∈ V) : Definable1 V (Rows X F) := by
  unfold Rows
  zfdef

/-- The lists requirement at fixed width and alphabet is definable in the model. -/
theorem definable_lists (hX : X ∈ V) (hU : U ∈ V) : Definable3 V (Lists U X) := by
  unfold Lists
  zfdef

end TopologyByExample.Forcing.CaptureFan
