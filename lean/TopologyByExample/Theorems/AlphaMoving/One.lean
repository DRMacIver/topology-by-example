/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Amalgamation
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The first property under identification of a convergent sequence

At the collapsed point the first property requires precisely the
first property at each point of the sequence and uniform tail
selection along that one sequence of limits. In particular stability
under all such identifications is the unrestricted tail condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
  {x : X} {y : Y} {f : X → Y} {z : ℕ → X}

/-- If the image has the first property at a point, the source admits
uniform tails along every sequence of limits converging in its fibre. -/
theorem FirstFibres.along (h : FirstFibres f) (ho : Selects .one y)
    (hx : f x = y) (he : ∀ n, f (z n) = y) (hz : Tendsto z atTop (𝓝 x)) :
    Motion.Along x z := by
  subst y
  intro s hs
  have ht (i) : Tendsto (f ∘ s i) atTop (𝓝 (f x)) := by
    rw [← he i]
    exact (h.proper.continuous.tendsto _).comp (hs i)
  obtain ⟨d, hd⟩ := ho.uniform ht
  exact h.tails hz hs ⟨d, fun U hu ↦ (hd U hu).mono fun _ hi _ ↦ hi⟩

/-- In particular the first property lifts at every point above y. -/
theorem FirstFibres.one (h : FirstFibres f) (ho : Selects .one y)
    (hx : f x = y) : Selects .one x := by
  apply one_iff_uniform.mpr
  intro s hs
  obtain ⟨d, hd⟩ := h.along ho hx (fun _ ↦ hx) tendsto_const_nhds s hs
  exact ⟨d, fun U hu ↦ (hd U hu).mono fun _ hi ↦ hi trivial⟩

/-- A pointwise criterion requiring only the given list of limits. -/
theorem FirstFibres.one_sequence (h : FirstFibres f) (hz : Tendsto z atTop (𝓝 x))
    (he : f ⁻¹' {y} = insert x (range z)) :
    Selects .one y ↔ Selects .one x ∧ (∀ i, Selects .one (z i)) ∧ Motion.Along x z := by
  have hx : f x = y := he.symm.subset (mem_insert _ _)
  have hm (i) : f (z i) = y := he.symm.subset (.inr (mem_range_self _))
  refine ⟨fun ho ↦ ⟨h.one ho hx, fun i ↦ h.one ho (hm i), h.along ho hx hm hz⟩,
    fun ⟨ho, ht, ha⟩ ↦ ?_⟩
  rw [Motion.one_iff h.proper.continuous h.proper.isClosedMap h.onto, he]
  exact Motion.one_sequence hz ho ht ha

/-- Collapse of one sequence, including its limit. -/
theorem one_sequence_quotient (hz : Tendsto z atTop (𝓝 x)) :
    Selects .one (Collapse.mk (insert x (range z)) x) ↔
      Selects .one x ∧ (∀ i, Selects .one (z i)) ∧ Motion.Along x z := by
  apply (FirstFibres.collapse hz).one_sequence hz
  exact Set.ext fun _ ↦
    ⟨fun h ↦ Collapse.mem_of_mk_eq_mk_of_mem h (mem_insert _ _),
      fun h ↦ Collapse.mk_eq_mk_of_mem h (mem_insert _ _)⟩

/-- Stability under collapsing sequences is exactly the conjunction of
the first property and the moving tail condition. -/
theorem one_motion : SequenceQuotients .one X ↔ Space .one X ∧ ∀ x : X, MovingTails x := by
  constructor
  · intro h
    exact ⟨⟨fun x ↦ ((one_sequence_quotient tendsto_const_nhds).mp
      (h x (fun _ ↦ x) tendsto_const_nhds)).1⟩, fun x z s _ hz hs ↦
      ((one_sequence_quotient hz).mp (h x z hz)).2.2 s hs⟩
  rintro ⟨ho, hm⟩ x z hz
  exact (one_sequence_quotient hz).mpr ⟨ho.out _, fun _ ↦ ho.out _,
    fun s ↦ movingTails_iff.mpr ⟨ho.out _, hm x⟩ z s hz⟩

end TopologyByExample.Alpha
