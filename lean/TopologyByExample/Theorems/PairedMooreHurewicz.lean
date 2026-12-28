/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczSelection
public import TopologyByExample.Spaces.PairedMoore
import all TopologyByExample.Spaces.PairedMoore

/-!
# Hurewicz selection on the sum of the shifted Moore spaces

Each summand is Lindelöf and has countable projections on countable
initial segments. For a sequence of open covers a single initial segment
suffices, so each round can cover more and more of its representatives.
Thus a Hurewicz space can fail to be ω-Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PairedMoore

open CoverGames SelectionPrinciples

private theorem eventual_copy (b : Bool) (U : ℕ → Set (Set Space))
    (hu : ∀ n, Legal .point (U n)) :
    ∃ F : ∀ n, Finset (U n), ∀ y : Copy b,
      ∀ᶠ n in atTop, ∃ i ∈ F n, (⟨b, y⟩ : Space) ∈ (i : Set Space) := by
  classical
  have := hereditarily_lindelof b
  have : Nonempty (Copy b) := ⟨⟨⊥⟩⟩
  choose V W a hv hw hx hsub using fun n ↦ refine_open b (U n) (hu n)
  choose p hp using fun n ↦ isLindelof_univ.indexed_countable_subcover (W n) (hw n)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx n x⟩)
  obtain ⟨δ, hd⟩ := OmegaOne.bddAbove_of_countable
    (countable_iUnion fun n ↦ countable_range fun i ↦ a n (p n i))
  obtain ⟨r, hr⟩ := representatives b δ
  choose j hj using fun n m ↦ mem_iUnion.mp (hp n (mem_univ (r m)))
  let v (n m : ℕ) : U n := ⟨V n (p n (j n m)), hv _ _⟩
  refine ⟨fun n ↦ (Finset.range (n + 1)).image (v n), fun y ↦ ?_⟩
  obtain ⟨m, hm⟩ := hr y
  filter_upwards [eventually_ge_atTop m] with n hn
  have hle : a n (p n (j n m)) ≤ δ := hd (mem_iUnion.mpr ⟨n, mem_range_self (j n m)⟩)
  exact ⟨v n m, Finset.mem_image_of_mem (v n) (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)),
    hsub _ _ _ (hj n m) y fun α hα ↦ (hm α (hα.trans hle)).symm⟩

/-- The sum of the two Moore spaces is Hurewicz despite failing ω-Lindelöfness. -/
theorem hurewicz : Hurewicz Space := by
  classical
  apply Hurewicz.of_select
  intro U hu
  have hl (n) : Legal .point (U n) := by
    refine ⟨(hu n).nonempty, (hu n).isOpen, by simp, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨V, hv, hx⟩ := (hu n).covers x
    exact ⟨V, hv, singleton_subset_iff.mpr hx⟩
  choose F hF using fun b ↦ eventual_copy b U hl
  refine ⟨fun n ↦ Finset.univ.biUnion fun b ↦ F b n, ?_⟩
  rintro ⟨b, y⟩
  filter_upwards [hF b y] with n ⟨i, hi, hx⟩
  exact ⟨i, Finset.mem_biUnion.mpr ⟨b, Finset.mem_univ _, hi⟩, hx⟩

/-- Each shifted copy is Hurewicz as a closed subspace of the sum. -/
theorem copy_hurewicz (b : Bool) : Hurewicz (Copy b) :=
  hurewicz.of_closedEmbedding (IsClosedEmbedding.sigmaMk (i := b))

end TopologyByExample.PairedMoore
