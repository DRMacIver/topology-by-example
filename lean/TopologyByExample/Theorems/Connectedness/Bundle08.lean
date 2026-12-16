/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Algebra.Ring.BooleanRing
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Spaces.SetTheoretic.Bundle07
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Polish.Bundle12
public import TopologyByExample.Theorems.Polish.Bundle16
public import TopologyByExample.Theorems.SeparationVariants

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle08`

Consolidated from 18 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ArcConnectedObstructions
section _Consolidated_001

/-!
# Arc connectedness against Rothberger spaces and local countability

An arc connected weak Hausdorff Rothberger space has at most one point: injective paths are closed
embeddings, and a closed copy of the unit interval would be a Rothberger obstruction. An arc
connected space with a point having a countable neighbourhood has at most one point, since an
injective path would send an interval into the neighbourhood.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatI

variable {X : Type*} [TopologicalSpace X]

/-- A weak Hausdorff Rothberger space contains no injective path. -/
theorem no_injective_path [WeakHausdorffSpace X] {x y : X} (p : Path x y)
    (hp : Function.Injective p) (h : CoverGames.Wins .point .one .sequence X) : False := by
  classical
  have hcl : IsClosedMap p := WeakHausdorffSpace.isClosedMap p.continuous
  let f : X → ℝ := fun z ↦ if hz : z ∈ range p then 5 * ((hz.choose : unitInterval) : ℝ) else 0
  have hf : ∀ t : unitInterval, f (p t) = 5 * (t : ℝ) := by
    intro t
    have hr : p t ∈ range p := mem_range_self t
    have : hr.choose = t := hp hr.choose_spec
    have h2 : f (p t) = 5 * ((hr.choose : unitInterval) : ℝ) := by
      simp only [f]
      split
      · rfl
      · exact absurd hr ‹_›
    rw [h2, this]
  refine CoverGames.not_rothberger_on (s := range p) (f := f) ?_ ?_ h
  · intro a b
    have hc : IsClosed (p '' {t : unitInterval | 5 * (t : ℝ) ∉ Ioo a b}) :=
      hcl _ ((isOpen_Ioo.preimage
        (by fun_prop : Continuous fun t : unitInterval ↦ 5 * (t : ℝ))).isClosed_compl)
    rw [← isClosed_compl_iff]
    convert hc using 1
    ext z
    constructor
    · rintro hz
      simp only [mem_compl_iff, mem_union, mem_preimage, not_or, not_not] at hz
      obtain ⟨hz1, hz2⟩ := hz
      obtain ⟨t, rfl⟩ := hz1
      exact ⟨t, by simpa [hf] using hz2, rfl⟩
    · rintro ⟨t, ht, rfl⟩
      simp only [mem_compl_iff, mem_union, mem_preimage, not_or, not_not]
      exact ⟨mem_range_self t, by simpa [hf] using ht⟩
  · intro z hz
    refine ⟨p ⟨z / 5, div_nonneg hz.1 (by norm_num), by linarith [hz.2]⟩,
      mem_range_self _, ?_⟩
    rw [hf]
    ring

/-- An arc connected weak Hausdorff Rothberger space has at most one point. -/
theorem subsingleton_of_rothberger [InjectivelyPathConnectedSpace X] [WeakHausdorffSpace X]
    (h : CoverGames.Wins .point .one .sequence X) : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  exact no_injective_path p hp h

/-- An arc connected space in which every point has a countable neighbourhood has at most one
point. -/
theorem subsingleton_of_locallyCountable [InjectivelyPathConnectedSpace X]
    [h : LocallyCountableSpace X] :
    Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  obtain ⟨N, hN, hc⟩ := h.out x
  have hn : p ⁻¹' N ∈ 𝓝 (0 : unitInterval) := by
    exact p.continuous.continuousAt.preimage_mem_nhds (by simpa using hN)
  have hcount : (p ⁻¹' N).Countable := hc.preimage hp
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hn
  have hsub : Ioo 0 (min ε 1) ⊆ ((↑) : unitInterval → ℝ) '' (p ⁻¹' N) := by
    intro t ht
    have h1 : t ≤ 1 := (ht.2.trans_le (min_le_right _ _)).le
    refine ⟨⟨t, ht.1.le, h1⟩, hball ?_, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    simp only [sub_zero, Set.Icc.coe_zero]
    rw [abs_of_pos ht.1]
    exact ht.2.trans_le (min_le_left _ _)
  have := (hcount.image _).mono hsub
  simp only [Cardinal.Real.Ioo_countable_iff] at this
  exact absurd this (not_le.mpr (lt_min hε one_pos))

end TopologyByExample.SatI

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClopenLocalization
section _Consolidated_002

/-!
# Localizing homeomorphisms to clopen neighbourhoods

In a space with open orbits we can realize germs of homeomorphisms fixing a point by
homeomorphisms supported in a prescribed clopen neighbourhood, with finite constraints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- Exchange just the pairs linked by a homeomorphism from one clopen set to another. -/
private theorem clopen_exchange {A B : Set X} (hA : IsClopen A) (hB : IsClopen B)
    (hab : Disjoint A B) (h : X ≃ₜ X) :
    ∃ k : X ≃ₜ X, ∀ z, (z ∈ A → h z ∈ B → k z = h z) ∧
      (z ∈ B → h.symm z ∈ A → k z = h.symm z) ∧
      (z ∉ A ∩ h ⁻¹' B → z ∉ B ∩ h.symm ⁻¹' A → k z = z) := by
  classical
  let U := A ∩ h ⁻¹' B
  let V := B ∩ h.symm ⁻¹' A
  have hu : IsClopen U := hA.inter (hB.preimage h.continuous)
  have hv : IsClopen V := hB.inter (hA.preimage h.symm.continuous)
  have disj : Disjoint U V := hab.mono inter_subset_left inter_subset_left
  let f := U.piecewise h (V.piecewise h.symm id)
  have hf : Continuous f := h.continuous.piecewise (by simp [hu.frontier_eq])
    (h.symm.continuous.piecewise (by simp [hv.frontier_eq]) continuous_id)
  have left (z : X) (hz : z ∈ U) : f z = h z := by simp [f, hz]
  have right (z : X) (hz : z ∈ V) : f z = h.symm z := by
    have hzu : z ∉ U := fun hz' ↦ Set.disjoint_left.mp disj hz' hz
    simp [f, hz, hzu]
  have rest (z : X) (hzu : z ∉ U) (hzv : z ∉ V) : f z = z := by simp [f, hzu, hzv]
  have inv (z : X) : f (f z) = z := by
    by_cases hzu : z ∈ U
    · rw [left z hzu, right (h z) ⟨hzu.2, by simpa using hzu.1⟩, h.symm_apply_apply]
    by_cases hzv : z ∈ V
    · rw [right z hzv, left (h.symm z) ⟨hzv.2, by simpa using hzv.1⟩, h.apply_symm_apply]
    · rw [rest z hzu hzv, rest z hzu hzv]
  exact ⟨⟨⟨f, f, inv, inv⟩, hf, hf⟩, fun z ↦
    ⟨fun ha hb ↦ left z ⟨ha, hb⟩, fun hb ha ↦ right z ⟨hb, ha⟩, rest z⟩⟩

/-- If there is a second clopen patch in the orbit, exchange the patches twice. -/
private theorem localize_by_exchange {A B : Set X} (hA : IsClopen A) (hB : IsClopen B)
    (hab : Disjoint A B) (h : X ≃ₜ X) {x : X} (hx : x ∈ A) (hy : h x ∈ B)
    {F : Set X} (hF : F.Finite) :
    ∃ E : Set X, E.Finite ∧ ∀ g : X ≃ₜ X, (∀ z ∈ E, g z = z) →
      ∃ k : X ≃ₜ X, (∀ z ∈ F, k z = z) ∧ (∀ z ∉ A ∪ B, k z = z) ∧
        (k : X → X) =ᶠ[𝓝 x] (g : X → X) := by
  refine ⟨insert x (F ∪ h.symm '' F), (hF.union (hF.image _)).insert _, fun g hg ↦ ?_⟩
  let t := g.trans h
  obtain ⟨u, hu⟩ := clopen_exchange hA hB hab t
  obtain ⟨v, hv⟩ := clopen_exchange hA hB hab h
  refine ⟨u.trans v.symm, ?_, ?_, ?_⟩
  · intro z hz
    change v.symm (u z) = z
    rw [v.symm_apply_eq]
    have hf : t z = h z := by simp [t, hg z (mem_insert_of_mem _ (Or.inl hz))]
    have hi : t.symm z = h.symm z := g.symm_apply_eq.mpr
      (hg _ (mem_insert_of_mem _ (Or.inr ⟨z, hz, rfl⟩))).symm
    by_cases h1 : z ∈ A ∩ h ⁻¹' B
    · rw [(hu z).1 h1.1 (hf.symm ▸ h1.2), hf, (hv z).1 h1.1 h1.2]
    by_cases h2 : z ∈ B ∩ h.symm ⁻¹' A
    · rw [(hu z).2.1 h2.1 (hi.symm ▸ h2.2), hi, (hv z).2.1 h2.1 h2.2]
    · rw [(hu z).2.2 (by simpa only [mem_inter_iff, mem_preimage, hf] using h1)
          (by simpa only [mem_inter_iff, mem_preimage, hi] using h2), (hv z).2.2 h1 h2]
  · intro z hz
    have na : z ∉ A := fun ha ↦ hz (Or.inl ha)
    have nb : z ∉ B := fun hb ↦ hz (Or.inr hb)
    change v.symm (u z) = z
    rw [v.symm_apply_eq, (hu z).2.2 (fun m ↦ na m.1) (fun m ↦ nb m.1),
      (hv z).2.2 (fun m ↦ na m.1) (fun m ↦ nb m.1)]
  · have gx := hg x (mem_insert x _)
    have tx : t x ∈ B := by simpa [t, gx] using hy
    filter_upwards [hA.isOpen.mem_nhds hx, g.continuous.continuousAt
      (hA.isOpen.mem_nhds (gx.symm ▸ hx : g x ∈ A)),
      t.continuous.continuousAt (hB.isOpen.mem_nhds tx)] with z hz hzg hzt
    exact v.symm_apply_eq.mpr (((hu z).1 hz hzt).trans ((hv (g z)).1 hzg hzt).symm)

/-- In a space with open orbits, fixing a suitable finite set suffices to realize a germ at
a point by a homeomorphism supported in a given clopen neighbourhood and fixing a prescribed
finite set pointwise. -/
theorem localize_clopen [OpenOrbitsSpace X] {C : Set X} (hC : IsClopen C) {x : X} (hx : x ∈ C)
    {F : Set X} (hF : F.Finite) :
    ∃ E : Set X, E.Finite ∧ ∀ g : X ≃ₜ X, (∀ z ∈ E, g z = z) →
      ∃ k : X ≃ₜ X, (∀ z ∈ F, k z = z) ∧ (∀ z ∉ C, k z = z) ∧
        (k : X → X) =ᶠ[𝓝 x] (g : X → X) := by
  classical
  let D := C ∩ CdhLocallyCompact.orbit x
  have hD : IsClopen D := hC.inter (CdhOrbits.isClopen_of_invariant
    fun h _ ↦ (CdhLocallyCompact.map_mem_orbit_iff h).symm)
  have hxD : x ∈ D := ⟨hx, CdhLocallyCompact.mem_orbit_self x⟩
  by_cases split : ∃ S : Set X, IsClopen S ∧ x ∈ S ∧ ¬D ⊆ S
  · obtain ⟨S, hs, hxs, hnot⟩ := split
    obtain ⟨y, ⟨hyc, h, rfl⟩, hys⟩ := Set.not_subset.mp hnot
    obtain ⟨E, he, loc⟩ := localize_by_exchange (hC.inter hs) (hC.inter hs.compl)
      (disjoint_compl_right.mono inter_subset_right inter_subset_right) h ⟨hx, hxs⟩ ⟨hyc, hys⟩ hF
    refine ⟨E, he, fun g hg ↦ ?_⟩
    obtain ⟨k, hk, hrest, hnear⟩ := loc g hg
    exact ⟨k, hk, fun z hz ↦ hrest z fun hmem ↦
      hz ((union_subset inter_subset_left inter_subset_left) hmem), hnear⟩
  · have whole {S : Set X} (hs : IsClopen S) (hxs : x ∈ S) : D ⊆ S := by
      by_contra hn
      exact split ⟨S, hs, hxs, hn⟩
    refine ⟨insert x F, hF.insert x, fun g hg ↦ ?_⟩
    have gx := hg x (mem_insert x _)
    have fw : D ⊆ g ⁻¹' D := whole (hD.preimage g.continuous) (by simpa [gx] using hxD)
    have bw : D ⊆ g.symm ⁻¹' D := whole (hD.preimage g.symm.continuous)
      (by simpa [g.symm_apply_eq.mpr gx.symm] using hxD)
    let k : X ≃ₜ X :=
      { toFun := D.piecewise g id
        invFun := D.piecewise g.symm id
        left_inv := fun z ↦ by
          by_cases hz : z ∈ D
          · simp [piecewise, hz, show g z ∈ D from fw hz]
          · simp [piecewise, hz]
        right_inv := fun z ↦ by
          by_cases hz : z ∈ D
          · simp [piecewise, hz, show g.symm z ∈ D from bw hz]
          · simp [piecewise, hz]
        continuous_toFun := g.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id
        continuous_invFun := g.symm.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id }
    refine ⟨k, ?_, ?_, ?_⟩
    · intro z hz
      change D.piecewise g id z = z
      simp [piecewise, hg z (mem_insert_of_mem x hz)]
    · intro z hz
      change D.piecewise g id z = z
      simp [show z ∉ D from fun m ↦ hz m.1]
    · filter_upwards [hD.isOpen.mem_nhds hxD] with z hz
      exact piecewise_eq_of_mem _ _ _ hz

end TopologyByExample.HomeoGroups

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ClopenTransversalSeedPorts
section _Consolidated_003

/-!
# Marked ports in the compact-transversal seed

The boundary ports and a chosen root are supplemented by upper ports escaping
to infinity. Deleting these upper ports retains the compact section and the
exact binary reflection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.ClopenTransversalSeed

open Conj5ThinSeed Conj5CantorCenters

/-- The child ports are the original boundary ports. -/
def childPort (n : ℕ) : Space := thinInclusion (data.boundaryPort n)

/-- The root lies on the compact section above a different row coordinate. -/
def root : Space := sectionMap (data.coordinate (1, 0))

/-- The child-port coordinates are dense in the Cantor base. -/
theorem denseRange_projection_childPort : DenseRange (projection ∘ childPort) :=
  data.dense_coordinate 0

/-- The root coordinate differs from every child-port coordinate. -/
theorem projection_root_ne_childPort (n : ℕ) : projection root ≠ projection (childPort n) := by
  intro h
  have he := congrArg Prod.fst (data.coordinate_injective h)
  norm_num at he

/-- Child ports are distinct. -/
theorem childPort_injective : Function.Injective childPort := by
  intro n m h
  exact congrArg Prod.snd (data.coordinate_injective (congrArg projection h))

/-- The root is distinct from every child port. -/
theorem root_ne_childPort (n : ℕ) : root ≠ childPort n :=
  fun h ↦ projection_root_ne_childPort n (congrArg projection h)

/-- The boundary ports form the closed trace of the boundary row. -/
theorem range_childPort : range childPort =
    (Subtype.val : Space → Ambient) ⁻¹' data.row 0 := by
  ext x
  constructor
  · rintro ⟨n, rfl⟩
    exact data.port_mem_row (0, n)
  · intro hx
    rcases x.property with ⟨n, hn⟩ | hu
    · exact ⟨n, Subtype.ext hn⟩
    · exact False.elim ((not_lt_of_ge hx.2) hu.2)

/-- The child ports are closed. -/
theorem isClosed_childPorts : IsClosed (range childPort) := by
  rw [range_childPort]
  exact (data.compact_band 0).isClosed.preimage continuous_subtypeVal

/-- The child ports form a discrete subset. -/
theorem isDiscrete_childPorts : IsDiscrete (range childPort) := by
  have he : range childPort = (Subtype.val : Space → Ambient) ⁻¹' data.ports 0 := by
    ext x
    constructor
    · rintro ⟨n, rfl⟩
      exact ⟨n, rfl⟩
    · rintro ⟨n, hn⟩
      exact ⟨n, Subtype.ext hn⟩
  rw [he]
  exact (data.isDiscrete_ports 0).preimage continuous_subtypeVal.continuousOn Subtype.val_injective

/-- Every nonempty clopen subset contains a child port. -/
theorem clopen_meets_childPorts {U : Set Space} (hU : IsClopen U) (hne : U.Nonempty) :
    ∃ n, childPort n ∈ U := by
  classical
  obtain ⟨x, hx⟩ := hne
  have hf := (continuous_boolIndicator_iff_isClopen U).mpr hU
  have hs : sectionMap (projection x) ∈ U := by
    apply (U.mem_iff_boolIndicator _).mpr
    rw [← binary_factor U.boolIndicator hf x]
    exact (U.mem_iff_boolIndicator _).mp hx
  obtain ⟨n, hn⟩ := denseRange_projection_childPort.exists_mem_open
    (hU.2.preimage continuous_sectionMap) ⟨projection x, hs⟩
  refine ⟨n, (U.mem_iff_boolIndicator _).mpr ?_⟩
  rw [binary_factor U.boolIndicator hf]
  exact (U.mem_iff_boolIndicator _).mp hn

/-- A uniform height bound for the compact section and boundary row. -/
theorem exists_roof : ∃ b : ℝ, (∀ c, sectionHeight c ≤ b) ∧ ∀ c, data.upper 0 c ≤ b := by
  have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  obtain ⟨a, ha⟩ := (isCompact_range continuous_sectionHeight).bddAbove
  obtain ⟨b, hb⟩ := ((data.compact_band 0).image continuous_snd).bddAbove
  refine ⟨max a b, fun c ↦ (ha (mem_range_self c)).trans (le_max_left _ _), fun c ↦ ?_⟩
  exact (hb ⟨(c, data.upper 0 c), ⟨data.lower_le_upper 0 c, le_rfl⟩, rfl⟩).trans
    (le_max_right _ _)

/-- A height above both compact sets. -/
def roof : ℝ := exists_roof.choose

/-- The section lies below the roof. -/
theorem sectionHeight_le_roof (c : Horizontal) : sectionHeight c ≤ roof :=
  exists_roof.choose_spec.1 c

/-- The boundary row lies below the roof. -/
theorem upper_le_roof (c : Horizontal) : data.upper 0 c ≤ roof :=
  exists_roof.choose_spec.2 c

/-- Each designated high interval has a point outside all completed rows. -/
theorem exists_upper_port_height (n : ℕ) :
    ∃ t : ℝ, t ∈ Icc (3 * n + roof + 1) (3 * n + roof + 3) ∧
      ∀ k, (data.coordinate (0, n), t) ∉ data.row k := by
  have h := data.not_countable_vertical_residual (data.coordinate (0, n))
    (a := 3 * n + roof + 1) (b := 3 * n + roof + 3) (by linarith)
  have hne : (Icc (3 * (n : ℝ) + roof + 1) (3 * n + roof + 3) \
      ⋃ k, {t : ℝ | (data.coordinate (0, n), t) ∈ data.row k}).Nonempty := by
    by_contra hn
    apply h
    rw [not_nonempty_iff_eq_empty.mp hn]
    exact countable_empty
  obtain ⟨t, ht, hn⟩ := hne
  exact ⟨t, ht, fun k hk ↦ hn (mem_iUnion.mpr ⟨k, hk⟩)⟩

/-- A selected upper-port height. -/
def upperPortHeight (n : ℕ) : ℝ := (exists_upper_port_height n).choose

/-- Bounds on the chosen upper-port height. -/
theorem upperPortHeight_bounds (n : ℕ) :
    upperPortHeight n ∈ Icc (3 * n + roof + 1) (3 * n + roof + 3) :=
  (exists_upper_port_height n).choose_spec.1

/-- Every upper port misses every completed row. -/
theorem upperPort_notMem_row (n k : ℕ) :
    (data.coordinate (0, n), upperPortHeight n) ∉ data.row k :=
  (exists_upper_port_height n).choose_spec.2 k

/-- The upper port belongs to the unthinned upper seed. -/
theorem upperPort_mem_carrier (n : ℕ) :
    (data.coordinate (0, n), upperPortHeight n) ∈ carrier := by
  right
  constructor
  · rintro h
    obtain ⟨k, hk, _⟩ := mem_iUnion.mp h
    exact upperPort_notMem_row n k hk
  · change data.upper 0 (data.coordinate (0, n)) < upperPortHeight n
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith [(upperPortHeight_bounds n).1, upper_le_roof (data.coordinate (0, n))]

/-- The upper ports will be collapsed to the dispersion point. -/
def upperPort (n : ℕ) : Space := ⟨_, upperPort_mem_carrier n⟩

/-- The upper ports are separated by at least one in the ambient metric. -/
theorem upperPort_separated : Pairwise (fun n m ↦ 1 ≤ dist (upperPort n) (upperPort m)) := by
  intro n m hnm
  have hbound : 1 ≤ |upperPortHeight n - upperPortHeight m| := by
    rcases lt_or_gt_of_ne hnm with hlt | hlt
    · have hcast : (n : ℝ) + 1 ≤ m := by exact_mod_cast Nat.succ_le_of_lt hlt
      linarith [(upperPortHeight_bounds n).2, (upperPortHeight_bounds m).1,
        neg_le_abs (upperPortHeight n - upperPortHeight m)]
    · have hcast : (m : ℝ) + 1 ≤ n := by exact_mod_cast Nat.succ_le_of_lt hlt
      linarith [(upperPortHeight_bounds n).1, (upperPortHeight_bounds m).2,
        le_abs_self (upperPortHeight n - upperPortHeight m)]
  exact hbound.trans (le_max_right _ _)

/-- The upper-port map is a closed embedding. -/
theorem isClosedEmbedding_upperPort : IsClosedEmbedding upperPort :=
  Metric.isClosedEmbedding_of_pairwise_le_dist zero_lt_one upperPort_separated

/-- The upper ports are closed. -/
theorem isClosed_upperPorts : IsClosed (range upperPort) :=
  isClosedEmbedding_upperPort.isClosed_range

/-- The upper ports form a discrete subset. -/
theorem isDiscrete_upperPorts : IsDiscrete (range upperPort) := by
  exact isClosedEmbedding_upperPort.isEmbedding.isDiscrete_range

/-- The upper ports miss the entire thinned seed. -/
theorem upperPort_notMem_thin (n : ℕ) : (upperPort n).val ∉ data.thin := by
  rintro (hp | hp)
  · obtain ⟨m, hm⟩ := hp
    apply upperPort_notMem_row n 0
    change (upperPort n).val ∈ data.row 0
    rw [← hm]
    exact data.port_mem_row (0, m)
  · exact hp.2 ⟨n, rfl⟩

/-- The upper ports miss the compact section. -/
theorem sectionMap_notMem_upperPorts (c : Horizontal) : sectionMap c ∉ range upperPort := by
  rintro ⟨n, hn⟩
  have he : upperPortHeight n = sectionHeight c := congrArg (fun x : Space ↦ x.val.2) hn
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  linarith [(upperPortHeight_bounds n).1, sectionHeight_le_roof c]

/-- The seed after removing the upper ports. -/
abbrev Punctured := ↥((range upperPort)ᶜ)

instance : PolishSpace Punctured := isClosed_upperPorts.isOpen_compl.isGδ.polishSpace

/-- Inclusion of the thin seed in the seed with upper ports removed. -/
def puncturedThinInclusion (x : data.Space) : Punctured :=
  ⟨thinInclusion x, by
    rintro ⟨n, hn⟩
    exact upperPort_notMem_thin n (congrArg Subtype.val hn ▸ x.property)⟩

/-- The compact section survives deletion of the upper ports. -/
def puncturedSectionMap (c : Horizontal) : Punctured :=
  ⟨sectionMap c, sectionMap_notMem_upperPorts c⟩

/-- The surviving section is continuous. -/
theorem continuous_puncturedSectionMap : Continuous puncturedSectionMap :=
  continuous_sectionMap.subtype_mk _

/-- The generic points remain dense after the upper ports are deleted. -/
theorem dense_generic_punctured : Dense {x : Punctured | x.val.val ∈ data.genericPoints ∅} := by
  exact dense_generic.preimage isClosed_upperPorts.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap

/-- Every binary function on the punctured seed still factors through the Cantor section. -/
theorem punctured_binary_factor (f : Punctured → Bool) (hf : Continuous f) (x : Punctured) :
    f x = f (puncturedSectionMap (projection x.val)) := by
  have he : EqOn f (fun z ↦ f (puncturedSectionMap (projection z.val)))
      {z : Punctured | z.val.val ∈ data.genericPoints ∅} := by
    intro z hz
    let a : data.Space := ⟨z.val.val, (data.genericPoints_subset hz).1⟩
    let b : data.Space := ⟨(z.val.val.1, sectionHeight z.val.val.1), Or.inr
      ⟨section_mem_upper _, fun h ↦ hz.2.2 (Or.inl (by
        obtain ⟨k, hk⟩ := h
        exact ⟨(0, k), hk⟩))⟩⟩
    exact data.generic_ray_constant_empty (f ∘ puncturedThinInclusion)
      (hf.comp (continuous_thinInclusion.subtype_mk _)) a b hz.2.2 rfl
  exact he.closure hf
    (hf.comp (continuous_puncturedSectionMap.comp
      (continuous_projection.comp continuous_subtypeVal))) (dense_generic_punctured x)

/-- Every nonempty clopen of the punctured seed still contains a child port. -/
theorem punctured_clopen_meets_childPorts {U : Set Punctured} (hU : IsClopen U)
    (hne : U.Nonempty) : ∃ n, puncturedThinInclusion (data.boundaryPort n) ∈ U := by
  classical
  obtain ⟨x, hx⟩ := hne
  have hf := (continuous_boolIndicator_iff_isClopen U).mpr hU
  have hs : puncturedSectionMap (projection x.val) ∈ U := by
    apply (U.mem_iff_boolIndicator _).mpr
    rw [← punctured_binary_factor U.boolIndicator hf x]
    exact (U.mem_iff_boolIndicator _).mp hx
  obtain ⟨n, hn⟩ := denseRange_projection_childPort.exists_mem_open
    (hU.2.preimage continuous_puncturedSectionMap) ⟨projection x.val, hs⟩
  refine ⟨n, (U.mem_iff_boolIndicator _).mpr ?_⟩
  rw [punctured_binary_factor U.boolIndicator hf]
  exact (U.mem_iff_boolIndicator _).mp hn

/-- Every nonempty clopen subset contains an upper collapse port. -/
theorem clopen_meets_upperPorts {U : Set Space} (hU : IsClopen U) (hne : U.Nonempty) :
    ∃ n, upperPort n ∈ U := by
  classical
  obtain ⟨n, hn⟩ := clopen_meets_childPorts hU hne
  have hf := (continuous_boolIndicator_iff_isClopen U).mpr hU
  apply Exists.intro n
  apply (U.mem_iff_boolIndicator _).mpr
  rw [binary_factor U.boolIndicator hf]
  change U.boolIndicator (sectionMap (projection (childPort n))) = true
  rw [← binary_factor U.boolIndicator hf (childPort n)]
  exact (U.mem_iff_boolIndicator _).mp hn

/-- All ports to be kept uniformly separated. -/
def markedPorts : Set Space := ({root} ∪ range childPort) ∪ range upperPort

/-- The marked ports are closed. -/
theorem isClosed_markedPorts : IsClosed markedPorts :=
  (isClosed_singleton.union isClosed_childPorts).union isClosed_upperPorts

/-- The marked ports form a discrete subset. -/
theorem isDiscrete_markedPorts : IsDiscrete markedPorts :=
  ((subsingleton_singleton.isDiscrete).union isDiscrete_childPorts
    isClosed_singleton isClosed_childPorts).union isDiscrete_upperPorts
      (isClosed_singleton.union isClosed_childPorts) isClosed_upperPorts

/-- The marked set is countable. -/
theorem countable_markedPorts : markedPorts.Countable :=
  ((countable_singleton root).union (countable_range childPort)).union
    (countable_range upperPort)

/-- The seed equipped with a chosen complete compatible metric. -/
def CompleteSeed := Space

instance : TopologicalSpace CompleteSeed := inferInstanceAs (TopologicalSpace Space)
instance : PolishSpace CompleteSeed := inferInstanceAs (PolishSpace Space)
instance : MetricSpace CompleteSeed := completelyMetrizableMetric CompleteSeed
instance : CompleteSpace CompleteSeed := complete_completelyMetrizableMetric CompleteSeed
instance : TotallyDisconnectedSpace CompleteSeed :=
  inferInstanceAs (TotallyDisconnectedSpace Space)

/-- The complete-metric copy has exactly the original topology. -/
def completeSeedHomeomorph : CompleteSeed ≃ₜ Space := Homeomorph.refl _

/-- The marked set in the complete-metric copy. -/
def completeMarkedPorts : Set CompleteSeed := completeSeedHomeomorph ⁻¹' markedPorts

instance : Countable completeMarkedPorts :=
  (countable_markedPorts.preimage completeSeedHomeomorph.injective).to_subtype

instance : DiscreteTopology completeMarkedPorts :=
  isDiscrete_iff_discreteTopology.mp
    (isDiscrete_markedPorts.preimage completeSeedHomeomorph.continuous.continuousOn
      completeSeedHomeomorph.injective)

/-- A continuous real separator on the marked ports. -/
def portSeparator : C(CompleteSeed, ℝ) := MetricAmalgam.separatingFunction completeMarkedPorts
  (isClosed_markedPorts.preimage completeSeedHomeomorph.continuous)

/-- The bounded complete seed metric makes all distinct marked ports unit-separated. -/
abbrev NormalizedSeed :=
  MetricAmalgam.NormalizedMetric portSeparator (ContinuousMap.const _ (0 : ℝ))

/-- The normalization preserves the seed topology. -/
def normalizedHomeomorph : NormalizedSeed ≃ₜ Space :=
  (MetricAmalgam.normalizedHomeomorph portSeparator (ContinuousMap.const _ (0 : ℝ))).trans
    completeSeedHomeomorph

/-- Distinct marked points have exact distance one after normalization. -/
theorem normalized_dist_eq_one {x y : Space} (hx : x ∈ markedPorts) (hy : y ∈ markedPorts)
    (hne : x ≠ y) :
    dist (normalizedHomeomorph.symm x) (normalizedHomeomorph.symm y) = 1 := by
  apply MetricAmalgam.normalized_dist_eq_one
  exact MetricAmalgam.separatingFunction_dist completeMarkedPorts
    (isClosed_markedPorts.preimage completeSeedHomeomorph.continuous)
      ⟨completeSeedHomeomorph.symm x, hx⟩ ⟨completeSeedHomeomorph.symm y, hy⟩
        (fun h ↦ hne (congrArg (fun z : completeMarkedPorts ↦ completeSeedHomeomorph z) h))

end TopologyByExample.ClopenTransversalSeed

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ClopenDispersionTreeCore
section _Consolidated_004

/-!
# A complete metric tree of compact-transversal seeds

Copies of the seed are indexed by finite lists. The root of the copy at
`n :: s` is glued to child port `n` in copy `s`. Padding embeds this gluing
in the complete metric amalgam construction. Retractions onto individual
copies will identify its topology and connected subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.ClopenDispersionTree

open MetricAmalgam

/-- The finite addresses of the copies, written with the newest edge first. -/
abbrev Node := List ℕ

/-- The bounded complete seed used in every copy. -/
abbrev Seed := ClopenTransversalSeed.NormalizedSeed

/-- The root of a seed. -/
def seedRoot : Seed := ClopenTransversalSeed.normalizedHomeomorph.symm
  ClopenTransversalSeed.root

/-- A child port of a seed. -/
def seedChild (n : ℕ) : Seed := ClopenTransversalSeed.normalizedHomeomorph.symm
  (ClopenTransversalSeed.childPort n)

/-- Root and child ports are indexed by the optional natural numbers. -/
def seedPort : Option ℕ → Seed
  | none => seedRoot
  | some n => seedChild n

/-- Distinct seed ports are at unit distance. -/
theorem seedPort_dist {a b : Option ℕ} (hab : a ≠ b) : dist (seedPort a) (seedPort b) = 1 := by
  cases a with
  | none =>
    cases b with
    | none => exact False.elim (hab rfl)
    | some n =>
      exact ClopenTransversalSeed.normalized_dist_eq_one (Or.inl (Or.inl rfl))
        (Or.inl (Or.inr (mem_range_self n))) (ClopenTransversalSeed.root_ne_childPort n)
  | some n =>
    cases b with
    | none =>
      rw [dist_comm]
      exact ClopenTransversalSeed.normalized_dist_eq_one (Or.inl (Or.inl rfl))
        (Or.inl (Or.inr (mem_range_self n))) (ClopenTransversalSeed.root_ne_childPort n)
    | some m =>
      exact ClopenTransversalSeed.normalized_dist_eq_one
        (Or.inl (Or.inr (mem_range_self n))) (Or.inl (Or.inr (mem_range_self m)))
        (fun h ↦ hab (congrArg some (ClopenTransversalSeed.childPort_injective h)))

/-- Root and child ports are all distinct. -/
theorem seedPort_injective : Function.Injective seedPort := by
  intro a b hab
  by_contra hne
  have hd := seedPort_dist hne
  rw [hab, dist_self] at hd
  norm_num at hd

/-- The labels occurring in one original seed copy. -/
def labels (s : Node) : Set Node := {s} ∪ range (fun n ↦ n :: s)

/-- A local label is either the root or one of the child labels. -/
def localIndex (s : Node) (k : labels s) : Option ℕ :=
  if k.val = s then none else k.val.head?

/-- The local root has index `none`. -/
@[simp] theorem localIndex_self (s : Node) : localIndex s ⟨s, Or.inl rfl⟩ = none := by
  simp [localIndex]

/-- A child label has its corresponding index. -/
@[simp] theorem localIndex_cons (s : Node) (n : ℕ) :
    localIndex s ⟨n :: s, Or.inr (mem_range_self n)⟩ = some n := by
  have hne : n :: s ≠ s := by intro h; have := congrArg List.length h; simp at this
  simp [localIndex, hne]

/-- A local index recovers the entire local label. -/
theorem localIndex_injective (s : Node) : Function.Injective (localIndex s) := by
  rintro ⟨k, hk⟩ ⟨l, hl⟩ he
  rcases hk with rfl | ⟨n, rfl⟩ <;> rcases hl with rfl | ⟨m, rfl⟩
  · rfl
  · simp only [localIndex_self, localIndex_cons] at he
    contradiction
  · simp only [localIndex_self, localIndex_cons] at he
    contradiction
  · simp only [localIndex_cons, Option.some.injEq] at he
    subst m
    rfl

/-- The actual point associated to a label in one seed. -/
def localPort (s : Node) (k : labels s) : Seed := seedPort (localIndex s k)

/-- The padded complete piece ofSeeds isolated copies of its missing labels. -/
abbrev Piece (s : Node) := Padding Seed Node (labels s)

/-- The unit-discrete common core. -/
abbrev Core := DiscreteCore Node

/-- The inclusion of the common core in each padded piece. -/
def port (s : Node) : Core → Piece s := Padding.port (labels s) (localPort s)

/-- Every core inclusion is isometric. -/
theorem isometry_port (s : Node) : Isometry (port s) :=
  Padding.isometry_port (labels s) (localPort s) fun _ _ hab ↦
    seedPort_dist (fun h ↦ hab (localIndex_injective s h))

/-- The complete metric tree of seed copies. -/
abbrev Tree := MetricAmalgam.Space port isometry_port

/-- The inclusion of an original seed copy. -/
def ofSeed (s : Node) (x : Seed) : Tree :=
  ofPiece port isometry_port s (UnitSum.inl x)

/-- The original copies embed isometrically. -/
theorem isometry_ofSeed (s : Node) : Isometry (ofSeed s) :=
  (isometry_ofPiece port isometry_port s).comp
    (UnitSum.isometry_inl BoundedMetric.dist_le_one)

/-- The point carrying a core label. -/
def node (s : Node) : Tree := core port isometry_port ⟨s⟩

/-- A node is the root of its own copy. -/
theorem node_eq_ofSeed_root (s : Node) : node s = ofSeed s seedRoot := by
  rw [node, core_eq_ofPiece port isometry_port s]
  congr 1
  rw [port, Padding.port_mem (labels s) (localPort s) s (Or.inl rfl)]
  simp only [localPort, localIndex_self, seedPort]

/-- A child root is identified with its parent child port. -/
theorem node_cons (s : Node) (n : ℕ) : node (n :: s) = ofSeed s (seedChild n) := by
  rw [node, core_eq_ofPiece port isometry_port s]
  congr 1
  rw [port, Padding.port_mem (labels s) (localPort s) (n :: s) (Or.inr (mem_range_self n))]
  simp only [localPort, localIndex_cons, seedPort]

/-- Every point belongs to an original seed copy. -/
theorem exists_ofSeed (x : Tree) : ∃ s y, ofSeed s y = x := by
  obtain ⟨s, ⟨y | k⟩, rfl⟩ := exists_piece port isometry_port x
  · exact ⟨s, y, rfl⟩
  · refine ⟨k.val.val, seedRoot, ?_⟩
    rw [← node_eq_ofSeed_root, node, core_eq_ofPiece port isometry_port s]
    congr 1
    exact Padding.port_notMem (labels s) (localPort s) _ k.val.property

/-- Which branch of a fixed piece contains a node. -/
def route (s : Node) : Node → Option ℕ
  | [] => none
  | n :: t => if t = s then some n else route s t

/-- Nodes no deeper than the target piece retract to its root. -/
theorem route_eq_none_of_length_le (s t : Node) (h : t.length ≤ s.length) : route s t = none := by
  induction t with
  | nil => rfl
  | cons n t ih =>
    have hne : t ≠ s := by intro he; simp [he] at h
    simp only [route, ite_eq_right hne]
    exact ih (by simpa using (Nat.le_trans (Nat.le_succ _) h))

/-- A node retracts to the root of its own piece. -/
@[simp] theorem route_self (s : Node) : route s s = none := route_eq_none_of_length_le s s le_rfl

/-- The retraction prescribed on the core labels. -/
def coreRetraction (s t : Node) : Seed := seedPort (route s t)

/-- The map on a piece is the identity for the target and constant otherwise. -/
def pieceRetraction (s t : Node) : Seed → Seed :=
  if t = s then id else fun _ ↦ coreRetraction s t

/-- Each piecewise retraction is nonexpanding. -/
theorem lipschitz_pieceRetraction (s t : Node) : LipschitzWith 1 (pieceRetraction s t) := by
  classical
  by_cases h : t = s
  · simpa only [pieceRetraction, ite_eq_left h] using LipschitzWith.id
  · simpa only [pieceRetraction, ite_eq_right h] using
      ((LipschitzWith.const (coreRetraction s t)).weaken (by norm_num))

/-- Retractions agree with the core label at every local port. -/
theorem pieceRetraction_localPort (s t : Node) (k : labels t) :
    pieceRetraction s t (localPort t k) = coreRetraction s k.val := by
  classical
  rcases k with ⟨k, hk⟩
  rcases hk with hk | ⟨n, rfl⟩
  · have hk : k = t := hk
    subst k
    by_cases h : t = s
    · subst t
      simp [pieceRetraction, localPort, coreRetraction, seedPort]
    · simp [pieceRetraction, h]
  · by_cases h : t = s
    · subst t
      simp [pieceRetraction, localPort, coreRetraction, route]
    · simp [pieceRetraction, coreRetraction, route, h]

/-- The padded retraction on each complete piece. -/
def paddedRetraction (s t : Node) : Piece t → Seed :=
  Padding.map (labels t) (pieceRetraction s t) (coreRetraction s)

/-- The padded retractions are nonexpanding. -/
theorem lipschitz_paddedRetraction (s t : Node) : LipschitzWith 1 (paddedRetraction s t) :=
  Padding.lipschitz_map (labels t) (pieceRetraction s t) (coreRetraction s)
    (lipschitz_pieceRetraction s t) BoundedMetric.dist_le_one

/-- The padded retractions agree at every common core label. -/
theorem paddedRetraction_port (s t : Node) (k : Core) :
    paddedRetraction s t (port t k) = coreRetraction s k.val :=
  Padding.map_port (labels t) (localPort t) (pieceRetraction s t) (coreRetraction s)
    (pieceRetraction_localPort s t) k

/-- Retraction of the entire tree onto one original seed. -/
def retract (s : Node) : Tree → Seed :=
  MetricAmalgam.map port isometry_port (paddedRetraction s) (fun k ↦ coreRetraction s k.val)
    (lipschitz_paddedRetraction s) (paddedRetraction_port s)

/-- Every retraction is nonexpanding. -/
theorem lipschitz_retract (s : Node) : LipschitzWith 1 (retract s) :=
  MetricAmalgam.lipschitz_map port isometry_port (paddedRetraction s)
    (fun k ↦ coreRetraction s k.val) (lipschitz_paddedRetraction s) (paddedRetraction_port s)

/-- Retractions have their prescribed restriction to each seed. -/
theorem retract_ofSeed (s t : Node) (x : Seed) :
    retract s (ofSeed t x) = pieceRetraction s t x := rfl

/-- A retraction fixes its target copy. -/
@[simp] theorem retract_ofSeed_self (s : Node) (x : Seed) : retract s (ofSeed s x) = x := by
  simp [retract_ofSeed, pieceRetraction]

/-- Retractions agree with their core prescription. -/
theorem retract_node (s t : Node) : retract s (node t) = coreRetraction s t :=
  MetricAmalgam.map_core port isometry_port (paddedRetraction s)
    (fun k ↦ coreRetraction s k.val) (lipschitz_paddedRetraction s) (paddedRetraction_port s) ⟨t⟩

/-- A route takes child `n` exactly on the descendants of that child. -/
theorem route_eq_some_iff (s t : Node) (n : ℕ) : route s t = some n ↔ (n :: s) <:+ t := by
  induction t with
  | nil => simp [route]
  | cons m t ih =>
    by_cases h : t = s
    · subst t
      have hn : ¬(n :: s) <:+ s := by
        intro hs
        have := hs.length_le
        simp at this
      simp [route, List.suffix_cons_iff, hn, eq_comm]
    · rw [route, ite_eq_right h, ih, List.suffix_cons_iff]
      have hne : n :: s ≠ m :: t := fun he ↦ h (List.cons.inj he).2.symm
      simp [hne]

/-- All routes together determine their node. -/
theorem routes_injective {s t : Node} (h : ∀ u, route u s = route u t) : s = t := by
  have hst : s <:+ t := by
    cases s with
    | nil => exact List.nil_suffix
    | cons n s =>
      apply (route_eq_some_iff s t n).mp
      rw [← h s]
      simp [route]
  have hts : t <:+ s := by
    cases t with
    | nil => exact List.nil_suffix
    | cons n t =>
      apply (route_eq_some_iff t s n).mp
      rw [h t]
      simp [route]
  exact hst.eq_of_length_le hts.length_le

/-- Every core retraction value is itself a local port. -/
theorem exists_localPort_coreRetraction (s t : Node) :
    ∃ k : labels s, localPort s k = coreRetraction s t := by
  cases he : route s t with
  | none =>
    exact ⟨⟨s, Or.inl rfl⟩, by simp [localPort, coreRetraction, he]⟩
  | some n =>
    exact ⟨⟨n :: s, Or.inr (mem_range_self n)⟩, by simp [localPort, coreRetraction, he]⟩

/-- A local port is the corresponding core node. -/
theorem ofSeed_localPort (s : Node) (k : labels s) : ofSeed s (localPort s k) = node k.val := by
  rw [node, core_eq_ofPiece port isometry_port s]
  change ofPiece port isometry_port s (UnitSum.inl (localPort s k)) = _
  congr 1
  exact (Padding.port_mem (labels s) (localPort s) k.val k.property).symm

/-- The retractions jointly separate points of the actual tree. -/
theorem retractions_injective : Function.Injective (fun x : Tree ↦ fun s ↦ retract s x) := by
  intro x y h
  have he : ∀ s, retract s x = retract s y := fun s ↦ congrFun h s
  obtain ⟨s, a, rfl⟩ := exists_ofSeed x
  obtain ⟨t, b, rfl⟩ := exists_ofSeed y
  by_cases hst : s = t
  · subst t
    have hab := he s
    simpa using congrArg (ofSeed s) hab
  · have ha : a = coreRetraction s t := by
      have hh := he s
      simpa [retract_ofSeed, pieceRetraction, Ne.symm hst] using hh
    have hb : b = coreRetraction t s := by
      have hh := (he t).symm
      simpa [retract_ofSeed, pieceRetraction, hst] using hh
    obtain ⟨k, hk⟩ := exists_localPort_coreRetraction s t
    obtain ⟨l, hl⟩ := exists_localPort_coreRetraction t s
    have hx : ofSeed s a = node k.val := by rw [ha, ← hk, ofSeed_localPort]
    have hy : ofSeed t b = node l.val := by rw [hb, ← hl, ofSeed_localPort]
    rw [hx, hy]
    congr 1
    apply routes_injective
    intro u
    apply seedPort_injective
    change coreRetraction u k.val = coreRetraction u l.val
    simpa only [hx, hy, retract_node] using he u

instance : TotallyDisconnectedSpace Tree := by
  constructor
  exact isTotallyDisconnected_of_image
    (continuous_pi (fun s ↦ (lipschitz_retract s).continuous)).continuousOn
    retractions_injective (isTotallyDisconnected_of_totallyDisconnectedSpace _)

instance : SeparableSpace Seed :=
  ClopenTransversalSeed.normalizedHomeomorph.symm.surjective.denseRange.separableSpace
    ClopenTransversalSeed.normalizedHomeomorph.symm.continuous

instance : SeparableSpace Tree := by
  let f : Node × Seed → Tree := fun p ↦ ofSeed p.1 p.2
  let : TopologicalSpace Node := ⊥
  have : DiscreteTopology Node := ⟨rfl⟩
  have hf : Continuous f := by
    apply continuous_prod_of_discrete_left.mpr
    exact fun s ↦ (isometry_ofSeed s).continuous
  exact (show Function.Surjective f from fun x ↦ by
    obtain ⟨s, a, ha⟩ := exists_ofSeed x
    exact ⟨(s, a), ha⟩).denseRange.separableSpace hf

instance : PolishSpace Tree := inferInstance

end TopologyByExample.ClopenDispersionTree

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ClopenDispersionTreeTopology
section _Consolidated_005

/-!
# The locally finite seed cover of the dispersion tree

Every noncore point has a neighbourhood in one seed, and every core point
has a neighbourhood meeting only the two incident seeds. This supplies
the local finiteness needed for depth-supported clopen diagonalization.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.ClopenDispersionTree

open MetricAmalgam

/-- Each seed copy is closed. -/
theorem isClosed_range_ofSeed (s : Node) : IsClosed (range (ofSeed s)) :=
  (isometry_ofSeed s).isUniformInducing.isComplete_range.isClosed

/-- The seed copies cover the tree. -/
theorem iUnion_range_ofSeed : ⋃ s, range (ofSeed s) = (univ : Set Tree) := by
  ext x
  simp only [mem_iUnion, mem_range, mem_univ, iff_true]
  exact exists_ofSeed x

/-- A core node is at unit distance from every nonincident seed. -/
theorem dist_node_ofSeed_of_notMem (k s : Node) (x : Seed) (hk : k ∉ labels s) :
    dist (node k) (ofSeed s x) = 1 := by
  rw [node, core_eq_ofPiece port isometry_port s]
  change dist (ofPiece port isometry_port s (port s ⟨k⟩))
    (ofPiece port isometry_port s (UnitSum.inl x)) = 1
  rw [(isometry_ofPiece port isometry_port s).dist_eq]
  rw [port, Padding.port_notMem (labels s) (localPort s) k hk, dist_comm,
    UnitSum.dist_inl_inr]

/-- A node occurs only in its own seed and its parent seed. -/
theorem label_incident (k s : Node) (h : k ∈ labels s) : s ∈ ({k, k.tail} : Set Node) := by
  rcases h with h | ⟨n, hn⟩
  · exact Or.inl h.symm
  · exact Or.inr (by simpa using congrArg List.tail hn)

/-- The original seed copies form a locally finite closed cover. -/
theorem locallyFinite_ofSeed : LocallyFinite (fun s ↦ range (ofSeed s)) := by
  intro x
  by_cases hx : x ∈ range (core port isometry_port)
  · obtain ⟨⟨k⟩, rfl⟩ := hx
    refine ⟨ball (node k) 1, ball_mem_nhds _ zero_lt_one, ?_⟩
    apply (toFinite ({k, k.tail} : Set Node)).subset
    rintro s ⟨y, ⟨a, rfl⟩, hy⟩
    apply label_incident k s
    by_contra h
    have hd := dist_node_ofSeed_of_notMem k s a h
    have hh := mem_ball'.mp hy
    linarith
  · obtain ⟨s, a, rfl⟩ := exists_ofSeed x
    let U := range (ofPiece port isometry_port s) \ range (core port isometry_port)
    have hU : IsOpen U := isOpen_bulk port isometry_port s
    refine ⟨U, hU.mem_nhds ⟨mem_range_self (UnitSum.inl a), hx⟩, ?_⟩
    apply (finite_singleton s).subset
    rintro t ⟨y, ⟨b, rfl⟩, ⟨⟨z, hz⟩, hyn⟩⟩
    by_contra hts
    exact hyn (ofPiece_eq_of_ne_mem_core port isometry_port hts hz.symm)

/-- A nonempty clopen in the tree reaches a child of any seed it meets. -/
theorem clopen_meets_child {U : Set Tree} (hU : IsClopen U) {s : Node}
    (hne : ((ofSeed s) ⁻¹' U).Nonempty) : ∃ n, node (n :: s) ∈ U := by
  let e := ClopenTransversalSeed.normalizedHomeomorph
  have hC : IsClopen ((ofSeed s ∘ e.symm) ⁻¹' U) :=
    hU.preimage ((isometry_ofSeed s).continuous.comp e.symm.continuous)
  have hn : ((ofSeed s ∘ e.symm) ⁻¹' U).Nonempty := by
    obtain ⟨a, ha⟩ := hne
    exact ⟨e a, by simpa using ha⟩
  obtain ⟨n, h⟩ := ClopenTransversalSeed.clopen_meets_childPorts hC hn
  refine ⟨n, ?_⟩
  rw [node_cons]
  exact h

/-- Nonempty clopens meet seed copies at arbitrarily large depths. -/
theorem clopen_meets_deep_piece {U : Set Tree} (hU : IsClopen U) (hne : U.Nonempty) (n : ℕ) :
    ∃ s, n ≤ s.length ∧ ((ofSeed s) ⁻¹' U).Nonempty := by
  induction n with
  | zero =>
    obtain ⟨x, hx⟩ := hne
    obtain ⟨s, a, rfl⟩ := exists_ofSeed x
    exact ⟨s, Nat.zero_le _, a, hx⟩
  | succ n ih =>
    obtain ⟨s, hs, hne⟩ := ih
    obtain ⟨k, hk⟩ := clopen_meets_child hU hne
    refine ⟨k :: s, by simpa using Nat.succ_le_succ hs, seedRoot, ?_⟩
    change ofSeed (k :: s) seedRoot ∈ U
    rwa [← node_eq_ofSeed_root]

end TopologyByExample.ClopenDispersionTree

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ClopenDispersionTreePorts
section _Consolidated_006

/-!
# The closed collapse ports of the dispersion tree

The upper ports in the different copies remain disjoint from the gluing
core. Their union is closed and meets every nonempty clopen of the tree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.ClopenDispersionTree

open MetricAmalgam

/-- An upper port in the normalized seed. -/
def seedUpper (n : ℕ) : Seed := ClopenTransversalSeed.normalizedHomeomorph.symm
  (ClopenTransversalSeed.upperPort n)

/-- Upper ports are distinct from the root and all child ports. -/
theorem seedUpper_ne_seedPort (n : ℕ) (k : Option ℕ) : seedUpper n ≠ seedPort k := by
  intro h
  have he := congrArg ClopenTransversalSeed.normalizedHomeomorph h
  cases k with
  | none =>
    exact ClopenTransversalSeed.sectionMap_notMem_upperPorts _ ⟨n, he⟩
  | some m =>
    apply ClopenTransversalSeed.upperPort_notMem_thin n
    have hh : ClopenTransversalSeed.upperPort n = ClopenTransversalSeed.childPort m := he
    rw [hh]
    exact ClopenTransversalSeed.data.boundary_port_mem_thin m

/-- Upper ports do not belong to the common gluing core. -/
theorem ofSeed_upper_notMem_core (s : Node) (n : ℕ) :
    ofSeed s (seedUpper n) ∉ range (core port isometry_port) := by
  rintro ⟨k, hk⟩
  rw [core_eq_ofPiece port isometry_port s] at hk
  have he := (isometry_ofPiece port isometry_port s).injective hk
  by_cases hmem : k.val ∈ labels s
  · rw [show k = DiscreteCore.mk k.val from rfl, port,
      Padding.port_mem (labels s) (localPort s) k.val hmem] at he
    have hh : localPort s ⟨k.val, hmem⟩ = seedUpper n := by
      exact Sum.inl.inj (congrArg BoundedMetric.val he)
    exact seedUpper_ne_seedPort n _ hh.symm
  · rw [show k = DiscreteCore.mk k.val from rfl, port,
      Padding.port_notMem (labels s) (localPort s) k.val hmem] at he
    have hh := congrArg (fun x : Piece s ↦ x.val) he
    cases hh

/-- The closed set of all ports designated for collapse. -/
def collapseSet : Set Tree := ⋃ s, ofSeed s '' range seedUpper

/-- In one seed, the collapse set consists exactly of that seed's upper ports. -/
theorem ofSeed_mem_collapseSet (s : Node) (x : Seed) :
    ofSeed s x ∈ collapseSet ↔ x ∈ range seedUpper := by
  constructor
  · intro hx
    obtain ⟨t, y, ⟨n, rfl⟩, hxy⟩ := mem_iUnion.mp hx
    by_cases hst : t = s
    · subst t
      exact ⟨n, (isometry_ofSeed s).injective hxy⟩
    · exact False.elim (ofSeed_upper_notMem_core t n
        (ofPiece_eq_of_ne_mem_core port isometry_port hst hxy))
  · intro hx
    exact mem_iUnion.mpr ⟨s, x, hx, rfl⟩

/-- The collapse ports are closed within one normalized seed. -/
theorem isClosed_seedUpper : IsClosed (range seedUpper) := by
  have he : range seedUpper = ClopenTransversalSeed.normalizedHomeomorph ⁻¹'
      range ClopenTransversalSeed.upperPort := by
    ext x
    constructor
    · rintro ⟨n, rfl⟩
      exact ⟨n, by simp [seedUpper]⟩
    · rintro ⟨n, hn⟩
      exact ⟨n, by simpa [seedUpper] using
        (congrArg ClopenTransversalSeed.normalizedHomeomorph.symm hn)⟩
  rw [he]
  exact ClopenTransversalSeed.isClosed_upperPorts.preimage
    ClopenTransversalSeed.normalizedHomeomorph.continuous

/-- The entire set of collapse ports is closed. -/
theorem isClosed_collapseSet : IsClosed collapseSet :=
  (locallyFinite_ofSeed.subset (fun _ ↦ image_subset_range _ _)).isClosed_iUnion
    (fun s ↦ (isometry_ofSeed s).isClosedEmbedding.isClosedMap _ isClosed_seedUpper)

/-- The collapse set is nonempty. -/
theorem collapseSet_nonempty : collapseSet.Nonempty :=
  ⟨ofSeed [] (seedUpper 0), (ofSeed_mem_collapseSet _ _).mpr (mem_range_self 0)⟩

/-- No gluing node is collapsed. -/
theorem node_notMem_collapseSet (s : Node) : node s ∉ collapseSet := by
  rw [node_eq_ofSeed_root, ofSeed_mem_collapseSet]
  rintro ⟨n, hn⟩
  exact seedUpper_ne_seedPort n none hn

/-- Every nonempty clopen subset meets the collapse set. -/
theorem clopen_meets_collapseSet {U : Set Tree} (hU : IsClopen U) (hne : U.Nonempty) :
    (U ∩ collapseSet).Nonempty := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨s, a, rfl⟩ := exists_ofSeed x
  let e := ClopenTransversalSeed.normalizedHomeomorph
  have hC := hU.preimage ((isometry_ofSeed s).continuous.comp e.symm.continuous)
  have hn : ((ofSeed s ∘ e.symm) ⁻¹' U).Nonempty := ⟨e a, by simpa using hx⟩
  obtain ⟨n, hn⟩ := ClopenTransversalSeed.clopen_meets_upperPorts hC hn
  exact ⟨ofSeed s (seedUpper n), hn, (ofSeed_mem_collapseSet _ _).mpr (mem_range_self n)⟩

/-- The tree with all collapse ports deleted. -/
abbrev PuncturedTree := ↥(collapseSetᶜ)

instance : PolishSpace PuncturedTree := isClosed_collapseSet.isOpen_compl.polishSpace

/-- A punctured seed embeds in the punctured tree. -/
def puncturedOfSeed (s : Node) (x : ClopenTransversalSeed.Punctured) : PuncturedTree :=
  ⟨ofSeed s (ClopenTransversalSeed.normalizedHomeomorph.symm x.val), by
    change ofSeed s (ClopenTransversalSeed.normalizedHomeomorph.symm x.val) ∉ collapseSet
    rw [ofSeed_mem_collapseSet]
    rintro ⟨n, hn⟩
    exact x.property ⟨n, by simpa [seedUpper] using
      (congrArg ClopenTransversalSeed.normalizedHomeomorph hn)⟩⟩

/-- The punctured seed inclusions are continuous. -/
theorem continuous_puncturedOfSeed (s : Node) : Continuous (puncturedOfSeed s) :=
  (((isometry_ofSeed s).continuous.comp
    ClopenTransversalSeed.normalizedHomeomorph.symm.continuous).comp
      continuous_subtypeVal).subtype_mk _

/-- Every punctured-tree point lies in a punctured seed. -/
theorem exists_puncturedOfSeed (x : PuncturedTree) :
    ∃ s y, puncturedOfSeed s y = x := by
  obtain ⟨s, a, ha⟩ := exists_ofSeed x.val
  have hn : ClopenTransversalSeed.normalizedHomeomorph a ∉
      range ClopenTransversalSeed.upperPort := by
    rintro ⟨n, hn⟩
    apply x.property
    rw [← ha, ofSeed_mem_collapseSet]
    exact ⟨n, by simpa [seedUpper] using
      (congrArg ClopenTransversalSeed.normalizedHomeomorph.symm hn)⟩
  refine ⟨s, ⟨ClopenTransversalSeed.normalizedHomeomorph a, hn⟩, Subtype.ext ?_⟩
  simpa [puncturedOfSeed] using ha

/-- Each punctured seed retains its original topology in the punctured tree. -/
theorem isEmbedding_puncturedOfSeed (s : Node) : IsEmbedding (puncturedOfSeed s) := by
  apply IsEmbedding.of_comp (f := puncturedOfSeed s) (g := Subtype.val)
  · exact continuous_puncturedOfSeed s
  · exact continuous_subtypeVal
  · exact ((isometry_ofSeed s).isEmbedding.comp
      ClopenTransversalSeed.normalizedHomeomorph.symm.isEmbedding).comp IsEmbedding.subtypeVal

/-- The punctured seed image is the trace of the corresponding closed seed image. -/
theorem range_puncturedOfSeed (s : Node) : range (puncturedOfSeed s) =
    (Subtype.val : PuncturedTree → Tree) ⁻¹' range (ofSeed s) := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact mem_range_self _
  · rintro ⟨a, ha⟩
    have hn : ClopenTransversalSeed.normalizedHomeomorph a ∉
        range ClopenTransversalSeed.upperPort := by
      rintro ⟨n, hn⟩
      apply x.property
      rw [← ha, ofSeed_mem_collapseSet]
      exact ⟨n, by simpa [seedUpper] using
        (congrArg ClopenTransversalSeed.normalizedHomeomorph.symm hn)⟩
    refine ⟨⟨ClopenTransversalSeed.normalizedHomeomorph a, hn⟩, Subtype.ext ?_⟩
    simpa [puncturedOfSeed] using ha

/-- Punctured seed copies are closed in the punctured tree. -/
theorem isClosed_range_puncturedOfSeed (s : Node) : IsClosed (range (puncturedOfSeed s)) := by
  rw [range_puncturedOfSeed]
  exact (isClosed_range_ofSeed s).preimage continuous_subtypeVal

/-- Punctured seed copies cover the punctured tree. -/
theorem iUnion_range_puncturedOfSeed : ⋃ s, range (puncturedOfSeed s) =
    (univ : Set PuncturedTree) := by
  ext x
  simp only [mem_iUnion, mem_range, mem_univ, iff_true]
  exact exists_puncturedOfSeed x

/-- The punctured seed cover is locally finite. -/
theorem locallyFinite_puncturedOfSeed : LocallyFinite (fun s ↦ range (puncturedOfSeed s)) := by
  simp only [range_puncturedOfSeed]
  exact locallyFinite_ofSeed.preimage_continuous continuous_subtypeVal

end TopologyByExample.ClopenDispersionTree

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ClopenDispersionTreeCuts
section _Consolidated_007

/-!
# The punctured dispersion tree has no countable clopen algebra pi-base

Nonempty clopens reach arbitrarily deep copies. A Cantor clopen patch away
from the root extends by retraction, producing clopens supported beyond any
fixed depth. A locally finite diagonal defeats every countable proposed
refinement family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.ClopenDispersionTree

open Conj5ThinSeed Conj5CantorCenters

/-- The Cantor coordinate seen from one piece. -/
def coreProjection (s : Node) (x : Tree) : Horizontal :=
  ClopenTransversalSeed.projection (ClopenTransversalSeed.normalizedHomeomorph (retract s x))

/-- Each piece-coordinate map is continuous. -/
theorem continuous_coreProjection (s : Node) : Continuous (coreProjection s) :=
  ClopenTransversalSeed.continuous_projection.comp
    (ClopenTransversalSeed.normalizedHomeomorph.continuous.comp (lipschitz_retract s).continuous)

/-- The target piece has its original Cantor coordinate. -/
theorem coreProjection_ofSeed_self (s : Node) (x : Seed) : coreProjection s (ofSeed s x) =
    ClopenTransversalSeed.projection (ClopenTransversalSeed.normalizedHomeomorph x) := by
  simp only [coreProjection, retract_ofSeed_self]

/-- A shallower piece has the root coordinate under a deeper retraction. -/
theorem coreProjection_ofSeed_shallow (s t : Node) (x : Seed) (h : t.length < s.length) :
    coreProjection s (ofSeed t x) =
      ClopenTransversalSeed.projection ClopenTransversalSeed.root := by
  have hne : t ≠ s := fun he ↦ (Nat.lt_irrefl _) (he ▸ h)
  simp [coreProjection, retract_ofSeed, pieceRetraction, hne, coreRetraction,
    route_eq_none_of_length_le s t h.le, seedPort, seedRoot]

/-- A node surviving the port deletion. -/
def puncturedNode (s : Node) : PuncturedTree := ⟨node s, node_notMem_collapseSet s⟩

/-- A child node is represented by the corresponding surviving child port. -/
theorem puncturedNode_cons (s : Node) (n : ℕ) : puncturedNode (n :: s) =
    puncturedOfSeed s (ClopenTransversalSeed.puncturedThinInclusion
      (ClopenTransversalSeed.data.boundaryPort n)) := by
  apply Subtype.ext
  exact node_cons s n

/-- A surviving root in its own seed. -/
def puncturedSeedRoot : ClopenTransversalSeed.Punctured :=
  ClopenTransversalSeed.puncturedSectionMap (ClopenTransversalSeed.data.coordinate (1, 0))

/-- The root of a punctured copy is its node. -/
theorem puncturedNode_eq_root (s : Node) :
    puncturedNode s = puncturedOfSeed s puncturedSeedRoot := by
  apply Subtype.ext
  exact node_eq_ofSeed_root s

/-- A nonempty clopen restriction meets a child node in the punctured tree. -/
theorem punctured_clopen_meets_child {U : Set PuncturedTree} (hU : IsClopen U) {s : Node}
    (hne : ((puncturedOfSeed s) ⁻¹' U).Nonempty) : ∃ n, puncturedNode (n :: s) ∈ U := by
  obtain ⟨n, hn⟩ := ClopenTransversalSeed.punctured_clopen_meets_childPorts
    (hU.preimage (continuous_puncturedOfSeed s)) hne
  exact ⟨n, by rw [puncturedNode_cons]; exact hn⟩

/-- Nonempty punctured-tree clopens meet pieces at arbitrary depth. -/
theorem punctured_clopen_meets_deep_piece {U : Set PuncturedTree} (hU : IsClopen U)
    (hne : U.Nonempty) (n : ℕ) :
    ∃ s, n ≤ s.length ∧ ((puncturedOfSeed s) ⁻¹' U).Nonempty := by
  induction n with
  | zero =>
    obtain ⟨x, hx⟩ := hne
    obtain ⟨s, a, rfl⟩ := exists_puncturedOfSeed x
    exact ⟨s, Nat.zero_le _, a, hx⟩
  | succ n ih =>
    obtain ⟨s, hs, hne⟩ := ih
    obtain ⟨k, hk⟩ := punctured_clopen_meets_child hU hne
    refine ⟨k :: s, by simpa using Nat.succ_le_succ hs, puncturedSeedRoot, ?_⟩
    change puncturedOfSeed (k :: s) puncturedSeedRoot ∈ U
    rwa [← puncturedNode_eq_root]

/-- A clopen patch inside a given punctured-tree clopen can avoid any fixed depth. -/
theorem exists_deep_punctured_clopen {U : Set PuncturedTree} (hU : IsClopen U)
    (hne : U.Nonempty) (n : ℕ) :
    ∃ W : Set PuncturedTree, IsClopen W ∧ W.Nonempty ∧ W ⊆ U ∧
      ∀ t, t.length ≤ n → Disjoint W (range (puncturedOfSeed t)) := by
  obtain ⟨s, hs, hUs⟩ := punctured_clopen_meets_deep_piece hU hne (n + 1)
  obtain ⟨k, hk⟩ := punctured_clopen_meets_child hU hUs
  have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have : TotallyDisconnectedSpace Horizontal :=
    totallyDisconnectedSpace_subtype_iff.mpr BernsteinMeagreReservoir.totallyDisconnected_cantorSet
  obtain ⟨V, hV, hc, hr⟩ := exists_isClopen_of_totally_separated
    (ClopenTransversalSeed.projection_root_ne_childPort k).symm
  let g : PuncturedTree → Horizontal := fun x ↦ coreProjection s x.val
  refine ⟨U ∩ g ⁻¹' V,
    hU.inter (hV.preimage ((continuous_coreProjection s).comp continuous_subtypeVal)),
      ⟨puncturedNode (k :: s), hk, ?_⟩, inter_subset_left, ?_⟩
  · change coreProjection s (node (k :: s)) ∈ V
    rw [node_cons, coreProjection_ofSeed_self]
    simpa only [seedChild, Homeomorph.apply_symm_apply] using hc
  · intro t ht
    apply disjoint_left.mpr
    rintro x ⟨_, hx⟩ ⟨y, rfl⟩
    apply hr
    change coreProjection s (ofSeed t
      (ClopenTransversalSeed.normalizedHomeomorph.symm y.val)) ∈ V at hx
    rwa [coreProjection_ofSeed_shallow s t _ (by omega)] at hx

/-- A clopen patch in the full tree can also avoid any prescribed depth. -/
theorem exists_deep_clopen {U : Set Tree} (hU : IsClopen U) (hne : U.Nonempty) (n : ℕ) :
    ∃ W : Set Tree, IsClopen W ∧ W.Nonempty ∧ W ⊆ U ∧
      ∀ t, t.length ≤ n → Disjoint W (range (ofSeed t)) := by
  obtain ⟨s, hs, hUs⟩ := clopen_meets_deep_piece hU hne (n + 1)
  obtain ⟨k, hk⟩ := clopen_meets_child hU hUs
  have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have : TotallyDisconnectedSpace Horizontal :=
    totallyDisconnectedSpace_subtype_iff.mpr BernsteinMeagreReservoir.totallyDisconnected_cantorSet
  obtain ⟨V, hV, hc, hr⟩ := exists_isClopen_of_totally_separated
    (ClopenTransversalSeed.projection_root_ne_childPort k).symm
  refine ⟨U ∩ coreProjection s ⁻¹' V,
    hU.inter (hV.preimage (continuous_coreProjection s)),
      ⟨node (k :: s), hk, ?_⟩, inter_subset_left, ?_⟩
  · change coreProjection s (node (k :: s)) ∈ V
    rw [node_cons, coreProjection_ofSeed_self]
    simpa only [seedChild, Homeomorph.apply_symm_apply] using hc
  · intro t ht
    apply disjoint_left.mpr
    rintro x ⟨_, hx⟩ ⟨y, rfl⟩
    apply hr
    change coreProjection s (ofSeed t y) ∈ V at hx
    rwa [coreProjection_ofSeed_shallow s t _ (by omega)] at hx

/-- A locally finite depth cover supports the diagonal against countable clopen refinements. -/
theorem no_countable_clopen_pi_base_of_depth {X : Type*} [TopologicalSpace X]
    (P : Node → Set X) (hP : LocallyFinite P) (hcover : ⋃ s, P s = univ)
    (a : X) (ha : a ∈ P [])
    (hpatch : ∀ U : Set X, IsClopen U → U.Nonempty → ∀ n : ℕ,
      ∃ W : Set X, IsClopen W ∧ W.Nonempty ∧ W ⊆ U ∧
        ∀ t, t.length ≤ n → Disjoint W (P t))
    (H : ℕ → Set X) (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set X, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U := by
  choose W hW hnW hsub hdepth using fun n ↦ hpatch (H n) (hH n) (hne n) n
  have hloc : LocallyFinite W := by
    intro x
    obtain ⟨V, hV, hfin⟩ := hP x
    obtain ⟨N, hN⟩ := (hfin.image List.length).bddAbove
    refine ⟨V, hV, (finite_Iic N).subset ?_⟩
    rintro n ⟨y, hy, hyV⟩
    obtain ⟨t, ht⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ y)
    have htN : t.length ≤ N := hN ⟨t, ⟨y, ht, hyV⟩, rfl⟩
    have hnt : n < t.length := by
      by_contra h
      exact (hdepth n t (by omega)).notMem_of_mem_left hy ht
    exact Nat.le_trans hnt.le htN
  have haW : a ∉ ⋃ n, W n := by
    intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact (hdepth n [] (Nat.zero_le n)).notMem_of_mem_left hn ha
  refine ⟨(⋃ n, W n)ᶜ,
    (show IsClopen (⋃ n, W n) from
      ⟨hloc.isClosed_iUnion (fun n ↦ (hW n).1), isOpen_iUnion (fun n ↦ (hW n).2)⟩).compl,
    ⟨a, haW⟩, ?_⟩
  intro n hHU
  obtain ⟨x, hx⟩ := hnW n
  exact hHU (hsub n hx) (mem_iUnion.mpr ⟨n, hx⟩)

/-- The actual punctured tree has no countable clopen algebra pi-base. -/
theorem punctured_no_countable_clopen_pi_base (H : ℕ → Set PuncturedTree)
    (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set PuncturedTree, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U :=
  no_countable_clopen_pi_base_of_depth (fun s ↦ range (puncturedOfSeed s))
    locallyFinite_puncturedOfSeed iUnion_range_puncturedOfSeed (puncturedNode [])
    ⟨puncturedSeedRoot, (puncturedNode_eq_root []).symm⟩
    (fun _ ↦ exists_deep_punctured_clopen) H hH hne

/-- The actual full tree has no countable clopen algebra pi-base. -/
theorem no_countable_clopen_pi_base (H : ℕ → Set Tree)
    (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set Tree, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U :=
  no_countable_clopen_pi_base_of_depth (fun s ↦ range (ofSeed s))
    locallyFinite_ofSeed iUnion_range_ofSeed (node [])
    ⟨seedRoot, (node_eq_ofSeed_root []).symm⟩
    (fun _ ↦ exists_deep_clopen) H hH hne

end TopologyByExample.ClopenDispersionTree

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.ClopenFunctionSpaceSeed
section _Consolidated_008

/-!
# Binary function spaces of the Cantor-transversal seed

The actual seed and the seed with its upper ports removed have countable discrete
Polish binary function spaces, through their surviving compact Cantor section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ClopenTransversalSeed

open Conj5ThinSeed ClopenFunctionSpace

/-- Binary maps on the seed are exactly binary maps on its Cantor reflection. -/
def binaryMapHomeomorph : C(Space, Bool) ≃ₜ C(Horizontal, Bool) :=
  binaryFunctionHomeomorph ⟨projection, continuous_projection⟩
    ⟨sectionMap, continuous_sectionMap⟩ projection_sectionMap
    (fun f ↦ binary_factor f f.continuous)

/-- Binary maps on the seed with upper ports removed have the same reflection. -/
def puncturedBinaryMapHomeomorph : C(Punctured, Bool) ≃ₜ C(Horizontal, Bool) :=
  binaryFunctionHomeomorph
    ⟨fun x ↦ projection x.val, continuous_projection.comp continuous_subtypeVal⟩
    ⟨puncturedSectionMap, continuous_puncturedSectionMap⟩ (fun _ ↦ rfl)
    (fun f ↦ punctured_binary_factor f f.continuous)

instance : DiscreteTopology C(Space, Bool) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let := discreteTopology_binary (K := Horizontal)
  exact binaryMapHomeomorph.isEmbedding.discreteTopology

instance : Countable C(Space, Bool) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let := countable_binary (K := Horizontal)
  exact binaryMapHomeomorph.injective.countable

instance : PolishSpace C(Space, Bool) := by infer_instance

instance : DiscreteTopology C(Punctured, Bool) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let := discreteTopology_binary (K := Horizontal)
  exact puncturedBinaryMapHomeomorph.isEmbedding.discreteTopology

instance : Countable C(Punctured, Bool) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let := countable_binary (K := Horizontal)
  exact puncturedBinaryMapHomeomorph.injective.countable

instance : PolishSpace C(Punctured, Bool) := by infer_instance

end TopologyByExample.ClopenTransversalSeed

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.ClopenFunctionSpaceTree
section _Consolidated_009

/-!
# Polish binary function spaces on the clopen-transversal tree

The tree's closed seed pieces form a countable locally finite cover. Their
binary function spaces are countable discrete, and the compact-open space of
global binary functions is the closed space of compatible tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped BooleanRingOfBooleanAlgebra

namespace TopologyByExample.ClopenDispersionTree

open ClopenFunctionSpace

/-- Normalizing the seed metric preserves its Polish binary function space. -/
theorem polishSpace_binary_seed : PolishSpace C(Seed, Bool) := by
  let e := ClopenTransversalSeed.normalizedHomeomorph.arrowCongr (Homeomorph.refl Bool)
  exact e.isClosedEmbedding.polishSpace

/-- Each closed seed piece has a Polish binary function space. -/
theorem polishSpace_binary_piece (s : Node) : PolishSpace C(range (ofSeed s), Bool) := by
  let : PolishSpace C(Seed, Bool) := polishSpace_binary_seed
  let e : range (ofSeed s) ≃ₜ Seed := (isometry_ofSeed s).isEmbedding.toHomeomorph.symm
  exact (e.arrowCongr (Homeomorph.refl Bool)).isClosedEmbedding.polishSpace

instance : PolishSpace C(Tree, Bool) := by
  let (s : Node) := polishSpace_binary_piece s
  exact polishSpace_of_closed_cover (fun s ↦ range (ofSeed s)) iUnion_range_ofSeed
    locallyFinite_ofSeed isClosed_range_ofSeed

/-- Binary functions on the tree form a Polish group under pointwise addition modulo two. -/
theorem polish_binary_function_group_tree :
    PolishSpace C(Tree, Bool) ∧ IsTopologicalAddGroup C(Tree, Bool) :=
  ⟨inferInstance, inferInstance⟩

/-- Every surviving punctured-seed piece has a Polish binary function space. -/
theorem polishSpace_binary_punctured_piece (s : Node) :
    PolishSpace C(range (puncturedOfSeed s), Bool) := by
  let e : range (puncturedOfSeed s) ≃ₜ ClopenTransversalSeed.Punctured :=
    (isEmbedding_puncturedOfSeed s).toHomeomorph.symm
  exact (e.arrowCongr (Homeomorph.refl Bool)).isClosedEmbedding.polishSpace

instance : PolishSpace C(PuncturedTree, Bool) := by
  let (s : Node) := polishSpace_binary_punctured_piece s
  exact polishSpace_of_closed_cover (fun s ↦ range (puncturedOfSeed s))
    iUnion_range_puncturedOfSeed locallyFinite_puncturedOfSeed isClosed_range_puncturedOfSeed

/-- Binary functions on the punctured tree form a Polish group under addition modulo two. -/
theorem polish_binary_function_group_puncturedTree :
    PolishSpace C(PuncturedTree, Bool) ∧ IsTopologicalAddGroup C(PuncturedTree, Bool) :=
  ⟨inferInstance, inferInstance⟩

end TopologyByExample.ClopenDispersionTree

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CorkscrewDispersionTree
section _Consolidated_010

/-!
# The Tychonoff corkscrew dispersion tree

Given a topological space `B`, we construct an `ω`-tree of copies of the two-ended Tychonoff
corkscrew `TopologyByExample.TychonoffCorkscrew.Space` rooted at `B` and converging at every upper
end `.pos` to a single global dispersion point `apex`.

Explicitly, the non-apex points form the inductive type `CorkscrewDispersionTree.Node B`:
* stage `0` consists of the base points `.base b` for `b : B`;
* for every already-constructed node `w : Node B`, we attach a fresh copy of the ordinary points
  `ℤ × DeletedTychonoffPlank` of the Tychonoff corkscrew, identifying its lower ideal end `.neg`
  with `w` and its upper ideal end `.pos` with the single global point `apex`.

The space `TopologyByExample.CorkscrewDispersionTree B` carries the final topology induced by the
base inclusion `base : B → CorkscrewDispersionTree B` and all corkscrew maps
`copy w : TychonoffCorkscrew.Space → CorkscrewDispersionTree B`.

## Main properties

* **Strong connectedness.** Every continuous real-valued function takes the same value on the two
  ideal ends of `TychonoffCorkscrew.Space`, hence satisfies `f (.node w) = f .apex` for every node
  `w`. Therefore `CorkscrewDispersionTree B` is unconditionally strongly connected (and connected).
* **T₁ and regularity.** If `B` is T₁ then `CorkscrewDispersionTree B` is T₁; if `B` is regular
  then `CorkscrewDispersionTree B` is regular, proved by inductive neighbourhood growth from open
  and closed seeds.
* **Dispersion point.** If `B` is T₁ and totally separated, then `{apex}ᶜ` is totally separated
  (hence totally disconnected), because clopen subsets of `B` and clopen sets in a single corkscrew
  missing both ideal ends extend to clopen descendant hulls in `{apex}ᶜ`. Thus `apex` is a
  dispersion point.
* **Countable metacompactness.** `B` embeds as a closed subspace and `CorkscrewDispersionTree B` is
  covered by `{apex}`, `range base`, and countably many closed bands each homeomorphic to a
  disjoint sum of copies of `DeletedTychonoffPlank`. Thus `CorkscrewDispersionTree B` is countably
  metacompact if and only if `B` is (when `B` is T₁).

In particular, taking `B = PUnit` and `B = RudinDowker.Space` refutes Conjecture 4 in ZFC and
realises both the countably metacompact and non-countably-metacompact regular, T₁, strongly
connected spaces with a dispersion point.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CorkscrewDispersionTree

open DoubleJones
open TychonoffCorkscrew (gluing)

/-- Non-apex points of the corkscrew dispersion tree over `B`: either a base point of `B` or an
ordinary point of the Tychonoff corkscrew attached at an existing node. -/
inductive Node (B : Type) : Type where
  /-- A stage-`0` base point. -/
  | base (b : B)
  /-- An ordinary point `(k, y)` of the corkscrew copy attached to `parent`. -/
  | child (parent : Node B) (k : ℤ) (y : DeletedTychonoffPlank)

/-- Tree depth of a node: `0` on `B` and `depth w + 1` on ordinary points of the copy at `w`. -/
def Node.depth {B : Type} : Node B → ℕ
  | .base _ => 0
  | .child w _ _ => w.depth + 1

/-- The stage-`0` base ancestor of a node. -/
def Node.root {B : Type} : Node B → B
  | .base b => b
  | .child w _ _ => w.root

end CorkscrewDispersionTree

/-- The Tychonoff corkscrew dispersion tree over `B`: one global dispersion apex together with all
nodes of the `ω`-tree of attached Tychonoff corkscrews. -/
inductive CorkscrewDispersionTree (B : Type) : Type where
  /-- The global dispersion point shared by the upper ends `.pos` of all corkscrews. -/
  | apex
  /-- A non-apex node in the corkscrew tree. -/
  | node (w : CorkscrewDispersionTree.Node B)

namespace CorkscrewDispersionTree

open DoubleJones
open TychonoffCorkscrew (gluing)

/-- Abbreviation for the two-ended Tychonoff corkscrew used as the bridge space. -/
abbrev Cork : Type := TychonoffCorkscrew.Space

section Basic

variable {B : Type}

/-- Inclusion of the base space `B` into `CorkscrewDispersionTree B`. -/
def base (b : B) : CorkscrewDispersionTree B := .node (.base b)

/-- The base inclusion is injective. -/
theorem base_injective : Function.Injective (base (B := B)) := by
  intro a b h
  cases h
  rfl

/-- Map from the Tychonoff corkscrew attached at `w : Node B` into `CorkscrewDispersionTree B`,
sending `.neg` to `.node w`, `.pos` to `.apex`, and `.point k y` to `.node (.child w k y)`. -/
def copy (w : Node B) : Cork → CorkscrewDispersionTree B
  | .neg => .node w
  | .pos => .apex
  | .point k y => .node (.child w k y)

instance : Nonempty (CorkscrewDispersionTree B) := ⟨.apex⟩

instance [Nonempty B] : Nontrivial (CorkscrewDispersionTree B) :=
  ⟨⟨.apex, base (Classical.arbitrary B), fun h ↦ by cases h⟩⟩

/-- `CorkscrewDispersionTree B` is not a subsingleton whenever `B` is nonempty. -/
theorem not_subsingleton [Nonempty B] : ¬Subsingleton (CorkscrewDispersionTree B) :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-! ### Topology -/

variable [TopologicalSpace B]

/-- The final topology induced by `base` and all corkscrew attachments `copy w`. -/
instance : TopologicalSpace (CorkscrewDispersionTree B) where
  IsOpen s := IsOpen (base ⁻¹' s) ∧ ∀ w : Node B, IsOpen (copy w ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h₁ h₂ := ⟨h₁.1.inter h₂.1, fun w ↦ (h₁.2 w).inter (h₂.2 w)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun w ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).2 w

/-- Open sets are determined by their preimages in `B` and in every corkscrew copy. -/
theorem isOpen_iff {s : Set (CorkscrewDispersionTree B)} :
    IsOpen s ↔ IsOpen (base ⁻¹' s) ∧ ∀ w : Node B, IsOpen (copy w ⁻¹' s) :=
  Iff.rfl

/-- Closed sets are determined by their preimages in `B` and in every corkscrew copy. -/
theorem isClosed_iff {s : Set (CorkscrewDispersionTree B)} :
    IsClosed s ↔ IsClosed (base ⁻¹' s) ∧ ∀ w : Node B, IsClosed (copy w ⁻¹' s) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- The base inclusion is continuous. -/
theorem continuous_base : Continuous (base (B := B)) :=
  continuous_def.mpr fun _ hs ↦ (isOpen_iff.mp hs).1

/-- Every corkscrew attachment map is continuous. -/
theorem continuous_copy (w : Node B) : Continuous (copy w) :=
  continuous_def.mpr fun _ hs ↦ (isOpen_iff.mp hs).2 w

/-- The base inclusion is a closed map. -/
theorem isClosedMap_base : IsClosedMap (base (B := B)) := by
  intro F hF
  refine isClosed_iff.mpr ⟨?_, fun w ↦ ?_⟩
  · simpa only [base_injective.preimage_image] using hF
  · apply Set.Finite.isClosed
    apply (show ({DoubleJones.Space.neg} : Set Cork).Finite by simp).subset
    rintro (_ | _ | ⟨k, y⟩) hx
    · exact mem_singleton _
    · rcases hx with ⟨b, -, hb⟩
      cases hb
    · rcases hx with ⟨b, -, hb⟩
      cases hb

/-- The base space `B` embeds as a closed subspace of `CorkscrewDispersionTree B`. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base (B := B)) :=
  IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_base base_injective
    isClosedMap_base

/-! ### T₁ separation -/

/-- If `B` is T₁, then `CorkscrewDispersionTree B` is T₁. -/
instance instT1Space [T1Space B] : T1Space (CorkscrewDispersionTree B) := by
  constructor
  intro x
  refine isClosed_iff.mpr ⟨?_, fun w ↦ ?_⟩
  · cases x with
    | apex =>
      have hpre : base ⁻¹' ({.apex} : Set (CorkscrewDispersionTree B)) = ∅ := by
        ext b
        simp [base]
      rw [hpre]
      exact isClosed_empty
    | node u =>
      cases u with
      | base b₀ =>
        have hpre : base ⁻¹' ({.node (.base b₀)} : Set (CorkscrewDispersionTree B)) = {b₀} := by
          ext b
          simp [base]
        rw [hpre]
        exact isClosed_singleton
      | child p₀ k₀ y₀ =>
        have hpre : base ⁻¹' ({.node (.child p₀ k₀ y₀)} : Set (CorkscrewDispersionTree B)) = ∅ := by
          ext b
          simp [base]
        rw [hpre]
        exact isClosed_empty
  · cases x with
    | apex =>
      have hpre : copy w ⁻¹' ({.apex} : Set (CorkscrewDispersionTree B)) = {.pos} := by
        ext t
        cases t <;> simp [copy]
      rw [hpre]
      exact isClosed_singleton
    | node u =>
      cases u with
      | base b₀ =>
        apply Set.Finite.isClosed
        apply (show ({DoubleJones.Space.neg} : Set Cork).Finite by simp).subset
        rintro (_ | _ | ⟨k, y⟩) h
        · exact mem_singleton _
        · cases h
        · cases h
      | child p₀ k₀ y₀ =>
        apply Set.Finite.isClosed
        apply (show ({DoubleJones.Space.neg, DoubleJones.Space.point k₀ y₀} : Set Cork).Finite by
          simp).subset
        rintro (_ | _ | ⟨k, y⟩) h
        · exact Or.inl rfl
        · cases h
        · change CorkscrewDispersionTree.node (.child w k y) = .node (.child p₀ k₀ y₀) at h
          cases h
          exact Or.inr rfl

/-! ### Inductive neighbourhood growth and regularity -/

/-- Inductive reachability predicate used to build matched open and closed neighbourhoods in
`CorkscrewDispersionTree B`. -/
inductive Reached (a : Prop) (S₀ : Set B) (S Tneg Tpos : Node B → Set Cork) :
    CorkscrewDispersionTree B → Prop
  | apexSeed (ha : a) :
      Reached a S₀ S Tneg Tpos .apex
  | baseSeed (b : B) (hb : b ∈ S₀) :
      Reached a S₀ S Tneg Tpos (base b)
  | corkSeed (w : Node B) (k : ℤ) (y : DeletedTychonoffPlank)
      (hs : DoubleJones.Space.point k y ∈ S w) :
      Reached a S₀ S Tneg Tpos (.node (.child w k y))
  | childNeg (w : Node B) (k : ℤ) (y : DeletedTychonoffPlank)
      (hw : Reached a S₀ S Tneg Tpos (.node w))
      (ht : DoubleJones.Space.point k y ∈ Tneg w) :
      Reached a S₀ S Tneg Tpos (.node (.child w k y))
  | childPos (w : Node B) (k : ℤ) (y : DeletedTychonoffPlank)
      (ha : a)
      (ht : DoubleJones.Space.point k y ∈ Tpos w) :
      Reached a S₀ S Tneg Tpos (.node (.child w k y))

/-- The set of points reached by `Reached a S₀ S Tneg Tpos`. -/
def grow (a : Prop) (S₀ : Set B) (S Tneg Tpos : Node B → Set Cork) :
    Set (CorkscrewDispersionTree B) :=
  {x | Reached a S₀ S Tneg Tpos x}

section Grow

variable {a a' : Prop} {S₀ S₀' : Set B} {S S' Tneg Tneg' Tpos Tpos' : Node B → Set Cork}

omit [TopologicalSpace B] in
/-- Induction principle for `grow`. -/
theorem grow_subset {U : Set (CorkscrewDispersionTree B)}
    (ha : a → .apex ∈ U)
    (hb : ∀ b ∈ S₀, base b ∈ U)
    (hs : ∀ w k y, DoubleJones.Space.point k y ∈ S w →
      (CorkscrewDispersionTree.node (.child w k y)) ∈ U)
    (hneg : ∀ w k y, .node w ∈ U → DoubleJones.Space.point k y ∈ Tneg w →
      (CorkscrewDispersionTree.node (.child w k y)) ∈ U)
    (hpos : ∀ w k y, a → DoubleJones.Space.point k y ∈ Tpos w →
      (CorkscrewDispersionTree.node (.child w k y)) ∈ U) :
    grow a S₀ S Tneg Tpos ⊆ U := by
  intro x hx
  change Reached a S₀ S Tneg Tpos x at hx
  induction hx with
  | apexSeed h => exact ha h
  | baseSeed b h => exact hb b h
  | corkSeed w k y h => exact hs w k y h
  | childNeg w k y _ h ih => exact hneg w k y ih h
  | childPos w k y h ht => exact hpos w k y h ht

omit [TopologicalSpace B] in
/-- Monotonicity of `grow` in all seed and end-neighbourhood parameters. -/
theorem grow_mono (ha : a → a') (hb : S₀ ⊆ S₀') (hs : ∀ w, S w ⊆ S' w)
    (hneg : ∀ w, Tneg w ⊆ Tneg' w) (hpos : ∀ w, Tpos w ⊆ Tpos' w) :
    grow a S₀ S Tneg Tpos ⊆ grow a' S₀' S' Tneg' Tpos' :=
  grow_subset (fun h ↦ .apexSeed (ha h)) (fun b h ↦ .baseSeed b (hb h))
    (fun w k y h ↦ .corkSeed w k y (hs w h))
    (fun w k y hw ht ↦ .childNeg w k y hw (hneg w ht))
    (fun w k y h ht ↦ .childPos w k y (ha h) (hpos w ht))

omit [TopologicalSpace B] in
/-- The trace of `grow` on `B` is always the base seed `S₀`. -/
theorem preimage_base_grow : base ⁻¹' grow a S₀ S Tneg Tpos = S₀ := by
  ext b
  constructor
  · intro h
    cases (show Reached a S₀ S Tneg Tpos (base b) from h) with
    | baseSeed _ hb => exact hb
  · exact Reached.baseSeed b

omit [TopologicalSpace B] in
/-- The preimage of `grow` in each corkscrew copy `w`. -/
theorem preimage_copy_grow
    (hS : ∀ w, DoubleJones.Space.neg ∉ S w ∧ DoubleJones.Space.pos ∉ S w)
    (hneg : ∀ w, DoubleJones.Space.neg ∈ Tneg w ∧ DoubleJones.Space.pos ∉ Tneg w)
    (hpos : ∀ w, DoubleJones.Space.pos ∈ Tpos w ∧ DoubleJones.Space.neg ∉ Tpos w)
    (w : Node B) :
    copy w ⁻¹' grow a S₀ S Tneg Tpos =
      S w ∪ (⋃ (_ : .node w ∈ grow a S₀ S Tneg Tpos), Tneg w) ∪ (⋃ (_ : a), Tpos w) := by
  ext t
  cases t with
  | neg =>
    constructor
    · intro h
      exact Or.inl (Or.inr (mem_iUnion.mpr ⟨h, (hneg w).1⟩))
    · rintro ((h | h) | h)
      · exact ((hS w).1 h).elim
      · obtain ⟨hw, -⟩ := mem_iUnion.mp h
        exact hw
      · obtain ⟨-, hbad⟩ := mem_iUnion.mp h
        exact ((hpos w).2 hbad).elim
  | pos =>
    constructor
    · intro h
      cases (show Reached a S₀ S Tneg Tpos .apex from h) with
      | apexSeed ha => exact Or.inr (mem_iUnion.mpr ⟨ha, (hpos w).1⟩)
    · rintro ((h | h) | h)
      · exact ((hS w).2 h).elim
      · obtain ⟨-, hbad⟩ := mem_iUnion.mp h
        exact ((hneg w).2 hbad).elim
      · obtain ⟨ha, -⟩ := mem_iUnion.mp h
        exact Reached.apexSeed ha
  | point k y =>
    constructor
    · intro h
      cases (show Reached a S₀ S Tneg Tpos (.node (.child w k y)) from h) with
      | corkSeed _ _ _ hs => exact Or.inl (Or.inl hs)
      | childNeg _ _ _ hw ht => exact Or.inl (Or.inr (mem_iUnion.mpr ⟨hw, ht⟩))
      | childPos _ _ _ ha ht => exact Or.inr (mem_iUnion.mpr ⟨ha, ht⟩)
    · rintro ((hs | h) | h)
      · exact Reached.corkSeed w k y hs
      · obtain ⟨hw, ht⟩ := mem_iUnion.mp h
        exact Reached.childNeg w k y hw ht
      · obtain ⟨ha, ht⟩ := mem_iUnion.mp h
        exact Reached.childPos w k y ha ht

/-- Open seeds and open end neighbourhoods produce an open set via `grow`. -/
theorem isOpen_grow
    (hS : ∀ w, DoubleJones.Space.neg ∉ S w ∧ DoubleJones.Space.pos ∉ S w)
    (hneg : ∀ w, DoubleJones.Space.neg ∈ Tneg w ∧ DoubleJones.Space.pos ∉ Tneg w)
    (hpos : ∀ w, DoubleJones.Space.pos ∈ Tpos w ∧ DoubleJones.Space.neg ∉ Tpos w)
    (h₀ : IsOpen S₀) (ho : ∀ w, IsOpen (S w))
    (hnego : ∀ w, IsOpen (Tneg w)) (hposo : ∀ w, IsOpen (Tpos w)) :
    IsOpen (grow a S₀ S Tneg Tpos) := by
  refine isOpen_iff.mpr ⟨?_, fun w ↦ ?_⟩
  · rw [preimage_base_grow]
    exact h₀
  · rw [preimage_copy_grow hS hneg hpos]
    exact ((ho w).union (isOpen_iUnion fun _ ↦ hnego w)).union (isOpen_iUnion fun _ ↦ hposo w)

/-- Closed seeds and closed end neighbourhoods produce a closed set via `grow`. -/
theorem isClosed_grow
    (hS : ∀ w, DoubleJones.Space.neg ∉ S w ∧ DoubleJones.Space.pos ∉ S w)
    (hneg : ∀ w, DoubleJones.Space.neg ∈ Tneg w ∧ DoubleJones.Space.pos ∉ Tneg w)
    (hpos : ∀ w, DoubleJones.Space.pos ∈ Tpos w ∧ DoubleJones.Space.neg ∉ Tpos w)
    (h₀ : IsClosed S₀) (hc : ∀ w, IsClosed (S w))
    (hnegc : ∀ w, IsClosed (Tneg w)) (hposc : ∀ w, IsClosed (Tpos w)) :
    IsClosed (grow a S₀ S Tneg Tpos) := by
  refine isClosed_iff.mpr ⟨?_, fun w ↦ ?_⟩
  · rw [preimage_base_grow]
    exact h₀
  · rw [preimage_copy_grow hS hneg hpos]
    exact ((hc w).union (isClosed_iUnion_of_finite fun _ ↦ hnegc w)).union
      (isClosed_iUnion_of_finite fun _ ↦ hposc w)

end Grow

/-- If `B` is regular, then `CorkscrewDispersionTree B` is regular. -/
instance instRegularSpace [RegularSpace B] : RegularSpace (CorkscrewDispersionTree B) := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨U, hUW, hU, hxU⟩ := mem_nhds_iff.mp hW
  let boundNeg (w : Node B) : Set Cork :=
    {DoubleJones.Space.pos}ᶜ ∩ (if .node w ∈ U then copy w ⁻¹' U else univ)
  let boundPos (w : Node B) : Set Cork :=
    {DoubleJones.Space.neg}ᶜ ∩ (if .apex ∈ U then copy w ⁻¹' U else univ)
  have hboundNeg (w : Node B) : boundNeg w ∈ 𝓝 (DoubleJones.Space.neg : Cork) := by
    refine inter_mem (isOpen_compl_singleton.mem_nhds (by intro h; cases h)) ?_
    by_cases hw : .node w ∈ U
    · simpa [hw] using ((isOpen_iff.mp hU).2 w).mem_nhds hw
    · simp [hw]
  have hboundPos (w : Node B) : boundPos w ∈ 𝓝 (DoubleJones.Space.pos : Cork) := by
    refine inter_mem (isOpen_compl_singleton.mem_nhds (by intro h; cases h)) ?_
    by_cases ha : .apex ∈ U
    · simpa [ha] using ((isOpen_iff.mp hU).2 w).mem_nhds ha
    · simp [ha]
  choose Tneg hTneg hTnegSub using fun w ↦ (hasBasis_opens_closure _).mem_iff.mp (hboundNeg w)
  choose Tpos hTpos hTposSub using fun w ↦ (hasBasis_opens_closure _).mem_iff.mp (hboundPos w)
  have hnegCl (w : Node B) :
      DoubleJones.Space.neg ∈ closure (Tneg w) ∧ DoubleJones.Space.pos ∉ closure (Tneg w) :=
    ⟨subset_closure (hTneg w).1, fun h ↦ (hTnegSub w h).1 rfl⟩
  have hnegOp (w : Node B) :
      DoubleJones.Space.neg ∈ Tneg w ∧ DoubleJones.Space.pos ∉ Tneg w :=
    ⟨(hTneg w).1, fun h ↦ (hnegCl w).2 (subset_closure h)⟩
  have hposCl (w : Node B) :
      DoubleJones.Space.pos ∈ closure (Tpos w) ∧ DoubleJones.Space.neg ∉ closure (Tpos w) :=
    ⟨subset_closure (hTpos w).1, fun h ↦ (hTposSub w h).1 rfl⟩
  have hposOp (w : Node B) :
      DoubleJones.Space.pos ∈ Tpos w ∧ DoubleJones.Space.neg ∉ Tpos w :=
    ⟨(hTpos w).1, fun h ↦ (hposCl w).2 (subset_closure h)⟩
  cases x with
  | apex =>
    have hcl : IsClosed (grow True ∅ (fun _ ↦ ∅) (fun w ↦ closure (Tneg w))
        (fun w ↦ closure (Tpos w))) :=
      isClosed_grow (fun _ ↦ ⟨id, id⟩) hnegCl hposCl isClosed_empty (fun _ ↦ isClosed_empty)
        (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure)
    have hop : IsOpen (grow True ∅ (fun _ ↦ ∅) Tneg Tpos) :=
      isOpen_grow (fun _ ↦ ⟨id, id⟩) hnegOp hposOp isOpen_empty (fun _ ↦ isOpen_empty)
        (fun w ↦ (hTneg w).2) (fun w ↦ (hTpos w).2)
    refine ⟨_, mem_of_superset (hop.mem_nhds (Reached.apexSeed trivial))
      (grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure)
        (fun _ ↦ subset_closure)), hcl, ?_⟩
    apply Subset.trans _ hUW
    apply grow_subset (fun _ ↦ hxU) (fun _ h ↦ False.elim h) (fun _ _ _ h ↦ False.elim h)
    · intro w k y hw hy
      simpa only [hw, ↓reduceIte, mem_preimage, copy] using (hTnegSub w hy).2
    · intro w k y _ hy
      simpa only [hxU, ↓reduceIte, mem_preimage, copy] using (hTposSub w hy).2
  | node u =>
    cases u with
    | base b₀ =>
      have hb₀ : b₀ ∈ base ⁻¹' U := hxU
      obtain ⟨V₀, ⟨hbV₀, hV₀o⟩, hV₀U⟩ :=
        (hasBasis_opens_closure b₀).mem_iff.mp (((isOpen_iff.mp hU).1).mem_nhds hb₀)
      have hcl : IsClosed (grow False (closure V₀) (fun _ ↦ ∅) (fun w ↦ closure (Tneg w))
          (fun w ↦ closure (Tpos w))) :=
        isClosed_grow (fun _ ↦ ⟨id, id⟩) hnegCl hposCl isClosed_closure (fun _ ↦ isClosed_empty)
          (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure)
      have hop : IsOpen (grow False V₀ (fun _ ↦ ∅) Tneg Tpos) :=
        isOpen_grow (fun _ ↦ ⟨id, id⟩) hnegOp hposOp hV₀o (fun _ ↦ isOpen_empty)
          (fun w ↦ (hTneg w).2) (fun w ↦ (hTpos w).2)
      refine ⟨_, mem_of_superset (hop.mem_nhds (Reached.baseSeed b₀ hbV₀))
        (grow_mono id subset_closure (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure)
          (fun _ ↦ subset_closure)), hcl, ?_⟩
      apply Subset.trans _ hUW
      apply grow_subset False.elim (fun b h ↦ hV₀U h) (fun _ _ _ h ↦ False.elim h)
      · intro w k y hw hy
        simpa only [hw, ↓reduceIte, mem_preimage, copy] using (hTnegSub w hy).2
      · intro _ _ _ h _
        exact h.elim
    | child w₀ k₀ y₀ =>
      let P : Set Cork := copy w₀ ⁻¹' U \ {DoubleJones.Space.neg, DoubleJones.Space.pos}
      have hP : IsOpen P := ((isOpen_iff.mp hU).2 w₀).sdiff
        (show ({DoubleJones.Space.neg, DoubleJones.Space.pos} : Set Cork).Finite by simp).isClosed
      have hxP : DoubleJones.Space.point k₀ y₀ ∈ P := ⟨hxU, by simp⟩
      obtain ⟨V, ⟨hxV, hVo⟩, hVP⟩ := (hasBasis_opens_closure _).mem_iff.mp (hP.mem_nhds hxP)
      let S (w : Node B) : Set Cork := if w = w₀ then V else ∅
      let C (w : Node B) : Set Cork := closure (S w)
      have hSo (w : Node B) : IsOpen (S w) := by dsimp [S]; split <;> simp [hVo]
      have hCsub (w : Node B) :
          C w ⊆ copy w ⁻¹' U \ {DoubleJones.Space.neg, DoubleJones.Space.pos} := by
        by_cases hw : w = w₀
        · subst hw
          simpa [C, S] using hVP
        · simp [C, S, hw]
      have hCends (w : Node B) :
          DoubleJones.Space.neg ∉ C w ∧ DoubleJones.Space.pos ∉ C w :=
        ⟨fun h ↦ (hCsub w h).2 (Or.inl rfl), fun h ↦ (hCsub w h).2 (Or.inr rfl)⟩
      have hSends (w : Node B) :
          DoubleJones.Space.neg ∉ S w ∧ DoubleJones.Space.pos ∉ S w :=
        ⟨fun h ↦ (hCends w).1 (subset_closure h), fun h ↦ (hCends w).2 (subset_closure h)⟩
      have hcl : IsClosed (grow False ∅ C (fun w ↦ closure (Tneg w)) (fun w ↦ closure (Tpos w))) :=
        isClosed_grow hCends hnegCl hposCl isClosed_empty (fun _ ↦ isClosed_closure)
          (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure)
      have hop : IsOpen (grow False ∅ S Tneg Tpos) :=
        isOpen_grow hSends hnegOp hposOp isOpen_empty hSo
          (fun w ↦ (hTneg w).2) (fun w ↦ (hTpos w).2)
      refine ⟨_, mem_of_superset (hop.mem_nhds (Reached.corkSeed w₀ k₀ y₀ (by simpa [S] using hxV)))
        (grow_mono id Subset.rfl (fun _ ↦ subset_closure) (fun _ ↦ subset_closure)
          (fun _ ↦ subset_closure)), hcl, ?_⟩
      apply Subset.trans _ hUW
      apply grow_subset False.elim (fun _ h ↦ False.elim h) (fun w k y h ↦ (hCsub w h).1)
      · intro w k y hw hy
        simpa only [hw, ↓reduceIte, mem_preimage, copy] using (hTnegSub w hy).2
      · intro _ _ _ h _
        exact h.elim

/-! ### Strong connectedness -/

/-- `CorkscrewDispersionTree B` is unconditionally strongly connected: every continuous real
function takes the same value at `.node w` and `.apex` via the attached Tychonoff corkscrew
`copy w`. -/
instance instStronglyConnectedSpace : StronglyConnectedSpace (CorkscrewDispersionTree B) where
  apply_eq_apply f x y := by
    have hEqApex : ∀ z : CorkscrewDispersionTree B, f z = f .apex := by
      intro z
      cases z with
      | apex => rfl
      | node w =>
        exact TychonoffCorkscrew.ideal_values_eq (f.continuous.comp (continuous_copy w))
    exact (hEqApex x).trans (hEqApex y).symm

/-- `CorkscrewDispersionTree B` is preconnected. -/
instance instPreconnectedSpace : PreconnectedSpace (CorkscrewDispersionTree B) :=
  StronglyConnectedSpace.preconnectedSpace

/-- `CorkscrewDispersionTree B` is connected. -/
instance instConnectedSpace : ConnectedSpace (CorkscrewDispersionTree B) :=
  ⟨inferInstance⟩

/-! ### Total separatedness of `{apex}ᶜ` and the dispersion point -/

/-- In the Tychonoff corkscrew, any ordinary point `.point k y` has a clopen neighbourhood avoiding
both ideal ends `.neg`, `.pos` and any specified other point `q`. -/
private theorem exists_isClopen_point_avoiding (k : ℤ) (y : DeletedTychonoffPlank)
    (q : Cork) (hne : DoubleJones.Space.point k y ≠ q) :
    ∃ W : Set Cork, IsClopen W ∧ DoubleJones.Space.point k y ∈ W ∧
      DoubleJones.Space.neg ∉ W ∧ DoubleJones.Space.pos ∉ W ∧ q ∉ W := by
  obtain ⟨r, hr⟩ := gluing.surjective_quotient (.point k y)
  cases r with
  | neg => contradiction
  | pos => contradiction
  | layer n z =>
    have hpt : gluing.chart n z = DoubleJones.Space.point k y := hr
    obtain ⟨K, hK, hxK⟩ := DeletedTychonoffCorkscrew.exists_compact_mem_nhds_chart n z
    let _ : ScatteredSpace Cork := TychonoffCorkscrew.scatteredSpace
    let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
    let F : Set Cork := {DoubleJones.Space.neg, DoubleJones.Space.pos, q}
    have hFcl : IsClosed F :=
      (show F.Finite by simp [F]).isClosed
    let O : Set Cork := interior K \ F
    have hO : IsOpen O := isOpen_interior.sdiff hFcl
    have hxO : DoubleJones.Space.point k y ∈ O := by
      refine ⟨mem_interior_iff_mem_nhds.mpr (hpt ▸ hxK), ?_⟩
      simp only [F, mem_insert_iff, mem_singleton_iff, not_or]
      refine ⟨?_, ?_, hne⟩ <;> intro h <;> cases h
    let xK : K := ⟨DoubleJones.Space.point k y, interior_subset hxO.1⟩
    obtain ⟨V, hV, hxV, hVO⟩ := exists_isClopen_mem_of_isOpen
      (hO.preimage (continuous_subtypeVal (p := (· ∈ K)))) (show xK ∈ _ from hxO)
    let A : Set Cork := ((↑) : K → Cork) '' V
    have hAc : IsClosed A := hK.isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ hV.1
    obtain ⟨U, hU, heU⟩ := isOpen_induced_iff.mp hV.2
    have heA : A = U ∩ O := by
      ext p
      constructor
      · rintro ⟨u, hu, rfl⟩
        exact ⟨show u ∈ Subtype.val ⁻¹' U from heU.symm ▸ hu, hVO hu⟩
      · rintro ⟨hpU, hpO⟩
        exact ⟨⟨p, interior_subset hpO.1⟩,
          heU ▸ (show (⟨p, interior_subset hpO.1⟩ : K) ∈ Subtype.val ⁻¹' U from hpU), rfl⟩
    refine ⟨A, ⟨hAc, heA ▸ hU.inter hO⟩, ⟨xK, hxV, rfl⟩, ?_, ?_, ?_⟩
    · rw [heA]
      exact fun h ↦ h.2.2 (Or.inl rfl)
    · rw [heA]
      exact fun h ↦ h.2.2 (Or.inr (Or.inl rfl))
    · rw [heA]
      exact fun h ↦ h.2.2 (Or.inr (Or.inr rfl))

/-- For a node `w₀`, the first step taken out of `w₀` along the tree path from the base to `u`, or
`none` if `u` is not a strict descendant of `w₀`. -/
def childStep (w₀ : Node B) : Node B → Option (ℤ × DeletedTychonoffPlank)
  | .base _ => none
  | .child w k y => by
    classical
    exact if w = w₀ then some (k, y) else childStep w₀ w

omit [TopologicalSpace B] in
/-- If `childStep w₀ u = some (k, y)`, then `w₀` has strictly smaller depth than `u`. -/
theorem depth_lt_of_childStep_eq_some {w₀ u : Node B} {k : ℤ} {y : DeletedTychonoffPlank}
    (h : childStep w₀ u = some (k, y)) : w₀.depth < u.depth := by
  induction u with
  | base b => cases h
  | child w k' y' ih =>
    classical
    unfold childStep at h
    split_ifs at h with hw
    · subst hw
      simp [Node.depth]
    · exact Nat.lt_succ_of_lt (ih h)

omit [TopologicalSpace B] in
/-- A node `w₀` is not a strict descendant of itself. -/
theorem childStep_self (w₀ : Node B) : childStep w₀ w₀ = none := by
  cases h : childStep w₀ w₀ with
  | none => rfl
  | some p => exact (lt_irrefl _ (depth_lt_of_childStep_eq_some h)).elim

omit [TopologicalSpace B] in
/-- If `childStep w₀ v = some (k₀, y₀)` and `v.depth ≤ (Node.child w₀ k₀ y₀).depth`, then
`v = Node.child w₀ k₀ y₀`. -/
theorem eq_child_of_childStep_eq_some_of_depth_le {w₀ v : Node B} {k₀ : ℤ}
    {y₀ : DeletedTychonoffPlank}
    (hstep : childStep w₀ v = some (k₀, y₀))
    (hdep : v.depth ≤ (Node.child w₀ k₀ y₀).depth) :
    v = .child w₀ k₀ y₀ := by
  cases v with
  | base b => cases hstep
  | child w k y =>
    classical
    unfold childStep at hstep
    split_ifs at hstep with hw
    · subst hw
      cases hstep
      rfl
    · have hlt : w₀.depth < w.depth := depth_lt_of_childStep_eq_some hstep
      simp only [Node.depth] at hdep
      omega

/-- The descendant hull in `{apex}ᶜ` of a base subset `W ⊆ B`. -/
def baseHull (W : Set B) : Set (CorkscrewDispersionTree B) :=
  {x | match x with
    | .apex => False
    | .node w => w.root ∈ W}

/-- The descendant hull in `{apex}ᶜ` of a corkscrew subset `W ⊆ Cork` at node `w₀`. -/
def nodeHull (w₀ : Node B) (W : Set Cork) : Set (CorkscrewDispersionTree B) :=
  {x | match x with
    | .apex => False
    | .node u => ∃ k y, childStep w₀ u = some (k, y) ∧ DoubleJones.Space.point k y ∈ W}

/-- A set `U ⊆ {apex}ᶜ` is clopen in `{apex}ᶜ` whenever both `U` and `{apex}ᶜ \ U` are open in
`CorkscrewDispersionTree B`. -/
private theorem isClopen_subtype_of_isOpen_sdiff
    {U : Set (CorkscrewDispersionTree B)}
    (hU : IsOpen U) (hUc : IsOpen (({.apex}ᶜ : Set _) \ U)) :
    IsClopen (((↑) : ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) →
      CorkscrewDispersionTree B) ⁻¹' U) := by
  refine ⟨?_, hU.preimage continuous_subtypeVal⟩
  rw [← isOpen_compl_iff]
  have heq : (Subtype.val ⁻¹' U)ᶜ =
      ((↑) : ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) →
        CorkscrewDispersionTree B) ⁻¹' (({.apex}ᶜ : Set _) \ U) := by
    ext ⟨x, hx⟩
    simp
  rw [heq]
  exact hUc.preimage continuous_subtypeVal

/-- If `W ⊆ B` is clopen in `B`, then `baseHull W` is clopen in `{apex}ᶜ`. -/
theorem isClopen_baseHull {W : Set B} (hW : IsClopen W) :
    IsClopen (((↑) : ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) →
      CorkscrewDispersionTree B) ⁻¹' baseHull W) := by
  have hopen_of : ∀ {A : Set B}, IsOpen A → IsOpen (baseHull A) := by
    intro A hA
    refine isOpen_iff.mpr ⟨by simpa [base, baseHull, Node.root] using hA, fun w ↦ ?_⟩
    by_cases hw : w.root ∈ A
    · have hpre : copy w ⁻¹' baseHull A = {DoubleJones.Space.pos}ᶜ := by
        ext t
        cases t <;> simp [copy, baseHull, Node.root, hw]
      rw [hpre]
      exact isOpen_compl_singleton
    · have hpre : copy w ⁻¹' baseHull A = ∅ := by
        ext t
        cases t <;> simp [copy, baseHull, Node.root, hw]
      rw [hpre]
      exact isOpen_empty
  have hdiff : (({.apex}ᶜ : Set (CorkscrewDispersionTree B)) \ baseHull W) = baseHull Wᶜ := by
    ext x
    cases x <;> simp [baseHull]
  exact isClopen_subtype_of_isOpen_sdiff (hopen_of hW.2) (hdiff ▸ hopen_of hW.1.isOpen_compl)

/-- If `W ⊆ Cork` is clopen and avoids `.neg` and `.pos`, then `nodeHull w₀ W` is clopen in
`{apex}ᶜ`. -/
theorem isClopen_nodeHull (w₀ : Node B) {W : Set Cork} (hW : IsClopen W)
    (hneg : DoubleJones.Space.neg ∉ W) (hpos : DoubleJones.Space.pos ∉ W) :
    IsClopen (((↑) : ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) →
      CorkscrewDispersionTree B) ⁻¹' nodeHull w₀ W) := by
  classical
  have hbase_pre : base ⁻¹' nodeHull w₀ W = ∅ := by
    ext b
    simp [base, nodeHull, childStep]
  have hcopy_pre (w : Node B) :
      copy w ⁻¹' nodeHull w₀ W =
        if w = w₀ then W
        else if .node w ∈ nodeHull w₀ W then {DoubleJones.Space.pos}ᶜ
        else ∅ := by
    by_cases hw : w = w₀
    · subst hw
      simp only [↓reduceIte]
      ext t
      cases t with
      | neg =>
        simp [copy, nodeHull, childStep_self, hneg]
      | pos =>
        simp [copy, nodeHull, hpos]
      | point k y =>
        simp only [mem_preimage, copy, nodeHull, mem_ofPred_eq, childStep, ↓reduceIte,
          Option.some.injEq, Prod.mk.injEq]
        exact ⟨fun ⟨_, _, ⟨rfl, rfl⟩, h⟩ ↦ h, fun h ↦ ⟨k, y, ⟨rfl, rfl⟩, h⟩⟩
    · simp only [hw, ↓reduceIte]
      by_cases hmem : .node w ∈ nodeHull w₀ W
      · simp only [hmem, ↓reduceIte]
        ext t
        cases t with
        | neg => simpa [copy] using hmem
        | pos => simp [copy, nodeHull]
        | point k y =>
          simpa [copy, nodeHull, childStep, hw] using hmem
      · simp only [hmem, ↓reduceIte]
        ext t
        cases t with
        | neg => simpa [copy] using hmem
        | pos => simp [copy, nodeHull]
        | point k y =>
          simpa [copy, nodeHull, childStep, hw] using hmem
  have hU : IsOpen (nodeHull w₀ W) := by
    refine isOpen_iff.mpr ⟨hbase_pre ▸ isOpen_empty, fun w ↦ ?_⟩
    rw [hcopy_pre w]
    split_ifs
    · exact hW.2
    · exact isOpen_compl_singleton
    · exact isOpen_empty
  have hUc : IsOpen (({.apex}ᶜ : Set (CorkscrewDispersionTree B)) \ nodeHull w₀ W) := by
    refine isOpen_iff.mpr ⟨?_, fun w ↦ ?_⟩
    · have hb : base ⁻¹' (({.apex}ᶜ : Set (CorkscrewDispersionTree B)) \ nodeHull w₀ W) = univ := by
        ext b
        simp [base, nodeHull, childStep]
      rw [hb]
      exact isOpen_univ
    · have hcp : copy w ⁻¹' (({.apex}ᶜ : Set (CorkscrewDispersionTree B)) \ nodeHull w₀ W) =
          {DoubleJones.Space.pos}ᶜ \ (copy w ⁻¹' nodeHull w₀ W) := by
        ext t
        cases t <;> simp [copy]
      rw [hcp, hcopy_pre w]
      split_ifs
      · exact isOpen_compl_singleton.sdiff hW.1
      · simp
      · simp
  exact isClopen_subtype_of_isOpen_sdiff hU hUc

/-- When `B` is totally separated, `{apex}ᶜ` is totally separated. -/
theorem totallySeparatedSpace_compl_apex [TotallySeparatedSpace B] :
    TotallySeparatedSpace ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  have hge : ∀ u v : Node B, v.depth ≤ u.depth → u ≠ v →
      ∃ V : Set ({.apex}ᶜ : Set (CorkscrewDispersionTree B)),
        IsClopen V ∧
        (⟨.node u, by simp⟩ : ({.apex}ᶜ : Set _)) ∈ V ∧
        (⟨.node v, by simp⟩ : ({.apex}ᶜ : Set _)) ∉ V := by
    intro u v hdep huv
    cases u with
    | base b₁ =>
      cases v with
      | base b₂ =>
        have hb : b₁ ≠ b₂ := fun h ↦ huv (congrArg Node.base h)
        obtain ⟨W, hW, hb₁, hb₂⟩ := totallySeparatedSpace_iff_exists_isClopen.mp
          ‹TotallySeparatedSpace B› hb
        exact ⟨Subtype.val ⁻¹' baseHull W, isClopen_baseHull hW, hb₁, hb₂⟩
      | child w k y =>
        simp [Node.depth] at hdep
    | child w₀ k₀ y₀ =>
      cases hst : childStep w₀ v with
      | none =>
        obtain ⟨W, hW, hpt, hneg, hpos, _⟩ :=
          exists_isClopen_point_avoiding k₀ y₀ DoubleJones.Space.neg (by intro h; cases h)
        refine ⟨Subtype.val ⁻¹' nodeHull w₀ W, isClopen_nodeHull w₀ hW hneg hpos, ?_, ?_⟩
        · classical
          exact ⟨k₀, y₀, by simp [childStep], hpt⟩
        · rintro ⟨k, y, h, -⟩
          rw [hst] at h
          cases h
      | some p =>
        rcases p with ⟨k₁, y₁⟩
        have hne_pt : (DoubleJones.Space.point k₀ y₀ : Cork) ≠ .point k₁ y₁ := by
          intro heq
          cases heq
          exact huv (eq_child_of_childStep_eq_some_of_depth_le hst hdep).symm
        obtain ⟨W, hW, hpt, hneg, hpos, hnot⟩ :=
          exists_isClopen_point_avoiding k₀ y₀ (.point k₁ y₁) hne_pt
        refine ⟨Subtype.val ⁻¹' nodeHull w₀ W, isClopen_nodeHull w₀ hW hneg hpos, ?_, ?_⟩
        · classical
          exact ⟨k₀, y₀, by simp [childStep], hpt⟩
        · rintro ⟨k, y, h, hmem⟩
          rw [hst] at h
          cases h
          exact hnot hmem
  rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
  cases x with
  | apex => exact (hx rfl).elim
  | node u =>
    cases y with
    | apex => exact (hy rfl).elim
    | node v =>
      have huv : u ≠ v := fun h ↦ hxy (Subtype.ext (congrArg CorkscrewDispersionTree.node h))
      rcases le_total v.depth u.depth with hle | hle
      · exact hge u v hle huv
      · obtain ⟨V, hV, hv, hu⟩ := hge v u hle huv.symm
        exact ⟨Vᶜ, hV.compl, hu, not_not.mpr hv⟩

/-- Removing `.apex` leaves a totally disconnected subspace whenever `B` is totally separated. -/
theorem isTotallyDisconnected_compl_apex [TotallySeparatedSpace B] :
    IsTotallyDisconnected ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) := by
  rw [← totallyDisconnectedSpace_subtype_iff]
  let _ := totallySeparatedSpace_compl_apex (B := B)
  infer_instance

/-- When `B` is totally separated, `CorkscrewDispersionTree B` has `.apex` as a dispersion
point. -/
instance instHasDispersionPoint [TotallySeparatedSpace B] :
    HasDispersionPoint (CorkscrewDispersionTree B) where
  isPreconnected_univ := isPreconnected_univ
  exists_point := ⟨.apex, isTotallyDisconnected_compl_apex⟩

/-! ### Closed bands and countable metacompactness -/

/-- The `n`-th band across all corkscrew copies: a disjoint sum of copies of
`DeletedTychonoffPlank` indexed by `Node B`. -/
def bandMap (n : ℤ) (x : Σ _ : Node B, DeletedTychonoffPlank) : CorkscrewDispersionTree B :=
  copy x.1 (gluing.chart n x.2)

/-- Each band embeds as a closed subspace of `CorkscrewDispersionTree B`. -/
theorem closedEmbedding_bandMap (n : ℤ) : IsClosedEmbedding (bandMap (B := B) n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_sigma fun w ↦ (continuous_copy w).comp (gluing.continuous_chart n))
  · rintro ⟨w₁, y₁⟩ ⟨w₂, y₂⟩ h
    change CorkscrewDispersionTree.node (.child w₁ (gluing.slot n y₁) y₁) =
      .node (.child w₂ (gluing.slot n y₂) y₂) at h
    obtain ⟨hw, -, hy⟩ := Node.child.inj (CorkscrewDispersionTree.node.inj h)
    exact Sigma.ext hw (heq_of_eq hy)
  · intro F hF
    refine isClosed_iff.mpr ⟨?_, fun w ↦ ?_⟩
    · have hpre : base ⁻¹' (bandMap n '' F) = ∅ := by
        ext b
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        rintro ⟨w, y⟩ - h
        change CorkscrewDispersionTree.node (.child w (gluing.slot n y) y) = .node (.base b) at h
        cases h
      rw [hpre]
      exact isClosed_empty
    · let K : Set Cork :=
        gluing.chart n '' ((@Sigma.mk (Node B) (fun _ ↦ DeletedTychonoffPlank) w) ⁻¹' F)
      let G : Set Cork := copy w ⁻¹' (bandMap n '' F)
      have hKcl : IsClosed K := (gluing.closedEmbedding_chart n).isClosedMap _
        (hF.preimage continuous_sigmaMk)
      have hKG : K ⊆ G := by
        rintro _ ⟨y, hy, rfl⟩
        exact ⟨⟨w, y⟩, hy, rfl⟩
      have hdiff : (G \ K).Finite := by
        apply (show ({DoubleJones.Space.neg} : Set Cork).Finite by simp).subset
        rintro (_ | _ | ⟨k, y⟩) hx
        · exact mem_singleton _
        · obtain ⟨⟨w', z⟩, -, he⟩ := hx.1
          change CorkscrewDispersionTree.node (.child w' (gluing.slot n z) z) = .apex at he
          cases he
        · obtain ⟨⟨w', z⟩, hz, he⟩ := hx.1
          change CorkscrewDispersionTree.node (.child w' (gluing.slot n z) z) =
            .node (.child w k y) at he
          obtain ⟨hw', hk', hz'⟩ := Node.child.inj (CorkscrewDispersionTree.node.inj he)
          subst hw'
          subst hz'
          exact (hx.2 ⟨z, hz, by simp [DoubleJones.Data.chart, hk']⟩).elim
      change IsClosed G
      simpa only [union_sdiff_cancel hKG] using hKcl.union hdiff.isClosed

/-- If `B` is T₁ and countably metacompact, then `CorkscrewDispersionTree B` is countably
metacompact. -/
theorem countablyMetacompactSpace [T1Space B] [CountablyMetacompactSpace B] :
    CountablyMetacompactSpace (CorkscrewDispersionTree B) := by
  let e := Equiv.intEquivNat.symm
  let C : ℕ → Set (CorkscrewDispersionTree B)
    | 0 => {.apex}
    | 1 => range (base (B := B))
    | k + 2 => range (bandMap (B := B) (e k))
  refine countablyMetacompactSpace_of_countable_closed_cover C ?_ ?_ ?_
  · intro k
    match k with
    | 0 => exact isClosed_singleton
    | 1 => exact isClosedEmbedding_base.isClosed_range
    | k + 2 => exact (closedEmbedding_bandMap (e k)).isClosed_range
  · apply eq_univ_of_forall
    intro x
    cases x with
    | apex => exact mem_iUnion.mpr ⟨0, rfl⟩
    | node w =>
      cases w with
      | base b => exact mem_iUnion.mpr ⟨1, ⟨b, rfl⟩⟩
      | child p k y =>
        obtain ⟨r, hr⟩ := gluing.surjective_quotient (.point k y)
        cases r with
        | neg => contradiction
        | pos => contradiction
        | layer n z =>
          obtain ⟨m, rfl⟩ := e.surjective n
          exact mem_iUnion.mpr ⟨m + 2, ⟨p, z⟩, congrArg (copy p) hr⟩
  · intro k
    match k with
    | 0 =>
      have : CompactSpace ({.apex} : Set (CorkscrewDispersionTree B)) :=
        isCompact_iff_compactSpace.mp isCompact_singleton
      infer_instance
    | 1 =>
      exact (Homeomorph.countablyMetacompactSpace_iff
        isClosedEmbedding_base.isEmbedding.toHomeomorph).mp inferInstance
    | k + 2 =>
      let _ : CountablyMetacompactSpace DeletedTychonoffPlank :=
        DeletedTychonoffPlank.countablyMetacompactSpace
      exact (Homeomorph.countablyMetacompactSpace_iff
        (closedEmbedding_bandMap (e k)).isEmbedding.toHomeomorph).mp
          (countablyMetacompactSpace_sigma fun _ ↦ inferInstance)

/-- Failure of countable metacompactness passes from `B` to `CorkscrewDispersionTree B` via the
closed embedding `base`. -/
theorem not_countablyMetacompactSpace_of_not (hB : ¬CountablyMetacompactSpace B) :
    ¬CountablyMetacompactSpace (CorkscrewDispersionTree B) := fun _ ↦
  hB isClosedEmbedding_base.countablyMetacompactSpace

/-! ### Complete 28-property profile when `B` is nonempty, T₁, regular, and totally separated -/

section StudyProfile

/-- `CorkscrewDispersionTree B` is T₀. -/
theorem t0Space [T1Space B] : T0Space (CorkscrewDispersionTree B) := inferInstance

/-- `CorkscrewDispersionTree B` is T₁. -/
theorem t1Space [T1Space B] : T1Space (CorkscrewDispersionTree B) := inferInstance

/-- `CorkscrewDispersionTree B` is Hausdorff. -/
theorem t2Space [T1Space B] [RegularSpace B] : T2Space (CorkscrewDispersionTree B) := inferInstance

/-- `CorkscrewDispersionTree B` is Urysohn. -/
theorem t25Space [T1Space B] [RegularSpace B] : T25Space (CorkscrewDispersionTree B) :=
  inferInstance

/-- `CorkscrewDispersionTree B` is regular. -/
theorem regularSpace [RegularSpace B] : RegularSpace (CorkscrewDispersionTree B) := inferInstance

/-- `CorkscrewDispersionTree B` is not functionally Hausdorff, being nontrivial and strongly
connected. -/
theorem not_functionallyHausdorffSpace [Nonempty B] :
    ¬FunctionallyHausdorffSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_subsingleton (B := B) subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- `CorkscrewDispersionTree B` is not completely regular. -/
theorem not_completelyRegularSpace [Nonempty B] [T1Space B] :
    ¬CompletelyRegularSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_functionallyHausdorffSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not normal. -/
theorem not_normalSpace [Nonempty B] [T1Space B] : ¬NormalSpace (CorkscrewDispersionTree B) :=
  fun _ ↦ not_completelyRegularSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not completely normal. -/
theorem not_completelyNormalSpace [Nonempty B] [T1Space B] :
    ¬CompletelyNormalSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_normalSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not perfectly normal. -/
theorem not_perfectlyNormalSpace [Nonempty B] [T1Space B] :
    ¬PerfectlyNormalSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_normalSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is connected. -/
theorem preconnectedSpace : PreconnectedSpace (CorkscrewDispersionTree B) := inferInstance

/-- `CorkscrewDispersionTree B` is biconnected. -/
theorem biconnectedSpace [TotallySeparatedSpace B] :
    BiconnectedSpace (CorkscrewDispersionTree B) := inferInstance

/-- `CorkscrewDispersionTree B` has a dispersion point. -/
theorem hasDispersionPoint [TotallySeparatedSpace B] :
    HasDispersionPoint (CorkscrewDispersionTree B) := inferInstance

/-- `CorkscrewDispersionTree B` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace (CorkscrewDispersionTree B) := inferInstance

/-- `CorkscrewDispersionTree B` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace [T1Space B] [TotallySeparatedSpace B] :
    TotallyPathDisconnectedSpace (CorkscrewDispersionTree B) :=
  totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint

/-- `CorkscrewDispersionTree B` is not path connected. -/
theorem not_pathPreconnectedSpace [Nonempty B] [T1Space B] [TotallySeparatedSpace B] :
    ¬PathPreconnectedSpace (CorkscrewDispersionTree B) := by
  intro hpc
  have : TotallyPathDisconnectedSpace (CorkscrewDispersionTree B) :=
    totallyPathDisconnectedSpace
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (CorkscrewDispersionTree B)
  exact hxy (TotallyPathDisconnectedSpace.eq_of_joined x y (hpc.joined x y))

/-- `CorkscrewDispersionTree B` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace [Nonempty B] [T1Space B] [TotallySeparatedSpace B] :
    ¬InjectivelyPathConnectedSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_pathPreconnectedSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not locally connected. -/
theorem not_locallyConnectedSpace [Nonempty B] [T1Space B] [TotallySeparatedSpace B] :
    ¬LocallyConnectedSpace (CorkscrewDispersionTree B) := by
  intro _
  have : PathPreconnectedSpace (CorkscrewDispersionTree B) :=
    pathConnectedSpace_of_hasDispersionPoint_locallyConnected
  exact not_pathPreconnectedSpace (B := B) this

/-- `CorkscrewDispersionTree B` is not locally path connected. -/
theorem not_locallyPathConnectedSpace [Nonempty B] [T1Space B] [TotallySeparatedSpace B] :
    ¬LocallyPathConnectedSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_locallyConnectedSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace [Nonempty B] [T1Space B]
    [TotallySeparatedSpace B] :
    ¬LocallyInjectivelyPathConnectedSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_locallyPathConnectedSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace [Nonempty B] :
    ¬TotallyDisconnectedSpace (CorkscrewDispersionTree B) := by
  intro htd
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (CorkscrewDispersionTree B)
  exact hxy (htd.isTotallyDisconnected_univ univ (Subset.rfl) isPreconnected_univ
    (mem_univ x) (mem_univ y))

/-- `CorkscrewDispersionTree B` is not totally separated. -/
theorem not_totallySeparatedSpace [Nonempty B] :
    ¬TotallySeparatedSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_totallyDisconnectedSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace [Nonempty B] [T1Space B] :
    ¬ZeroDimensionalSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_completelyRegularSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not scattered. -/
theorem not_scatteredSpace [Nonempty B] [T1Space B] :
    ¬ScatteredSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_totallyDisconnectedSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not discrete. -/
theorem not_discreteTopology [Nonempty B] :
    ¬DiscreteTopology (CorkscrewDispersionTree B) := fun _ ↦
  not_totallyDisconnectedSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not metrizable. -/
theorem not_metrizableSpace [Nonempty B] [T1Space B] :
    ¬MetrizableSpace (CorkscrewDispersionTree B) := fun _ ↦
  let _ := metrizableSpaceMetric (CorkscrewDispersionTree B)
  not_normalSpace (B := B) inferInstance

/-- `CorkscrewDispersionTree B` is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace [Nonempty B] [T1Space B] :
    ¬IsCompletelyMetrizableSpace (CorkscrewDispersionTree B) := fun _ ↦
  not_metrizableSpace (B := B) inferInstance

end StudyProfile

end Basic

end CorkscrewDispersionTree

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CorkscrewDispersionTreeSeparation
section _Consolidated_011

/-!
# Additional separation and dispersion properties of the corkscrew dispersion tree

This file extends `TopologyByExample.Theorems.CorkscrewDispersionTree` with the general transfer
theorems needed for non-regular separation levels of `CorkscrewDispersionTree B`:

* **Dispersion point from total disconnectedness.** Whenever `B` is totally disconnected (with no
  separation assumption on `B`), `{.apex}ᶜ` is totally disconnected, so `.apex` is a dispersion
  point of `CorkscrewDispersionTree B`.
* **Hausdorff and Urysohn separation.** Every pair of distinct points not both in stage `0` can be
  separated by open neighbourhoods with disjoint closures, unconditionally on `B`. Consequently
  `CorkscrewDispersionTree B` is Hausdorff whenever `B` is Hausdorff, and Urysohn whenever `B` is
  Urysohn.
* **Hereditary failure transfers.** Failure of `T2Space`, `T25Space`, or `RegularSpace` passes from
  `B` to `CorkscrewDispersionTree B` via the closed embedding `base`.
* **Disjoint-sum helpers.** `TotallyDisconnectedSpace` and `T25Space` for `X ⊕ Y`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace S1ClusterCTree

open DoubleJones
open TychonoffCorkscrew (gluing)
open CorkscrewDispersionTree

/-! ### Disjoint-sum helpers -/

/-- A disjoint sum of two totally disconnected spaces is totally disconnected. -/
theorem totallyDisconnectedSpace_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace (X ⊕ Y) := by
  refine (totallyDisconnectedSpace_iff _).mpr fun s _ hs x hx y hy ↦ ?_
  have hdisj : Disjoint (range (Sum.inl : X → X ⊕ Y)) (range (Sum.inr : Y → X ⊕ Y)) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨a, rfl⟩ ⟨b, h⟩
    cases h
  have hcov : s ⊆ range (Sum.inl : X → X ⊕ Y) ∪ range (Sum.inr : Y → X ⊕ Y) := by
    intro z _
    cases z with
    | inl a => exact Or.inl ⟨a, rfl⟩
    | inr b => exact Or.inr ⟨b, rfl⟩
  cases x with
  | inl a =>
    have hsub : s ⊆ range (Sum.inl : X → X ⊕ Y) := by
      intro z hz
      by_contra hznot
      have hzinr : z ∈ range (Sum.inr : Y → X ⊕ Y) := (hcov hz).resolve_left hznot
      obtain ⟨w, -, hw1, hw2⟩ := hs _ _ IsOpenEmbedding.inl.isOpen_range
        IsOpenEmbedding.inr.isOpen_range hcov ⟨.inl a, hx, ⟨a, rfl⟩⟩ ⟨z, hz, hzinr⟩
      exact disjoint_left.mp hdisj hw1 hw2
    cases y with
    | inl b =>
      have hpre : IsPreconnected ((Sum.inl : X → X ⊕ Y) ⁻¹' s) := by
        rw [← (IsOpenEmbedding.inl (X := X) (Y := Y)).isInducing.isPreconnected_image,
          image_preimage_eq_of_subset hsub]
        exact hs
      have hab : a = b :=
        TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy
      exact congrArg Sum.inl hab
    | inr b =>
      obtain ⟨c, hc⟩ := hsub hy
      cases hc
  | inr a =>
    have hsub : s ⊆ range (Sum.inr : Y → X ⊕ Y) := by
      intro z hz
      by_contra hznot
      have hzinl : z ∈ range (Sum.inl : X → X ⊕ Y) := (hcov hz).resolve_right hznot
      obtain ⟨w, -, hw1, hw2⟩ := hs _ _ IsOpenEmbedding.inl.isOpen_range
        IsOpenEmbedding.inr.isOpen_range hcov ⟨z, hz, hzinl⟩ ⟨.inr a, hx, ⟨a, rfl⟩⟩
      exact disjoint_left.mp hdisj hw1 hw2
    cases y with
    | inl b =>
      obtain ⟨c, hc⟩ := hsub hy
      cases hc
    | inr b =>
      have hpre : IsPreconnected ((Sum.inr : Y → X ⊕ Y) ⁻¹' s) := by
        rw [← (IsOpenEmbedding.inr (X := X) (Y := Y)).isInducing.isPreconnected_image,
          image_preimage_eq_of_subset hsub]
        exact hs
      have hab : a = b :=
        TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy
      exact congrArg Sum.inr hab

/-- A disjoint sum of two Urysohn spaces is Urysohn. -/
theorem t25Space_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T25Space X] [T25Space Y] : T25Space (X ⊕ Y) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | inl a =>
    cases y with
    | inl b =>
      have hab : a ≠ b := fun h ↦ hxy (congrArg Sum.inl h)
      obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure hab
      obtain ⟨U₀, hU₀U, hU₀o, haU₀⟩ := mem_nhds_iff.mp hU
      obtain ⟨V₀, hV₀V, hV₀o, hbV₀⟩ := mem_nhds_iff.mp hV
      refine Filter.disjoint_iff.mpr ⟨closure (Sum.inl '' U₀),
        Filter.mem_lift' ((IsOpenEmbedding.inl.isOpenMap _ hU₀o).mem_nhds ⟨a, haU₀, rfl⟩),
        closure (Sum.inl '' V₀),
        Filter.mem_lift' ((IsOpenEmbedding.inl.isOpenMap _ hV₀o).mem_nhds ⟨b, hbV₀, rfl⟩), ?_⟩
      rw [IsClosedEmbedding.inl.closure_image_eq, IsClosedEmbedding.inl.closure_image_eq]
      exact disjoint_image_of_injective Sum.inl_injective
        (hUV.mono (closure_mono hU₀U) (closure_mono hV₀V))
    | inr b =>
      refine Filter.disjoint_iff.mpr ⟨closure (range (Sum.inl : X → X ⊕ Y)),
        Filter.mem_lift' (IsOpenEmbedding.inl.isOpen_range.mem_nhds ⟨a, rfl⟩),
        closure (range (Sum.inr : Y → X ⊕ Y)),
        Filter.mem_lift' (IsOpenEmbedding.inr.isOpen_range.mem_nhds ⟨b, rfl⟩), ?_⟩
      rw [IsClosedEmbedding.inl.isClosed_range.closure_eq,
        IsClosedEmbedding.inr.isClosed_range.closure_eq]
      refine disjoint_left.mpr ?_
      rintro _ ⟨u, rfl⟩ ⟨v, h⟩
      cases h
  | inr a =>
    cases y with
    | inl b =>
      refine Filter.disjoint_iff.mpr ⟨closure (range (Sum.inr : Y → X ⊕ Y)),
        Filter.mem_lift' (IsOpenEmbedding.inr.isOpen_range.mem_nhds ⟨a, rfl⟩),
        closure (range (Sum.inl : X → X ⊕ Y)),
        Filter.mem_lift' (IsOpenEmbedding.inl.isOpen_range.mem_nhds ⟨b, rfl⟩), ?_⟩
      rw [IsClosedEmbedding.inr.isClosed_range.closure_eq,
        IsClosedEmbedding.inl.isClosed_range.closure_eq]
      refine disjoint_left.mpr ?_
      rintro _ ⟨u, rfl⟩ ⟨v, h⟩
      cases h
    | inr b =>
      have hab : a ≠ b := fun h ↦ hxy (congrArg Sum.inr h)
      obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure hab
      obtain ⟨U₀, hU₀U, hU₀o, haU₀⟩ := mem_nhds_iff.mp hU
      obtain ⟨V₀, hV₀V, hV₀o, hbV₀⟩ := mem_nhds_iff.mp hV
      refine Filter.disjoint_iff.mpr ⟨closure (Sum.inr '' U₀),
        Filter.mem_lift' ((IsOpenEmbedding.inr.isOpenMap _ hU₀o).mem_nhds ⟨a, haU₀, rfl⟩),
        closure (Sum.inr '' V₀),
        Filter.mem_lift' ((IsOpenEmbedding.inr.isOpenMap _ hV₀o).mem_nhds ⟨b, hbV₀, rfl⟩), ?_⟩
      rw [IsClosedEmbedding.inr.closure_image_eq, IsClosedEmbedding.inr.closure_image_eq]
      exact disjoint_image_of_injective Sum.inr_injective
        (hUV.mono (closure_mono hU₀U) (closure_mono hV₀V))

/-- A space with a continuous injection into a Urysohn space is Urysohn. -/
theorem t25Space_of_injective_continuous {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T25Space Y] {f : X → Y} (hinj : Function.Injective f) (hf : Continuous f) : T25Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  exact (tendsto_lift'_closure_nhds hf x).disjoint (disjoint_lift'_closure_nhds.mpr (hinj.ne hxy))
    (tendsto_lift'_closure_nhds hf y)

/-! ### Open base hulls and dispersion point from total disconnectedness -/

section Tree

variable {B : Type} [TopologicalSpace B]

/-- For any open subset `A ⊆ B`, its descendant hull `baseHull A` is open in
`CorkscrewDispersionTree B`. -/
theorem isOpen_baseHull {A : Set B} (hA : IsOpen A) :
    IsOpen (baseHull A) := by
  refine isOpen_iff.mpr ⟨by simpa [base, baseHull, Node.root] using hA, fun w ↦ ?_⟩
  by_cases hw : w.root ∈ A
  · have hpre : copy w ⁻¹' baseHull A = {DoubleJones.Space.pos}ᶜ := by
      ext t
      cases t <;> simp [copy, baseHull, Node.root, hw]
    rw [hpre]
    exact isOpen_compl_singleton
  · have hpre : copy w ⁻¹' baseHull A = ∅ := by
      ext t
      cases t <;> simp [copy, baseHull, Node.root, hw]
    rw [hpre]
    exact isOpen_empty

/-- In the Tychonoff corkscrew, any ordinary point `.point k y` has a clopen neighbourhood avoiding
both ideal ends `.neg`, `.pos` and any specified other point `q`. -/
theorem exists_isClopen_point_avoiding (k : ℤ) (y : DeletedTychonoffPlank)
    (q : Cork) (hne : DoubleJones.Space.point k y ≠ q) :
    ∃ W : Set Cork, IsClopen W ∧ DoubleJones.Space.point k y ∈ W ∧
      DoubleJones.Space.neg ∉ W ∧ DoubleJones.Space.pos ∉ W ∧ q ∉ W := by
  obtain ⟨r, hr⟩ := gluing.surjective_quotient (.point k y)
  cases r with
  | neg => contradiction
  | pos => contradiction
  | layer n z =>
    have hpt : gluing.chart n z = DoubleJones.Space.point k y := hr
    obtain ⟨K, hK, hxK⟩ := DeletedTychonoffCorkscrew.exists_compact_mem_nhds_chart n z
    let _ : ScatteredSpace Cork := TychonoffCorkscrew.scatteredSpace
    let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
    let F : Set Cork := {DoubleJones.Space.neg, DoubleJones.Space.pos, q}
    have hFcl : IsClosed F := (show F.Finite by simp [F]).isClosed
    let O : Set Cork := interior K \ F
    have hO : IsOpen O := isOpen_interior.sdiff hFcl
    have hxO : DoubleJones.Space.point k y ∈ O := by
      refine ⟨mem_interior_iff_mem_nhds.mpr (hpt ▸ hxK), ?_⟩
      simp only [F, mem_insert_iff, mem_singleton_iff, not_or]
      refine ⟨?_, ?_, hne⟩ <;> intro h <;> cases h
    let xK : K := ⟨DoubleJones.Space.point k y, interior_subset hxO.1⟩
    obtain ⟨V, hV, hxV, hVO⟩ := exists_isClopen_mem_of_isOpen
      (hO.preimage (continuous_subtypeVal (p := (· ∈ K)))) (show xK ∈ _ from hxO)
    let A : Set Cork := ((↑) : K → Cork) '' V
    have hAc : IsClosed A := hK.isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ hV.1
    obtain ⟨U, hU, heU⟩ := isOpen_induced_iff.mp hV.2
    have heA : A = U ∩ O := by
      ext p
      constructor
      · rintro ⟨u, hu, rfl⟩
        exact ⟨show u ∈ Subtype.val ⁻¹' U from heU.symm ▸ hu, hVO hu⟩
      · rintro ⟨hpU, hpO⟩
        exact ⟨⟨p, interior_subset hpO.1⟩,
          heU ▸ (show (⟨p, interior_subset hpO.1⟩ : K) ∈ Subtype.val ⁻¹' U from hpU), rfl⟩
    refine ⟨A, ⟨hAc, heA ▸ hU.inter hO⟩, ⟨xK, hxV, rfl⟩, ?_, ?_, ?_⟩
    · rw [heA]
      exact fun h ↦ h.2.2 (Or.inl rfl)
    · rw [heA]
      exact fun h ↦ h.2.2 (Or.inr (Or.inl rfl))
    · rw [heA]
      exact fun h ↦ h.2.2 (Or.inr (Or.inr rfl))

/-- Projection from `{.apex}ᶜ` to `B` taking each node to its stage-`0` ancestor. -/
def toRoot : ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) → B
  | ⟨.apex, h⟩ => (h rfl).elim
  | ⟨.node w, _⟩ => w.root

/-- The stage-`0` ancestor projection `toRoot : {.apex}ᶜ → B` is continuous. -/
theorem continuous_toRoot : Continuous (toRoot (B := B)) := by
  refine continuous_def.mpr fun A hA ↦ ?_
  have heq : toRoot ⁻¹' A = ((↑) : ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) →
      CorkscrewDispersionTree B) ⁻¹' baseHull A := by
    ext ⟨x, hx⟩
    cases x with
    | apex => exact (hx rfl).elim
    | node w => rfl
  rw [heq]
  exact (isOpen_baseHull hA).preimage continuous_subtypeVal

/-- Removing `.apex` leaves a totally disconnected subspace whenever `B` is totally disconnected. -/
theorem isTotallyDisconnected_compl_apex_of_totallyDisconnected [TotallyDisconnectedSpace B] :
    IsTotallyDisconnected ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) := by
  intro s hs hpre x hx y hy
  have hxa : x ≠ .apex := hs hx
  have hya : y ≠ .apex := hs hy
  let s' : Set ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) := Subtype.val ⁻¹' s
  have hpre' : IsPreconnected s' := by
    have hs_range : s ⊆ range (Subtype.val : ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) → _) :=
      fun z hz ↦ ⟨⟨z, hs hz⟩, rfl⟩
    rw [← IsEmbedding.subtypeVal.isInducing.isPreconnected_image,
      image_preimage_eq_of_subset hs_range]
    exact hpre
  have hroot_sub : (toRoot '' s').Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hpre'.image toRoot continuous_toRoot.continuousOn)
  cases x with
  | apex => exact (hxa rfl).elim
  | node u =>
    cases y with
    | apex => exact (hya rfl).elim
    | node v =>
      have hroot_eq : u.root = v.root :=
        hroot_sub ⟨⟨.node u, hxa⟩, hx, rfl⟩ ⟨⟨.node v, hya⟩, hy, rfl⟩
      by_contra huv_ne
      have huv : u ≠ v := fun h ↦ huv_ne (congrArg CorkscrewDispersionTree.node h)
      have hsep : ∀ u₁ u₂ : Node B, u₂.depth ≤ u₁.depth → u₁ ≠ u₂ → u₁.root = u₂.root →
          ∀ (hu₁ : (CorkscrewDispersionTree.node u₁) ∈ s)
            (hu₂ : (CorkscrewDispersionTree.node u₂) ∈ s), False := by
        intro u₁ u₂ hdep hne hr hu₁ hu₂
        cases u₁ with
        | base b₁ =>
          cases u₂ with
          | base b₂ => exact hne (congrArg Node.base hr)
          | child w k y => simp [Node.depth] at hdep
        | child w₀ k₀ y₀ =>
          cases hst : childStep w₀ u₂ with
          | none =>
            obtain ⟨W, hW, hpt, hneg, hpos, _⟩ :=
              exists_isClopen_point_avoiding k₀ y₀ DoubleJones.Space.neg (by intro h; cases h)
            let V : Set ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) :=
              Subtype.val ⁻¹' nodeHull w₀ W
            have hV : IsClopen V := isClopen_nodeHull w₀ hW hneg hpos
            have hu₁V : (⟨.node (.child w₀ k₀ y₀), hs hu₁⟩ : ({.apex}ᶜ : Set _)) ∈ V := by
              classical
              exact ⟨k₀, y₀, by simp [childStep], hpt⟩
            have hsubV : s' ⊆ V := hpre'.subset_isClopen hV ⟨_, hu₁, hu₁V⟩
            obtain ⟨k, y, hk, -⟩ := hsubV (show (⟨.node u₂, hs hu₂⟩ : ({.apex}ᶜ : Set _)) ∈ s'
              from hu₂)
            rw [hst] at hk
            cases hk
          | some p =>
            rcases p with ⟨k₁, y₁⟩
            have hne_pt : (DoubleJones.Space.point k₀ y₀ : Cork) ≠ .point k₁ y₁ := by
              intro heq
              cases heq
              exact hne (eq_child_of_childStep_eq_some_of_depth_le hst hdep).symm
            obtain ⟨W, hW, hpt, hneg, hpos, hnot⟩ :=
              exists_isClopen_point_avoiding k₀ y₀ (.point k₁ y₁) hne_pt
            let V : Set ({.apex}ᶜ : Set (CorkscrewDispersionTree B)) :=
              Subtype.val ⁻¹' nodeHull w₀ W
            have hV : IsClopen V := isClopen_nodeHull w₀ hW hneg hpos
            have hu₁V : (⟨.node (.child w₀ k₀ y₀), hs hu₁⟩ : ({.apex}ᶜ : Set _)) ∈ V := by
              classical
              exact ⟨k₀, y₀, by simp [childStep], hpt⟩
            have hsubV : s' ⊆ V := hpre'.subset_isClopen hV ⟨_, hu₁, hu₁V⟩
            obtain ⟨k, y, hk, hmem⟩ := hsubV (show (⟨.node u₂, hs hu₂⟩ : ({.apex}ᶜ : Set _)) ∈ s'
              from hu₂)
            rw [hst] at hk
            cases hk
            exact hnot hmem
      rcases le_total v.depth u.depth with hle | hle
      · exact hsep u v hle huv hroot_eq hx hy
      · exact hsep v u hle huv.symm hroot_eq.symm hy hx

/-- Whenever `B` is totally disconnected, `CorkscrewDispersionTree B` has `.apex` as a dispersion
point. -/
theorem hasDispersionPoint_of_totallyDisconnected [TotallyDisconnectedSpace B] :
    HasDispersionPoint (CorkscrewDispersionTree B) where
  isPreconnected_univ := isPreconnected_univ
  exists_point := ⟨.apex, isTotallyDisconnected_compl_apex_of_totallyDisconnected⟩

/-! ### Hausdorff and Urysohn separation -/

/-- Disjoint open neighbourhoods of `.neg` and `.pos` in `Cork` whose closures are disjoint. -/
private theorem exists_cork_end_sep :
    ∃ Aneg Apos : Set Cork, IsOpen Aneg ∧ IsOpen Apos ∧
      DoubleJones.Space.neg ∈ Aneg ∧ DoubleJones.Space.pos ∈ Apos ∧
      Disjoint (closure Aneg) (closure Apos) := by
  obtain ⟨s, hs, t, ht, hst⟩ :=
    exists_nhds_disjoint_closure (x := (DoubleJones.Space.neg : Cork))
      (y := DoubleJones.Space.pos) (by intro h; cases h)
  obtain ⟨Aneg, hAs, hAo, hAn⟩ := mem_nhds_iff.mp hs
  obtain ⟨Apos, hBt, hBo, hAp⟩ := mem_nhds_iff.mp ht
  exact ⟨Aneg, Apos, hAo, hBo, hAn, hAp, hst.mono (closure_mono hAs) (closure_mono hBt)⟩

omit [TopologicalSpace B] in
/-- Every point of `grow False S₀ (fun _ ↦ ∅) Tneg Tpos` is a node whose stage-`0` root lies in
`S₀`. -/
private theorem root_mem_of_mem_grow_base {S₀ : Set B} {Tneg Tpos : Node B → Set Cork}
    {x : CorkscrewDispersionTree B} (hx : x ∈ grow False S₀ (fun _ ↦ ∅) Tneg Tpos) :
    match x with
    | .apex => False
    | .node w => w.root ∈ S₀ := by
  let U : Set (CorkscrewDispersionTree B) :=
    {z | match z with | .apex => False | .node w => w.root ∈ S₀}
  have h : x ∈ U := grow_subset (U := U) False.elim (fun b hb ↦ hb) (fun _ _ _ h ↦ False.elim h)
    (fun _ _ _ hw _ ↦ hw) (fun _ _ _ h _ ↦ h.elim) hx
  cases x <;> exact h

/-- Two points `x, y` have open neighbourhoods contained in disjoint closed sets. -/
private def ClosedNhdSep (x y : CorkscrewDispersionTree B) : Prop :=
  ∃ O₁ O₂ F₁ F₂ : Set (CorkscrewDispersionTree B),
    IsOpen O₁ ∧ IsOpen O₂ ∧ IsClosed F₁ ∧ IsClosed F₂ ∧
    x ∈ O₁ ∧ y ∈ O₂ ∧ O₁ ⊆ F₁ ∧ O₂ ⊆ F₂ ∧ Disjoint F₁ F₂

private theorem ClosedNhdSep.symm {x y : CorkscrewDispersionTree B} (h : ClosedNhdSep x y) :
    ClosedNhdSep y x := by
  obtain ⟨O₁, O₂, F₁, F₂, hO₁, hO₂, hF₁, hF₂, hx, hy, hs₁, hs₂, hd⟩ := h
  exact ⟨O₂, O₁, F₂, F₁, hO₂, hO₁, hF₂, hF₁, hy, hx, hs₂, hs₁, hd.symm⟩

/-- Separating a child node from `.apex` by closed neighbourhoods. -/
private theorem sep_child_apex (w₀ : Node B) (k₀ : ℤ) (y₀ : DeletedTychonoffPlank) :
    ClosedNhdSep (CorkscrewDispersionTree.node (.child w₀ k₀ y₀)) .apex := by
  classical
  obtain ⟨Aneg, Apos, hAneg_o, hApos_o, hneg_mem, hpos_mem, hAdisj⟩ := exists_cork_end_sep
  have hneg_cl_disj_pos : DoubleJones.Space.pos ∉ closure Aneg :=
    fun h ↦ disjoint_left.mp hAdisj h (subset_closure hpos_mem)
  have hpos_cl_disj_neg : DoubleJones.Space.neg ∉ closure Apos :=
    fun h ↦ disjoint_left.mp hAdisj (subset_closure hneg_mem) h
  obtain ⟨W, hW, hpt, hWneg, hWpos, _⟩ :=
    exists_isClopen_point_avoiding k₀ y₀ DoubleJones.Space.neg (by intro h; cases h)
  let S₁ (w : Node B) : Set Cork := if w = w₀ then W else ∅
  have hS₁_clopen (w : Node B) : IsClopen (S₁ w) := by
    dsimp [S₁]
    split_ifs
    · exact hW
    · exact isClopen_empty
  have hS₁_ends (w : Node B) :
      DoubleJones.Space.neg ∉ S₁ w ∧ DoubleJones.Space.pos ∉ S₁ w := by
    dsimp [S₁]
    split_ifs
    · exact ⟨hWneg, hWpos⟩
    · exact ⟨id, id⟩
  let Tneg' (w : Node B) : Set Cork := Aneg \ S₁ w
  let Tpos' (w : Node B) : Set Cork := Apos \ S₁ w
  have hTneg_o (w : Node B) : IsOpen (Tneg' w) := hAneg_o.sdiff (hS₁_clopen w).1
  have hTpos_o (w : Node B) : IsOpen (Tpos' w) := hApos_o.sdiff (hS₁_clopen w).1
  have hTneg_sub (w : Node B) : closure (Tneg' w) ⊆ closure Aneg := closure_mono sdiff_subset
  have hTpos_sub (w : Node B) : closure (Tpos' w) ⊆ closure Apos := closure_mono sdiff_subset
  have hTneg_S (w : Node B) : Disjoint (S₁ w) (closure (Tneg' w)) :=
    disjoint_compl_right.mono_right
      (closure_minimal (sdiff_subset_compl _ _) (hS₁_clopen w).2.isClosed_compl)
  have hTpos_S (w : Node B) : Disjoint (S₁ w) (closure (Tpos' w)) :=
    disjoint_compl_right.mono_right
      (closure_minimal (sdiff_subset_compl _ _) (hS₁_clopen w).2.isClosed_compl)
  have hneg_op (w : Node B) :
      DoubleJones.Space.neg ∈ Tneg' w ∧ DoubleJones.Space.pos ∉ Tneg' w :=
    ⟨⟨hneg_mem, (hS₁_ends w).1⟩, fun h ↦ hneg_cl_disj_pos (subset_closure h.1)⟩
  have hpos_op (w : Node B) :
      DoubleJones.Space.pos ∈ Tpos' w ∧ DoubleJones.Space.neg ∉ Tpos' w :=
    ⟨⟨hpos_mem, (hS₁_ends w).2⟩, fun h ↦ hpos_cl_disj_neg (subset_closure h.1)⟩
  have hneg_cl (w : Node B) :
      DoubleJones.Space.neg ∈ closure (Tneg' w) ∧ DoubleJones.Space.pos ∉ closure (Tneg' w) :=
    ⟨subset_closure (hneg_op w).1, fun h ↦ hneg_cl_disj_pos (hTneg_sub w h)⟩
  have hpos_cl (w : Node B) :
      DoubleJones.Space.pos ∈ closure (Tpos' w) ∧ DoubleJones.Space.neg ∉ closure (Tpos' w) :=
    ⟨subset_closure (hpos_op w).1, fun h ↦ hpos_cl_disj_neg (hTpos_sub w h)⟩
  let O₁ := grow False ∅ S₁ Tneg' Tpos'
  let F₁ := grow False ∅ S₁ (fun w ↦ closure (Tneg' w)) (fun w ↦ closure (Tpos' w))
  let O₂ := grow True ∅ (fun _ ↦ ∅) Tneg' Tpos'
  let F₂ := grow True ∅ (fun _ ↦ ∅) (fun w ↦ closure (Tneg' w)) (fun w ↦ closure (Tpos' w))
  refine ⟨O₁, O₂, F₁, F₂,
    isOpen_grow hS₁_ends hneg_op hpos_op isOpen_empty (fun w ↦ (hS₁_clopen w).2) hTneg_o hTpos_o,
    isOpen_grow (fun _ ↦ ⟨id, id⟩) hneg_op hpos_op isOpen_empty (fun _ ↦ isOpen_empty)
      hTneg_o hTpos_o,
    isClosed_grow hS₁_ends hneg_cl hpos_cl isClosed_empty (fun w ↦ (hS₁_clopen w).1)
      (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure),
    isClosed_grow (fun _ ↦ ⟨id, id⟩) hneg_cl hpos_cl isClosed_empty (fun _ ↦ isClosed_empty)
      (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure),
    Reached.corkSeed w₀ k₀ y₀ (by simp [S₁, hpt]),
    Reached.apexSeed trivial,
    grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure) (fun _ ↦ subset_closure),
    grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure) (fun _ ↦ subset_closure),
    ?_⟩
  refine disjoint_left.mpr ?_
  refine grow_subset (U := F₂ᶜ) False.elim (fun _ h ↦ False.elim h) ?_ ?_ (fun _ _ _ h _ ↦ h.elim)
  · intro w k y hS hF₂
    cases (show Reached True ∅ (fun _ ↦ ∅) (fun w ↦ closure (Tneg' w))
        (fun w ↦ closure (Tpos' w)) (.node (.child w k y)) from hF₂) with
    | corkSeed _ _ _ h => exact h
    | childNeg _ _ _ _ ht => exact disjoint_left.mp (hTneg_S w) hS ht
    | childPos _ _ _ _ ht => exact disjoint_left.mp (hTpos_S w) hS ht
  · intro w k y hw ht hF₂
    cases (show Reached True ∅ (fun _ ↦ ∅) (fun w ↦ closure (Tneg' w))
        (fun w ↦ closure (Tpos' w)) (.node (.child w k y)) from hF₂) with
    | corkSeed _ _ _ h => exact h
    | childNeg _ _ _ hw₂ _ => exact hw hw₂
    | childPos _ _ _ _ ht₂ =>
      exact disjoint_left.mp hAdisj (hTneg_sub w ht) (hTpos_sub w ht₂)

/-- Separating a child node from a stage-`0` base point by closed neighbourhoods. -/
private theorem sep_child_base (w₀ : Node B) (k₀ : ℤ) (y₀ : DeletedTychonoffPlank) (b : B) :
    ClosedNhdSep (CorkscrewDispersionTree.node (.child w₀ k₀ y₀)) (base b) := by
  classical
  obtain ⟨Aneg, Apos, hAneg_o, hApos_o, hneg_mem, hpos_mem, hAdisj⟩ := exists_cork_end_sep
  have hneg_cl_disj_pos : DoubleJones.Space.pos ∉ closure Aneg :=
    fun h ↦ disjoint_left.mp hAdisj h (subset_closure hpos_mem)
  have hpos_cl_disj_neg : DoubleJones.Space.neg ∉ closure Apos :=
    fun h ↦ disjoint_left.mp hAdisj (subset_closure hneg_mem) h
  obtain ⟨W, hW, hpt, hWneg, hWpos, _⟩ :=
    exists_isClopen_point_avoiding k₀ y₀ DoubleJones.Space.neg (by intro h; cases h)
  let S₁ (w : Node B) : Set Cork := if w = w₀ then W else ∅
  have hS₁_clopen (w : Node B) : IsClopen (S₁ w) := by
    dsimp [S₁]
    split_ifs
    · exact hW
    · exact isClopen_empty
  have hS₁_ends (w : Node B) :
      DoubleJones.Space.neg ∉ S₁ w ∧ DoubleJones.Space.pos ∉ S₁ w := by
    dsimp [S₁]
    split_ifs
    · exact ⟨hWneg, hWpos⟩
    · exact ⟨id, id⟩
  let Tneg' (w : Node B) : Set Cork := Aneg \ S₁ w
  let Tpos' (w : Node B) : Set Cork := Apos \ S₁ w
  have hTneg_o (w : Node B) : IsOpen (Tneg' w) := hAneg_o.sdiff (hS₁_clopen w).1
  have hTpos_o (w : Node B) : IsOpen (Tpos' w) := hApos_o.sdiff (hS₁_clopen w).1
  have hTneg_sub (w : Node B) : closure (Tneg' w) ⊆ closure Aneg := closure_mono sdiff_subset
  have hTpos_sub (w : Node B) : closure (Tpos' w) ⊆ closure Apos := closure_mono sdiff_subset
  have hTneg_S (w : Node B) : Disjoint (S₁ w) (closure (Tneg' w)) :=
    disjoint_compl_right.mono_right
      (closure_minimal (sdiff_subset_compl _ _) (hS₁_clopen w).2.isClosed_compl)
  have hneg_op (w : Node B) :
      DoubleJones.Space.neg ∈ Tneg' w ∧ DoubleJones.Space.pos ∉ Tneg' w :=
    ⟨⟨hneg_mem, (hS₁_ends w).1⟩, fun h ↦ hneg_cl_disj_pos (subset_closure h.1)⟩
  have hpos_op (w : Node B) :
      DoubleJones.Space.pos ∈ Tpos' w ∧ DoubleJones.Space.neg ∉ Tpos' w :=
    ⟨⟨hpos_mem, (hS₁_ends w).2⟩, fun h ↦ hpos_cl_disj_neg (subset_closure h.1)⟩
  have hneg_cl (w : Node B) :
      DoubleJones.Space.neg ∈ closure (Tneg' w) ∧ DoubleJones.Space.pos ∉ closure (Tneg' w) :=
    ⟨subset_closure (hneg_op w).1, fun h ↦ hneg_cl_disj_pos (hTneg_sub w h)⟩
  have hpos_cl (w : Node B) :
      DoubleJones.Space.pos ∈ closure (Tpos' w) ∧ DoubleJones.Space.neg ∉ closure (Tpos' w) :=
    ⟨subset_closure (hpos_op w).1, fun h ↦ hpos_cl_disj_neg (hTpos_sub w h)⟩
  let O₁ := grow False ∅ S₁ Tneg' Tpos'
  let F₁ := grow False ∅ S₁ (fun w ↦ closure (Tneg' w)) (fun w ↦ closure (Tpos' w))
  let O₂ := grow False univ (fun _ ↦ ∅) Tneg' Tpos'
  let F₂ := grow False univ (fun _ ↦ ∅) (fun w ↦ closure (Tneg' w)) (fun w ↦ closure (Tpos' w))
  refine ⟨O₁, O₂, F₁, F₂,
    isOpen_grow hS₁_ends hneg_op hpos_op isOpen_empty (fun w ↦ (hS₁_clopen w).2) hTneg_o hTpos_o,
    isOpen_grow (fun _ ↦ ⟨id, id⟩) hneg_op hpos_op isOpen_univ (fun _ ↦ isOpen_empty)
      hTneg_o hTpos_o,
    isClosed_grow hS₁_ends hneg_cl hpos_cl isClosed_empty (fun w ↦ (hS₁_clopen w).1)
      (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure),
    isClosed_grow (fun _ ↦ ⟨id, id⟩) hneg_cl hpos_cl isClosed_univ (fun _ ↦ isClosed_empty)
      (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure),
    Reached.corkSeed w₀ k₀ y₀ (by simp [S₁, hpt]),
    Reached.baseSeed b trivial,
    grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure) (fun _ ↦ subset_closure),
    grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure) (fun _ ↦ subset_closure),
    ?_⟩
  refine disjoint_left.mpr ?_
  refine grow_subset (U := F₂ᶜ) False.elim (fun _ h ↦ False.elim h) ?_ ?_ (fun _ _ _ h _ ↦ h.elim)
  · intro w k y hS hF₂
    cases (show Reached False univ (fun _ ↦ ∅) (fun w ↦ closure (Tneg' w))
        (fun w ↦ closure (Tpos' w)) (.node (.child w k y)) from hF₂) with
    | corkSeed _ _ _ h => exact h
    | childNeg _ _ _ _ ht => exact disjoint_left.mp (hTneg_S w) hS ht
    | childPos _ _ _ h _ => exact h
  · intro w k y hw _ hF₂
    cases (show Reached False univ (fun _ ↦ ∅) (fun w ↦ closure (Tneg' w))
        (fun w ↦ closure (Tpos' w)) (.node (.child w k y)) from hF₂) with
    | corkSeed _ _ _ h => exact h
    | childNeg _ _ _ hw₂ _ => exact hw hw₂
    | childPos _ _ _ h _ => exact h

/-- Separating two distinct child nodes by closed neighbourhoods. -/
private theorem sep_child_child (w₀ : Node B) (k₀ : ℤ) (y₀ : DeletedTychonoffPlank)
    (w₁ : Node B) (k₁ : ℤ) (y₁ : DeletedTychonoffPlank)
    (hne : CorkscrewDispersionTree.node (.child w₀ k₀ y₀) ≠ .node (.child w₁ k₁ y₁)) :
    ClosedNhdSep (CorkscrewDispersionTree.node (.child w₀ k₀ y₀)) (.node (.child w₁ k₁ y₁)) := by
  classical
  obtain ⟨Aneg, Apos, hAneg_o, hApos_o, hneg_mem, hpos_mem, hAdisj⟩ := exists_cork_end_sep
  have hneg_cl_disj_pos : DoubleJones.Space.pos ∉ closure Aneg :=
    fun h ↦ disjoint_left.mp hAdisj h (subset_closure hpos_mem)
  have hpos_cl_disj_neg : DoubleJones.Space.neg ∉ closure Apos :=
    fun h ↦ disjoint_left.mp hAdisj (subset_closure hneg_mem) h
  let q : Cork := if w₁ = w₀ then DoubleJones.Space.point k₁ y₁ else DoubleJones.Space.neg
  have hqne : DoubleJones.Space.point k₀ y₀ ≠ q := by
    dsimp [q]
    split_ifs with hw
    · subst hw
      intro heq
      cases heq
      exact hne rfl
    · intro heq; cases heq
  obtain ⟨W₁, hW₁, hpt₁, hW₁neg, hW₁pos, hW₁q⟩ := exists_isClopen_point_avoiding k₀ y₀ q hqne
  obtain ⟨W₂', hW₂', hpt₂', hW₂'neg, hW₂'pos, _⟩ :=
    exists_isClopen_point_avoiding k₁ y₁ DoubleJones.Space.neg (by intro h; cases h)
  let W₂ : Set Cork := if w₁ = w₀ then W₂' \ W₁ else W₂'
  have hW₂ : IsClopen W₂ := by
    dsimp [W₂]
    split_ifs
    · exact hW₂'.diff hW₁
    · exact hW₂'
  have hpt₂ : DoubleJones.Space.point k₁ y₁ ∈ W₂ := by
    dsimp [W₂]
    split_ifs with hw
    · exact ⟨hpt₂', by simpa [q, hw] using hW₁q⟩
    · exact hpt₂'
  have hW₂neg : DoubleJones.Space.neg ∉ W₂ := by
    dsimp [W₂]
    split_ifs
    · exact fun h ↦ hW₂'neg h.1
    · exact hW₂'neg
  have hW₂pos : DoubleJones.Space.pos ∉ W₂ := by
    dsimp [W₂]
    split_ifs
    · exact fun h ↦ hW₂'pos h.1
    · exact hW₂'pos
  let S₁ (w : Node B) : Set Cork := if w = w₀ then W₁ else ∅
  let S₂ (w : Node B) : Set Cork := if w = w₁ then W₂ else ∅
  let E (w : Node B) : Set Cork := S₁ w ∪ S₂ w
  have hS₁_clopen (w : Node B) : IsClopen (S₁ w) := by
    dsimp [S₁]
    split_ifs
    · exact hW₁
    · exact isClopen_empty
  have hS₂_clopen (w : Node B) : IsClopen (S₂ w) := by
    dsimp [S₂]
    split_ifs
    · exact hW₂
    · exact isClopen_empty
  have hE_clopen (w : Node B) : IsClopen (E w) := (hS₁_clopen w).union (hS₂_clopen w)
  have hS₁_ends (w : Node B) : DoubleJones.Space.neg ∉ S₁ w ∧ DoubleJones.Space.pos ∉ S₁ w := by
    dsimp [S₁]
    split_ifs
    · exact ⟨hW₁neg, hW₁pos⟩
    · exact ⟨id, id⟩
  have hS₂_ends (w : Node B) : DoubleJones.Space.neg ∉ S₂ w ∧ DoubleJones.Space.pos ∉ S₂ w := by
    dsimp [S₂]
    split_ifs
    · exact ⟨hW₂neg, hW₂pos⟩
    · exact ⟨id, id⟩
  have hS₁S₂_disj (w : Node B) : Disjoint (S₁ w) (S₂ w) := by
    refine disjoint_left.mpr fun t ht₁ ht₂ ↦ ?_
    have hw₀ : w = w₀ := by by_contra h; simp [S₁, h] at ht₁
    have hw₁ : w = w₁ := by by_contra h; simp [S₂, h] at ht₂
    have heq : w₁ = w₀ := hw₁.symm.trans hw₀
    subst hw₀
    have h1 : t ∈ W₁ := by simpa [S₁] using ht₁
    have h2 : t ∈ W₂ := by simpa [S₂, hw₁] using ht₂
    simp only [W₂, heq, ↓reduceIte, Set.mem_sdiff] at h2
    exact h2.2 h1
  let Tneg' (w : Node B) : Set Cork := Aneg \ E w
  let Tpos' (w : Node B) : Set Cork := Apos \ E w
  have hTneg_o (w : Node B) : IsOpen (Tneg' w) := hAneg_o.sdiff (hE_clopen w).1
  have hTpos_o (w : Node B) : IsOpen (Tpos' w) := hApos_o.sdiff (hE_clopen w).1
  have hTneg_sub (w : Node B) : closure (Tneg' w) ⊆ closure Aneg := closure_mono sdiff_subset
  have hTpos_sub (w : Node B) : closure (Tpos' w) ⊆ closure Apos := closure_mono sdiff_subset
  have hTneg_E (w : Node B) : Disjoint (E w) (closure (Tneg' w)) :=
    disjoint_compl_right.mono_right
      (closure_minimal (sdiff_subset_compl _ _) (hE_clopen w).2.isClosed_compl)
  have hneg_op (w : Node B) :
      DoubleJones.Space.neg ∈ Tneg' w ∧ DoubleJones.Space.pos ∉ Tneg' w :=
    ⟨⟨hneg_mem, fun h ↦ h.elim (hS₁_ends w).1 (hS₂_ends w).1⟩,
      fun h ↦ hneg_cl_disj_pos (subset_closure h.1)⟩
  have hpos_op (w : Node B) :
      DoubleJones.Space.pos ∈ Tpos' w ∧ DoubleJones.Space.neg ∉ Tpos' w :=
    ⟨⟨hpos_mem, fun h ↦ h.elim (hS₁_ends w).2 (hS₂_ends w).2⟩,
      fun h ↦ hpos_cl_disj_neg (subset_closure h.1)⟩
  have hneg_cl (w : Node B) :
      DoubleJones.Space.neg ∈ closure (Tneg' w) ∧ DoubleJones.Space.pos ∉ closure (Tneg' w) :=
    ⟨subset_closure (hneg_op w).1, fun h ↦ hneg_cl_disj_pos (hTneg_sub w h)⟩
  have hpos_cl (w : Node B) :
      DoubleJones.Space.pos ∈ closure (Tpos' w) ∧ DoubleJones.Space.neg ∉ closure (Tpos' w) :=
    ⟨subset_closure (hpos_op w).1, fun h ↦ hpos_cl_disj_neg (hTpos_sub w h)⟩
  let O₁ := grow False ∅ S₁ Tneg' Tpos'
  let F₁ := grow False ∅ S₁ (fun w ↦ closure (Tneg' w)) (fun w ↦ closure (Tpos' w))
  let O₂ := grow False ∅ S₂ Tneg' Tpos'
  let F₂ := grow False ∅ S₂ (fun w ↦ closure (Tneg' w)) (fun w ↦ closure (Tpos' w))
  refine ⟨O₁, O₂, F₁, F₂,
    isOpen_grow hS₁_ends hneg_op hpos_op isOpen_empty (fun w ↦ (hS₁_clopen w).2) hTneg_o hTpos_o,
    isOpen_grow hS₂_ends hneg_op hpos_op isOpen_empty (fun w ↦ (hS₂_clopen w).2) hTneg_o hTpos_o,
    isClosed_grow hS₁_ends hneg_cl hpos_cl isClosed_empty (fun w ↦ (hS₁_clopen w).1)
      (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure),
    isClosed_grow hS₂_ends hneg_cl hpos_cl isClosed_empty (fun w ↦ (hS₂_clopen w).1)
      (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure),
    Reached.corkSeed w₀ k₀ y₀ (by simp [S₁, hpt₁]),
    Reached.corkSeed w₁ k₁ y₁ (by simp [S₂, hpt₂]),
    grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure) (fun _ ↦ subset_closure),
    grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure) (fun _ ↦ subset_closure),
    ?_⟩
  refine disjoint_left.mpr ?_
  refine grow_subset (U := F₂ᶜ) False.elim (fun _ h ↦ False.elim h) ?_ ?_ (fun _ _ _ h _ ↦ h.elim)
  · intro w k y hS hF₂
    cases (show Reached False ∅ S₂ (fun w ↦ closure (Tneg' w))
        (fun w ↦ closure (Tpos' w)) (.node (.child w k y)) from hF₂) with
    | corkSeed _ _ _ hS₂ => exact disjoint_left.mp (hS₁S₂_disj w) hS hS₂
    | childNeg _ _ _ _ ht => exact disjoint_left.mp (hTneg_E w) (Or.inl hS) ht
    | childPos _ _ _ h _ => exact h
  · intro w k y hw ht hF₂
    cases (show Reached False ∅ S₂ (fun w ↦ closure (Tneg' w))
        (fun w ↦ closure (Tpos' w)) (.node (.child w k y)) from hF₂) with
    | corkSeed _ _ _ hS₂ => exact disjoint_left.mp (hTneg_E w) (Or.inr hS₂) ht
    | childNeg _ _ _ hw₂ _ => exact hw hw₂
    | childPos _ _ _ h _ => exact h

/-- Separating `.apex` from a stage-`0` base point by closed neighbourhoods. -/
private theorem sep_apex_base (b : B) :
    ClosedNhdSep (CorkscrewDispersionTree.apex : CorkscrewDispersionTree B) (base b) := by
  obtain ⟨Aneg, Apos, hAneg_o, hApos_o, hneg_mem, hpos_mem, hAdisj⟩ := exists_cork_end_sep
  have hneg_cl_disj_pos : DoubleJones.Space.pos ∉ closure Aneg :=
    fun h ↦ disjoint_left.mp hAdisj h (subset_closure hpos_mem)
  have hpos_cl_disj_neg : DoubleJones.Space.neg ∉ closure Apos :=
    fun h ↦ disjoint_left.mp hAdisj (subset_closure hneg_mem) h
  have hneg_op : DoubleJones.Space.neg ∈ Aneg ∧ DoubleJones.Space.pos ∉ Aneg :=
    ⟨hneg_mem, fun h ↦ hneg_cl_disj_pos (subset_closure h)⟩
  have hpos_op : DoubleJones.Space.pos ∈ Apos ∧ DoubleJones.Space.neg ∉ Apos :=
    ⟨hpos_mem, fun h ↦ hpos_cl_disj_neg (subset_closure h)⟩
  have hneg_cl : DoubleJones.Space.neg ∈ closure Aneg ∧ DoubleJones.Space.pos ∉ closure Aneg :=
    ⟨subset_closure hneg_mem, hneg_cl_disj_pos⟩
  have hpos_cl : DoubleJones.Space.pos ∈ closure Apos ∧ DoubleJones.Space.neg ∉ closure Apos :=
    ⟨subset_closure hpos_mem, hpos_cl_disj_neg⟩
  let O₁ : Set (CorkscrewDispersionTree B) := grow True (∅ : Set B) (fun _ ↦ ∅)
    (fun _ ↦ Aneg) (fun _ ↦ Apos)
  let F₁ : Set (CorkscrewDispersionTree B) := grow True (∅ : Set B) (fun _ ↦ ∅)
    (fun _ ↦ closure Aneg) (fun _ ↦ closure Apos)
  let O₂ : Set (CorkscrewDispersionTree B) := grow False (univ : Set B) (fun _ ↦ ∅)
    (fun _ ↦ Aneg) (fun _ ↦ Apos)
  let F₂ : Set (CorkscrewDispersionTree B) := grow False (univ : Set B) (fun _ ↦ ∅)
    (fun _ ↦ closure Aneg) (fun _ ↦ closure Apos)
  refine ⟨O₁, O₂, F₁, F₂,
    isOpen_grow (fun _ ↦ ⟨id, id⟩) (fun _ ↦ hneg_op) (fun _ ↦ hpos_op) isOpen_empty
      (fun _ ↦ isOpen_empty) (fun _ ↦ hAneg_o) (fun _ ↦ hApos_o),
    isOpen_grow (fun _ ↦ ⟨id, id⟩) (fun _ ↦ hneg_op) (fun _ ↦ hpos_op) isOpen_univ
      (fun _ ↦ isOpen_empty) (fun _ ↦ hAneg_o) (fun _ ↦ hApos_o),
    isClosed_grow (fun _ ↦ ⟨id, id⟩) (fun _ ↦ hneg_cl) (fun _ ↦ hpos_cl) isClosed_empty
      (fun _ ↦ isClosed_empty) (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure),
    isClosed_grow (fun _ ↦ ⟨id, id⟩) (fun _ ↦ hneg_cl) (fun _ ↦ hpos_cl) isClosed_univ
      (fun _ ↦ isClosed_empty) (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure),
    Reached.apexSeed trivial,
    Reached.baseSeed b trivial,
    grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure) (fun _ ↦ subset_closure),
    grow_mono id Subset.rfl (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure) (fun _ ↦ subset_closure),
    ?_⟩
  refine disjoint_right.mpr ?_
  refine grow_subset (U := F₁ᶜ) False.elim ?_ (fun _ _ _ h ↦ False.elim h) ?_
    (fun _ _ _ h _ ↦ h.elim)
  · intro b₀ _ hF₁
    cases (show Reached True ∅ (fun _ ↦ ∅) (fun _ ↦ closure Aneg) (fun _ ↦ closure Apos)
      (base b₀) from hF₁) with
    | baseSeed _ h => exact h
  · intro w k y hw ht hF₁
    cases (show Reached True ∅ (fun _ ↦ ∅) (fun _ ↦ closure Aneg) (fun _ ↦ closure Apos)
        (.node (.child w k y)) from hF₁) with
    | corkSeed _ _ _ h => exact h
    | childNeg _ _ _ hw₁ _ => exact hw hw₁
    | childPos _ _ _ _ ht₁ => exact disjoint_left.mp hAdisj ht ht₁

/-- Any two distinct points of `CorkscrewDispersionTree B` that are not both in stage `0` have open
neighbourhoods with disjoint closed supersets (hence disjoint closures). -/
private theorem exists_closed_nhds_sep_non_base {x y : CorkscrewDispersionTree B} (hxy : x ≠ y)
    (hnb : ¬∃ b₁ b₂ : B, x = base b₁ ∧ y = base b₂) : ClosedNhdSep x y := by
  cases x with
  | apex =>
    cases y with
    | apex => exact (hxy rfl).elim
    | node u =>
      cases u with
      | base b => exact sep_apex_base b
      | child w₀ k₀ y₀ => exact (sep_child_apex w₀ k₀ y₀).symm
  | node u =>
    cases u with
    | base b₁ =>
      cases y with
      | apex => exact (sep_apex_base b₁).symm
      | node v =>
        cases v with
        | base b₂ => exact (hnb ⟨b₁, b₂, rfl, rfl⟩).elim
        | child w₀ k₀ y₀ => exact (sep_child_base w₀ k₀ y₀ b₁).symm
    | child w₀ k₀ y₀ =>
      cases y with
      | apex => exact sep_child_apex w₀ k₀ y₀
      | node v =>
        cases v with
        | base b => exact sep_child_base w₀ k₀ y₀ b
        | child w₁ k₁ y₁ => exact sep_child_child w₀ k₀ y₀ w₁ k₁ y₁ hxy

/-- If `B` is Hausdorff, then `CorkscrewDispersionTree B` is Hausdorff. -/
theorem t2Space_of_t2Space [T2Space B] : T2Space (CorkscrewDispersionTree B) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hbase : ∃ b₁ b₂ : B, x = base b₁ ∧ y = base b₂
  · obtain ⟨b₁, b₂, rfl, rfl⟩ := hbase
    have hb : b₁ ≠ b₂ := fun h ↦ hxy (congrArg base h)
    obtain ⟨U, V, hU, hV, hb₁, hb₂, hUV⟩ := t2_separation hb
    refine ⟨baseHull U, baseHull V, isOpen_baseHull hU, isOpen_baseHull hV, hb₁, hb₂, ?_⟩
    refine disjoint_left.mpr fun z hzU hzV ↦ ?_
    cases z with
    | apex => exact hzU
    | node w => exact disjoint_left.mp hUV hzU hzV
  · obtain ⟨O₁, O₂, F₁, F₂, hO₁, hO₂, -, -, hx₁, hy₂, hs₁, hs₂, hd⟩ :=
      exists_closed_nhds_sep_non_base hxy hbase
    exact ⟨O₁, O₂, hO₁, hO₂, hx₁, hy₂, hd.mono hs₁ hs₂⟩

/-- If `B` is Urysohn, then `CorkscrewDispersionTree B` is Urysohn. -/
theorem t25Space_of_t25Space [T25Space B] : T25Space (CorkscrewDispersionTree B) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hbase : ∃ b₁ b₂ : B, x = base b₁ ∧ y = base b₂
  · obtain ⟨b₁, b₂, rfl, rfl⟩ := hbase
    have hb : b₁ ≠ b₂ := fun h ↦ hxy (congrArg base h)
    obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure hb
    obtain ⟨U₀, hU₀U, hU₀o, hb₁⟩ := mem_nhds_iff.mp hU
    obtain ⟨V₀, hV₀V, hV₀o, hb₂⟩ := mem_nhds_iff.mp hV
    obtain ⟨Aneg, Apos, hAneg_o, hApos_o, hneg_mem, hpos_mem, hAdisj⟩ := exists_cork_end_sep
    have hneg_cl_disj_pos : DoubleJones.Space.pos ∉ closure Aneg :=
      fun h ↦ disjoint_left.mp hAdisj h (subset_closure hpos_mem)
    have hpos_cl_disj_neg : DoubleJones.Space.neg ∉ closure Apos :=
      fun h ↦ disjoint_left.mp hAdisj (subset_closure hneg_mem) h
    have hneg_op : DoubleJones.Space.neg ∈ Aneg ∧ DoubleJones.Space.pos ∉ Aneg :=
      ⟨hneg_mem, fun h ↦ hneg_cl_disj_pos (subset_closure h)⟩
    have hpos_op : DoubleJones.Space.pos ∈ Apos ∧ DoubleJones.Space.neg ∉ Apos :=
      ⟨hpos_mem, fun h ↦ hpos_cl_disj_neg (subset_closure h)⟩
    have hneg_cl :
        DoubleJones.Space.neg ∈ closure Aneg ∧ DoubleJones.Space.pos ∉ closure Aneg :=
      ⟨subset_closure hneg_mem, hneg_cl_disj_pos⟩
    have hpos_cl :
        DoubleJones.Space.pos ∈ closure Apos ∧ DoubleJones.Space.neg ∉ closure Apos :=
      ⟨subset_closure hpos_mem, hpos_cl_disj_neg⟩
    let O₁ := grow False U₀ (fun _ ↦ ∅) (fun _ ↦ Aneg) (fun _ ↦ Apos)
    let F₁ := grow False (closure U₀) (fun _ ↦ ∅) (fun _ ↦ closure Aneg) (fun _ ↦ closure Apos)
    let O₂ := grow False V₀ (fun _ ↦ ∅) (fun _ ↦ Aneg) (fun _ ↦ Apos)
    let F₂ := grow False (closure V₀) (fun _ ↦ ∅) (fun _ ↦ closure Aneg) (fun _ ↦ closure Apos)
    have hO₁ : IsOpen O₁ := isOpen_grow (fun _ ↦ ⟨id, id⟩) (fun _ ↦ hneg_op) (fun _ ↦ hpos_op)
      hU₀o (fun _ ↦ isOpen_empty) (fun _ ↦ hAneg_o) (fun _ ↦ hApos_o)
    have hO₂ : IsOpen O₂ := isOpen_grow (fun _ ↦ ⟨id, id⟩) (fun _ ↦ hneg_op) (fun _ ↦ hpos_op)
      hV₀o (fun _ ↦ isOpen_empty) (fun _ ↦ hAneg_o) (fun _ ↦ hApos_o)
    have hF₁ : IsClosed F₁ := isClosed_grow (fun _ ↦ ⟨id, id⟩) (fun _ ↦ hneg_cl) (fun _ ↦ hpos_cl)
      isClosed_closure (fun _ ↦ isClosed_empty) (fun _ ↦ isClosed_closure)
      (fun _ ↦ isClosed_closure)
    have hF₂ : IsClosed F₂ := isClosed_grow (fun _ ↦ ⟨id, id⟩) (fun _ ↦ hneg_cl) (fun _ ↦ hpos_cl)
      isClosed_closure (fun _ ↦ isClosed_empty) (fun _ ↦ isClosed_closure)
      (fun _ ↦ isClosed_closure)
    have hsub₁ : closure O₁ ⊆ F₁ := closure_minimal
      (grow_mono id subset_closure (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure)
        (fun _ ↦ subset_closure)) hF₁
    have hsub₂ : closure O₂ ⊆ F₂ := closure_minimal
      (grow_mono id subset_closure (fun _ ↦ Subset.rfl) (fun _ ↦ subset_closure)
        (fun _ ↦ subset_closure)) hF₂
    have hdF : Disjoint F₁ F₂ := by
      refine disjoint_left.mpr fun z hz₁ hz₂ ↦ ?_
      have h1 := root_mem_of_mem_grow_base hz₁
      have h2 := root_mem_of_mem_grow_base hz₂
      cases z with
      | apex => exact h1
      | node w => exact disjoint_left.mp hUV (closure_mono hU₀U h1) (closure_mono hV₀V h2)
    exact Filter.disjoint_iff.mpr ⟨closure O₁,
      Filter.mem_lift' (hO₁.mem_nhds (Reached.baseSeed b₁ hb₁)),
      closure O₂,
      Filter.mem_lift' (hO₂.mem_nhds (Reached.baseSeed b₂ hb₂)),
      hdF.mono hsub₁ hsub₂⟩
  · obtain ⟨O₁, O₂, F₁, F₂, hO₁, hO₂, hF₁, hF₂, hx₁, hy₂, hs₁, hs₂, hd⟩ :=
      exists_closed_nhds_sep_non_base hxy hbase
    exact Filter.disjoint_iff.mpr ⟨closure O₁,
      Filter.mem_lift' (hO₁.mem_nhds hx₁),
      closure O₂,
      Filter.mem_lift' (hO₂.mem_nhds hy₂),
      hd.mono (closure_minimal hs₁ hF₁) (closure_minimal hs₂ hF₂)⟩

/-! ### Hereditary separation-failure transfers -/

/-- Failure of Hausdorffness passes from `B` to `CorkscrewDispersionTree B`. -/
theorem not_t2Space_of_not (hB : ¬T2Space B) : ¬T2Space (CorkscrewDispersionTree B) := fun _ ↦
  hB (T2Space.of_injective_continuous (f := base (B := B)) base_injective continuous_base)

/-- Failure of Urysohn separation passes from `B` to `CorkscrewDispersionTree B`. -/
theorem not_t25Space_of_not (hB : ¬T25Space B) : ¬T25Space (CorkscrewDispersionTree B) := fun _ ↦
  hB (t25Space_of_injective_continuous (f := base (B := B)) base_injective continuous_base)

/-- Failure of regularity passes from `B` to `CorkscrewDispersionTree B`. -/
theorem not_regularSpace_of_not (hB : ¬RegularSpace B) :
    ¬RegularSpace (CorkscrewDispersionTree B) := fun _ ↦
  hB isClosedEmbedding_base.isInducing.regularSpace

end Tree

end S1ClusterCTree

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CountableClopenComponents
section _Consolidated_012

/-!
# Components under a countable group with open orbits

An orbit has a minimal nonempty clopen subset by countability and compactness
for clopen covers. Homogeneity then gives a clopen neighbourhood that is
connected at each point. Another clopen cover argument yields finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X] [CountableHomeomorphismGroup X]

private theorem exists_connected_clopen [HomogeneousSpace X] [Nonempty X] :
    ∃ U : Set X, IsClopen U ∧ IsConnected U := by
  classical
  by_contra! h
  have := homogeneous_countableHomeo_countable (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let C := {U : Set X // IsClopen U ∧ U.Nonempty}
  have step (n : ℕ) (U : C) : ∃ V : C, V.val ⊆ U.val ∧ e n ∉ V.val := by
    obtain ⟨a, b, ha, hb, hna, hnb, hd, hab⟩ := U.property.1.not_isPreconnected_iff.mp
      (fun hp ↦ h U.val U.property.1 ⟨U.property.2, hp⟩)
    by_cases hx : e n ∈ a
    · exact ⟨⟨b, hb, hnb⟩, hab.symm ▸ subset_union_right, disjoint_left.mp hd hx⟩
    exact ⟨⟨a, ha, hna⟩, hab.symm ▸ subset_union_left, hx⟩
  choose nextStep hs hm using step
  let U : ℕ → C := Nat.rec ⟨univ, isClopen_univ, univ_nonempty⟩ nextStep
  have hu : Antitone (fun n ↦ (U n).val) := antitone_nat_of_succ_le fun n ↦ hs n (U n)
  choose r hr using he
  obtain ⟨t, ht⟩ := finite_clopen_subcover (fun x ↦ (U (r x + 1)).valᶜ)
    (fun x ↦ (U (r x + 1)).property.1.compl)
    (fun x hx ↦ hm (r x) (U (r x)) (mem_of_eq_of_mem (hr x) hx))
  obtain ⟨x, hx⟩ := (U (t.sup (fun z ↦ r z + 1))).property.2
  obtain ⟨z, hz, hn⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  exact hn (hu (Finset.le_sup (f := fun z ↦ r z + 1) hz) hx)

private theorem component_clopen [HomogeneousSpace X] (x : X) :
    IsClopen (connectedComponent x) := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨U, hu, hc⟩ := exists_connected_clopen (X := X)
  obtain ⟨y, hy⟩ := hc.nonempty
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out y x
  have he : IsClopen (e '' U) := ⟨e.isClosedMap _ hu.isClosed, e.isOpenMap _ hu.isOpen⟩
  have hx := mem_image_of_mem e hy
  have eq := Subset.antisymm (he.connectedComponent_subset hx)
    ((hc.image e e.continuous.continuousOn).subset_connectedComponent hx)
  rwa [eq]

variable [OpenOrbitsSpace X]

private theorem orbit_components (p : X) :
    (connectedComponent '' orbit p).Finite ∧ ∀ y ∈ orbit p, IsClopen (connectedComponent y) := by
  have ho : IsClopen (orbit p) :=
    CdhOrbits.isClopen_of_invariant (fun e _ ↦ (map_mem_orbit_iff e).symm)
  have := countableHomeo_of_isClopen ho
  have := CdhOrbits.homogeneous_orbit p
  have h (x : orbit p) : IsOpen (Subtype.val '' connectedComponent x) :=
    ho.isOpen.isOpenMap_subtypeVal _ (component_clopen x).isOpen
  have hs (x : orbit p) : Subtype.val '' connectedComponent x ⊆ connectedComponent x.val :=
    continuous_subtypeVal.image_connectedComponent_subset x
  constructor
  · obtain ⟨s, hs'⟩ := finite_clopen_subcover connectedComponent
      (component_clopen (X := orbit p)) (fun _ ↦ mem_connectedComponent)
    refine (s.finite_toSet.image (fun x ↦ connectedComponent x.val)).subset ?_
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (hs' (mem_univ (⟨y, hy⟩ : orbit p)))
    exact ⟨x, hx, connectedComponent_eq (hs x (mem_image_of_mem _ hyx))⟩
  intro y hy
  refine ⟨isClosed_connectedComponent, isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_⟩
  let w : orbit p := ⟨z, ho.connectedComponent_subset hy hz⟩
  rw [connectedComponent_eq hz]
  exact ⟨_, hs w, h w, mem_image_of_mem _ (mem_connectedComponent (x := w))⟩

/-- A countable homeomorphism group with open orbits gives finitely many clopen components. -/
theorem finite_clopen_components_of_countableHomeo_openOrbits :
    (range (connectedComponent : X → Set X)).Finite ∧
      ∀ x : X, IsClopen (connectedComponent x) := by
  obtain ⟨s, hs, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (finitelyManyOrbits_of_countableHomeo_openOrbits (X := X))
  refine ⟨(hs.biUnion (fun p _ ↦ (orbit_components p).1)).subset ?_,
    fun x ↦ (orbit_components x).2 x (mem_orbit_self x)⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨p, hp, hx⟩ := hcov x
  exact mem_iUnion₂.mpr ⟨p, hp, mem_image_of_mem _ hx⟩

/-- A totally disconnected space with countable homeomorphism group and open orbits is finite. -/
theorem finite_of_countableHomeo_openOrbits_totallyDisconnected [TotallyDisconnectedSpace X] :
    Finite X := by
  have : DiscreteTopology X := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    rw [← connectedComponent_eq_singleton]
    exact (finite_clopen_components_of_countableHomeo_openOrbits.2 x).isOpen
  exact discrete_countableHomeo_finite

end TopologyByExample.HomeoGroups

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.Dendrites
section _Consolidated_013

/-!
# Dendrites and monotone inverse limits

For Peano continua, containing no simple closed curve is equivalent to
hereditary unicoherence. The forward implication is proved through uniqueness
of arcs and connected components of punctured open sets. Consequently inverse
limits of dendrites with monotone bonding maps are dendrites, whether or not
the bonding maps are onto.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Connected subsets contain the arc between any two of their points when the ambient space
is locally path connected and contains no simple closed curve. -/
theorem NoSimpleClosedCurve.arc_subset_of_isPreconnected {X : Type*} [TopologicalSpace X]
    [T2Space X] [LocallyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)
    {S : Set X} (hS : IsPreconnected S) {a b : X} (ha : a ∈ S) (hb : b ∈ S)
    (p : Path a b) (hp : Function.Injective p) : range p ⊆ S := by
  have hab : a ≠ b := by
    intro he
    have he' := hp (p.source.trans (he.trans p.target.symm))
    exact zero_ne_one he'
  intro z hz
  by_contra hzS
  have hsub : S ⊆ ({z} : Set X)ᶜ := by
    intro y hy he
    exact hzS ((mem_singleton_iff.mp he) ▸ hy)
  let K := connectedComponentIn ({z}ᶜ) a
  have hSK : S ⊆ K := hS.subset_connectedComponentIn ha hsub
  have hKo : IsOpen K := isClosed_singleton.isOpen_compl.connectedComponentIn
  have hKconn : IsConnected K := isConnected_connectedComponentIn_iff.mpr (hsub ha)
  obtain ⟨q, hq⟩ := (hKo.isConnected_iff_isPathConnected.mp hKconn).joinedIn
    a (hSK ha) b (hSK hb)
  obtain ⟨r, hr, hrq⟩ := PathLoopErasure.path_contains_injective q hab
  have hzr : z ∈ range r := (hX.range_eq p r hp hr) ▸ hz
  obtain ⟨t, ht⟩ := hrq hzr
  have hzK : z ∈ K := ht ▸ hq t
  exact (connectedComponentIn_subset ({z}ᶜ) a hzK) (mem_singleton z)

/-- In a locally path connected arc-connected space without simple closed curves,
intersections of arbitrary connected subsets are connected. -/
theorem NoSimpleClosedCurve.isPreconnected_inter {X : Type*} [TopologicalSpace X]
    [T2Space X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
    (hX : NoSimpleClosedCurve X) {A B : Set X} (hA : IsPreconnected A)
    (hB : IsPreconnected B) : IsPreconnected (A ∩ B) := by
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  by_cases hxy : x = y
  · subst y
    exact ⟨{x}, singleton_subset_iff.mpr hx, mem_singleton x, mem_singleton x,
      isPreconnected_singleton⟩
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
    exact ⟨range p, subset_inter
      (hX.arc_subset_of_isPreconnected hA hx.1 hy.1 p hp)
      (hX.arc_subset_of_isPreconnected hB hx.2 hy.2 p hp),
      p.source_mem_range, p.target_mem_range, isPreconnected_range p.continuous⟩

/-- A Peano continuum without simple closed curves is hereditarily unicoherent. -/
theorem NoSimpleClosedCurve.hereditarilyUnicoherentSpace {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X]
    (hX : NoSimpleClosedCurve X) : HereditarilyUnicoherentSpace X := by
  let := metrizableSpaceMetric X
  let : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  let : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  intro A B _ hA _ hB
  exact hX.isPreconnected_inter hA hB

/-- For compact connected metrizable locally connected spaces, HUC means no simple closed curve. -/
theorem hereditarilyUnicoherentSpace_iff_noSimpleClosedCurve {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X] :
    HereditarilyUnicoherentSpace X ↔ NoSimpleClosedCurve X :=
  ⟨HereditarilyUnicoherentSpace.noSimpleClosedCurve,
    NoSimpleClosedCurve.hereditarilyUnicoherentSpace⟩

/-- A dendrite is a Peano continuum containing no simple closed curve; a singleton is allowed. -/
def DendriteSpace (X : Type*) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ MetrizableSpace X ∧ ConnectedSpace X ∧
    LocallyConnectedSpace X ∧ NoSimpleClosedCurve X

/-- Subcontinua of dendrites are dendrites. -/
theorem DendriteSpace.subcontinuum {X : Type*} [TopologicalSpace X] (hX : DendriteSpace X)
    {K : Set X} (hKc : IsCompact K) (hK : IsConnected K) : DendriteSpace K := by
  rcases hX with ⟨hcomp, hmetric, hconn, hlc, hcircle⟩
  let := hcomp
  let := hmetric
  let := hconn
  let := hlc
  have hH := hcircle.hereditarilyUnicoherentSpace
  exact ⟨isCompact_iff_compactSpace.mp hKc, inferInstance,
    isConnected_iff_connectedSpace.mp hK, hH.locallyConnectedSpace_subtype hKc hK.isPreconnected,
    (hH.subtype K).noSimpleClosedCurve⟩

/-- Inverse limits of dendrites with monotone bonding maps are dendrites,
without onto assumptions. -/
theorem SequentialInverseLimit.dendriteSpace {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    (f : ∀ n, C(X (n + 1), X n)) (hX : ∀ n, DendriteSpace (X n))
    (hconn : ∀ n, HasConnectedFibers (f n)) : DendriteSpace (SequentialInverseLimit.Limit f) := by
  let : ∀ n, CompactSpace (X n) := fun n ↦ (hX n).1
  let : ∀ n, MetrizableSpace (X n) := fun n ↦ (hX n).2.1
  let : ∀ n, ConnectedSpace (X n) := fun n ↦ (hX n).2.2.1
  let : ∀ n, LocallyConnectedSpace (X n) := fun n ↦ (hX n).2.2.2.1
  have hH : ∀ n, HereditarilyUnicoherentSpace (X n) := fun n ↦
    (hX n).2.2.2.2.hereditarilyUnicoherentSpace
  exact ⟨inferInstance, inferInstance, inferInstance,
    SequentialInverseLimit.locallyConnectedSpace_of_monotone_nononto f hH hconn,
    (SequentialInverseLimit.hereditarilyUnicoherentSpace f hH).noSimpleClosedCurve⟩

end TopologyByExample

end
end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.DendriteArcs
section _Consolidated_014

/-!
# Intrinsic arcs and first-point gates in dendrites

The intersection of all connected sets containing two points is their
unique arc, with a singleton allowed when the endpoints coincide. These
intrinsic arcs give actual first-point gates onto a compact connected
subset, before continuity and finite-tree approximation are considered.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- The connected hull of two points, intrinsically specified without a parametrization. -/
def arcHull (a b : X) : Set X := ⋂₀ {S : Set X | IsPreconnected S ∧ a ∈ S ∧ b ∈ S}

/-- The first endpoint belongs to its intrinsic arc hull. -/
theorem left_mem_arcHull (a b : X) : a ∈ arcHull a b :=
  mem_sInter.mpr fun _ h ↦ h.2.1

/-- The second endpoint belongs to its intrinsic arc hull. -/
theorem right_mem_arcHull (a b : X) : b ∈ arcHull a b :=
  mem_sInter.mpr fun _ h ↦ h.2.2

/-- Every connected set containing the endpoints contains their intrinsic arc hull. -/
theorem arcHull_subset {a b : X} {S : Set X} (hS : IsPreconnected S) (ha : a ∈ S)
    (hb : b ∈ S) : arcHull a b ⊆ S := sInter_subset_of_mem ⟨hS, ha, hb⟩

/-- An intrinsic arc with equal endpoints is a singleton. -/
theorem arcHull_self (a : X) : arcHull a a = {a} :=
  (arcHull_subset isPreconnected_singleton rfl rfl).antisymm
    (singleton_subset_iff.mpr (left_mem_arcHull a a))

/-- Intrinsic arcs are symmetric in their endpoints. -/
theorem arcHull_comm (a b : X) : arcHull a b = arcHull b a := by
  unfold arcHull
  congr 1
  ext S
  simp only [mem_ofPred_eq, and_comm]

variable [T2Space X] [LocallyPathConnectedSpace X]

/-- In a space without circles, the range of an arc is the intrinsic hull of its endpoints. -/
theorem range_eq_arcHull (hX : NoSimpleClosedCurve X) {a b : X} (p : Path a b)
    (hp : Function.Injective p) : range p = arcHull a b := by
  apply Subset.antisymm
  · intro z hz
    apply mem_sInter.mpr
    intro S hS
    exact hX.arc_subset_of_isPreconnected hS.1 hS.2.1 hS.2.2 p hp hz
  · exact arcHull_subset (isPreconnected_range p.continuous) p.source_mem_range p.target_mem_range

variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)

include hX in
/-- Intrinsic arcs are compact. -/
theorem isCompact_arcHull (a b : X) : IsCompact (arcHull a b) := by
  by_cases hab : a = b
  · subst b
    rw [arcHull_self]
    exact isCompact_singleton
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hab
    rw [← range_eq_arcHull hX p hp]
    exact isCompact_range p.continuous

include hX in
/-- Intrinsic arcs are connected, including singleton arcs. -/
theorem isPreconnected_arcHull (a b : X) : IsPreconnected (arcHull a b) := by
  by_cases hab : a = b
  · subst b
    rw [arcHull_self]
    exact isPreconnected_singleton
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hab
    rw [← range_eq_arcHull hX p hp]
    exact isPreconnected_range p.continuous

include hX in
/-- The arc from the first to the third point lies in the two arcs through the middle point. -/
theorem arcHull_triangle_subset (a b c : X) : arcHull a c ⊆ arcHull a b ∪ arcHull b c :=
  arcHull_subset ((isPreconnected_arcHull hX a b).union b (right_mem_arcHull a b)
    (left_mem_arcHull b c) (isPreconnected_arcHull hX b c))
    (Or.inl (left_mem_arcHull a b)) (Or.inr (right_mem_arcHull b c))

include hX in
/-- Intrinsic arcs between points of an arc stay in that arc. -/
theorem arcHull_subset_arcHull {a b x y : X} (hx : x ∈ arcHull a b) (hy : y ∈ arcHull a b) :
    arcHull x y ⊆ arcHull a b := arcHull_subset (isPreconnected_arcHull hX a b) hx hy

/-- A gate is the sole point of a target set on the arc from the starting point to it. -/
def IsGate (K : Set X) (x p : X) : Prop := p ∈ K ∧ arcHull x p ∩ K = {p}

omit [T2Space X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- A point already in the target set is its own gate. -/
theorem isGate_self {K : Set X} {x : X} (hx : x ∈ K) : IsGate K x x := by
  refine ⟨hx, ?_⟩
  rw [arcHull_self, singleton_inter_of_mem hx]

include hX in
/-- Connected target sets have at most one gate from a given point. -/
theorem IsGate.unique {K : Set X} (hK : IsPreconnected K) {x p q : X}
    (hp : IsGate K x p) (hq : IsGate K x q) : p = q := by
  have hKsub : arcHull p q ⊆ K := arcHull_subset hK hp.1 hq.1
  have hpair : arcHull p q ⊆ {p, q} := by
    intro z hz
    have htri := arcHull_triangle_subset hX p x q hz
    rcases htri with hzp | hzq
    · rw [arcHull_comm p x] at hzp
      have he : z = p := mem_singleton_iff.mp (hp.2 ▸ ⟨hzp, hKsub hz⟩)
      simp [he]
    · have he : z = q := mem_singleton_iff.mp (hq.2 ▸ ⟨hzq, hKsub hz⟩)
      simp [he]
  have hfinite := ((finite_singleton q).insert p).subset hpair
  have hsub := (isPreconnected_arcHull hX p q).isDiscrete_iff_subsingleton.mp hfinite.isDiscrete
  exact hsub (left_mem_arcHull p q) (right_mem_arcHull p q)

omit [T2Space X] [LocallyPathConnectedSpace X] in
/-- Every nonempty closed target set has a first gate along an arc to it. -/
theorem exists_gate {K : Set X} (hK : IsClosed K) (hne : K.Nonempty) (x : X) :
    ∃ p, IsGate K x p := by
  by_cases hx : x ∈ K
  · exact ⟨x, isGate_self hx⟩
  obtain ⟨y, hy⟩ := hne
  have hxy : x ≠ y := fun he ↦ hx (he ▸ hy)
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  let T : Set I := γ ⁻¹' K
  have hTc : IsCompact T := (hK.preimage γ.continuous).isCompact
  have hTne : T.Nonempty := ⟨1, by simpa [T] using hy⟩
  obtain ⟨t, ht⟩ := hTc.exists_isLeast hTne
  have hfirst : γ t ∈ K := ht.1
  have hprefix : arcHull x (γ t) ⊆ γ '' Icc 0 t :=
    arcHull_subset (isPreconnected_Icc.image γ γ.continuous.continuousOn)
      ⟨0, ⟨le_rfl, bot_le⟩, γ.source⟩ ⟨t, ⟨bot_le, le_rfl⟩, rfl⟩
  refine ⟨γ t, hfirst, Subset.antisymm ?_ ?_⟩
  · rintro z ⟨hz, hzK⟩
    obtain ⟨u, hu, rfl⟩ := hprefix hz
    have htu : t ≤ u := ht.2 hzK
    exact mem_singleton_iff.mpr (congrArg γ (le_antisymm hu.2 htu))
  · exact singleton_subset_iff.mpr ⟨right_mem_arcHull x (γ t), hfirst⟩

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.DendriteRetractions
section _Consolidated_015

/-!
# Actual first-point retractions

The first-point gate to a closed connected set lies on every arc from the
starting point to that set. Gates are locally constant off the target and
remain in connected neighbourhoods meeting the target. This proves continuity
of the actual retraction. Its fibres are connected, and retractions onto
nested connected targets commute.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)

include hX in
/-- Any point of an initial gate arc has the same gate. -/
theorem IsGate.of_mem_arcHull {K : Set X} {x p z : X} (hp : IsGate K x p)
    (hz : z ∈ arcHull x p) : IsGate K z p := by
  refine ⟨hp.1, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨right_mem_arcHull z p, hp.1⟩)⟩
  rintro w ⟨hw, hwK⟩
  have hm : w ∈ arcHull x p ∩ K :=
    ⟨arcHull_subset_arcHull hX hz (right_mem_arcHull x p) hw, hwK⟩
  rwa [hp.2] at hm

/-- Choose the actual first-point gate to a nonempty closed set. -/
def gateMap (K : Set X) (hK : IsClosed K) (hne : K.Nonempty) (x : X) : X :=
  (exists_gate hK hne x).choose

omit [T2Space X] [LocallyPathConnectedSpace X] in
/-- The chosen point satisfies the full gate condition. -/
theorem gateMap_isGate {K : Set X} (hK : IsClosed K) (hne : K.Nonempty) (x : X) :
    IsGate K x (gateMap K hK hne x) := (exists_gate hK hne x).choose_spec

include hX in
/-- Uniqueness identifies the chosen gate with any other gate. -/
theorem gateMap_eq_of_gate {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) {x p : X} (hp : IsGate K x p) : gateMap K hK hne x = p :=
  IsGate.unique hX hconn (gateMap_isGate hK hne x) hp

include hX in
/-- The first-point map fixes every point of its target. -/
theorem gateMap_eq_self {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) {x : X} (hx : x ∈ K) : gateMap K hK hne x = x :=
  gateMap_eq_of_gate hX hK hne hconn (isGate_self hx)

include hX in
/-- The gate lies on every arc from the starting point to the target. -/
theorem gateMap_mem_arcHull {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) (x : X) {y : X} (hy : y ∈ K) :
    gateMap K hK hne x ∈ arcHull x y := by
  obtain ⟨q, hq⟩ := exists_gate (hK.inter (isCompact_arcHull hX x y).isClosed)
    ⟨y, hy, right_mem_arcHull x y⟩ x
  have hsub : arcHull x q ⊆ arcHull x y :=
    arcHull_subset_arcHull hX (left_mem_arcHull x y) hq.1.2
  have hqK : IsGate K x q := by
    refine ⟨hq.1.1, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨right_mem_arcHull x q, hq.1.1⟩)⟩
    rintro z ⟨hz, hzK⟩
    exact hq.2 ▸ ⟨hz, hzK, hsub hz⟩
  rw [gateMap_eq_of_gate hX hK hne hconn hqK]
  exact hq.1.2

include hX in
/-- The first-point map is constant on each connected subset disjoint from its target. -/
theorem gateMap_eq_on_connected_compl {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) {S : Set X} (hS : IsPreconnected S) (hSK : S ⊆ Kᶜ)
    {x z : X} (hx : x ∈ S) (hz : z ∈ S) : gateMap K hK hne x = gateMap K hK hne z := by
  let p := gateMap K hK hne z
  have hp := gateMap_isGate hK hne z
  apply gateMap_eq_of_gate hX hK hne hconn
  refine ⟨hp.1, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨right_mem_arcHull x p, hp.1⟩)⟩
  rintro w ⟨hw, hwK⟩
  rcases arcHull_triangle_subset hX x z p hw with hw | hw
  · exact False.elim ((hSK (arcHull_subset hS hx hz hw)) hwK)
  · exact hp.2 ▸ ⟨hw, hwK⟩

include hX in
/-- The actual first-point map is continuous. -/
theorem continuous_gateMap {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) : Continuous (gateMap K hK hne) := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : x ∈ K
  · change Filter.Tendsto (gateMap K hK hne) (𝓝 x) (𝓝 (gateMap K hK hne x))
    rw [gateMap_eq_self hX hK hne hconn hx]
    apply Filter.tendsto_def.mpr
    intro V hV
    obtain ⟨U, hUV, hUo, hxU, hUc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace X) x V hV
    apply Filter.mem_of_superset (hUo.mem_nhds hxU)
    intro z hz
    exact hUV (arcHull_subset hUc.isPreconnected hz hxU
      (gateMap_mem_arcHull hX hK hne hconn z hx))
  · obtain ⟨U, hUK, hUo, hxU, hUc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace X) x Kᶜ (hK.isOpen_compl.mem_nhds hx)
    apply (continuousAt_const (y := gateMap K hK hne x)).congr_of_eventuallyEq
    filter_upwards [hUo.mem_nhds hxU] with z hz
    exact gateMap_eq_on_connected_compl hX hK hne hconn hUc.isPreconnected hUK hz hxU

/-- The actual continuous retraction onto a nonempty closed connected target. -/
def firstPointRetraction (K : Set X) (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) : C(X, K) :=
  ⟨fun x ↦ ⟨gateMap K hK hne x, (gateMap_isGate hK hne x).1⟩,
    (continuous_gateMap hX hK hne hconn).subtype_mk _⟩

/-- The bundled first-point retraction fixes the target pointwise. -/
theorem firstPointRetraction_apply {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) (x : K) : firstPointRetraction hX K hK hne hconn x.val = x :=
  Subtype.ext (gateMap_eq_self hX hK hne hconn x.property)

/-- The first-point retraction is onto its target. -/
theorem surjective_firstPointRetraction {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) : Function.Surjective (firstPointRetraction hX K hK hne hconn) :=
  fun x ↦ ⟨x.val, firstPointRetraction_apply hX hK hne hconn x⟩

include hX in
/-- Every gate fibre is connected. -/
theorem hasConnectedFibers_gateMap {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) : HasConnectedFibers (gateMap K hK hne) := by
  intro p
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  have hpX : IsGate K x p := hx ▸ gateMap_isGate hK hne x
  have hpY : IsGate K y p := hy ▸ gateMap_isGate hK hne y
  refine ⟨arcHull x p ∪ arcHull y p, ?_, Or.inl (left_mem_arcHull x p),
    Or.inr (left_mem_arcHull y p), ?_⟩
  · rintro z (hz | hz)
    · exact gateMap_eq_of_gate hX hK hne hconn (IsGate.of_mem_arcHull hX hpX hz)
    · exact gateMap_eq_of_gate hX hK hne hconn (IsGate.of_mem_arcHull hX hpY hz)
  · exact (isPreconnected_arcHull hX x p).union p (right_mem_arcHull x p)
      (right_mem_arcHull y p) (isPreconnected_arcHull hX y p)

include hX in
/-- First-point maps onto nested connected targets commute. -/
theorem gateMap_comp_of_subset {K L : Set X} (hK : IsClosed K) (hKn : K.Nonempty)
    (hKc : IsPreconnected K) (hL : IsClosed L) (hLn : L.Nonempty) (hLc : IsPreconnected L)
    (hKL : K ⊆ L) (x : X) :
    gateMap K hK hKn (gateMap L hL hLn x) = gateMap K hK hKn x := by
  have hp := gateMap_isGate hK hKn x
  have hz := gateMap_mem_arcHull hX hL hLn hLc x (hKL hp.1)
  exact gateMap_eq_of_gate hX hK hKn hKc (IsGate.of_mem_arcHull hX hp hz)

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.DendriteFiniteTrees
section _Consolidated_016

/-!
# Finite arc hulls and uniform first-point approximation

Joining finitely many points to a fixed root gives a compact connected finite
union of arcs. First-point retractions onto these hulls approximate the identity
uniformly as the chosen finite sets become dense. Adding one new endpoint adds
exactly the arc between that endpoint and its first point on the old hull.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- The finite arc hull rooted at a point, including the root for an empty set of endpoints. -/
def finiteArcHull (a : X) (F : Finset X) : Set X := {a} ∪ ⋃ x ∈ F, arcHull a x

/-- The root belongs to every finite arc hull. -/
theorem root_mem_finiteArcHull (a : X) (F : Finset X) : a ∈ finiteArcHull a F := Or.inl rfl

/-- Each chosen endpoint belongs to the finite arc hull. -/
theorem mem_finiteArcHull {a x : X} {F : Finset X} (hx : x ∈ F) :
    x ∈ finiteArcHull a F := Or.inr (mem_iUnion.mpr ⟨x,
      mem_iUnion.mpr ⟨hx, right_mem_arcHull a x⟩⟩)

/-- The finite hull with no chosen endpoints is the root alone. -/
theorem finiteArcHull_empty (a : X) : finiteArcHull a ∅ = {a} := by
  simp [finiteArcHull]

/-- Adding an endpoint adds its arc from the root. -/
theorem finiteArcHull_insert [DecidableEq X] (a b : X) (F : Finset X) :
    finiteArcHull a (insert b F) = arcHull a b ∪ finiteArcHull a F := by
  ext x
  simp only [finiteArcHull, mem_union, mem_singleton_iff, mem_iUnion,
    Finset.mem_insert]
  aesop

/-- Finite arc hulls increase with their endpoint sets. -/
theorem finiteArcHull_mono (a : X) {F G : Finset X} (hFG : F ⊆ G) :
    finiteArcHull a F ⊆ finiteArcHull a G := by
  rintro x (hx | hx)
  · exact Or.inl hx
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
    exact Or.inr (mem_iUnion₂.mpr ⟨y, hFG hy, hxy⟩)

variable [T2Space X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
variable (hX : NoSimpleClosedCurve X)

include hX in
/-- A finite arc hull is compact. -/
theorem isCompact_finiteArcHull (a : X) (F : Finset X) : IsCompact (finiteArcHull a F) := by
  classical
  induction F using Finset.induction_on with
  | empty => rw [finiteArcHull_empty]; exact isCompact_singleton
  | @insert b F _ ih =>
    rw [finiteArcHull_insert]
    exact (isCompact_arcHull hX a b).union ih

include hX in
/-- A finite arc hull is connected. -/
theorem isPreconnected_finiteArcHull (a : X) (F : Finset X) :
    IsPreconnected (finiteArcHull a F) := by
  classical
  induction F using Finset.induction_on with
  | empty => rw [finiteArcHull_empty]; exact isPreconnected_singleton
  | @insert b F _ ih =>
    rw [finiteArcHull_insert]
    exact (isPreconnected_arcHull hX a b).union a (left_mem_arcHull a b)
      (root_mem_finiteArcHull a F) ih

include hX in
/-- Adjoining an arc from a target to a new point adds only the final gate arc. -/
theorem arcHull_union_eq_gateArc_union {K : Set X} (hK : IsClosed K) (hne : K.Nonempty)
    (hconn : IsPreconnected K) {a : X} (ha : a ∈ K) (x : X) :
    arcHull a x ∪ K = arcHull (gateMap K hK hne x) x ∪ K := by
  let p := gateMap K hK hne x
  have hpK := (gateMap_isGate hK hne x).1
  have hp : p ∈ arcHull a x := by
    rw [arcHull_comm]
    exact gateMap_mem_arcHull hX hK hne hconn x ha
  apply Subset.antisymm
  · rintro z (hz | hz)
    · rcases arcHull_triangle_subset hX a p x hz with hz | hz
      · exact Or.inr (arcHull_subset hconn ha hpK hz)
      · exact Or.inl hz
    · exact Or.inr hz
  · rintro z (hz | hz)
    · exact Or.inl (arcHull_subset_arcHull hX hp (right_mem_arcHull a x) hz)
    · exact Or.inr hz

/-- The actual retraction onto a rooted finite arc hull. -/
def finiteTreeRetraction (a : X) (F : Finset X) : C(X, finiteArcHull a F) :=
  firstPointRetraction hX _ (isCompact_finiteArcHull hX a F).isClosed
    ⟨a, root_mem_finiteArcHull a F⟩ (isPreconnected_finiteArcHull hX a F)

/-- Finite-tree retractions fix every point of the finite hull. -/
theorem finiteTreeRetraction_apply (a : X) (F : Finset X) (x : finiteArcHull a F) :
    finiteTreeRetraction hX a F x.val = x := firstPointRetraction_apply hX _ _ _ x

/-- Each finite-tree retraction is onto. -/
theorem surjective_finiteTreeRetraction (a : X) (F : Finset X) :
    Function.Surjective (finiteTreeRetraction hX a F) :=
  surjective_firstPointRetraction hX _ _ _

/-- Finite-tree retractions commute when the endpoint sets are nested. -/
theorem finiteTreeRetraction_comp (a : X) {F G : Finset X} (hFG : F ⊆ G) (x : X) :
    finiteTreeRetraction hX a F (finiteTreeRetraction hX a G x).val =
      finiteTreeRetraction hX a F x := by
  apply Subtype.ext
  exact gateMap_comp_of_subset hX (isCompact_finiteArcHull hX a F).isClosed
    ⟨a, root_mem_finiteArcHull a F⟩ (isPreconnected_finiteArcHull hX a F)
    (isCompact_finiteArcHull hX a G).isClosed ⟨a, root_mem_finiteArcHull a G⟩
    (isPreconnected_finiteArcHull hX a G) (finiteArcHull_mono a hFG) x

end DendriteTheory

namespace DendriteTheory

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)

include hX in
/-- A sufficiently dense target has a uniformly small first-point retraction. -/
theorem exists_small_gate_radius {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ (K : Set X) (hK : IsClosed K) (hne : K.Nonempty),
      IsPreconnected K → (∀ x : X, ∃ y ∈ K, dist x y < δ) →
        ∀ x : X, dist (gateMap K hK hne x) x < ε := by
  obtain ⟨δ, hδ, hsmall⟩ := Peano.exists_uniform_small_paths (X := X) hε
  refine ⟨δ, hδ, ?_⟩
  intro K hK hne hconn hdense x
  obtain ⟨y, hy, hxy⟩ := hdense x
  obtain ⟨p, hp⟩ := hsmall x y hxy
  have hsub : arcHull x y ⊆ range p := arcHull_subset
    (isPreconnected_range p.continuous) p.source_mem_range p.target_mem_range
  obtain ⟨t, ht⟩ := hsub (gateMap_mem_arcHull hX hK hne hconn x hy)
  rw [← ht]
  exact hp t

/-- Finite arc hulls admit first-point retractions arbitrarily close to the identity. -/
theorem exists_finiteTreeRetraction_close (a : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Finset X, ∀ G : Finset X, F ⊆ G →
      ∀ x : X, dist (finiteTreeRetraction hX a G x).val x < ε := by
  classical
  obtain ⟨δ, hδ, hgate⟩ := exists_small_gate_radius hX hε
  obtain ⟨S, hSf, hSc⟩ := Metric.totallyBounded_iff.mp
    (isCompact_univ : IsCompact (univ : Set X)).totallyBounded δ hδ
  refine ⟨hSf.toFinset, ?_⟩
  intro G hFG x
  apply hgate _ (isCompact_finiteArcHull hX a G).isClosed
    ⟨a, root_mem_finiteArcHull a G⟩ (isPreconnected_finiteArcHull hX a G) ?_ x
  intro z
  obtain ⟨y, hyS, hzy⟩ := mem_iUnion₂.mp (hSc (mem_univ z))
  exact ⟨y, mem_finiteArcHull (hFG (hSf.mem_toFinset.mpr hyS)), hzy⟩

end DendriteTheory
end TopologyByExample

end
end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.DendriteTreeRepresentation
section _Consolidated_017

/-!
# Actual inverse sequences of finite arc hulls

Successively accumulating finite nets gives nested finite arc hulls. Their
first-point retractions are onto and commute, and their uniform error tends
to zero. The compatible retractions therefore give an actual homeomorphism
from the dendrite to the inverse limit of its finite hulls.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X)

/-- A chosen finite set giving error less than the prescribed reciprocal scale. -/
def approximationNet (n : ℕ) : Finset X :=
  (exists_finiteTreeRetraction_close hX a (ε := 1 / ((n : ℝ) + 1)) (by positivity)).choose

/-- Accumulate all earlier finite nets so that the finite hulls are nested. -/
def approximationVertices (n : ℕ) : Finset X := by
  classical
  exact (Finset.range (n + 1)).biUnion (approximationNet hX a)

/-- The accumulated endpoint sets are increasing. -/
theorem monotone_approximationVertices : Monotone (approximationVertices hX a) := by
  classical
  intro m n hmn
  exact Finset.biUnion_subset_biUnion_of_subset_left _ (Finset.range_mono (by omega))

/-- The current net is included in the accumulated endpoint set. -/
theorem approximationNet_subset (n : ℕ) :
    approximationNet hX a n ⊆ approximationVertices hX a n := by
  classical
  exact Finset.subset_biUnion_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_self n))

/-- The finite arc hull at a stage of the approximation. -/
def treeCarrier (n : ℕ) : Set X := finiteArcHull a (approximationVertices hX a n)

/-- The actual stage space of the finite-tree approximation. -/
abbrev TreeStage (n : ℕ) := treeCarrier hX a n

instance (n : ℕ) : CompactSpace (TreeStage hX a n) :=
  isCompact_iff_compactSpace.mp (isCompact_finiteArcHull hX a _)

instance (n : ℕ) : Nonempty (TreeStage hX a n) :=
  ⟨⟨a, root_mem_finiteArcHull a _⟩⟩

instance (n : ℕ) : ConnectedSpace (TreeStage hX a n) :=
  isConnected_iff_connectedSpace.mp
    ⟨⟨a, root_mem_finiteArcHull a _⟩, isPreconnected_finiteArcHull hX a _⟩

/-- The stage sets are increasing. -/
theorem monotone_treeCarrier : Monotone (treeCarrier hX a) := fun _ _ hmn ↦
  finiteArcHull_mono a (monotone_approximationVertices hX a hmn)

/-- The continuous retraction from the original space onto a finite stage. -/
def treeCoordinate (n : ℕ) : C(X, TreeStage hX a n) :=
  finiteTreeRetraction hX a (approximationVertices hX a n)

/-- The stage retractions approximate the identity with an explicit error bound. -/
theorem treeCoordinate_close (n : ℕ) (x : X) :
    dist (treeCoordinate hX a n x).val x < 1 / ((n : ℝ) + 1) :=
  (exists_finiteTreeRetraction_close hX a (ε := 1 / ((n : ℝ) + 1))
    (by positivity)).choose_spec _ (approximationNet_subset hX a n) x

/-- The stage retraction fixes the stage pointwise. -/
theorem treeCoordinate_apply (n : ℕ) (x : TreeStage hX a n) :
    treeCoordinate hX a n x.val = x := finiteTreeRetraction_apply hX a _ x

/-- Each coordinate retraction is surjective. -/
theorem surjective_treeCoordinate (n : ℕ) : Function.Surjective (treeCoordinate hX a n) :=
  surjective_finiteTreeRetraction hX a _

/-- The bonding map is the restriction of the earlier first-point retraction. -/
def treeBonding (n : ℕ) : C(TreeStage hX a (n + 1), TreeStage hX a n) :=
  (treeCoordinate hX a n).comp ⟨Subtype.val, continuous_subtypeVal⟩

/-- The stage retractions satisfy the bonding equations exactly. -/
theorem treeBonding_coordinate (n : ℕ) (x : X) :
    treeBonding hX a n (treeCoordinate hX a (n + 1) x) = treeCoordinate hX a n x :=
  finiteTreeRetraction_comp hX a (monotone_approximationVertices hX a (Nat.le_succ n)) x

/-- Every finite-tree bonding retraction is onto. -/
theorem surjective_treeBonding (n : ℕ) : Function.Surjective (treeBonding hX a n) := by
  intro x
  refine ⟨⟨x.val, monotone_treeCarrier hX a (Nat.le_succ n) x.property⟩, ?_⟩
  exact treeCoordinate_apply hX a n x

/-- The continuous map into the actual finite-tree inverse limit. -/
def treeLimitMap : C(X,
    SequentialInverseLimit.Limit (X := fun n ↦ TreeStage hX a n) (treeBonding hX a)) :=
  SequentialInverseLimit.lift (X := fun n ↦ TreeStage hX a n) _
    (treeCoordinate hX a) (treeBonding_coordinate hX a)

/-- Uniform approximation makes the compatible coordinate map injective. -/
theorem injective_treeLimitMap : Function.Injective (treeLimitMap hX a) := by
  intro x y he
  by_contra hxy
  have hdist : 0 < dist x y := dist_pos.mpr hxy
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < dist x y / 3 by positivity)
  have hnxy : treeCoordinate hX a n x = treeCoordinate hX a n y :=
    congrArg (fun z : SequentialInverseLimit.Limit
      (X := fun n ↦ TreeStage hX a n) (treeBonding hX a) ↦ z.val n) he
  have hx := treeCoordinate_close hX a n x
  have hy := treeCoordinate_close hX a n y
  have htri := dist_triangle x (treeCoordinate hX a n x).val y
  rw [dist_comm x (treeCoordinate hX a n x).val] at htri
  rw [hnxy] at hx htri
  linarith

/-- Surjective coordinates and compactness make the inverse-limit map surjective. -/
theorem surjective_treeLimitMap : Function.Surjective (treeLimitMap hX a) := by
  intro z
  apply (SequentialInverseLimit.mem_compact_iff_projections (X := fun n ↦ TreeStage hX a n)
    (treeBonding hX a)
    (isCompact_range (treeLimitMap hX a).continuous) z).mpr
  intro n
  obtain ⟨x, hx⟩ := surjective_treeCoordinate hX a n (z.val n)
  exact ⟨treeLimitMap hX a x, mem_range_self x, hx⟩

/-- A dendrite is homeomorphic to the actual inverse limit of its nested finite arc hulls. -/
def treeLimitHomeomorph : X ≃ₜ
    SequentialInverseLimit.Limit (X := fun n ↦ TreeStage hX a n) (treeBonding hX a) :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective (treeLimitMap hX a)
    ⟨injective_treeLimitMap hX a, surjective_treeLimitMap hX a⟩)
      (treeLimitMap hX a).continuous

end TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteTheory

/-- The finite-hull construction supplies an actual inverse-limit homeomorphism. -/
theorem exists_finiteTree_inverseLimit_homeomorph {X : Type*} [MetricSpace X] [CompactSpace X]
    [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)
        (a : X) :
    Nonempty (X ≃ₜ SequentialInverseLimit.Limit (X := fun n ↦ TreeStage hX a n)
      (treeBonding hX a)) := ⟨treeLimitHomeomorph hX a⟩

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.FewerThanContinuum
section _Consolidated_018

/-!
# Spaces with fewer than continuum many points

A continuous map from a space with fewer than continuum many points to the unit interval misses a
value, and the two sides of a missed value form a clopen partition of the space. Hence:

* `TopologyByExample.totallySeparatedSpace_of_mk_lt_continuum`: a functionally Hausdorff space
  with fewer than continuum many points is totally separated;
* `TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum`: a Hausdorff space with
  fewer than continuum many points is totally path disconnected, since a nonconstant path in a
  Hausdorff space contains an arc.

Under the continuum hypothesis a type with fewer than continuum many elements is countable
(`TopologyByExample.countable_of_mk_lt_continuum_of_continuum_eq_aleph_one`).

These are standard counting arguments.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample

universe u

/-- A map from a type with fewer than continuum many elements to the unit interval misses a
value. -/
theorem exists_notMem_range_of_mk_lt_continuum {X : Type u} (h : #X < 𝔠) (f : X → unitInterval) :
    ∃ t : unitInterval, t ∉ range f := by
  by_contra hc
  push Not at hc
  have hle : lift.{u} #unitInterval ≤ lift.{0} #X :=
    lift_mk_le'.2 ⟨Function.Embedding.ofSurjective f hc⟩
  rw [mk_unitInterval, lift_continuum, lift_uzero] at hle
  exact hle.not_gt h

variable {X : Type u} [TopologicalSpace X]

/-- A functionally Hausdorff space with fewer than continuum many points is totally separated. -/
theorem totallySeparatedSpace_of_mk_lt_continuum [FunctionallyHausdorffSpace X] (h : #X < 𝔠) :
    TotallySeparatedSpace X := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  obtain ⟨f, hx, hy⟩ := FunctionallyHausdorffSpace.exists_continuousMap x y hxy
  obtain ⟨t, ht⟩ := exists_notMem_range_of_mk_lt_continuum h f
  have hne : ∀ z, f z ≠ t := fun z hz ↦ ht ⟨z, hz⟩
  have hxt : f x < t := lt_of_le_of_ne (hx ▸ unitInterval.nonneg') (hne x)
  have hyt : t < f y := lt_of_le_of_ne (hy ▸ unitInterval.le_one') (hne y).symm
  refine ⟨f ⁻¹' Iio t, f ⁻¹' Ioi t, isOpen_Iio.preimage f.continuous,
    isOpen_Ioi.preimage f.continuous, hxt, hyt, ?_, ?_⟩
  · intro z _
    rcases lt_or_gt_of_ne (hne z) with hz | hz
    · exact Or.inl hz
    · exact Or.inr hz
  · exact Disjoint.preimage f
      (disjoint_left.2 fun a ha hb ↦ lt_asymm (mem_Iio.1 ha) (mem_Ioi.1 hb))

/-- A countable functionally Hausdorff space is totally separated. -/
theorem totallySeparatedSpace_of_countable [Countable X] [FunctionallyHausdorffSpace X] :
    TotallySeparatedSpace X :=
  totallySeparatedSpace_of_mk_lt_continuum (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- A Hausdorff space with fewer than continuum many points is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_of_mk_lt_continuum [T2Space X] (h : #X < 𝔠) :
    TotallyPathDisconnectedSpace X := by
  by_contra hn
  obtain ⟨g, hg⟩ := MapConsequences.closedArc hn
  have hle : lift.{u} #unitInterval ≤ lift.{0} #X := lift_mk_le'.2 ⟨⟨g, hg.injective⟩⟩
  rw [mk_unitInterval, lift_continuum, lift_uzero] at hle
  exact hle.not_gt h

/-- Under the continuum hypothesis, a type with fewer than continuum many elements is
countable. -/
theorem countable_of_mk_lt_continuum_of_continuum_eq_aleph_one {X : Type}
    (hch : continuum.{0} = ℵ₁) (h : #X < 𝔠) : Countable X :=
  mk_le_aleph0_iff.1 (lt_aleph_one_iff.1 (hch ▸ h))

end TopologyByExample

end

end _Consolidated_018
