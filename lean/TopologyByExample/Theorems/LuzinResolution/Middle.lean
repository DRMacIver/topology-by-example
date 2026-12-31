/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Model
public import TopologyByExample.Theorems.LuzinResolution.Symmetric
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.Topology.Metrizable.Basic

/-!
# The midpoint section of a resolved prism

Take a single point in every fibre, always choosing the midpoint
when a value is free. The resulting subspace admits a continuous
bijection onto the ordinary prism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

/-- The midpoint section retains only the free value zero. -/
def core (E : Set ℝ) : Set (Space E) :=
  {p | ∀ x, Over p x → z x p = 0}

/-- The section with its subspace topology. -/
abbrev Section (E : Set ℝ) := ↥(core E)

variable {E : Set ℝ}

/-- Every positive-height point belongs to the section. -/
theorem positive {p : Space E} (h : 0 < v p) : p ∈ core E :=
  fun _ hp ↦ (h.ne' hp.2).elim

/-- Canonical lifts belong to the section. -/
theorem canon (E : Set ℝ) (b : Box) (hb : Good b) : up E b hb ∈ core E := by
  intro x hx
  change coord x b 0 = 0
  have hd : b.2.2 + |b.1 - x| = 0 := by
    change b.1 = x ∧ b.2.2 = 0 at hx
    rw [hx.1, hx.2, sub_self, abs_zero, add_zero]
  exact ite_eq_left hd

instance : Nonempty (Section E) :=
  ⟨⟨_, canon E (0, 0, 0) (by simp [Good])⟩⟩

/-- The section is a model for the general theorems about
positive-height subspaces. -/
def model (E : Set ℝ) : Model E (Section E) :=
  ⟨Subtype.val, IsEmbedding.subtypeVal, fun p hp ↦ ⟨⟨p, positive hp⟩, rfl⟩⟩

/-- In particular, it meets every fibre of the axis. -/
theorem axis (E : Set ℝ) (a : ℝ) (ha : |a| ≤ 1) :
    onAxis E a ha ∈ range (Subtype.val : Section E → Space E) :=
  ⟨⟨_, canon E (a, 0, 0) ⟨ha, by simp⟩⟩, rfl⟩

/-- Two points of the section have different base coordinates. -/
theorem separate : Injective (fun p : Section E ↦ base p.val) := by
  intro p q he
  change base p.val = base q.val at he
  apply Subtype.ext
  refine point_eq he fun x ↦ ?_
  by_cases h : Over p.val x
  · have h' : Over q.val x := by
      unfold Over t v at h ⊢
      exact he ▸ h
    exact (p.property _ h).trans (q.property _ h').symm
  exact determined he h

/-- Projection is a continuous bijection to the usual prism. -/
theorem projection (E : Set ℝ) :
    ∃ f : Section E → {b : Box | Good b},
      (∀ p, (f p).val = base p.val) ∧ Continuous f ∧ Bijective f := by
  refine ⟨fun p ↦ ⟨base p.val, good _⟩, fun _ ↦ rfl,
    (continuous_base.comp continuous_subtypeVal).subtype_mk _,
    fun _ _ h ↦ separate (congrArg Subtype.val h), fun b ↦ ?_⟩
  exact ⟨⟨_, canon E b.val b.property⟩, rfl⟩

/-- Pulling the metric back gives a coarser metrizable topology. -/
theorem submetric (E : Set ℝ) : SubmetrizableSpace (Section E) := by
  obtain ⟨f, -, hc, hi, -⟩ := projection E
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hc, ?_⟩⟩
  let _ : TopologicalSpace (Section E) := induced f inferInstance
  exact (IsEmbedding.mk ⟨rfl⟩ hi).metrizableSpace

end Midpoint

end TopologyByExample.LuzinResolution
