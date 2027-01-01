/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Condensed.Basic

/-!
# Quasicompact condensed sets

A condensed set is quasicompact if every jointly epimorphic family admits a finite
jointly epimorphic subfamily. Families are indexed in the universe of sections.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- A family of maps jointly detects equality of maps out of its common codomain. -/
def JointlyEpi {X : CondensedSet.{u}} {ι : Type (u + 1)} {Y : ι → CondensedSet.{u}}
    (f : ∀ i, Y i ⟶ X) : Prop :=
  ∀ ⦃Z : CondensedSet.{u}⦄ (a b : X ⟶ Z), (∀ i, f i ≫ a = f i ≫ b) → a = b

/-- Every jointly epimorphic family into the condensed set admits a finite
jointly epimorphic subfamily. -/
def Quasicompact (X : CondensedSet.{u}) : Prop :=
  ∀ (ι : Type (u + 1)) (Y : ι → CondensedSet.{u}) (f : ∀ i, Y i ⟶ X),
    JointlyEpi f → ∃ s : Finset ι, JointlyEpi (Y := fun i : s ↦ Y i.val) (fun i ↦ f i.val)

/-- Quasicompactness is invariant under isomorphism. -/
theorem Quasicompact.of_iso {X Y : CondensedSet.{u}} (hX : Quasicompact X) (e : X ≅ Y) :
    Quasicompact Y := by
  intro ι A f hf
  have h : JointlyEpi (Y := A) (fun i ↦ f i ≫ e.inv) := by
    intro Z a b hab
    apply (cancel_epi e.inv).mp
    apply hf
    simpa only [Category.assoc] using hab
  obtain ⟨s, hs⟩ := hX ι A _ h
  refine ⟨s, ?_⟩
  intro Z a b hab
  apply (cancel_epi e.hom).mp
  apply hs
  simpa only [Category.assoc, e.inv_hom_id_assoc] using hab

end TopologyByExample.CondensedTopology.Ordinary
