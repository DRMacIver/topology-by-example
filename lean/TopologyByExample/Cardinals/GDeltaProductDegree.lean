/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClosedLindelofDegree
public import TopologyByExample.Theorems.GDeltaClosed
public import TopologyByExample.Cardinals.GDeltaCoverMaps
import TopologyByExample.Cardinals.Operators

/-!
# Lindelöf degrees of products and closed preimages after Gδ modification

Use closed maps with Lindelöf fibres for upper bounds, and
surjective continuous maps for the reverse inequalities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Cardinals

open GDeltaModification

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closed maps with compact fibres of countable modified degree
bound the modified degree by that of the target. -/
theorem gdeltaLindelofDegree_le_of_closedMap {f : X → Y} (hf : IsClosedMap f)
    (hk : ∀ y, IsCompact (f ⁻¹' {y})) (hl : ∀ y, LindelofGDeltaModification (f ⁻¹' {y})) :
    gdeltaLindelofDegree X ≤ gdeltaLindelofDegree Y :=
  lindelofDegree_le_of_lindelof_fibres (closedMap hf hk hl) fun _ ↦ isLindelof_fibre (hl _)

/-- Proper surjections with fibres of countable modified degree
preserve the modified degree exactly. -/
theorem gdeltaLindelofDegree_of_proper {f : X → Y} (hf : IsProperMap f) (hs : Surjective f)
    (hl : ∀ y, LindelofGDeltaModification (f ⁻¹' {y})) :
    gdeltaLindelofDegree X = gdeltaLindelofDegree Y :=
  (gdeltaLindelofDegree_le_of_closedMap hf.isClosedMap
    (fun _ ↦ hf.isCompact_preimage isCompact_singleton) hl).antisymm
      (gdeltaLindelofDegree_le_of_continuous_surjective hf.continuous hs)

/-- Projection onto the first factor gives a lower bound. -/
theorem gdeltaLindelofDegree_le_prod_left [Nonempty Y] :
    gdeltaLindelofDegree X ≤ gdeltaLindelofDegree (X × Y) :=
  gdeltaLindelofDegree_le_of_continuous_surjective continuous_fst Prod.fst_surjective

/-- Projection onto the second factor gives a lower bound. -/
theorem gdeltaLindelofDegree_le_prod_right [Nonempty X] :
    gdeltaLindelofDegree Y ≤ gdeltaLindelofDegree (X × Y) :=
  gdeltaLindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

/-- A factor with Lindelöf modification gives the product upper bound. -/
theorem gdeltaLindelofDegree_prod_le (h : LindelofGDeltaModification X) :
    gdeltaLindelofDegree (X × Y) ≤ gdeltaLindelofDegree Y :=
  (lindelofDegree_homeomorph (prodHomeomorph X Y)).trans_le
    (lindelofDegree_prod_le_of_pSpace _ _)

/-- Multiplying by a nonempty factor of countable modified degree
does not change the other factor's modified degree. -/
theorem gdeltaLindelofDegree_prod_of_lindelof [Nonempty X] (h : LindelofGDeltaModification X) :
    gdeltaLindelofDegree (X × Y) = gdeltaLindelofDegree Y :=
  (gdeltaLindelofDegree_prod_le h).antisymm gdeltaLindelofDegree_le_prod_right

/-- A factor with Gδ points gives the maximum formula. -/
theorem gdeltaLindelofDegree_prod_of_gdeltaPoints [Nonempty X] [Nonempty Y]
    (h : ∀ x : X, IsGδ ({x} : Set X)) :
    gdeltaLindelofDegree (X × Y) = max (gdeltaLindelofDegree X) (gdeltaLindelofDegree Y) := by
  have : DiscreteTopology (GDeltaModification X) := discrete_iff.mpr h
  have : Nonempty (GDeltaModification X) := Nonempty.map mk inferInstance
  have : Nonempty (GDeltaModification Y) := Nonempty.map mk inferInstance
  rw [← lindelofDegree_gdeltaModification, lindelofDegree_homeomorph (prodHomeomorph X Y),
    lindelofDegree_prod_discrete_left, gdeltaLindelofDegree_of_gdeltaPoints h]
  change max (max ℵ₀ #(GDeltaModification X)) _ = _
  rw [mk_gdeltaModification]
  rfl

end TopologyByExample.Cardinals
