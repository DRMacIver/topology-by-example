/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.LocalRigidity
public import TopologyByExample.Spaces.SequenceApex.Monoid
public import TopologyByExample.Theorems.SequenceApex.Closure
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A rigid Baire space with a dispersion point and no nontrivial convergent sequences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Space

theorem tight : CountablyTightSpace Space := by
  have := second_countable
  have : CountablyTightSpace Ambient := by
    refine ⟨fun A x hx ↦ ?_⟩
    obtain ⟨a, ha, ht⟩ := mem_closure_iff_seq_limit.mp hx
    exact ⟨range a, range_subset_iff.mpr ha, countable_range _,
      mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  exact trace.tight

/-- A complete description of the continuous self-maps. -/
theorem classification {f : Space → Space} :
    Continuous f ↔ (∀ x y, f x = f y) ∨ ∃ U, Sector apex U ∧ f = collapse apex U := by
  constructor
  · intro hc
    exact ((small hc).classification separated).mp hc
  rintro (hf | ⟨U, hu, he⟩)
  · exact continuous_const.congr fun y ↦ hf apex y
  exact he.symm ▸ hu.continuous

theorem idempotent {f : Space → Space} (hf : Continuous f) : ∀ x, f (f x) = f x :=
  (small hf).idempotent hf

theorem fixes_apex {f : Space → Space} (hf : Continuous f) (hn : ∃ x y, f x ≠ f y) :
    f apex = apex := by
  obtain ⟨x, y, he⟩ := hn
  obtain ⟨U, _, rfl⟩ := (classification.mp hf).resolve_left fun h ↦ he (h x y)
  simp [collapse]

/-- Nonconstant continuous self-maps commute. -/
theorem commute {f g : Space → Space} (hf : Continuous f) (hg : Continuous g)
    (hn : ∃ x y, f x ≠ f y) (hm : ∃ x y, g x ≠ g y) : Function.Commute f g := by
  intro x
  have he := fixes_apex hf hn
  have he' := fixes_apex hg hm
  rcases (small hf).pointwise hf separated he x with h | h <;>
    rcases (small hg).pointwise hg separated he' x with h' | h' <;>
    simp [h, h', he, he']

theorem fixed_point : FixedPointProperty Space :=
  ⟨fun f hf ↦ ⟨f apex, idempotent hf apex⟩⟩

theorem rigid : RigidSpace Space :=
  ⟨fun f ↦ Homeomorph.ext fun x ↦ f.injective (idempotent f.continuous x)⟩

end TopologyByExample.SequenceApex
