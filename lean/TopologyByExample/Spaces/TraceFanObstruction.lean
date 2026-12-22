/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceFanSpace
public import TopologyByExample.Theorems.CompactTraceDichotomy

/-!
# Failure of the P-ideal property in the fan

An upper bound modulo finite for the rows would contain a tail of
every row. The height condition places infinitely many points of a
single generator in these tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TraceFan

open CoverGames

variable {A : I → Set Y}

/-- Every row of the fan is compact-finite. -/
theorem row_compactFinite (h : Good A) (n : ℕ) :
    pt A '' {p : Y | p.1 = n} ∈ compactFinite (Point A) := by
  apply (finite_visits_iff h _).mpr
  intro i
  exact (h.rows i n).subset fun _ hx ↦ ⟨hx.2, hx.1⟩

/-- The rows have no compact-finite upper bound modulo finite sets. -/
theorem not_directed (h : Good A) : ¬ DirectedModFinite (compactFinite (Point A)) := by
  intro hp
  obtain ⟨D, hd, hrows⟩ := hp _ (row_compactFinite h)
  let B := pt A ⁻¹' D
  have hb : Orth A B := (finite_visits_iff h B).mp
    fun K hk ↦ (hd K hk).subset (inter_subset_inter_left _ (image_preimage_subset _ _))
  have bound (n : ℕ) : ∃ m : ℕ, ∀ p : Y, p.1 = n → m ≤ p.2 → p ∈ B := by
    have ht := (hrows n).preimage (pt_injective A).injOn
    obtain ⟨k, hk⟩ := (ht.image Prod.snd).bddAbove
    refine ⟨k + 1, fun p hp' hge ↦ ?_⟩
    by_contra hn
    exact Nat.not_succ_le_self k (hge.trans (hk
      (mem_image_of_mem _ (show pt A p ∈ pt A '' {p : Y | p.1 = n} \ D from
        ⟨mem_image_of_mem _ hp', hn⟩))))
  choose g hg using bound
  obtain ⟨i, hi⟩ := h.high g
  exact hi ((hb i).subset fun p hx ↦ ⟨hg _ p rfl hx.2, hx.1⟩)

/-- A cofinal sequence of compact sets would bound the rows modulo finite. -/
theorem not_hemicompact (h : Good A) : ¬ CompactTests.Hemicompact (Point A) := by
  intro hh
  obtain ⟨K, hk, hc⟩ := hh.out
  apply not_directed h
  apply compactFinite.directed_of_countablyGenerated
  intro f
  refine ⟨fun n ↦ f ⁻¹' K n, fun n ↦ ⟨_, hk n, image_preimage_subset _ _⟩, ?_⟩
  rintro s ⟨C, hC, hs⟩
  obtain ⟨n, hn⟩ := hc C hC
  exact ⟨n, image_subset_iff.mp (hs.trans hn)⟩

end TopologyByExample.TraceFan
