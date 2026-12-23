/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.Disconnectedness

/-!
# Two open layers over a common closed layer

Let `F none`, `F (some false)` and `F (some true)` be three subsets of a space `Z`. Take one copy of
each of them. The copies of the last two sets are the *upper layers*, and the copy of the first set
is the *lower layer*. A neighbourhood of a point in an upper layer is the part of this layer over a
neighbourhood in `Z`. A neighbourhood of a point in the lower layer is the part of all three layers
over a neighbourhood in `Z`.

So the upper layers are open and the lower layer is closed. Suppose that the lower layer lies in the
closure of both upper layers. Then the closure of the part of an upper layer over an open set can
contain points of the lower layer, but they are not in the interior of this closure. In this way one
gets semiregular spaces that are not regular. If the upper layers have a common point in the closure
of the lower layer, then its two copies do not have disjoint closed neighbourhoods.

## Main definitions

* `TopologyByExample.ThreeLayers`: the space with three layers.

## Main statements

* `TopologyByExample.ThreeLayers.t2Space`, `TopologyByExample.ThreeLayers.semiregularSpace`,
  `TopologyByExample.ThreeLayers.not_regularSpace`, `TopologyByExample.ThreeLayers.not_t25Space`:
  separation.
* `TopologyByExample.ThreeLayers.countablyCompactSpace`: countable compactness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {Z : Type*} [TopologicalSpace Z] {F : Option Bool → Set Z}

/-- Three subsets of a space as layers. -/
@[ext]
structure ThreeLayers (F : Option Bool → Set Z) where
  /-- The point below. -/
  base : Z
  /-- The layer: `none` is the lower layer. -/
  layer : Option Bool
  /-- The point belongs to the set with this index. -/
  mem : base ∈ F layer

namespace ThreeLayers

/-- The points over `U` that a point in the layer `i` sees. -/
@[expose] def over (F : Option Bool → Set Z) (U : Set Z) (i : Option Bool) : Set (ThreeLayers F) :=
  {y | y.base ∈ U ∧ (i = none ∨ y.layer = i)}

instance : TopologicalSpace (ThreeLayers F) where
  IsOpen W := ∀ x ∈ W, ∃ U, IsOpen U ∧ x.base ∈ U ∧ over F U x.layer ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter W W' h h' := fun x hx ↦ by
    obtain ⟨U, hU, hxU, hW⟩ := h x hx.1
    obtain ⟨V, hV, hxV, hW'⟩ := h' x hx.2
    exact ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, fun y hy ↦
      ⟨hW ⟨hy.1.1, hy.2⟩, hW' ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion S h := fun x ⟨W, hW, hx⟩ ↦ by
    obtain ⟨U, hU, hxU, h⟩ := h W hW x hx
    exact ⟨U, hU, hxU, h.trans (subset_sUnion_of_mem hW)⟩

/-- The definition of the open sets. -/
theorem isOpen_iff {W : Set (ThreeLayers F)} :
    IsOpen W ↔ ∀ x ∈ W, ∃ U, IsOpen U ∧ x.base ∈ U ∧ over F U x.layer ⊆ W := Iff.rfl

/-- The basic sets are open. -/
theorem isOpen_over {U : Set Z} (hU : IsOpen U) (i : Option Bool) : IsOpen (over F U i) := by
  rintro x ⟨hx, hi⟩
  refine ⟨U, hU, hx, fun y hy ↦ ⟨hy.1, ?_⟩⟩
  rcases hi with hi | rfl
  · exact Or.inl hi
  · exact hy.2

omit [TopologicalSpace Z] in
/-- A point lies in its basic neighbourhoods. -/
theorem self_mem_over {U : Set Z} {x : ThreeLayers F} (hx : x.base ∈ U) : x ∈ over F U x.layer :=
  ⟨hx, Or.inr rfl⟩

