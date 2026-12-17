/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.DendriteArcAttachments
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.TinyBundle062
public import TopologyByExample.Theorems.TinyBundle064

/-!
# `TopologyByExample.Theorems.TinyBundle066`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FiniteArcCovers
section _Consolidated_001

/-!
# Finite arc covers and the components they meet

A finite union of embedded arcs and singleton sets meets only finitely many
components of any one-point complement. Removing a point from an embedded
interval splits its parameter set into at most two connected pieces. This
finite bound supplies unused branches when extending a finite-tree embedding
at a point of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An interval map parametrizes either an embedded arc or a singleton. -/
def IsArcMap (f : C(I, X)) : Prop := Function.Injective f ∨ (range f).Subsingleton

/-- The space is covered by finitely many actual arcs and singleton sets. -/
def HasFiniteArcCover (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ F : Finset C(I, X), (∀ f ∈ F, IsArcMap f) ∧ ∀ x, ∃ f ∈ F, x ∈ range f

/-- The unit interval has a one-arc cover. -/
theorem hasFiniteArcCover_unitInterval : HasFiniteArcCover I := by
  classical
  refine ⟨{ContinuousMap.id I}, ?_, ?_⟩
  · intro f hf
    have hf' : f = ContinuousMap.id I := Finset.mem_singleton.mp hf
    subst f
    exact Or.inl Function.injective_id
  · intro x
    exact ⟨ContinuousMap.id I, Finset.mem_singleton_self _, x, rfl⟩

/-- A singleton space has a one-piece constant arc cover. -/
theorem hasFiniteArcCover_of_subsingleton [Subsingleton X] [Nonempty X] : HasFiniteArcCover X := by
  classical
  let x : X := Classical.choice inferInstance
  refine ⟨{ContinuousMap.const I x}, ?_, ?_⟩
  · intro f _
    exact Or.inr (fun _ _ _ _ ↦ Subsingleton.elim _ _)
  · intro y
    exact ⟨ContinuousMap.const I x, Finset.mem_singleton_self _, 0, Subsingleton.elim _ _⟩

/-- Injective continuous maps preserve the arc-or-singleton condition. -/
theorem IsArcMap.comp {g : C(I, X)} (hg : IsArcMap g) (f : C(X, Y))
    (hf : Function.Injective f) : IsArcMap (f.comp g) := by
  rcases hg with hg | hg
  · exact Or.inl (hf.comp hg)
  · apply Or.inr
    change (range (f ∘ g)).Subsingleton
    rw [range_comp]
    exact hg.image f

/-- A continuous bijection transports finite arc covers. -/
theorem HasFiniteArcCover.map (hX : HasFiniteArcCover X) (f : C(X, Y))
    (hf : Function.Bijective f) : HasFiniteArcCover Y := by
  classical
  obtain ⟨F, hF, hcover⟩ := hX
  refine ⟨F.image (fun g ↦ f.comp g), ?_, ?_⟩
  · intro g hg
    obtain ⟨g₀, hg₀, he⟩ := Finset.mem_image.mp hg
    subst g
    exact (hF g₀ hg₀).comp f hf.1
  · intro y
    obtain ⟨x, rfl⟩ := hf.2 y
    obtain ⟨g, hg, t, ht⟩ := hcover x
    exact ⟨f.comp g, Finset.mem_image.mpr ⟨g, hg, rfl⟩, t, congrArg f ht⟩

/-- The connected components of a puncture which are met by a specified subset. -/
def componentTrace (c : X) (S : Set X) : Set (ConnectedComponents ({c}ᶜ : Set X)) :=
  ConnectedComponents.mk '' ((Subtype.val : ({c}ᶜ : Set X) → X) ⁻¹' S)

/-- Taking component traces commutes with unions. -/
theorem componentTrace_union (c : X) (S T : Set X) :
    componentTrace c (S ∪ T) = componentTrace c S ∪ componentTrace c T := by
  simp only [componentTrace, preimage_union, image_union]

/-- The punctured point itself makes no contribution to a component trace. -/
theorem componentTrace_diff_singleton (c : X) (S : Set X) :
    componentTrace c (S \ {c}) = componentTrace c S := by
  unfold componentTrace
  congr 1
  ext x
  exact and_iff_left x.property

/-- A finite set meets only finitely many puncture components. -/
theorem finite_componentTrace_of_finite (c : X) {S : Set X} (hS : S.Finite) :
    (componentTrace c S).Finite :=
  (hS.preimage Subtype.val_injective.injOn).image ConnectedComponents.mk

/-- A connected set avoiding the puncture meets at most one component. -/
theorem subsingleton_componentTrace (c : X) {S : Set X} (hS : IsPreconnected S)
    (hc : c ∉ S) : (componentTrace c S).Subsingleton := by
  have hsub : S ⊆ ({c} : Set X)ᶜ := fun x hx he ↦ hc ((mem_singleton_iff.mp he) ▸ hx)
  have hpre : IsPreconnected ((Subtype.val : ({c}ᶜ : Set X) → X) ⁻¹' S) := by
    apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_inter_range, Subtype.range_val, inter_eq_left.mpr hsub]
    exact hS
  rintro a ⟨x, hx, rfl⟩ b ⟨y, hy, rfl⟩
  exact ConnectedComponents.coe_eq_coe'.mpr (hpre.subset_connectedComponent hy hx)

/-- An embedded arc meets only finitely many components of a one-point complement. -/
theorem finite_componentTrace_arc (c : X) (f : C(I, X)) (hf : Function.Injective f) :
    (componentTrace c (range f)).Finite := by
  by_cases hc : c ∈ range f
  · obtain ⟨t, rfl⟩ := hc
    have he : range f \ {f t} = f '' Iio t ∪ f '' Ioi t := by
      ext x
      constructor
      · rintro ⟨⟨u, rfl⟩, hu⟩
        have hut : u ≠ t := fun h ↦ hu (mem_singleton_iff.mpr (congrArg f h))
        rcases lt_or_gt_of_ne hut with h | h
        · exact Or.inl ⟨u, h, rfl⟩
        · exact Or.inr ⟨u, h, rfl⟩
      · rintro (⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩)
        · exact ⟨mem_range_self u, fun h ↦
            (ne_of_lt hu) (congrArg Subtype.val (hf (mem_singleton_iff.mp h)))⟩
        · exact ⟨mem_range_self u, fun h ↦
            (ne_of_gt hu) (congrArg Subtype.val (hf (mem_singleton_iff.mp h)))⟩
    rw [← componentTrace_diff_singleton, he, componentTrace_union]
    apply Set.Finite.union
    · apply (subsingleton_componentTrace (f t)
        (isPreconnected_Iio.image f f.continuous.continuousOn) ?_).finite
      rintro ⟨u, hu, huf⟩
      exact (ne_of_lt hu) (congrArg Subtype.val (hf huf))
    · apply (subsingleton_componentTrace (f t)
        (isPreconnected_Ioi.image f f.continuous.continuousOn) ?_).finite
      rintro ⟨u, hu, huf⟩
      exact (ne_of_gt hu) (congrArg Subtype.val (hf huf))
  · exact (subsingleton_componentTrace c (isPreconnected_range f.continuous) hc).finite

/-- An arc or singleton meets only finitely many puncture components. -/
theorem IsArcMap.finite_componentTrace {f : C(I, X)} (hf : IsArcMap f) (c : X) :
    (componentTrace c (range f)).Finite := by
  rcases hf with hf | hf
  · exact finite_componentTrace_arc c f hf
  · exact finite_componentTrace_of_finite c hf.finite

/-- A finite-arc image meets only finitely many components at any puncture of the target. -/
theorem HasFiniteArcCover.finite_componentTrace_image (hX : HasFiniteArcCover X)
    (f : C(X, Y)) (hf : Function.Injective f) (c : Y) :
    (componentTrace c (range f)).Finite := by
  obtain ⟨F, hF, hcover⟩ := hX
  have he : range f = ⋃ g ∈ F, range (f.comp g) := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      obtain ⟨g, hg, t, ht⟩ := hcover x
      exact mem_iUnion₂.mpr ⟨g, hg, t, congrArg f ht⟩
    · intro hy
      obtain ⟨g, _, t, rfl⟩ := mem_iUnion₂.mp hy
      exact mem_range_self (g t)
  rw [he]
  simp only [componentTrace, preimage_iUnion, image_iUnion]
  exact F.finite_toSet.biUnion fun g hg ↦ ((hF g hg).comp f hf).finite_componentTrace c

/-- A union of two finite arc covers is again a finite arc cover. -/
theorem HasFiniteArcCover.union {S T : Set X} (hS : HasFiniteArcCover S)
    (hT : HasFiniteArcCover T) : HasFiniteArcCover (S ∪ T : Set X) := by
  classical
  obtain ⟨F, hF, hFc⟩ := hS
  obtain ⟨G, hG, hGc⟩ := hT
  let f : C(S, (S ∪ T : Set X)) :=
    ⟨fun x ↦ ⟨x.val, Or.inl x.property⟩, continuous_subtypeVal.subtype_mk _⟩
  let g : C(T, (S ∪ T : Set X)) :=
    ⟨fun x ↦ ⟨x.val, Or.inr x.property⟩, continuous_subtypeVal.subtype_mk _⟩
  have hf : Function.Injective f := fun _ _ he ↦
    Subtype.ext (congrArg (fun z : (S ∪ T : Set X) ↦ z.val) he)
  have hg : Function.Injective g := fun _ _ he ↦
    Subtype.ext (congrArg (fun z : (S ∪ T : Set X) ↦ z.val) he)
  refine ⟨F.image (fun a ↦ f.comp a) ∪ G.image (fun a ↦ g.comp a), ?_, ?_⟩
  · intro a ha
    rcases Finset.mem_union.mp ha with ha | ha
    · obtain ⟨b, hb, he⟩ := Finset.mem_image.mp ha
      subst a
      exact (hF b hb).comp f hf
    · obtain ⟨b, hb, he⟩ := Finset.mem_image.mp ha
      subst a
      exact (hG b hb).comp g hg
  · intro x
    rcases x.property with hx | hx
    · obtain ⟨a, ha, t, ht⟩ := hFc ⟨x.val, hx⟩
      refine ⟨f.comp a, Finset.mem_union_left _ (Finset.mem_image.mpr ⟨a, ha, rfl⟩), t, ?_⟩
      exact Subtype.ext (congrArg (fun z : S ↦ z.val) ht)
    · obtain ⟨a, ha, t, ht⟩ := hGc ⟨x.val, hx⟩
      refine ⟨g.comp a, Finset.mem_union_right _ (Finset.mem_image.mpr ⟨a, ha, rfl⟩), t, ?_⟩
      exact Subtype.ext (congrArg (fun z : T ↦ z.val) ht)

/-- Attaching one interval preserves a finite arc cover. -/
theorem HasFiniteArcCover.attachment (hX : HasFiniteArcCover X) (p : X) :
    HasFiniteArcCover (ArcAttachment.Space p) := by
  classical
  obtain ⟨F, hF, hcover⟩ := hX
  refine ⟨insert (ArcAttachment.arm p) (F.image (fun f ↦ (ArcAttachment.base p).comp f)),
    ?_, ?_⟩
  · intro f hf
    rcases Finset.mem_insert.mp hf with he | hf
    · subst f
      exact Or.inl (ArcAttachment.injective_arm p)
    · obtain ⟨g, hg, he⟩ := Finset.mem_image.mp hf
      subst f
      exact (hF g hg).comp _ (ArcAttachment.injective_base p)
  · intro z
    have hz : z ∈ range (ArcAttachment.base p) ∪ range (ArcAttachment.arm p) :=
      ArcAttachment.range_base_union_range_arm p ▸ mem_univ z
    rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
    · obtain ⟨f, hf, t, ht⟩ := hcover x
      exact ⟨(ArcAttachment.base p).comp f,
        Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨f, hf, rfl⟩), t,
        congrArg (ArcAttachment.base p) ht⟩
    · exact ⟨ArcAttachment.arm p, Finset.mem_insert_self _ _, t, rfl⟩

variable [T2Space X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
variable (hX : NoSimpleClosedCurve X)

include hX in
/-- The intrinsic arc between two points has a one-piece arc cover, including degeneracy. -/
theorem hasFiniteArcCover_arcHull (a b : X) : HasFiniteArcCover (arcHull a b) := by
  by_cases hab : a = b
  · subst b
    rw [arcHull_self]
    exact hasFiniteArcCover_of_subsingleton
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hab
    have hr := range_eq_arcHull hX p hp
    let f : C(I, arcHull a b) :=
      ⟨fun t ↦ ⟨p t, hr ▸ mem_range_self t⟩, p.continuous.subtype_mk _⟩
    apply hasFiniteArcCover_unitInterval.map f
    refine ⟨fun u v he ↦ hp (congrArg Subtype.val he), ?_⟩
    intro x
    have hx : x.val ∈ range p := by rw [hr]; exact x.property
    obtain ⟨t, ht⟩ := hx
    exact ⟨t, Subtype.ext ht⟩

include hX in
/-- Every rooted finite arc hull has a finite arc cover as an actual subspace. -/
theorem hasFiniteArcCover_finiteArcHull (a : X) (F : Finset X) :
    HasFiniteArcCover (finiteArcHull a F) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    rw [finiteArcHull_empty]
    exact hasFiniteArcCover_of_subsingleton
  | @insert b F _ ih =>
    rw [finiteArcHull_insert]
    exact (hasFiniteArcCover_arcHull hX a b).union ih

end TopologyByExample.DendriteTheory
end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.MillerCurveTraces
section _Consolidated_002

/-!
# Exact dense traces and projected avoidance on the constructed curves

The two dense graph traces give density on the entire part of the curve
over the chosen Cantor window. If a closed plane set misses the prescribed
trace, the projection of its intersection with the curve is nowhere dense
in that window: it is the union of the two closed graph preimages. This is
the precise projection property used in the fresh-point Baire argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- Dense exact trace on a graph gives ambient closure at every point of that graph. -/
theorem graph_mem_closure_trace {C : Set ℝ} (T : Set (C × ℝ))
    (f : C(ℝ, ℝ)) (hT : Dense {x : C | (x, f x) ∈ T})
    (J : Set (ℝ × ℝ)) (hJ : ∀ x : C, ((x : ℝ), f x) ∈ J) (x : C) :
    ((x : ℝ), f x) ∈ closure (((fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) '' T) ∩ J) := by
  have hc : Continuous (fun z : C ↦ ((z : ℝ), f z)) :=
    continuous_subtypeVal.prodMk (f.continuous.comp continuous_subtypeVal)
  apply closure_mono (s := (fun z : C ↦ ((z : ℝ), f z)) '' {z : C | (z, f z) ∈ T}) _
    (mem_closure_image hc.continuousAt (hT x))
  rintro p ⟨z, hz, rfl⟩
  exact ⟨⟨(z, f z), hz, rfl⟩, hJ z⟩

/-- Both exact graph traces together are dense on the curve over the full Cantor window. -/
theorem graphCurve_subset_closure_trace {C : Set ℝ} (T : Set (C × ℝ))
    (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x) {a b : ℝ} (hCab : C ⊆ Ioo a b)
    (hf : Dense {x : C | (x, f x) ∈ T}) (hg : Dense {x : C | (x, g x) ∈ T}) :
    graphCurve f g hfg a b ∩ (C ×ˢ univ) ⊆
      closure (((fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) '' T) ∩ graphCurve f g hfg a b) := by
  rintro ⟨x, y⟩ ⟨hpJ, hx, _⟩
  have hxab := hCab hx
  have hcase := ((mem_graphCurve_iff_of_ne_caps f g hfg
    (ne_of_gt hxab.1) (ne_of_lt hxab.2)).mp hpJ).2
  change y = f x ∨ y = g x at hcase
  rcases hcase with rfl | rfl
  · exact graph_mem_closure_trace T f hf _ (fun z ↦ lower_mem_graphCurve f g hfg
      ⟨(hCab z.property).1.le, (hCab z.property).2.le⟩) ⟨x, hx⟩
  · exact graph_mem_closure_trace T g hg _ (fun z ↦ upper_mem_graphCurve f g hfg
      ⟨(hCab z.property).1.le, (hCab z.property).2.le⟩) ⟨x, hx⟩

/-- The curve's intersection with a closed set missing its trace has nowhere-dense projection. -/
theorem isNowhereDense_curve_projection {C : Set ℝ} (T : Set (C × ℝ))
    (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x) {a b : ℝ} (hCab : C ⊆ Ioo a b)
    (hf : Dense {x : C | (x, f x) ∈ T}) (hg : Dense {x : C | (x, g x) ∈ T})
    {R : Set (ℝ × ℝ)} (hR : IsClosed R) (hRT : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ R) :
    IsNowhereDense {x : C | ∃ y : ℝ, ((x : ℝ), y) ∈ graphCurve f g hfg a b ∩ R} := by
  let ι : C × ℝ → ℝ × ℝ := fun p ↦ ((p.1 : ℝ), p.2)
  have hι : Continuous ι := (continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd
  have hd : Disjoint (ι ⁻¹' R) T := disjoint_left.mpr fun p hpR hpT ↦ hRT p hpT hpR
  have hfc := isNowhereDense_graph_preimage (f.restrict C) hf (hR.preimage hι) hd
  have hgc := isNowhereDense_graph_preimage (g.restrict C) hg (hR.preimage hι) hd
  have he : {x : C | ∃ y : ℝ, ((x : ℝ), y) ∈ graphCurve f g hfg a b ∩ R} =
      ((fun x : C ↦ ((x : ℝ), f x)) ⁻¹' R) ∪
        ((fun x : C ↦ ((x : ℝ), g x)) ⁻¹' R) := by
    ext x
    constructor
    · rintro ⟨y, hyJ, hyR⟩
      have hxab := hCab x.property
      rcases ((mem_graphCurve_iff_of_ne_caps f g hfg
        (ne_of_gt hxab.1) (ne_of_lt hxab.2)).mp hyJ).2 with rfl | rfl
      · exact Or.inl hyR
      · exact Or.inr hyR
    · rintro (hfR | hgR)
      · exact ⟨f x, lower_mem_graphCurve f g hfg
          ⟨(hCab x.property).1.le, (hCab x.property).2.le⟩, hfR⟩
      · exact ⟨g x, upper_mem_graphCurve f g hfg
          ⟨(hCab x.property).1.le, (hCab x.property).2.le⟩, hgR⟩
  rw [he]
  exact hfc.union hgc

end TopologyByExample.MillerGraphs
end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWCylinders
section _Consolidated_003

/-!
# A cylinder over a nonempty compact CW complex is not homogeneous

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u


variable {X : Type u} [TopologicalSpace X]

private theorem stable_centre {N : ℕ} {U : Set X} (ho : IsOpen U)
    (e : ball (0 : Fin N → ℝ) 1 ≃ₜ U)
    (H : C(I × X, X)) (h : ∀ x, H (0, x) = x) :
    ∃ t : I, t ≠ 0 ∧ ∃ x, H (t, x) = (e ⟨0, mem_ball_self zero_lt_one⟩).val := by
  let a : (Fin N → I) → ball (0 : Fin N → ℝ) 1 := fun v ↦
    ⟨fun i ↦ (v i).val - 1 / 2, by
      rw [mem_ball, dist_pi_lt_iff zero_lt_one]
      intro i
      rw [Real.dist_eq, Pi.zero_apply, sub_zero, abs_lt]
      constructor <;> linarith [(v i).property.1, (v i).property.2]⟩
  have ha : Continuous a := (continuous_pi fun i ↦
    ((continuous_apply i).subtypeVal.sub continuous_const)).subtype_mk _
  let F (p : I × (Fin N → I)) := H (p.1, (e (a p.2)).val)
  have hF : Continuous F :=
    H.continuous.comp (continuous_fst.prodMk
      (continuous_subtypeVal.comp (e.continuous.comp (ha.comp continuous_snd))))
  let O : Set ((Fin N → I) × U) :=
    {p | ∀ i, |(a p.1).val i - (e.symm p.2).val i| < 1 / 2}
  have hO : IsOpen O := by
    simp only [O, ofPred_forall]
    apply isOpen_iInter_of_finite
    intro i
    apply isOpen_lt _ continuous_const
    exact (((continuous_apply i).comp (ha.comp continuous_fst).subtypeVal).sub
      ((continuous_apply i).comp (e.symm.continuous.comp continuous_snd).subtypeVal)).abs
  let R := (fun p ↦ (p.2, F p)) ⁻¹' (Prod.map id Subtype.val '' O)
  have hr : IsOpen R :=
    ((IsOpenMap.id.prodMap ho.isOpenMap_subtypeVal) O hO).preimage (continuous_snd.prodMk hF)
  have hsub : ({0} : Set I) ×ˢ univ ⊆ R := by
    rintro ⟨t, v⟩ ⟨ht, _⟩
    change t = 0 at ht
    subst t
    refine ⟨(v, e (a v)), fun i ↦ ?_, ?_⟩
    · simp
    · simp [F, h]
  obtain ⟨T, V, hT, _, h0, hV, hTV⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hr hsub
  obtain ⟨t, ht, ht0⟩ : ∃ t ∈ T, t ≠ 0 := by
    by_contra! hn
    have he : T = {0} := Subset.antisymm (fun _ ht ↦ hn _ ht) h0
    have hc : IsClopen T := ⟨he ▸ isClosed_singleton, hT⟩
    exact one_ne_zero (hn 1 (by rw [hc.eq_univ ⟨0, h0 rfl⟩]; trivial))
  have hs (v : Fin N → I) : ∃ y : U, (v, y) ∈ O ∧ y.val = F (t, v) := by
    obtain ⟨⟨w, y⟩, hy, he⟩ := hTV (mk_mem_prod ht (hV (mem_univ v)))
    have hw : w = v := congrArg Prod.fst he
    exact ⟨y, hw ▸ hy, congrArg Prod.snd he⟩
  choose y hy hy' using hs
  have hcy : Continuous y := continuous_induced_rng.mpr (by
    change Continuous (fun v ↦ (y v).val)
    simp_rw [hy']
    exact hF.comp (continuous_const.prodMk continuous_id))
  let g : (Fin N → I) → Fin N → I := fun v i ↦
    ⟨(v i).val - (e.symm (y v)).val i, by
      have hi : |(v i).val - 1 / 2 - (e.symm (y v)).val i| < 1 / 2 := hy v i
      rw [abs_lt] at hi
      constructor <;> linarith⟩
  have hg : Continuous g := continuous_pi fun i ↦
    ((continuous_apply i).subtypeVal.sub
      ((continuous_apply i).comp (e.symm.continuous.comp hcy).subtypeVal)).subtype_mk _
  obtain ⟨v, hv⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval N).out g hg
  have he : e.symm (y v) = ⟨0, mem_ball_self zero_lt_one⟩ := by
    apply Subtype.ext
    funext i
    have hgi : (v i).val - (e.symm (y v)).val i = (v i).val :=
      congrArg Subtype.val (congrFun hv i)
    change (e.symm (y v)).val i = 0
    linarith
  refine ⟨t, ht0, (e (a v)).val, ?_⟩
  change F (t, v) = _
  rw [← hy', ← he, e.apply_symm_apply]

/-- Every point in a compact homogeneous CW complex is the image of the centre
of a Euclidean cell under a homeomorphism. -/
theorem cw_centre_chart [h : CWComplexSpace X] [CompactSpace X]
    [hh : HomogeneousSpace X] (x : X) :
    ∃ (N : ℕ) (U : Set X), IsOpen U ∧
      ∃ (e : ball (0 : Fin N → ℝ) 1 ≃ₜ U) (g : X ≃ₜ X),
        g (e ⟨0, mem_ball_self zero_lt_one⟩).val = x := by
  classical
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  have hc := cw_compact_finiteCells (X := X)
  rw [Topology.CWComplex.finite_iff_finite_cells] at hc
  let := Fintype.ofFinite (Σ n, hCW.cell n)
  have hn : Nonempty (Σ n, hCW.cell n) := by
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), hCW.map n i '' closedBall 0 1 := by
      rw [hCW.union']; exact Set.mem_univ x
    obtain ⟨n, hs⟩ := Set.mem_iUnion.mp hx
    obtain ⟨i, _⟩ := Set.mem_iUnion.mp hs
    exact ⟨⟨n, i⟩⟩
  obtain ⟨c, _, hc⟩ := (Finset.univ : Finset (Σ n, hCW.cell n)).exists_max_image
    Sigma.fst Finset.univ_nonempty
  have hmax (m) (hm : c.1 < m) : IsEmpty (hCW.cell m) :=
    ⟨fun j ↦ (hc ⟨m, j⟩ (Finset.mem_univ _)).not_gt hm⟩
  obtain ⟨ho, ⟨e⟩⟩ := cw_openCell_isOpen_of_maxDim hmax c.2
  obtain ⟨g, hg⟩ := hh.out (e ⟨0, mem_ball_self zero_lt_one⟩).val x
  exact ⟨c.1, _, ho, e, g, hg⟩

/-- A compact homogeneous CW complex has no point omitted by every positive-time
map in a deformation of its identity. -/
theorem cw_compact_homogeneous_stable [h : CWComplexSpace X] [CompactSpace X]
    [hh : HomogeneousSpace X] (x : X) (H : C(I × X, X)) (h0 : ∀ y, H (0, y) = y) :
    ∃ t : I, t ≠ 0 ∧ ∃ y, H (t, y) = x := by
  obtain ⟨N, U, ho, e, g, hg⟩ := cw_centre_chart x
  let F : C(I × X, X) :=
    ⟨fun p ↦ g.symm (H (p.1, g p.2)), by fun_prop⟩
  obtain ⟨t, ht, y, hy⟩ := stable_centre ho e F (by intro y; simp [F, h0])
  exact ⟨t, ht, g y, (g.symm_apply_eq.mp hy).trans hg⟩

/-- The free boundary of the cylinder can be moved off itself by arbitrarily
small deformations. -/
theorem cylinder_not_homogeneous [CWComplexSpace X] [CompactSpace X] [Nonempty X] :
    ¬HomogeneousSpace (X × I) := by
  intro h
  have : CWComplexSpace I := CWManifolds.unitInterval_cwComplexSpace
  have : CWComplexSpace (X × I) := prod_cwComplex_of_locallyCompact_right
  let H : C(I × X × I, X × I) := ⟨fun p ↦ (p.2.1, max p.1 p.2.2), by fun_prop⟩
  obtain ⟨t, ht, y, hy⟩ := cw_compact_homogeneous_stable
    (Classical.arbitrary X, (0 : I)) H (by intro p; simp [H])
  have he : max t y.2 = 0 := congrArg Prod.snd hy
  exact ht (le_antisymm ((le_max_left _ _).trans he.le) (unitInterval.nonneg t))

end TopologyByExample.CWComplexes
end

end _Consolidated_003
