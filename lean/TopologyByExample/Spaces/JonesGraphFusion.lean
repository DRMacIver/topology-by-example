/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSchedule

/-!
# The graph and draft at the end of a matching run

The reserves force convergence of the drafts. Every designated pair
survives, and every graph point appears as both a source and a target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Draft (Frozen)

namespace Move

/-- The union of the graphs appearing during the construction. -/
def graph {a : Frame} (s : ℕ → Move a) : Set Plane := ⋃ i, (s i).r.graph

namespace Run

variable {a : Frame} {J : Jobs} {s : ℕ → Move a}

theorem stable (h : Run J s) : Stable a.maps (graph s) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x hx y hy he
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact (s (max i j)).r.stable.single
      ((h.mono (le_max_left i j)).1.1 hi) ((h.mono (le_max_right i j)).1.1 hj) he
  · intro g hg x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i, (s i).r.stable.maps g hg x hi⟩
  intro g hg x hx
  exact (s 0).r.stable.safe g hg x
    (fun hm ↦ hx (domain_mono (subset_iUnion (fun j ↦ (s j).r.graph) 0) hm))

theorem limit (h : Run J s) :
    ∃ d : Draft, ∀ n, d ∈ (s n).U ∧ Frozen (s n).r.marks (s n).r.d d := by
  obtain ⟨d, hd⟩ := control.limit (fun n ↦ (s n).r.d)
    (fun n m hm ↦ h.shrinks n ((h.mono hm).2 (mem_of_mem_nhds (s m).near)))
  refine ⟨d, fun n ↦ ⟨?_, ?_⟩⟩
  · exact (s n).closed.mem_of_tendsto hd
      ((eventually_ge_atTop n).mono fun m hm ↦ (h.mono hm).2 (mem_of_mem_nhds (s m).near))
  exact Frozen.limit ((eventually_ge_atTop n).mono fun _ hm ↦ (h.mono hm).1.2.2) hd

theorem pairs (h : Run J s) {d : Draft}
    (hf : ∀ n, Frozen (s n).r.marks (s n).r.d d) (p : Plane) (hp : p ∈ graph s) :
    (d.skew p ∈ graph s ∧ (p ∈ a.D.val ↔ d.skew p ∈ a.E.val)) ∧
      ∃ x ∈ graph s, d.skew x = p := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  obtain ⟨n, hm, x, hx, hmx, he⟩ := h.covers i p hi
  refine ⟨?_, x, mem_iUnion.mpr ⟨n, hx⟩, ((hf n).action hmx).symm.trans he⟩
  obtain ⟨z, hz, ht, hr, he'⟩ := (s n).r.tagged _ hm
  have eq : z = p := h.stable.single (mem_iUnion.mpr ⟨n, hz⟩) hp ht
  subst z
  rw [← (hf n).action hm]
  exact ⟨mem_iUnion.mpr ⟨n, hr⟩, he'⟩

end Run

end Move

/-- The data needed to adjoin a matching transformation, apart from
checking the stabilizers in the enlarged group. -/
structure Finished (a : Frame) (J : Jobs) (S : Set Plane) (d : Draft) : Prop where
  stable : Stable a.maps S
  countable : S.Countable
  forward : ∀ x ∈ S, d.skew x ∈ S
  back : ∀ y ∈ S, d.skew.symm y ∈ S
  matches_sets : d.skew '' a.D.val = a.E.val
  secured : ∀ n, ∃ P ⊆ domain S, J n P d

theorem finish {a : Frame} {J : Jobs} (h : Available a J) (r : Room a) :
    ∃ S ⊇ r.graph, ∃ d, Finished a J S d := by
  obtain ⟨s, hs, hr⟩ := Move.run_exists h r
  obtain ⟨d, hd⟩ := hr.limit
  have hp := hr.pairs (fun n ↦ (hd n).2)
  have hu (i : ℕ) : (s i).r.graph ⊆ Move.graph s :=
    subset_iUnion (fun j ↦ (s j).r.graph) i
  have ht : r.graph ⊆ Move.graph s := hs ▸ hu 0
  refine ⟨_, ht, d, hr.stable, countable_iUnion (fun i ↦ (s i).r.countable),
    fun x hx ↦ (hp x hx).1.1, ?_, ?_, ?_⟩
  · intro y hy
    obtain ⟨x, hx, rfl⟩ := (hp y hy).2
    rwa [Skew.symm_apply_apply]
  · ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact (hp x (ht (r.source hx))).1.2.mp hx
    intro hy
    obtain ⟨x, hx, rfl⟩ := (hp y (ht (r.target hy))).2
    exact ⟨x, (hp x hx).1.2.mpr hy, rfl⟩
  intro n
  exact ⟨_, (s (n + 1)).r.marked.trans (domain_mono (hu _)),
    hr.protects n d (hd _).1 (hd _).2⟩

end TopologyByExample.JonesGraph