/-- The basic neighbourhoods of a point. -/
theorem mem_nhds {W : Set (ThreeLayers F)} {x : ThreeLayers F} :
    W ∈ 𝓝 x ↔ ∃ U, IsOpen U ∧ x.base ∈ U ∧ over F U x.layer ⊆ W := by
  refine ⟨fun h ↦ ?_, fun ⟨U, hU, hx, h⟩ ↦
    mem_of_superset ((isOpen_over hU _).mem_nhds (self_mem_over hx)) h⟩
  obtain ⟨V, hVW, hV, hx⟩ := mem_nhds_iff.1 h
  obtain ⟨U, hU, hxU, h⟩ := hV x hx
  exact ⟨U, hU, hxU, h.trans hVW⟩

/-- The projection to the space below is continuous. -/
theorem continuous_base : Continuous (base : ThreeLayers F → Z) :=
  continuous_def.2 fun U hU _ hx ↦ ⟨U, hU, hx, fun _ hy ↦ hy.1⟩

/-- The upper layers are open. -/
theorem isOpen_layer (b : Bool) : IsOpen {x : ThreeLayers F | x.layer = some b} := by
  rintro ⟨z, _, hz⟩ rfl
  exact ⟨univ, isOpen_univ, trivial, fun y hy ↦ hy.2.resolve_left (by simp)⟩

/-- The map from one of the sets to its layer. -/
@[expose] def incl (F : Option Bool → Set Z) (i : Option Bool) (z : F i) : ThreeLayers F :=
  ⟨z, i, z.property⟩

/-- The layers have the subspace topology. -/
theorem continuous_incl (i : Option Bool) : Continuous (incl F i) := by
  refine continuous_def.2 fun W hW ↦ isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
  obtain ⟨U, hU, hzU, h⟩ := hW _ hz
  exact mem_of_superset ((hU.preimage continuous_subtypeVal).mem_nhds hzU)
    fun y hy ↦ h ⟨hy, Or.inr rfl⟩

/-- The upper layers are open copies of their sets. -/
theorem isOpenEmbedding_incl (b : Bool) : IsOpenEmbedding (incl F (some b)) := by
  refine .of_continuous_injective_isOpenMap (continuous_incl _)
    (fun x y h ↦ Subtype.ext (congrArg base h)) fun V hV ↦ ?_
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hV
  rintro _ ⟨z, hz, rfl⟩
  refine ⟨U, hU, hz, fun y hy ↦ ?_⟩
  have hl : y.layer = some b := hy.2.resolve_left (by simp [incl])
  exact ⟨⟨y.base, hl ▸ y.mem⟩, hy.1, ThreeLayers.ext rfl hl.symm⟩

/-- A point in the closure of one of the sets gives a point in the closure of its layer. -/
theorem exists_mem_over {U : Set Z} (hU : IsOpen U) {z : Z} (hz : z ∈ U) {i j : Option Bool}
    (h : z ∈ closure (F i)) (hj : j = none ∨ i = j) : ∃ y ∈ over F U j, y.layer = i := by
  obtain ⟨y, hy, hyF⟩ := mem_closure_iff.1 h U hU hz
  exact ⟨⟨y, i, hyF⟩, ⟨hy, hj⟩, rfl⟩

/-! ### Separation -/

