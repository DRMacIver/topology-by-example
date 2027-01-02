/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Network
public import TopologyByExample.Theorems.Transversal.Separation.Ideals
public import TopologyByExample.Theorems.Transversal.Character

/-!
# Orthogonal ideals and the transversal dichotomies

To obtain both dichotomies it suffices to separate the converging
sets from the sets missing a neighbourhood on each countable support.
Generation from the finite-set ideal on either side of the orthogonal
pair is one sufficient condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- Either generated ideal gives separators from the full orthogonal. -/
theorem separated_of_generated
    (hg : Generated (converging x D) ∨ Generated (orth (converging x D))) :
    CountablySeparated (converging x D) (orth (converging x D)) :=
  (bipolar_converging x D).separated hg

/-- A generated ideal on either side suffices for the countable network. -/
theorem network_of_generated (hd : D.Countable)
    (hg : Generated (converging x D) ∨ Generated (orth (converging x D))) :
    ∃ L : Set (Set X), L.Countable ∧ NetworkOn x D L :=
  network_of_separated_orth hd (separated_of_generated hg)

/-- Countable separation on each countable support implies both
transversal dichotomies at the centre. -/
theorem transversal_of_separated
    (hs : ∀ D : Set X, D.Countable → x ∈ D →
      CountablySeparated (converging x D) (avoiding x D)) :
    FullAt x ∧ PartialAt x :=
  transversal_of_network fun D hd hx ↦ network_of_separated hd (hs D hd hx)

/-- In particular separation from the full orthogonal suffices at each support. -/
theorem transversal_of_separated_orth
    (hs : ∀ D : Set X, D.Countable → x ∈ D →
      CountablySeparated (converging x D) (orth (converging x D))) :
    FullAt x ∧ PartialAt x :=
  transversal_of_network fun D hd hx ↦ network_of_separated_orth hd (hs D hd hx)

/-- A generated ideal on either side at each countable support suffices
for both local conclusions. The choice of side can vary with the support. -/
theorem transversal_of_generated
    (hg : ∀ D : Set X, D.Countable → x ∈ D →
      Generated (converging x D) ∨ Generated (orth (converging x D))) :
    FullAt x ∧ PartialAt x :=
  transversal_of_network fun D hd hx ↦ network_of_generated hd (hg D hd hx)

/-- The generated-ideal criterion at all points gives both global dichotomies. -/
theorem dichotomies_of_generated
    (hg : ∀ (x : X) (D : Set X), D.Countable → x ∈ D →
      Generated (converging x D) ∨ Generated (orth (converging x D))) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  ⟨⟨fun x ↦ (transversal_of_generated (hg x)).1⟩,
    ⟨fun x ↦ (transversal_of_generated (hg x)).2⟩⟩

end TopologyByExample.Alpha.Transversal.Separation
