/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Fibre
public import TopologyByExample.Theorems.AlphaQuotients.PairedTest
import all TopologyByExample.Theorems.AlphaQuotients.PairedTest

/-!
# Uniform thinning as stability under proper images

The third property together with its moving-limit version is
invariant under proper surjections with first-countable fibres.
It characterizes the spaces for which every such image has the
third property. One need only test the collapsed point in the
quotient by each convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

universe u

/-- Require the indicated property just at the point obtained by
identifying the terms of any convergent sequence with its limit. -/
def SequenceQuotients (k : Kind) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (z : ℕ → X), Tendsto z atTop (𝓝 x) →
    Selects k (Collapse.mk (insert x (range z)) x)

/-- Test every proper surjection with first-countable fibres. -/
def ProperImages (k : Kind) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y] (f : X → Y), FirstFibres f → Space k Y

variable {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space X] {f : X → Y} {x : X} {z : ℕ → X} {k : Kind}

omit [TopologicalSpace X] [T2Space X] in
/-- The exceptional fibre of a collapse. -/
theorem collapse_fibre {K : Set X} (hx : x ∈ K) :
    Collapse.mk K ⁻¹' {Collapse.mk K x} = K :=
  Set.ext fun _ ↦ ⟨fun h ↦ Collapse.mem_of_mk_eq_mk_of_mem h hx,
    fun h ↦ Collapse.mk_eq_mk_of_mem h hx⟩

/-- Each sequence test uses a map of the required kind. -/
theorem FirstFibres.collapse (hz : Tendsto z atTop (𝓝 x)) :
    FirstFibres (Collapse.mk (insert x (range z))) := by
  have hk := hz.isCompact_insert_range
  obtain ⟨hp, hb⟩ := proper_collapse hk
    (countable_compact_first hk ((countable_range _).insert _))
  exact ⟨hp, Collapse.surjective_mk, hb⟩

theorem ProperImages.sequence (h : ProperImages k X) : SequenceQuotients k X :=
  fun _ _ hz ↦ (h _ _ (FirstFibres.collapse hz)).out _

/-- For the third property, the joint requirement at constant and
moving limits is invariant in both directions. -/
theorem FirstFibres.motion (h : FirstFibres f) :
    (Space .three X ∧ ∀ x : X, MovingRows x) ↔ (Space .three Y ∧ ∀ y : Y, MovingRows y) := by
  constructor
  · rintro ⟨ht, hm⟩
    have he (y : Y) : Selects .three y ∧ MovingRows y := by
      refine thinRows_iff.mp fun w s hw hs ↦ ?_
      obtain ⟨x, hx, z, a, r, c, hr, hc, hz, ha, -, hf⟩ := h.lift_matrix hw hs
      exact h.project hx hr hc hf (thinRows_iff.mpr ⟨ht.out x, hm x⟩ z a hz ha)
    exact ⟨⟨fun y ↦ (he y).1⟩, fun y ↦ (he y).2⟩
  rintro ⟨ht, hm⟩
  have he (x : X) : Selects .three x ∧ MovingRows x := by
    refine thinRows_iff.mp fun z s hz hs ↦ h.thin hz hs ?_
    exact thinRows_iff.mpr ⟨ht.out _, hm _⟩ (f ∘ z) _
      ((h.proper.continuous.tendsto _).comp hz)
      (fun i ↦ (h.proper.continuous.tendsto _).comp (hs i))
  exact ⟨⟨fun x ↦ (he x).1⟩, fun x ↦ (he x).2⟩

/-- The sequence quotient tests imply both components of uniform thinning. -/
theorem SequenceQuotients.three (h : SequenceQuotients .three X) :
    Space .three X ∧ ∀ x : X, MovingRows x := by
  have he (x : X) : Selects .three x ∧ MovingRows x := by
    refine thinRows_iff.mp fun z s hz hs ↦ (FirstFibres.collapse hz).three.mp
      (h _ _ hz) x rfl z s (fun i ↦ ?_) hz hs
    exact Collapse.mk_eq_mk_of_mem (Or.inr (mem_range_self i)) (mem_insert _ _)
  exact ⟨⟨fun x ↦ (he x).1⟩, fun x ↦ (he x).2⟩

/-- Stability of the third property is completely tested on sequences. -/
theorem three_motion (X : Type u) [TopologicalSpace X] [T2Space X] :
    [Space .three X ∧ ∀ x : X, MovingRows x,
      SequenceQuotients .three X, ProperImages .three X].TFAE := by
  tfae_have 1 → 3 := fun h _ _ _ hp ↦ (hp.motion.mp h).1
  tfae_have 3 → 2 := ProperImages.sequence
  tfae_have 2 → 1 := SequenceQuotients.three
  tfae_finish

/-- At the fourth level the corresponding motion consists of paired
diagonals for iterated limits. -/
theorem four_motion (X : Type u) [TopologicalSpace X] [T2Space X] :
    [PairedLimits X, SequenceQuotients .four X, ProperImages .four X].TFAE := by
  tfae_have 1 → 3 := fun h _ _ _ hp ↦
    (h.proper_image hp.proper hp.onto hp.first).four
  tfae_have 3 → 2 := ProperImages.sequence
  tfae_have 2 → 1 := pairedLimits_iff_sequence_quotient.mpr
  tfae_finish

end TopologyByExample.Alpha
