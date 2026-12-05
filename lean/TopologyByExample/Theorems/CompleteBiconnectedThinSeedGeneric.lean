/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedDisconnected
public import TopologyByExample.Theorems.CompleteBiconnectedCantorCenters

/-!
# Generic fibers and density in the thin seed

Away from all jump coordinates, each row deletes only one height. The
surviving generic fibers are dense in their vertical lines. Generic actual
points remain dense in the thin seed after any finite deletion, including
at boundary ports approached from their exposed left side.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- Actual residual points with generic horizontal coordinates in the upper domain. -/
def genericPoints (F : Set Ambient) : Set Ambient := d.strip ∩ d.genericDomain F

/-- The nongeneric coordinates are countable for any countable deleted set. -/
theorem countable_compl_genericCoordinates {F : Set Ambient} (hF : F.Countable) :
    (d.genericCoordinates F)ᶜ.Countable := by
  simpa only [genericCoordinates, exceptional, compl_compl] using
    (countable_range d.coordinate).union (hF.image Prod.fst)

/-- Generic coordinates form a G-delta set. -/
theorem isGδ_genericCoordinates {F : Set Ambient} (hF : F.Countable) :
    IsGδ (d.genericCoordinates F) := by
  simpa only [compl_compl] using (d.countable_compl_genericCoordinates hF).isGδ_compl

/-- Generic coordinates are dense in the Cantor base. -/
theorem dense_genericCoordinates {F : Set Ambient} (hF : F.Countable) :
    Dense (d.genericCoordinates F) := by
  apply dense_iff_inter_open.mpr
  intro U hU hUn
  obtain ⟨x, hxU, hx⟩ := Conj5CantorCenters.exists_cantor_point_avoiding_countable
    (d.countable_compl_genericCoordinates hF) hU hUn
  exact ⟨x, hxU, by simpa only [mem_compl_iff, not_not] using hx⟩

/-- The generic upper domain is G-delta in the ambient product. -/
theorem isGδ_genericDomain {F : Set Ambient} (hF : F.Countable) :
    IsGδ (d.genericDomain F) :=
  d.isOpen_upperDomain.isGδ.inter ((d.isGδ_genericCoordinates hF).preimage continuous_fst)

/-- The generic upper domain is a Polish space. -/
theorem polishSpace_genericDomain {F : Set Ambient} (hF : F.Countable) :
    PolishSpace (d.genericDomain F) := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact (d.isGδ_genericDomain hF).polishSpace

/-- Surviving heights in a generic fiber are dense in the real line. -/
theorem dense_generic_fiber {F : Set Ambient} {c : Horizontal}
    (hc : c ∈ d.genericCoordinates F) : Dense {t : ℝ | (c, t) ∈ d.strip} := by
  apply ((countable_range (fun n ↦ d.lower n c)).dense_compl (𝕜 := ℝ)).mono
  intro t ht hdel
  obtain ⟨n, htn, _⟩ := mem_iUnion.mp hdel
  have hcnot : c ∉ range (fun k ↦ d.coordinate (n, k)) := by
    rintro ⟨k, hk⟩
    exact hc (Or.inl ⟨(n, k), hk⟩)
  have he := d.singleton_fiber n c hcnot
  apply ht
  refine ⟨n, le_antisymm htn.1 ?_⟩
  change t ≤ d.lower n c
  rw [he]
  exact htn.2

/-- Generic actual points belong to the thin seed and avoid the deleted set. -/
theorem genericPoints_subset {F : Set Ambient} : d.genericPoints F ⊆ d.thin \ F := by
  intro p hp
  refine ⟨Or.inr ⟨⟨hp.1, hp.2.1⟩, ?_⟩, ?_⟩
  · rintro ⟨k, hk⟩
    exact hp.2.2 (Or.inl ⟨(0, k), hk⟩)
  · intro hpF
    exact hp.2.2 (Or.inr ⟨p, hpF, rfl⟩)

