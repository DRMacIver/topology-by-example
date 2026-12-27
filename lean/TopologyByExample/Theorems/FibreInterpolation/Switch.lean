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

variable {X : Type*} [MetricSpace X] {A A' P Q O : Set X} {R S : Set (X × X)}
  {F G : NonemptyCompacts X}

/-- Above this fibre the relations may be joined whenever the common part of the
two closed pieces lies in the specified open set. -/
def Switchable (F G O : Set X) (R S : Set (X × X)) : Prop :=
  (F ∩ O).Nonempty ∧ ∀ P Q : Set X, IsClosed P → IsClosed Q → (∀ x, x ∈ P ∨ x ∈ Q) →
    (∀ x ∈ F, x ∈ P → x ∈ Q → x ∈ O) → Admits F G (join P Q R S)

theorem switchable_of_links {n : ℕ} {C E D : Fin n → Set X} (hf : Fibre A) (hg : Fibre A')
    (hn : 2 ≤ n) (hc : Links A C) (he : Links A E) (hd : Links A' D)
    (hr : Fits A A' C D R) (hs : Fits A A' E D S) (ho : O ⊆ overlap C E) (hh : (A ∩ O).Nonempty)
    {K : Set X} (hk : IsPreconnected K) (hka : K ⊆ A) (hko : K ⊆ Oᶜ) (ht : Hits K C E) :
    Switchable A A' O R S := by
  refine ⟨hh, fun P Q hp hq hpq hw ↦ ?_⟩
  obtain ⟨L, hl, hsub⟩ := splice hc he hp hq hpq
    (fun x hx hP hQ ↦ ho (hw x hx hP hQ)) hk hka
    (fun x hx hP hQ ↦ hko hx (hw x (hka hx) hP hQ)) ht
  obtain ⟨u, hu⟩ := hf.matching hg hn hl hd
  refine ⟨u, fun x ↦ ?_⟩
  obtain ⟨i, hi, hj⟩ := hu x
  have h := hsub i x hi
  exact ⟨fun p ↦ hr i _ x.property _ (u x).property (subset_closure (h.1 p)) (subset_closure hj),
    fun q ↦ hs i _ x.property _ (u x).property (subset_closure (h.2 q)) (subset_closure hj)⟩

/-- The switching neighbourhood is obtained from a coincidence point. The lower
Whitney level keeps a witness for all four tips away from that neighbourhood. -/
theorem exists_switch [CompactSpace X] [ConnectedSpace X]
    (hf : Fibre (F : Set X)) (hg : Fibre (G : Set X)) (hR : IsOpen R) (hS : IsOpen S)
    (hr : Admits F G R) (hs : Admits F G S)
    {ι : Type*} {l : Filter ι} {P Q : ι → NonemptyCompacts X}
    (hP : Tendsto P l (𝓝 F)) (hQ : Tendsto Q l (𝓝 G)) :
    ∃ O : Set X, IsOpen O ∧ ∀ᶠ i in l, Fibre (P i : Set X) → Fibre (Q i : Set X) →
      Switchable (P i) (Q i) O R S := by
  obtain ⟨n, C, E, D, hn, hc, he, hd, hcd, hed, a, ha, hj⟩ := common_chains hf hg hR hS hr hs
  obtain ⟨K, hk, hsub, hka, ht⟩ := hf.visit_tips hc he ⟨a, ha⟩
  have hlt : K < F := lt_of_le_not_ge hsub fun h ↦ hka (h ha)
  have hopen := (isOpen_overlap hc.opened he.opened).sdiff K.isCompact.isClosed
  obtain ⟨T, hT, hTc, hTo⟩ := exists_mem_nhds_isClosed_subset
    (hopen.mem_nhds (show a ∈ overlap C E \ (K : Set X) from ⟨hj, hka⟩))
  have hit := hit_near (F := F) isOpen_interior ⟨a, ha, mem_interior_iff_mem_nhds.mpr hT⟩
  have miss := inside_near (F := K) hTc.isOpen_compl (fun x hx hxT ↦ (hTo hxT).2 hx)
  have sub := follow hf.nested hk hlt (ht.near.and miss)
  refine ⟨interior T, isOpen_interior, ?_⟩
  filter_upwards [hP.eventually hc.near, hP.eventually he.near, hQ.eventually hd.near,
    hcd.near hR hP hQ, hed.near hS hP hQ, hP.eventually hit, hP.eventually sub]
    with i hc' he' hd' hcd' hed' hit' sub' hp hq
  obtain ⟨L, hl, hlc, hlt, hlm⟩ := sub' hp.connected
  exact switchable_of_links hp hq hn hc' he' hd' hcd' hed'
    (fun _ hx ↦ (hTo (interior_subset hx)).1) hit' hlc.2 hl
    (fun _ hx ho ↦ hlm hx (interior_subset ho)) hlt

end TopologyByExample.FibreInterpolation
