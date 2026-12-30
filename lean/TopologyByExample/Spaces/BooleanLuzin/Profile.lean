/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLuzin.Example
public import TopologyByExample.Theorems.BooleanLuzin.CountablePower
public import TopologyByExample.Theorems.BooleanLuzin.Category
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LindelofPowers

/-!
# A clopen refinement of a Luzin set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

open MichaelModification

/-- Hereditary separability of each finite power of any of the refinements. -/
theorem powers_separable {A : Type} [TopologicalSpace A] [SecondCountableTopology A]
    (q : Direction A) {S : Set A} (hg : Generic S) (n : ℕ) :
    HereditarilySeparableSpace (Fin n → Space q S) := by
  obtain ⟨x, hx, rfl⟩ := hg
  exact hereditarilySeparable_power hx project_injective
    (by rintro _ ⟨y, rfl⟩; exact y.val.property) (hasOpenShadows q _) n

/-- The countable power remains hereditarily separable. -/
theorem countablePower_separable {A : Type} [TopologicalSpace A] [SecondCountableTopology A]
    (q : Direction A) {S : Set A} (hg : Generic S) : HereditarilySeparableSpace (ℕ → Space q S) :=
  hereditarilySeparable_countable (powers_separable q hg)

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- The example has a countable π-base. -/
theorem example_countablePiWeight : CountablePiWeight (Example hCH) :=
  countablePiWeight right CountablePiWeight.of_second (dense hCH)

/-- Every nowhere dense subset is countable. -/
theorem example_countable_nowhereDense {D : Set (Example hCH)} (h : IsNowhereDense D) :
    D.Countable := countable_nowhereDense right (dense hCH) (isLuzin hCH) h

/-- The example is Baire. -/
theorem example_baire : BaireSpace (Example hCH) :=
  baire right (dense hCH) (isLuzin hCH) (uncountable_inter hCH)

/-- Even a single point cannot be open. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint (Example hCH) := by
  rintro ⟨x, hx⟩
  exact uncountable_open right (uncountable_inter hCH) hx
    (singleton_nonempty x) (countable_singleton x)

/-- Every subspace of the example is separable. -/
theorem example_hereditarilySeparable : HereditarilySeparableSpace (Example hCH) :=
  hereditarilySeparable_image (powers_separable right (generic hCH) 1)
    (Homeomorph.funUnique (Fin 1) _).continuous (Homeomorph.funUnique (Fin 1) _).surjective

/-- Even the countable power is hereditarily separable. -/
theorem example_countablePower_separable : HereditarilySeparableSpace (ℕ → Example hCH) :=
  countablePower_separable right (generic hCH)

/-- The countable power is Lindelöf. -/
theorem powerfullyLindelof : PowerfullyLindelof (Example hCH) := by
  have := example_countablePower hCH
  infer_instance

end TopologyByExample.BooleanLuzin
