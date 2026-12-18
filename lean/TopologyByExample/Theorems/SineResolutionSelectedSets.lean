/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SineResolutionSelectedSets`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SineResolutionAtomic
section _Consolidated_001

/-!
# Subcontinua and paths in a radial sine resolution

A compact connected set meeting the inserted interval and its complement
contains that entire interval. Consequently every restriction of projection
to a subcontinuum has connected fibres. Paths cannot leave the inserted
interval, by the sine-curve obstruction already proved in the library.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Real

namespace TopologyByExample.SineInsertion

variable {X : Type*} [MetricSpace X] (p : X)

/-- A subcontinuum crossing the exceptional fibre contains the entire inserted interval. -/
theorem fiber_subset_of_crossing {S : Set (Resolution p)} (hSc : IsCompact S)
    (hS : IsPreconnected S) {a b : Resolution p} (ha : a ∈ S) (hb : b ∈ S)
    (hap : projection p a = p) (hbp : projection p b ≠ p) :
    projection p ⁻¹' {p} ⊆ S := by
  rw [← range_fiberEmbedding]
  rintro z ⟨t, rfl⟩
  rw [← hSc.isClosed.closure_eq, Metric.mem_closure_iff]
  intro ε hε
  have hbpos : 0 < dist (projection p b) p := dist_pos.mpr hbp
  obtain ⟨r, hr, hsin⟩ := SineCurves.exists_mem_Ioc_sin_inv_eq t.property
    (lt_min (half_pos hε) hbpos)
  let d : Resolution p → ℝ := fun w ↦ dist (projection p w) p
  have hd : Continuous d := (projection p).continuous.dist continuous_const
  have hzero : 0 ∈ d '' S := ⟨a, ha, by simp [d, hap]⟩
  have hright : d b ∈ d '' S := mem_image_of_mem d hb
  obtain ⟨w, hw, hwr⟩ := (hS.image d hd.continuousOn).Icc_subset hzero hright
    ⟨hr.1.le, hr.2.trans (min_le_right _ _)⟩
  have hwp : projection p w ≠ p := by
    intro he
    have hz : d w = 0 := by simp only [he, dist_self, d]
    linarith [hr.1]
  have hwy : w.val.2 = t.val := by
    rw [w.property.2.resolve_left hwp]
    change sin (d w)⁻¹ = t.val
    rw [hwr, hsin]
  refine ⟨w, hw, ?_⟩
  rw [dist_comm]
  change dist w.val (p, t.val) < ε
  rw [Prod.dist_eq, hwy, dist_self]
  have hwr' : dist w.val.1 p = r := hwr
  rw [hwr', max_eq_left hr.1.le]
  exact (hr.2.trans (min_le_left _ _)).trans_lt (half_lt_self hε)

/-- A subcontinuum meets each projection fibre in a connected set. -/
theorem isPreconnected_inter_fiber {S : Set (Resolution p)} (hSc : IsCompact S)
    (hS : IsPreconnected S) (x : X) :
    IsPreconnected (S ∩ projection p ⁻¹' {x}) := by
  by_cases hx : x = p
  · subst x
    by_cases hsub : S ⊆ projection p ⁻¹' {p}
    · simpa only [inter_eq_left.mpr hsub] using hS
    · obtain ⟨b, hb, hbp⟩ := not_subset.mp hsub
      by_cases hne : (S ∩ projection p ⁻¹' {p}).Nonempty
      · obtain ⟨a, ha, hap⟩ := hne
        have hfull := fiber_subset_of_crossing p hSc hS ha hb hap hbp
        rw [inter_eq_right.mpr hfull]
        exact hasConnectedFibers_projection p p
      · rw [not_nonempty_iff_eq_empty.mp hne]
        exact isPreconnected_empty
  · rw [fiber_eq_singleton p hx]
    exact (show (S ∩ {graphPoint p x}).Subsingleton from
      fun _ ha _ hb ↦ (mem_singleton_iff.mp ha.2).trans
        (mem_singleton_iff.mp hb.2).symm).isPreconnected

/-- The projection restricted to any subcontinuum is again monotone. -/
theorem hasConnectedFibers_restriction {S : Set (Resolution p)} (hSc : IsCompact S)
    (hS : IsPreconnected S) : HasConnectedFibers (fun z : S ↦ projection p z.val) := by
  intro x
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' ((fun z : S ↦ projection p z.val) ⁻¹' {x}) =
      S ∩ projection p ⁻¹' {x} := by
    ext z
    simp only [mem_image, mem_preimage, mem_singleton_iff, and_comm, Subtype.exists,
        exists_and_left, exists_prop, exists_eq_left, mem_inter_iff]
  rw [he]
  exact isPreconnected_inter_fiber p hSc hS x

/-- A path that meets the inserted interval cannot leave it. -/
theorem projection_eq_of_joined {a b : Resolution p} (h : Joined a b)
    (ha : projection p a = p) : projection p b = p := by
  let F : Resolution p → ℝ × ℝ := fun z ↦ (dist (projection p z) p, z.val.2)
  have hF : Continuous F :=
    ((projection p).continuous.dist continuous_const).prodMk
      (continuous_snd.comp continuous_subtypeVal)
  have hj : JoinedIn (range F) (F a) (F b) := by
    simpa only [image_univ] using (joinedIn_univ.mpr h).map hF.continuousOn
  have hz := SineCurves.fst_eq_zero_of_joinedIn
    (X := range F) (fun z ⟨w, hw⟩ ↦ hw ▸ dist_nonneg)
    (by
      rintro z ⟨w, rfl⟩ hpos
      exact w.property.2.resolve_left (fun he ↦ by simp [F, projection, he] at hpos))
    hj (by simp [F, ha])
  exact dist_eq_zero.mp hz

/-- The exceptional-point predicate is constant along a path. -/
theorem projection_eq_iff_of_joined {a b : Resolution p} (h : Joined a b) :
    projection p a = p ↔ projection p b = p :=
  ⟨projection_eq_of_joined p h, projection_eq_of_joined p h.symm⟩

end TopologyByExample.SineInsertion

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SimultaneousSineResolution
section _Consolidated_002

/-!
# Simultaneous sine resolution at a set of distinct points

Use one height coordinate for each point of the selected set. The resulting
closed subset of the product has an interval fibre over every selected point
and a singleton fibre elsewhere. Distinct point indices are essential: no
exceptional fibre becomes a product of several intervals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Real

namespace TopologyByExample.SineInsertion

variable {X : Type*} [MetricSpace X] (D : Set X)

/-- The bounded sine height around a specified centre. -/
def sineHeight (p x : X) : Height :=
  ⟨sin (dist x p)⁻¹, neg_one_le_sin _, sin_le_one _⟩

/-- The actual simultaneous graph relation, indexed by distinct selected points. -/
def simultaneousCarrier : Set (X × (D → Height)) :=
  {z | ∀ d : D, z.1 = d.val ∨ (z.2 d).val = sin (dist z.1 d.val)⁻¹}

/-- Simultaneous resolution with its product subspace topology. -/
abbrev Simultaneous := simultaneousCarrier D

/-- The simultaneous graph relation is closed. -/
theorem isClosed_simultaneousCarrier : IsClosed (simultaneousCarrier D) := by
  have he : simultaneousCarrier D = ⋂ d : D,
      {z | z.1 = d.val ∨ (z.2 d).val = sin (dist z.1 d.val)⁻¹} := by
    ext z
    simp only [simultaneousCarrier, Subtype.forall, mem_ofPred_eq, iInter_coe_set, mem_iInter]
  rw [he]
  apply isClosed_iInter
  intro d
  have h := SineCurves.isClosed_setOf_le_or_eq.preimage
    ((continuous_fst.dist continuous_const).prodMk
      (continuous_subtypeVal.comp ((continuous_apply d).comp continuous_snd)) :
      Continuous (fun z : X × (D → Height) ↦ (dist z.1 d.val, (z.2 d).val)))
  simpa only [preimage_ofPred_eq, dist_le_zero] using h

instance [CompactSpace X] : CompactSpace (Simultaneous D) :=
  isCompact_iff_compactSpace.mp (isClosed_simultaneousCarrier D).isCompact

/-- Forget all the inserted height coordinates. -/
def simultaneousProjection : C(Simultaneous D, X) :=
  ⟨fun z ↦ z.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The canonical sine graph point over any point of the original space. -/
def simultaneousGraphPoint (x : X) : Simultaneous D :=
  ⟨(x, fun d ↦ sineHeight d.val x), fun _ ↦ Or.inr rfl⟩

/-- Simultaneous projection is onto. -/
theorem surjective_simultaneousProjection : Function.Surjective (simultaneousProjection D) :=
  fun x ↦ ⟨simultaneousGraphPoint D x, rfl⟩

/-- One selected point's height varies while all its other coordinates remain forced. -/
def simultaneousFiberEmbedding (d : D) : C(Height, Simultaneous D) := by
  classical
  refine ⟨fun t ↦ ⟨(d.val, Function.update (fun e : D ↦ sineHeight e.val d.val) d t), ?_⟩, ?_⟩
  · intro e
    by_cases he : e = d
    · exact Or.inl (congrArg Subtype.val he.symm)
    · exact Or.inr (by simp [Function.update_of_ne he, sineHeight])
  · apply Continuous.subtype_mk
    apply continuous_const.prodMk
    apply continuous_pi
    intro e
    by_cases he : e = d
    · subst e
      exact (continuous_id : Continuous (fun t : Height ↦ t)).congr
        (fun t ↦ by simp only [Function.update_self, id_eq])
    · simpa only [Function.update_of_ne he] using
        (continuous_const : Continuous (fun _ : Height ↦ sineHeight e.val d.val))

/-- The exceptional interval parametrization is injective. -/
theorem injective_simultaneousFiberEmbedding (d : D) :
    Function.Injective (simultaneousFiberEmbedding D d) := by
  classical
  intro s t he
  simpa only [simultaneousFiberEmbedding, ContinuousMap.coe_mk, Function.update_self] using
    congrArg (fun z : Simultaneous D ↦ z.val.2 d) he

/-- The image of the interval parametrization is exactly the selected point's fibre. -/
theorem range_simultaneousFiberEmbedding (d : D) :
    range (simultaneousFiberEmbedding D d) = simultaneousProjection D ⁻¹' {d.val} := by
  classical
  ext z
  constructor
  · rintro ⟨t, rfl⟩
    rfl
  · intro hz
    change z.val.1 = d.val at hz
    refine ⟨z.val.2 d, ?_⟩
    apply Subtype.ext
    apply Prod.ext hz.symm
    funext e
    by_cases he : e = d
    · subst e
      simp only [simultaneousFiberEmbedding, ContinuousMap.coe_mk, Function.update_self]
    · apply Subtype.ext
      have hne : z.val.1 ≠ e.val := by
        intro h
        exact he (Subtype.ext (h.symm.trans hz))
      have hy := z.property e |>.resolve_left hne
      simpa only [simultaneousFiberEmbedding, sineHeight, ContinuousMap.coe_mk,
          Function.update_of_ne he, hz] using hy.symm

/-- An unselected point has exactly one lift. -/
theorem simultaneousFiber_eq_singleton {x : X} (hx : x ∉ D) :
    simultaneousProjection D ⁻¹' {x} = {simultaneousGraphPoint D x} := by
  ext z
  constructor
  · intro hz
    change z.val.1 = x at hz
    apply mem_singleton_iff.mpr
    apply Subtype.ext
    apply Prod.ext hz
    funext d
    apply Subtype.ext
    have hne : z.val.1 ≠ d.val := fun he ↦ hx (he.symm.trans hz ▸ d.property)
    simpa only [simultaneousGraphPoint, sineHeight, hz] using (z.property d).resolve_left hne
  · rintro rfl
    rfl

/-- All simultaneous projection fibres are connected. -/
theorem hasConnectedFibers_simultaneousProjection :
    HasConnectedFibers (simultaneousProjection D) := by
  intro x
  by_cases hx : x ∈ D
  · rw [← range_simultaneousFiberEmbedding D ⟨x, hx⟩]
    let : PreconnectedSpace Height := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
    exact isPreconnected_range (simultaneousFiberEmbedding D ⟨x, hx⟩).continuous
  · rw [simultaneousFiber_eq_singleton D hx]
    exact isPreconnected_singleton

instance [CompactSpace X] [ConnectedSpace X] : ConnectedSpace (Simultaneous D) := by
  have h : IsPreconnected (univ : Set (Simultaneous D)) := by
    simpa using isPreconnected_preimage_of_connectedFibers
      (simultaneousProjection D).continuous.isClosedMap
      (hasConnectedFibers_simultaneousProjection D) isPreconnected_univ
      (by simp [range_eq_univ.mpr (surjective_simultaneousProjection D)])
  let : PreconnectedSpace (Simultaneous D) := preconnectedSpace_iff_univ.mpr h
  exact ⟨(surjective_simultaneousProjection D).nonempty⟩

/-- Forgetting all but one height gives the corresponding actual single-point resolution. -/
def singleCoordinate (d : D) : C(Simultaneous D, Resolution d.val) :=
  ⟨fun z ↦ ⟨(z.val.1, (z.val.2 d).val), (z.val.2 d).property, z.property d⟩,
    ((continuous_fst.comp continuous_subtypeVal).prodMk
      (continuous_subtypeVal.comp ((continuous_apply d).comp
        (continuous_snd.comp continuous_subtypeVal)))).subtype_mk _⟩

end TopologyByExample.SineInsertion

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.HereditarilyDecomposable
section _Consolidated_003

/-!
# Hereditary decomposability of sine resolutions

Compact monotone images of indecomposable spaces are indecomposable.
Applying this to every subcontinuum shows that a radial sine resolution
preserves hereditary decomposability: an indecomposable subcontinuum projects
to a point, then injects into the real height coordinate and is degenerate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- Every indecomposable subcontinuum is degenerate. -/
def HereditarilyDecomposableSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, IsCompact S → IsPreconnected S → IndecomposableSpace S → S.Subsingleton

/-- A compact monotone surjection preserves indecomposability. -/
theorem IndecomposableSpace.of_surjective_monotone
    {X Y : Type*} [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Y] [T2Space Y]
    (hX : IndecomposableSpace X) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) (hconn : HasConnectedFibers f) : IndecomposableSpace Y := by
  intro A B hAc hA hBc hB hcover
  have hpreA := isPreconnected_preimage_of_connectedFibers hf.isClosedMap hconn hA
    (by simp [range_eq_univ.mpr hs])
  have hpreB := isPreconnected_preimage_of_connectedFibers hf.isClosedMap hconn hB
    (by simp [range_eq_univ.mpr hs])
  have hprecover : (f ⁻¹' A) ∪ (f ⁻¹' B) = univ := by
    rw [← preimage_union, hcover, preimage_univ]
  rcases hX _ _ (hAc.isClosed.preimage hf).isCompact hpreA
      (hBc.isClosed.preimage hf).isCompact hpreB hprecover with h | h
  · left
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hs y
    exact show x ∈ f ⁻¹' A from h.symm ▸ mem_univ x
  · right
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hs y
    exact show x ∈ f ⁻¹' B from h.symm ▸ mem_univ x

/-- An indecomposable compact connected space that injects into the line is degenerate. -/
theorem IndecomposableSpace.subsingleton_of_injective_real
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [T2Space X]
    (hX : IndecomposableSpace X) {f : X → ℝ} (hf : Continuous f)
    (hinj : Function.Injective f) : Subsingleton X := by
  by_contra h
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp h
  let : ConnectedSpace X := ⟨inferInstance⟩
  obtain ⟨e⟩ := exists_homeomorph_unitInterval_of_injective_real hf hinj
  let : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact hX.not_surjective_of_locallyConnected e.symm.continuous e.symm.surjective

/-- A space continuously injected into the real line is hereditarily decomposable. -/
theorem hereditarilyDecomposableSpace_of_injective_real
    {X : Type*} [TopologicalSpace X] [T2Space X] {f : X → ℝ}
    (hf : Continuous f) (hinj : Function.Injective f) : HereditarilyDecomposableSpace X := by
  intro S hSc hS hI
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  have hsub := hI.subsingleton_of_injective_real (hf.comp continuous_subtypeVal)
    (hinj.comp Subtype.val_injective)
  intro x hx y hy
  exact congrArg Subtype.val (@Subsingleton.elim S hsub ⟨x, hx⟩ ⟨y, hy⟩)

/-- The real line is hereditarily decomposable. -/
theorem hereditarilyDecomposableSpace_real : HereditarilyDecomposableSpace ℝ :=
  hereditarilyDecomposableSpace_of_injective_real continuous_id Function.injective_id

namespace SineInsertion

variable {X : Type*} [MetricSpace X]

/-- A radial sine point resolution preserves hereditary decomposability. -/
theorem hereditarilyDecomposableSpace_resolution (hX : HereditarilyDecomposableSpace X)
    (p : X) : HereditarilyDecomposableSpace (Resolution p) := by
  intro S hSc hS hI
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  let R := projection p '' S
  let q : S → R := fun z ↦ ⟨projection p z.val, mem_image_of_mem _ z.property⟩
  have hq : Continuous q :=
    ((projection p).continuous.comp continuous_subtypeVal).subtype_mk _
  have hqs : Function.Surjective q := by
    rintro ⟨_, z, hz, rfl⟩
    exact ⟨⟨z, hz⟩, rfl⟩
  have hqconn : HasConnectedFibers q := by
    intro y
    convert hasConnectedFibers_restriction p hSc hS y.val using 1
    ext z
    simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff, q]
  have hR : R.Subsingleton := hX R (hSc.image (projection p).continuous)
    (hS.image _ (projection p).continuous.continuousOn)
    (hI.of_surjective_monotone hq hqs hqconn)
  have hinj : Function.Injective (fun z : S ↦ z.val.val.2) := by
    intro a b he
    apply Subtype.ext
    apply Subtype.ext
    apply Prod.ext _ he
    exact hR (mem_image_of_mem _ a.property) (mem_image_of_mem _ b.property)
  have hsub := hI.subsingleton_of_injective_real
    (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)) hinj
  intro x hx y hy
  exact congrArg Subtype.val (@Subsingleton.elim S hsub ⟨x, hx⟩ ⟨y, hy⟩)

end SineInsertion
end TopologyByExample

end
end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.HereditarilyDecomposableInverseLimits
section _Consolidated_004

/-!
# Hereditary decomposability in inverse sequences

If every bonding map remains monotone on each subcontinuum, the same is true
of each inverse-limit projection. Restrict to the actual coordinate images
of the subcontinuum and use the compact coordinate-determination theorem.
Indecomposable subcontinua then have singleton images in every hereditarily
decomposable factor, and hence are themselves singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- A map remains monotone after restricting its domain to any subcontinuum. -/
def HasHereditarilyConnectedFibers {X Y : Type*} [TopologicalSpace X] (f : X → Y) : Prop :=
  ∀ S : Set X, IsCompact S → IsPreconnected S →
    HasConnectedFibers (fun z : S ↦ f z.val)

namespace SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)] [∀ n, T2Space (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- Hereditary connectedness of bonding fibres passes to all limit projections. -/
theorem hasHereditarilyConnectedFibers_projection
    (hf : ∀ n, HasHereditarilyConnectedFibers (f n)) (n : ℕ) :
    HasHereditarilyConnectedFibers (projection f n) := by
  intro S hSc hS x
  let Q : ∀ m, Set (X m) := fun m ↦ projection f m '' S
  have hQc (m : ℕ) : IsCompact (Q m) := hSc.image (projection f m).continuous
  have hQconn (m : ℕ) : IsPreconnected (Q m) :=
    hS.image _ (projection f m).continuous.continuousOn
  have hQ (m : ℕ) : MapsTo (f m) (Q (m + 1)) (Q m) := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨z, hz, (bonding_projection f m z).symm⟩
  let g := restrictBonding f Q hQ
  let : ∀ m, CompactSpace (Q m) := fun m ↦ isCompact_iff_compactSpace.mp (hQc m)
  have hgs (m : ℕ) : Function.Surjective (g m) := by
    rintro ⟨_, z, hz, rfl⟩
    exact ⟨⟨projection f (m + 1) z, mem_image_of_mem _ hz⟩,
      Subtype.ext (bonding_projection f m z)⟩
  have hgm (m : ℕ) : HasConnectedFibers (g m) := by
    intro y
    convert hf m _ (hQc (m + 1)) (hQconn (m + 1)) y.val using 1
    ext z
    simp only [restrictBonding, ContinuousMap.coe_mk, mem_preimage, mem_singleton_iff,
        Subtype.ext_iff, g]
  let K := restrictInclusion f Q hQ
  have hKr : range K = S := by
    rw [range_restrictInclusion]
    ext z
    exact (mem_compact_iff_projections f hSc z).symm
  have hinter : IsPreconnected (S ∩ projection f n ⁻¹' {x}) := by
    by_cases hx : x ∈ Q n
    · let y : Q n := ⟨x, hx⟩
      have he : K '' (projection (X := fun m ↦ Q m) g n ⁻¹' {y}) =
          S ∩ projection f n ⁻¹' {x} := by
        ext z
        constructor
        · rintro ⟨w, hw, rfl⟩
          refine ⟨hKr ▸ mem_range_self w, ?_⟩
          exact congrArg Subtype.val (mem_singleton_iff.mp hw)
        · rintro ⟨hz, hzx⟩
          obtain ⟨w, rfl⟩ := hKr.symm ▸ hz
          exact ⟨w, Subtype.ext (mem_singleton_iff.mp hzx), rfl⟩
      rw [← he]
      exact (hasConnectedFibers_projection (X := fun m ↦ Q m) g hgs hgm n y).image
        K K.continuous.continuousOn
    · have he : S ∩ projection f n ⁻¹' {x} = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro z ⟨hz, hzx⟩
        exact hx ⟨z, hz, mem_singleton_iff.mp hzx⟩
      rw [he]
      exact isPreconnected_empty
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' ((fun z : S ↦ projection f n z.val) ⁻¹' {x}) =
      S ∩ projection f n ⁻¹' {x} := by
    ext z
    simp only [mem_image, mem_preimage, mem_singleton_iff, and_comm, Subtype.exists,
        exists_and_left, exists_prop, exists_eq_left, mem_inter_iff]
  rw [he]
  exact hinter

/-- Hereditarily decomposable factors and hereditary monotone bonds have
a hereditarily decomposable inverse limit. -/
theorem hereditarilyDecomposableSpace
    (hX : ∀ n, HereditarilyDecomposableSpace (X n))
    (hf : ∀ n, HasHereditarilyConnectedFibers (f n)) :
    HereditarilyDecomposableSpace (Limit f) := by
  intro S hSc hS hI
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  have hcoord (n : ℕ) : (projection f n '' S).Subsingleton := by
    let R := projection f n '' S
    let q : S → R := fun z ↦ ⟨projection f n z.val, mem_image_of_mem _ z.property⟩
    have hq : Continuous q :=
      ((projection f n).continuous.comp continuous_subtypeVal).subtype_mk _
    have hqs : Function.Surjective q := by
      rintro ⟨_, z, hz, rfl⟩
      exact ⟨⟨z, hz⟩, rfl⟩
    have hqc : HasConnectedFibers q := by
      intro y
      convert hasHereditarilyConnectedFibers_projection f hf n S hSc hS y.val using 1
      ext z
      simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff, q]
    exact hX n R (hSc.image (projection f n).continuous)
      (hS.image _ (projection f n).continuous.continuousOn)
      (hI.of_surjective_monotone hq hqs hqc)
  intro a ha b hb
  apply Subtype.ext
  funext n
  exact hcoord n (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)

end SequentialInverseLimit
end TopologyByExample

end
end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.SimultaneousSineResolutionAtomic
section _Consolidated_005

/-!
# Atomic fibres of simultaneous resolutions

Forgetting all but one height reduces the crossing and path arguments to
the single-point resolution. Distinct indexing forces the other coordinates,
so a subcontinuum crossing an exceptional fibre contains its whole interval.
Selecting a continuumwise-dense set therefore makes every path project
constantly to the preceding space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- A set meets every nondegenerate subcontinuum. -/
def IsContinuumwiseDense {X : Type*} [TopologicalSpace X] (D : Set X) : Prop :=
  ∀ S : Set X, IsCompact S → IsPreconnected S → ¬S.Subsingleton → (S ∩ D).Nonempty

namespace SineInsertion

variable {X : Type*} [MetricSpace X] (D : Set X)

/-- Over a selected point its own height is the only free coordinate. -/
theorem eq_of_selected_projection {d : D} {z w : Simultaneous D}
    (hz : simultaneousProjection D z = d.val) (hw : simultaneousProjection D w = d.val)
    (he : (z.val.2 d).val = (w.val.2 d).val) : z = w := by
  apply Subtype.ext
  apply Prod.ext (hz.trans hw.symm)
  funext e
  apply Subtype.ext
  by_cases hed : e = d
  · subst e
    exact he
  · have hze : z.val.1 ≠ e.val := fun h ↦ hed (Subtype.ext (h.symm.trans hz))
    have hwe : w.val.1 ≠ e.val := fun h ↦ hed (Subtype.ext (h.symm.trans hw))
    rw [(z.property e).resolve_left hze, (w.property e).resolve_left hwe]
    exact congrArg (fun x ↦ Real.sin (dist x e.val)⁻¹) (hz.trans hw.symm)

/-- A subcontinuum crossing a selected fibre contains that whole interval. -/
theorem simultaneousFiber_subset_of_crossing {S : Set (Simultaneous D)} (hSc : IsCompact S)
    (hS : IsPreconnected S) {d : D} {a b : Simultaneous D} (ha : a ∈ S) (hb : b ∈ S)
    (hap : simultaneousProjection D a = d.val) (hbp : simultaneousProjection D b ≠ d.val) :
    simultaneousProjection D ⁻¹' {d.val} ⊆ S := by
  let c := singleCoordinate D d
  have hfull := fiber_subset_of_crossing d.val (hSc.image c.continuous)
    (hS.image c c.continuous.continuousOn) (mem_image_of_mem c ha) (mem_image_of_mem c hb)
    hap hbp
  intro z hz
  obtain ⟨w, hw, he⟩ := hfull (show c z ∈ projection d.val ⁻¹' {d.val} from hz)
  have hwp : simultaneousProjection D w = d.val :=
    (congrArg (projection d.val) he).trans hz
  have hheight : (w.val.2 d).val = (z.val.2 d).val :=
    congrArg (fun u : Resolution d.val ↦ u.val.2) he
  exact eq_of_selected_projection D hwp hz hheight ▸ hw

/-- Every subcontinuum meets a simultaneous projection fibre in a connected set. -/
theorem isPreconnected_inter_simultaneousFiber {S : Set (Simultaneous D)} (hSc : IsCompact S)
    (hS : IsPreconnected S) (x : X) :
    IsPreconnected (S ∩ simultaneousProjection D ⁻¹' {x}) := by
  by_cases hx : x ∈ D
  · by_cases hsub : S ⊆ simultaneousProjection D ⁻¹' {x}
    · simpa only [inter_eq_left.mpr hsub] using hS
    · obtain ⟨b, hb, hbp⟩ := not_subset.mp hsub
      by_cases hne : (S ∩ simultaneousProjection D ⁻¹' {x}).Nonempty
      · obtain ⟨a, ha, hap⟩ := hne
        have hfull := simultaneousFiber_subset_of_crossing D hSc hS (d := ⟨x, hx⟩)
          ha hb hap hbp
        rw [inter_eq_right.mpr hfull]
        exact hasConnectedFibers_simultaneousProjection D x
      · rw [not_nonempty_iff_eq_empty.mp hne]
        exact isPreconnected_empty
  · rw [simultaneousFiber_eq_singleton D hx]
    exact (show (S ∩ {simultaneousGraphPoint D x}).Subsingleton from
      fun _ ha _ hb ↦ (mem_singleton_iff.mp ha.2).trans
        (mem_singleton_iff.mp hb.2).symm).isPreconnected

/-- Simultaneous projection remains monotone on every subcontinuum. -/
theorem hasHereditarilyConnectedFibers_simultaneousProjection :
    HasHereditarilyConnectedFibers (simultaneousProjection D) := by
  intro S hSc hS x
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' ((fun z : S ↦ simultaneousProjection D z.val) ⁻¹' {x}) =
      S ∩ simultaneousProjection D ⁻¹' {x} := by
    ext z
    simp only [mem_image, mem_preimage, mem_singleton_iff, and_comm, Subtype.exists,
        exists_and_left, exists_prop, exists_eq_left, mem_inter_iff]
  rw [he]
  exact isPreconnected_inter_simultaneousFiber D hSc hS x

/-- Simultaneous resolution preserves hereditary decomposability. -/
theorem hereditarilyDecomposableSpace_simultaneous (hX : HereditarilyDecomposableSpace X) :
    HereditarilyDecomposableSpace (Simultaneous D) := by
  intro S hSc hS hI
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  let R := simultaneousProjection D '' S
  let q : S → R := fun z ↦ ⟨simultaneousProjection D z.val, mem_image_of_mem _ z.property⟩
  have hq : Continuous q :=
    ((simultaneousProjection D).continuous.comp continuous_subtypeVal).subtype_mk _
  have hqs : Function.Surjective q := by
    rintro ⟨_, z, hz, rfl⟩
    exact ⟨⟨z, hz⟩, rfl⟩
  have hqc : HasConnectedFibers q := by
    intro y
    convert hasHereditarilyConnectedFibers_simultaneousProjection D S hSc hS y.val using 1
    ext z
    simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff, q]
  have hR : R.Subsingleton := hX R (hSc.image (simultaneousProjection D).continuous)
    (hS.image _ (simultaneousProjection D).continuous.continuousOn)
    (hI.of_surjective_monotone hq hqs hqc)
  by_cases hne : S.Nonempty
  · obtain ⟨a, ha⟩ := hne
    have hsame (z : S) : simultaneousProjection D z.val = simultaneousProjection D a :=
      hR (mem_image_of_mem _ z.property) (mem_image_of_mem _ ha)
    by_cases hd : simultaneousProjection D a ∈ D
    · let d : D := ⟨simultaneousProjection D a, hd⟩
      have hinj : Function.Injective (fun z : S ↦ (z.val.val.2 d).val) := by
        intro z w he
        exact Subtype.ext (eq_of_selected_projection D (hsame z) (hsame w) he)
      have hsub := hI.subsingleton_of_injective_real
        (continuous_subtypeVal.comp ((continuous_apply d).comp
          (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)))) hinj
      intro z hz w hw
      exact congrArg Subtype.val (@Subsingleton.elim S hsub ⟨z, hz⟩ ⟨w, hw⟩)
    · intro z hz w hw
      have hz' := hsame ⟨z, hz⟩
      have hw' := hsame ⟨w, hw⟩
      have hsingleton := simultaneousFiber_eq_singleton D hd
      change z ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D a} at hz'
      change w ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D a} at hw'
      rw [hsingleton] at hz' hw'
      exact (mem_singleton_iff.mp hz').trans (mem_singleton_iff.mp hw').symm
  · rw [not_nonempty_iff_eq_empty.mp hne]
    exact subsingleton_empty

/-- Resolving a continuumwise-dense set makes every path project to one point. -/
theorem simultaneousProjection_eq_of_joined (hD : IsContinuumwiseDense D)
    {a b : Simultaneous D} (h : Joined a b) :
    simultaneousProjection D a = simultaneousProjection D b := by
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by norm_num⟩)
  by_contra hne
  let γ := h.somePath
  let g : unitInterval → X := fun t ↦ simultaneousProjection D (γ t)
  have hg : Continuous g := (simultaneousProjection D).continuous.comp γ.continuous
  have hgn : ¬(range g).Subsingleton := by
    intro hs
    apply hne
    exact hs ⟨0, by simp [g, γ]⟩ ⟨1, by simp [g, γ]⟩
  obtain ⟨x, ⟨t, ht⟩, hx⟩ := hD (range g) (isCompact_range hg)
    (isPreconnected_range hg) hgn
  let d : D := ⟨x, hx⟩
  have hstart : projection d.val (singleCoordinate D d (γ t)) = d.val := ht
  have hleft := projection_eq_of_joined d.val
    (((PathConnectedSpace.joined t 0).map γ.continuous).map (singleCoordinate D d).continuous)
    hstart
  have hright := projection_eq_of_joined d.val
    (((PathConnectedSpace.joined t 1).map γ.continuous).map (singleCoordinate D d).continuous)
    hstart
  apply hne
  simpa only [simultaneousProjection, ContinuousMap.coe_mk, projection, singleCoordinate,
      Path.source, Path.target] using hleft.trans hright.symm

end SineInsertion
end TopologyByExample

end
end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.SineResolutionSelectedSets
section _Consolidated_006

/-!
# The next countable continuumwise-dense selected set

Take rational heights on each inserted interval. A subcontinuum with
nondegenerate projection contains a whole selected fibre by atomicity.
A vertical nondegenerate subcontinuum has an interval of heights and hence
contains a rational height. This constructs the next selected set rather
than assuming a new continuumwise-dense set exists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.SineInsertion

variable {X : Type*} [MetricSpace X] (D : Set X)

/-- The rational heights in the inserted interval. -/
def rationalHeights : Set Height := Subtype.val ⁻¹' range (fun q : ℚ ↦ (q : ℝ))

/-- The set of rational heights is countable. -/
theorem countable_rationalHeights : rationalHeights.Countable :=
  (countable_range (fun q : ℚ ↦ (q : ℝ))).preimage Subtype.val_injective

/-- The next selected set consists of rational points on all inserted fibres. -/
def nextSelected : Set (Simultaneous D) :=
  ⋃ d : D, simultaneousFiberEmbedding D d '' rationalHeights

/-- A countable collection of inserted intervals supplies a countable next selected set. -/
theorem countable_nextSelected [Countable D] : (nextSelected D).Countable :=
  countable_iUnion fun d ↦ countable_rationalHeights.image (simultaneousFiberEmbedding D d)

/-- The next selected set meets every nondegenerate subcontinuum. -/
theorem isContinuumwiseDense_nextSelected (hD : IsContinuumwiseDense D) :
    IsContinuumwiseDense (nextSelected D) := by
  intro S hSc hS hSn
  let R := simultaneousProjection D '' S
  have hRc : IsCompact R := hSc.image (simultaneousProjection D).continuous
  have hR : IsPreconnected R := hS.image _ (simultaneousProjection D).continuous.continuousOn
  by_cases hRn : R.Subsingleton
  · obtain ⟨a, ha, b, hb, hab⟩ := Set.not_subsingleton_iff.mp hSn
    let x := simultaneousProjection D a
    have hsame (z : Simultaneous D) (hz : z ∈ S) : simultaneousProjection D z = x :=
      hRn (mem_image_of_mem _ hz) (mem_image_of_mem _ ha)
    have hx : x ∈ D := by
      by_contra hx
      have hsingle := simultaneousFiber_eq_singleton D hx
      have ha' : a ∈ simultaneousProjection D ⁻¹' {x} := hsame a ha
      have hb' : b ∈ simultaneousProjection D ⁻¹' {x} := hsame b hb
      rw [hsingle] at ha' hb'
      exact hab ((mem_singleton_iff.mp ha').trans (mem_singleton_iff.mp hb').symm)
    let d : D := ⟨x, hx⟩
    let H : Simultaneous D → ℝ := fun z ↦ (z.val.2 d).val
    have hH : Continuous H := continuous_subtypeVal.comp ((continuous_apply d).comp
      (continuous_snd.comp continuous_subtypeVal))
    have hne : H a ≠ H b := fun he ↦ hab
      (eq_of_selected_projection D (hsame a ha) (hsame b hb) he)
    have hrat : ∃ z ∈ S, ∃ q : ℚ, H z = q := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
        obtain ⟨z, hz, he⟩ := (hS.image H hH.continuousOn).Icc_subset
          (mem_image_of_mem H ha) (mem_image_of_mem H hb) ⟨hq1.le, hq2.le⟩
        exact ⟨z, hz, q, he⟩
      · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
        obtain ⟨z, hz, he⟩ := (hS.image H hH.continuousOn).Icc_subset
          (mem_image_of_mem H hb) (mem_image_of_mem H ha) ⟨hq1.le, hq2.le⟩
        exact ⟨z, hz, q, he⟩
    obtain ⟨z, hz, q, hq⟩ := hrat
    have he : simultaneousFiberEmbedding D d (z.val.2 d) = z := by
      apply eq_of_selected_projection D (d := d)
        (z := simultaneousFiberEmbedding D d (z.val.2 d)) rfl (hsame z hz)
      simp only [simultaneousFiberEmbedding, ContinuousMap.coe_mk, Function.update_self]
    exact ⟨z, hz, mem_iUnion.mpr ⟨d, z.val.2 d, ⟨q, hq.symm⟩, he⟩⟩
  · obtain ⟨x, ⟨a, ha, hax⟩, hx⟩ := hD R hRc hR hRn
    have hbad : ∃ b ∈ S, simultaneousProjection D b ≠ x := by
      by_contra hbad
      push Not at hbad
      apply hRn
      rintro y ⟨b, hb, rfl⟩ z ⟨c, hc, rfl⟩
      exact (hbad b hb).trans (hbad c hc).symm
    obtain ⟨b, hb, hbx⟩ := hbad
    let d : D := ⟨x, hx⟩
    let t : Height := ⟨0, by norm_num⟩
    have hfull := simultaneousFiber_subset_of_crossing D hSc hS (d := d) ha hb hax hbx
    refine ⟨simultaneousFiberEmbedding D d t, hfull rfl, ?_⟩
    exact mem_iUnion.mpr ⟨d, t, ⟨0, by simp [t]⟩, rfl⟩

end TopologyByExample.SineInsertion

end
end
end _Consolidated_006
