/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Noetherian well-filtered and sober spaces are separable

Every Noetherian well-filtered topological space is quasi-sober, and every Noetherian
quasi-sober (in particular, Noetherian sober) topological space is separable (in fact, admits
a finite dense subset consisting of one generic point per irreducible component).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every Noetherian well-filtered topological space is quasi-sober: for any irreducible closed
set `S`, the family of open sets meeting `S` is a filtered family of compact saturated sets whose
intersection cannot miss `S`, yielding a generic point of `S`. -/
theorem noetherian_wellFiltered_quasiSober {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [hWF : WellFilteredSpace X] : QuasiSober X := by
  refine ⟨fun {S} hSirr hScl ↦ ?_⟩
  let 𝒦 : Set (Set X) := {U : Set X | IsOpen U ∧ (U ∩ S).Nonempty}
  have h𝒦ne : 𝒦.Nonempty := ⟨univ, isOpen_univ, hSirr.nonempty.imp fun x hx ↦ ⟨trivial, hx⟩⟩
  have h𝒦dir : DirectedOn (· ⊇ ·) 𝒦 := by
    intro U hU V hV
    have hinter : (S ∩ (U ∩ V)).Nonempty :=
      hSirr.isPreirreducible U V hU.1 hV.1 (by rw [inter_comm]; exact hU.2)
        (by rw [inter_comm]; exact hV.2)
    refine ⟨U ∩ V, ⟨hU.1.inter hV.1, by rwa [inter_comm]⟩, inter_subset_left, inter_subset_right⟩
  have h𝒦cs : ∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K := fun K hK ↦
    ⟨NoetherianSpace.isCompact K, IsOpen.isSaturated hK.1⟩
  by_contra hno
  have hsInter : ⋂₀ 𝒦 ⊆ Sᶜ := by
    intro x hx hxS
    have hcl_sub : closure ({x} : Set X) ⊆ S :=
      hScl.closure_subset_iff.2 (singleton_subset_iff.2 hxS)
    have hcl_ne : closure ({x} : Set X) ≠ S := fun hEq ↦ hno ⟨x, hEq⟩
    have hne : (S \ closure ({x} : Set X)).Nonempty :=
      sdiff_nonempty.2 fun hsub ↦ hcl_ne (subset_antisymm hcl_sub hsub)
    have hUmem : (closure ({x} : Set X))ᶜ ∈ 𝒦 := by
      refine ⟨isClosed_closure.isOpen_compl, ?_⟩
      obtain ⟨y, hyS, hycl⟩ := hne
      exact ⟨y, hycl, hyS⟩
    exact hx _ hUmem (subset_closure rfl)
  obtain ⟨U, hU𝒦, hUsub⟩ := hWF.exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦cs Sᶜ
    hScl.isOpen_compl hsInter
  obtain ⟨y, hyU, hyS⟩ := hU𝒦.2
  exact hUsub hyU hyS

/-- Every Noetherian quasi-sober topological space is separable: it has only finitely many
irreducible components, and choosing a generic point in each yields a finite dense subset. -/
theorem noetherian_quasiSober_separable {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [hQS : QuasiSober X] : SeparableSpace X := by
  have hfin : (irreducibleComponents X).Finite := NoetherianSpace.finite_irreducibleComponents
  have hgen : ∀ C ∈ irreducibleComponents X, ∃ x : X, IsGenericPoint x C := fun C hC ↦
    hQS.sober hC.1 (isClosed_of_mem_irreducibleComponents C hC)
  choose g hg using hgen
  let D : Set X := range fun C : irreducibleComponents X ↦ g C.val C.property
  have hDcnt : D.Countable := by
    have : Finite (irreducibleComponents X) := hfin.to_subtype
    exact (finite_range _).countable
  have hDdense : Dense D := by
    intro x
    obtain ⟨C, hCmem, hxC⟩ : ∃ C ∈ irreducibleComponents X, x ∈ C := by
      have : x ∈ ⋃₀ irreducibleComponents X := by rw [sUnion_irreducibleComponents]; trivial
      exact mem_sUnion.1 this
    have hgx : g C hCmem ∈ D := ⟨⟨C, hCmem⟩, rfl⟩
    have hcl_eq : closure ({g C hCmem} : Set X) = C := hg C hCmem
    exact closure_mono (singleton_subset_iff.2 hgx) (hcl_eq.symm ▸ hxC)
  exact ⟨⟨D, hDcnt, hDdense⟩⟩

/-- Every Noetherian well-filtered topological space is separable. -/
theorem noetherian_wellFiltered_separable {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [WellFilteredSpace X] : SeparableSpace X :=
  have _ : QuasiSober X := noetherian_wellFiltered_quasiSober
  noetherian_quasiSober_separable

end TopologyByExample
