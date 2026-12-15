/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Finite

/-!
# The Lindelöf degree of a finite space

In a finite space the inclusion-maximal least neighbourhoods form an irredundant
open cover refining every open cover. Their number is the unfloored Lindelöf degree.
Under T₀ this is exactly the number of closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.Cardinals.Unfloored

universe u

/-- The least cardinal bounding the size of subcovers, with no infinite floor. -/
noncomputable abbrev lindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topLindelofDegree X

variable (X : Type u) [TopologicalSpace X]

/-- Restoring the infinite floor recovers the classical Lindelöf degree. -/
theorem lindelofDegree_eq_max :
    Cardinals.lindelofDegree X = max ℵ₀ (lindelofDegree X) := rfl

/-- The inclusion-maximal members of the collection of singleton neighbourhood kernels. -/
def maximalKernels : Set (Set X) :=
  {V | Maximal (· ∈ range fun x : X ↦ nhdsKer {x}) V}

/-- In a finite space every point belongs to some maximal kernel. -/
theorem sUnion_maximalKernels [Finite X] : ⋃₀ maximalKernels X = univ := by
  refine sUnion_eq_univ_iff.2 fun x ↦ ?_
  obtain ⟨V, hsub, hV⟩ := Finite.exists_le_maximal
    (p := (· ∈ range fun y : X ↦ nhdsKer {y})) (a := nhdsKer {x}) ⟨x, rfl⟩
  exact ⟨V, hV, hsub (subset_nhdsKer (mem_singleton x))⟩

/-- Given any open cover, each maximal kernel lies in one member of the cover. -/
theorem exists_superset_of_mem_maximalKernels {U : Set (Set X)}
    (ho : ∀ W ∈ U, IsOpen W) (hc : ⋃₀ U = univ) {V : Set X} (hV : V ∈ maximalKernels X) :
    ∃ W ∈ U, V ⊆ W := by
  obtain ⟨x, rfl⟩ := hV.1
  obtain ⟨W, hW, hx⟩ := sUnion_eq_univ_iff.mp hc x
  exact ⟨W, hW, nhdsKer_minimal (singleton_subset_iff.2 hx) (ho W hW)⟩

/-- A subcover of the maximal kernels contains every maximal kernel. -/
theorem maximalKernels_irredundant [AlexandrovDiscrete X] {U : Set (Set X)}
    (hU : U ⊆ maximalKernels X) (hc : ⋃₀ U = univ) : U = maximalKernels X := by
  have ho (W) (hW : W ∈ U) : IsOpen W := by
    obtain ⟨x, rfl⟩ := (hU hW).1
    exact isOpen_nhdsKer
  apply hU.antisymm
  intro V hV
  obtain ⟨W, hW, hsub⟩ := exists_superset_of_mem_maximalKernels X ho hc hV
  exact (hsub.antisymm (hV.2 (hU hW).1 hsub)).symm ▸ hW

/-- In a finite space the unfloored Lindelöf degree counts the maximal kernels. -/
theorem lindelofDegree_eq_mk_maximalKernels [Finite X] :
    lindelofDegree X = #(maximalKernels X) := by
  apply le_antisymm
  · refine csInf_le (OrderBot.bddBelow _) ?_
    intro U ho hc
    choose f hf hsub using fun V : maximalKernels X ↦
      exists_superset_of_mem_maximalKernels X ho hc V.property
    refine ⟨range f, range_subset_iff.2 hf, mk_range_le, sUnion_eq_univ_iff.2 ?_⟩
    intro x
    obtain ⟨V, hV, hx⟩ := sUnion_eq_univ_iff.mp (sUnion_maximalKernels X) x
    exact ⟨_, mem_range_self ⟨V, hV⟩, hsub ⟨V, hV⟩ hx⟩
  · refine le_csInf ⟨#(Set X), fun U _ hc ↦ ⟨U, Subset.rfl, mk_set_le U, hc⟩⟩ ?_
    intro κ hκ
    have ho (V) (hV : V ∈ maximalKernels X) : IsOpen V := by
      obtain ⟨x, rfl⟩ := hV.1
      exact isOpen_nhdsKer
    obtain ⟨U, hU, hle, hc⟩ := hκ _ ho (sUnion_maximalKernels X)
    exact maximalKernels_irredundant X hU hc ▸ hle

/-- In a T₀ space a singleton kernel is maximal exactly at a closed point. -/
theorem nhdsKer_mem_maximalKernels_iff [T0Space X] (x : X) :
    nhdsKer {x} ∈ maximalKernels X ↔ IsClosed ({x} : Set X) := by
  rw [← closure_subset_iff_isClosed]
  constructor
  · intro hx y hy
    have hxy := specializes_iff_mem_closure.2 hy
    have hsub := hx.2 (show nhdsKer {y} ∈ range (fun z : X ↦ nhdsKer {z}) from ⟨y, rfl⟩)
      (specializes_iff_nhdsKer_subset.1 hxy)
    exact mem_singleton_iff.2 (((specializes_iff_nhdsKer_subset.2 hsub).antisymm hxy).eq)
  · intro hx
    refine ⟨⟨x, rfl⟩, ?_⟩
    rintro _ ⟨y, rfl⟩ hsub
    have hxy : x ⤳ y := specializes_iff_nhdsKer_subset.2 hsub
    obtain rfl := mem_singleton_iff.1 (hx (specializes_iff_mem_closure.1 hxy))
    exact le_rfl

/-- In a finite T₀ space the unfloored Lindelöf degree counts the closed points. -/
theorem lindelofDegree_eq_mk_closed [Finite X] [T0Space X] :
    lindelofDegree X = #{x : X | IsClosed ({x} : Set X)} := by
  have h : maximalKernels X = (fun x : X ↦ nhdsKer {x}) '' {x | IsClosed ({x} : Set X)} := by
    ext V
    constructor
    · intro hV
      obtain ⟨x, rfl⟩ := hV.1
      exact ⟨x, (nhdsKer_mem_maximalKernels_iff X x).1 hV, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact (nhdsKer_mem_maximalKernels_iff X x).2 hx
  rw [lindelofDegree_eq_mk_maximalKernels, h]
  apply mk_image_eq
  intro x y hxy
  apply nhds_injective
  rw [← principal_nhdsKer_singleton, ← principal_nhdsKer_singleton]
  exact congrArg Filter.principal hxy

end TopologyByExample.Cardinals.Unfloored
