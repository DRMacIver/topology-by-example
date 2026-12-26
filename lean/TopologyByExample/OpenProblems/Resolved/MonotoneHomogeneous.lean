/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Spaces.UniversalDendrite
import TopologyByExample.Theorems.CutPointCharacterisations
import TopologyByExample.Theorems.DendriteArcAttachments
import TopologyByExample.Theorems.DendriteFixed
import Mathlib.Tactic

/-!
# A monotone-homogeneous continuum without a homogeneous partner

Cook asked (Houston Problem Book, Problem 150) whether every metric continuum which is homogeneous
with respect to monotone surjections is monotonically equivalent to a homogeneous continuum.
Ważewski's universal dendrite `X` shows that this is not so. For points `a` and `b` of `X` let `W`
be the union of two copies of `X` which meet in the point `b`. The dendrite `W` is embedded in
`X`, and the first point of `W` on the way from `a` lies in one of the two copies. The first-point
retraction of `X` onto the other copy is monotone and maps `a` to `b`. If `Y` is a monotone image
of `X` with more than one point, then `Y` has a cut point, and like every nondegenerate continuum
it also has a point which is not a cut point; so `Y` is not homogeneous.

The negative answer is in J. J. Charatonik and W. J. Charatonik, *Monotone homogeneity of
dendrites*, Commentationes Mathematicae Universitatis Carolinae 38 (1997), 361–370, where it is
derived from a theorem of H. Kato.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MonotoneHomogeneous

open DendriteTheory

/-! ### Two copies of a dendrite -/

section Wedge

variable {X : Type*} [TopologicalSpace X] {b : X}

/-- Two copies of `X` which meet in the point `b`. -/
private def Wedge (b : X) : Set (X × X) := {p | p.1 = b ∨ p.2 = b}

/-- The first copy. -/
private def left (b x : X) : Wedge b := ⟨(x, b), Or.inr rfl⟩

/-- The second copy. -/
private def right (b x : X) : Wedge b := ⟨(b, x), Or.inl rfl⟩

private theorem continuous_left : Continuous (left b) := by unfold left; fun_prop

private theorem continuous_right : Continuous (right b) := by unfold right; fun_prop

omit [TopologicalSpace X] in
private theorem left_injective : Injective (left b) := fun _ _ h ↦
  congrArg (fun p : Wedge b ↦ p.val.1) h

omit [TopologicalSpace X] in
private theorem right_injective : Injective (right b) := fun _ _ h ↦
  congrArg (fun p : Wedge b ↦ p.val.2) h

omit [TopologicalSpace X] in
private theorem range_union : range (left b) ∪ range (right b) = univ := by
  refine eq_univ_of_forall ?_
  rintro ⟨⟨x, y⟩, rfl | rfl⟩
  · exact Or.inr ⟨y, rfl⟩
  · exact Or.inl ⟨x, rfl⟩

