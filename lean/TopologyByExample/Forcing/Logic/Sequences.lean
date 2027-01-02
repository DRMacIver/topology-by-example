/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Topology

/-!
# Model-internal sequences and compactness

The naturals are characterized by the least inductive set. All the
sequences and all the subsequences in these predicates belong to the
structure. In particular a new sequence in an extension must be tested.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


/-- A value of a relation. Function hypotheses make the witness unique. -/
def ValueIn (f i U : M.Domain) : Prop := ∃ y ∈ U, M.Edge f i y

derive_membership ValueIn

/-- Indices in A exceed every given natural number. -/
def Cofinal (w A : M.Domain) : Prop := ∀ n ∈ w, ∃ k ∈ A, n ∈ k

derive_membership Cofinal

/-- Convergence to y when the indices are restricted to A. -/
def Along (w τ f A y : M.Domain) : Prop :=
  ∀ U ∈ τ, y ∈ U → ∃ k ∈ w, ∀ n ∈ A, k ∈ n → ValueIn M f n U

derive_membership Along

/-- The infinite set of indices is itself quantified in the model. -/
def SeqCompact (w X τ : M.Domain) : Prop :=
  ∀ f, M.Maps w X f → ∃ A, A ⊆ w ∧ Cofinal M w A ∧ ∃ y ∈ X, Along M w τ f A y

derive_membership SeqCompact

/-- The complement relative to X is open. -/
def Closed (X τ A : M.Domain) : Prop :=
  ∃ U ∈ τ, ∀ x, x ∈ U ↔ x ∈ X ∧ x ∉ A

derive_membership Closed

/-- Every subset closed under limits of sequences is closed. -/
def Sequential (w X τ : M.Domain) : Prop :=
  ∀ A, A ⊆ X → (∀ f, M.Maps w A f → ∀ y ∈ X, Along M w τ f w y → y ∈ A) → Closed M X τ A

derive_membership Sequential

/-- Small compact Hausdorff spaces are sequentially compact. -/
def T : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  Compact M w X τ → Hausdorff M X τ → Small M w X → SeqCompact M w X τ

derive_membership T unfolding ForSpaces

/-- Countably tight compact Hausdorff spaces are sequential. -/
def A : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  Compact M w X τ → Hausdorff M X τ → CountablyTight M w X τ → Sequential M w X τ

derive_membership A unfolding ForSpaces

/-- Separable sequentially compact Hausdorff compacta inject into the powerset of ω. -/
def V : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  Compact M w X τ → Hausdorff M X τ → Separable M w X τ → SeqCompact M w X τ → Small M w X

derive_membership V unfolding ForSpaces

end TopologyByExample.Forcing.MembershipModel.Topology
