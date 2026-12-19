/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperSetFinsetReal
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# Singleton faces and contraction in the upper set topology

The singleton faces form a closed discrete copy of the real numbers with the discrete
topology. Adjoining one fixed vertex to every face dominates both the identity and a
constant and gives a contraction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UpperSetFinsetReal

/-- Arbitrary intersections of upper sets are upper sets. -/
theorem alexandrovDiscrete : AlexandrovDiscrete Space where
  isOpen_sInter _ h := isOpen_iff.mpr fun _ _ hxy hx u hu ↦ isOpen_iff.mp (h _ hu) hxy (hx u hu)

private theorem le_single {s : Space} {r : ℝ} (hs : s ≤ single r) : s = single r := by
  obtain ⟨p, hp⟩ := s.property
  have hsub : s.val ⊆ ({r} : Finset ℝ) := hs
  obtain rfl : p = r := Finset.mem_singleton.mp (hsub hp)
  exact le_antisymm hs (show ({p} : Finset ℝ) ⊆ s.val from Finset.singleton_subset_iff.mpr hp)

/-- The singleton faces form a closed discrete set of size continuum. -/
theorem closedDiscreteContinuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  refine ⟨range single, isOpen_compl_iff.mp (isOpen_iff.mpr ?_),
    isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, ?_⟩
  · rintro x _ hxy hx ⟨r, rfl⟩
    exact hx ⟨r, (le_single hxy).symm⟩
  · rintro _ ⟨r, rfl⟩
    refine ⟨Ici (single r), isOpen_iff.mpr (IsUpperSet.Ici _), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨self_mem_Ici, mem_range_self _⟩)⟩
    rintro _ ⟨h, q, rfl⟩
    exact (le_single (show single r ≤ single q from h)).symm
  · rw [← Cardinal.mk_real]
    refine Cardinal.mk_le_of_injective (f := fun r ↦
      (⟨single r, mem_range_self r⟩ : range single)) ?_
    intro p q h
    have he : ({p} : Finset ℝ) = {q} :=
      congrArg (fun x : range single ↦ x.val.val) h
    exact Finset.mem_singleton.mp (he ▸ Finset.mem_singleton_self p)

private theorem specializes_of_le {x y : Space} (h : x ≤ y) : y ⤳ x :=
  specializes_iff_forall_open.mpr fun _ hu hx ↦ isOpen_iff.mp hu h hx

/-- Adjoining a fixed vertex gives a homotopy from the identity to a constant. -/
theorem contractibleSpace : ContractibleSpace Space := by
  let p := single 0
  let add (s : Space) : Space :=
    ⟨s.val ∪ p.val, s.property.mono Finset.subset_union_left⟩
  have hcont : Continuous add := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr ?_
    intro s t hst hs
    exact isOpen_iff.mp hu (show add s ≤ add t from
      Finset.union_subset_union (show s.val ⊆ t.val from hst) (Finset.Subset.refl _)) hs
  let g : C(Space, Space) := ⟨add, hcont⟩
  have hid : ∀ x, g x ⤳ x :=
    fun x ↦ specializes_of_le (show x.val ⊆ x.val ∪ p.val from Finset.subset_union_left)
  have hp : ∀ x, g x ⤳ p :=
    fun x ↦ specializes_of_le (show p.val ⊆ x.val ∪ p.val from Finset.subset_union_right)
  refine (contractible_iff_id_nullhomotopic Space).mpr ⟨p, ?_⟩
  exact (SpecializationContractions.homotopic_of_specializes
    (f := g) (g := ContinuousMap.id Space) hid).symm.trans
    (SpecializationContractions.homotopic_of_specializes
      (f := g) (g := ContinuousMap.const Space p) hp)

end TopologyByExample.UpperSetFinsetReal