omit [TopologicalSpace X] in
private theorem eq_of_mem {p : Wedge b} (h : p ∈ range (left b)) (h' : p ∈ range (right b)) :
    p = left b b := by
  obtain ⟨x, rfl⟩ := h
  obtain ⟨y, hy⟩ := h'
  have h1 : b = x := congrArg (fun p : Wedge b ↦ p.val.1) hy
  rw [h1]

private theorem dendriteSpace_wedge (hX : DendriteSpace X) (b : X) :
    DendriteSpace (Wedge b) := by
  obtain ⟨hcomp, hmetr, hconn, hlc, hcircle⟩ := hX
  have hcl : IsClosed (Wedge b) := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)
  have hc : CompactSpace (Wedge b) := isCompact_iff_compactSpace.1 hcl.isCompact
  have hpre {S : Set X} (hS : IsPreconnected S) (hb : b ∈ S) :
      IsPreconnected (left b '' S ∪ right b '' S) :=
    (hS.image _ continuous_left.continuousOn).union (left b b) ⟨b, hb, rfl⟩ ⟨b, hb, rfl⟩
      (hS.image _ continuous_right.continuousOn)
  have hH := hcircle.hereditarilyUnicoherentSpace
  have hl : IsClosedEmbedding (left b) := continuous_left.isClosedEmbedding left_injective
  have hr : IsClosedEmbedding (right b) := continuous_right.isClosedEmbedding right_injective
  refine ⟨hc, inferInstance, ?_, ?_, ?_⟩
  · refine { toNonempty := ⟨left b b⟩, isPreconnected_univ := ?_ }
    have := hpre isPreconnected_univ (mem_univ b)
    rwa [image_univ, image_univ, range_union] at this
  · refine locallyConnectedSpace_iff_connected_subsets.2 ?_
    rintro ⟨⟨x, y⟩, hxy⟩ U hU
    by_cases hb : x = b ∧ y = b
    · obtain ⟨hx, hy⟩ := hb
      subst hx
      subst hy
      rename' y => x
      have h1 : left x ⁻¹' U ∩ right x ⁻¹' U ∈ 𝓝 x := Filter.inter_mem
        (continuous_left.continuousAt (x := x) hU) (continuous_right.continuousAt (x := x) hU)
      obtain ⟨V, hVU, hV, hxV, hVc⟩ :=
        locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hlc x _ h1
      refine ⟨left x '' V ∪ right x '' V, ?_, hpre hVc.isPreconnected hxV, ?_⟩
      · have h2 : Continuous fun p : Wedge x ↦ p.val := continuous_subtypeVal
        filter_upwards [((hV.preimage continuous_fst).inter (hV.preimage continuous_snd)).preimage
          h2 |>.mem_nhds (show (x ∈ V ∧ x ∈ V) from ⟨hxV, hxV⟩)]
        rintro ⟨⟨u, v⟩, rfl | rfl⟩ ⟨hu, hv⟩
        · exact Or.inr ⟨v, hv, rfl⟩
        · exact Or.inl ⟨u, hu, rfl⟩
      · rintro _ (⟨z, hz, rfl⟩ | ⟨z, hz, rfl⟩)
        · exact (hVU hz).1
        · exact (hVU hz).2
    · rcases hxy with h | h
      · obtain rfl : x = b := h
        have hy : y ≠ x := fun h ↦ hb ⟨rfl, h⟩
        obtain ⟨V, hVU, hV, hyV, hVc⟩ :=
          locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hlc y _ (Filter.inter_mem
            (continuous_right.continuousAt (x := y) hU) (isOpen_ne.mem_nhds hy))
        refine ⟨right x '' V, ?_, hVc.isPreconnected.image _ continuous_right.continuousOn,
          image_subset_iff.2 fun z hz ↦ (hVU hz).1⟩
        filter_upwards [(hV.preimage (continuous_snd.comp continuous_subtypeVal)).mem_nhds
          (show y ∈ V from hyV)]
        rintro ⟨⟨u, v⟩, rfl | rfl⟩ hv
        · exact ⟨v, hv, rfl⟩
        · exact absurd rfl (hVU hv).2
      · obtain rfl : y = b := h
        have hx : x ≠ y := fun h ↦ hb ⟨h, rfl⟩
        obtain ⟨V, hVU, hV, hxV, hVc⟩ :=
          locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hlc x _ (Filter.inter_mem
            (continuous_left.continuousAt (x := x) hU) (isOpen_ne.mem_nhds hx))
        refine ⟨left y '' V, ?_, hVc.isPreconnected.image _ continuous_left.continuousOn,
          image_subset_iff.2 fun z hz ↦ (hVU hz).1⟩
        filter_upwards [(hV.preimage (continuous_fst.comp continuous_subtypeVal)).mem_nhds
          (show x ∈ V from hxV)]
        rintro ⟨⟨u, v⟩, rfl | rfl⟩ hu
        · exact absurd rfl (hVU hu).2
        · exact ⟨u, hu, rfl⟩
  · refine HereditarilyUnicoherentSpace.noSimpleClosedCurve
      (hereditarilyUnicoherentSpace_closed_cover hl.isClosed_range hr.isClosed_range range_union
        (fun p hp q hq ↦ (eq_of_mem hp.1 hp.2).trans (eq_of_mem hq.1 hq.2).symm) ?_ ?_)
    · exact fun S T hS hSc hT hTc hSA hTA ↦
        isPreconnected_inter_in_closedEmbedding hl hH hS hSc hT hTc hSA hTA
    · exact fun S T hS hSc hT hTc hSA hTA ↦
        isPreconnected_inter_in_closedEmbedding hr hH hS hSc hT hTc hSA hTA

