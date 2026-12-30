/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.PointedComponentCodes
import TopologyByExample.Theorems.BasisMultiplicityComponents
import TopologyByExample.Theorems.RigidT0

/-!
# Locally finite bases and the size of the homeomorphism group

A locally finite base makes each connected component a second-countable
Alexandrov space. If the homeomorphism group is abelian or countable,
then each least open neighbourhood comes from countably many points.
This gives countable components, so the bound by pointed components applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.HasLocallyFiniteBase

variable {X : Type*} [TopologicalSpace X]

private theorem countable_subspace
    (hg : AbelianHomeomorphismGroup X ∨ CountableHomeomorphismGroup X)
    (S : Set X) [AlexandrovDiscrete S] [SecondCountableTopology S] : Countable S := by
  classical
  have hb := isBasis_countableBasis S
  have hmem (x : S) : nhdsKer {x} ∈ countableBasis S := by
    obtain ⟨V, hv, hx, hs⟩ :=
      hb.exists_subset_of_mem_open (subset_nhdsKer (mem_singleton x)) isOpen_nhdsKer
    rwa [← Subset.antisymm hs (nhdsKer_minimal (singleton_subset_iff.mpr hx) (hb.isOpen hv))]
  let f (x : S) := (⟨nhdsKer {x}, hmem x⟩ : countableBasis S)
  have := (countable_countableBasis S).to_subtype
  apply Set.Countable.of_preimage_singleton (f := f)
  intro U
  apply countable_of_injective_of_countable_image (f := (Subtype.val : S → X))
    Subtype.val_injective.injOn
  apply HomeoGroups.countable_of_transpositions hg
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ _
  have he : f x = f y := (show f x = U from hx).trans (show f y = U from hy).symm
  have hker : nhdsKer {x} = nhdsKer {y} := congrArg Subtype.val he
  have hin : Inseparable x y := by
    change 𝓝 x = 𝓝 y
    rw [← principal_nhdsKer_singleton, ← principal_nhdsKer_singleton, hker]
  exact ⟨RigidT0.swapHomeomorph (hin.map continuous_subtypeVal), Equiv.swap_apply_left _ _,
    Equiv.swap_apply_right _ _, fun _ _ hzx hzy ↦ Equiv.swap_apply_of_ne_of_ne hzx hzy⟩

private theorem cardinality (h : HasLocallyFiniteBase X)
    (hg : AbelianHomeomorphismGroup X ∨ CountableHomeomorphismGroup X) : #X ≤ 𝔠 := by
  have : AlexandrovDiscrete X := h.pointFinite.alexandrov
  apply HomeoGroups.cardinality_of_countable_components hg
  intro x
  have : AlexandrovDiscrete (connectedComponent x) := IsInducing.subtypeVal.alexandrovDiscrete
  have : PreconnectedSpace (connectedComponent x) :=
    Subtype.preconnectedSpace isPreconnected_connectedComponent
  have hl : HasLocallyCountableBase (connectedComponent x) :=
    BasisMultiplicity.locallyCountable.mpr
      ((BasisMultiplicity.locallyCountable.mp h.locallyCountable).of_isInducing
        IsInducing.subtypeVal)
  have := hl.secondCountable_of_preconnected
  exact countable_coe_iff.mp (countable_subspace hg _)

/-- A locally finite base and commuting autohomeomorphisms bound the cardinality
by the continuum. -/
theorem cardinality_of_abelian [AbelianHomeomorphismGroup X] (h : HasLocallyFiniteBase X) :
    #X ≤ 𝔠 :=
  cardinality h (.inl inferInstance)

/-- A locally finite base and countably many autohomeomorphisms bound the
cardinality by the continuum. -/
theorem cardinality_of_countable [CountableHomeomorphismGroup X] (h : HasLocallyFiniteBase X) :
    #X ≤ 𝔠 :=
  cardinality h (.inr inferInstance)

end TopologyByExample.HasLocallyFiniteBase
