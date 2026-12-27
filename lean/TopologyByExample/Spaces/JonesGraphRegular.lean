/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphProtect
public import TopologyByExample.Spaces.JonesGraphSard

/-!
# Making every constrained cycle simple

A compactly supported perturbation moves every unmarked first
input. The quotient expressing the required amplitude has a regular
value arbitrarily near zero, giving simplicity at all these roots.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Draft (Frozen)

namespace Pattern

variable {G : Set Skew} {n : ℕ} (p : Pattern G n) (k : Bands n)
    {P : Set ℝ} {d : Draft} {U : Set Draft}

theorem free_simple (hp : P.Finite) (hu : U ∈ 𝓝 d) :
    ∃ e ∈ U, Frozen P d e ∧ ∀ u ∈ p.solutions k e, u 0 ∉ P → p.Simple e (u 0) := by
  obtain ⟨b, hb, hx⟩ := Pulse.marked k hp
  let f (x : ℝ) := p.required d x - d.axis x
  obtain ⟨t, ⟨e, he, ht⟩, hr⟩ := regular_value (f / b.f) (Draft.horizontal hu b)
  refine ⟨e, he, ht.frozen hb, fun u hs hn ↦ ?_⟩
  obtain ⟨ha, hm⟩ := hx u hs.1
  have hs' : p.Solves e u := hs.2
  have hz := hs'.local_required (e := d) fun i hi ↦ ht.agreeAt (hm i hi)
  have hc : f (u 0) = t * b.f (u 0) := by
    have h := hs'.root
    rw [hz.1, ht.axis] at h
    exact sub_eq_of_eq_add' h.symm
  have hf : HasDerivAt f ((p.required d).slope (u 0) - d.axis.slope (u 0)) (u 0) :=
    ((p.required d).hasDerivAt _).sub (d.axis.hasDerivAt _)
  have hd := (b.smooth.differentiable one_ne_zero (u 0)).hasDerivAt
  apply fun h ↦ regular_ratio hr hf hd (ha hn) hc ?_
  rw [ht.slope, hz.2] at h
  exact sub_eq_of_eq_add' h.symm

/-- The solutions in the box are simple and touch no mark unless fully marked. -/
def Regular (P : Set ℝ) (e : Draft) : Prop :=
  ∀ u ∈ p.solutions k e, p.Simple e (u 0) ∧ ((∀ i, u i ∈ P) ∨ ∀ i, u i ∉ P)

theorem regular_near (hp : P.Finite) (hu : U ∈ 𝓝 d) :
    ∃ e ∈ U, Frozen P d e ∧ p.Regular k P e := by
  obtain ⟨f, hf, hz, hs⟩ := p.protect_all k hp d
    (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hu))
  obtain ⟨e, ⟨he, ht⟩, ha, hb⟩ := p.free_simple k hp
    (inter_mem (mem_interior_iff_mem_nhds.mp hf) hs)
  refine ⟨e, he, hz.trans ha, fun u hu ↦ ?_⟩
  by_cases hm : ∀ i, u i ∉ P
  · exact ⟨hb _ hu (hm 0), Or.inr hm⟩
  push Not at hm
  obtain ⟨i, hi⟩ := hm
  obtain ⟨hw, hx⟩ := ht ha u hu i hi
  exact ⟨hx, Or.inl hw⟩

end Pattern

end TopologyByExample.JonesGraph
