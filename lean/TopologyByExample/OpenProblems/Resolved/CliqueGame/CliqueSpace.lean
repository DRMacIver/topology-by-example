/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CliqueGame.CliqueBlocks

/-!
# Local compactness and separation for the space of cliques

Every point of the space has a compact open neighbourhood, and distinct
branch points can be separated by taking tails above a disagreement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CliqueSpace

open Point

theorem disjoint_row_tail (n : ℕ) (x : Branch) :
    Disjoint (range (low n)) (tail x (n+1)) := by
  apply disjoint_left.mpr
  rintro _ ⟨s, rfl⟩ h
  exact Nat.not_succ_le_self n h.1

instance : T2Space Point := by
  constructor
  rintro (⟨n, s⟩ | ⟨x⟩) (⟨m, t⟩ | ⟨y⟩) h
  · by_cases he : n = m
    · subst m
      obtain ⟨U, V, hu, hv, hs, ht, hd⟩ :=
        t2_separation (show s ≠ t from fun hh ↦ h (hh ▸ rfl))
      refine ⟨_, _, low_open n _ hu, low_open n _ hv, mem_image_of_mem _ hs,
        mem_image_of_mem _ ht, ?_⟩
      apply disjoint_left.mpr
      rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
      obtain rfl : b = a := by simpa using hab
      exact disjoint_left.mp hd ha hb
    · refine ⟨_, _, row_open n, row_open m, mem_range_self _, mem_range_self _, ?_⟩
      apply disjoint_left.mpr
      rintro _ ⟨a, rfl⟩ ⟨b, hab⟩
      simp [Ne.symm he] at hab
  · exact ⟨_, _, row_open n, tail_open y (n+1), mem_range_self s, rfl, disjoint_row_tail n y⟩
  · exact ⟨_, _, tail_open x (m+1), row_open m, rfl, mem_range_self t, (disjoint_row_tail m x).symm⟩
  · have hne : x ≠ y := fun hh ↦ h (congrArg tip hh)
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    refine ⟨_, _, tail_open x (i+1), tail_open y (i+1), rfl, rfl, disjoint_left.mpr ?_⟩
    rintro (⟨n, s⟩ | ⟨z⟩) ha hb
    · exact hi ((s.property x y ha.2 hb.2 hne).1 i ha.1)
    · exact hne ((show z = x from ha).symm.trans hb)

/-- The compact neighbourhood assigned to each point. -/
def cover : Point → Set Point
  | .low n _ => range (low n)
  | .tip x => tail x 0

theorem cover_open (p : Point) : IsOpen (cover p) := by
  cases p with
  | low n _ => exact row_open n
  | tip x => exact tail_open x 0

theorem cover_mem (p : Point) : p ∈ cover p := by
  cases p with
  | low n s => exact mem_range_self s
  | tip x => rfl

theorem cover_compact (p : Point) : IsCompact (cover p) := by
  cases p with
  | low n _ => exact row_compact n
  | tip x => exact tower_compact x

instance : WeaklyLocallyCompactSpace Point where
  exists_compact_mem_nhds p :=
    ⟨cover p, cover_compact p, (cover_open p).mem_nhds (cover_mem p)⟩

theorem tip_cover {x : Branch} {p : Point} (h : tip x ∈ cover p) : p = tip x := by
  cases p with
  | low n _ => simp [cover] at h
  | tip y => exact congrArg tip (show x = y from h).symm

theorem compact_covered {K : Set Point} (hk : IsCompact K) :
    ∃ F : Finset Point, K ⊆ ⋃ p ∈ F, cover p :=
  hk.elim_finite_subcover cover cover_open fun x _ ↦ mem_iUnion.mpr ⟨x, cover_mem x⟩

theorem not_compact : ¬ CompactSpace Point := by
  intro h
  obtain ⟨F, hf⟩ := compact_covered (isCompact_univ (X := Point))
  have hr : (range tip).Infinite := infinite_range_of_injective
    (show Injective tip from fun _ _ he ↦ tip.inj he)
  apply hr
  refine F.finite_toSet.subset ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp (hf (mem_univ (tip x)))
  exact tip_cover h ▸ hp

end TopologyByExample.OpenProblems.Resolved.CliqueSpace
