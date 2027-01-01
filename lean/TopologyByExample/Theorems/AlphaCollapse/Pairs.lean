/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Diagram
import all TopologyByExample.Theorems.AlphaProfile

/-!
# The ordinary and moving profiles can be any ordered pair

There are six final segments of the five properties. All twenty-one
ordered pairs of nested final segments occur, even if the moving
profile must also be the minimum over arbitrary proper images. One
sequence witnesses all the losses simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Along

open CardinalCharacteristics

theorem pairs (h : pseudoIntersectionNumber = 𝔠) (P Q : Kind → Prop) :
    FinalSegment P ∧ FinalSegment Q ∧ (∀ k, P k → Q k) ↔
      ∃ (X : Type) (_ : TopologicalSpace X) (x : X) (z : ℕ → X),
        Countable X ∧ T2Space X ∧ SequentialSpace X ∧ Tendsto z atTop (𝓝 x) ∧
        (P .four → StronglyFrechetUrysohn (ℕ → X)) ∧
        ∀ k, (Space k X ↔ Q k) ∧ (Motion.Level X k ↔ P k) ∧
          (AllProperImages k X ↔ P k) ∧ (univ ∈ success x z k ↔ P k) := by
  constructor
  · rintro ⟨hp, hq, hl⟩
    let R (i : ℕ) := if i = 0 then Q else P
    have hr (i) : FinalSegment (R i) := by unfold R; split <;> assumption
    have hall (k) : (∀ i, R i k) ↔ P k := by
      refine ⟨fun h ↦ h 1, fun h i ↦ ?_⟩
      unfold R
      split
      · exact hl k h
      exact h
    obtain ⟨X, t, x, z, V, hc, ht, hs, hm, hg, hw⟩ := diagram h R hr
    let L := terms {0}
    let p := Collapse.mk (fibre x z L)
    have hf := first hm.tends L
    have := hf.hausdorff
    have hu (k) : univ ∈ success x z k ↔ P k := by
      rw [← hm.space_iff, ← hall]
      exact (hw univ k).trans forall_mem_univ
    refine ⟨_, _, p x, p ∘ z, hf.onto.countable, hf.hausdorff, hf.sequential_iff.mp hs,
      (hf.proper.continuous.tendsto x).comp hm.tends, fun h ↦ ?_, fun k ↦ ?_⟩
    · have hi := FirstFibres.pi (g := fun _ : ℕ ↦ p) fun _ ↦ hf
      exact (hg ((hall _).mpr h)).proper_image hi.proper hi.onto
    have hv := minimum hm.tends hm.isolated L k
    refine ⟨(hw {0} k).trans ?_, (hv.out 1 5).trans (hu k), (hv.out 4 5).trans (hu k), ?_⟩
    · exact ⟨fun h ↦ h 0 rfl, by rintro h _ rfl; exact h⟩
    have hi := union (k := k) hm.tends L univ
    rw [union_univ] at hi
    exact hi.trans (hu k)
  rintro ⟨X, _, x, z, _, _, _, _, _, he⟩
  obtain ⟨_, hp, hq, _, h⟩ := Motion.hierarchy X
  exact ⟨fun k l hi h ↦ (he l).2.1.mp (hp k l hi ((he k).2.1.mpr h)),
    fun k l hi h ↦ (he l).1.mp (hq k l hi ((he k).1.mpr h)),
    fun k hh ↦ (he k).1.mp (h k ((he k).2.1.mpr hh))⟩

end TopologyByExample.Alpha.Along