/-- The space is Hausdorff if this holds for the space below and the upper layers are disjoint from
the lower layer. -/
theorem t2Space [T2Space Z] (h : ∀ b, Disjoint (F (some b)) (F none)) :
    T2Space (ThreeLayers F) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hb : x.base = y.base
  · have hl : x.layer ≠ y.layer := fun hl ↦ hxy (ThreeLayers.ext hb hl)
    obtain ⟨a, ha⟩ : ∃ a, x.layer = some a := by
      by_contra! hx
      have hx : x.layer = none := Option.eq_none_iff_forall_ne_some.2 hx
      obtain ⟨b, hy⟩ := Option.ne_none_iff_exists'.1 (hx ▸ hl.symm)
      exact disjoint_left.1 (h b) (hy ▸ y.mem) (hb ▸ hx ▸ x.mem)
    obtain ⟨b, hb'⟩ : ∃ b, y.layer = some b := by
      by_contra! hy
      have hy : y.layer = none := Option.eq_none_iff_forall_ne_some.2 hy
      exact disjoint_left.1 (h a) (ha ▸ x.mem) (hb ▸ hy ▸ y.mem)
    refine ⟨_, _, isOpen_layer a, isOpen_layer b, ha, hb', disjoint_left.2 fun z hz hz' ↦ ?_⟩
    exact hl (ha.trans ((hz.symm.trans hz').trans hb'.symm))
  · obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hb
    exact ⟨_, _, hU.preimage continuous_base, hV.preimage continuous_base, hx, hy,
      hd.preimage _⟩

/-- The space is semiregular if the space below is regular and the lower layer lies in the closure
of both upper layers. -/
theorem semiregularSpace [RegularSpace Z] (h : ∀ b, F none ⊆ closure (F (some b))) :
    SemiregularSpace (ThreeLayers F) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) fun x W hx hW ↦ ?_⟩
  obtain ⟨U, hU, hxU, hUW⟩ := hW x hx
  obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hxU)
  have hxV : x ∈ over F (interior V) x.layer :=
    self_mem_over (mem_interior_iff_mem_nhds.2 hV)
  refine ⟨interior (closure (over F (interior V) x.layer)), ?_,
    interior_maximal subset_closure (isOpen_over isOpen_interior _) hxV, fun y hy ↦ hUW ?_⟩
  · exact subset_antisymm (interior_mono (closure_minimal interior_subset isClosed_closure))
      (interior_maximal subset_closure isOpen_interior)
  have hyU : y.base ∈ U := by
    refine hVU (closure_minimal (t := base ⁻¹' V) ?_ (hVc.preimage continuous_base)
      (interior_subset hy))
    exact fun z hz ↦ (interior_subset hz.1 : z.base ∈ V)
  refine ⟨hyU, ?_⟩
  rcases hi : x.layer with _ | b
  · exact Or.inl rfl
  -- All points in the closure of the set belong to the layer `b` or to the lower layer.
  have hno {z : ThreeLayers F} (hz : z ∈ closure (over F (interior V) x.layer)) :
      z.layer ≠ some (!b) := fun hz' ↦ by
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.1 hz _ (isOpen_layer (!b)) hz'
    have h1 := hw'.2.resolve_left (by simp [hi])
    rw [hi, show w.layer = some (!b) from hw] at h1
    simp at h1
  refine Or.inr ?_
  rcases hj : y.layer with _ | c
  · obtain ⟨O, hO, hyO, hOW⟩ := (isOpen_interior (s := closure (over F (interior V) x.layer))) y hy
    obtain ⟨z, hz, hz'⟩ := exists_mem_over hO hyO (h (!b) (hj ▸ y.mem)) (Or.inl hj)
    exact absurd hz' (hno (interior_subset (hOW hz)))
  · have := hno (interior_subset hy)
    rw [hj] at this
    cases b <;> cases c <;> simp_all

/-- The space is not regular if an upper layer contains a point in the closure of the lower layer,
and the lower layer lies in the closure of this upper layer. -/
theorem not_regularSpace {b : Bool} {z : Z} (hz : z ∈ F (some b)) (hz' : z ∈ closure (F none))
    (h : F none ⊆ closure (F (some b))) : ¬RegularSpace (ThreeLayers F) := by
  intro _
  let x : ThreeLayers F := ⟨z, some b, hz⟩
  obtain ⟨V, hV, hVc, hVs⟩ := exists_mem_nhds_isClosed_subset
    ((isOpen_layer (F := F) b).mem_nhds (show x.layer = some b from rfl))
  obtain ⟨U, hU, hxU, hUV⟩ := mem_nhds.1 hV
  obtain ⟨s, hs, hsF⟩ := mem_closure_iff.1 hz' U hU hxU
  have hsV : (⟨s, none, hsF⟩ : ThreeLayers F) ∈ V := by
    refine hVc.closure_eq ▸ mem_closure_iff_nhds.2 fun W hW ↦ ?_
    obtain ⟨O, hO, hsO, hOW⟩ := mem_nhds.1 hW
    obtain ⟨y, hy, hy'⟩ := exists_mem_over (j := none) (hO.inter hU) ⟨hsO, hs⟩ (h hsF) (Or.inl rfl)
    exact ⟨y, hOW ⟨hy.1.1, Or.inl rfl⟩, hUV ⟨hy.1.2, Or.inr hy'⟩⟩
  simpa using hVs hsV

/-- If the upper layers have a common point in the closure of the lower layer, and the lower layer
lies in the closure of both upper layers, then the two copies of this point do not have disjoint
closed neighbourhoods. -/
theorem not_t25Space {z : Z} (hz : ∀ b, z ∈ F (some b)) (hz' : z ∈ closure (F none))
    (h : ∀ b, F none ⊆ closure (F (some b))) : ¬T25Space (ThreeLayers F) := by
  intro _
  let x (b : Bool) : ThreeLayers F := ⟨z, some b, hz b⟩
  have hne : x false ≠ x true := fun h ↦ by simpa [x] using congrArg layer h
  obtain ⟨V, hV, W, hW, hd⟩ := exists_nhds_disjoint_closure hne
  obtain ⟨U₁, hU₁, h1, hUV⟩ := mem_nhds.1 hV
  obtain ⟨U₂, hU₂, h2, hUW⟩ := mem_nhds.1 hW
  obtain ⟨s, hs, hsF⟩ := mem_closure_iff.1 hz' _ (hU₁.inter hU₂) ⟨h1, h2⟩
  have key {b : Bool} {U : Set Z} {V : Set (ThreeLayers F)} (hU : IsOpen U) (hsU : s ∈ U)
      (hUV : over F U (some b) ⊆ V) : (⟨s, none, hsF⟩ : ThreeLayers F) ∈ closure V := by
    refine mem_closure_iff_nhds.2 fun W hW ↦ ?_
    obtain ⟨O, hO, hsO, hOW⟩ := mem_nhds.1 hW
    obtain ⟨y, hy, hy'⟩ := exists_mem_over (j := none) (hO.inter hU) ⟨hsO, hsU⟩ (h b hsF)
      (Or.inl rfl)
    exact ⟨y, hOW ⟨hy.1.1, Or.inl rfl⟩, hUV ⟨hy.1.2, Or.inr hy'⟩⟩
  exact disjoint_left.1 hd (key hU₁ hs.1 hUV) (key hU₂ hs.2 hUW)

/-! ### Disconnectedness -/

omit [TopologicalSpace Z] in
/-- Two different points over the same point lie in different upper layers. -/
theorem layers_of_base_eq (h : ∀ b, Disjoint (F (some b)) (F none)) {x y : ThreeLayers F}
    (hb : x.base = y.base) (hxy : x ≠ y) : ∃ b, x.layer = some b ∧ y.layer = some (!b) := by
  have hl : x.layer ≠ y.layer := fun hl ↦ hxy (ThreeLayers.ext hb hl)
  rcases hi : x.layer with _ | a <;> rcases hj : y.layer with _ | b
  · exact absurd (hi.trans hj.symm) hl
  · exact absurd (hb ▸ hi ▸ x.mem) (disjoint_left.1 (h b) (hj ▸ y.mem))
  · exact absurd (hb ▸ hj ▸ y.mem : x.base ∈ F none) (disjoint_left.1 (h a) (hi ▸ x.mem))
  · refine ⟨a, rfl, ?_⟩
    rw [hi, hj] at hl
    cases a <;> cases b <;> simp_all

/-- The space is totally disconnected if this holds for the space below and the upper layers are
disjoint from the lower layer. -/
theorem totallyDisconnectedSpace [TotallyDisconnectedSpace Z]
    (h : ∀ b, Disjoint (F (some b)) (F none)) : TotallyDisconnectedSpace (ThreeLayers F) := by
  refine ⟨fun C _ hC x hx y hy ↦ ?_⟩
  by_contra hxy
  have hb : ∀ z ∈ C, z.base = x.base := fun z hz ↦
    (hC.image _ continuous_base.continuousOn).subsingleton ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
  obtain ⟨b, h1, h2⟩ := layers_of_base_eq h (hb y hy).symm hxy
  have hc : C ⊆ {z | z.layer = some b} ∪ {z | z.layer = some (!b)} := fun z hz ↦ by
    by_cases hzx : z = x
    · exact Or.inl (hzx ▸ h1)
    · obtain ⟨c, h3, h4⟩ := layers_of_base_eq h (hb z hz) hzx
      refine Or.inr ?_
      have : some b = some (!c) := h1.symm.trans h4
      change z.layer = _
      rw [h3]
      cases b <;> cases c <;> simp_all
  obtain ⟨z, -, h3, h4⟩ := hC _ _ (isOpen_layer b) (isOpen_layer (!b)) hc ⟨x, hx, h1⟩ ⟨y, hy, h2⟩
  have : some b = some (!b) := h3.symm.trans h4
  simp at this

/-- The space is totally separated if this holds for the space below and the three sets are
pairwise disjoint. -/
theorem totallySeparatedSpace [TotallySeparatedSpace Z]
    (h : ∀ b, Disjoint (F (some b)) (F none)) (h' : Disjoint (F (some false)) (F (some true))) :
    TotallySeparatedSpace (ThreeLayers F) := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  have hb : x.base ≠ y.base := fun hb ↦ by
    obtain ⟨b, h1, h2⟩ := layers_of_base_eq h hb hxy
    have hx := h1 ▸ x.mem
    have hy := h2 ▸ y.mem
    rw [← hb] at hy
    cases b
    · exact disjoint_left.1 h' hx hy
    · exact disjoint_left.1 h' hy hx
  obtain ⟨U, hU, h1, h2⟩ := totallySeparatedSpace_iff_exists_isClopen.1 ‹_› hb
  exact ⟨_, hU.preimage continuous_base, h1, h2⟩

/-- The space is scattered if this holds for the space below and the upper layers are disjoint from
the lower layer. -/
theorem scatteredSpace [ScatteredSpace Z] (h : ∀ b, Disjoint (F (some b)) (F none)) :
    ScatteredSpace (ThreeLayers F) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  obtain ⟨_, ⟨x, hx, rfl⟩, U, hU, hUS⟩ :=
    scatteredSpace_iff_exists_isolated.1 ‹_› (base '' S) (hS.image _)
  obtain ⟨V, hVU, hV, hxV⟩ := _root_.mem_nhds_iff.1 hU
  refine ⟨x, hx, over F V x.layer, mem_nhds.2 ⟨V, hV, hxV, Subset.rfl⟩, fun y ⟨hy, hyS⟩ ↦ ?_⟩
  have hb : y.base = x.base := hUS ⟨hVU hy.1, y, hyS, rfl⟩
  by_contra hyx
  obtain ⟨b, h1, h2⟩ := layers_of_base_eq h hb hyx
  have := hy.2.resolve_left (by simp [h2])
  rw [h1, h2] at this
  simp at this

/-- Hausdorff and semiregular spaces with three layers. -/
theorem separation :
    (T2Space Z → (∀ b, Disjoint (F (some b)) (F none)) → T2Space (ThreeLayers F)) ∧
    (RegularSpace Z → (∀ b, F none ⊆ closure (F (some b))) → SemiregularSpace (ThreeLayers F)) :=
  ⟨fun _ ↦ t2Space, fun _ ↦ semiregularSpace⟩

/-- Points without small closed neighbourhoods, if the lower layer lies in the closure of both upper
layers. -/
theorem closed_neighbourhoods {z : Z} (hz' : z ∈ closure (F none))
    (h : ∀ b, F none ⊆ closure (F (some b))) :
    (∀ b, z ∈ F (some b) → ¬RegularSpace (ThreeLayers F)) ∧
      ((∀ b, z ∈ F (some b)) → ¬T25Space (ThreeLayers F)) :=
  ⟨fun b hz ↦ not_regularSpace hz hz' (h b), fun hz ↦ not_t25Space hz hz' h⟩

/-! ### Sequences and compactness -/

/-- The space is sequentially discrete if this holds for the space below and the upper layers are
disjoint from the lower layer. -/
theorem sequentiallyDiscreteSpace [SequentiallyDiscreteSpace Z]
    (h : ∀ b, Disjoint (F (some b)) (F none)) : SequentiallyDiscreteSpace (ThreeLayers F) := by
  refine ⟨fun u x hu ↦ ?_⟩
  filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    ((continuous_base.tendsto x).comp hu),
    hu.eventually ((isOpen_over isOpen_univ x.layer).mem_nhds (self_mem_over trivial))]
    with n hn hn'
  by_contra hne
  obtain ⟨b, h1, h2⟩ := layers_of_base_eq h hn hne
  have := hn'.2.resolve_left (by simp [h2])
  rw [h1, h2] at this
  simp at this

/-- Properties of the space below that pass to the space with three layers if the upper layers are
disjoint from the lower layer. -/
theorem transfer (h : ∀ b, Disjoint (F (some b)) (F none)) :
    (TotallyDisconnectedSpace Z → TotallyDisconnectedSpace (ThreeLayers F)) ∧
    (TotallySeparatedSpace Z → Disjoint (F (some false)) (F (some true)) →
      TotallySeparatedSpace (ThreeLayers F)) ∧
    (ScatteredSpace Z → ScatteredSpace (ThreeLayers F)) ∧
    (SequentiallyDiscreteSpace Z → SequentiallyDiscreteSpace (ThreeLayers F)) :=
  ⟨fun _ ↦ totallyDisconnectedSpace h, fun _ ↦ totallySeparatedSpace h, fun _ ↦ scatteredSpace h,
    fun _ ↦ sequentiallyDiscreteSpace h⟩

/-- The space is countably compact if the three sets are. -/
theorem countablyCompactSpace (h : ∀ i, IsCountablyCompact (F i)) :
    CountablyCompactSpace (ThreeLayers F) := by
  have h' (i : Option Bool) : IsCountablyCompact (range (incl F i)) := by
    have : CountablyCompactSpace (F i) := isCountablyCompact_iff_countablyCompactSpace.1 (h i)
    exact image_univ ▸ CountablyCompactSpace.isCountablyCompact_univ.image (continuous_incl i)
  refine ⟨(((h' none).union (h' (some false))).union (h' (some true))).of_isClosed_subset
    isClosed_univ ?_⟩
  rintro ⟨z, _ | _ | _, hz⟩ -
  exacts [Or.inl (Or.inl ⟨⟨z, hz⟩, rfl⟩), Or.inl (Or.inr ⟨⟨z, hz⟩, rfl⟩), Or.inr ⟨⟨z, hz⟩, rfl⟩]

/-- The space is separable if a countable set is dense in both upper layers and the lower layer lies
in the closure of one of them. -/
theorem separableSpace {D : Set Z} (hD : D.Countable) (hDF : ∀ b, D ⊆ F (some b))
    (h : ∀ i, F i ⊆ closure D) : SeparableSpace (ThreeLayers F) := by
  have := hD.to_subtype
  refine ⟨range fun q : D × Bool ↦ ⟨q.1, some q.2, hDF q.2 q.1.property⟩, countable_range _,
    fun x ↦ mem_closure_iff_nhds.2 fun W hW ↦ ?_⟩
  obtain ⟨U, hU, hxU, hUW⟩ := mem_nhds.1 hW
  obtain ⟨d, hdU, hd⟩ := mem_closure_iff.1 (h _ x.mem) U hU hxU
  rcases hi : x.layer with _ | b
  · exact ⟨_, hUW ⟨hdU, Or.inl hi⟩, (⟨d, hd⟩, false), rfl⟩
  · exact ⟨_, hUW ⟨hdU, Or.inr hi.symm⟩, (⟨d, hd⟩, b), rfl⟩

/-- An isolated point of the space below that lies in an upper layer gives an isolated point. -/
theorem hasIsolatedPoint {z : Z} (hz : IsOpen {z}) {b : Bool} (h : z ∈ F (some b)) :
    HasIsolatedPoint (ThreeLayers F) := by
  refine ⟨⟨z, some b, h⟩, ?_⟩
  have : ({⟨z, some b, h⟩} : Set (ThreeLayers F)) = over F {z} (some b) := by
    ext y
    refine ⟨fun hy ↦ hy ▸ ⟨rfl, Or.inr rfl⟩, fun hy ↦ ?_⟩
    exact ThreeLayers.ext hy.1 (hy.2.resolve_left (by simp))
  exact this ▸ isOpen_over hz _

/-- The space is countable if the space below is. -/
instance [Countable Z] : Countable (ThreeLayers F) :=
  Function.Injective.countable (f := fun x : ThreeLayers F ↦ (x.base, x.layer)) fun _ _ h ↦
    ThreeLayers.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

end ThreeLayers

end TopologyByExample
