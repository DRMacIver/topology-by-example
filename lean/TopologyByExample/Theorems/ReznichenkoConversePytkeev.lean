/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ReznichenkoIndexed
public import TopologyByExample.Theorems.DeltaPytkeev

/-!
# Pytkeev spaces have the Reznichenko property

Make finite selections from longer initial segments of the Pytkeev witnesses.
A lower bound on the rank of each selected point prevents repeated use forever.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PytkeevSpace

variable {X : Type*} [TopologicalSpace X]

/-- A countable family of infinite subsets refining the neighbourhoods at
an external closure point gives disjoint finite blocks there. -/
theorem reznichenko [h : PytkeevSpace X] : ReznichenkoSpace X := by
  classical
  apply ReznichenkoSpace.of_pointFinite
  intro A x hc hn
  obtain ⟨S, hs, he⟩ := h.out A x hc hn
  let f (i k : ℕ) := ((hs i).2.natEmbedding _ k).val
  have hi (i) : (range (f i)).Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp ((hs i).2.natEmbedding _).injective)
  have hct := countable_iUnion fun i ↦ countable_range (f i)
  obtain ⟨r, hr⟩ := countable_iff_exists_injOn.mp hct
  have hpick (n i : ℕ) : ∃ y ∈ S i, n ≤ r y := by
    have hri : (r '' range (f i)).Infinite :=
      (hi i).image (hr.mono (subset_iUnion (fun k ↦ range (f k)) i))
    obtain ⟨_, ⟨_, ⟨k, rfl⟩, rfl⟩, hlt⟩ := hri.exists_notMem_finite (finite_Iio n)
    exact ⟨_, ((hs i).2.natEmbedding _ k).property, le_of_not_gt hlt⟩
  choose g hg hgr using hpick
  refine ⟨fun n ↦ g n '' Iic n, fun n ↦ ⟨(finite_Iic n).image _,
    image_subset_iff.mpr fun i _ ↦ (hs i).1 (hg n i)⟩, fun y ↦ ?_, fun U hu hx ↦ ?_⟩
  · filter_upwards [eventually_gt_atTop (r y)] with n hn
    rintro ⟨i, -, rfl⟩
    exact hn.not_ge (hgr n i)
  obtain ⟨i, hi⟩ := he U hu hx
  filter_upwards [eventually_ge_atTop i] with n hn
  exact ⟨_, mem_image_of_mem (g n) (show i ∈ Iic n from hn), hi (hg n i)⟩

end TopologyByExample.PytkeevSpace
