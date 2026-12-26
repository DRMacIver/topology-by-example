/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerTransfers
import Mathlib.Topology.Maps.Proper.Basic

/-!
# The D-space property and a compact factor

Finitely many assigned neighbourhoods cover a compact fibre. Their union
contains all fibres over a neighbourhood of its index. A closed discrete
kernel in the base thus gives a kernel in the product with finite fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.VanDouwenDSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A set with all subsets closed in the ambient space is closed discrete. -/
theorem closedDiscrete_of_subsets {S : Set X} (h : ∀ T ⊆ S, IsClosed T) :
    IsClosed S ∧ IsDiscrete S :=
  ⟨h S subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr fun T ht ↦
    ⟨T, h T ht, inter_eq_left.mpr ht⟩⟩

private theorem finite_fibres [T1Space Y] {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (F : X → Finset Y) : IsClosed {p : X × Y | p.1 ∈ D ∧ p.2 ∈ F p.1} ∧
      IsDiscrete {p : X × Y | p.1 ∈ D ∧ p.2 ∈ F p.1} := by
  apply closedDiscrete_of_subsets
  intro T ht
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨x, y⟩ hxy
  by_cases hx : x ∈ D
  · obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    have hux : x ∈ U := (show x ∈ U ∩ D from he.symm ▸ mem_singleton _).1
    have hf : (Prod.mk x ⁻¹' T).Finite :=
      (F x).finite_toSet.subset (fun _ hz ↦ (ht hz).2)
    refine ⟨U ×ˢ (Prod.mk x ⁻¹' T)ᶜ, ?_, hu.prod hf.isClosed.isOpen_compl, hux, hxy⟩
    rintro ⟨a, b⟩ ⟨ha, hb⟩ h
    have hh : a ∈ U ∩ D := ⟨ha, (ht h).1⟩
    rw [he, mem_singleton_iff] at hh
    subst a
    exact hb h
  exact ⟨Prod.fst ⁻¹' Dᶜ, fun _ hp h ↦ hp (ht h).1, hc.isOpen_compl.preimage continuous_fst, hx⟩

/-- The product of a D-space with a compact T₁ space is a D-space. -/
theorem prod_compact [CompactSpace Y] [T1Space Y] (h : VanDouwenDSpace X) :
    VanDouwenDSpace (X × Y) := by
  classical
  intro N hn
  choose F hf using fun x : X ↦ (isCompact_univ (X := Y)).elim_finite_subcover
    (fun y ↦ Prod.mk x ⁻¹' N (x, y))
    (fun y ↦ (hn _).2.preimage (isEmbedding_prodMkRight x).continuous)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, (hn _).1⟩)
  let U (x : X) := ⋃ y ∈ F x, N (x, y)
  let V (x : X) := (Prod.fst '' (U x)ᶜ)ᶜ
  have hv (x : X) : x ∈ V x ∧ IsOpen (V x) := by
    have ho : IsOpen (U x) := isOpen_biUnion fun _ _ ↦ (hn _).2
    refine ⟨?_, (isClosedMap_fst_of_compactSpace _ ho.isClosed_compl).isOpen_compl⟩
    rintro ⟨⟨z, t⟩, hz, he⟩
    change z = x at he
    subst z
    obtain ⟨y, hy, ht⟩ := mem_iUnion₂.mp (hf x (mem_univ t))
    exact hz (mem_iUnion₂.mpr ⟨y, hy, ht⟩)
  obtain ⟨D, hc, hd, hcov⟩ := h V hv
  obtain ⟨hk, hdk⟩ := finite_fibres hc hd F
  refine ⟨_, hk, hdk, eq_univ_of_forall fun p ↦ ?_⟩
  obtain ⟨x, hx, hvx⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ p.1 : p.1 ∈ ⋃ x ∈ D, V x)
  have hu : p ∈ U x := by_contra fun hp ↦ hvx ⟨p, hp, rfl⟩
  obtain ⟨y, hy, hpy⟩ := mem_iUnion₂.mp hu
  exact mem_iUnion₂.mpr ⟨(x, y), ⟨hx, hy⟩, hpy⟩

end TopologyByExample.VanDouwenDSpace
