/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointShrinking
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Theorems.LeafBundle027

/-!
# Retraction onto the subspace of closed points

Suppose every point specialises to a closed point, and each neighbourhood of
a closed point contains a closed neighbourhood. Choosing such a specialisation
defines a retraction onto a Hausdorff space. A partition into closed sets gives
each point the same label as its image in this subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- The subspace of closed points. -/
abbrev ClosedPointRetraction.Points (X : Type*) [TopologicalSpace X] :=
  {x : X // IsClosed ({x} : Set X)}

/-- A continuous choice of closed specialisations into a Hausdorff subspace. -/
structure ClosedPointRetraction (X : Type*) [TopologicalSpace X] where
  /-- The chosen closed points. -/
  r : X → ClosedPointRetraction.Points X
  /-- The choice varies continuously. -/
  continuous : Continuous r
  /-- Every point specialises to its chosen point. -/
  specializes : ∀ x, x ⤳ (r x).val
  /-- The closed points form a Hausdorff subspace. -/
  t2 : T2Space (ClosedPointRetraction.Points X)

namespace ClosedPointRetraction

variable {X : Type*} [TopologicalSpace X]

/-- Shrinking neighbourhoods at closed points makes the choice continuous
and separates the closed points from one another. -/
theorem of_shrinking
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X))
    (sh : ∀ p : X, IsClosed ({p} : Set X) → ∀ U : Set X, IsOpen U → p ∈ U →
      ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ closure V ⊆ U) :
    Nonempty (ClosedPointRetraction X) := by
  choose f hf hc using h
  have hcont : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    obtain ⟨V, hv, hpv, hvu⟩ := sh (f x) (hc x) U hu hx
    refine ⟨V, fun z hz ↦ hvu ?_, hv, (specializes_iff_mem_closure.mpr (hf x)).mem_open hv hpv⟩
    exact closure_mono (singleton_subset_iff.mpr hz) (hf z)
  refine ⟨⟨fun x ↦ ⟨f x, hc x⟩, hcont.subtype_mk hc,
    fun x ↦ specializes_iff_mem_closure.mpr (hf x), ⟨fun p q hpq ↦ ?_⟩⟩⟩
  obtain ⟨V, hv, hp, hsub⟩ := sh p.val p.property _ q.property.isOpen_compl
    (fun he ↦ hpq (Subtype.ext he))
  refine ⟨Subtype.val ⁻¹' V, Subtype.val ⁻¹' (closure V)ᶜ, hv.preimage continuous_subtypeVal,
    isClosed_closure.isOpen_compl.preimage continuous_subtypeVal, hp, fun h ↦ hsub h rfl, ?_⟩
  exact (disjoint_compl_right.mono_left subset_closure).preimage Subtype.val

/-- Pseudonormality lets one separate a closed singleton from the complement
of its open neighbourhood. -/
theorem of_pseudonormal [PseudonormalSpace X]
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X)) :
    Nonempty (ClosedPointRetraction X) := by
  refine of_shrinking h fun p hp U hu hx ↦ ?_
  obtain ⟨V, W, hv, hw, hpv, hW, hd⟩ := PseudonormalSpace.out (countable_singleton p) hp
    hu.isClosed_compl (disjoint_compl_right.mono_left (singleton_subset_iff.mpr hx))
  exact ⟨V, hv, hpv rfl, fun _ hz ↦ by_contra fun hn ↦
    disjoint_left.mp (hd.closure_left hw) hz (hW hn)⟩

