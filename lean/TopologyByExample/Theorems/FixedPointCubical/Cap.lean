/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Carry
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The perturbed capped wall

The wall count is preserved under the motion because all active
coordinates are merely translated near the corresponding faces.
The separated levels carry the two prescribed orientations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}
  {σ τ : Signs} {V W C A D : Set X} {i j : Axis} {f g : Mask}
  {B E Q : Set X} {ρ : Signs} {p : Bits}

theorem Blend.transport (h : Blend π S T τ σ Q) (hp : Sheet π)
    (hu : Push π S T σ w) (hm : SmallMove π w K t) (hs : Q ⊆ interior K)
    (hc : Carry π S T τ σ (move π w t) ρ) (hx : x ∈ Q) :
    figure π (move π w t '' Q) (move π w t x) = figure π Q x ∧
    (∃ f : Mask, f.Inc (polar ρ (π (move π w t x))) ∧
      Model π (move π w t '' Q) (move π w t x) f.wall) ∧
    ∀ i, Active (figure π Q x) i →
      Level (π (move π w t x) i) ∧ x ∈ locus π S i ∪ locus π T i := by
  obtain ⟨f, p, hf, hg, ha⟩ := h.models x hx
  have he := hm.model hs h.compact hx hg (by
    intro i hi
    rcases ha i (Mask.active_wall.mp hi) with h' | h'
    · exact (hu.stationary h'.1).mono fun _ hy ↦ hy.trans (hu.zero h'.1).symm
    exact (hu.shifts h'.1).mono fun _ hy ↦ hy.trans (hu.shift h'.1).symm)
  rw [hg.test hp]
  refine ⟨he.test hp, ⟨_, hf.change ?_, he⟩, fun i hi ↦ ?_⟩
  · intro i hi
    rcases ha i hi with h' | h'
    · exact (hc.fixed i x h'.1).2.trans h'.2.symm
    exact (hc.moved i x h'.1).2.trans h'.2.symm
  rcases ha i (Mask.active_wall.mp hi) with h' | h'
  · exact ⟨(hc.fixed i x h'.1).1, Or.inl h'.1⟩
  exact ⟨(hc.moved i x h'.1).1, Or.inr h'.1⟩

theorem Blend.sphere (h : Blend π S T τ σ Q) (hp : Sheet π)
    (hu : Push π S T σ w) (hs : Orthogonal π S) (ht : Orthogonal π T)
    (hi : ∀ i, InjOn π (locus π S i)) (hj : ∀ i, InjOn π (locus π T i)) :
    ∀ᶠ t in fine, Sphere π (move π w t '' Q) := by
  obtain ⟨K, hk, hh⟩ := hp.padding h.compact
  filter_upwards [hu.field.small hp hk, hu.carry hp hs ht hi hj τ] with t hm hc
  obtain ⟨ρ, hr⟩ := hc
  have hv := hm.passage hh
  have hf := hv.compact h.compact
  have he := fun x hx ↦ h.transport hp hu hm hh hr (x := x) hx
  refine ⟨?_, h.connected.image _ hv.continuousOn, ?_, ⟨ρ, ?_⟩, fun i ↦ ?_⟩
  · apply Orthogonal.mk_of_mem hp hf
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨f, -, hg⟩ := (he x hx).2.1
    refine ⟨_, hg, fun i hi' ↦ ((he x hx).2.2 i ?_).1⟩
    rwa [← (he x hx).1, hg.test hp]
  · rw [value_image hp hp h.compact.isClosed hf.isClosed hv.inj
      (fun x hx ↦ (he x hx).1), h.value]
  · rintro _ ⟨x, hx, rfl⟩
    exact (he x hx).2.1
  apply (hr.inj i).mono
  intro z hz
  obtain ⟨x, hx, rfl⟩ := locus_subset hp hf.isClosed i hz
  rw [locus, mem_ofPred_eq, (he x hx).1] at hz
  exact ⟨_, ((he x hx).2.2 i hz).2, rfl⟩

assert_standard_axioms Blend.sphere

end TopologyByExample.FixedPointIndex.Cubical
