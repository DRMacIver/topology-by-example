/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KnasterBouquetLayers
public import TopologyByExample.Cardinals.StarLocalCounting
public import TopologyByExample.Cardinals.StarInequalities
public import TopologyByExample.Cardinals.AlmostHereditaryDegree
import Mathlib.Tactic.TypeStar

/-!
# Weak and star cover degrees of Knaster–Kuratowski bouquets

Use a buffered petal layer near the common mark to obtain matching
bounds for star and weak covering degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Filter Topology

namespace TopologyByExample.KnasterDowkerBouquet

open Cardinals StarCover

variable (D : Type*) [TopologicalSpace D]

/-- The marker bound is sharp for the bouquet. -/
theorem star_eq : starLindelofDegree (KnasterDowkerBouquet D) = max ℵ₀ #D := by
  have h := (starLindelofDegree_le_weakExtent (KnasterDowkerBouquet D)).trans
    (weakExtent_le_lindelofDegree _)
  refine le_antisymm (h.trans_eq (lindelof_eq D)) (max_le (aleph0_le_starLindelofDegree _) ?_)
  obtain ⟨V, ho, hm, hd, hl⟩ := open_expansion (D := D) witnessInner
  apply mk_le_starLindelofDegree_of_markers _ (closed_level witnessInner) V ho hm hd
  intro x
  obtain ⟨S, hs, hf⟩ := hl x
  obtain ⟨U, hu, ho', hx⟩ := mem_nhds_iff.mp hs
  refine ⟨U, ho', hx, hf.countable.mono ?_⟩
  rintro d ⟨z, hz, hz'⟩
  exact ⟨z, hz, hu hz'⟩

/-- The weak extent also attains its Lindelöf upper bound. -/
theorem weakExtent_eq : weakExtent (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  le_antisymm ((weakExtent_le_lindelofDegree _).trans_eq (lindelof_eq D))
    ((star_eq D).symm.trans_le (starLindelofDegree_le_weakExtent _))

/-- The weak Lindelöf degree attains the cellularity upper bound. -/
theorem weakLindelof_eq : weakLindelofDegree (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  le_antisymm ((weakLindelofDegree_le_cellularity _).trans_eq (cellularity_eq D))
    ((star_eq D).symm.trans_le (starLindelofDegree_le_weakLindelofDegree _))

/-- The almost Lindelöf degree attains the Lindelöf upper bound. -/
theorem almostLindelof_eq : almostLindelofDegree (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  le_antisymm ((almostLindelofDegree_le_lindelofDegree _).trans_eq (lindelof_eq D))
    ((weakLindelof_eq D).symm.trans_le (weakLindelofDegree_le_almostLindelofDegree _))

/-- The almost hereditary Lindelöf degree is determined by the number of petals. -/
theorem almostHereditaryLindelof_eq :
    almostHereditaryLindelof (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  le_antisymm ((almostHereditaryLindelof_le_hereditaryLindelof _).trans_eq
    (hereditaryLindelof_eq D))
    ((almostLindelof_eq D).symm.trans_le (almostLindelofDegree_le_almostHereditaryLindelof _))

/-- Five normalised star and weak covering degrees of a bouquet agree. -/
theorem star_cardinals :
    starLindelofDegree (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    weakExtent (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    weakLindelofDegree (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    almostLindelofDegree (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    almostHereditaryLindelof (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  ⟨star_eq D, weakExtent_eq D, weakLindelof_eq D, almostLindelof_eq D,
    almostHereditaryLindelof_eq D⟩

/-- The bouquet is star-Lindelöf exactly when its index space is countable. -/
theorem star_iff : StarLindelof (KnasterDowkerBouquet D) ↔ Countable D := by
  rw [← starLindelofDegree_eq_aleph0_iff, star_eq, max_eq_left_iff, mk_le_aleph0_iff]

end TopologyByExample.KnasterDowkerBouquet
