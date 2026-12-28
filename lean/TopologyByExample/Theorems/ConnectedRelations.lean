/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Constructions.SumProd

/-!
# Connected total spaces from an open projection

The graph of a lower semicontinuous family has open first projection.
Over a connected set where the fibres are connected and nonempty
this already gives connectedness. We also allow a connected
complement on which the fibres may be disconnected. In this case
we ask that the projection be closed on a larger space agreeing
with the graph there and at one point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If hitting an open set is an open condition, every relatively
open part of the graph projects onto an open set. -/
theorem isOpen_fst_image_of_open_hits {F : X → Set Y}
    (hF : ∀ V, IsOpen V → IsOpen {x | (F x ∩ V).Nonempty}) {U : Set (X × Y)}
    (hu : IsOpen U) : IsOpen (Prod.fst '' ({p : X × Y | p.2 ∈ F p.1} ∩ U)) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨⟨x, y⟩, ⟨hy, hp⟩, rfl⟩
  obtain ⟨A, B, ha, hx, hb, hyb, hh⟩ := mem_nhds_prod_iff'.mp (hu.mem_nhds hp)
  filter_upwards [ha.mem_nhds hx, (hF _ hb).mem_nhds
    (show (F x ∩ B).Nonempty from ⟨y, hy, hyb⟩)] with b hba hb'
  obtain ⟨z, hz, hzb⟩ := hb'
  exact ⟨(b, z), ⟨hz, hh ⟨hba, hzb⟩⟩, rfl⟩

variable {f : Y → X} {G H : Set Y} {A : Set X}

