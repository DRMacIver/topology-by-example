/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CompleteMetricBiconnected
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompleteBiconnectedPart04
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.TinyBundle028

/-!
# `TopologyByExample.Theorems.TinyBundle072`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CHCommonPorts
section _Consolidated_001

/-!
# Common ports after finite deletion

In the planar carrier, two nondegenerate connected subsets meet in the core after any finite
set of core points is excluded from consideration. In the complete metric example this supplies
a common port different from a chosen port that will be replaced by a space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- Both color classes can be tested using only the surviving dense core. -/
theorem exists_common_core_avoiding (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (htraces : Function.Surjective traces)
    (F : Set carrier) (hF : F.Finite) {S T : Set carrier}
    (hSM : S ⊆ carrierSet D colors traces) (hTM : T ⊆ carrierSet D colors traces)
    (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hSn : ¬S.Subsingleton) (hTn : ¬T.Subsingleton) :
    (S ∩ T ∩ (D.points \ F)).Nonempty := by
  let K := D.points \ F
  let R := S ∩ K
  have hK : Dense K := D.dense.sdiff_finite hF
  rcases exists_locallyDense_of_dense_partition hK R inter_subset_right with hR | hB
  · obtain ⟨a, ha⟩ := htraces ⟨R, inter_subset_right.trans sdiff_subset, hR⟩
    obtain ⟨p, hpJ, hpT⟩ := (stages D colors traces a).curve.separating_carrier.inter_nonempty
      hT (dense_connected_subset D colors traces hTM hT hTn)
    have hpR := carrier_mem_of_mem_curve D colors traces a (hTM hpT) hpJ
    change p ∈ (traces a).val at hpR
    rw [ha] at hpR
    exact ⟨p, ⟨hpR.1, hpT⟩, hpR.2⟩
  · obtain ⟨a, ha⟩ := htraces ⟨K \ R, sdiff_subset.trans sdiff_subset, hB⟩
    obtain ⟨p, hpJ, hpS⟩ := (stages D colors traces a).curve.separating_carrier.inter_nonempty
      hS (dense_connected_subset D colors traces hSM hS hSn)
    have hpB := carrier_mem_of_mem_curve D colors traces a (hSM hpS) hpJ
    change p ∈ (traces a).val at hpB
    rw [ha] at hpB
    exact False.elim (hpB.2 ⟨hpS, hpB.1⟩)

end TopologyByExample.Conj5Carrier

namespace TopologyByExample.Conj5Complete

open MetricAmalgam

variable (hCH : continuum.{0} = aleph 1)

/-- The closed discrete ports of the complete metric example. -/
def ports : Set (Space hCH) := range (core (port hCH) (isometry_port hCH))

/-- Every subset of the ports is closed in the entire space. -/
theorem isClosed_of_subset_ports {A : Set (Space hCH)} (hA : A ⊆ ports hCH) :
    IsClosed A := by
  let j := core (port hCH) (isometry_port hCH)
  have he : Topology.IsClosedEmbedding j :=
    (isometry_core (port hCH) (isometry_port hCH)).isClosedEmbedding
  rw [← image_preimage_eq_of_subset hA]
  exact he.isClosedMap _ (isClosed_discrete _)

/-- The port family has infinitely many points. -/
theorem infinite_ports : (ports hCH).Infinite :=
  Set.infinite_range_of_injective (isometry_core (port hCH) (isometry_port hCH)).injective

/-- The carrier images of nondegenerate connected sets meet outside any one chosen core point. -/
theorem carrier_core_intersection_avoiding (k : Core) (A B : Set (Carrier hCH))
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAn : ¬A.Subsingleton) (hBn : ¬B.Subsingleton) :
    ∃ l : Core, l ≠ k ∧ coreMap hCH l ∈ A ∧ coreMap hCH l ∈ B := by
  let e : Carrier hCH ≃ₜ Conj5Carrier.constructedSet hCH := BoundedMetric.homeomorph
  let f : Carrier hCH → MillerPlane.carrier := Subtype.val ∘ e
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hfc : Continuous f := continuous_subtypeVal.comp e.continuous
  have hsub (S : Set (Carrier hCH)) : f '' S ⊆ Conj5Carrier.constructedSet hCH := by
    rintro _ ⟨x, _, rfl⟩
    exact (e x).property
  have hn (S : Set (Carrier hCH)) (hs : ¬ S.Subsingleton) : ¬ (f '' S).Subsingleton :=
    fun h ↦ hs fun x hx y hy ↦ hf (h (mem_image_of_mem f hx) (mem_image_of_mem f hy))
  obtain ⟨z, ⟨⟨x, hx, hxz⟩, ⟨y, hy, hyz⟩⟩, hz, hzk⟩ :=
    Conj5Carrier.exists_common_core_avoiding Conj5Carrier.core _ _
      (Conj5Carrier.exists_trace_enumeration Conj5Carrier.core hCH).choose_spec
      {f (coreMap hCH k)} (finite_singleton _) (hsub A) (hsub B)
      (hA.image f hfc.continuousOn) (hB.image f hfc.continuousOn) (hn A hAn) (hn B hBn)
  let l : Core := ⟨⟨z, hz⟩⟩
  have hl : f (coreMap hCH l) = z := rfl
  refine ⟨l, fun he ↦ hzk (he ▸ hl.symm), ?_, ?_⟩
  · rwa [hf (hl.trans hxz.symm)]
  · rwa [hf (hl.trans hyz.symm)]