/-- A compact neighbourhood closure suffices to use collectionwise Hausdorffness
for the same shrinking argument. -/
theorem of_collectionwiseHausdorff [LocallyRelativelyCompactSpace X]
    [CollectionwiseHausdorffSpace X]
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X)) :
    Nonempty (ClosedPointRetraction X) := by
  refine of_shrinking h fun p hp U hu hx ↦ ?_
  have hdisj : Disjoint (closure {p}) Uᶜ := by
    rw [hp.closure_eq]
    exact disjoint_compl_right.mono_left (singleton_subset_iff.mpr hx)
  obtain ⟨V, hv, hpv, hd⟩ := CollectionwiseHausdorffSpace.shrink_of_closedPoints h
    hu.isClosed_compl hdisj
  exact ⟨V, hv, hpv, fun _ hz ↦ by_contra fun hn ↦ disjoint_left.mp hd hz hn⟩

private theorem point_of_t0 [LocallyRelativelyCompactSpace X] [T0Space X] (x : X) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) :=
  closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_locallyRelativelyCompact x)

private theorem point_of_dSpace (hd : VanDouwenDSpace X) (x : X) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) := by
  obtain ⟨y, hy, hxy⟩ := ForbiddenTriples.closed_specialization X hd x
  exact ⟨y, hxy, hy⟩

/-- The retraction for locally relatively compact pseudonormal T₀ spaces. -/
theorem of_t0_pseudonormal [LocallyRelativelyCompactSpace X] [T0Space X] [PseudonormalSpace X] :
    Nonempty (ClosedPointRetraction X) :=
  of_pseudonormal point_of_t0

/-- The retraction for locally relatively compact collectionwise Hausdorff T₀ spaces. -/
theorem of_t0_collectionwiseHausdorff [LocallyRelativelyCompactSpace X] [T0Space X]
    [CollectionwiseHausdorffSpace X] : Nonempty (ClosedPointRetraction X) :=
  of_collectionwiseHausdorff point_of_t0

/-- The retraction for pseudonormal D-spaces in the sense of van Douwen. -/
theorem of_dSpace_pseudonormal [PseudonormalSpace X] (hd : VanDouwenDSpace X) :
    Nonempty (ClosedPointRetraction X) :=
  of_pseudonormal (point_of_dSpace hd)

/-- The retraction for locally relatively compact collectionwise Hausdorff D-spaces. -/
theorem of_dSpace_collectionwiseHausdorff [LocallyRelativelyCompactSpace X]
    [CollectionwiseHausdorffSpace X] (hd : VanDouwenDSpace X) :
    Nonempty (ClosedPointRetraction X) :=
  of_collectionwiseHausdorff (point_of_dSpace hd)

variable (h : ClosedPointRetraction X)

/-- A closed point has no other specialisation. -/
theorem fixes (p : Points X) : h.r p.val = p :=
  Subtype.ext ((h.specializes p.val).mem_closed p.property rfl)

/-- Every closed point is in the range of the retraction. -/
theorem surjective : Function.Surjective h.r := fun p ↦ ⟨p.val, h.fixes p⟩

/-- The inclusion of the closed points is a continuous section. -/
theorem isQuotientMap : IsQuotientMap h.r :=
  IsQuotientMap.of_inverse continuous_subtypeVal h.continuous h.fixes

/-- A closed set maps to its trace on the closed points. -/
theorem isClosedMap : IsClosedMap h.r := by
  intro F hf
  have he : h.r '' F = Subtype.val ⁻¹' F := by
    refine Subset.antisymm ?_ fun p hp ↦ ⟨p.val, hp, h.fixes p⟩
    rintro _ ⟨x, hx, rfl⟩
    exact (h.specializes x).mem_closed hf hx
  rw [he]
  exact hf.preimage continuous_subtypeVal

