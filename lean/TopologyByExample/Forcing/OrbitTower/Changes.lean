/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Guard

/-!
# The promises represented by a tower label

A label records an old tower condition, a height and a finite change of
branch. If the height works for all the old promises, we translate them by
the recorded change. Otherwise the label has empty promises. The discarded
part of each acting change then fixes every promise, so the action on labels
induces the full translation on the promises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Tower MixedTower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A C T g d L β ξ : ZFSet.{u}}
  {u : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

/-- The translated promises on a positive label, provided the height is sufficient. -/
@[expose] def adjusted (A C β ξ d L : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun _ ↦ Clear A C β ξ L) (translate (apply A d) L)

theorem adjusted_of_clear (hc : Clear A C β ξ L) (d : ZFSet.{u}) :
    adjusted A C β ξ d L = translate (apply A d) L :=
  ZFSet.ext fun _ ↦ ZFSet.mem_sep.trans (and_iff_left hc)

theorem adjusted_of_not_clear (hc : ¬ Clear A C β ξ L) (d : ZFSet.{u}) :
    adjusted A C β ξ d L = ∅ :=
  (ZFSet.eq_empty _).mpr fun _ hx ↦ hc (ZFSet.mem_sep.mp hx).2

theorem active_fin (hg : g ∈ finSubsetsIn V (aleph1In V)) (C β ξ : ZFSet.{u}) :
    g \ (apply C β \ insert ξ ξ) ∈ finSubsetsIn V (aleph1In V) :=
  mem_finSubsetsIn_of_subset aleph1In_mem hg fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1

namespace Shifts

variable (hs : Shifts V A C u)
include hs

theorem adjusted_mem (hT : T ∈ V) (hd : d ∈ finSubsetsIn V (aleph1In V))
    (hl : L ∈ finSubsetsIn V (promises V T)) (β ξ : ZFSet.{u}) :
    adjusted A C β ξ d L ∈ finSubsetsIn V (promises V T) :=
  mem_finSubsetsIn_of_subset (promises_mem hT) (hs.translate_mem hT hd hl) ZFSet.sep_subset

theorem adjusted_low (ht : T ∈ V) (hd : d ∈ finSubsetsIn V (aleph1In V))
    (hl : L ∈ finSubsetsIn V (promises V T)) (hb : low L β = L) (ξ : ZFSet.{u}) :
    adjusted A C β ξ d L ∈ finSubsetsIn V (promises V T) ∧
      low (adjusted A C β ξ d L) β = adjusted A C β ξ d L := by
  refine ⟨hs.adjusted_mem ht hd hl β ξ, ?_⟩
  by_cases hc : Clear A C β ξ L
  · rw [adjusted_of_clear hc, ← translate_low, hb]
  rw [adjusted_of_not_clear hc]
  exact (ZFSet.eq_empty _).mpr fun x hx ↦ ZFSet.notMem_empty x (low_subset hx)

private theorem translate_active (hg : g ∈ finSubsetsIn V (aleph1In V))
    (hξ : ξ ∈ aleph1In V) (hl : L ⊆ promises V T) (hc : Clear A C β ξ L) :
    translate (apply A (g \ (apply C β \ insert ξ ξ))) L = translate (apply A g) L := by
  let k := g ∩ (apply C β \ insert ξ ξ)
  have hk : k ∈ finSubsetsIn V (aleph1In V) :=
    mem_finSubsetsIn_of_subset aleph1In_mem hg fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  have he : Orbit.add g k = g \ (apply C β \ insert ξ ξ) := by
    ext x
    simp only [k, Orbit.mem_add, ZFSet.mem_inter, ZFSet.mem_sdiff]
    tauto
  have hfix : translate (apply A k) L = L := by
    refine translate_fix hl fun p hp ↦ ?_
    obtain ⟨ζ, ν, i, hx, hi⟩ := mem_used.mp hp
    have hν := name_iff.mp (pair_mem_promises.mp (hl hx)).2.1
    refine hs.fixed k hk p (ZFSet.pair_mem_prod.mp (hν.2.1 hi)).2 fun δ hδ ↦ ?_
    obtain ⟨hδg, hδc⟩ := ZFSet.mem_inter.mp hδ
    obtain ⟨hδβ, hn⟩ := ZFSet.mem_sdiff.mp hδc
    refine hc δ hδβ ?_ p hp
    have hδw := subset_of_mem_finSubsetsIn aleph1In_mem hg hδg
    rcases (isOrdinal_aleph1In.mem hδw).mem_trichotomous (isOrdinal_aleph1In.mem hξ) with
      h | h | h
    · exact (hn (ZFSet.mem_insert_of_mem _ h)).elim
    · exact (hn (ZFSet.mem_insert_iff.mpr (.inl h))).elim
    exact h
  rw [← he, ← hs.translate_mul hg hk hl, hfix]

theorem adjusted_add (hg : g ∈ finSubsetsIn V (aleph1In V))
    (hd : d ∈ finSubsetsIn V (aleph1In V)) (hξ : ξ ∈ aleph1In V)
    (hl : L ⊆ promises V T) (β : ZFSet.{u}) :
    adjusted A C β ξ (Orbit.add d (g \ (apply C β \ insert ξ ξ))) L =
      translate (apply A g) (adjusted A C β ξ d L) := by
  by_cases hc : Clear A C β ξ L
  · rw [adjusted_of_clear hc, adjusted_of_clear hc,
      ← hs.translate_mul hd (active_fin hg C β ξ) hl, hs.translate_active hg hξ hl hc,
      hs.translate_mul hd hg hl, hs.translate_mul hg hd hl, Orbit.add_comm]
  rw [adjusted_of_not_clear hc, adjusted_of_not_clear hc, translate_empty]

end Shifts

end TopologyByExample.Forcing.OrbitTower
