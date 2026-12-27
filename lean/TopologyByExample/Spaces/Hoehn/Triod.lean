/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.UnitInterval

/-!
# Separating three branches with a real function

In a connected space, a closed subset formed by adjoining an open set to a
connected subset remains connected. In particular, removing one branch of a
triod leaves a connected set. Any real function on the triod, if continuous,
takes the value of a prescribed point of one of the three branches somewhere
outside that branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

variable {X : Type*} [TopologicalSpace X] {C U V W : Set X}

theorem preconnected_add_open [PreconnectedSpace X] (hC : IsPreconnected C) (hU : IsOpen U)
    (h : IsClosed (C ∪ U)) : IsPreconnected (C ∪ U) := by
  rw [isPreconnected_closed_iff]
  intro A B hA hB hsub ha hb
  by_contra hn
  have aux {D E : Set X} (hD : IsClosed D) (hE : IsClosed E) (hs : C ∪ U ⊆ D ∪ E)
      (he : ((C ∪ U) ∩ E).Nonempty)
      (hdis : ¬ ((C ∪ U) ∩ (D ∩ E)).Nonempty) (hc : ¬ (C ∩ D).Nonempty)
      (hd' : ((C ∪ U) ∩ D).Nonempty) : False := by
    have heq : (C ∪ U) ∩ D = U ∩ Eᶜ := by
      ext x
      constructor
      · rintro ⟨hx, hxd⟩
        have hu : x ∈ U := hx.resolve_left fun hxc ↦ hc ⟨_, hxc, hxd⟩
        exact ⟨hu, fun hxe ↦ hdis ⟨_, hx, hxd, hxe⟩⟩
      · exact fun ⟨hu, hxe⟩ ↦ ⟨.inr hu, (hs (.inr hu)).resolve_right hxe⟩
    have hcl : IsClopen ((C ∪ U) ∩ D) :=
      ⟨h.inter hD, by rw [heq]; exact hU.inter hE.isOpen_compl⟩
    obtain ⟨x, hx, hxe⟩ := he
    have hxd : x ∈ (C ∪ U) ∩ D := by rw [hcl.eq_univ hd']; trivial
    exact hdis ⟨_, hx, hxd.2, hxe⟩
  by_cases hc : (C ∩ A).Nonempty
  · have hd : ¬ (C ∩ B).Nonempty := by
      intro hb'
      obtain ⟨x, hx, he⟩ := isPreconnected_closed_iff.mp hC A B hA hB
        (subset_union_left.trans hsub) hc hb'
      exact hn ⟨x, .inl hx, he⟩
    exact aux hB hA (by rwa [union_comm B]) ha (by rwa [inter_comm B]) hd hb
  · exact aux hA hB hsub hb hn hc ha

theorem preconnected_compl_branch [PreconnectedSpace X] (hC : IsPreconnected C)
    (hU : IsOpen U) (hV : IsOpen V) (hW : IsOpen W) (huv : Disjoint U V) (huw : Disjoint U W)
    (h : U ∪ V ∪ W = Cᶜ) : IsPreconnected Uᶜ := by
  have he : Uᶜ = C ∪ (V ∪ W) := by
    rw [Set.disjoint_left] at huv huw
    ext x
    have hx := Set.ext_iff.mp h x
    simp only [mem_union, mem_compl_iff] at hx ⊢
    exact ⟨fun hu ↦ or_iff_not_imp_left.mpr fun hc ↦ by
      rcases hx.mpr hc with (h | h) | h
      · contradiction
      · exact .inl h
      · exact .inr h, fun he hu ↦ by
        rcases he with hc | hv | hw
        · exact hx.mp (.inl (.inl hu)) hc
        · exact huv hu hv
        · exact huw hu hw⟩
  rw [he]
  exact preconnected_add_open hC (hV.union hW) (he ▸ hU.isClosed_compl)

/-- The middle of three real values must also occur on the complement of
the branch containing its chosen point. -/
theorem middle_value {x y z : X} (hx : x ∈ U) (hy : y ∈ V) (hz : z ∈ W)
    (huv : Disjoint U V) (huw : Disjoint U W) (hvw : Disjoint V W)
    (hu : IsPreconnected Uᶜ) (hv : IsPreconnected Vᶜ) (hw : IsPreconnected Wᶜ)
    {f : X → ℝ} (hf : Continuous f) :
    f x ∈ f '' Uᶜ ∨ f y ∈ f '' Vᶜ ∨ f z ∈ f '' Wᶜ := by
  rw [Set.disjoint_left] at huv huw hvw
  have hxy : x ∈ Vᶜ := huv hx
  have hxz : x ∈ Wᶜ := huw hx
  have hyx : y ∈ Uᶜ := fun h ↦ huv h hy
  have hyz : y ∈ Wᶜ := hvw hy
  have hzx : z ∈ Uᶜ := fun h ↦ huw h hz
  have hzy : z ∈ Vᶜ := fun h ↦ hvw h hz
  rcases le_total (f x) (f y) with h | h
  · rcases le_total (f y) (f z) with h' | h'
    · exact .inr (.inl (hv.intermediate_value hxy hzy hf.continuousOn ⟨h, h'⟩))
    · rcases le_total (f x) (f z) with h'' | h''
      · exact .inr (.inr (hw.intermediate_value hxz hyz hf.continuousOn ⟨h'', h'⟩))
      · exact .inl (hu.intermediate_value hzx hyx hf.continuousOn ⟨h'', h⟩)
  · rcases le_total (f x) (f z) with h' | h'
    · exact .inl (hu.intermediate_value hyx hzx hf.continuousOn ⟨h, h'⟩)
    · rcases le_total (f y) (f z) with h'' | h''
      · exact .inr (.inr (hw.intermediate_value hyz hxz hf.continuousOn ⟨h'', h'⟩))
      · exact .inr (.inl (hv.intermediate_value hzy hxy hf.continuousOn ⟨h'', h⟩))

end TopologyByExample.Hoehn
