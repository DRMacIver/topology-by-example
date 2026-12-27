/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Approximation
public import TopologyByExample.Theorems.FibreInterpolation.Follow
public import TopologyByExample.Theorems.FibreInterpolation.Tips

/-!
# Changing local choices of fibre homeomorphisms

The open set where one can switch is common to all sufficiently near fibres.
The cut itself can vary arbitrarily, subject to staying in that set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable {X : Type*} [MetricSpace X] {A P Q O : Set X} {R S : Set (X × X)}
  {F : NonemptyCompacts X}

/-- Above this fibre the relations may be joined whenever the common part of the
two closed pieces lies in the specified open set. -/
def Switchable (F O : Set X) (R S : Set (X × X)) : Prop :=
  (F ∩ O).Nonempty ∧ ∀ P Q : Set X, IsClosed P → IsClosed Q → (∀ x, x ∈ P ∨ x ∈ Q) →
    (∀ x ∈ F, x ∈ P → x ∈ Q → x ∈ O) → Admits F (join P Q R S)

theorem switchable_of_links {n : ℕ} {C E D : Fin n → Set X} (hf : Fibre A)
    (hn : 2 ≤ n) (hc : Links A C) (he : Links A E) (hd : Links A D)
    (hr : Fits A C D R) (hs : Fits A E D S) (ho : O ⊆ overlap C E) (hh : (A ∩ O).Nonempty)
    {K : Set X} (hk : IsPreconnected K) (hka : K ⊆ A) (hko : K ⊆ Oᶜ) (ht : Hits K C E) :
    Switchable A O R S := by
  refine ⟨hh, fun P Q hp hq hpq hw ↦ ?_⟩
  obtain ⟨L, hl, hsub⟩ := splice hc he hp hq hpq
    (fun x hx hP hQ ↦ ho (hw x hx hP hQ)) hk hka
    (fun x hx hP hQ ↦ hko hx (hw x (hka hx) hP hQ)) ht
  obtain ⟨u, hu⟩ := hf.matching hn hl hd
  refine ⟨u, fun x ↦ ?_⟩
  obtain ⟨i, hi, hj⟩ := hu x
  have h := hsub i x hi
  exact ⟨fun p ↦ hr i _ x.property _ (u x).property (subset_closure (h.1 p)) (subset_closure hj),
    fun q ↦ hs i _ x.property _ (u x).property (subset_closure (h.2 q)) (subset_closure hj)⟩

/-- The switching neighbourhood is obtained from a coincidence point. The lower
Whitney level keeps a witness for all four tips away from that neighbourhood. -/
theorem exists_switch [CompactSpace X] [ConnectedSpace X] (hnest : HasNestedSubcontinua X)
    (hf : Fibre (F : Set X)) (hR : IsOpen R) (hS : IsOpen S) (hr : Admits F R) (hs : Admits F S) :
    ∃ O : Set X, IsOpen O ∧ ∀ᶠ G : NonemptyCompacts X in 𝓝 F,
      Fibre (G : Set X) → Switchable G O R S := by
  obtain ⟨n, C, E, D, hn, hc, he, hd, hcd, hed, a, ha, hj⟩ := common_chains hf hR hS hr hs
  obtain ⟨K, hk, hsub, hka, ht⟩ := hf.visit_tips hc he ⟨a, ha⟩
  have hlt : K < F := lt_of_le_not_ge hsub fun h ↦ hka (h ha)
  have hopen := (isOpen_overlap hc.opened he.opened).sdiff K.isCompact.isClosed
  obtain ⟨T, hT, hTc, hTo⟩ := exists_mem_nhds_isClosed_subset
    (hopen.mem_nhds (show a ∈ overlap C E \ (K : Set X) from ⟨hj, hka⟩))
  have hit := hit_near (F := F) isOpen_interior ⟨a, ha, mem_interior_iff_mem_nhds.mpr hT⟩
  have miss := inside_near (F := K) hTc.isOpen_compl (fun x hx hxT ↦ (hTo hxT).2 hx)
  have sub := follow hnest hk hlt (ht.near.and miss)
  refine ⟨interior T, isOpen_interior, ?_⟩
  filter_upwards [hc.near, he.near, hd.near, hcd.near hR, hed.near hS, hit, sub]
    with G hc' he' hd' hcd' hed' hit' sub' hg
  obtain ⟨L, hl, hlc, hlt, hlm⟩ := sub' hg.connected
  exact switchable_of_links hg hn hc' he' hd' hcd' hed'
    (fun _ hx ↦ (hTo (interior_subset hx)).1) hit' hlc.2 hl
    (fun _ hx ho ↦ hlm hx (interior_subset ho)) hlt

end TopologyByExample.FibreInterpolation
