/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Subpath
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.ArcCircleGluing
public import TopologyByExample.Theorems.PathToArc

/-!
# Retraction onto a circle from a disconnected overlap

Suppose two points can be joined by paths in each member of a two-set open cover,
but no such path lies in the overlap. From these paths we extract two arcs meeting
only at their endpoints, which lie in different path components of the overlap.

To get a retraction onto their union, take a closed shrinking of the cover containing
the two arcs on their respective sides. On its overlap use the path components of the
original overlap to separate the endpoints by a function with values zero and one.
Extending this function and taking opposite angles on the two sides gives a circle
coordinate. A real-valued correction on the two arcs vanishes at the endpoints, so
Tietze extension adjusts the coordinate to the standard parametrization of the loop.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

universe u

section

variable {X : Type u} [TopologicalSpace X]

/-- The complement of a path component relative to an open set is open. -/
theorem open_diff_component [LocallyPathConnectedSpace X] {U : Set X}
    (hU : IsOpen U) (x : X) : IsOpen (U \ pathComponentIn U x) := by
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦
    Filter.mem_of_superset ((hU.pathComponentIn y).mem_nhds (mem_pathComponentIn_self hy.1)) ?_
  intro z hz
  exact ⟨pathComponentIn_subset hz, fun h ↦ hy.2 (JoinedIn.trans h (JoinedIn.symm hz))⟩

