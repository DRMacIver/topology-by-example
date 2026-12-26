/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionArcs
public import TopologyByExample.Theorems.RayResolutionCircles
import Mathlib.Analysis.Real.Cardinality

/-!
# Endpoints of arcs in ray spaces

An embedded arc in a ray space passes through a label below both
endpoint labels. Conversely, a common lower bound provides a basic
region in which to draw an arc. The same criterion works for injective
paths if the labels satisfy the ascending chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P] {x y : Space P} {f : Path x y}

private theorem isClosed_below (p : P) : IsClosed {z : Space P | z.label ≤ p} := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff.mpr fun x hx ↦ ⟨univ, 1, isOpen_univ, trivial, zero_lt_one, ?_⟩
  rintro z (⟨he, -⟩ | ⟨he, -⟩) hz
  · exact hx (he.ge.trans hz)
  exact hx (he.le.trans hz)

private theorem impossible_coord (hf : Injective f) {t : I}
    (hx : ¬ (f t).label ≤ x.label) (hy : ¬ (f t).label ≤ y.label)
    (hc : ContinuousOn (coord (f t).label) (range f)) : False := by
  let g := coord (f t).label ∘ f
  have hg : Continuous g := hc.comp_continuous f.continuous (fun _ ↦ mem_range_self _)
  have h₀ : g 0 = 0 := by simp [g, coord, Ne.symm (ne_of_not_le hx)]
  have h₁ : g 1 = 0 := by simp [g, coord, Ne.symm (ne_of_not_le hy)]
  have ht : 0 < g t := by simpa [g, coord] using (f t).pos
  obtain ⟨r, hr, hrt⟩ := exists_between ht
  obtain ⟨u, hu, hur⟩ := intermediate_value_Icc (show (0 : I) ≤ t from t.property.1)
    hg.continuousOn (show r ∈ Icc _ _ from ⟨h₀.le.trans hr.le, hrt.le⟩)
  obtain ⟨v, hv, hvr⟩ := intermediate_value_Icc' (show t ≤ (1 : I) from t.property.2)
    hg.continuousOn (show r ∈ Icc _ _ from ⟨h₁.le.trans hr.le, hrt.le⟩)
  have he (w) (hw : g w = r) : f w = ⟨(f t).label, r, hr⟩ := by
    by_cases h : (f w).label = (f t).label
    · exact Space.ext h (by simpa [g, coord, h] using hw)
    exact (hr.ne (by simpa [g, coord, h] using hw)).elim
  have huv := hf ((he u hur).trans (he v hvr).symm)
  have hut := le_antisymm hu.2 (hv.1.trans_eq huv.symm)
  exact hrt.ne (hur.symm.trans (congrArg g hut))

private theorem meets_below (h : ∀ t, (f t).label ≤ x.label ∨ (f t).label ≤ y.label) :
    ∃ t, (f t).label ≤ x.label ∧ (f t).label ≤ y.label := by
  have ha : x ∈ range f := ⟨0, f.source⟩
  have hb : y ∈ range f := ⟨1, f.target⟩
  obtain ⟨z, ⟨t, rfl⟩, hz⟩ := isPreconnected_closed_iff.mp (isPreconnected_range f.continuous)
    _ _ (isClosed_below x.label) (isClosed_below y.label) (range_subset_iff.mpr h)
    ⟨x, ha, le_rfl⟩ ⟨y, hb, le_rfl⟩
  exact ⟨t, hz⟩

/-- With the ascending chain condition, an injective path passes through
a label below both endpoint labels. -/
theorem meets_below_of_injective [WellFoundedGT P] (hf : Injective f) :
    ∃ t, (f t).label ≤ x.label ∧ (f t).label ≤ y.label := by
  apply meets_below
  intro t
  by_contra! ht
  let S := {w : I | ¬ (f w).label ≤ x.label ∧ ¬ (f w).label ≤ y.label}
  let u := argmaxOn (label ∘ f) S ⟨t, ht⟩
  have hu : u ∈ S := argmaxOn_mem _ _ _
  apply impossible_coord hf hu.1 hu.2
  apply continuousOn_coord_of_maximal
  rintro _ ⟨w, rfl⟩ hw
  have h : w ∈ S := ⟨fun h ↦ hu.1 (hw.le.trans h), fun h ↦ hu.2 (hw.le.trans h)⟩
  exact not_argmaxOn_lt (label ∘ f) _ h hw

private theorem uncountable_interior {S : Set I} (ho : IsOpen S) {t : I} (ht : t ∈ S)
    (h₀ : t ≠ 0) (h₁ : t ≠ 1) : ¬ S.Countable := by
  obtain ⟨W, hw, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp ho
  have hi : t.val ∈ Ioo (0 : ℝ) 1 :=
    ⟨t.property.1.lt_of_ne (fun h ↦ h₀ (Subtype.ext h.symm)),
     t.property.2.lt_of_ne (fun h ↦ h₁ (Subtype.ext h))⟩
  obtain ⟨a, b, hab, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((hw.inter isOpen_Ioo).mem_nhds (show t.val ∈ W ∩ Ioo 0 1 from ⟨ht, hi⟩))
  intro h
  apply (hab.1.trans hab.2).not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  refine (h.image Subtype.val).mono fun r hr ↦ ?_
  exact ⟨⟨r, Ioo_subset_Icc_self (hs hr).2⟩, (hs hr).1, rfl⟩

