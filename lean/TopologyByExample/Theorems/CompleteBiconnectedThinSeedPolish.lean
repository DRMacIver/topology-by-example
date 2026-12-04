/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedData
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedPolishTools
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Polishness and fibers of the thin seed

The literal completed-row construction gives a Polish thinned upper side
with closed discrete boundary ports. Every other coordinate has uncountably
many surviving points, by the countable closed-partition theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- The midpoint set of each completed row is discrete in the ambient space. -/
theorem isDiscrete_ports (n : ℕ) : IsDiscrete (d.ports n) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro p ⟨k, rfl⟩
  let c := d.coordinate (n, k)
  let t := d.midpoint (n, k)
  obtain ⟨a, hla, hat⟩ := exists_between (d.lower_lt_midpoint (n, k))
  obtain ⟨b, htb, hbu⟩ := exists_between (d.midpoint_lt_upper (n, k))
  have hLt : Tendsto (d.upper n) (𝓝[Iio c] c) (𝓝 (d.lower n c)) :=
    (d.left_limit (n, k)).snd_nhds
  have hRt : Tendsto (d.lower n) (𝓝[Ioi c] c) (𝓝 (d.upper n c)) :=
    (d.right_limit (n, k)).fst_nhds
  have hL : {x | d.upper n x < a} ∈ 𝓝[Iio c] c :=
    hLt.eventually (Iio_mem_nhds hla)
  have hR : {x | b < d.lower n x} ∈ 𝓝[Ioi c] c :=
    hRt.eventually (Ioi_mem_nhds hbu)
  obtain ⟨L, hLnh, hLsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hL
  obtain ⟨R, hRnh, hRsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hR
  obtain ⟨V, hVsub, hVo, hcV⟩ := mem_nhds_iff.mp (inter_mem hLnh hRnh)
  refine ⟨V ×ˢ Ioo a b, hVo.prod isOpen_Ioo, ?_⟩
  ext p
  constructor
  · rintro ⟨hpV, l, rfl⟩
    have hc : d.coordinate (n, l) = c := by
      rcases lt_trichotomy (d.coordinate (n, l)) c with hlt | he | hgt
      · have hu := hLsub ⟨(hVsub hpV.1).1, hlt⟩
        have hm := d.midpoint_lt_upper (n, l)
        exact False.elim ((not_lt_of_gt hpV.2.1) (hm.trans hu))
      · exact he
      · have hl := hRsub ⟨(hVsub hpV.1).2, hgt⟩
        have hm := d.lower_lt_midpoint (n, l)
        exact False.elim ((not_lt_of_gt hpV.2.2) (hl.trans hm))
    have hlk : l = k := congrArg Prod.snd (d.coordinate_injective hc)
    simp only [hlk, mem_singleton_iff]
  · rintro rfl
    exact ⟨⟨hcV, hat, htb⟩, k, rfl⟩

/-- The full residual strip is G-delta. -/
theorem isGδ_strip : IsGδ d.strip :=
  isGδ_residual d.row d.ports (fun n ↦ (d.compact_band n).isClosed) d.isDiscrete_ports

/-- The region strictly above the boundary row is open. -/
theorem isOpen_upperDomain : IsOpen d.upperDomain := by
  have h := (d.upper_semicontinuous 0).IsClosed_hypograph.isOpen_compl
  simpa only [compl_ofPred, not_le, upperDomain] using h

/-- The actual thinned upper seed is G-delta in the ambient product. -/
theorem isGδ_thin : IsGδ d.thin :=
  isGδ_thinned d.isGδ_strip d.isOpen_upperDomain (d.isDiscrete_ports 0)
    Prod.fst continuous_fst (countable_range _)

instance : PolishSpace d.Space := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact d.isGδ_thin.polishSpace

/-- The boundary row intersects the thin seed exactly in its ports. -/
theorem thin_inter_boundary_row : d.thin ∩ d.row 0 = d.ports 0 := by
  ext x
  constructor
  · rintro ⟨hx, hxrow⟩
    rcases hx with hx | hx
    · exact hx
    · exact False.elim ((not_lt_of_ge hxrow.2) hx.1.2)
  · rintro ⟨k, rfl⟩
    exact ⟨d.boundary_port_mem_thin k, d.port_mem_row (0, k)⟩

/-- The boundary-port inclusion has exactly the ambient boundary-port trace as its range. -/
theorem range_boundaryPort : range d.boundaryPort =
    (Subtype.val : d.Space → Ambient) ⁻¹' d.ports 0 := by
  ext x
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨k, rfl⟩
  · rintro ⟨k, hk⟩
    exact ⟨k, Subtype.ext hk⟩

