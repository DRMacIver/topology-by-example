/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCuts
public import TopologyByExample.Spaces.DirectionalIntervalSequences
public import TopologyByExample.Theorems.ArcConnectedness
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The one-coordinate obstruction

Every nonempty open set contains two labels over a single real level.
No injective path can join them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

/-- Every nonempty open set contains all labels over an open interval. -/
theorem contains_interval {U : Set Point} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ a b : ℝ, a < b ∧ coord ⁻¹' Ioo a b ⊆ U := by
  obtain ⟨p, hp⟩ := hu
  obtain ⟨V, hv, hs⟩ := isOpen_iff.mp ho p hp
  obtain ⟨a, b, ⟨ha, hb⟩, h⟩ := mem_nhds_iff_exists_Ioo_subset.mp hv
  cases p with
  | left x =>
    refine ⟨a, x, ha, fun q hq ↦ hs ⟨h ?_, Or.inr hq.2⟩⟩
    exact ⟨hq.1, hq.2.trans hb⟩
  | ordinary x =>
    refine ⟨a, x, ha, fun q hq ↦ hs ⟨h ?_, Or.inr hq.2.ne⟩⟩
    exact ⟨hq.1, hq.2.trans hb⟩
  | right x =>
    refine ⟨x, b, hb, fun q hq ↦ hs ⟨h ?_, Or.inr hq.1⟩⟩
    exact ⟨ha.trans hq.1, hq.2⟩

/-- Every nonempty open subspace fails injective path connectedness. -/
theorem no_injective {X : Type*} [TopologicalSpace X] [Nonempty X] {f : X → Point}
    (hf : IsOpenEmbedding f) : ¬InjectivelyPathConnectedSpace X := by
  intro hi
  obtain ⟨a, b, hab, hs⟩ := contains_interval hf.isOpen_range (range_nonempty f)
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨x, hx⟩ := hs (show left c ∈ coord ⁻¹' Ioo a b from ⟨hac, hcb⟩)
  obtain ⟨y, hy⟩ := hs (show ordinary c ∈ coord ⁻¹' Ioo a b from ⟨hac, hcb⟩)
  have hn : x ≠ y := by
    rintro rfl
    cases hx.symm.trans hy
  obtain ⟨p, hp⟩ := hi.exists_injective_path x y hn
  apply zero_ne_one (α := I)
  apply coord_injective (hf.continuous.comp p.continuous) (hf.injective.comp hp)
  simp only [Function.comp_apply, p.source, p.target, hx, hy, coord]

/-- Even the weakest corresponding local property fails on a single interval. -/
theorem no_local_injective {X : Type*} [TopologicalSpace X] [Nonempty X] {f : X → Point}
    (hf : IsOpenEmbedding f) : ¬LocallyInjectivelyPathConnectedSpace X := by
  intro hi
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨V, hv, hx, -, hm⟩ := hi.exists_open x univ isOpen_univ (mem_univ x)
  have : Nonempty V := ⟨x, hx⟩
  exact no_injective (hf.comp hv.isOpenEmbedding_subtypeVal) hm

variable (ι : Type*) [Unique ι]

/-- A one-coordinate power is not injectively path connected. -/
theorem not_injectivelyPathConnected : ¬InjectivelyPathConnectedSpace (ι → Space) :=
  no_injective ((isOpen_segment zero_lt_one).isOpenEmbedding_subtypeVal.comp
    (Homeomorph.funUnique ι Space).isOpenEmbedding)

/-- A one-coordinate power is not locally injectively path connected. -/
theorem not_locallyInjectivelyPathConnected :
    ¬LocallyInjectivelyPathConnectedSpace (ι → Space) :=
  no_local_injective ((isOpen_segment zero_lt_one).isOpenEmbedding_subtypeVal.comp
    (Homeomorph.funUnique ι Space).isOpenEmbedding)

end TopologyByExample.DirectionalInterval
