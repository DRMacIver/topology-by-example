/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HahnMazurkiewicz
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin017
public import TopologyByExample.Theorems.TinyBundle037
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Analysis.Convex.PathConnected

/-!
# `TopologyByExample.Theorems.TinyBundle052`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ArcLikeOntoRepresentation
section _Consolidated_001

/-!
# Arc-like continua as inverse limits of arcs with onto bonds

Uniformly small construction errors keep every actual coordinate image
nondegenerate. Restricting the system to those images makes the bonding maps
onto. Each image is a compact connected subset of the real interval and hence
an arc; coordinate conjugacies give an inverse sequence of unit intervals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.InverseApproximation
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Small uniform construction errors force every actual coordinate image to be nondegenerate. -/
theorem nontrivial_projection_range (D : ApproximateSystem X)
    (hsmall : ∀ i, D.radius i ≤ 1 / 8) (i : ℕ) :
    Nontrivial (range (projection (X := fun _ ↦ I) D.bonding i)) := by
  obtain ⟨x, hx⟩ := D.onto i 0
  obtain ⟨y, hy⟩ := D.onto i 1
  let a : range (projection (X := fun _ ↦ I) D.bonding i) :=
    ⟨D.limitCoordinate i x, ⟨D.limitMap x, rfl⟩⟩
  let b : range (projection (X := fun _ ↦ I) D.bonding i) :=
    ⟨D.limitCoordinate i y, ⟨D.limitMap y, rfl⟩⟩
  refine ⟨⟨a, b, ?_⟩⟩
  intro he
  have he' : D.limitCoordinate i x = D.limitCoordinate i y := congrArg Subtype.val he
  have htri := dist_triangle (D.coordinate i x) (D.limitCoordinate i x) (D.coordinate i y)
  have herrx := D.dist_coordinate_limit_le i x
  have herry := D.dist_coordinate_limit_le i y
  rw [he'] at htri herrx
  rw [dist_comm (D.limitCoordinate i y)] at htri
  have hdist : dist (D.coordinate i x) (D.coordinate i y) = 1 := by
    rw [hx, hy]
    norm_num [Subtype.dist_eq, Real.dist_eq]
  rw [hdist] at htri
  linarith [hsmall i]

/-- An arc-like compact metric space is homeomorphic to an inverse limit of unit intervals
with surjective bonding maps. -/
theorem HasIntervalMaps.exists_onto_inverse_limit_homeomorph (hX : HasIntervalMaps X) :
    ∃ f : ℕ → C(I, I), (∀ n, Function.Surjective (f n)) ∧
      Nonempty (X ≃ₜ Limit (X := fun _ ↦ I) f) := by
  classical
  obtain ⟨D, hsmall, _⟩ := hX.exists_smallRadiusSystem
  let S : ℕ → Set I := fun n ↦ range (projection (X := fun _ ↦ I) D.bonding n)
  let : ∀ n, CompactSpace (S n) := fun n ↦ isCompact_iff_compactSpace.mp
    (isCompact_range (projection (X := fun _ ↦ I) D.bonding n).continuous)
  let : ∀ n, ConnectedSpace (S n) := fun n ↦ isConnected_iff_connectedSpace.mp
    (isConnected_projection_range (X := fun _ ↦ I) D.bonding n)
  let : ∀ n, Nontrivial (S n) := nontrivial_projection_range D hsmall
  have he (n : ℕ) : Nonempty (S n ≃ₜ I) :=
    exists_homeomorph_unitInterval_of_injective_real
      (continuous_subtypeVal.comp continuous_subtypeVal)
      (Subtype.val_injective.comp Subtype.val_injective)
  let e : ∀ n, S n ≃ₜ I := fun n ↦ (he n).some
  let g := restrictBonding (X := fun _ ↦ I) D.bonding S
    (mapsTo_projection_ranges (X := fun _ ↦ I) D.bonding)
  have hg : ∀ n, Function.Surjective (g n) :=
    surjective_restrict_projection_ranges (X := fun _ ↦ I) D.bonding
  let j := restrictInclusion (X := fun _ ↦ I) D.bonding S
    (mapsTo_projection_ranges (X := fun _ ↦ I) D.bonding)
  have hj : Function.Bijective j :=
    ⟨injective_restrictInclusion (X := fun _ ↦ I) D.bonding S
      (mapsTo_projection_ranges (X := fun _ ↦ I) D.bonding),
      surjective_restrictInclusion_projection_ranges (X := fun _ ↦ I) D.bonding⟩
  let J : Limit (X := fun n ↦ S n) g ≃ₜ Limit (X := fun _ ↦ I) D.bonding :=
    j.continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective j hj)
  let f := conjugateBonding (X := fun n ↦ S n) (Y := fun _ ↦ I) g e
  let E : Limit (X := fun n ↦ S n) g ≃ₜ Limit (X := fun _ ↦ I) f :=
    homeomorphOfConjugacy g f e (conjugateBonding_apply g e)
  exact ⟨f, surjective_conjugateBonding g e hg, ⟨D.homeomorph.trans (J.symm.trans E)⟩⟩

end TopologyByExample.ArcLike
end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.Dendrites
section _Consolidated_002

/-!
# `TopologyByExample.Theorems.Dendrites`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.UniqueArcs
section _Consolidated_001

/-!
# Uniqueness of arcs in a space without simple closed curves

An excursion of one injective path outside another has boundary endpoints on
the second path. The two corresponding subarcs meet only at their endpoints
and therefore form a simple closed curve. Excluding such curves makes the
range of an arc uniquely determined by its endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample

