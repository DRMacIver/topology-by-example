/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleAll
public import TopologyByExample.Spaces.UltrafilterScaleTest

/-!
# From productively Scheepers to productively Hurewicz at 𝔡 = ℵ₁

Theorem 6.1 of Kładź–Duda, Szewczak and Zdomskyy, *Productively Scheepers
spaces and their relatives*. The product hypotheses can be weakened to
Lindelöfness of the products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics SelectionPrinciples

universe u v

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-- The test of Lindelöfness of products with all Scheepers spaces. -/
def LindelofWithScheepers (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type v) [TopologicalSpace Y], Scheepers Y → LindelofSpace (X × Y)

/-- Lindelöf products with U-Menger spaces for every free U suffice. -/
theorem preserves_of_all (hd : dominatingNumber = ℵ₁)
    (h : ∀ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ atTop → LindelofWithFilter.{u, v} U X)
    (hy : Hurewicz Y) : Hurewicz (X × Y) :=
  (all_iff hd).mp fun U hu ↦
    LindelofWithFilter.preserves hd U hu (h U hu) (Chooses.of_hurewicz hu hy)

/-- In particular, productively Scheepers spaces preserve the Hurewicz
property in products. The hypothesis only asks for Lindelöf products. -/
theorem LindelofWithScheepers.preserves (h : LindelofWithScheepers.{u, v} X)
    (hd : dominatingNumber = ℵ₁) (hy : Hurewicz Y) : Hurewicz (X × Y) :=
  preserves_of_all hd (fun _ _ Z _ hz ↦ h Z hz.scheepers) hy

/-- The productive Scheepers assumption implies the test. -/
theorem of_productive_scheepers
    (h : ∀ (Y : Type v) [TopologicalSpace Y], Scheepers Y → Scheepers (X × Y)) :
    LindelofWithScheepers.{u, v} X :=
  fun Y _ hy ↦ (h Y hy).lindelof

end TopologyByExample.MichaelScale
