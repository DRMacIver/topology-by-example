/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.CantorCopies
import Mathlib.Topology.Separation.GDelta

/-!
# Second countable subspaces of almost P GO-spaces

Each point of a second countable subspace is an endpoint of a member of
its countable basis. Consequently no Cantor set embeds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.AlmostPSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem exists_endpoint [T1Space Y] [LinearOrder Y]
    (ho : ∀ y : Y, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, OrdConnected V ∧ V ⊆ U)
    (h : AlmostPSpace Y) [FirstCountableTopology X] {f : X → Y}
    (hf : IsEmbedding f) (x : X) :
    ∃ U ∈ 𝓝 x, (∀ z ∈ U, f x ≤ f z) ∨ (∀ z ∈ U, f z ≤ f x) := by
  have := hf.t1Space
  obtain ⟨W, hw, he⟩ := (IsGδ.singleton x).eq_iInter_nat
  have hV (n : ℕ) : ∃ V ∈ 𝓝 (f x), OrdConnected V ∧ f ⁻¹' V ⊆ W n := by
    have hn := (hw n).mem_nhds (show x ∈ W n by
      exact mem_iInter.mp (he ▸ mem_singleton x) n)
    rw [hf.nhds_eq_comap] at hn
    obtain ⟨A, ha, hs⟩ := mem_comap.mp hn
    obtain ⟨V, hv, hc, hsub⟩ := ho _ A ha
    exact ⟨V, hv, hc, (preimage_mono hsub).trans hs⟩
  choose V hv hc hs using hV
  have uniq (z : X) (hz : ∀ n, f z ∈ V n) : z = x :=
    mem_singleton_iff.mp (he.symm ▸ (mem_iInter.mpr fun n ↦ hs n (hz n)))
  let A := ⋂ n, interior (V n)
  have hg : IsGδ A := IsGδ.iInter_of_isOpen fun _ ↦ isOpen_interior
  have hn : f x ∈ A := mem_iInter.mpr fun n ↦ mem_interior_iff_mem_nhds.mpr (hv n)
  obtain ⟨y, hy⟩ := h _ hg ⟨f x, hn⟩
  have hy' (n : ℕ) : y ∈ V n := interior_subset (mem_iInter.mp (interior_subset hy) n)
  by_cases heq : y = f x
  · subst y
    refine ⟨f ⁻¹' A, hf.continuous.continuousAt (mem_interior_iff_mem_nhds.mp hy),
      Or.inl fun z hz ↦ ?_⟩
    exact (congrArg f (uniq z fun n ↦ interior_subset (mem_iInter.mp hz n))).ge
  obtain ⟨U, hu, huc, hus⟩ := ho (f x) {y}ᶜ
    (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm heq))
  have hx := mem_of_mem_nhds hu
  refine ⟨f ⁻¹' U, hf.continuous.continuousAt hu, ?_⟩
  rcases lt_or_gt_of_ne heq with hlt | hgt
  · left
    intro z hz
    by_contra! hzx
    have hyz : y ≤ f z := le_of_not_ge fun hzy ↦
      hus (huc.out hz hx ⟨hzy, hlt.le⟩) rfl
    exact hzx.ne (congrArg f (uniq z fun n ↦
      (hc n).out (hy' n) (mem_of_mem_nhds (hv n)) ⟨hyz, hzx.le⟩))
  right
  intro z hz
  by_contra! hxz
  have hzy : f z ≤ y := le_of_not_ge fun hyz ↦
    hus (huc.out hx hz ⟨hgt.le, hyz⟩) rfl
  exact hxz.ne' (congrArg f (uniq z fun n ↦
    (hc n).out (mem_of_mem_nhds (hv n)) (hy' n) ⟨hxz.le, hzy⟩))

/-- Every second countable subspace of an almost P GO-space is countable. -/
theorem countable_of_go [hgo : GeneralizedOrderedSpace Y] (h : AlmostPSpace Y)
    [SecondCountableTopology X] {f : X → Y} (hf : IsEmbedding f) : Countable X := by
  obtain ⟨o, ho⟩ := hgo.out
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis X
  let L (U : Set X) := {x ∈ U | ∀ z ∈ U, f x ≤ f z}
  let R (U : Set X) := {x ∈ U | ∀ z ∈ U, f z ≤ f x}
  have hl (U : Set X) : (L U).Subsingleton := fun _ hx _ hy ↦
    hf.injective (le_antisymm (hx.2 _ hy.1) (hy.2 _ hx.1))
  have hr (U : Set X) : (R U).Subsingleton := fun _ hx _ hy ↦
    hf.injective (le_antisymm (hy.2 _ hx.1) (hx.2 _ hy.1))
  have hc : (⋃ U ∈ B, L U ∪ R U).Countable :=
    hb.biUnion fun U _ ↦ (hl U).countable.union (hr U).countable
  apply countable_univ_iff.mp
  refine hc.mono fun x _ ↦ ?_
  obtain ⟨U, hu, hU⟩ := exists_endpoint ho h hf x
  obtain ⟨W, hw, hx, hs⟩ := hbase.mem_nhds_iff.mp hu
  refine mem_iUnion₂.mpr ⟨W, hw, ?_⟩
  rcases hU with hl | hr
  · exact Or.inl ⟨hx, fun z hz ↦ hl z (hs hz)⟩
  exact Or.inr ⟨hx, fun z hz ↦ hr z (hs hz)⟩

/-- An almost P GO-space cannot contain a Cantor set. -/
theorem not_containsCantor_of_go [GeneralizedOrderedSpace Y] (h : AlmostPSpace Y) :
    ¬ContainsCantorSet Y := by
  rintro ⟨f, hf⟩
  have := h.countable_of_go hf
  exact (show ContainsCantorSet (ℕ → Bool) from ⟨id, .id⟩).not_small
    (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum)

end TopologyByExample.AlmostPSpace
