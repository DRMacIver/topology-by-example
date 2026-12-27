/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Data.Set.Countable

/-!
# Bernstein subspaces and matches by ambient homeomorphisms

For a dense subspace, realizing all matches by ambient homeomorphisms
strengthens countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CDHBernstein

variable {V : Type} [TopologicalSpace V]

/-- Both colors meet every uncountable closed subset of the ambient space. -/
def Bernstein (X : Set V) : Prop :=
  ∀ F : Set V, IsClosed F → ¬F.Countable → (F ∩ X).Nonempty ∧ (F ∩ Xᶜ).Nonempty

/-- Every pair of countable ambient dense sets in this color can be matched
by a homeomorphism preserving the color. -/
def Matched (X : Set V) : Prop :=
  ∀ D E : Set V, D.Countable → Dense D → E.Countable → Dense E → D ⊆ X → E ⊆ X →
    ∃ h : V ≃ₜ V, h '' D = E ∧ ∀ x, h x ∈ X ↔ x ∈ X

/-- The other color of a Bernstein partition has the same closed-set property. -/
theorem Bernstein.compl {X : Set V} (hX : Bernstein X) : Bernstein Xᶜ := by
  intro F hF hu
  simpa only [compl_compl] using (hX F hF hu).symm

/-- Both sides contain only countable ambient closed sets. -/
theorem Bernstein.closed_countable {X F : Set V} (hX : Bernstein X) (hF : IsClosed F)
    (hs : F ⊆ X) : F.Countable := by
  by_contra hu
  obtain ⟨x, hx, hn⟩ := (hX F hF hu).2
  exact hn (hs hx)

end TopologyByExample.CDHBernstein