/-- Reparametrize the part of a path between any two parameter values. -/
def arcSubpath {X : Type*} [TopologicalSpace X] {a b : X}
    (p : Path a b) (s t : I) : Path (p s) (p t) where
  toFun u := p.extend (Path.segment (s : ℝ) (t : ℝ) u)
  continuous_toFun := p.continuous_extend.comp (Path.segment (s : ℝ) (t : ℝ)).continuous
  source' := by simp
  target' := by simp

/-- A real line segment between interval points stays in the unit interval. -/
theorem arcSubpath_parameter_mem (s t u : I) : Path.segment (s : ℝ) (t : ℝ) u ∈ I := by
  apply (convex_Icc (𝕜 := ℝ) (0 : ℝ) 1).segment_subset s.property t.property
  rw [← Path.range_segment]
  exact mem_range_self u

/-- Subpaths use points only from the original path. -/
theorem range_arcSubpath_subset {X : Type*} [TopologicalSpace X] {a b : X}
    (p : Path a b) (s t : I) : range (arcSubpath p s t) ⊆ range p := by
  rintro z ⟨u, rfl⟩
  exact ⟨⟨_, arcSubpath_parameter_mem s t u⟩, (p.extend_apply _).symm⟩

/-- An injective path has injective nondegenerate subpaths. -/
theorem injective_arcSubpath {X : Type*} [TopologicalSpace X] {a b : X}
    (p : Path a b) (hp : Function.Injective p) (s t : I) (hst : s ≠ t) :
    Function.Injective (arcSubpath p s t) := by
  intro u v he
  change p.extend _ = p.extend _ at he
  rw [p.extend_apply (arcSubpath_parameter_mem s t u),
    p.extend_apply (arcSubpath_parameter_mem s t v)] at he
  exact Path.segment_injective_of_ne (Subtype.coe_injective.ne hst)
    (congrArg Subtype.val (hp he))

/-- An excursion of one arc outside another produces an embedded circle. -/
theorem exists_circle_injection_of_arc_not_subset {X : Type*} [TopologicalSpace X] [T2Space X]
    {a b : X} (p q : Path a b) (hp : Function.Injective p) (hq : Function.Injective q)
    (hnot : ¬ range p ⊆ range q) : ∃ f : C(Circle, X), Function.Injective f := by
  classical
  obtain ⟨z, ⟨t, rfl⟩, ht⟩ := not_subset.mp hnot
  let C : Peano.IntervalClosedSet :=
    { carrier := I ∩ p.extend ⁻¹' range q
      isClosed := isClosed_Icc.inter ((isCompact_range q.continuous).isClosed.preimage
        p.continuous_extend)
      subset_unitInterval := inter_subset_left
      zero_mem := ⟨by norm_num, by simp⟩
      one_mem := ⟨by norm_num, by simp⟩ }
  have htC : (t : ℝ) ∉ C.carrier := by
    intro h
    exact ht (by simpa using h.2)
  let l : I := ⟨C.left t, C.subset_unitInterval (C.left t).property⟩
  let r : I := ⟨C.right t, C.subset_unitInterval (C.right t).property⟩
  have hlr : (l : ℝ) < r := (C.left_lt htC).trans (C.lt_right htC)
  have hlr' : l ≠ r := fun he ↦ (ne_of_lt hlr) (congrArg Subtype.val he)
  have hlmem : p l ∈ range q := by
    have hm : p.extend (l : ℝ) ∈ range q := (C.left t).property.2
    simpa only [Path.extend_extends'] using hm
  have hrmem : p r ∈ range q := by
    have hm : p.extend (r : ℝ) ∈ range q := (C.right t).property.2
    simpa only [Path.extend_extends'] using hm
  obtain ⟨u, hu⟩ := hlmem
  obtain ⟨v, hv⟩ := hrmem
  have huv : u ≠ v := by
    intro he
    exact hlr' (hp (hu.symm.trans ((congrArg q he).trans hv)))
  let p' := arcSubpath p l r
  let q' : Path (p l) (p r) := (arcSubpath q u v).cast hu.symm hv.symm
  apply exists_circle_injection_of_two_arcs p' q'
    (injective_arcSubpath p hp l r hlr') (injective_arcSubpath q hq u v huv)
  rintro w ⟨⟨s, rfl⟩, hq'⟩
  have hwq : p' s ∈ range q := (range_arcSubpath_subset q u v) hq'
  let d : ℝ := Path.segment (l : ℝ) (r : ℝ) s
  have hdI : d ∈ I := arcSubpath_parameter_mem l r s
  have hd : d ∈ Icc (l : ℝ) r := by
    rw [← segment_eq_Icc hlr.le, ← Path.range_segment]
    exact mem_range_self s
  have hdC : d ∈ C.carrier := ⟨hdI, hwq⟩
  have he : d = l ∨ d = r := by
    by_contra h
    push Not at h
    exact C.not_mem_between t ⟨lt_of_le_of_ne hd.1 h.1.symm,
      lt_of_le_of_ne hd.2 h.2⟩ hdC
  change p.extend d ∈ {p l, p r}
  rcases he with he | he <;> simp [he]

/-- In a space without simple closed curves, two arcs with the same endpoints
have the same range. -/
theorem NoSimpleClosedCurve.range_eq {X : Type*} [TopologicalSpace X] [T2Space X]
    (hX : NoSimpleClosedCurve X) {a b : X} (p q : Path a b)
    (hp : Function.Injective p) (hq : Function.Injective q) : range p = range q := by
  apply Subset.antisymm
  · by_contra h
    obtain ⟨f, hf⟩ := exists_circle_injection_of_arc_not_subset p q hp hq h
    exact hX f hf
  · by_contra h
    obtain ⟨f, hf⟩ := exists_circle_injection_of_arc_not_subset q p hq hp h
    exact hX f hf

end TopologyByExample

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.Dendrites
section _Consolidated_002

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
end _Consolidated_002

end _Consolidated_002
