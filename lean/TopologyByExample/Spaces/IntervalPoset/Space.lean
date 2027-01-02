/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.IntervalPoset.Basic
public import TopologyByExample.Theorems.LowerSetHomeomorphisms
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The lower set topology on the intervals of the open long ray

The space of all intervals of the open long ray, ordered by inclusion, has the lower sets as its
open sets. Its homeomorphisms are the automorphisms of the order, and these are induced by the
automorphisms of the ray. So the space is homogeneous, and each homeomorphism has a fixed point.
The stabiliser of an interval is open in the compact-open topology, since it is determined by three
inequalities. This makes composition and inversion continuous. A homeomorphism that moves an
interval to a smaller one cannot be the identity outside the least neighbourhood of the interval,
so the space is not strongly locally homogeneous. Every dense set contains a part of each of
uncountably many disjoint intervals, so the space is not separable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The intervals of the open long ray, ordered by inclusion, with the lower sets as open sets. -/
@[expose] def IntervalLongRay : Type := WithLowerSet IntervalPoset.Arc

namespace IntervalLongRay

open IntervalPoset LowerSetHomeo

/-- The open sets are the lower sets. -/
instance : TopologicalSpace IntervalLongRay := inferInstanceAs (TopologicalSpace (WithLowerSet Arc))

private abbrev X := WithLowerSet Arc

private theorem exists_smaller (A : Arc) : ∃ B : Arc, B < A := by
  obtain ⟨c, h1, h2⟩ := exists_between A.lt
  have h : (⟨A.left, c, h1⟩ : Arc) ≤ A := ⟨le_rfl, h2.le⟩
  exact ⟨_, lt_of_le_of_ne h fun he ↦ h2.ne (congrArg Arc.right he)⟩

private theorem exists_arc_above (a : OpenLongRay) : ∃ A : Arc, a < A.left := by
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨c, hc⟩ := exists_gt b
  exact ⟨⟨b, c, hc⟩, hb⟩

private instance : Nonempty Arc := ⟨(exists_arc_above default).choose⟩

private instance : IsDirectedOrder Arc := ⟨fun A B ↦
  ⟨⟨min A.left B.left, max A.right B.right,
    (min_le_left _ _).trans_lt (A.lt.trans_le (le_max_left _ _))⟩,
    ⟨min_le_left _ _, le_max_left _ _⟩, ⟨min_le_right _ _, le_max_right _ _⟩⟩⟩

/-- The space has two points. -/
instance nontrivial : Nontrivial IntervalLongRay := by
  obtain ⟨A⟩ : Nonempty Arc := inferInstance
  obtain ⟨B, hB⟩ := exists_smaller A
  exact ⟨⟨B, A, hB.ne⟩⟩

/-- The space is T₀. -/
instance t0Space : T0Space IntervalLongRay := LowerSetHomeo.t0Space (P := Arc)

/-- Intersections of lower sets are lower sets. -/
instance alexandrovDiscrete : AlexandrovDiscrete IntervalLongRay :=
  inferInstanceAs (AlexandrovDiscrete (WithLowerSet Arc))

/-- Some point is not closed. -/
theorem not_t1Space : ¬T1Space IntervalLongRay := by
  obtain ⟨A⟩ : Nonempty Arc := inferInstance
  obtain ⟨B, hB⟩ := exists_smaller A
  exact LowerSetHomeo.not_t1Space hB

/-- Two intervals lie in a common one, so the space is connected. -/
instance preconnectedSpace : PreconnectedSpace IntervalLongRay :=
  LowerSetHomeo.preconnectedSpace (P := Arc)

/-- A countable family of intervals is bounded, and a dense one is not. -/
theorem not_separableSpace : ¬SeparableSpace IntervalLongRay := by
  rintro ⟨D, hDc, hD⟩
  obtain ⟨u, hu⟩ := OpenLongRay.bddAbove_of_countable (hDc.image Arc.left)
  obtain ⟨A, hA⟩ := exists_arc_above u
  obtain ⟨B, hB, hBA⟩ := exists_le_of_dense (P := Arc) hD A
  exact (hA.trans_le (show A.left ≤ Arc.left B from hBA.1)).not_ge (hu (mem_image_of_mem _ hB))

/-- The automorphisms of the ray act transitively on the intervals. -/
instance homogeneousSpace : HomogeneousSpace IntervalLongRay := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨e, he⟩ := exists_lift_eq a b
  exact ⟨ofOrderIso (lift e), he⟩

