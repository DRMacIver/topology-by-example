/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
import Mathlib.Tactic.TypeStar

/-!
# A countable basis from rays and clopen sets

In a separable generalized ordered space the clopen rays supply the
one-sided neighbourhoods that a countable dense set may miss.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.GeneralizedOrderedSpace

variable {X : Type*} [TopologicalSpace X]

private theorem lower_bound [LinearOrder X] {D V : Set X} {x : X}
    (hl : ∀ a : X, IsOpen (Iio a)) (hr : ∀ a : X, IsOpen (Ioi a))
    (hd : Dense D) (hv : V ∈ 𝓝 x) (hc : OrdConnected V) :
    ∃ L ∈ Ioi '' D ∪ {U : Set X | IsClopen U}, x ∈ L ∧ L ∩ Iic x ⊆ V := by
  by_cases h : (interior V ∩ Iio x).Nonempty
  · obtain ⟨d, ⟨hdv, hdx⟩, hD⟩ := hd.inter_open_nonempty _ (isOpen_interior.inter (hl x)) h
    exact ⟨_, .inl (mem_image_of_mem Ioi hD), hdx, fun y hy ↦
      hc.out (interior_subset hdv) (mem_of_mem_nhds hv) ⟨hy.1.le, hy.2⟩⟩
  have he : Ici x = interior V ∪ Ioi x := by
    ext y
    exact ⟨fun hy ↦ (eq_or_lt_of_le hy).elim
      (fun hxy ↦ .inl (hxy ▸ mem_interior_iff_mem_nhds.mpr hv)) Or.inr,
      fun hy ↦ hy.elim (fun hm ↦ le_of_not_gt fun hlt ↦ h ⟨y, hm, hlt⟩) LT.lt.le⟩
  have hcl : IsClopen (Ici x) :=
    ⟨isOpen_compl_iff.mp (by rw [compl_Ici]; exact hl x),
      by rw [he]; exact isOpen_interior.union (hr x)⟩
  exact ⟨_, .inr hcl, le_rfl, fun y hy ↦ (le_antisymm hy.1 hy.2) ▸ mem_of_mem_nhds hv⟩

/-- A separable generalized ordered space with countably many clopen sets
has a countable base. -/
theorem secondCountable_of_countablyManyClopenSets [h : GeneralizedOrderedSpace X]
    [SeparableSpace X] [CountablyManyClopenSets X] : SecondCountableTopology X := by
  obtain ⟨o, ho⟩ := h.out
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have hl := SatV1.isOpen_Iio_of_convex_nhds ho
  have hr := SatV1.isOpen_Ioi_of_convex_nhds ho
  have hk : {U : Set X | IsClopen U}.Countable := countable_coe_iff.mp inferInstance
  refine IsTopologicalBasis.secondCountableTopology ?_
    (((hc.image Ioi).union hk).image2 ((hc.image Iio).union hk) (· ∩ ·))
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨L, hL, R, hR, rfl⟩
    apply IsOpen.inter
    · rcases hL with ⟨d, _, rfl⟩ | hL
      · exact hr d
      · exact hL.isOpen
    rcases hR with ⟨d, _, rfl⟩ | hR
    · exact hl d
    · exact hR.isOpen
  intro x U hx hu
  obtain ⟨V, hv, hcv, hs⟩ := ho x U (hu.mem_nhds hx)
  obtain ⟨L, hlD, hxL, hL⟩ := lower_bound hl hr hd hv hcv
  obtain ⟨R, hrD, hxR, hR⟩ := lower_bound (X := Xᵒᵈ) hr hl hd hv
    ⟨fun _ ha _ hb _ hy ↦ hcv.out hb ha ⟨hy.2, hy.1⟩⟩
  refine ⟨L ∩ R, ⟨L, hlD, R, hrD, rfl⟩, ⟨hxL, hxR⟩, fun y hy ↦ hs ?_⟩
  exact (le_total y x).elim (fun hyx ↦ hL ⟨hy.1, hyx⟩) (fun hxy ↦ hR ⟨hy.2, hxy⟩)

end TopologyByExample.GeneralizedOrderedSpace
