/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSecure

/-!
# Meeting a complete cycle requirement

First make all the constrained solutions simple. Secure a marked
cycle in each of their windows. Any nearby constrained solution
then has a marked first input by uniqueness on that window.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Draft (Frozen)

namespace Room

variable {a : Frame} {n : ℕ} {p : Pattern a.maps n} {k : Bands n}

theorem regularize (r : Room a) (p : Pattern a.maps n) (k : Bands n)
    {U : Set Draft} (hU : U ∈ 𝓝 r.d) :
    ∃ s, r ≤ s ∧ s.d ∈ U ∧ p.Regular k s.marks s.d := by
  obtain ⟨d, hd, hf, hr⟩ := p.regular_near k r.finite hU
  exact ⟨{ r with d := d, tagged := carry (r := r) Subset.rfl hf },
    ⟨Subset.rfl, Subset.rfl, hf⟩, hd, hr⟩

theorem box_job (r : Room a) (h : p.Regular k r.marks r.d)
    {U : Set Draft} (hU : U ∈ 𝓝 r.d) :
    ∃ s, r ≤ s ∧ s.d ∈ U ∧ ∀ᶠ e in 𝓝 s.d, Frozen s.marks s.d e →
      ∀ u ∈ p.solutions k e, u 0 ∈ s.marks := by
  let I := ↥(p.solutions k r.d)
  have : Finite I := (Pattern.finite_solutions (fun u hu ↦ (h u hu).1)).to_subtype
  choose O ho hx ht using fun i : I ↦ (h i.val i.property).1.window
  have hc := Pattern.cover_near (p := p) (k := k) (d := r.d) (isOpen_iUnion ho)
    (fun u hu ↦ mem_iUnion.mpr ⟨⟨u, hu⟩, hx _⟩)
  have hw : ∀ᶠ e in 𝓝 r.d, ∀ i, p.UniqueOn e (O i) := eventually_all.mpr ht
  have hd (i j : I) (x y) (he : i.val x = j.val y) : i = j :=
    Subtype.ext (Pattern.different_inputs i.property j.property he)
  have hs := inter_mem hU (inter_mem hc hw)
  obtain ⟨s, hrs, hv, hm⟩ := secure (p := p) (u := fun i : I ↦ i.val)
    (fun i ↦ Bands.injective i.property.1) hd (fun i ↦ (ho i).mem_nhds (hx i))
    finite_univ r (fun i _ ↦ i.property.2) (fun i _ ↦ (h _ i.property).2)
    isOpen_interior (mem_interior_iff_mem_nhds.mpr hs)
  refine ⟨s, hrs, (interior_subset hv).1, ?_⟩
  filter_upwards [mem_interior_iff_mem_nhds.mp hv] with e he hf u hu
  obtain ⟨i, hi⟩ := mem_iUnion.mp (he.2.1 u hu)
  obtain ⟨v, hv', ho', hx'⟩ := hm i (mem_univ _)
  have heq := he.2.2 i _ hi _ ho' (Pattern.Solves.root hu.2) (hv'.freeze hf hx').root
  exact heq.symm ▸ hx' 0

end Room

end TopologyByExample.JonesGraph
