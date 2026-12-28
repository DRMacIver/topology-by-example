/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UncountableLeftRays
public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.PointGames

/-!
# Countable intersections in the uncountable cofinite sum of left rays

Countably many nonempty open sets share a whole row. This gives a
winning strategy in the strong Choquet game, but prevents any nonempty
compact set from having countable character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UncountableLeftRays

private theorem shared_row {U : ℕ → Set Space}
    (ho : ∀ n, IsOpen (U n)) (hne : ∀ n, (U n).Nonempty) :
    ∃ i, ∀ n, ∀ a, Space.mk i a ∈ U n := by
  choose F hf h using fun n ↦ (ho n).2 (hne n)
  have hc : (⋃ n, F n).Countable := countable_iUnion fun n ↦ (hf n).countable
  have hex : ∃ i, i ∉ ⋃ n, F n := by
    by_contra! h
    exact not_countable_univ (hc.mono fun i _ ↦ h i)
  obtain ⟨i, hi⟩ := hex
  exact ⟨i, fun n ↦ h n i (fun hm ↦ hi (mem_iUnion.mpr ⟨n, hm⟩))⟩

/-- Copying the previous move always suffices. -/
theorem stronglyChoquet : StronglyChoquetSpace Space := by
  refine StronglyChoquetSpace.tactic (fun _ _ U V ↦ V = U)
    (fun _ _ U hu ↦ ⟨U, hu, Subset.rfl, rfl⟩) fun x U hu _ _ ↦ ?_
  obtain ⟨i, hi⟩ := shared_row (U := fun n ↦ interior (U n)) (fun _ ↦ isOpen_interior)
    fun n ↦ ⟨x n, mem_interior_iff_mem_nhds.mpr (hu n)⟩
  exact ⟨⟨i, ⊥⟩, fun n ↦ interior_subset (hi n _)⟩

/-- Every countable family of open neighbourhoods leaves a row
where a further restriction is possible. -/
theorem noCompactCharacter : ¬HasCompactSetOfCountableCharacter Space := by
  rintro ⟨K, hn, hk, hb⟩
  obtain ⟨U, ho, hbase⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  obtain ⟨i, hi⟩ := shared_row (U := U) (fun n ↦ (ho n).1) fun n ↦ hn.mono (ho n).2
  have hc := (row_closed i).isCompact_preimage hk
  have hu (a : LeftRay) : IsOpen (Iic a) :=
    Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic a)
  obtain ⟨a, ha⟩ := hc.elim_directed_cover Iic hu
    (fun y _ ↦ mem_iUnion.mpr ⟨y, self_mem_Iic⟩) (monotone_Iic.directed_le)
  let V := (Space.mk i '' (Iic a)ᶜ)ᶜ
  have hv : IsOpen V := ((row_closed i).isClosedMap _ (hu a).isClosed_compl).isOpen_compl
  have hs : K ⊆ V := by
    rintro _ hk ⟨b, hb, rfl⟩
    exact hb (ha hk)
  obtain ⟨n, -, hm⟩ := hbase.toHasBasis.mem_iff.mp (hv.mem_nhdsSet.mpr hs)
  obtain ⟨b, hb⟩ := exists_gt a
  exact hm (hi n b) ⟨b, hb.not_ge, rfl⟩

end TopologyByExample.UncountableLeftRays