end Wedge

/-! ### Monotone homogeneity -/

/-- A nondegenerate dendrite which contains all dendrites is homogeneous with respect to monotone
surjections. -/
private theorem exists_monotone {X : Type} [TopologicalSpace X] (hX : DendriteSpace X)
    (huniv : ∀ (Z : Type) [TopologicalSpace Z], DendriteSpace Z →
      ∃ e : C(Z, X), IsClosedEmbedding e) (a b : X) : ∃ f : X → X, IsMonotoneMap f ∧ f a = b := by
  obtain ⟨e, he⟩ := huniv (Wedge b) (dendriteSpace_wedge hX b)
  obtain ⟨hcomp, hmetr, hconn, hlc, hcircle⟩ := hX
  let := metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  -- the retraction to one copy if the gate is in the other one
  have key {i j : X → Wedge b} (hi : Continuous i) (hii : Injective i) (hj : Continuous j)
      (hib : i b = left b b) (hjb : j b = left b b)
      (hij : ∀ p, p ∈ range i → p ∈ range j → p = left b b)
      {c : X} (hc : c ∈ range (e ∘ j)) (hac : ∀ (h : IsClosed (range (e ∘ i)))
        (h' : (range (e ∘ i)).Nonempty), gateMap _ h h' c = gateMap _ h h' a) :
      ∃ f : X → X, IsMonotoneMap f ∧ f a = b := by
    have hemb : IsClosedEmbedding (e ∘ i) := he.comp (hi.isClosedEmbedding hii)
    have hcl := hemb.isClosed_range
    have hne : (range (e ∘ i)).Nonempty := ⟨_, b, rfl⟩
    have hconi : IsPreconnected (range (e ∘ i)) := isPreconnected_range hemb.continuous
    have hmem (x : X) : gateMap _ hcl hne x ∈ range (e ∘ i) := (gateMap_isGate hcl hne x).1
    choose f hf using hmem
    have hfg {x y : X} : f x = y ↔ gateMap _ hcl hne x = (e ∘ i) y := by
      rw [← hf x]; exact hemb.injective.eq_iff.symm
    refine ⟨f, ⟨?_, fun y ↦ ⟨(e ∘ i) y, ?_⟩, fun y ↦ ⟨⟨(e ∘ i) y, ?_⟩, ?_⟩⟩, ?_⟩
    · refine hemb.isInducing.continuous_iff.2 ?_
      rw [show (e ∘ i) ∘ f = gateMap _ hcl hne from funext hf]
      exact continuous_gateMap hcircle hcl hne hconi
    · exact hfg.2 (gateMap_eq_self hcircle hcl hne hconi ⟨y, rfl⟩)
    · exact hfg.2 (gateMap_eq_self hcircle hcl hne hconi ⟨y, rfl⟩)
    · convert! hasConnectedFibers_gateMap hcircle hcl hne hconi ((e ∘ i) y) using 1
      ext x; exact hfg
    · rw [hfg, ← hac hcl hne]
      have h1 := gateMap_mem_arcHull hcircle hcl hne hconi c (y := (e ∘ i) b) ⟨b, rfl⟩
      have h2 := arcHull_subset (isPreconnected_range (e.continuous.comp hj)) hc
        (show (e ∘ i) b ∈ range (e ∘ j) from ⟨b, congrArg e (hjb.trans hib.symm)⟩) h1
      obtain ⟨u, hu⟩ := h2
      obtain ⟨v, hv⟩ := (gateMap_isGate hcl hne c).1
      have h3 : j u = i v := he.injective (hu.trans hv.symm)
      rw [← hu]
      change e (j u) = e (i b)
      rw [hij (j u) ⟨v, h3.symm⟩ ⟨u, rfl⟩, hib]
  have hW := dendriteSpace_wedge ⟨hcomp, hmetr, hconn, hlc, hcircle⟩ b
  have := hW.2.2.1
  have hK : IsClosed (range e) := he.isClosed_range
  have hKn : (range e).Nonempty := ⟨_, left b b, rfl⟩
  have hKc : IsPreconnected (range e) := isPreconnected_range e.continuous
  have hac {i : X → Wedge b} (hi : Continuous i) (h : IsClosed (range (e ∘ i)))
      (h' : (range (e ∘ i)).Nonempty) :
      gateMap _ h h' (gateMap _ hK hKn a) = gateMap _ h h' a :=
    gateMap_comp_of_subset hcircle h h' (isPreconnected_range (e.continuous.comp hi)) hK hKn hKc
      (range_comp_subset_range _ _) a
  obtain ⟨p, hp⟩ := (gateMap_isGate hK hKn a).1
  have hp' : p ∈ range (left b) ∪ range (right b) := by rw [range_union]; exact mem_univ p
  rcases hp' with ⟨u, rfl⟩ | ⟨u, rfl⟩
  · exact key continuous_right right_injective continuous_left rfl rfl
      (fun p h h' ↦ eq_of_mem h' h) (c := gateMap _ hK hKn a) ⟨u, hp⟩ (hac continuous_right)
  · exact key continuous_left left_injective continuous_right rfl rfl
      (fun p h h' ↦ eq_of_mem h h') (c := gateMap _ hK hKn a) ⟨u, hp⟩ (hac continuous_left)

/-- A nondegenerate monotone image of a dendrite is not homogeneous. -/
private theorem not_homogeneous {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : DendriteSpace X) (hY : IsMetricContinuum Y) {f : X → Y} (hf : IsMonotoneMap f) :
    ¬ IsHomogeneousSpace Y := by
  intro hhom
  obtain ⟨hcomp, hmetr, hconn, hlc, hcircle⟩ := hX
  obtain ⟨⟨hnt, hYc, hYcon, hYT2⟩, -⟩ := hY
  let := metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  -- no point is a cut point
  obtain ⟨y₀, -, -, hy₀, -⟩ := Characterisations.exists_two_nonCutPoints_of_compact_connected_t2
    (not_subsingleton_iff_nontrivial.2 hnt)
  have hnc (y : Y) : IsPreconnected ({y}ᶜ : Set Y) := by
    obtain ⟨h, rfl⟩ := hhom y₀ y
    have := hy₀.image h h.continuous.continuousOn
    rwa [image_compl_eq h.bijective, image_singleton] at this
  obtain ⟨u, v, huv⟩ := exists_pair_ne Y
  obtain ⟨a, rfl⟩ := hf.2.1 u
  obtain ⟨b, rfl⟩ := hf.2.1 v
  obtain ⟨r, hr⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b
    fun h ↦ huv (congrArg f h)
  -- a value on the arc other than those at the ends
  obtain ⟨t, hta, htb⟩ : ∃ t, f (r t) ≠ f a ∧ f (r t) ≠ f b := by
    by_contra! h
    have h1 := isPreconnected_range (hf.1.comp r.continuous)
    have h2 : range (f ∘ r) ⊆ {f a, f b} := by
      rintro _ ⟨t, rfl⟩
      by_cases h3 : f (r t) = f a
      · exact Or.inl h3
      · exact Or.inr (h t h3)
    exact h1.infinite_of_nontrivial
      ⟨_, ⟨0, congrArg f r.source⟩, _, ⟨1, congrArg f r.target⟩, huv⟩ ((Set.toFinite _).subset h2)
  have h1 := isPreconnected_preimage_of_connectedFibers hf.1.isClosedMap
    (fun y ↦ (hf.2.2 y).isPreconnected) (hnc (f (r t))) (by
      rw [hf.2.1.range_eq]; exact subset_univ _)
  exact hcircle.arc_subset_of_isPreconnected h1 hta.symm htb.symm r hr ⟨t, rfl⟩ rfl

/-- Cook's Problem 150 for monotone maps has a negative answer: there is a metric continuum which
is homogeneous with respect to monotone surjections, but not monotonically equivalent to any
homogeneous metric continuum. -/
public theorem op3991 :
    ¬ HoustonAndNadlerContinua.CookMonotoneHomogeneousMonotoneEquivalentHomogeneous := by
  intro H
  have hD := UniversalDendriteConstruction.dendriteSpace
  obtain ⟨Y, _, f, g, hY, hhom, hf, -⟩ := H UniversalDendriteConstruction.Space
    ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
    (exists_monotone hD fun Z _ hZ ↦ UniversalDendriteConstruction.universal hZ)
  exact not_homogeneous hD hY hf hhom

end TopologyByExample.OpenProblems.Resolved.MonotoneHomogeneous
