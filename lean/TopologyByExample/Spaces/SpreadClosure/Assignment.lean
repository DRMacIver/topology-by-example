/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.Ranks
public import TopologyByExample.Theorems.SpreadClosure.Support

/-!
# Assigning ultrafilters to ranked witnesses

A witness takes its sequence as support only if the sequence
meets each other colour finitely often. This keeps every colour
class closed. Every unassigned point is isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Ranked

/-- The colour classes. -/
def row (i : ℕ) := {x : Base | colour x = some i}

/-- A sequence may feed a colour if no other colour appears infinitely often. -/
def allowed (a : Request) : Prop := ∀ j, j ≠ a.2 → (range a.1 ∩ row j).Finite

/-- A distinct point for each allowed request. -/
def assigned : {a // allowed a} ↪ Base :=
  ⟨fun a ↦ witnessPoint a.val,witness_injective.comp Subtype.val_injective⟩

/-- Choose a convergent ultrafilter concentrating on the requested sequence. -/
theorem exists_filter (a : {a // allowed a}) :
    ∃ f : Ultrafilter Base, (f : Filter Base) ≤ 𝓝 (assigned a) ∧ range a.val.1 ∈ f := by
  let S := range a.val.1
  have : (𝓝[≠] (assigned a) ⊓ 𝓟 S).NeBot := (available a.val).choose_spec.2
  obtain ⟨f,hf⟩ := Ultrafilter.exists_le (𝓝[≠] (assigned a) ⊓ 𝓟 S)
  exact ⟨f,((le_inf_iff.mp hf).1.trans nhdsWithin_le_nhds),
    le_principal_iff.mp (le_inf_iff.mp hf).2⟩

/-- All points outside the assignment receive principal ultrafilters. -/
def limits : Base → Ultrafilter Base :=
  Function.extend assigned (fun a ↦ (exists_filter a).choose) pure

/-- The ultrafilter at an assigned point concentrates on the supporting sequence. -/
theorem support (a : {a // allowed a}) : range a.val.1 ∈ limits (assigned a) := by
  rw [limits,assigned.injective.extend_apply]
  exact (exists_filter a).choose_spec.2

/-- An unassigned point supports itself. -/
theorem singleton {x : Base} (h : ¬ ∃ a, assigned a = x) : {x} ∈ limits x := by
  simp [limits,Function.extend,h]

/-- All the prescribed convergences hold in the ground space. -/
theorem converges (x : Base) : (limits x : Filter Base) ≤ 𝓝 x := by
  by_cases h : ∃ a, assigned a = x
  · obtain ⟨a,rfl⟩ := h
    rw [limits,assigned.injective.extend_apply]
    exact (exists_filter a).choose_spec.1
  simp [limits,Function.extend,h]

/-- The prescribed topology. -/
abbrev Space := Ultra limits

/-- View a ground point in the refined space. -/
abbrev point : Base ≃ Space := Ultra.of limits

/-- The new topology refines the ground topology. -/
theorem continuous_forget : Continuous point.symm := Ultra.continuous_forget converges

/-- All assigned supports are countable. -/
theorem locallyCountable : LocallyCountableSpace Space := by
  refine Ultra.locallyCountable fun x ↦ ?_
  by_cases h : ∃ a, assigned a = x
  · obtain ⟨a,rfl⟩ := h
    exact ⟨_,countable_range _,support a⟩
  exact ⟨_,countable_singleton x,singleton h⟩

/-- Ranks give scatteredness. -/
theorem scattered : ScatteredSpace Space := by
  refine Ultra.scattered rank fun x ↦ ?_
  by_cases h : ∃ a, assigned a = x
  · obtain ⟨a,rfl⟩ := h
    refine mem_of_superset (support a) ?_
    rintro _ ⟨n,rfl⟩
    exact Or.inr (rank_lt a.val n)
  exact mem_of_superset (singleton h) fun _ he ↦ Or.inl he

end Ranked

end TopologyByExample.SpreadClosure
