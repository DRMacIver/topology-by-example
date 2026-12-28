/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOrbitTraps
public import TopologyByExample.Theorems.ExpandingFrontiers
import Mathlib.Topology.Maps.Basic

/-!
# Persistence of bounded orbits

A compact region mapped into its interior by a positive iterate
continues to trap orbits after a small perturbation in a continuous
family. For a compact bounded-orbit locus with locally expanding
frontier every interior point admits such a trap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {P X : Type*} [TopologicalSpace P] [MetricSpace X] {F : P → X → X}
  {c : P} {x : X} {S : Set X} {n : ℕ}

/-- A continuous family of self-maps is jointly continuous after any
fixed number of iterations. -/
theorem continuous_iterate_family (hf : Continuous (uncurry F)) (m : ℕ) :
    Continuous (fun u : P × X ↦ (F u.1)^[m] u.2) := by
  induction m with
  | zero => exact continuous_snd
  | succ m ih =>
    simp only [iterate_succ_apply']
    exact hf.comp (continuous_fst.prodMk ih)

/-- The marked point and the map may both vary inside a compact trap. -/
theorem mem_interior_boundedOrbitSet_family_of_trap (hf : Continuous (uncurry F))
    (hn : 0 < n) (hs : IsCompact S) (hx : x ∈ interior S)
    (hm : MapsTo ((F c)^[n]) S (interior S)) :
    (c, x) ∈ interior {p : P × X | p.2 ∈ boundedOrbitSet (F p.1)} := by
  obtain ⟨U, V, hu, -, hc, hv, h⟩ := generalized_tube_lemma
    (isCompact_singleton (x := c)) hs
    ((isOpen_interior (s := S)).preimage (continuous_iterate_family hf n))
    (by rintro ⟨d, z⟩ ⟨hd, hz⟩; obtain rfl : d = c := hd; exact hm hz)
  refine interior_maximal (t := U ×ˢ interior S) ?_ (hu.prod isOpen_interior)
    ⟨hc rfl, hx⟩
  rintro ⟨d, z⟩ ⟨hd, hz⟩
  have hF : Continuous (F d) := hf.comp (continuous_const.prodMk continuous_id)
  exact subset_boundedOrbitSet_of_mapsTo_iterate hF hn hs
    (fun y hy ↦ interior_subset (h (a := (d, y)) ⟨hd, hv hy⟩)) (interior_subset hz)

/-- If one iterate is locally expanding on the frontier, every interior
point of the compact bounded-orbit locus is stable under simultaneous
perturbations of map and point. -/
theorem mem_interior_boundedOrbitSet_family_of_expansion (hf : Continuous (uncurry F))
    (ho : IsOpenMap ((F c)^[n])) (hn : 0 < n) (hk : IsCompact (boundedOrbitSet (F c)))
    (hx : x ∈ interior (boundedOrbitSet (F c)))
    (he : ∀ z ∈ frontier (boundedOrbitSet (F c)), ∃ U, IsOpen U ∧ z ∈ U ∧
      ∀ a ∈ U, ∀ b ∈ U, a ≠ b → dist a b < dist ((F c)^[n] a) ((F c)^[n] b)) :
    (c, x) ∈ interior {p : P × X | p.2 ∈ boundedOrbitSet (F p.1)} := by
  have hF : Continuous (F c) := hf.comp (continuous_const.prodMk continuous_id)
  obtain ⟨S, hs, ha, -, hm⟩ := exists_compact_trap_of_expanding_frontier
    (hF.iterate n) ho hk (Set.ext fun _ ↦ iterate_mem_boundedOrbitSet_iff n) he
    isCompact_singleton (singleton_subset_iff.mpr hx)
  exact mem_interior_boundedOrbitSet_family_of_trap hf hn hs (ha rfl) hm

end TopologyByExample