/-- Nondegenerate connected subsets meet at a common port other than the specified one. -/
theorem common_port_avoiding (p : ports hCH) (A B : Set (Space hCH))
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAn : ¬A.Subsingleton) (hBn : ¬B.Subsingleton) :
    ∃ z ∈ ports hCH, z ≠ p.val ∧ z ∈ A ∧ z ∈ B := by
  obtain ⟨k, hk⟩ := p.property
  let hDM := Conj5Carrier.core_subset_constructedSet hCH
  let g := fun i : Copies hCH ↦ Conj5CompletePieces.map i.1 hDM
  let c := coreMap hCH
  let hg := fun i : Copies hCH ↦ Conj5CompletePieces.lipschitz_map i.1 hDM
  let hc := fun (i : Copies hCH) k ↦ Conj5CompletePieces.map_port i.1 hDM k
  let hs := fun (i : Copies hCH) x k ↦ Conj5CompletePieces.eq_port_of_map_eq i.1 hDM x k
  let f := map (port hCH) (isometry_port hCH) g c hg hc
  have hf : Continuous f := (lipschitz_map (port hCH) (isometry_port hCH) g c hg hc).continuous
  have ht := @isTotallyDisconnected_fiber (Copies hCH) Core (Carrier hCH) (Piece hCH)
    inferInstance inferInstance (fun _ ↦ inferInstance) inferInstance (port hCH)
    (isometry_port hCH) g c hg hc inferInstance inferInstance (fun _ ↦ inferInstance)
    (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.1) hs
  obtain ⟨l, hl, ⟨x, hx, hxl⟩, ⟨y, hy, hyl⟩⟩ :=
    carrier_core_intersection_avoiding hCH k (f '' A) (f '' B)
      (hA.image f hf.continuousOn) (hB.image f hf.continuousOn)
      (not_subsingleton_image_of_totallyDisconnected_fibers ht hA hAn)
      (not_subsingleton_image_of_totallyDisconnected_fibers ht hB hBn)
  have hxl' := (map_eq_core_iff (port hCH) (isometry_port hCH) g c hg hc hs x l).mp hxl
  have hyl' := (map_eq_core_iff (port hCH) (isometry_port hCH) g c hg hc hs y l).mp hyl
  refine ⟨_, mem_range_self l, ?_, hxl' ▸ hx, hyl' ▸ hy⟩
  rw [← hk]
  exact fun he ↦ hl ((isometry_core (port hCH) (isometry_port hCH)).injective he)

end TopologyByExample.Conj5Complete
end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClopenTransversalSeedPorts
section _Consolidated_002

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

end _Consolidated_002

-- Source: TopologyByExample.Theorems.MonotoneCover
section _Consolidated_003

/-!
# Countable metacompactness from monotone normality

We adapt the iterated-neighbourhood argument of M. E. Rudin, *Dowker spaces*,
Handbook of Set-Theoretic Topology, chapter 17, Theorem 2.3. The sequences here
need only have rank greater than their index. No mutual incidence requirements
are imposed on their terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MonotonicallyNormalSpace

