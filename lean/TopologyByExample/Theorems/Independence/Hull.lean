/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Small countably compact subspaces preserving intersections of closures

Choose cluster points for sequences and also common closure points for pairs of
sequences. Countable tightness promotes the latter condition to arbitrary sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

private theorem sequence_of_closure [CountablyTightSpace X] {x : X} {A : Set X}
    (hx : x ∈ closure A) : ∃ f : ℕ → X, range f ⊆ A ∧ x ∈ closure (range f) := by
  obtain ⟨C, hCA, hC, hxC⟩ := CountablyTightSpace.out A x hx
  obtain ⟨f, rfl⟩ := hC.exists_eq_range (closure_nonempty_iff.mp ⟨x, hxC⟩)
  exact ⟨f, hCA, hxC⟩

/-- Enlarge a nonempty set of size at most continuum inside its closure to a
countably compact subspace of the same size bound. The subspace meets every
nonempty intersection of closures of two of its subsets. -/
theorem exists_closure_hull [CountablyCompactSpace X] [CountablyTightSpace X]
    {D : Set X} (hne : D.Nonempty) (hc : #D ≤ 𝔠) :
    ∃ H : Set X, D ⊆ H ∧ H ⊆ closure D ∧ #H ≤ 𝔠 ∧ CountablyCompactSpace H ∧
      ∀ A ⊆ H, ∀ B ⊆ H, (closure A ∩ closure B).Nonempty →
        (H ∩ (closure A ∩ closure B)).Nonempty := by
  obtain ⟨x, hx⟩ := hne
  have cluster (s : ℕ → X) : ∃ y, MapClusterPt y atTop s := by
    obtain ⟨y, -, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt s
      (Eventually.of_forall fun _ ↦ trivial)
    exact ⟨y, hy⟩
  choose p hp using cluster
  let row (s : ℕ → X) (i : ℕ) := range fun n ↦ s (Nat.pair i n)
  let meet (s : ℕ → X) := closure (row s 0) ∩ closure (row s 1)
  have common (s : ℕ → X) : ∃ y, (meet s).Nonempty → y ∈ meet s := by
    by_cases h : (meet s).Nonempty
    · exact ⟨_, fun _ ↦ h.choose_spec⟩
    exact ⟨x, fun h' ↦ (h h').elim⟩
  choose q hq using common
  have h1 : (1 : Cardinal) ≤ 𝔠 := one_le_aleph0.trans aleph0_le_continuum
  obtain ⟨T, hxT, ht, hT⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0
    (fun s ↦ insert (p s) (insert (q s) D)) (fun _ ↦ mk_insert_le.trans <|
      add_le_of_le aleph0_le_continuum (mk_insert_le.trans <|
        add_le_of_le aleph0_le_continuum hc h1) h1) x
  let H := T ∩ closure D
  have hDT : D ⊆ T := fun _ hd ↦ hT (fun _ ↦ x) (fun _ ↦ hxT)
    (mem_insert_of_mem _ (mem_insert_of_mem _ hd))
  refine ⟨H, subset_inter hDT subset_closure, inter_subset_right,
    (mk_le_mk_of_subset inter_subset_left).trans ht, ?_, ?_⟩
  · refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
    let s := Subtype.val ∘ u
    have hpt : p s ∈ T := hT s (fun n ↦ (u n).property.1) (mem_insert _ _)
    have hpd : p s ∈ closure D := by
      refine mem_closure_iff.mpr fun U ho hu ↦ ?_
      obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp (hp s) U (ho.mem_nhds hu)).exists
      exact mem_closure_iff.mp (u n).property.2 U ho hn
    refine ⟨⟨p s, hpt, hpd⟩, trivial, IsInducing.subtypeVal.mapClusterPt_iff.mp ?_⟩
    rw [MapClusterPt, map_map]
    exact hp s
  rintro A ha B hb ⟨z, za, zb⟩
  obtain ⟨f, hf, hz⟩ := sequence_of_closure za
  obtain ⟨g, hg, hz'⟩ := sequence_of_closure zb
  let s (n : ℕ) := if n.unpair.1 = 0 then f n.unpair.2 else g n.unpair.2
  have he : meet s = closure (range f) ∩ closure (range g) := by
    simp [meet, row, s]
  have hs (n : ℕ) : s n ∈ T := by
    dsimp [s]
    split
    · exact (ha (hf (mem_range_self _))).1
    · exact (hb (hg (mem_range_self _))).1
  have hqt := hT s hs (mem_insert_of_mem _ (mem_insert (q s) D))
  have hqm : q s ∈ meet s := hq s (by rw [he]; exact ⟨z, hz, hz'⟩)
  rw [he] at hqm
  have hqa := closure_mono hf hqm.1
  exact ⟨q s, ⟨hqt, closure_minimal (ha.trans inter_subset_right) isClosed_closure hqa⟩,
    hqa, closure_mono hg hqm.2⟩

end TopologyByExample.Independence