/-- Every homeomorphism has a fixed point. -/
instance homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty IntervalLongRay := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨a, ha⟩ := IntervalPoset.exists_apply_eq (toOrderIso (P := Arc) h)
  exact ⟨a, ha⟩

/-- Moving an interval to a smaller one moves some point outside its least neighbourhood. -/
theorem not_stronglyLocallyHomogeneousSpace : ¬StronglyLocallyHomogeneousSpace IntervalLongRay := by
  obtain ⟨A⟩ : Nonempty Arc := inferInstance
  obtain ⟨B, hB⟩ := exists_smaller A
  exact LowerSetHomeo.not_stronglyLocallyHomogeneousSpace hB

section CompactOpen

attribute [local instance] compactOpenHomeoTopology

private theorem isOpen_le (a b : X) : IsOpen {f : X ≃ₜ X | f a ≤ b} := by
  have h1 : IsOpen {f : C(X, X) | MapsTo f {a} (Iic b)} :=
    ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton (isOpen_Iic b)
  have h2 : IsOpen (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {a} (Iic b)}) :=
    h1.preimage continuous_induced_dom
  convert! h2 using 1
  ext f
  exact (singleton_subset_iff (s := f ⁻¹' Iic b)).symm

private theorem eventually_eq (f : X ≃ₜ X) (a : X) : ∀ᶠ g in 𝓝 f, g a = f a := by
  obtain ⟨B, C, hBC⟩ := exists_test (WithLowerSet.ofLowerSet a)
  let b : X := WithLowerSet.toLowerSet B
  let c : X := WithLowerSet.toLowerSet C
  have h (x : X) : ∀ᶠ g in 𝓝 f, g x ≤ f x := (isOpen_le x (f x)).mem_nhds (le_refl (f x))
  filter_upwards [h a, h b, h c] with g ha hb hc
  have key {x : X} (hx : g x ≤ f x) : (g.trans f.symm) x ≤ x := by
    have := (le_iff f.symm).2 hx
    rwa [f.symm_apply_apply] at this
  have h1 : (g.trans f.symm) a = a :=
    hBC (toOrderIso (g.trans f.symm)) (key ha) (key hb) (key hc)
  exact f.symm_apply_eq.1 h1

/-- A map into the homeomorphisms is continuous if the images of points are locally constant. -/
private theorem continuous_of_eventually {T : Type} [TopologicalSpace T] {F : T → X ≃ₜ X}
    (h : ∀ t a, ∀ᶠ s in 𝓝 t, F s a = F t a) : Continuous F := by
  refine continuous_induced_rng.2 (ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_)
  rw [isOpen_iff_mem_nhds]
  intro t ht
  obtain ⟨s, hsK, hs⟩ := hK.elim_nhds_subcover (fun a ↦ Iic a)
    fun a _ ↦ (isOpen_Iic a).mem_nhds (mem_Iic.2 le_rfl)
  filter_upwards [(Filter.eventually_all_finset s).2 fun a _ ↦ h t a] with r hr
  intro x hx
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hs hx)
  have h1 : F r x ≤ F r a := (le_iff (F r)).2 hxa
  rw [hr a ha] at h1
  exact mem_of_le hU h1 (ht (hsK a ha))

/-- Composition and inversion of homeomorphisms are continuous in the compact-open topology, since
the stabilisers of points are open. -/
instance compactOpenHomeoGroup : CompactOpenHomeoGroup IntervalLongRay := by
  change CompactOpenHomeoGroup X
  constructor
  · refine continuous_of_eventually fun p a ↦ ?_
    have h1 : ∀ᶠ q in 𝓝 p, q.1 a = p.1 a := continuous_fst.continuousAt (eventually_eq p.1 a)
    have h2 : ∀ᶠ q in 𝓝 p, q.2 (p.1 a) = p.2 (p.1 a) :=
      continuous_snd.continuousAt (eventually_eq p.2 (p.1 a))
    filter_upwards [h1, h2] with q h1 h2
    exact (congrArg q.2 h1).trans h2
  · refine continuous_of_eventually fun f a ↦ ?_
    filter_upwards [eventually_eq f (f.symm a)] with g hg
    rw [f.apply_symm_apply] at hg
    exact g.symm_apply_eq.2 hg.symm

end CompactOpen

end IntervalLongRay

end TopologyByExample
