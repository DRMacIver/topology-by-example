/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RootedFork
public import TopologyByExample.Spaces.SharedUltrafilter
public import TopologyByExample.Theorems.LeafBundle014
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Hereditary paracompactness with finitely many nonisolated points

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Topology

namespace TopologyByExample

/-- Pulling back the finite exceptional set along a subspace inclusion preserves
finiteness. Each remaining point is still isolated in the subspace. -/
theorem hereditarilyParacompact_of_finite_and_isolated {X : Type*} [TopologicalSpace X]
    {F : Set X} (hf : F.Finite) (hi : ∀ x ∉ F, IsOpen ({x} : Set X)) :
    HereditarilyParacompactSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have h : (Subtype.val ⁻¹' F : Set S).Finite := hf.preimage Subtype.val_injective.injOn
  refine paracompactSpace_of_compact_and_isolated h.isCompact fun x hx ↦ ?_
  have ho := (hi x.val hx).preimage (continuous_subtypeVal (p := fun y ↦ y ∈ S))
  have he : (Subtype.val ⁻¹' {x.val} : Set S) = {x} := by
    ext z
    exact Subtype.ext_iff.symm
  rwa [he] at ho

namespace RootedFork

/-- Only the root and the two fork points can be nonisolated. -/
theorem hereditarilyParacompact : HereditarilyParacompactSpace RootedFork := by
  refine hereditarilyParacompact_of_finite_and_isolated ((finite_range fork).insert root) ?_
  intro x hx
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  intro z y hxy hz
  rw [mem_singleton_iff] at hz
  subst z
  change below x y at hxy
  cases x with
  | root => exact (hx (Or.inl rfl)).elim
  | fork i => exact (hx (Or.inr (mem_range_self i))).elim
  | tip i => cases y <;> simp_all [below, eq_comm]
  | shared n => cases y <;> simp_all [below, eq_comm]

end RootedFork

namespace SharedUltrafilter

open Space

/-- The two tips are the only possible nonisolated points. -/
theorem hereditarilyParacompact : HereditarilyParacompactSpace Space := by
  apply hereditarilyParacompact_of_finite_and_isolated (finite_range tip)
  rintro (⟨i, n⟩ | b) h
  · exact fun _ h ↦ by cases h
  exact (h (mem_range_self _)).elim

end SharedUltrafilter

end TopologyByExample
