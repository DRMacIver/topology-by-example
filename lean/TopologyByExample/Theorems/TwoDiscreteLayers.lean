/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.CozeroMore

/-!
# A countable isolated layer with discrete complement

The two layers control dimensionality. In the product, agreement of membership
in each isolated singleton separates every pair meeting the countable layer.
A single open neighbourhood of the diagonal handles the remaining pairs.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Topology

namespace TopologyByExample.TwoDiscreteLayers

variable {X : Type*} [TopologicalSpace X] {D : Set X}

/-- An isolated layer with discrete complement gives countable dimensionality. -/
theorem dimension (hi : ∀ x ∈ D, IsOpen ({x} : Set X))
    (ho : ∀ x : X, IsOpen (insert x D)) : CountableDimensionalSpace X := by
  have hd : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, hi x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  have he : IsDiscrete Dᶜ := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    refine ⟨_, ho x, ?_⟩
    ext y
    simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
    grind
  let := hd.to_subtype
  let := he.to_subtype
  let A : ℕ → Set X
    | 0 => D
    | _ + 1 => Dᶜ
  refine ⟨A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_, ?_⟩
  · by_cases hx : x ∈ D
    · exact ⟨0, hx⟩
    exact ⟨1, hx⟩
  rintro (_ | n)
  · exact (inferInstance : ZeroDimensionalSpace D)
  exact (inferInstance : ZeroDimensionalSpace ↥(Dᶜ))

/-- Clopen singletons distinguish all pairs that meet the isolated layer. -/
theorem diagonal [T1Space X] (hc : D.Countable) (hi : ∀ x ∈ D, IsOpen ({x} : Set X))
    (ho : ∀ x : X, IsOpen (insert x D)) : IsGδ (Set.diagonal X) := by
  let W := ⋃ x : X, (insert x D) ×ˢ (insert x D)
  let V (x : X) := ({x} : Set X) ×ˢ {x} ∪ ({x} : Set X)ᶜ ×ˢ ({x} : Set X)ᶜ
  have hw : IsOpen W := isOpen_iUnion fun x ↦ (ho x).prod (ho x)
  have hv (x : X) (hx : x ∈ D) : IsOpen (V x) :=
    ((hi x hx).prod (hi x hx)).union
      (isClosed_singleton.isOpen_compl.prod isClosed_singleton.isOpen_compl)
  have he : Set.diagonal X = W ∩ ⋂ x ∈ D, V x := by
    ext ⟨x, y⟩
    change x = y ↔ _
    constructor
    · rintro rfl
      refine ⟨mem_iUnion.mpr ⟨x, mem_insert _ _, mem_insert _ _⟩, mem_iInter₂.mpr ?_⟩
      intro i _
      by_cases hx : x = i
      · exact Or.inl ⟨hx, hx⟩
      exact Or.inr ⟨hx, hx⟩
    rintro ⟨h, h'⟩
    obtain ⟨z, hz⟩ := mem_iUnion.mp h
    by_cases hx : x ∈ D
    · rcases mem_iInter₂.mp h' x hx with h₁ | h₁
      · exact (show y = x from h₁.2).symm
      exact (h₁.1 rfl).elim
    by_cases hy : y ∈ D
    · rcases mem_iInter₂.mp h' y hy with h₁ | h₁
      · exact h₁.1
      exact (h₁.2 rfl).elim
    exact (hz.1.resolve_right hx).trans (hz.2.resolve_right hy).symm
  rw [he]
  exact hw.isGδ.inter (IsGδ.biInter_of_isOpen hc hv)

/-- All subsets of a countable dense set of clopen points are cozero. -/
theorem cozero [T1Space X] (hc : D.Countable) (hi : ∀ x ∈ D, IsOpen ({x} : Set X))
    (hd : Dense D) : CozeroComplementedSpace X := by
  constructor
  intro U _
  exact ⟨D \ U, CozeroMore.isolated (hc.mono sdiff_subset) (fun x hx ↦ hi x hx.1),
    disjoint_sdiff_right, hd.mono (fun x hx ↦ (em (x ∈ U)).imp_right fun hn ↦ ⟨hx, hn⟩)⟩

end TopologyByExample.TwoDiscreteLayers

namespace TopologyByExample.RationalExtensionPlane

private theorem add_point (x : RationalExtensionPlane) :
    IsOpen (insert x (toPlane ⁻¹' rationalPoints)) := by
  have he : insert x (toPlane ⁻¹' rationalPoints) =
      toPlane ⁻¹' insert (toPlane x) (rationalPoints ∩ univ) := by
    ext y
    simp [toPlane.injective.eq_iff]
  rw [he]
  exact isOpen_preimage_insert isOpen_univ (mem_univ _)

/-- Both rational points and the remaining points form discrete subspaces. -/
theorem countableDimensional : CountableDimensionalSpace RationalExtensionPlane :=
  TwoDiscreteLayers.dimension (fun _ hx ↦ isOpen_singleton hx) add_point

/-- The rational points left outside a cozero set are a cozero complement. -/
theorem cozeroComplemented : CozeroComplementedSpace RationalExtensionPlane := by
  apply TwoDiscreteLayers.cozero (countable_rationalPoints.preimage toPlane.injective)
    (fun _ hx ↦ isOpen_singleton hx)
  intro x
  simpa using preimage_interior_subset_closure univ
    (show x ∈ toPlane ⁻¹' interior univ by simp)

end TopologyByExample.RationalExtensionPlane

namespace TopologyByExample.StrongUltrafilter

private theorem isolated_nat (x) (hx : x ∈ range nat) : IsOpen ({x} : Set StrongUltrafilter) := by
  obtain ⟨n, rfl⟩ := hx
  exact isOpen_singleton_nat n

private theorem add_point (x : StrongUltrafilter) : IsOpen (insert x (range nat)) := by
  refine isOpen_iff.mpr fun F _ ↦ ?_
  exact Filter.mem_of_superset Filter.univ_mem fun n _ ↦ Or.inr (mem_range_self n)

/-- The natural numbers and the free ultrafilters form discrete subspaces. -/
theorem countableDimensional : CountableDimensionalSpace StrongUltrafilter :=
  TwoDiscreteLayers.dimension isolated_nat add_point

/-- A countable family of neighbourhoods cuts out the diagonal. -/
theorem gdeltaDiagonal : IsGδ (Set.diagonal StrongUltrafilter) := by
  have := totallySeparatedSpace
  exact TwoDiscreteLayers.diagonal (countable_range nat) isolated_nat add_point

end TopologyByExample.StrongUltrafilter
