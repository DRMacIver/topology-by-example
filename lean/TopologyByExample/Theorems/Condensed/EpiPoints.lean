/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Recovery
import Mathlib.Condensed.Epi

/-!
# Epimorphisms on points

An epimorphism of condensed sets induces a continuous surjection on realizations.
For a compactly generated source space this gives a continuous surjection between
the original spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory

namespace TopologyByExample.CondensedTopology.Ordinary

universe u

/-- Epimorphisms are surjective on points, since the point is Stonean. -/
theorem surjective_of_epi {S T : CondensedSet.{u}} (f : S ⟶ T) [Epi f] :
    Function.Surjective (condensedSetToTopCat.map f) :=
  (CondensedSet.epi_iff_surjective_on_stonean f).mp inferInstance (Stonean.of PUnit.{u + 1})

/-- When the source is compactly generated, an epimorphism of ordinary condensed sets
gives a continuous surjection between the original spaces. -/
theorem exists_continuous_surjection_of_epi {K X : Type u} [TopologicalSpace K]
    [CompactlyGeneratedSpace K] [TopologicalSpace X] (f : obj K ⟶ obj X) [Epi f] :
    ∃ g : C(K, X), Function.Surjective g := by
  let e := (Kelleyfication.homeo K).symm.trans (recovery K).symm
  let p := condensedSetToTopCat.map f
  let g := Kelleyfication.equiv X ∘ recovery X ∘ p ∘ e
  have hg : Continuous g := Kelleyfication.continuous_equiv.comp
    ((recovery X).continuous.comp (p.hom.continuous.comp e.continuous))
  exact ⟨⟨g, hg⟩, (Kelleyfication.equiv X).surjective.comp
    ((recovery X).surjective.comp ((surjective_of_epi f).comp e.surjective))⟩

end TopologyByExample.CondensedTopology.Ordinary
