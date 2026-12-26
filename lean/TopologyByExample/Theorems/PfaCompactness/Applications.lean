/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.SpreadLindelofPFA
public import TopologyByExample.Theorems.CountableSpread

/-!
# Consequences of open coloring and the exclusion of regular S-spaces

The initial Franklin–Rajagopalan space is always a γℕ-space. Applying the open coloring
theorem of Nyikos, Soukup and Veličković to that subspace rules out complete normality
of the full space independently of the tower number. We also record the specialization
of Todorčević's theorem on countable spread to hereditarily separable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace FranklinRajagopalanInitial

open FranklinRajagopalan

/-- The isolated natural points are dense in the initial space. -/
theorem dense_range_natPoint : Dense (range natPoint) := by
  intro x
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
  exact dense_range_nat x.val

/-- The remainder after removing the isolated natural points is a copy of `ω₁`. -/
theorem remainder_homeomorphic :
    Nonempty (↥(range natPoint)ᶜ ≃ₜ OmegaOne) := by
  have h : (range natPoint)ᶜ = range indexPoint := by
    ext y
    constructor
    · intro hy
      obtain ⟨n, rfl⟩ | ⟨x, rfl⟩ := natPoint_or_indexPoint y
      · exact (hy (mem_range_self n)).elim
      exact mem_range_self x
    · rintro ⟨x, rfl⟩ ⟨n, hn⟩
      exact nat_ne_index n _ (congrArg Subtype.val hn)
  rw [h]
  exact ⟨isClosedEmbedding_indexPoint.isEmbedding.toHomeomorph.symm⟩

/-- Under OCA the initial Franklin–Rajagopalan space fails complete normality. -/
theorem not_completelyNormalSpace_of_oca (h : SetTheory.OCA) :
    ¬CompletelyNormalSpace FranklinRajagopalanInitial := by
  apply CompactHausdorff.oca_not_completelyNormal_of_gammaNSpace h
    (countable_range natPoint) _ _ dense_range_natPoint remainder_homeomorphic
  · exact isOpen_of_forall_eq_natPoint fun _ ⟨n, hn⟩ ↦ ⟨n, hn.symm⟩
  · rw [← isDiscrete_iff_discreteTopology, isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨n, rfl⟩
    exact ⟨{natPoint n}, isOpen_of_forall_eq_natPoint (fun _ h ↦ ⟨n, h⟩), by simp⟩

end FranklinRajagopalanInitial

/-- OCA rules out complete normality for the full Franklin–Rajagopalan space. -/
theorem FranklinRajagopalan.not_completelyNormalSpace_of_oca (h : SetTheory.OCA) :
    ¬CompletelyNormalSpace FranklinRajagopalan := fun hcn ↦
  FranklinRajagopalanInitial.not_completelyNormalSpace_of_oca h
    (FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace hcn)

/-- Under PFA every regular hereditarily separable space is hereditarily Lindelöf. -/
theorem NoS.hereditarilyLindelof_of_pfa (h : SetTheory.PFA)
    {X : Type*} [TopologicalSpace X] [RegularSpace X] [HereditarilySeparableSpace X] :
    HereditarilyLindelofSpace X := by
  have : CountableSpread X := countableSpread_of_hereditarilySeparable
  exact NoS.pfa_regular h

end TopologyByExample
