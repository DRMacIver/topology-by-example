/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Data.Set.Card

/-!
# Arrays with marked branches

A bounded number of entries per level may differ from the default.
A mark can occur only on a branch all of whose entries are distinguished.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.StoneCechNaturals

namespace TopologyByExample.MarkedBranches

/-- Binary branches. -/
abbrev C := ℕ → Bool

/-- The ambient product. -/
abbrev Ambient (X : Type) := ((ℕ × ℕ) → X) × (C → X)

variable {X : Type} (p q : X)

/-- The array has at most N nondefault entries per level. -/
def Width (N : ℕ) (u : (ℕ × ℕ) → X) : Prop :=
  ∀ n : ℕ, ∃ S : Finset ℕ, S.card ≤ N ∧ ∀ k, u (n,k) ≠ p → k ∈ S

/-- Each active mark has a full branch of distinguished entries. -/
def Valid (x : Ambient X) : Prop :=
  ∀ f : C, x.2 f ≠ p → ∀ n, x.1 (n,branchCode f n) = q

/-- Arrays with a finite width bound and valid marks. -/
abbrev Space := {x : Ambient X // (∃ N, Width p N x.1) ∧ Valid p q x}

end TopologyByExample.MarkedBranches