/-- The boundary ports form a closed subset of the thin seed. -/
theorem isClosed_boundaryPorts : IsClosed (range d.boundaryPort) := by
  have he : range d.boundaryPort = (Subtype.val : d.Space → Ambient) ⁻¹' d.row 0 := by
    rw [d.range_boundaryPort]
    ext x
    constructor
    · intro hx
      exact (d.thin_inter_boundary_row.symm ▸ hx).2
    · intro hx
      exact d.thin_inter_boundary_row ▸ ⟨x.property, hx⟩
  rw [he]
  exact (d.compact_band 0).isClosed.preimage continuous_subtypeVal

/-- The boundary ports are discrete in the thin seed. -/
theorem isDiscrete_boundaryPorts : IsDiscrete (range d.boundaryPort) := by
  rw [d.range_boundaryPort]
  exact (d.isDiscrete_ports 0).preimage continuous_subtypeVal.continuousOn Subtype.val_injective

/-- The boundary-port inclusion is injective. -/
theorem boundaryPort_injective : Function.Injective d.boundaryPort := by
  intro k l he
  exact congrArg Prod.snd (d.coordinate_injective
    (congrArg (fun x : d.Space ↦ x.val.1) he))

/-- Every vertical interval of length greater than one has uncountably many points off the rows. -/
theorem not_countable_vertical_residual (c : Horizontal) {a b : ℝ} (hab : 1 < b - a) :
    ¬(Icc a b \ ⋃ n, {t : ℝ | (c, t) ∈ d.row n}).Countable := by
  apply not_countable_residual isCompact_Icc isPreconnected_Icc
  · intro h
    have ha : a ∈ Icc a b := ⟨le_rfl, by linarith⟩
    have hb : b ∈ Icc a b := ⟨by linarith, le_rfl⟩
    have he := h ha hb
    linarith
  · intro n
    exact (d.compact_band n).isClosed.preimage (continuous_const.prodMk continuous_id)
  · intro n m hnm
    exact (d.disjoint_band hnm).preimage (fun t : ℝ ↦ (c, t))
  · intro n hn
    have ha : (c, a) ∈ d.row n := hn ⟨le_rfl, by linarith⟩
    have hb : (c, b) ∈ d.row n := hn ⟨by linarith, le_rfl⟩
    have hh := d.vertical_bound n (c, a) ha (c, b) hb
    rw [Real.dist_eq] at hh
    have : b - a ≤ 1 := (le_abs_self (b - a)).trans (by simpa [abs_sub_comm] using hh)
    linarith

/-- Every nonport coordinate has uncountably many points in the thinned seed. -/
theorem not_countable_thin_fiber {c : Horizontal} (hc : c ∉ d.boundaryCoordinates) :
    ¬{t : ℝ | (c, t) ∈ d.thin}.Countable := by
  intro h
  apply d.not_countable_vertical_residual c
    (a := d.upper 0 c + 1) (b := d.upper 0 c + 3) (by linarith)
  apply h.mono
  intro t ht
  right
  refine ⟨⟨?_, ?_⟩, hc⟩
  · intro hdel
    obtain ⟨n, hn, _⟩ := mem_iUnion.mp hdel
    exact ht.2 (mem_iUnion.mpr ⟨n, hn⟩)
  · change d.upper 0 c < t
    linarith [ht.1.1]

/-- Finitely many deleted points cannot exhaust a nonport vertical fiber. -/
theorem exists_thin_fiber_avoiding {c : Horizontal} (hc : c ∉ d.boundaryCoordinates)
    {F : Set Ambient} (hF : F.Finite) : ∃ t, (c, t) ∈ d.thin ∧ (c, t) ∉ F := by
  by_contra h
  push Not at h
  apply d.not_countable_thin_fiber hc
  have hcnt : (Prod.snd '' F).Countable := (hF.image Prod.snd).countable
  apply hcnt.mono
  intro t ht
  exact ⟨(c, t), h t ht, rfl⟩

/-- The coordinate map of the actual thin seed is onto. -/
theorem projection_surjective : Function.Surjective d.projection := by
  intro c
  by_cases hc : c ∈ d.boundaryCoordinates
  · obtain ⟨k, rfl⟩ := hc
    exact ⟨d.boundaryPort k, rfl⟩
  · obtain ⟨t, ht, _⟩ := d.exists_thin_fiber_avoiding hc finite_empty
    exact ⟨⟨(c, t), ht⟩, rfl⟩

end TopologyByExample.Conj5ThinSeed.StripData
