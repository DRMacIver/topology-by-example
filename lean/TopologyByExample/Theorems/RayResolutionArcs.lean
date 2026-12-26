/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionCharts
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# Local arcs in the rays of a poset

In a basic neighbourhood, points on one ray are joined by an ordinary
interval. Points with comparable labels can use the higher ray with a
single lower endpoint. For incomparable labels, join the two rays through
the centre of the neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.RayResolution

open Space

private theorem arc_of_segment {Z : Type*} [TopologicalSpace Z] {S : Set Z} {a b : S}
    (hne : a ≠ b) {T : Set ℝ} [ht : OrdConnected T] {f : T → Z} (hf : IsEmbedding f)
    (x y : T) (hx : f x = a.val) (hy : f y = b.val)
    (hs : ∀ t : T, t.val ∈ uIcc x.val y.val → f t ∈ S) : ∃ p : Path a b, IsEmbedding p := by
  let p := Path.segment x.val y.val
  have hm (t : I) : p t ∈ uIcc x.val y.val := by
    rw [← segment_eq_uIcc, ← Path.range_segment]
    exact mem_range_self t
  let q (t : I) : T := ⟨p t, ht.uIcc_subset x.property y.property (hm t)⟩
  have hxy : x.val ≠ y.val := fun h ↦
    hne (Subtype.ext (hx.symm.trans ((congrArg f (Subtype.ext h)).trans hy)))
  have hp : IsEmbedding p := (p.continuous.isClosedEmbedding
    (Path.segment_injective_of_ne hxy)).isEmbedding
  have hq : IsEmbedding q := IsEmbedding.of_comp_iff IsEmbedding.subtypeVal |>.mp hp
  let r (t : I) : S := ⟨f (q t), hs (q t) (hm t)⟩
  have hr : IsEmbedding r := (hf.comp hq).codRestrict S _
  have h₀ : r 0 = a := Subtype.ext ((congrArg f (show q 0 = x from Subtype.ext p.source)).trans hx)
  have h₁ : r 1 = b := Subtype.ext ((congrArg f (show q 1 = y from Subtype.ext p.target)).trans hy)
  exact ⟨⟨⟨r, hr.continuous⟩, h₀, h₁⟩, hr⟩

variable {P : Type*} [PartialOrder P] {p : P} {V : Set ℝ} {d : ℝ}

private theorem above {a b : region p V d} (h : a.val.label < b.val.label) :
    p < b.val.label ∧ b.val.height < d := by
  have ha : p ≤ a.val.label := a.property.elim (fun he ↦ he.1.ge) (fun hl ↦ hl.1.le)
  exact b.property.resolve_left fun he ↦ (ha.trans_lt h).ne he.1.symm

private theorem ascending_arc {a b : region p V d} (hne : a ≠ b)
    (h : a.val.label < b.val.label) : ∃ q : Path a b, IsEmbedding q := by
  obtain ⟨hp, hd⟩ := above h
  refine arc_of_segment hne (isEmbedding_rise h) ⟨0, le_rfl⟩
    ⟨b.val.height, b.val.pos.le⟩ ?_ ?_ ?_
  · simp [rise]
  · simp [rise, b.val.pos]
  intro t ht
  rw [uIcc_of_le b.val.pos.le] at ht
  unfold rise
  split
  · exact .inr ⟨hp, ht.2.trans_lt hd⟩
  exact a.property

private theorem level_arc (hv : OrdConnected V) {a b : region p V d} (hne : a ≠ b)
    (h : a.val.label = b.val.label) : ∃ q : Path a b, IsEmbedding q := by
  refine arc_of_segment hne (isEmbedding_ray a.val.label)
    ⟨a.val.height, a.val.pos⟩ ⟨b.val.height, b.val.pos⟩ rfl (Space.ext h rfl) ?_
  intro t ht
  rcases a.property with ⟨ha, ha'⟩ | ⟨ha, ha'⟩
  · have hb : b.val.height ∈ V :=
      (b.property.resolve_right fun h' ↦ h'.1.ne (ha.symm.trans h)).2
    exact .inl ⟨ha, hv.uIcc_subset ha' hb ht⟩
  have hb : b.val.height < d :=
    (b.property.resolve_left fun h' ↦ ha.ne (h'.1.symm.trans h.symm)).2
  exact .inr ⟨ha, ht.2.trans_lt (max_lt ha' hb)⟩

private theorem incomparable_arc {x : Space P} (hx : x.height ∈ V)
    {a b : region x.label V d} (hne : a ≠ b)
    (hab : ¬ a.val.label ≤ b.val.label) (hba : ¬ b.val.label ≤ a.val.label) :
    ∃ q : Path a b, IsEmbedding q := by
  have hp {u v : region x.label V d} (huv : ¬ u.val.label ≤ v.val.label) :
      x.label < u.val.label ∧ u.val.height < d := by
    have h : x.label ≤ v.val.label := v.property.elim (fun e ↦ e.1.ge) (fun l ↦ l.1.le)
    exact u.property.resolve_left fun e ↦ huv (e.1.le.trans h)
  obtain ⟨ha, ha'⟩ := hp hab
  obtain ⟨hb, hb'⟩ := hp hba
  have hl := neg_neg_of_pos a.val.pos
  have hr := b.val.pos
  refine arc_of_segment hne ((isEmbedding_fork ha hb hab hba).comp
    (IsEmbedding.subtypeVal (p := fun t : ℝ ↦ t ∈ univ)))
    ⟨-a.val.height, trivial⟩ ⟨b.val.height, trivial⟩ ?_ ?_ ?_
  · simp [fork, hl.le, rise, a.val.pos]
  · simp [fork, not_le.mpr hr, rise, hr]
  intro t ht
  rw [uIcc_of_le (hl.trans hr).le] at ht
  change fork x a.val.label b.val.label t ∈ _
  unfold fork rise
  split_ifs
  · exact .inr ⟨ha, (neg_le.mp ht.1).trans_lt ha'⟩
  · exact .inl ⟨rfl, hx⟩
  · exact .inr ⟨hb, ht.2.trans_lt hb'⟩
  exact .inl ⟨rfl, hx⟩

/-- Every basic region whose central heights form an interval and include
the centre is arc connected. -/
theorem arcConnected_region {x : Space P} (hv : OrdConnected V) (hx : x.height ∈ V) :
    ArcConnectedSpace (region x.label V d) := by
  constructor
  intro a b hne
  by_cases h : a.val.label ≤ b.val.label
  · rcases h.eq_or_lt with he | hl
    · exact level_arc hv hne he
    exact ascending_arc hne hl
  by_cases h' : b.val.label ≤ a.val.label
  · obtain ⟨q, hq⟩ := ascending_arc hne.symm (lt_of_le_not_ge h' h)
    exact ⟨q.symm, hq.comp unitInterval.symmHomeomorph.isEmbedding⟩
  exact incomparable_arc hx hne h h'

/-- The rays of any poset have a basis of arc-connected open neighbourhoods. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace (Space P) := by
  constructor
  intro x U hu hx
  obtain ⟨V, d, hv, hm, hd, hs⟩ := isOpen_iff.mp hu x hx
  obtain ⟨a, b, ht, hi⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds hm)
  refine ⟨region x.label (Ioo a b) d, isOpen_region isOpen_Ioo hd, .inl ⟨rfl, ht⟩,
    ?_, arcConnected_region ordConnected_Ioo ht⟩
  rintro y (⟨hy, h⟩ | h)
  · exact hs (.inl ⟨hy, hi h⟩)
  exact hs (.inr h)

end TopologyByExample.RayResolution
