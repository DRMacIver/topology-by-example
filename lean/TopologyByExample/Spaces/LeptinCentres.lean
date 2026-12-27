/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinPatterns
public import TopologyByExample.Spaces.LeptinStopping
public import TopologyByExample.Spaces.RankedPCountable

/-!
# Disjoint neighbourhood assignments on every countable power

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {I J : Type}

/-- A prefix of the masked array records the designated cells in those rows. -/
theorem pattern_eq {S : Set (J × I)} {R : Finset J} {x y : Power I J} :
    pattern (mask S x) R = pattern (mask S y) R ↔
      ∀ j ∈ R, ∀ i, (j, i) ∈ S → (i ∈ (x j).val ↔ i ∈ (y j).val) := by
  constructor
  · intro h j hj i hi
    have he := Set.ext_iff.mp h (j, i)
    exact ⟨fun hx ↦ (he.mp ⟨hj, hx, hi⟩).2.1, fun hy ↦ (he.mpr ⟨hj, hy, hi⟩).2.1⟩
  rintro h
  apply Set.ext
  rintro ⟨j, i⟩
  exact ⟨fun p ↦ ⟨p.1, (h _ p.1 _ p.2.2).mp p.2.1, p.2.2⟩,
    fun p ↦ ⟨p.1, (h _ p.1 _ p.2.2).mpr p.2.1, p.2.2⟩⟩

theorem centres [Countable J] : Centres (Power I J) := by
  classical
  have : Nonempty (Power I J) := ⟨fun _ ↦ ⟨∅, finite_empty⟩⟩
  intro U hu
  choose R L hc hs using fun x ↦ small ((hu x).2.mem_nhds (hu x).1)
  obtain ⟨P, hm, hp⟩ := prefixes J
  let good (n : ℕ) (T : Set (J × I)) := ∃ y, R y ⊆ P n ∧ pattern y (P n) = T
  choose! p hr ht using fun n T (h : good n T) ↦ h
  let f (n) (T) := (Set.univ : Set J) ×ˢ L (p n T)
  obtain ⟨S, hS, hcl⟩ := close f (fun n T ↦ countable_univ.prod (hc _))
  let a (n : ℕ) (x : Power I J) := pattern (mask S x) (P n)
  apply stopping U a
  · exact fun m n h x y e ↦ pattern_eq.mpr fun j hj ↦ pattern_eq.mp e j (hm h hj)
  · intro n x
    have hw := (window_open x (P n) (hS.image Prod.snd)).mem_nhds mem_window
    exact mem_of_superset hw fun y hy ↦
      pattern_eq.mpr fun j hj i hi ↦ hy j hj i ⟨(j, i), hi, rfl⟩
  intro x
  obtain ⟨n, hn⟩ := hp (R (mask S x))
  let T := a n x
  have hg : good n T := ⟨mask S x, hn, rfl⟩
  have hT : T ⊆ S := fun _ ht' ↦ ht'.2.2
  let y := p n T
  have hd := hcl n T (pattern_finite _ _) hT
  have he (j) (hj : j ∈ P n) (i) (hi : (j, i) ∈ S) : i ∈ (y j).val ↔ i ∈ (x j).val := by
    have h := Set.ext_iff.mp (ht n T hg) (j, i)
    exact ⟨fun hy ↦ (h.mp ⟨hj, hy⟩).2.1, fun hx ↦ (h.mpr ⟨hj, hx, hi⟩).2⟩
  refine ⟨n, y, pattern_eq.mpr he, fun z hz ↦ hs y ?_⟩
  intro j hj i hi
  have hj' := hr n T hg hj
  have hi' : (j, i) ∈ S := hd ⟨mem_univ _, hi⟩
  exact (pattern_eq.mp hz j hj' i hi').trans (he _ hj' _ hi').symm

theorem d_space [Countable J] : VanDouwenDSpace (Power I J) := centres.isD

theorem ultra [Countable J] : UltraparacompactSpace (Power I J) := centres.ultra

end TopologyByExample.Leptin
