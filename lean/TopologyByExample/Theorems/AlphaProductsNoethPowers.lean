/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsNoethSequences
public import TopologyByExample.Theorems.AlphaProductsFrechet
import TopologyByExample.Theorems.AlphaProductsCompactTightPowers
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# The fourth property in countable powers of Noetherian spaces

A finite power of a Noetherian space is Noetherian. For a nonempty
finite index set its countable power is homeomorphic to the original
countable power. Applying the simultaneous limits theorem to each
finite power yields strong Fréchet selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha.Joint

open CompactProducts

variable {X : Type*} [TopologicalSpace X] [NoetherianSpace X]

/-- All finite powers are Noetherian. -/
theorem finite_noetherian (I : Type) [Finite I] : NoetherianSpace (I → X) := by
  refine finite_products (fun Z [_] ↦ NoetherianSpace Z) ?_
    (fun e ↦ (noetherianSpace_iff_of_homeomorph e).mp) (Y := fun _ : I ↦ X) ?_
  · intro Z _ _
    infer_instance
  intro i Z _ h
  infer_instance

/-- For a Noetherian space of countable tightness the fourth property
in the countable power implies strong Fréchet selection in that power. -/
theorem strong_power [CountablyTightSpace X] (h : Space .four (ℕ → X)) :
    StronglyFrechetUrysohn (ℕ → X) := by
  refine strong_of_finite_subproducts h fun J hJ ↦ ?_
  have : Finite J := hJ.to_subtype
  rcases isEmpty_or_nonempty J with he | he
  · infer_instance
  have : LocallyCompactSpace X :=
    ⟨fun _ U hu ↦ ⟨U, hu, Subset.rfl, NoetherianSpace.isCompact U⟩⟩
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  have : NoetherianSpace (J → X) := finite_noetherian J
  have : CountablyTightSpace (J → X) := tight_finite fun _ ↦ filter_core
  obtain ⟨e⟩ : Nonempty (ℕ ≃ ℕ × J) := nonempty_equiv_of_countable
  let r : (ℕ → X) ≃ₜ (ℕ → J → X) := (Homeomorph.piCongrLeft e).trans Homeomorph.piCurry
  exact frechet_power ((space_iff r).mp h)

end TopologyByExample.Alpha.Joint
