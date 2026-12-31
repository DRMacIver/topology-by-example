/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Basic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Recovering old points from the separation relation

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u

namespace Extension

variable {X : Type u}

/-- The old point itself or the endpoints of an added pair. -/
def endsOf : Extension X → Set X
  | base x => {x}
  | tip e => {e.left, e.right}

theorem finite_endsOf (x : Extension X) : (endsOf x).Finite := by
  rcases x with x | e
  · exact finite_singleton _
  exact (finite_singleton _).insert _

theorem nonempty_endsOf (x : Extension X) : (endsOf x).Nonempty := by
  rcases x with x | e
  · exact singleton_nonempty _
  exact ⟨_, Or.inl rfl⟩

variable [TopologicalSpace X]

private theorem open_above {U : Set X} (ho : IsOpen U) :
    IsOpen {x : Extension X | endsOf x ⊆ U} := by
  have he : base ⁻¹' {x : Extension X | endsOf x ⊆ U} = U := by
    ext x
    exact singleton_subset_iff
  rw [open_iff, he]
  exact ⟨ho, fun e he ↦ ⟨mem_nhdsWithin_of_mem_nhds (ho.mem_nhds (he (Or.inl rfl))),
    mem_nhdsWithin_of_mem_nhds (ho.mem_nhds (he (Or.inr rfl)))⟩⟩

/-- Two points cannot be separated by disjoint neighbourhoods. -/
def Meet (x y : Extension X) : Prop :=
  ∀ U ∈ 𝓝 x, ∀ V ∈ 𝓝 y, (U ∩ V).Nonempty

theorem Meet.map {x y : Extension X} (h : Meet x y) {f : Extension X → Extension X}
    (hf : Continuous f) : Meet (f x) (f y) := by
  intro U hu V hv
  obtain ⟨z, hz, hw⟩ := h _ (hf.continuousAt.preimage_mem_nhds hu)
    _ (hf.continuousAt.preimage_mem_nhds hv)
  exact ⟨f z, hz, hw⟩

theorem meet_iff (f : Extension X ≃ₜ Extension X) (x y) : Meet (f x) (f y) ↔ Meet x y := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.map f.continuous⟩
  simpa using h.map f.symm.continuous

theorem limit_of_mem {x : Extension X} {a : X} (ha : a ∈ endsOf x) :
    Tendsto base (𝓝[≠] a) (𝓝 x) := by
  rcases x with b | e
  · obtain rfl : a = b := ha
    exact (embedding.continuous.tendsto _).mono_left nhdsWithin_le_nhds
  rcases ha with rfl | rfl
  exacts [left_limit _, right_limit _]

variable [T2Space X] [∀ x : X, (𝓝[≠] x).NeBot]

/-- Two points fail Hausdorff separation exactly when their endpoint
sets overlap. -/
theorem meet_ends (x y : Extension X) : Meet x y ↔ (endsOf x ∩ endsOf y).Nonempty := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := SeparatedNhds.of_isCompact_isCompact
      (finite_endsOf x).isCompact (finite_endsOf y).isCompact
      (Set.disjoint_left.mpr fun z ha hb ↦ hn ⟨z, ha, hb⟩)
    obtain ⟨z, ha, hb⟩ := h _ ((open_above hu).mem_nhds hx) _ ((open_above hv).mem_nhds hy)
    obtain ⟨w, hw⟩ := nonempty_endsOf z
    exact Set.disjoint_left.mp hd (ha hw) (hb hw)
  · rintro ⟨a, hx, hy⟩ U hu V hv
    obtain ⟨w, hw, hw'⟩ := Filter.nonempty_of_mem
      (inter_mem (limit_of_mem hx hu) (limit_of_mem hy hv))
    exact ⟨w, hw, hw'⟩

theorem base_meet (a : X) (y : Extension X) : Meet (base a) y ↔ a ∈ endsOf y := by
  rw [meet_ends]
  simp [endsOf]

/-- At an old point, any two points inseparable from it are inseparable
from one another. At a new point the two old endpoints witness failure. -/
theorem old_iff (x : Extension X) :
    x ∈ range base ↔ ∀ y z, Meet x y → Meet x z → Meet y z := by
  rcases x with x | e
  · refine iff_of_true (mem_range_self _) (fun y z hy hz ↦ ?_)
    exact (meet_ends _ _).mpr ⟨x, (base_meet _ _).mp hy, (base_meet _ _).mp hz⟩
  refine iff_of_false (by simp) (fun h ↦ ?_)
  have h₁ := (meet_ends (tip e) (base e.left)).mpr ⟨e.left, Or.inl rfl, rfl⟩
  have h₂ := (meet_ends (tip e) (base e.right)).mpr ⟨e.right, Or.inr rfl, rfl⟩
  exact e.ne ((base_meet _ _).mp (h _ _ h₁ h₂))

theorem old_map (f : Extension X ≃ₜ Extension X) (x) : f x ∈ range base ↔ x ∈ range base := by
  rw [old_iff, old_iff]
  constructor
  · exact fun h y z hy hz ↦ (meet_iff f _ _).mp
      (h _ _ ((meet_iff f _ _).mpr hy) ((meet_iff f _ _).mpr hz))
  intro h y z
  obtain ⟨a, rfl⟩ := f.surjective y
  obtain ⟨b, rfl⟩ := f.surjective z
  simp only [meet_iff]
  exact h a b

end Extension

end TopologyByExample.OrderedCantorPairs
