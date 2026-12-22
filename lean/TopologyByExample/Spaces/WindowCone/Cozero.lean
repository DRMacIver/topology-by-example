/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Cone
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Spaces.WindowCone.CozeroInterval
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Order.IsLocallyClosed

/-!
# Cozero complementation on cones with part of the top removed

A cozero set of the compact line is covered by countably many closed
intervals inside it. The endpoints determine a countable family of gaps
which cover the exterior. Projecting over basic height intervals now gives
an open σ-compact complement inside the cylinder of intermediate heights.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.WindowCone

open UniformCone

variable {X L : Type} [TopologicalSpace X]

private theorem cozero_union {ι : Type} [Countable ι]
    (V : ι → Set X) (h : ∀ i, IsCozero (V i)) : IsCozero (⋃ i, V i) := by
  rw [← sUnion_range]
  exact isCozero_sUnion (countable_range _) (forall_mem_range.mpr h)

private theorem cozero_open [CompletelyRegularSpace X] {U : Set X} (ho : IsOpen U)
    (hc : IsSigmaCompact U) : IsCozero U := by
  have aux (x : U) : ∃ V : Set X, IsCozero V ∧ x.val ∈ V ∧ V ⊆ U := by
    obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x.val _
      ho.isClosed_compl (not_not.mpr x.property)
    let k : X → ℝ := fun y ↦ (f y : ℝ) - 1
    have hk : Continuous k := (continuous_subtypeVal.comp hf).sub continuous_const
    refine ⟨(k ⁻¹' {0})ᶜ, ⟨k, hk, (compl_compl _).symm⟩, ?_, fun y hy ↦ ?_⟩
    · change (f x.val : ℝ) - 1 ≠ 0
      rw [h0]
      exact sub_ne_zero.mpr zero_ne_one
    · by_contra h
      apply hy
      change (f y : ℝ) - 1 = 0
      rw [show f y = 1 from h1 h]
      exact sub_self (1 : ℝ)
  choose V hv hx hs using aux
  obtain ⟨D, hd, hD⟩ := hc.isLindelof.elim_countable_subcover V (fun x ↦ (hv x).isOpen)
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩)
  have he : ⋃₀ (V '' D) = U := by
    rw [sUnion_image]
    exact Subset.antisymm (iUnion₂_subset fun x _ ↦ hs x) hD
  rw [← he]
  exact isCozero_sUnion (hd.image V) (by rintro _ ⟨x, _, rfl⟩; exact hv x)

private theorem sigma_cozero [CompactSpace X] {U : Set X} (h : IsCozero U) :
    IsSigmaCompact U := by
  obtain ⟨f, hf, he⟩ := h
  have hg : IsGδ Uᶜ := he ▸ isClosed_singleton.isGδ.preimage hf
  obtain ⟨V, hv, hvu⟩ := hg.eq_iInter_nat
  have hu : U = ⋃ n, (V n)ᶜ := by rw [← compl_iInter, ← hvu, compl_compl]
  rw [hu]
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (hv n).isClosed_compl.isCompact

section Line

variable [LinearOrder L] [TopologicalSpace L] [OrderTopology L] [CompactSpace L]

private theorem endpoints {U : Set L} (hu : IsCozero U) :
    ∃ B : Set L, B.Countable ∧ B ⊆ U ∧
      ∀ y ∈ U, ∃ a ∈ B, ∃ b ∈ B, y ∈ Icc a b ∧ Icc a b ⊆ U := by
  choose a b hmem hn hs using fun x : U ↦
    exists_Icc_mem_subset_of_mem_nhds (hu.isOpen.mem_nhds x.property)
  obtain ⟨D, hd, hD⟩ := (sigma_cozero hu).isLindelof.elim_nhds_subcover'
    (fun x h ↦ Icc (a ⟨x, h⟩) (b ⟨x, h⟩)) (fun x h ↦ hn ⟨x, h⟩)
  refine ⟨a '' D ∪ b '' D, (hd.image _).union (hd.image _), ?_, ?_⟩
  · rintro _ (⟨x, _, rfl⟩ | ⟨x, _, rfl⟩)
    · exact hs x (left_mem_Icc.mpr ((hmem x).1.trans (hmem x).2))
    · exact hs x (right_mem_Icc.mpr ((hmem x).1.trans (hmem x).2))
  · intro y hy
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hD hy)
    exact ⟨a x, .inl ⟨x, hx, rfl⟩, b x, .inr ⟨x, hx, rfl⟩, hxy, hs x⟩

