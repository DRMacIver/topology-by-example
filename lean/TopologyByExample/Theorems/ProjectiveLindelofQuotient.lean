/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LindelofQuotient
public import TopologyByExample.Theorems.ProjectiveThresholds
public import TopologyByExample.Theorems.ProjectiveAgreement
import Mathlib.Tactic.TypeStar

/-!
# Projective hypotheses on locally Lindelöf para-Lindelöf spaces

Use a discrete image realising the Lindelöf degree. Whenever a
projective property forces discrete spaces to be countable, the
original space is Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.LocallyLindelofSpace

open Cardinals CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [LocallyLindelofSpace X] [ParaLindelofSpace X]

/-- Test projective assumptions on the discrete quotient. -/
theorem lindelof_of_projective {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}
    (h : Projectively P X)
    (hc : ∀ (D : Type u) [TopologicalSpace D] [DiscreteTopology D],
      Projectively P D → Countable D) : LindelofSpace X := by
  obtain ⟨D, f, hf, hs, -, he⟩ := exists_discrete_quotient (X := X)
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have hd := hc D (h.image hf.continuous hs)
  exact lindelofDegree_eq_aleph0_iff.mp (he.trans (max_eq_left (mk_le_aleph0_iff.mpr hd)))

/-- Discrete projectively σ-compact spaces are always countable. -/
theorem lindelof_of_projectivelySigmaCompact (h : ProjectivelySigmaCompact X) : LindelofSpace X :=
  lindelof_of_projective h fun _ ↦ ProjectivelySigmaCompact.countable_of_discrete

/-- The Menger condition suffices when the dominating number is ℵ₁. -/
theorem lindelof_of_projectivelyMenger (hd : dominatingNumber = aleph 1)
    (h : ProjectivelyMenger X) : LindelofSpace X :=
  lindelof_of_projective h fun _ ↦ ProjectivelyMenger.countable_of_discrete hd

/-- The Hurewicz condition suffices when the bounding number is ℵ₁. -/
theorem lindelof_of_projectivelyHurewicz (hb : boundingNumber = aleph 1)
    (h : ProjectivelyHurewicz X) : LindelofSpace X :=
  lindelof_of_projective h fun _ ↦ ProjectivelyHurewicz.countable_of_discrete hb

/-- The Rothberger condition suffices when the covering number of the meagre ideal is ℵ₁. -/
theorem lindelof_of_projectivelyRothberger (hm : meagreCoveringNumber = aleph 1)
    (h : ProjectivelyRothberger X) : LindelofSpace X :=
  lindelof_of_projective h fun _ ↦ ProjectivelyRothberger.countable_of_discrete hm

/-- The γ condition suffices when the tower number is ℵ₁. -/
theorem lindelof_of_projectivelyGamma (ht : towerNumber = aleph 1)
    (h : ProjectivelyGamma X) : LindelofSpace X :=
  lindelof_of_projective h fun _ ↦ ProjectivelyGamma.countable_of_discrete ht

end TopologyByExample.LocallyLindelofSpace
