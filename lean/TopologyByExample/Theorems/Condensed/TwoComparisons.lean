/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.SequentialisationKelleyfication
public import TopologyByExample.Theorems.Condensed.Recovery
public import TopologyByExample.Theorems.Condensed.LightRecovery

/-!
# Comparing the two tests on spaces

A homeomorphism of Kelleyfications induces one of sequentialisations. Applying recovery
on each side gives the corresponding implication for the associated condensed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory

namespace TopologyByExample.CondensedTopology

universe u

/-- Ordinary condensation determines light condensation on isomorphism classes of spaces. -/
theorem light_iso_of_ordinary_iso {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (h : Nonempty (Ordinary.obj X ≅ Ordinary.obj Y)) :
    Nonempty ((TopCat.of X).toLightCondSet ≅ (TopCat.of Y).toLightCondSet) := by
  obtain ⟨e⟩ := (Ordinary.nonempty_iso_iff X Y).mp h
  exact (Light.nonempty_iso_iff X Y).mpr ⟨Sequentialisation.homeoOfKelleyHomeo e⟩

end TopologyByExample.CondensedTopology
