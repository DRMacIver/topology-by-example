/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Basics
public import TopologyByExample.Theorems.LuzinResolution.Network

/-!
# Maps between midpoint axes

Deleting sites only coarsens the topology. And a continuous
map to a thin axis can hit only countably many sites at
ordinary points of a source axis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

variable {E L : Set ℝ}

/-- Forget all coordinates indexed outside the smaller set. -/
def trim (h : E ⊆ L) (p : Space L) : Space E :=
  ⟨(base p, fun x ↦ z ⟨x.val, h x.property⟩ p), good p, fun x ↦ p.property.2 ⟨_, h x.property⟩⟩

/-- Drop the coordinates no longer needed, retaining the position. -/
def forget (h : E ⊆ L) (p : Points L) : Points E :=
  ⟨trim h p.val, fun x hx ↦ p.property.1 ⟨_, h x.property⟩ hx, p.property.2⟩

theorem continuous_forget (h : E ⊆ L) : Continuous (forget h) := by
  have ht : Continuous (trim h) := (continuous_base.prodMk <|
    continuous_pi fun x : E ↦ continuous_z (⟨_, h x.property⟩ : L)).subtype_mk _
  exact (ht.comp continuous_subtypeVal).subtype_mk _

theorem surjective_forget (h : E ⊆ L) : Surjective (forget h) :=
  fun p ↦ ⟨atPos L (pos p) (abs_t p.val), injective_pos E rfl⟩

/-- The target sites visited by a map at ordinary points. -/
def hits (f : Points L → Points E) :=
  {y ∈ E | ∃ p, pos p ∉ L ∧ pos (f p) = y}

/-- The ordinary part has a countable network. -/
theorem countable_hits (h : Thin E) {f : Points L → Points E} (hf : Continuous f) :
    (hits f).Countable := by
  let K := {p ∈ line L interval | t p ∉ L}
  have hs : sites K = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro x ⟨p, hp, ho⟩
    exact hp.2 (ho.1.symm ▸ x.property)
  have : SecondCountableTopology K :=
    secondCountable_of_sites (by rw [hs]; exact countable_empty)
  let i : K → Points L := fun p ↦ ⟨p.val, p.property.1⟩
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  have hc := h.countable_sites (continuous_subtypeVal.comp (hf.comp hi))
  refine (hc.image Subtype.val).mono ?_
  rintro y ⟨hy, p, hp, he⟩
  exact ⟨⟨y, hy⟩, ⟨(f p).val, ⟨⟨p.val, p.property, hp⟩, rfl⟩, he,
    level (f p).property⟩, rfl⟩

end Axis

end TopologyByExample.LuzinResolution
