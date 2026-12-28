/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Spaces.RealExtensions

/-!
# Countable sets with discrete complement

A countable dense set in a submaximal space has closed discrete
complement. The same decomposition is available in two refinements
defined using rational points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem small_layers {D : Set X} (hc : D.Countable) :
    ∃ E : ℕ → Set X, (⋃ n, E n) = univ ∧ ∀ n, E n = Dᶜ ∨ (E n).Subsingleton := by
  have := hc.to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat D
  let E : ℕ → Set X
    | 0 => Dᶜ
    | n + 1 => Subtype.val '' (f ⁻¹' {n})
  refine ⟨E, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · by_cases hx : x ∈ D
    · exact mem_iUnion.mpr ⟨f ⟨x, hx⟩ + 1, ⟨x, hx⟩, rfl, rfl⟩
    exact mem_iUnion.mpr ⟨0, hx⟩
  rintro (_ | n)
  · exact .inl rfl
  exact .inr ((subsingleton_singleton.preimage hf).image _)

/-- A discrete subspace together with countably many points gives σ-discreteness. -/
theorem SigmaDiscreteSpace.of_countable_discrete {D : Set X} (hc : D.Countable)
    (hd : IsDiscrete Dᶜ) : SigmaDiscreteSpace X := by
  obtain ⟨E, he, hs⟩ := small_layers hc
  exact ⟨E, he, fun n ↦ (hs n).elim (fun e ↦ e.symm ▸ hd) Set.Subsingleton.isDiscrete⟩

/-- In a T₁ space a closed discrete subspace and countably many points suffice. -/
theorem SigmaClosedDiscreteSpace.of_countable_discrete [T1Space X] {D : Set X} (hc : D.Countable)
    (ho : IsOpen D) (hd : IsDiscrete Dᶜ) : SigmaClosedDiscreteSpace X := by
  obtain ⟨E, he, hs⟩ := small_layers hc
  refine ⟨E, he, fun n ↦ ?_⟩
  rcases hs n with h | h
  · rw [h]
    exact ⟨ho.isClosed_compl, hd⟩
  exact ⟨h.isClosed, h.isDiscrete⟩

/-- A dense set in a submaximal space has discrete complement. -/
theorem SubmaximalSpace.discrete_compl (h : SubmaximalSpace X) {D : Set X} (hd : Dense D) :
    IsDiscrete Dᶜ := by
  refine isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦ ?_
  have hc := isOpen_compl_iff.mp (h Sᶜ (hd.mono fun _ hx hy ↦ hs hy hx))
  exact ⟨_, hc, inter_eq_self_of_subset_left hs⟩

/-- Separable submaximal spaces are σ-discrete. -/
theorem SubmaximalSpace.sigmaDiscrete [SeparableSpace X] (h : SubmaximalSpace X) :
    SigmaDiscreteSpace X := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  exact SigmaDiscreteSpace.of_countable_discrete hd (h.discrete_compl he)

/-- The T₁ assumption makes the cover closed. -/
theorem SubmaximalSpace.sigmaClosedDiscrete [SeparableSpace X] (h : SubmaximalSpace X)
    [T1Space X] : SigmaClosedDiscreteSpace X := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  exact SigmaClosedDiscreteSpace.of_countable_discrete hd (h _ he) (h.discrete_compl he)

private theorem pointed [T1Space X] {Y : Type*} {e : X ≃ Y} {D : Set Y}
    (hc : D.Countable) (ho : IsOpen (e ⁻¹' D))
    (hp : ∀ x, IsOpen (e ⁻¹' insert x (D ∩ univ))) : SigmaClosedDiscreteSpace X := by
  refine SigmaClosedDiscreteSpace.of_countable_discrete (hc.preimage e.injective) ho
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ⟨_, hp (e x), ?_⟩)
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨by simp, hx⟩)
  rintro y ⟨hy, hn⟩
  exact Or.elim hy (fun h ↦ e.injective h) (fun h ↦ (hn h.1).elim)

open PointedExtension in
/-- The rational points and the closed discrete irrational layer cover the line. -/
theorem PointedRationalExtension.sigmaClosedDiscrete :
    SigmaClosedDiscreteSpace PointedRationalExtension :=
  pointed (e := toReal) (countable_range _) isOpen_preimage
    (fun _ ↦ isOpen_preimage_insert isOpen_univ (mem_univ _))

open RationalExtensionPlane in
/-- Outside the countable rational lattice the plane has a closed discrete layer. -/
theorem RationalExtensionPlane.sigmaClosedDiscrete :
    SigmaClosedDiscreteSpace RationalExtensionPlane :=
  pointed (e := toPlane) countable_rationalPoints isOpen_preimage_rationalPoints
    (fun _ ↦ isOpen_preimage_insert isOpen_univ (mem_univ _))

end TopologyByExample