/-- An open map on a subspace with connected nonempty fibres has
preconnected inverse image of any preconnected set. The fibre
condition is only required over that set. -/
theorem isPreconnected_inter_preimage_of_open
    (ho : ∀ U, IsOpen U → IsOpen (f '' (G ∩ U))) (ha : IsPreconnected A)
    (hf : ∀ x ∈ A, IsConnected (G ∩ f ⁻¹' {x})) : IsPreconnected (G ∩ f ⁻¹' A) := by
  intro U V hu hv hs h₁ h₂
  have hcov : A ⊆ f '' (G ∩ U) ∪ f '' (G ∩ V) := by
    intro x hx
    obtain ⟨y, hy, rfl⟩ := (hf x hx).nonempty
    rcases hs ⟨hy, hx⟩ with h | h
    · exact .inl ⟨y, ⟨hy, h⟩, rfl⟩
    · exact .inr ⟨y, ⟨hy, h⟩, rfl⟩
  obtain ⟨y, ⟨hy, hya⟩, hyu⟩ := h₁
  obtain ⟨z, ⟨hz, hza⟩, hzv⟩ := h₂
  obtain ⟨x, hx, ⟨b, ⟨hb, hbu⟩, hbx⟩, ⟨d, ⟨hd, hdv⟩, hdx⟩⟩ :=
    ha _ _ (ho U hu) (ho V hv) hcov ⟨f y, hya, y, ⟨hy, hyu⟩, rfl⟩
      ⟨f z, hza, z, ⟨hz, hzv⟩, rfl⟩
  have hsub : G ∩ f ⁻¹' {x} ⊆ G ∩ f ⁻¹' A :=
    inter_subset_inter_right _ (preimage_mono (singleton_subset_iff.mpr hx))
  obtain ⟨w, hw, hw'⟩ := (hf x hx).isPreconnected U V hu hv (hsub.trans hs)
    ⟨b, ⟨hb, hbx⟩, hbu⟩ ⟨d, ⟨hd, hdx⟩, hdv⟩
  exact ⟨w, hsub hw, hw'⟩

/-- The graph of a lower semicontinuous family of nonempty
connected sets over a preconnected set is preconnected. -/
theorem isPreconnected_graph_of_open_hits {F : X → Set Y}
    (hF : ∀ V, IsOpen V → IsOpen {x | (F x ∩ V).Nonempty}) (ha : IsPreconnected A)
    (hf : ∀ x ∈ A, IsConnected (F x)) :
    IsPreconnected ({p : X × Y | p.2 ∈ F p.1} ∩ Prod.fst ⁻¹' A) := by
  refine isPreconnected_inter_preimage_of_open (fun _ ↦ isOpen_fst_image_of_open_hits hF) ha ?_
  intro x hx
  have he : {p : X × Y | p.2 ∈ F p.1} ∩ Prod.fst ⁻¹' {x} = Prod.mk x '' F x := by
    ext ⟨b, y⟩
    simp only [mem_inter_iff, mem_ofPred_eq, mem_preimage, mem_singleton_iff, mem_image,
      Prod.mk.injEq]
    grind
  rw [he]
  exact (hf x hx).image _ (continuous_const.prodMk continuous_id).continuousOn

/-- Extend connectedness across a preconnected complement. A
separation on the total space would have a side away from the part
over `A`. Its projection is open, and agrees on the complement with
a closed set missing a point of its closure. -/
theorem isPreconnected_of_open_closed_extension
    (ho : ∀ U, IsOpen U → IsOpen (f '' (G ∩ U)))
    (hc : ∀ D, IsClosed D → IsClosed (f '' (H ∩ D)))
    (hs : G ⊆ H) (ha : IsPreconnected (G ∩ f ⁻¹' A)) (hb : IsPreconnected Aᶜ)
    {x : X} (hx : x ∈ A) (hl : x ∈ closure Aᶜ)
    (he : ∀ y ∈ H, f y ∈ Aᶜ ∪ {x} → y ∈ G) : IsPreconnected G := by
  rw [isPreconnected_iff_subset_of_disjoint]
  intro U V hu hv huv hd
  have extend (P Q : Set Y) (hp : IsOpen P) (hq : IsOpen Q) (hcov : G ⊆ P ∪ Q)
      (hdis : G ∩ (P ∩ Q) = ∅) (h : G ∩ f ⁻¹' A ⊆ P) : G ⊆ P := by
    intro y hy
    by_contra hn
    have hq' : G ∩ Q ⊆ H ∩ Pᶜ := by
      intro z hz
      exact ⟨hs hz.1, fun hzp ↦ Set.notMem_empty z (hdis ▸
        (show z ∈ G ∩ (P ∩ Q) from ⟨hz.1, hzp, hz.2⟩))⟩
    let S := f '' (H ∩ Pᶜ)
    have hxo : x ∈ Sᶜ := by
      rintro ⟨z, ⟨hz, hnz⟩, rfl⟩
      exact hnz (h ⟨he z hz (.inr rfl), hx⟩)
    have hsub : Aᶜ ⊆ Sᶜ ∪ f '' (G ∩ Q) := by
      intro a ha'
      apply or_iff_not_imp_left.mpr
      intro hns
      obtain ⟨w, ⟨hw, hwp⟩, rfl⟩ := not_not.mp hns
      have hg := he w hw (.inl ha')
      exact ⟨w, ⟨hg, (hcov hg).resolve_left hwp⟩, rfl⟩
    have hso : IsOpen Sᶜ := (hc _ hp.isClosed_compl).isOpen_compl
    obtain ⟨w, hw, hwa⟩ := mem_closure_iff.mp hl _ hso hxo
    obtain ⟨a, -, han, haq⟩ := hb _ _ hso (ho Q hq) hsub ⟨w, hwa, hw⟩
      ⟨f y, fun hay ↦ hn (h ⟨hy, hay⟩), y, ⟨hy, (hcov hy).resolve_left hn⟩, rfl⟩
    exact han (image_mono hq' haq)
  have hd' : (G ∩ f ⁻¹' A) ∩ (U ∩ V) = ∅ :=
    eq_empty_of_subset_empty ((inter_subset_inter_left _ inter_subset_left).trans hd.subset)
  rcases isPreconnected_iff_subset_of_disjoint.mp ha U V hu hv
      (inter_subset_left.trans huv) hd' with h | h
  · exact .inl (extend U V hu hv huv hd h)
  · exact .inr (extend V U hv hu (union_comm U V ▸ huv) (by rw [inter_comm V, hd]) h)

end TopologyByExample
