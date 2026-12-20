/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PSpaces
import Mathlib.Topology.Separation.Regular

/-!
# Separation and σ-locally finite networks

A set is a Gδ if, in an open neighbourhood of it, each point outside it
has a neighbourhood whose closure misses the set. Apply this to singletons
in Hausdorff charts and to the diagonal in a Urysohn space. For P-spaces
one can arrange that only countably many network members meet a
neighbourhood, and deduce the existence of a least neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.NetworkSeparation

variable {X : Type*} [TopologicalSpace X] [SigmaLocallyFiniteNetwork X]

/-- An open neighbourhood of the set suffices for the local closure test. -/
theorem gdelta {s U : Set X} (hu : IsOpen U) (hs : s ⊆ U)
    (h : ∀ x ∈ U, x ∉ s → ∃ V ∈ 𝓝 x, closure V ⊆ sᶜ) : IsGδ s := by
  obtain ⟨N, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let C (n : ℕ) := ⋃ a : {a : N n // closure (a : Set X) ⊆ sᶜ}, closure (a.val : Set X)
  have hc (n : ℕ) : IsClosed (C n) :=
    ((hf n).closure.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  have he : s = U ∩ ⋂ n, (C n)ᶜ := by
    refine Subset.antisymm (fun x hx ↦ ⟨hs hx, mem_iInter.mpr fun n hm ↦ ?_⟩) ?_
    · obtain ⟨a, ha⟩ := mem_iUnion.mp hm
      exact a.property ha hx
    rintro x ⟨hxu, hx⟩
    by_contra hxs
    obtain ⟨V, hv, hv'⟩ := h x hxu hxs
    obtain ⟨A, ha, hxa, hav⟩ := hn x _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hv)
    obtain ⟨n, hna⟩ := mem_iUnion.mp ha
    have hcl := (closure_mono (hav.trans interior_subset)).trans hv'
    exact mem_iInter.mp hx n (mem_iUnion.mpr ⟨⟨⟨A, hna⟩, hcl⟩, subset_closure hxa⟩)
  rw [he]
  exact hu.isGδ.inter (IsGδ.iInter fun n ↦ (hc n).isOpen_compl.isGδ)

/-- A Hausdorff neighbourhood of the given point suffices. -/
theorem point [LocallyHausdorffSpace X] (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
  have ho : IsOpen (interior s) := isOpen_interior
  have hx := mem_interior_iff_mem_nhds.mpr hs
  have : T2Space (interior s) :=
    (IsEmbedding.inclusion (interior_subset : interior s ⊆ s)).t2Space
  apply gdelta ho (singleton_subset_iff.mpr hx)
  intro y hy hn
  have hne : (⟨y, hy⟩ : interior s) ≠ ⟨x, hx⟩ := fun he ↦ hn (congrArg Subtype.val he)
  obtain ⟨A, B, ha, hb, hya, hxb, hd⟩ := t2_separation hne
  refine ⟨_, (ho.isOpenMap_subtypeVal A ha).mem_nhds ⟨_, hya, rfl⟩, ?_⟩
  rintro _ hz rfl
  exact disjoint_left.mp ((disjoint_image_of_injective Subtype.val_injective hd).closure_left
    (ho.isOpenMap_subtypeVal B hb)) hz ⟨_, hxb, rfl⟩

/-- Disjoint closed neighbourhoods give the closure test for the diagonal. -/
theorem diagonal [T25Space X] : IsGδ (diagonal X) := by
  have : SigmaLocallyFiniteNetwork (X × X) := NetworkPairs.prod
  apply gdelta isOpen_univ (subset_univ _)
  rintro ⟨x, y⟩ _ hn
  obtain ⟨A, ha, B, hb, hd⟩ := exists_nhds_disjoint_closure (show x ≠ y from hn)
  refine ⟨A ×ˢ B, prod_mem_nhds ha hb, ?_⟩
  rw [closure_prod_eq]
  rintro ⟨z, w⟩ ⟨hz, hw⟩ he
  exact disjoint_left.mp hd hz ((show z = w from he).symm ▸ hw)

omit [SigmaLocallyFiniteNetwork X] in
/-- In a P-space one neighbourhood can meet only countably many members
of a given σ-locally finite network. -/
private theorem countable_near [PSpace X] (N : ℕ → Set (Set X))
    (hf : ∀ n, LocallyFinite (fun A : N n ↦ (A : Set X))) (x : X) :
    ∃ T : Set X, IsOpen T ∧ x ∈ T ∧ {A ∈ ⋃ n, N n | (A ∩ T).Nonempty}.Countable := by
  choose V hv hfin using fun n ↦ hf n x
  refine ⟨⋂ n, interior (V n), PSpace.isOpen_iInter _ (fun _ ↦ isOpen_interior),
    mem_iInter.mpr (fun n ↦ mem_interior_iff_mem_nhds.mpr (hv n)), ?_⟩
  refine (countable_iUnion fun n ↦ (hfin n).countable.image
    (fun A : N n ↦ (A : Set X))).mono ?_
  rintro A ⟨ha, y, hy, ht⟩
  obtain ⟨n, hna⟩ := mem_iUnion.mp ha
  exact mem_iUnion.mpr ⟨n, ⟨A, hna⟩, ⟨y, hy, interior_subset (mem_iInter.mp ht n)⟩, rfl⟩

/-- A P-space with a σ-locally finite network is Alexandrov. -/
theorem alexandrov [PSpace X] : AlexandrovDiscrete X := by
  obtain ⟨N, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  constructor
  intro S hs
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  obtain ⟨T, ht, hxt, hc⟩ := countable_near N hf x
  let B := {A ∈ ⋃ n, N n | (A ∩ T).Nonempty ∧ ¬A ⊆ ⋂₀ S}
  have hbc : B.Countable := by
    apply hc.mono
    rintro A ⟨ha, hm, -⟩
    exact ⟨ha, hm⟩
  have : Countable B := hbc.to_subtype
  have bad (A : B) : ∃ U ∈ S, ¬A.val ⊆ U := by
    by_contra! h
    exact A.property.2.2 (subset_sInter h)
  choose U hu hb using bad
  have ho := ht.inter (PSpace.isOpen_iInter U (fun A ↦ hs _ (hu A)))
  have hxu := mem_iInter.mpr (fun A ↦ mem_sInter.mp hx _ (hu A))
  refine mem_of_superset (ho.mem_nhds ⟨hxt, hxu⟩) fun y hy ↦ ?_
  obtain ⟨A, ha, hya, hau⟩ := hn y _ ho hy
  by_contra h
  let a : B := ⟨A, ha, ⟨y, hya, hy.1⟩, fun h' ↦ h (h' hya)⟩
  exact hb a (hau.trans (inter_subset_right.trans (iInter_subset U a)))

end TopologyByExample.NetworkSeparation