/-- An embedded arc passes through a label below both endpoint labels,
even when there are infinite ascending chains. -/
theorem meets_below_of_isEmbedding (hf : IsEmbedding f) :
    ∃ t, (f t).label ≤ x.label ∧ (f t).label ≤ y.label := by
  apply meets_below
  intro t
  by_contra! ht
  let S := {w : I | ¬ (f w).label ≤ x.label ∧ ¬ (f w).label ≤ y.label}
  have ho : IsOpen S := ((isClosed_below x.label).isOpen_compl.inter
    (isClosed_below y.label).isOpen_compl).preimage f.continuous
  have h₀ : t ≠ 0 := by rintro rfl; exact ht.1 (by simp)
  have h₁ : t ≠ 1 := by rintro rfl; exact ht.2 (by simp)
  have hm : MapsTo (label ∘ f) S (label '' range f) :=
    fun w _ ↦ mem_image_of_mem label (mem_range_self w)
  have : T2Space (range f) := hf.toHomeomorph.t2Space
  apply uncountable_interior ho ht h₀ h₁
  refine hm.countable_of_injOn ?_ (countable_labels (isLindelof_range hf.continuous))
  intro u hu v _ he
  by_contra hne
  have h : (⟨f u, mem_range_self u⟩ : range f) ≠ ⟨f v, mem_range_self v⟩ :=
    fun h ↦ hne (hf.injective (congrArg Subtype.val h))
  exact impossible_coord hf.injective hu.1 hu.2 (continuousOn_coord_of_pair h he)

/-- A common lower label supplies an arc between distinct points. -/
theorem exists_arc_of_lower (hne : x ≠ y) {p : P} (hx : p ≤ x.label) (hy : p ≤ y.label) :
    ∃ f : Path x y, IsEmbedding f := by
  obtain ⟨d, hd⟩ := exists_gt (max x.height y.height)
  let U := region p univ d
  have hm {z : Space P} (hz : p ≤ z.label) (ht : z.height < d) : z ∈ U :=
    hz.eq_or_lt.elim (fun e ↦ .inl ⟨e.symm, trivial⟩) (fun h ↦ .inr ⟨h, ht⟩)
  have ha : x ∈ U := hm hx ((le_max_left _ _).trans_lt hd)
  have hb : y ∈ U := hm hy ((le_max_right _ _).trans_lt hd)
  have h : ArcConnectedSpace U :=
    arcConnected_region (x := ⟨p, 1, zero_lt_one⟩) ordConnected_univ trivial
  obtain ⟨f, hf⟩ := h.exists_arc ⟨x, ha⟩ ⟨y, hb⟩ (fun e ↦ hne (congrArg Subtype.val e))
  exact ⟨f.map continuous_subtypeVal, IsEmbedding.subtypeVal.comp hf⟩

/-- Distinct points are joined by an arc exactly when their labels have
a common lower bound. -/
theorem exists_arc_iff (hne : x ≠ y) :
    (∃ f : Path x y, IsEmbedding f) ↔ ∃ p, p ≤ x.label ∧ p ≤ y.label := by
  constructor
  · rintro ⟨f, hf⟩
    obtain ⟨t, ht⟩ := meets_below_of_isEmbedding hf
    exact ⟨(f t).label, ht⟩
  rintro ⟨p, hx, hy⟩
  exact exists_arc_of_lower hne hx hy

/-- Arc connectedness of a ray space is downward directedness of its labels. -/
theorem arcConnectedSpace_iff :
    ArcConnectedSpace (Space P) ↔ ∀ p q : P, ∃ r, r ≤ p ∧ r ≤ q := by
  constructor
  · intro h p q
    by_cases he : p = q
    · exact ⟨p, le_rfl, he.le⟩
    have hne : (⟨p, 1, zero_lt_one⟩ : Space P) ≠ ⟨q, 1, zero_lt_one⟩ :=
      fun e ↦ he (congrArg label e)
    exact (exists_arc_iff hne).mp (h.exists_arc _ _ hne)
  exact fun h ↦ ⟨fun x y he ↦ (exists_arc_iff he).mpr (h x.label y.label)⟩

/-- Under the ascending chain condition, injective path connectedness
and arc connectedness agree. -/
theorem injectivelyPathConnectedSpace_iff [WellFoundedGT P] :
    InjectivelyPathConnectedSpace (Space P) ↔ ArcConnectedSpace (Space P) := by
  refine ⟨fun h ↦ ⟨fun x y he ↦ ?_⟩, fun h ↦ h.injectivelyPathConnectedSpace⟩
  obtain ⟨f, hf⟩ := h.exists_injective_path x y he
  obtain ⟨_, hx, hy⟩ := meets_below_of_injective hf
  exact exists_arc_of_lower he hx hy

end TopologyByExample.RayResolution