variable {X : Type*}

private theorem bounded (r : X → ℕ) (V : X → ℕ → Set X) (hv : ∀ x, Antitone (V x))
    [LinearOrder (ℕ → X)] [WellFoundedLT (ℕ → X)]
    (A : X → Set (ℕ → X)) (ha : ∀ x q, q ∈ A x ↔
      (∀ j, j < r (q j)) ∧ ∀ j, r x < r (q j) → x ∈ V (q j) (r (q j) - r x))
    (W : X → Set X) (hw : ∀ x, W x ⊆ V x (r x))
    (avoid : ∀ x q, q ∈ A x → (∀ p ∈ A x, q ≤ p) →
      ∀ j, j < r x → r (q j) < r x → Disjoint (W x) (V (q j) 1))
    (step : ∀ x y z n, r y < r z → x ∈ W y → x ∈ V z (n + 1) → y ∈ V z n)
    (C : Set X) (hc : ∀ x ∈ C, ∀ y ∈ C, r x < r y → x ∈ W y) :
    ∃ n, ∀ x ∈ C, r x ≤ n := by
  by_contra! hn
  choose q hq hr using hn
  let P := {p : ℕ → X | ∃ x ∈ C, p ∈ A x}
  have hp : P.Nonempty := by
    refine ⟨q, q 0, hq 0, (ha _ _).mpr ⟨hr, fun j h ↦ ?_⟩⟩
    exact hv _ (Nat.sub_le _ _) (hw _ (hc _ (hq 0) _ (hq j) h))
  let p := wellFounded_lt.min P hp
  obtain ⟨x, hx, hpx⟩ := (show ∃ x ∈ C, p ∈ A x from wellFounded_lt.min_mem P hp)
  obtain ⟨hp', below⟩ := (ha x p).mp hpx
  let j := r x
  let y := q (r (p j))
  have hy : y ∈ C := hq _
  have hxy : r x < r y := (hp' j).trans (hr _)
  have hpy : p ∈ A y := by
    refine (ha _ _).mpr ⟨hp', fun i hi ↦ ?_⟩
    have e : r (p i) - r x = (r (p i) - r x - 1) + 1 := by omega
    have hx' := below i (hxy.trans hi)
    rw [e] at hx'
    exact hv _ (by omega) (step x y _ _ hi (hc _ hx _ hy hxy) hx')
  have hmin (t) (ht : t ∈ A y) : p ≤ t :=
    le_of_not_gt (wellFounded_lt.not_lt_min P ⟨y, hy, ht⟩)
  have h := avoid y p hpy hmin j hxy (hr _)
  have hj : r x < r (p j) := hp' j
  exact disjoint_left.mp h (hc x hx y hy hxy) (hv _ (by omega) (below j hj))

variable [TopologicalSpace X]

/-- Every increasing sequence of open sets covering a monotonically normal space
admits a closed shrinking. -/
theorem closed_shrinking [MonotonicallyNormalSpace X]
    (G : ℕ → Set X) (hg : Monotone G) (ho : ∀ n, IsOpen (G n)) (hc : ⋃ n, G n = univ) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ := by
  classical
  obtain ⟨H, hH, cross⟩ := operator (X := X)
  have shrink (x U) (hu : IsOpen U) (hx : x ∈ U) : closure (H x U) ⊆ U := by
    intro y hy
    by_contra hn
    have hne : y ∈ ({x} : Set X)ᶜ := fun e ↦ hn (e.symm ▸ hx)
    have hv := hH y _ isClosed_singleton.isOpen_compl hne
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy _ hv.1 hv.2
    exact (cross x _ hu hx y _ isClosed_singleton.isOpen_compl hne
      ⟨z, hz', hz⟩).elim (fun h ↦ h rfl) hn
  have all (x : X) : ∃ n, x ∈ G n := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  let r (x) := Nat.find (all x)
  have hr (x) : x ∈ G (r x) := Nat.find_spec (all x)
  have low (x y) (h : r x < r y) : y ∉ G (r x) := fun he ↦ h.not_ge (Nat.find_min' (all y) he)
  let V (x : X) (n : ℕ) := (H x)^[n] (G (r x))
  have next (x n) : V x (n + 1) = H x (V x n) := Function.iterate_succ_apply' _ _ _
  have hv (x n) : IsOpen (V x n) ∧ x ∈ V x n := by
    induction n with
    | zero => exact ⟨ho _, hr _⟩
    | succ n ih =>
      rw [next]
      exact hH x _ ih.1 ih.2
  have dec (x) : Antitone (V x) := by
    apply antitone_nat_of_succ_le
    intro n
    rw [next]
    exact subset_closure.trans (shrink x _ (hv x n).1 (hv x n).2)
  let : LinearOrder (ℕ → X) := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT (ℕ → X) := IsWellOrder.wf (r := WellOrderingRel)
  let A (x : X) := {p : ℕ → X | (∀ j, j < r (p j)) ∧
    ∀ j, r x < r (p j) → x ∈ V (p j) (r (p j) - r x)}
  have remove (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ V x (r x) ∧
      ∀ q ∈ A x, (∀ p ∈ A x, q ≤ p) →
        ∀ j, j < r x → r (q j) < r x → Disjoint U (V (q j) 1) := by
    by_cases h : (A x).Nonempty
    · let p := wellFounded_lt.min (A x) h
      let J := {j ∈ Iio (r x) | r (p j) < r x}
      let B := ⋃ j ∈ J, closure (V (p j) 1)
      have hb : IsClosed B := ((finite_Iio (r x)).subset
        (show J ⊆ Iio (r x) from fun _ hj ↦ hj.1)).isClosed_biUnion fun _ _ ↦ isClosed_closure
      refine ⟨V x (r x) \ B, (hv _ _).1.sdiff hb, ⟨(hv _ _).2, ?_⟩, sdiff_subset, ?_⟩
      · intro hx
        obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hx
        exact low _ _ hj.2 (shrink (p j) _ (ho _) (hr _) hx)
      intro q hq hm j hj hrj
      have e : q = p := le_antisymm (hm _ (wellFounded_lt.min_mem _ h))
        (le_of_not_gt (wellFounded_lt.not_lt_min _ hq))
      subst q
      exact disjoint_left.mpr fun _ hz hz' ↦
        hz.2 (mem_iUnion₂.mpr ⟨j, ⟨hj, hrj⟩, subset_closure hz'⟩)
    exact ⟨_, (hv x (r x)).1, (hv x (r x)).2, subset_rfl, fun q hq ↦ (h ⟨q, hq⟩).elim⟩
  choose U huo hum hus sep using remove
  let W (x) := H x (U x)
  have hw (x) : IsOpen (W x) ∧ x ∈ W x := hH _ _ (huo _) (hum _)
  have sub (x) : W x ⊆ U x := subset_closure.trans (shrink x _ (huo _) (hum _))
  have below (x) : U x ⊆ G (r x) := (hus x).trans (dec x (Nat.zero_le _))
  let O (x) := H x (W x)
  have hop (x) : IsOpen (O x) ∧ x ∈ O x := hH _ _ (hw _).1 (hw _).2
  have bound (z : X) : ∃ n, ∀ x : X, z ∈ O x → r x ≤ n := by
    refine bounded r V dec A (fun _ _ ↦ Iff.rfl) W (fun x ↦ (sub x).trans (hus x))
      (fun x q hq hm j hj hrj ↦ (sep x q hq hm j hj hrj).mono_left (sub x)) ?_
      {x | z ∈ O x} ?_
    · intro x y w n h hy hw'
      rw [next] at hw'
      exact (cross y _ (huo _) (hum _) w _ (hv w n).1 (hv w n).2 ⟨x, hy, hw'⟩).resolve_right
        fun he ↦ low y w h (below _ he)
    intro x hx y hy h
    exact (cross x _ (hw x).1 (hw x).2 y _ (hw y).1 (hw y).2 ⟨z, hx, hy⟩).resolve_right
      fun he ↦ low x y h (below _ (sub _ he))
  let C (n : ℕ) := (⋃ x, ⋃ (_ : n < r x), O x)ᶜ
  refine ⟨C, fun n ↦ (isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ (hop x).1).isClosed_compl,
    fun n x hx ↦ ?_, eq_univ_of_forall fun z ↦ ?_⟩
  · exact hg (le_of_not_gt fun h ↦ hx (mem_iUnion₂.mpr ⟨x, h, (hop x).2⟩)) (hr x)
  obtain ⟨n, hn⟩ := bound z
  refine mem_iUnion.mpr ⟨n, fun h ↦ ?_⟩
  obtain ⟨x, hx, hz⟩ := mem_iUnion₂.mp h
  exact hx.not_ge (hn x hz)

/-- Every monotonically normal space is countably metacompact. -/
theorem countablyMetacompact [MonotonicallyNormalSpace X] : CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_exists_closed_shrinking closed_shrinking

end TopologyByExample.MonotonicallyNormalSpace
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SpreadNormal
section _Consolidated_004

/-!
# Collectionwise normality at countable spread

Represent a discrete family by one point per nonempty member. Countability
lets us expand each closed set while avoiding only finitely many earlier
neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]

private theorem countable_family {S : Set (Set X)}
    (h : IsDiscreteFamily (fun s : S ↦ s.val)) : Countable S := by
  let T := {s : S | s.val.Nonempty}
  choose f hf using (fun i : T ↦ (show i.val.val.Nonempty from i.property))
  have hd : IsDiscrete (range f) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    obtain ⟨U, hu, hx, hm⟩ := h (f i)
    refine ⟨U, hu, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hx, mem_range_self i⟩)⟩
    rintro _ ⟨hy, j, rfl⟩
    exact congrArg f (Subtype.ext (hm j.val i.val ⟨_, hy, hf j⟩ ⟨_, hx, hf i⟩))
  have hi : Injective f := by
    intro i j he
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (h.pairwiseDisjoint hn) (hf i) (he.symm ▸ hf j)
  have : Countable (range f) := (CountableSpread.out _ hd).to_subtype
  have : Countable T := (hi.codRestrict fun i ↦ mem_range_self i).countable
  suffices S.Countable from this.to_subtype
  apply ((countable_range (fun i : T ↦ i.val.val)).insert ∅).mono
  intro s hs
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact Or.inl rfl
  · exact Or.inr ⟨⟨⟨s, hs⟩, hne⟩, rfl⟩

/-- In a normal space of countable spread every discrete closed family can be expanded. -/
theorem collectionwiseNormal_of_spread [NormalSpace X] : CollectionwiseNormalSpace X := by
  constructor
  intro S hc hd
  have := countable_family hd
  obtain ⟨f, hi⟩ := Countable.exists_injective_nat S
  have sep (i : S) : SeparatedNhds i.val (⋃ j ∈ ({i}ᶜ : Set S), j.val) := by
    apply normal_separation (hc _ i.property)
      (hd.isClosed_biUnion (fun j ↦ hc _ j.property) _)
    apply disjoint_left.mpr
    intro x hx hu
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hu
    exact disjoint_left.mp (hd.pairwiseDisjoint (show j ≠ i from hj)) hy hx
  choose U V hu hv hx hy hdis using sep
  let W (i : S) := U i ∩ ⋂ j ∈ f ⁻¹' Iio (f i), V j
  have dis (i j : S) (hij : f i < f j) : Disjoint (W i) (W j) :=
    (hdis i).mono inter_subset_left (inter_subset_right.trans (iInter₂_subset i hij))
  refine ⟨W, fun i ↦ (hu i).inter (((finite_Iio (f i)).preimage hi.injOn).isOpen_biInter
    fun j _ ↦ hv j), fun i x h ↦ ⟨hx i h, mem_iInter₂.mpr fun j hj ↦ ?_⟩, ?_⟩
  · exact hy j (mem_iUnion₂.mpr ⟨i, fun he ↦ (show f j < f i from hj).ne
      (congrArg f (show i = j from he)).symm, h⟩)
  · intro i j hij
    exact (lt_or_gt_of_ne (hi.ne hij)).elim (dis i j) fun h ↦ (dis j i h).symm

/-- Both hypotheses pass to all subspaces. -/
theorem hereditaryCollectionwiseNormal_of_spread [CompletelyNormalSpace X] :
    HereditarilyCollectionwiseNormalSpace X := by
  constructor
  intro S
  have : CountableSpread S := countableSpread_of_embedding IsEmbedding.subtypeVal
  exact collectionwiseNormal_of_spread

end TopologyByExample
end

end _Consolidated_004
