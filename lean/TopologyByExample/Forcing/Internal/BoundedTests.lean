/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Stability

/-!
# Testing space laws on a bounded set of carriers

For a bounded set every subset in the larger model is old. If its power
set is also bounded, every topology in the larger model on every one of
these subsets is old. An arbitrary small space in the larger model can
now be relabelled to use such a subset. The injection doing the relabelling
may itself be new.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {e : Agreement M N} {X τ D : ZFSet.{u}}

/-- Recover an old subset without any well-orderability assumption on the subset. -/
theorem Agreement.Bounded.recover (h : e.Bounded D) (hx : X ∈ N) (hs : X ⊆ D) : X ∈ M := by
  have ha := (mem_powersetIn (e.subset h.mem)).mpr ⟨hx, hs⟩
  rw [h.powerset] at ha
  exact trans (powersetIn_mem h.mem) ha

namespace Internal

/-- Every topology on an old protected carrier is old, including its union axiom. -/
theorem recover_topology (h : e.Protects X) (ht : τ ∈ N) (ho : IsTopology N X τ) :
    τ ∈ M ∧ IsTopology M X τ := by
  have hs : τ ⊆ powersetIn M X := by
    rw [← h.carrier.powerset]
    exact fun _ hu ↦ (mem_powersetIn (e.subset h.mem)).mpr ⟨trans ht hu, ho.subset hu⟩
  have hm := h.parts.recover ht hs
  have ha : e.OnSpace X τ := ⟨h.carrier, h.parts.of_subset hm hs⟩
  exact ⟨hm, ha.topology.mp ho⟩

namespace SpaceLaw

variable {P : ZFProperty.{u}} (L : SpaceLaw P)

/-- Restriction of the principle to all carriers injecting into the specified set. -/
def Tests (M : Set ZFSet.{u}) [TransitiveZF M] (D : ZFSet.{u}) : Prop :=
  ForSpaces M fun X τ ↦ HasInjectionIn M X D → L.test M X τ

omit [TransitiveZF N] in
theorem tests (hp : P M) : L.Tests M D :=
  fun X hx τ ht ho _ ↦ (L.spec M).mp hp X hx τ ht ho

/-- A bounded test in the larger model can be run on a copy in the smaller one. -/
theorem on_copy (h : e.Protects D) (hp : L.Tests M D) (hx : X ∈ N) (ht : τ ∈ N)
    (ho : IsTopology N X τ) (hi : HasInjectionIn N X D) : L.test N X τ := by
  obtain ⟨r, hs⟩ := Relabel.exists_of_injection hx hi
  have hr := r.is_family ht ho
  have hy := h.carrier.recover (r.image_mem hx) hs
  have hb := h.of_subset hy hs
  obtain ⟨hu, hu'⟩ := recover_topology hb (r.family_mem hr) (r.topology hr ho)
  have ha := Agreement.OnSpace.of_carrier hb.carrier hb.parts hu hu'
  exact (L.invariant r hr).mp <| (L.agrees ha hb.parts hu').mpr <|
    hp _ hy _ hu hu' (hasInjectionIn_of_subset hy hs)

/-- The two models agree on the entire restricted statement. -/
theorem tests_iff (h : e.Protects D) : L.Tests N D ↔ L.Tests M D := by
  refine ⟨fun hp X hx τ ht ho hi ↦ ?_, fun hp _ hx _ ht ho ↦ L.on_copy h hp hx ht ho⟩
  have hb := h.of_injection hx hi
  have ha := Agreement.OnSpace.of_carrier hb.carrier hb.parts ht ho
  exact (L.agrees ha hb.parts ho).mp (hp _ (e.subset hx) _ (e.subset ht)
    (ha.topology.mpr ho) (hi.mono e.subset))

/-- The bound can depend on the model provided the sets it names agree. -/
theorem compare {E : ZFSet.{u}} (h : e.Protects D) (he : E = D)
    (hm : L.Tests M D → P M) (hn : L.Tests N E → P N) : P N ↔ P M := by
  subst E
  exact ⟨fun hp ↦ hm ((L.tests_iff h).mp (L.tests hp)),
    fun hp ↦ hn ((L.tests_iff h).mpr (L.tests hp))⟩

end SpaceLaw

end Internal

end TopologyByExample.Forcing
