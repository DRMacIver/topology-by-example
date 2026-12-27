/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchDisruptions
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Collapsed fibres in second countable images

For preconnected labels every continuous map to a second countable
Tychonoff space is constant along all but countably many full fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Function Filter Topology TopologicalSpace

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  {M : System Y}
variable [Countable Y] [PreconnectedSpace Y] {Z : Type*} [TopologicalSpace Z]
  [T35Space Z] [SecondCountableTopology Z]

theorem Rich.collapse (h : M.Rich) {R : Set M.Space} (hr : IsClosed R)
    (hu : ¬(M.fullCodes R).Countable) {f : R → Z} (hf : Continuous f) :
    ∃ E : Set Code, E.Countable ∧ ∀ a ∈ M.fullCodes R, a ∉ E →
      ∀ y z : Y, ∀ (hy : M.point (a, y) ∈ R) (hz : M.point (a, z) ∈ R),
        f ⟨_, hy⟩ = f ⟨_, hz⟩ := by
  classical
  obtain ⟨b, hb, _⟩ := outside hu countable_empty
  obtain ⟨w⟩ := (inferInstance : Nonempty Y)
  let g := fun x ↦ if hx : x ∈ R then f ⟨x, hx⟩ else f ⟨_, hb w⟩
  have hg : ContinuousOn g R := by
    rw [continuousOn_iff_continuous_domRestrict]
    have he : R.domRestrict g = f := funext fun x ↦ dite_eq_left x.property
    exact he.symm ▸ hf
  refine ⟨_, h.discontinuities hr hg, fun a ha hn y z hy hz ↦ ?_⟩
  let k : Y → Z := fun t ↦ g (M.point (a, t))
  have hc : Continuous k := Classical.byContradiction fun e ↦ hn ⟨ha, e⟩
  have he := (countable_range k).isTotallyDisconnected _ subset_rfl
    (isPreconnected_range hc) (mem_range_self y) (mem_range_self z)
  simpa only [k, g, dite_eq_left hy, dite_eq_left hz] using he

theorem Rich.constant_fibre (h : M.Rich) {R : Set M.Space} (hr : IsClosed R)
    (hu : ¬(M.fullCodes R).Countable) {f : R → Z} (hf : Continuous f) :
    ∃ a, ∃ ha : ∀ y, M.point (a, y) ∈ R,
      ∀ y z, f ⟨_, ha y⟩ = f ⟨_, ha z⟩ := by
  obtain ⟨E, he, hh⟩ := h.collapse hr hu hf
  obtain ⟨a, ha, hn⟩ := outside hu he
  exact ⟨a, ha, fun y z ↦ hh a ha hn y z _ _⟩

theorem Rich.no_injection (h : M.Rich) {R : Set M.Space} (hr : IsClosed R)
    (hu : ¬(M.fullCodes R).Countable) {f : R → Z} (hf : Continuous f) : ¬Injective f := by
  intro hi
  obtain ⟨x, y, hn⟩ := exists_pair_ne Y
  obtain ⟨a, ha, he⟩ := h.constant_fibre hr hu hf
  exact hn (congrArg Prod.snd (M.point.injective (congrArg Subtype.val (hi (he x y)))))

end TopologyByExample.FibrePatches.System