private theorem exterior [FirstCountableTopology L] (g : CountableGaps L)
    {U : Set L} (hu : IsCozero U) : IsSigmaCompact (closure U)ᶜ := by
  obtain ⟨B, hb, hs, he⟩ := endpoints hu
  obtain ⟨V, ho, hc, hv⟩ := g B hb
  let D := {n | Disjoint (V n) U}
  have eq : (⋃ n ∈ D, V n) = (closure U)ᶜ := by
    refine Subset.antisymm (iUnion₂_subset fun n hn x hx hxu ↦ ?_) fun x hx ↦ ?_
    · obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hxu _ (ho n) hx
      exact disjoint_left.mp (show Disjoint (V n) U from hn) hy hy'
    · obtain ⟨n, hn⟩ := mem_iUnion.mp
        (show x ∈ ⋃ n, V n by rw [hv]; exact fun h ↦ hx (closure_mono hs h))
      refine mem_iUnion₂.mpr ⟨n, disjoint_left.mpr ?_, hn⟩
      have miss {z : L} (hz : z ∈ B) (hzv : z ∈ V n) : False := by
        have h : z ∈ ⋃ n, V n := mem_iUnion.mpr ⟨n, hzv⟩
        rw [hv] at h
        exact h (subset_closure hz)
      intro y hy hyu
      obtain ⟨a, ha, b, hb, hay, hsu⟩ := he y hyu
      by_cases hxa : a ≤ x
      · have hbx : b < x := not_le.mp fun h ↦ hx (subset_closure (hsu ⟨hxa, h⟩))
        exact miss hb ((hc n).out hy hn ⟨hay.2, hbx.le⟩)
      · exact miss ha ((hc n).out hn hy ⟨(not_le.mp hxa).le, hay.1⟩)
  rw [← eq]
  exact isSigmaCompact_biUnion (to_countable D) fun n _ ↦ sigmaCompact_interval (hc n)

end Line