/-- An open cover of the preimage can be tested on the closed points alone. -/
theorem isCompact_preimage {A : Set (Points X)} (ha : IsCompact A) :
    IsCompact (h.r ⁻¹' A) := by
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  have hcov : A ⊆ ⋃ i, Subtype.val ⁻¹' U i := by
    intro p hp
    rw [← preimage_iUnion]
    exact hc (show p.val ∈ h.r ⁻¹' A by rw [mem_preimage, h.fixes]; exact hp)
  obtain ⟨s, hs⟩ := ha.elim_finite_subcover _ (fun i ↦ (ho i).preimage continuous_subtypeVal) hcov
  refine ⟨s, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs hx)
  exact mem_iUnion₂.mpr ⟨i, hi, (h.specializes x).mem_open (ho i) hxi⟩

include h

/-- Compactness of the subspace of closed points implies compactness of the space. -/
theorem compactSpace [CompactSpace (Points X)] : CompactSpace X :=
  isCompact_univ_iff.mp (h.isCompact_preimage isCompact_univ)

/-- The image of a compact neighbourhood of a closed point is a compact neighbourhood. -/
theorem weaklyLocallyCompact [WeaklyLocallyCompactSpace X] :
    WeaklyLocallyCompactSpace (Points X) := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨K, hk, hp⟩ := exists_compact_mem_nhds p.val
  refine ⟨h.r '' K, hk.image h.continuous, Filter.mem_of_superset
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds hp) ?_⟩
  exact fun q hq ↦ ⟨q.val, hq, h.fixes q⟩

/-- Connectedness passes to the image. -/
theorem preconnected [PreconnectedSpace X] : PreconnectedSpace (Points X) :=
  h.surjective.denseRange.preconnectedSpace h.continuous

/-- Local connectedness passes to the quotient. -/
theorem locallyConnected [LocallyConnectedSpace X] : LocallyConnectedSpace (Points X) :=
  h.isQuotientMap.isCoinducing.locallyConnectedSpace

variable [PreconnectedSpace X] [LocallyConnectedSpace X]

/-- A closed partition is determined on the subspace of closed points. -/
theorem sigma [WeaklyLocallyCompactSpace X] : RadialMore.SigmaConnected X := by
  have := h.t2
  have := h.weaklyLocallyCompact
  have := h.preconnected
  have := h.locallyConnected
  refine ⟨fun f hf x y ↦ ?_⟩
  have same (z : X) : f (h.r z).val = f z :=
    (h.specializes z).mem_closed (hf (f z)) rfl
  have he := LocalCharts.sigma.out (fun p : Points X ↦ f p.val)
    (fun n ↦ (hf n).preimage continuous_subtypeVal) (h.r x) (h.r y)
  exact (same x).symm.trans (he.trans (same y))

omit h

/-- The σ-connectedness test using pseudonormality and compact point closures. -/
theorem sigma_of_t0_pseudonormal [LocallyRelativelyCompactSpace X] [T0Space X]
    [PseudonormalSpace X] : RadialMore.SigmaConnected X :=
  (of_t0_pseudonormal (X := X)).some.sigma

/-- The σ-connectedness test using collectionwise Hausdorffness and compact point closures. -/
theorem sigma_of_t0_collectionwiseHausdorff [LocallyRelativelyCompactSpace X] [T0Space X]
    [CollectionwiseHausdorffSpace X] : RadialMore.SigmaConnected X :=
  (of_t0_collectionwiseHausdorff (X := X)).some.sigma

/-- A connected, locally connected, weakly locally compact pseudonormal D-space
is σ-connected. -/
theorem sigma_of_dSpace_pseudonormal [WeaklyLocallyCompactSpace X] [PseudonormalSpace X]
    (hd : VanDouwenDSpace X) : RadialMore.SigmaConnected X :=
  (of_dSpace_pseudonormal hd).some.sigma

/-- A connected, locally connected, locally relatively compact collectionwise
Hausdorff D-space is σ-connected. -/
theorem sigma_of_dSpace_collectionwiseHausdorff [LocallyRelativelyCompactSpace X]
    [CollectionwiseHausdorffSpace X] (hd : VanDouwenDSpace X) : RadialMore.SigmaConnected X :=
  (of_dSpace_collectionwiseHausdorff hd).some.sigma

end ClosedPointRetraction

end TopologyByExample
