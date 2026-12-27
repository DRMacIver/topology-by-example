/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofPartition
public import TopologyByExample.Cardinals.UnionsOfImages
public import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Tactic.TypeStar

/-!
# A discrete image realising the Lindelöf degree

In a locally Lindelöf para-Lindelöf space the quotient by a partition
into Lindelöf clopen sets captures the Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace Function

namespace TopologyByExample.Cardinals

universe u

variable {X D : Type u} [TopologicalSpace X] {f : X → D}

/-- The Lindelöf degree is determined by the number of nonempty Lindelöf fibres
of a locally constant map. -/
theorem lindelofDegree_of_locallyConstant (hf : IsLocallyConstant f) (hs : Surjective f)
    (hl : ∀ d, IsLindelof (f ⁻¹' {d})) : lindelofDegree X = max ℵ₀ #D := by
  let F (d : D) := f ⁻¹' {d}
  have he : ⋃ d, F d = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨f x, rfl⟩
  apply le_antisymm
  · let g (d : D) := (Subtype.val : F d → X)
    have hc : ⋃ d, range (g d) = univ := by simpa only [g, Subtype.range_val] using he
    refine lindelofDegree_le_of_ranges (le_max_left _ _) (le_max_right _ _)
      (fun d ↦ (show Continuous (g d) from continuous_subtypeVal)) hc fun d ↦ ?_
    exact (lindelofDegree_eq_aleph0_iff.mpr
      (isLindelof_iff_lindelofSpace.mp (hl d))).trans_le (le_max_left _ _)
  refine max_le (aleph0_le_lindelofDegree _) ?_
  obtain ⟨S, hm, hc⟩ := exists_indexed_subcover_of_lindelofDegree_le
    (le_refl (lindelofDegree X)) (U := F) (fun d ↦ hf {d}) he
  have hs' : S = univ := by
    refine eq_univ_of_forall fun d ↦ ?_
    obtain ⟨x, rfl⟩ := hs d
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hc.ge (mem_univ x))
    exact (show f x = j from hx).symm ▸ hj
  simpa only [hs', mk_univ, lift_id] using hm

/-- A discrete quotient realises the Lindelöf degree, with its usual infinite floor. -/
theorem exists_discrete_quotient [LocallyLindelofSpace X] [ParaLindelofSpace X] :
    ∃ (D : Type u) (f : X → D), IsLocallyConstant f ∧ Surjective f ∧
      (∀ d, IsLindelof (f ⁻¹' {d})) ∧ lindelofDegree X = max ℵ₀ #D := by
  obtain ⟨P, hp, hd, hc⟩ := LocallyLindelofSpace.clopen_partition (X := X)
  choose p h hh using fun x : X ↦ Refinements.member hp x
  let f := rangeFactorization p
  have he (d : range p) : f ⁻¹' {d} = d.val := by
    ext x
    refine ⟨fun hx ↦ (show p x = d.val from congrArg Subtype.val
      (show f x = d from hx)) ▸ hh x, fun hx ↦ ?_⟩
    apply Subtype.ext
    obtain ⟨y, hy⟩ := d.property
    rw [← hy] at hx ⊢
    by_contra hn
    exact disjoint_left.mp (hd (h x) (h y) hn) (hh x) hx
  have hl (d : range p) : IsClopen (f ⁻¹' {d}) ∧ IsLindelof (f ⁻¹' {d}) := by
    rw [he]
    obtain ⟨x, hx⟩ := d.property
    rw [← hx]
    exact hc _ (h x)
  have hf : IsLocallyConstant f := IsLocallyConstant.iff_isOpen_fiber.mpr fun d ↦ (hl d).1.isOpen
  have hs : Surjective f := rangeFactorization_surjective
  exact ⟨_, f, hf, hs, fun d ↦ (hl d).2,
    lindelofDegree_of_locallyConstant hf hs fun d ↦ (hl d).2⟩

end TopologyByExample.Cardinals
