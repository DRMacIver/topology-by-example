/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
import Mathlib.Topology.Baire.Lemmas

/-!
# A single point with full star in a hyperconnected Baire space

If the space is nonempty and Lindelöf, the nonempty members of a countable
subcover have a common point. Its star in the original cover is the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.StarCover

variable {X : Type*} [TopologicalSpace X]

/-- Every hyperconnected Lindelöf Baire space is strongly star-compact. -/
theorem StronglyStarCompact.of_baire_hyperconnected_lindelof [BaireSpace X]
    [PreirreducibleSpace X] [LindelofSpace X] : StronglyStarCompact X := by
  intro 𝒰 ho hc
  rcases isEmpty_or_nonempty X with he | hn
  · exact ⟨∅, finite_empty, eq_univ_of_forall fun x ↦ isEmptyElim x⟩
  choose U hu hx using covered hc
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover U
    (fun x ↦ ho _ (hu x)) (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have hd : Dense (⋂ i ∈ s, U i) :=
    dense_biInter_of_isOpen (fun i _ ↦ ho _ (hu i)) hs fun i _ ↦
      (ho _ (hu i)).dense ⟨i, hx i⟩
  obtain ⟨p, hp⟩ := hd.nonempty
  refine ⟨{p}, finite_singleton p, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact mem_star.mpr ⟨_, hu i, hxi, p, rfl, mem_iInter₂.mp hp i hi⟩

end TopologyByExample.StarCover
