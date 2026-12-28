/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderHeights
public import TopologyByExample.Theorems.CompactOuterCharacter

/-!
# Compact sets in the ladder height space

The countable ordinals closed under the row bounds of a compact subspace
supply arbitrarily late ladders whose closed tails it misses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.LadderHeights

private theorem row_bound {K : Set Point} (hk : IsCompact K) (r : OmegaOne) :
    ∃ a : OmegaOne, ∀ x ∈ K, x.row = r → x.ht ≤ a := by
  let U (a : OmegaOne) := {x : Point | x.row = r → x.ht ≤ a}
  have ho (a : OmegaOne) : IsOpen (U a) := by
    refine ⟨fun x y hx he hl h ↦ hl.trans (hx (he.symm.trans h)), fun _ _ ↦
      ⟨{r}, ∅, finite_singleton _, finite_empty, by simp, fun y hy ↦ ?_⟩⟩
    exact .inl (by_contra fun hn ↦ hy (fun h ↦ (hn h).elim))
  have hc : K ⊆ ⋃ a, U a := fun x _ ↦ mem_iUnion.mpr ⟨x.ht, fun _ ↦ le_rfl⟩
  have hm : Monotone U := fun _ _ h _ hx he ↦ (hx he).trans h
  obtain ⟨a, ha⟩ := hk.elim_directed_cover _ ho hc hm.directed_le
  exact ⟨a, fun _ hx ↦ ha hx⟩

private theorem missed_above {K : Set Point} (hk : IsCompact K) (a : OmegaOne) :
    ∃ δ > a, (ladder δ).Infinite ∧ K ⊆ (tail δ)ᶜ := by
  choose g hg using row_bound hk
  have step (β : OmegaOne) : ∃ γ > β, ∀ r ≤ β, g r < γ := by
    obtain ⟨t, ht⟩ := OmegaOne.bddAbove_of_countable ((OmegaOne.countable_Iic β).image g)
    obtain ⟨γ, hγ⟩ := exists_gt (max β t)
    exact ⟨γ, (le_max_left _ _).trans_lt hγ, fun r hr ↦
      (ht (mem_image_of_mem g (mem_Iic.mpr hr))).trans_lt ((le_max_right _ _).trans_lt hγ)⟩
  choose f hf hm using step
  let u : ℕ → OmegaOne := Nat.rec a fun _ ↦ f
  have hu : StrictMono u := strictMono_nat_of_lt_succ fun n ↦ hf (u n)
  let δ := ⨆ n, u n
  have hb := OmegaOne.bddAbove_of_countable (countable_range u)
  have hl : (ladder δ).Infinite := ladder_infinite
    ⟨range u, StationaryPsi.isLadderRange hu.monotone
      (fun n ↦ ⟨n + 1, hu (Nat.lt_succ_self _)⟩), infinite_range_of_injective hu.injective⟩
  refine ⟨δ, (hf a).trans_le (le_ciSup hb 1), hl, fun x hx ht ↦ ?_⟩
  obtain ⟨n, hn⟩ := (lt_ciSup_iff hb).mp (show x.row < δ from (isLadder δ).1 ht.1)
  exact ht.2.not_gt (((hg x.row x hx rfl).trans_lt (hm (u n) x.row hn.le)).trans_le
    (le_ciSup hb (n + 1)))

/-- No nonempty compact set has countable outer character. -/
theorem noCompactCharacter : ¬HasCompactSetOfCountableCharacter Point := by
  rintro ⟨K, ⟨x, hx⟩, hk, hb⟩
  obtain ⟨U, ho, hbase⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose R B hr hf _ hsub using fun n ↦ (ho n).1.2 x ((ho n).2 hx)
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion fun n ↦ (hf n).countable)
  obtain ⟨δ, hδ, hi, hs⟩ := missed_above hk a
  obtain ⟨n, -, hu⟩ := hbase.toHasBasis.mem_iff.mp
    ((isClosed_tail δ).isOpen_compl.mem_nhdsSet.mpr hs)
  have hn : δ ∉ B n := fun h ↦ hδ.not_ge (ha (mem_iUnion.mpr ⟨n, h⟩))
  refine hi ((finite_missed (hr n) (hf n) (hsub n) hn).subset ?_)
  intro r h
  have ht : (⟨r, δ⟩ : Point) ∈ tail δ := ⟨h, le_rfl⟩
  exact ⟨⟨r, δ⟩, ⟨ht, fun h ↦ hu h ht⟩, rfl⟩

end TopologyByExample.LadderHeights
