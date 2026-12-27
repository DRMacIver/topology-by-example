/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Compactness.Lindelof
import TopologyByExample.Theorems.SeparationVariants

/-!
# Semiregular subspaces after countable deletions

If the original space is hereditarily Lindelöf and countably tight,
every semiregular subspace of its countable-deletion refinement is countable.
The same holds for every countable-dimensional subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- An open neighbourhood in a refined subspace has an ordinary witness
that misses its target there by only countably many points. -/
theorem open_in_subspace {A : Set (CountableDeletion X)} {U : Set A} (hu : IsOpen U)
    {p : A} (hp : p ∈ U) :
    ∃ V : Set X, IsOpen V ∧ out p.val ∈ V ∧ ∃ C : Set X, C.Countable ∧
      ∀ y : A, out y.val ∈ V → out y.val ∉ C → y ∈ U := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V, hv, hx, C, hc, ht⟩ := isOpenIff.mp hw p.val hp
  exact ⟨V, hv, hx, C, hc, fun y ↦ ht y.val⟩

variable [HereditarilyLindelofSpace X]

/-- Only countably many points of a subset have a neighbourhood meeting it
at most countably. -/
theorem countable_exceptions (S : Set X) :
    ∃ E : Set X, E.Countable ∧ ∀ x ∈ S \ E, ∀ V : Set X, IsOpen V →
      x ∈ V → ¬(S ∩ V).Countable := by
  let T := {V : Set X | IsOpen V ∧ (S ∩ V).Countable}
  obtain ⟨F, hf, he⟩ := eq_open_union_countable (fun V : T ↦ V.val) fun V ↦ V.property.1
  refine ⟨⋃ V ∈ F, S ∩ V.val, hf.biUnion (fun V _ ↦ V.property.2), ?_⟩
  intro x hx V hv hxv hc
  have hm : x ∈ ⋃ V ∈ F, V.val := by
    rw [he]
    exact mem_iUnion.mpr ⟨⟨V, hv, hc⟩, hxv⟩
  obtain ⟨W, hw, hxw⟩ := mem_iUnion₂.mp hm
  exact hx.2 (mem_iUnion₂.mpr ⟨W, hw, hx.1, hxw⟩)

variable [CountablyTightSpace X]

/-- Each semiregular subspace of the refinement is countable. -/
theorem countable_of_semiregular (A : Set (CountableDeletion X)) [SemiregularSpace A] :
    A.Countable := by
  let S := out '' A
  obtain ⟨E, he, he'⟩ := countable_exceptions S
  suffices h : S ⊆ E from
    ((he.preimage (f := out) (fun _ _ heq ↦ heq)).mono (image_subset_iff.mp h))
  rintro _ ⟨p, hp, rfl⟩
  by_contra h
  have hc : out p ∈ closure (S \ insert (out p) E) := by
    apply mem_closure_iff.mpr
    intro V hv hvp
    by_contra hn
    apply he' _ ⟨mem_image_of_mem _ hp, h⟩ V hv hvp
    exact (he.insert _).mono fun x hx ↦ by_contra fun h' ↦ hn ⟨x, hx.2, hx.1, h'⟩
  obtain ⟨C, hC, hc, hpC⟩ := CountablyTightSpace.out _ _ hc
  have ho := (isClosedOfCountable (hc.preimage (f := out) (fun _ _ heq ↦ heq))).isOpen_compl
  have hn := (ho.preimage (continuous_subtypeVal (p := (· ∈ A)))).mem_nhds
    (x := ⟨p, hp⟩) (fun h ↦ (hC h).2 (.inl rfl))
  have hb := SemiregularSpace.isTopologicalBasis (X := A)
  obtain ⟨K, hk, hpk, hs⟩ := hb.mem_nhds_iff.mp hn
  obtain ⟨V, hv, hpv, D, hd, hd'⟩ := open_in_subspace (hb.isOpen hk) hpk
  obtain ⟨_, hqv, hq⟩ := mem_closure_iff.mp hpC _ hv hpv
  obtain ⟨⟨q, hqa, rfl⟩, heq⟩ := hC hq
  let B := (Subtype.val : A → _) ⁻¹' (out ⁻¹' V \ out ⁻¹' E)
  have hoB : IsOpen B := ((hv.preimage continuousOut).sdiff
    (isClosedOfCountable (he.preimage (f := out) (fun _ _ heq ↦ heq)))).preimage
      continuous_subtypeVal
  have hqB : (⟨q, hqa⟩ : A) ∈ B := ⟨hqv, fun e ↦ heq (.inr e)⟩
  suffices hB : B ⊆ closure K from hs ((show interior (closure K) = K from hk).le
    (interior_maximal hB hoB hqB)) hq
  intro r hr
  apply mem_closure_iff.mpr
  intro U hu hru
  obtain ⟨W, hw, hrw, F, hf, hf'⟩ := open_in_subspace hu hru
  by_contra hn
  refine he' _ ⟨mem_image_of_mem _ r.property, hr.2⟩ _ (hv.inter hw)
    ⟨hr.1, hrw⟩ ((hd.union hf).mono ?_)
  rintro _ ⟨⟨y, hy, rfl⟩, hyv, hyw⟩
  by_contra he
  exact hn ⟨⟨y, hy⟩, hf' ⟨y, hy⟩ hyw (fun e ↦ he (.inr e)),
    hd' ⟨y, hy⟩ hyv (fun e ↦ he (.inl e))⟩

/-- Uncountable refinements cannot be semiregular. -/
theorem not_semiregular [Uncountable X] : ¬SemiregularSpace (CountableDeletion X) := by
  intro h
  have := (Homeomorph.semiregularSpace_iff (Homeomorph.Set.univ _)).mpr h
  exact not_countable (α := X)
    (countable_univ_iff.mp (countable_of_semiregular (univ : Set (CountableDeletion X))))

/-- A countable-dimensional refinement must be countable. -/
theorem countable_of_dimensional_via_semiregular
    [h : CountableDimensionalSpace (CountableDeletion X)] : Countable X := by
  obtain ⟨A, ha, hz⟩ := h.out
  have hc := countable_iUnion fun n ↦ countable_of_semiregular (A n)
  rw [ha] at hc
  exact countable_univ_iff.mp hc

/-- Uncountable spaces satisfying the hypotheses give refinements
outside the countable-dimensional class. -/
theorem not_countableDimensional [Uncountable X] :
    ¬CountableDimensionalSpace (CountableDeletion X) :=
  fun _ ↦ not_countable (α := X) countable_of_dimensional_via_semiregular

end TopologyByExample.CountableDeletion