/-- The path intersection condition for two-set open covers. -/
def PathOverlap (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ {U V : Set X}, IsOpen U → IsOpen V → U ∪ V = univ →
    ∀ {x y : X}, JoinedIn U x y → JoinedIn V x y → JoinedIn (U ∩ V) x y

end

variable {X : Type*} [TopologicalSpace X] [T2Space X] {x y : X} {U V : Set X}

/-- Trim two paths to arcs whose common endpoints remain separated by the given
partition of the overlap. -/
private theorem extract_arcs {C D : Set X} (hc : IsOpen C) (hd : IsOpen D)
    (hcd : Disjoint C D) (hsub : U ∩ V ⊆ C ∪ D)
    (hx : x ∈ C) (hy : y ∈ D) (p : JoinedIn U x y) (q : JoinedIn V x y) :
    ∃ a ∈ C, ∃ b ∈ D, ∃ α β : Path a b, Function.Injective α ∧ Function.Injective β ∧
      range α ⊆ U ∧ range β ⊆ V ∧ range α ∩ range β ⊆ {a, b} := by
  obtain ⟨u, hu⟩ := p
  obtain ⟨v, hv⟩ := q
  let K := range v
  have hK : IsClosed K := (isCompact_range v.continuous).isClosed
  have huv (t : I) (ht : u t ∈ K) : u t ∈ C ∪ D :=
    hsub ⟨hu t, range_subset_iff.mpr hv ht⟩
  obtain ⟨s, hs, hsmin⟩ := ((hK.sdiff hc).preimage u.continuous).isCompact.exists_isLeast
    ⟨1, by
      rw [mem_preimage, u.target]
      exact ⟨v.target_mem_range, disjoint_right.mp hcd hy⟩⟩
  have hsD : u s ∈ D := (huv s hs.1).resolve_left hs.2
  obtain ⟨t, ⟨ht, hts⟩, htmax⟩ :=
    (((hK.sdiff hd).preimage u.continuous).inter (isClosed_Iic (a := s))).isCompact
      |>.exists_isGreatest
      ⟨0, ⟨by
        rw [mem_preimage, u.source]
        exact ⟨v.source_mem_range, disjoint_left.mp hcd hx⟩, show (0 : I) ≤ s from s.property.1⟩⟩
  have htC : u t ∈ C := (huv t ht.1).resolve_right ht.2
  have hne : u t ≠ u s := fun e ↦ hs.2 (e ▸ htC)
  obtain ⟨α, hα, hα'⟩ := PathLoopErasure.path_contains_injective (u.subpath t s) hne
  rw [Path.range_subpath_of_le u t s hts] at hα'
  obtain ⟨i, hi⟩ := ht.1
  obtain ⟨j, hj⟩ := hs.1
  obtain ⟨β, hβ, hβ'⟩ := PathLoopErasure.path_contains_injective
    ((v.subpath i j).cast hi.symm hj.symm) hne
  have hβK : range β ⊆ K := by
    intro z hz
    obtain ⟨r, rfl⟩ := hβ' hz
    exact ⟨Set.Icc.convexComb i j r, rfl⟩
  refine ⟨u t, htC, u s, hsD, α, β, hα, hβ, hα'.trans ?_,
    hβK.trans (range_subset_iff.mpr hv), ?_⟩
  · rintro _ ⟨r, _, rfl⟩
    exact hu r
  · rintro z ⟨hzα, hzβ⟩
    obtain ⟨r, ⟨htr, hrs⟩, rfl⟩ := hα' hzα
    have hr := hβK hzβ
    rcases huv r hr with hrC | hrD
    · exact Or.inl (congrArg u (le_antisymm
        (htmax ⟨⟨hr, disjoint_left.mp hcd hrC⟩, hrs⟩) htr))
    · exact Or.inr (congrArg u (le_antisymm hrs (hsmin ⟨hr, disjoint_right.mp hcd hrD⟩)))

variable [NormalSpace X]

omit [T2Space X] in
/-- Extend prescribed values on two closed sets when they agree on their intersection. -/
private theorem extend_pair {A B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (f g : C(X, ℝ)) (he : EqOn f g (A ∩ B)) :
    ∃ h : C(X, ℝ), EqOn h f A ∧ EqOn h g B := by
  classical
  let k : X → ℝ := fun z ↦ if z ∈ A then f z else g z
  have hkA : EqOn k f A := fun _ hz ↦ ite_eq_left hz
  have hkB : EqOn k g B := by
    intro z hz
    by_cases ha' : z ∈ A
    · exact (hkA ha').trans (he ⟨ha', hz⟩)
    · exact ite_eq_right ha'
  have hk : ContinuousOn k (A ∪ B) :=
    (f.continuous.continuousOn.congr hkA).union_of_isClosed
      (g.continuous.continuousOn.congr hkB) ha hb
  obtain ⟨h, hh⟩ := ContinuousMap.exists_restrict_eq (ha.union hb)
    ⟨_, continuousOn_iff_continuous_domRestrict.mp hk⟩
  have heq : EqOn h k (A ∪ B) := fun z hz ↦ DFunLike.congr_fun hh ⟨z, hz⟩
  exact ⟨h, fun _ hz ↦ (heq (.inl hz)).trans (hkA hz),
    fun _ hz ↦ (heq (.inr hz)).trans (hkB hz)⟩

/-- A correction to opposite angular coordinates on two arcs. -/
private theorem exists_correction (α β : Path x y)
    (hα : Function.Injective α) (hβ : Function.Injective β)
    (hs : range α ∩ range β ⊆ {x, y}) (f : C(X, ℝ)) (hx : f x = 0) (hy : f y = 1) :
    ∃ h : C(X, ℝ), (∀ t, h (α t) = t.val - f (α t)) ∧
      (∀ t, h (β t) = f (β t) - t.val) := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' (α.continuous.isClosedEmbedding hα)
    ⟨fun t ↦ t.val - f (α t), continuous_subtypeVal.sub (f.continuous.comp α.continuous)⟩
  obtain ⟨k, hk⟩ := ContinuousMap.exists_extension' (β.continuous.isClosedEmbedding hβ)
    ⟨fun t ↦ f (β t) - t.val, (f.continuous.comp β.continuous).sub continuous_subtypeVal⟩
  have ha (t : I) : g (α t) = t.val - f (α t) := congr_fun hg t
  have hb (t : I) : k (β t) = f (β t) - t.val := congr_fun hk t
  have he : EqOn g k (range α ∩ range β) := by
    intro z hz
    rcases hs hz with rfl | hz'
    · simpa [hx] using (ha 0).trans (by simpa [hx] using (hb 0).symm)
    · rw [mem_singleton_iff] at hz'
      subst z
      simpa [hy] using (ha 1).trans (by simpa [hy] using (hb 1).symm)
  obtain ⟨h, ha', hb'⟩ := extend_pair (isCompact_range α.continuous).isClosed
    (isCompact_range β.continuous).isClosed g k he
  exact ⟨h, fun t ↦ (ha' (mem_range_self t)).trans (ha t),
    fun t ↦ (hb' (mem_range_self t)).trans (hb t)⟩

omit [T2Space X] [NormalSpace X] in
/-- Parametrize a loop by the circle when its two arcs already carry complementary
coordinates of period two. -/
private theorem of_coordinate (α β : Path x y) (r : C(X, AddCircle (2 : ℝ)))
    (hα : ∀ t, r (α t) = ↑t.val) (hβ : ∀ t, r (β t) = ↑(2 - t.val)) :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  let : Fact ((0 : ℝ) < 2) := ⟨by norm_num⟩
  let l : C(AddCircle (2 : ℝ), X) :=
    ⟨AddCircle.liftIco 2 0 (twoArcLoop α β),
      AddCircle.liftIco_zero_continuous (twoArcLoop_ends α β)
        (continuous_twoArcLoop α β).continuousOn⟩
  have hl (z : AddCircle (2 : ℝ)) : r (l z) = z := by
    let t := AddCircle.equivIco (2 : ℝ) 0 z
    have ht : t.val ∈ Ico (0 : ℝ) 2 := by simpa only [zero_add] using t.property
    have hz : (↑t.val : AddCircle (2 : ℝ)) = z := AddCircle.coe_equivIco
    change r (twoArcLoop α β t.val) = z
    unfold twoArcLoop
    split_ifs with h
    · rw [α.extend_apply ⟨ht.1, h⟩, hα]
      exact hz
    · rw [β.extend_apply ⟨by linarith [ht.2], by linarith⟩, hβ]
      change (↑(2 - (2 - t.val)) : AddCircle (2 : ℝ)) = z
      rwa [sub_sub_cancel]
  let e := AddCircle.homeomorphCircle (by norm_num : (2 : ℝ) ≠ 0)
  refine ⟨l.comp e.symm.toContinuousMap, e.toContinuousMap.comp r, fun z ↦ ?_⟩
  exact (congrArg e (hl (e.symm z))).trans (e.apply_symm_apply z)

/-- Glue opposite semicircle coordinates on a closed cover and apply a common correction
so that the selected loop is fixed pointwise. -/
private theorem circle_of_two_arcs {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∪ B = univ) (α β : Path x y)
    (hα : Function.Injective α) (hβ : Function.Injective β)
    (hs : range α ∩ range β ⊆ {x, y}) (ha : range α ⊆ A) (hb : range β ⊆ B)
    (f : C(X, ℝ)) (hx : f x = 0) (hy : f y = 1)
    (hf : ∀ z ∈ A ∩ B, f z = 0 ∨ f z = 1) :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  classical
  obtain ⟨g, hg, hg'⟩ := exists_correction α β hα hβ hs f hx hy
  let r₁ : X → AddCircle (2 : ℝ) := fun z ↦ ↑(f z + g z)
  let r₂ : X → AddCircle (2 : ℝ) := fun z ↦ ↑(2 - f z + g z)
  have hr₁ : Continuous r₁ :=
    (AddCircle.continuous_mk' (2 : ℝ)).comp (f.continuous.add g.continuous)
  have hr₂ : Continuous r₂ :=
    (AddCircle.continuous_mk' (2 : ℝ)).comp
      ((continuous_const.sub f.continuous).add g.continuous)
  let r := fun z ↦ if z ∈ A then r₁ z else r₂ z
  have h1 : EqOn r r₁ A := fun _ hz ↦ ite_eq_left hz
  have h2 : EqOn r r₂ B := by
    intro z hz
    by_cases hz' : z ∈ A
    · rw [h1 hz']
      dsimp only [r₁, r₂]
      rcases hf z ⟨hz', hz⟩ with h | h
      · rw [h, zero_add, sub_zero, AddCircle.coe_add, AddCircle.coe_period, zero_add]
      · rw [h, show (2 : ℝ) - 1 = 1 by norm_num]
    · exact ite_eq_right hz'
  have hr : Continuous r := by
    rw [← continuousOn_univ, ← hAB]
    exact (hr₁.continuousOn.congr h1).union_of_isClosed (hr₂.continuousOn.congr h2) hA hB
  refine of_coordinate α β ⟨r, hr⟩ (fun t ↦ ?_) (fun t ↦ ?_)
  · change r (α t) = _
    rw [h1 (ha (mem_range_self t))]
    dsimp only [r₁]
    rw [hg, add_sub_cancel]
  · change r (β t) = _
    rw [h2 (hb (mem_range_self t))]
    dsimp only [r₂]
    rw [hg', sub_add_sub_cancel]

/-- If two points are joined in each member of a two-set open cover but not in the
intersection, the space retracts onto a copy of the circle. -/
theorem circle_retract_of_not_joinedIn_inter [LocallyPathConnectedSpace X]
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    (p : JoinedIn U x y) (q : JoinedIn V x y) (h : ¬ JoinedIn (U ∩ V) x y) :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  classical
  let C := pathComponentIn (U ∩ V) x
  let D := (U ∩ V) \ C
  have hc : IsOpen C := (hU.inter hV).pathComponentIn x
  have hd : IsOpen D := open_diff_component (hU.inter hV) x
  have hcd : Disjoint C D := disjoint_sdiff_self_right
  have hsub : U ∩ V ⊆ C ∪ D := fun z hz ↦ by
    by_cases hz' : z ∈ C
    · exact .inl hz'
    · exact .inr ⟨hz, hz'⟩
  have hx : x ∈ C := mem_pathComponentIn_self ⟨p.source_mem, q.source_mem⟩
  have hy : y ∈ D := ⟨⟨p.target_mem, q.target_mem⟩, h⟩
  obtain ⟨a, ha, b, hb, α, β, hi, hj, hα, hβ, hs⟩ := extract_arcs hc hd hcd hsub hx hy p q
  obtain ⟨W, ho, hw, hw'⟩ := normal_exists_closure_subset hV.isClosed_compl hU
    (by intro z hz; exact (show z ∈ U ∪ V by rw [hUV]; trivial).resolve_right hz)
  let A := closure W ∪ range α
  let B := Wᶜ ∪ range β
  have hA : IsClosed A := isClosed_closure.union (isCompact_range α.continuous).isClosed
  have hB : IsClosed B := ho.isClosed_compl.union (isCompact_range β.continuous).isClosed
  have hAB : A ∪ B = univ := by
    apply eq_univ_of_forall
    intro z
    by_cases hz : z ∈ W
    · exact .inl (.inl (subset_closure hz))
    · exact .inr (.inl hz)
  have hmem : A ∩ B ⊆ C ∪ D := by
    rintro z ⟨h₁, h₂⟩
    exact hsub ⟨h₁.elim (fun h ↦ hw' h) (fun h ↦ hα h),
      h₂.elim (fun h ↦ by_contra fun hn ↦ h (hw hn)) (fun h ↦ hβ h)⟩
  have hc₀ : IsClosed ((A ∩ B) \ D) := (hA.inter hB).sdiff hd
  have hc₁ : IsClosed ((A ∩ B) \ C) := (hA.inter hB).sdiff hc
  obtain ⟨f, hf₀, hf₁, -⟩ := exists_continuous_zero_one_of_isClosed hc₀ hc₁
    (disjoint_left.mpr fun _ hz hz' ↦ hz'.2 ((hmem hz.1).resolve_right hz.2))
  have hfa : f a = 0 :=
    hf₀ ⟨⟨.inr α.source_mem_range, .inr β.source_mem_range⟩, disjoint_left.mp hcd ha⟩
  have hfb : f b = 1 :=
    hf₁ ⟨⟨.inr α.target_mem_range, .inr β.target_mem_range⟩, disjoint_right.mp hcd hb⟩
  refine circle_of_two_arcs hA hB hAB α β hi hj hs subset_union_right subset_union_right f
    hfa hfb (fun z hz ↦ ?_)
  rcases hmem hz with hzc | hzd
  · exact .inl (hf₀ ⟨hz, disjoint_left.mp hcd hzc⟩)
  · exact .inr (hf₁ ⟨hz, disjoint_right.mp hcd hzd⟩)

/-- The circle retraction is incompatible with the fixed-point property. -/
theorem joinedIn_inter_of_cover [LocallyPathConnectedSpace X] [FixedPointProperty X]
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    (p : JoinedIn U x y) (q : JoinedIn V x y) : JoinedIn (U ∩ V) x y := by
  by_contra h
  obtain ⟨i, r, hr⟩ := circle_retract_of_not_joinedIn_inter hU hV hUV p q h
  obtain ⟨z, hz⟩ := FixedPointProperty.out (fun z ↦ i (-r z))
    (i.continuous.comp r.continuous.neg)
  have he : -r z = r z := (hr _).symm.trans (congrArg r hz)
  exact (r z).coe_ne_zero (neg_eq_self.mp (congrArg (fun t : Circle ↦ (t : ℂ)) he))

end TopologyByExample.CWFirstHomology
