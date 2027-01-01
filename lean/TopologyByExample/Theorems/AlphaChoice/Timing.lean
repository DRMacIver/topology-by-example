/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Static
public import TopologyByExample.Theorems.AlphaChoice.Tails
public import TopologyByExample.Theorems.AlphaCategory
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Ideals and ultrafilters as timing conditions

For tails, every proper ideal containing the finite sets and having the
Baire property gives the same answer. Requiring success in every free
ultrafilter is stronger precisely in the first gap. For point replies,
quantifying over either class gives α₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter TallIdeal MeasureTheory

namespace TopologyByExample.Alpha.Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {J : Set (Set ℕ)}

/-- The set of answered rows can avoid any given meagre family. -/
theorem staticTails_of_meagre (h : Selects .half x) (hm : IsMeagre (codes J)) :
    StaticTails x (· ∉ J) := by
  apply staticTails_iff.mpr
  intro s hs hd
  by_contra! hn
  exact half_iff_nonmeagre.mp h s hs hd (hm.mono fun _ hz ↦ hn _ hz)

/-- Replacing the finite sets by any ideal with the Baire property in
the timing condition for tails has no effect on the selection property. -/
theorem staticTails_ideal_iff (hj : Law J) (hb : BaireMeasurableSet (codes J)) :
    StaticTails x (· ∉ J) ↔ Selects .half x := by
  refine ⟨fun h ↦ staticTails_infinite.mp ?_,
    fun h ↦ staticTails_of_meagre h (isMeagre_of_ideal hj hb)⟩
  intro a hd
  obtain ⟨I, hi, he⟩ := h a hd
  exact ⟨I, fun hf ↦ hi (hj.finite hf), he⟩

/-- For point replies, success against every timing ideal with the Baire
property gives the same conclusion as requiring a reply on every turn. -/
theorem static_ideals_iff :
    (∀ J : Set (Set ℕ), Law J → BaireMeasurableSet (codes J) → Static x (· ∉ J)) ↔
      Selects .two x := by
  constructor
  · intro h
    apply two_iff_nonmeagre_hit.mpr
    intro s hs hd hm
    by_cases he : rowIdeal .hit x s = univ
    · exact rowIdeal.blocks_iff.mp (CoversBlocks.full he) hm
    have hj := rowIdeal.law hs (mt rowIdeal.full_iff.mpr he)
    obtain ⟨I, hi, hn⟩ := (static_iff hj.proper).mp
      (h _ hj hm.baireMeasurableSet) _ hs hd
    exact hn hi
  intro h J hj _
  exact (static_iff hj.proper).mpr fun s hs hd ↦
    ⟨univ, rowIdeal.full_iff.mp (two_iff_hit_full.mp h _ hs hd), hj.proper⟩

/-- A single free ultrafilter can exclude all members of a proper ideal. -/
theorem avoiding_ultrafilter (hj : Law J) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite ∧ ∀ I ∈ J, I ∉ p := by
  let l : Filter ℕ := {
    sets := {S | Sᶜ ∈ J}
    univ_sets := by change univᶜ ∈ J; rw [compl_univ]; exact hj.finite finite_empty
    sets_of_superset := fun h he ↦ hj.lower (compl_subset_compl.mpr he) h
    inter_sets := fun h k ↦ by
      change (_ ∩ _)ᶜ ∈ J
      rw [compl_inter]
      exact hj.union h k }
  have : l.NeBot := by
    refine ⟨fun h ↦ hj.proper ?_⟩
    have he : (∅ : Set ℕ)ᶜ ∈ J := empty_mem_iff_bot.mpr h
    rwa [compl_empty] at he
  let p := Ultrafilter.of l
  have hp : (p : Filter ℕ) ≤ l := Ultrafilter.of_le _
  refine ⟨p, hp.trans (fun _ h ↦ hj.finite (mem_cofinite.mp h)), fun I hi ↦ ?_⟩
  exact Ultrafilter.compl_mem_iff_notMem.mp (hp (show Iᶜ ∈ l from
    show Iᶜᶜ ∈ J by rwa [compl_compl]))

/-- Requiring tail selection along every free ultrafilter detects α₁. -/
theorem staticTails_ultrafilters_iff :
    (∀ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite → StaticTails x (· ∈ p)) ↔
      Selects .one x := by
  constructor
  · intro h
    apply one_iff_full.mpr
    intro s hs hd
    by_contra he
    obtain ⟨p, hp, hn⟩ := avoiding_ultrafilter (rowIdeal.law hs (mt rowIdeal.full_iff.mpr he))
    obtain ⟨I, hi, hm⟩ := staticTails_iff.mp (h p hp) _ hs hd
    exact hn I hi hm
  intro h p _
  exact staticTails_iff.mpr fun s hs hd ↦
    ⟨univ, rowIdeal.full_iff.mp (one_iff_full.mp h _ hs hd), univ_mem⟩

/-- Requiring point selection along every free ultrafilter detects α₂. -/
theorem static_ultrafilters_iff :
    (∀ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite → Static x (· ∈ p)) ↔
      Selects .two x := by
  constructor
  · intro h
    apply two_iff_hit_full.mpr
    intro s hs hd
    by_contra he
    obtain ⟨p, hp, hn⟩ := avoiding_ultrafilter (rowIdeal.law hs (mt rowIdeal.full_iff.mpr he))
    obtain ⟨I, hi, hm⟩ := (static_iff (P := (· ∈ p)) univ_mem).mp (h p hp) _ hs hd
    exact hn I hi hm
  intro h p _
  exact (static_iff (P := (· ∈ p)) univ_mem).mpr fun s hs hd ↦
    ⟨univ, rowIdeal.full_iff.mp (two_iff_hit_full.mp h _ hs hd), univ_mem⟩

end TopologyByExample.Alpha.Choice