/-- Every generic upper point is in the closure of generic actual points. -/
theorem genericDomain_subset_closure_genericPoints (F : Set Ambient) :
    d.genericDomain F ⊆ closure (d.genericPoints F) := by
  rintro ⟨c, t⟩ hp
  apply mem_closure_iff.mpr
  intro O hO hpO
  let V := (fun s : ℝ ↦ (c, s)) ⁻¹' O ∩ Ioi (d.upper 0 c)
  have hVo : IsOpen V :=
    (hO.preimage (continuous_const.prodMk continuous_id)).inter isOpen_Ioi
  obtain ⟨s, hsS, hsV⟩ := (d.dense_generic_fiber hp.2).exists_mem_open hVo ⟨t, hpO, hp.1⟩
  exact ⟨(c, s), hsV.1, hsS, hsV.2, hp.2⟩

/-- Generic actual points are dense in the generic-domain subspace. -/
theorem dense_genericPoints_subtype (F : Set Ambient) :
    Dense {p : d.genericDomain F | p.val ∈ d.strip} := by
  apply IsInducing.subtypeVal.dense_iff.mpr
  have he : (Subtype.val : d.genericDomain F → Ambient) ''
      {p : d.genericDomain F | p.val ∈ d.strip} = d.genericPoints F := by
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact ⟨hq, q.property⟩
    · intro hp
      exact ⟨⟨p, hp.2⟩, hp.1, rfl⟩
  rw [he]
  exact fun p ↦ d.genericDomain_subset_closure_genericPoints F p.property

/-- Generic actual points are dense throughout the upper domain. -/
theorem upperDomain_subset_closure_genericPoints {F : Set Ambient} (hF : F.Countable) :
    d.upperDomain ⊆ closure (d.genericPoints F) := by
  rintro ⟨c, t⟩ hp
  apply mem_closure_iff.mpr
  intro O hO hpO
  obtain ⟨U, V, hU, hV, hcU, htV, hUV⟩ :=
    isOpen_prod_iff.mp (hO.inter d.isOpen_upperDomain) c t ⟨hpO, hp⟩
  obtain ⟨a, haG, haU⟩ := (d.dense_genericCoordinates hF).exists_mem_open hU ⟨c, hcU⟩
  obtain ⟨b, hbS, hbV⟩ := (d.dense_generic_fiber haG).exists_mem_open hV ⟨t, htV⟩
  have hab := hUV (show (a, b) ∈ U ×ˢ V from ⟨haU, hbV⟩)
  exact ⟨(a, b), hab.1, hbS, hab.2, haG⟩

/-- A boundary midpoint is approached through the open upper side from its left. -/
theorem boundary_port_mem_closure_upperDomain (k : ℕ) :
    d.port (0, k) ∈ closure d.upperDomain := by
  let c := d.coordinate (0, k)
  let t := d.midpoint (0, k)
  have : NeBot (𝓝[Iio c] c) := mem_closure_iff_nhdsWithin_neBot.mp (d.left_accumulation (0, k))
  have ht : Tendsto (d.upper 0) (𝓝[Iio c] c) (𝓝 (d.lower 0 c)) :=
    (d.left_limit (0, k)).snd_nhds
  have hlt : ∀ᶠ a in 𝓝[Iio c] c, d.upper 0 a < t :=
    ht.eventually (Iio_mem_nhds (d.lower_lt_midpoint (0, k)))
  apply mem_closure_iff.mpr
  intro O hO hpO
  have hOn : (fun a : Horizontal ↦ (a, t)) ⁻¹' O ∈ 𝓝 c :=
    (hO.preimage (continuous_id.prodMk continuous_const)).mem_nhds hpO
  obtain ⟨a, ha, haO⟩ := (hlt.and (mem_nhdsWithin_of_mem_nhds hOn)).exists
  exact ⟨(a, t), haO, ha⟩

/-- Generic actual points are dense in the thin seed even after countable fiber deletion. -/
theorem thin_subset_closure_genericPoints {F : Set Ambient} (hF : F.Countable) :
    d.thin ⊆ closure (d.genericPoints F) := by
  intro p hp
  rcases hp with ⟨k, rfl⟩ | hp
  · exact closure_minimal (d.upperDomain_subset_closure_genericPoints hF) isClosed_closure
      (d.boundary_port_mem_closure_upperDomain k)
  · exact d.upperDomain_subset_closure_genericPoints hF hp.1.2

end TopologyByExample.Conj5ThinSeed.StripData
