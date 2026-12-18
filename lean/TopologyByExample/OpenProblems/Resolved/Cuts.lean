/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Topology.Order.Separable

/-!
# Countable cuts from a dense Lindelöf subspace of the deleted square

For TBE-OP-4317, Bennett and Lutzer, *Open Problems in Topology II*,
Chapter 1, Question 11, second part. Even when the order has jumps,
a dense Lindelöf subspace off the diagonal gives a countable set meeting
all nonsingleton open convex sets. The isolated points are the only
remaining obstruction to separability.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Cuts

universe u
variable {X : Type u} [TopologicalSpace X]

section
variable [LinearOrder X] [OrderTopology X]

/-- At a jump we can use its lower endpoint as a cut. -/
private theorem cut {x y : X} (h : x < y) :
    ∃ t : X, x ∈ interior (Iic t) ∧ y ∈ interior (Ici t) := by
  by_cases hm : ∃ t, x < t ∧ t < y
  · obtain ⟨t, ht, ht'⟩ := hm
    exact ⟨t, interior_maximal Iio_subset_Iic_self isOpen_Iio ht,
      interior_maximal Ioi_subset_Ici_self isOpen_Ioi ht'⟩
  have hs : Iio y ⊆ Iic x := fun z hz ↦ le_of_not_gt fun hx ↦ hm ⟨z, hx, hz⟩
  exact ⟨x, interior_maximal hs isOpen_Iio h,
    interior_maximal Ioi_subset_Ici_self isOpen_Ioi h⟩

/-- A countable family of cuts meets every nonsingleton open convex set. -/
public theorem countable_cuts {D : Set {p : X × X // p.1 ≠ p.2}}
    (hd : Dense D) [LindelofSpace D] :
    ∃ C : Set X, C.Countable ∧
      ∀ V : Set X, IsOpen V → V.OrdConnected → V.Nontrivial → (V ∩ C).Nonempty := by
  let R (t : X) := (interior (Iic t) ×ˢ interior (Ici t)) ∪
    (interior (Ici t) ×ˢ interior (Iic t))
  let f : D → X × X := fun p ↦ p.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have ho (t : X) : IsOpen (f ⁻¹' R t) :=
    ((isOpen_interior.prod isOpen_interior).union
      (isOpen_interior.prod isOpen_interior)).preimage hf
  have cover : univ ⊆ ⋃ t, f ⁻¹' R t := by
    intro p _
    rcases lt_or_gt_of_ne p.val.property with h | h
    · obtain ⟨t, h₁, h₂⟩ := cut h
      exact mem_iUnion.mpr ⟨t, Or.inl ⟨h₁, h₂⟩⟩
    obtain ⟨t, h₁, h₂⟩ := cut h
    exact mem_iUnion.mpr ⟨t, Or.inr ⟨h₂, h₁⟩⟩
  obtain ⟨C, hc, hcover⟩ := isLindelof_univ.elim_countable_subcover _ ho cover
  refine ⟨C, hc, ?_⟩
  rintro V hV hv ⟨x, hx, y, hy, hxy⟩
  have hn : (Subtype.val ⁻¹' (V ×ˢ V) : Set {p : X × X // p.1 ≠ p.2}).Nonempty :=
    ⟨⟨(x, y), hxy⟩, hx, hy⟩
  obtain ⟨p, hp, h₁, h₂⟩ :=
    hd.exists_mem_open ((hV.prod hV).preimage continuous_subtypeVal) hn
  obtain ⟨t, ht, hpt⟩ := mem_iUnion₂.mp (hcover (mem_univ (⟨p, hp⟩ : D)))
  refine ⟨t, ?_, ht⟩
  rcases hpt with ⟨hl, hr⟩ | ⟨hl, hr⟩
  · exact hv.out h₁ h₂ ⟨interior_subset hl, interior_subset hr⟩
  exact hv.out h₂ h₁ ⟨interior_subset hr, interior_subset hl⟩

/-- With only countably many isolated points the cuts give a countable dense set. -/
public theorem separable_of_dense_lindelof_deleted_square
    (hi : {x : X | IsOpen ({x} : Set X)}.Countable)
    {D : Set {p : X × X // p.1 ≠ p.2}} (hd : Dense D) [LindelofSpace D] :
    SeparableSpace X := by
  obtain ⟨C, hc, h⟩ := countable_cuts hd
  refine ⟨_, hc.union hi, dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hv', hxv, hsub⟩ := exists_isOpen_ordConnected_mem_subset hu hx
  by_cases hn : V.Nontrivial
  · obtain ⟨t, ht, htc⟩ := h V hv hv' hn
    exact ⟨t, hsub ht, Or.inl htc⟩
  have he : V = {x} := Subset.antisymm
    (fun y hy ↦ show y = x from by_contra fun hne ↦ hn ⟨y, hy, x, hxv, hne⟩)
    (singleton_subset_iff.mpr hxv)
  exact ⟨x, hx, Or.inr (he ▸ hv : IsOpen ({x} : Set X))⟩

end

private theorem countable_isolated (hccc : topCellularity X ≤ ℵ₀) :
    {x : X | IsOpen ({x} : Set X)}.Countable := by
  let S := {x : X | IsOpen ({x} : Set X)}
  let F := (fun x : X ↦ ({x} : Set X)) '' S
  have hF : #F ≤ topCellularity X := by
    refine le_csSup ?_ ⟨F, ?_, ?_, rfl⟩
    · refine ⟨#(Set X), ?_⟩
      rintro κ ⟨T, _, _, rfl⟩
      exact Cardinal.mk_set_le T
    · rintro _ ⟨x, hx, rfl⟩
      exact ⟨hx, singleton_nonempty _⟩
    rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
    exact disjoint_singleton.mpr fun h ↦ hne (congrArg singleton h)
  exact countable_of_injective_of_countable_image
    (show Set.InjOn (fun x : X ↦ ({x} : Set X)) S from
      fun _ _ _ _ h ↦ singleton_injective h)
    (Cardinal.le_aleph0_iff_set_countable.mp (hF.trans hccc))

/-- TBE-OP-4317. No Souslin line admits a dense Lindelöf subspace off the diagonal. -/
public theorem disproved : ¬ Opit2Ch01To17.BennettLutzerSouslinOffDiagonalDenseLindelof := by
  rintro ⟨Y, t, ⟨⟨o, ho⟩, hccc, hns⟩, D, hd, hl⟩
  exact hns (separable_of_dense_lindelof_deleted_square (countable_isolated hccc) hd)

end TopologyByExample.OpenProblems.Resolved.Cuts
