/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Transporting the promises

A cut in the enlarged support either agrees on the old support with a cut at an
old point or lies beyond that support. This gives the transfer principle used at
successor and limit stages alike.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {A B K C r v y d b u e : ZFSet.{u}}

theorem first_cut (hk : K.IsOrdinal) (ha : A ⊆ K) (hd : d.IsOrdinal)
    (ht : ¬ A ⊆ d) : ∃ x ∈ A, d ⊆ x ∧ ∀ j ∈ A, j ∈ x → j ∈ d := by
  have ex : ∃ x ∈ A, x ∉ d := by
    by_contra! h
    exact ht fun _ hx ↦ h _ hx
  obtain ⟨x, hx⟩ := ex
  suffices ∀ z : ZFSet.{u}, z ∈ A ∧ z ∉ d →
      ∃ x ∈ A, d ⊆ x ∧ ∀ j ∈ A, j ∈ x → j ∈ d from this x hx
  intro z
  refine ZFSet.inductionOn z fun z ih hz ↦ ?_
  by_cases h : ∃ j ∈ A, j ∈ z ∧ j ∉ d
  · obtain ⟨j, hj, hjz, hjd⟩ := h
    exact ih j hjz ⟨hj, hjd⟩
  exact ⟨z, hz.1, ((hk.mem (ha hz.1)).notMem_iff_subset hd).mp hz.2,
    fun j hj hjz ↦ Classical.byContradiction fun hjd ↦ h ⟨j, hj, hjz, hjd⟩⟩

theorem Fits.prefix (h : Fits d r e u) (he : EqOn (bits d) v r) : Fits d v e u :=
  fun _ hb ↦ ⟨fun hd ↦ (he _ hd).trans ((h _ hb).1 hd), (h _ hb).2⟩

theorem Hits.fits (hu : Hits r u) (h : left u ⊆ bits d) : Fits d r e u :=
  fun _ hb ↦ ⟨fun _ ↦ hu _ hb, fun hn ↦ (hn (h hb)).elim⟩

theorem Fits.hits (h : Fits d r e u) (hu : left u ⊆ bits d) : Hits r u :=
  fun _ hb ↦ (h _ hb).1 (hu hb)

theorem Sound.at_cut (h : Sound M A y r C) (hk : K.IsOrdinal)
    (ha : A ∈ M) (hs : A ⊆ K) (hc : C ⊆ tests M A) (hd : d.IsOrdinal)
    (hy : y.IsOrdinal) (hyA : y ∈ A ∨ A ⊆ y) (hdy : d ⊆ y) (he : e ∈ tests M A) :
    ∃ u ∈ C, Fits d r e u := by
  by_cases ht : A ⊆ d
  · obtain ⟨u, hu, hv⟩ := h.1
    exact ⟨u, hu, hv.fits ((test_sub ha (hc hu)).trans (bits_mono ht))⟩
  obtain ⟨x, hx, hdx, hcut⟩ := first_cut hk hs hd ht
  have hxy : x ⊆ y := by
    rcases hyA with hyA | hyA
    · exact (hy.notMem_iff_subset (hk.mem (hs hx))).mp
        fun he ↦ mem_irrefl _ (hdy (hcut _ hyA he))
    exact hy.subset_of_mem (hyA hx)
  obtain ⟨u, hu, hfit⟩ := h.2 _ hx hxy _ he
  refine ⟨u, hu, fun b hb ↦ ⟨fun hbd ↦ (hfit b hb).1 (bits_mono hdx hbd),
      fun hbd ↦ (hfit b hb).2 ?_⟩⟩
  obtain ⟨j, hj, n, hn, rfl⟩ := mem_prod.mp (test_sub ha (hc hu) hb)
  exact fun he ↦ hbd (pair_mem_bits.mpr ⟨hcut _ hj (pair_mem_bits.mp he).1, hn⟩)

theorem Sound.lift (h : Sound M A y r C) (hk : K.IsOrdinal)
    (ha : A ∈ M) (hb : B ∈ M) (hs : A ⊆ K) (ht : B ⊆ K)
    (hc : C ⊆ tests M A) (hy : y.IsOrdinal) (hyA : y ∈ A ∨ A ⊆ y) (hz : b ⊆ y)
    (hr : EqOn (bits A) v r) : Sound M B b v C := by
  constructor
  · obtain ⟨u, hu, hv⟩ := h.1
    exact ⟨u, hu, hv.of_eq (hr.mono (test_sub ha (hc hu)))⟩
  intro d hd hd' e he
  have hres {s} (h : s ∈ finSubsetsIn M (bits B)) :
      s ∩ bits A ∈ finSubsetsIn M (bits A) :=
    mem_finSubsetsIn_of_finite (bits_mem ha)
      ((finite_of_mem_finSubsetsIn (bits_mem hb) h).subset fun _ hm ↦ (mem_inter.mp hm).1)
      (fun _ hm ↦ (mem_inter.mp hm).2)
  obtain ⟨u, hu, hv⟩ := h.at_cut hk ha hs hc (hk.mem (ht hd)) hy hyA (hd'.trans hz)
    (e := pair (left e ∩ bits A) (right e ∩ bits A))
    (pair_mem_prod.mpr ⟨hres (test_parts he).1, hres (test_parts he).2⟩)
  refine ⟨u, hu, fun i hi ↦ ?_⟩
  have hiA := test_sub ha (hc hu) hi
  have hx := hv _ hi
  rw [left_pair, right_pair] at hx
  exact ⟨fun hid ↦ (hr _ hiA).trans (hx.1 hid), fun hid hie ↦
    (show i ∈ right e ↔ i ∈ right e ∩ bits A from
      ⟨fun h ↦ mem_inter.mpr ⟨h, hiA⟩, fun h ↦ (mem_inter.mp h).1⟩).trans
        (hx.2 hid (mem_inter.mpr ⟨hie, hiA⟩))⟩

end TopologyByExample.Forcing.CoverRows