private abbrev Mid := {t : ConeHeight // t.val < 1}

private theorem open_mid : IsOpen {t : ConeHeight | t.val < 1} :=
  isOpen_lt continuous_subtypeVal continuous_const

private instance : Nonempty Mid := by
  obtain ⟨x, hx, hx'⟩ := exists_between (zero_lt_one : (0 : ℝ) < 1)
  exact ⟨⟨⟨x, hx, hx'.le⟩, hx'⟩⟩

private def middle (W : Set L) (p : L × Mid) : Space W :=
  ⟨of (p.1, p.2.val), .inl p.2.property⟩

section Cylinder

variable [TopologicalSpace L] (W : Set L)

private theorem continuous_middle : Continuous (middle W) :=
  (continuous_of.comp (continuous_fst.prodMk
    (continuous_subtypeVal.comp continuous_snd))).subtype_mk _

private theorem open_middle : IsOpenMap (middle W) :=
  (isOpenEmbedding_of.isOpenMap.comp
    (IsOpenEmbedding.id.prodMap open_mid.isOpenEmbedding_subtypeVal).isOpenMap).subtype_mk _

private theorem dense_middle [Nonempty L] : DenseRange (middle W) := by
  have h : Dense (Ioo (0 : unitInterval) 1) := by
    intro t
    rw [closure_Ioo zero_ne_one]
    exact ⟨unitInterval.nonneg t, unitInterval.le_one t⟩
  have hd := (surjective_collapse (X := L)).denseRange.dense_image continuous_collapse
    ((dense_univ : Dense (univ : Set L)).prod h)
  intro z
  refine closure_subtype.mpr (closure_mono ?_ (hd z.val))
  rintro _ ⟨⟨x, t⟩, ⟨_, ht, ht'⟩, rfl⟩
  let p : L × Mid := (x, ⟨⟨t.val, ht, t.property.2⟩, ht'⟩)
  refine ⟨middle W p, mem_range_self _, ?_⟩
  symm
  exact dite_eq_left (show 0 < t.val from ht)

end Cylinder

private def shadow (U : Set (L × Mid)) (J : Set Mid) : Set L :=
  {x | ∃ t ∈ J, (x, t) ∈ U}

variable [TopologicalSpace L]

private theorem cozero_shadow {U : Set (L × Mid)} (hu : IsCozero U)
    {J : Set Mid} (hj : IsOpen J) : IsCozero (shadow U J) := by
  obtain ⟨d, hd⟩ := exists_dense_seq Mid
  let A := {n : ℕ // d n ∈ J}
  let F (n : A) := (fun x : L ↦ (x, d n)) ⁻¹' U
  have he : shadow U J = ⋃ n, F n := by
    ext x
    constructor
    · rintro ⟨t, ht, hx⟩
      obtain ⟨n, hn, hn'⟩ := hd.exists_mem_open (hj.inter
        (hu.isOpen.preimage (continuous_const (y := x) |>.prodMk continuous_id))) ⟨t, ht, hx⟩
      exact mem_iUnion.mpr ⟨⟨n, hn⟩, hn'⟩
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact ⟨_, n.property, hn⟩
  rw [he]
  exact cozero_union F fun n ↦ hu.preimage (continuous_id.prodMk continuous_const)

private abbrev Basis := ↥(countableBasis Mid)

private instance : Countable Basis := (countable_countableBasis Mid).to_subtype

private def rectangles (U : Set (L × Mid)) : Set (L × Mid) :=
  ⋃ J : Basis, (closure (shadow U J.val))ᶜ ×ˢ J.val

private theorem open_rectangles (U : Set (L × Mid)) : IsOpen (rectangles U) :=
  isOpen_iUnion fun J ↦ isClosed_closure.isOpen_compl.prod
    (isOpen_of_mem_countableBasis J.property)

private theorem disjoint_rectangles (U : Set (L × Mid)) : Disjoint U (rectangles U) := by
  refine disjoint_left.mpr fun p hp h ↦ ?_
  obtain ⟨J, hj, ht⟩ := mem_iUnion.mp h
  exact hj (subset_closure ⟨p.2, ht, hp⟩)

private theorem dense_rectangles (U : Set (L × Mid)) : Dense (U ∪ rectangles U) := by
  rintro ⟨x, t⟩
  refine mem_closure_iff_nhds.mpr fun S hs ↦ ?_
  obtain ⟨A, ha, B, hb, hab⟩ := mem_nhds_prod_iff.mp hs
  obtain ⟨J, hj, ht, hs⟩ := (isBasis_countableBasis Mid).mem_nhds_iff.mp hb
  by_cases h : x ∈ closure (shadow U J)
  · obtain ⟨y, hy, t', ht', hu⟩ := mem_closure_iff_nhds.mp h A ha
    exact ⟨_, hab ⟨hy, hs ht'⟩, .inl hu⟩
  · exact ⟨(x, t), hab ⟨mem_of_mem_nhds ha, hs ht⟩,
      .inr (mem_iUnion.mpr ⟨⟨J, hj⟩, h, ht⟩)⟩

variable [LinearOrder L] [OrderTopology L] [CompactSpace L] [FirstCountableTopology L]

private theorem sigma_rectangles (g : CountableGaps L) {U : Set (L × Mid)} (hu : IsCozero U) :
    IsSigmaCompact (rectangles U) := by
  have : LocallyCompactSpace ConeHeight := isLocallyClosed_Ioc.locallyCompactSpace
  have : LocallyCompactSpace Mid := open_mid.locallyCompactSpace
  refine isSigmaCompact_iUnion _ fun J ↦ ?_
  have h := isOpen_of_mem_countableBasis J.property
  have := h.locallyCompactSpace
  exact SuslinCantorCone.isSigmaCompact_prod (exterior g (cozero_shadow hu h))
    (isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance)

/-- On a compact first countable line with countably many convex gaps outside
each closed separable set, the cone with any part of its top removed is cozero
complemented. -/
theorem cozero [Nonempty L] (g : CountableGaps L) (W : Set L) :
    CozeroComplementedSpace (Space W) := by
  have : CompactSpace (UniformCone L) := UniformCone.compactSpace
  constructor
  intro U hu
  let D := middle W ⁻¹' U
  have hd : IsCozero D := hu.preimage (continuous_middle W)
  refine ⟨middle W '' rectangles D, cozero_open (open_middle W _ (open_rectangles D))
    ((sigma_rectangles g hd).image (continuous_middle W)), ?_, ?_⟩
  · refine disjoint_left.mpr ?_
    rintro _ hx ⟨p, hp, rfl⟩
    exact disjoint_left.mp (disjoint_rectangles D) hx hp
  · exact (dense_middle W).dense_of_mapsTo (continuous_middle W) (dense_rectangles D)
      fun p h ↦ h.imp id fun hp ↦ mem_image_of_mem _ hp

end TopologyByExample.WindowCone
