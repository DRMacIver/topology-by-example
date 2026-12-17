/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.TinyBundle020

/-!
# `TopologyByExample.Theorems.TinyBundle032`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DoubleOriginPlaneArcs
section _Consolidated_001

/-!
# Local arcs in the double origin plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample

namespace DoubleOriginPlane

/-- The two kinds of half-ball at the origins and the balls away from them are images
of convex sets, yielding local arc connectedness. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    DoubleOriginPlane := by
  refine ⟨fun q U hU hq ↦ ?_⟩
  have ht := hU.mem_nhds hq
  rcases eq_origin'_or_eq_pt q with rfl | ⟨z, rfl⟩
  · obtain ⟨r, hr, hrU⟩ := nhds_basis_origin'.mem_iff.1 ht
    refine ⟨_, ((isOpen_ball.preimage continuous_proj).inter isOpen_lower),
      ⟨by simpa [mem_ball] using hr, origin'_mem_lower⟩, hrU, ?_⟩
    rw [preimage_ball_inter_lower]
    apply injectivelyPathConnectedSpace_image_of_continuousOn
      (continuousOn_ptLower_lowerPlane.mono inter_subset_right)
    · exact fun x _ y _ h ↦ by simpa using congrArg proj h
    · exact injectivelyPathConnectedSpace_of_convex ((convex_ball 0 r).inter convex_lowerPlane)
  · by_cases hz : z = 0
    · subst z
      obtain ⟨r, hr, hrU⟩ := nhds_basis_origin.mem_iff.1 ht
      refine ⟨_, ((isOpen_ball.preimage continuous_proj).inter isOpen_upper),
        ⟨by simpa [mem_ball] using hr, by simp⟩, hrU, ?_⟩
      rw [preimage_ball_inter_upper]
      exact injectivelyPathConnectedSpace_image_of_continuousOn
        (continuousOn_pt_upperPlane.mono inter_subset_right) pt_injective.injOn
        (injectivelyPathConnectedSpace_of_convex ((convex_ball 0 r).inter convex_upperPlane))
    · obtain ⟨r, hr, hrU⟩ := (nhds_basis_pt hz).mem_iff.1 ht
      let ρ := min r ‖z‖
      have hρ : 0 < ρ := lt_min hr (norm_pos_iff.mpr hz)
      have h0 := zero_not_mem_ball (z := z) (min_le_right r ‖z‖)
      refine ⟨proj ⁻¹' ball z ρ, isOpen_ball.preimage continuous_proj,
        mem_ball_self hρ, (preimage_mono (ball_subset_ball (min_le_left _ _))).trans hrU, ?_⟩
      rw [preimage_ball_eq_image h0]
      exact injectivelyPathConnectedSpace_image_of_continuousOn
        (continuousOn_pt_punctured.mono (ball_subset_punctured h0)) pt_injective.injOn
        (injectivelyPathConnectedSpace_of_convex (convex_ball z ρ))

end DoubleOriginPlane

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SineCurveArcs
section _Consolidated_002

/-!
# Arcs in the extended sine curve and the Warsaw circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Real

namespace TopologyByExample

/-- Two intersecting arc-connected subsets of a Hausdorff space have arc-connected union. -/
theorem injectivelyPathConnectedSpace_union {X : Type*} [TopologicalSpace X] [T2Space X]
    {s t : Set X}
    (hs : InjectivelyPathConnectedSpace s) (ht : InjectivelyPathConnectedSpace t) (hne :
        (s ∩ t).Nonempty) :
    InjectivelyPathConnectedSpace (s ∪ t : Set X) := by
  obtain ⟨u, hus, hut⟩ := hne
  let o : (s ∪ t : Set X) := ⟨u, Or.inl hus⟩
  have liftArc {a : Set X} (ha : a ⊆ s ∪ t) (hA : InjectivelyPathConnectedSpace a) (hu : u ∈ a)
      (z : (s ∪ t : Set X)) (hz : z.val ∈ a) : ArcJoined o z := by
    have h : ArcJoined (⟨u, hu⟩ : a) ⟨z.val, hz⟩ := hA.exists_injective_path _ _
    exact h.map (continuous_inclusion ha) (inclusion_injective ha)
  have h (z : (s ∪ t : Set X)) : ArcJoined o z := z.property.elim
    (liftArc subset_union_left hs hus z) (liftArc subset_union_right ht hut z)
  exact ⟨fun x y ↦ (h x).symm.trans (h y)⟩

open SineCurves

private theorem injectivelyPathConnectedSpace_graph : InjectivelyPathConnectedSpace graph :=
  injectivelyPathConnectedSpace_image_of_continuousOn
      (continuousOn_graphMap.mono Ioc_subset_Ioi_self)
    (fun _ _ _ _ h ↦ congrArg Prod.fst h) (injectivelyPathConnectedSpace_of_convex (convex_Ioc _ _))

/-- The extended topologist's sine curve is arc connected. -/
theorem ExtendedTopologistsSineCurve.injectivelyPathConnectedSpace :
    InjectivelyPathConnectedSpace ExtendedTopologistsSineCurve := by
  have hseg : InjectivelyPathConnectedSpace (limitSegment ∪ topSegment : Set (ℝ × ℝ)) :=
    injectivelyPathConnectedSpace_union
      (injectivelyPathConnectedSpace_of_convex ((convex_singleton _).prod (convex_Icc _ _)))
      (injectivelyPathConnectedSpace_of_convex ((convex_Icc _ _).prod (convex_singleton _)))
      ⟨(0, 1), ⟨rfl, by norm_num, le_rfl⟩, ⟨le_rfl, zero_le_one⟩, rfl⟩
  have hpi : 2 / π ∈ Ioc (0 : ℝ) 1 := ⟨by positivity, (div_le_one pi_pos).2 two_le_pi⟩
  have hsin : sin (2 / π)⁻¹ = 1 := by rw [inv_div, sin_pi_div_two]
  change InjectivelyPathConnectedSpace ((graph ∪ limitSegment) ∪ topSegment : Set (ℝ × ℝ))
  rw [union_assoc]
  exact injectivelyPathConnectedSpace_union injectivelyPathConnectedSpace_graph hseg ⟨(2 / π, 1),
    hsin ▸ mk_mem_graph hpi, Or.inr ⟨⟨hpi.1.le, hpi.2⟩, rfl⟩⟩

/-- The Warsaw circle is arc connected. -/
theorem WarsawCircle.injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace WarsawCircle
    := by
  have hsin : (-2 : ℝ) ≤ sin 1 := by linarith [neg_one_le_sin 1]
  have h1 : InjectivelyPathConnectedSpace ({0} ×ˢ Icc (-2) 1 : Set (ℝ × ℝ)) :=
    injectivelyPathConnectedSpace_of_convex ((convex_singleton _).prod (convex_Icc _ _))
  have h2 : InjectivelyPathConnectedSpace (Icc 0 1 ×ˢ {-2} : Set (ℝ × ℝ)) :=
    injectivelyPathConnectedSpace_of_convex ((convex_Icc _ _).prod (convex_singleton _))
  have h3 : InjectivelyPathConnectedSpace ({1} ×ˢ Icc (-2) (sin 1) : Set (ℝ × ℝ)) :=
    injectivelyPathConnectedSpace_of_convex ((convex_singleton _).prod (convex_Icc _ _))
  have harc : InjectivelyPathConnectedSpace warsawArc :=
    injectivelyPathConnectedSpace_union (injectivelyPathConnectedSpace_union h1 h2
      ⟨(0, -2), ⟨rfl, le_rfl, by norm_num⟩, ⟨le_rfl, zero_le_one⟩, rfl⟩) h3
      ⟨(1, -2), Or.inr ⟨⟨zero_le_one, le_rfl⟩, rfl⟩, rfl, le_rfl, hsin⟩
  change InjectivelyPathConnectedSpace warsawCircle
  rw [warsawCircle_eq]
  exact injectivelyPathConnectedSpace_union injectivelyPathConnectedSpace_graph harc ⟨(1, sin
      (1 : ℝ)⁻¹),
    mk_mem_graph ⟨one_pos, le_rfl⟩, Or.inr ⟨rfl, by rw [inv_one]; exact hsin, by rw [inv_one]⟩⟩

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.RightRayArcs
section _Consolidated_003

/-!
# Arcs in the right-ray topology on the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RightRayArcs

/-- Every open subset of the right-ray real line is arc connected. -/
theorem open_arc {U : Set (WithUpper ℝ)} (hU : IsOpen U) : InjectivelyPathConnectedSpace U := by
  let V : Set ℝ := WithUpper.toUpper ⁻¹' U
  have hv : IsUpperSet V := fun x y hxy hx ↦
    Topology.IsUpper.isUpperSet_of_isOpen hU hxy hx
  have ha : InjectivelyPathConnectedSpace V
      := injectivelyPathConnectedSpace_of_convex hv.ordConnected.convex
  have he : WithUpper.toUpper '' V = U :=
    image_preimage_eq _ WithUpper.toUpper.surjective
  rw [← he]
  exact injectivelyPathConnectedSpace_image_of_continuousOn
      WithUpper.continuous_toUpper.continuousOn
    WithUpper.toUpper.injective.injOn ha

/-- The right-ray real line is arc connected. -/
theorem arc : InjectivelyPathConnectedSpace (WithUpper ℝ) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp (open_arc isOpen_univ)

/-- The right-ray real line is locally arc connected. -/
theorem local_arc : LocallyInjectivelyPathConnectedSpace (WithUpper ℝ) :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, open_arc hU⟩⟩

end TopologyByExample.RightRayArcs
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.FinalTopologyArcs
section _Consolidated_004

/-!
# Arc components in final topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- The points that can be joined to a given point by arcs form an arc-connected set. -/
theorem injectivelyPathConnectedSpace_arcComponent (x : X) :
    InjectivelyPathConnectedSpace {y | ArcJoined x y} := by
  let s := {y | ArcJoined x y}
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨p, hp⟩ := (a.property.symm.trans b.property) (fun he ↦ hab (Subtype.ext he))
  have hm (t : unitInterval) : p t ∈ s := by
    have h : ArcJoined (0 : unitInterval) t :=
      injectivelyPathConnectedSpace_unitInterval.exists_injective_path _ _
    have hh := h.map p.continuous hp
    rw [p.source] at hh
    exact a.property.trans hh
  let q : Path a b :=
    { toFun := fun t ↦ ⟨p t, hm t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  exact ⟨q, fun _ _ e ↦ hp (congrArg Subtype.val e)⟩

/-- A Hausdorff final topology determined by locally injective maps from locally
arc-connected spaces is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_final {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, LocallyInjectivelyPathConnectedSpace (Y i)]
    (f : ∀ i, Y i → X) (hc : ∀ i, Continuous (f i))
    (hop : ∀ s : Set X, (∀ i, IsOpen (f i ⁻¹' s)) → IsOpen s)
    (hinj : ∀ i z, ∃ N, IsOpen N ∧ z ∈ N ∧ InjOn (f i) N) : LocallyInjectivelyPathConnectedSpace X
        := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  let c : U := ⟨x, hx⟩
  let A : Set U := {u | ArcJoined c u}
  let V : Set X := Subtype.val '' A
  have hV : IsOpen V := by
    apply hop
    intro i
    rw [isOpen_iff_mem_nhds]
    rintro z ⟨w, hw, hwz⟩
    have hzU : f i z ∈ U := hwz ▸ w.property
    obtain ⟨N, hN, hzN, hI⟩ := hinj i z
    obtain ⟨B, hB, hzB, hBN, hAB⟩ := LocallyInjectivelyPathConnectedSpace.exists_open z
      (N ∩ f i ⁻¹' U) (hN.inter (hU.preimage (hc i))) ⟨hzN, hzU⟩
    let g : B → U := fun t ↦ ⟨f i t.val, (hBN t.property).2⟩
    have hg : Continuous g := ((hc i).comp continuous_subtypeVal).subtype_mk _
    have hi : Function.Injective g := fun a b he ↦ Subtype.ext
      (hI (hBN a.property).1 (hBN b.property).1 (congrArg Subtype.val he))
    apply Filter.mem_of_superset (hB.mem_nhds hzB)
    intro t ht
    have h : ArcJoined (⟨z, hzB⟩ : B) ⟨t, ht⟩ := hAB.exists_injective_path _ _
    have he : w = g ⟨z, hzB⟩ := Subtype.ext hwz
    exact ⟨g ⟨t, ht⟩, ArcJoined.trans (he ▸ hw) (h.map hg hi), rfl⟩
  exact ⟨V, hV, ⟨c, fun h ↦ (h rfl).elim, rfl⟩, by rintro _ ⟨u, -, rfl⟩; exact u.property,
    injectivelyPathConnectedSpace_image_of_continuousOn continuous_subtypeVal.continuousOn
      Subtype.val_injective.injOn (injectivelyPathConnectedSpace_arcComponent c)⟩

/-- Collapsing a closed discrete subset to a point preserves local arc connectedness if
the resulting quotient is Hausdorff. -/
theorem Collapse.locallyInjectivelyPathConnectedSpace_of_isClosed_isDiscrete {Y : Type*}
    [TopologicalSpace Y] [LocallyInjectivelyPathConnectedSpace Y] {A : Set Y} [T2Space (Collapse A)]
    (hA : IsClosed A) (hd : IsDiscrete A) : LocallyInjectivelyPathConnectedSpace (Collapse A) := by
  apply locallyInjectivelyPathConnectedSpace_of_final (ι := Unit) (Y := fun _ ↦ Y)
    (fun _ ↦ mk A) (fun _ ↦ continuous_mk) (fun _ h ↦ isQuotientMap_mk.isOpen_preimage.mp (h ()))
  intro _ y
  by_cases hy : y ∈ A
  · obtain ⟨U, hU, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
    have hyU : y ∈ U := (show y ∈ U ∩ A by rw [he]; exact mem_singleton _).1
    refine ⟨U, hU, hyU, fun u hu v hv huv ↦ ?_⟩
    rcases mk_eq_mk_iff.mp huv with h | ⟨huA, hvA⟩
    · exact h
    · have hu' : u ∈ U ∩ A := ⟨hu, huA⟩
      have hv' : v ∈ U ∩ A := ⟨hv, hvA⟩
      rw [he] at hu' hv'
      exact hu'.trans hv'.symm
  · exact ⟨Aᶜ, hA.isOpen_compl, hy, fun _ hu _ _ e ↦
      (mk_eq_mk_iff.mp e).resolve_right (fun h ↦ hu h.1)⟩

/-- The countable bouquet of circles is locally arc connected. -/
theorem CountableBouquet.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    CountableBouquet := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  exact Collapse.locallyInjectivelyPathConnectedSpace_of_isClosed_isDiscrete isClosed_integerPoints
    isDiscrete_integerPoints

/-- Testing openness on the lines through the origin gives a locally arc-connected topology. -/
theorem RadialInterval.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RadialInterval := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  apply locallyInjectivelyPathConnectedSpace_of_final (ι := {u : ℂ // u ≠ 0}) (Y := fun _ ↦ ℝ)
    (fun u ↦ lineMap u.val) (fun u ↦ continuous_lineMap u.property)
    (fun _ h ↦ isOpen_iff.mpr (fun u hu ↦ h ⟨u, hu⟩))
  intro u x
  exact ⟨univ, isOpen_univ, trivial, fun a _ b _ he ↦
    Complex.ofReal_injective (mul_right_cancel₀ u.property (toRI.injective he))⟩

/-- Testing openness on all affine lines gives a locally arc-connected topology. -/
theorem RadialPlane.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RadialPlane := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  apply locallyInjectivelyPathConnectedSpace_of_final (ι := (ℝ × ℝ) × {v : ℝ × ℝ // v ≠ 0})
    (Y := fun _ ↦ ℝ) (fun i ↦ line i.1 i.2.val) (fun i ↦ continuous_line _ _)
  · intro s h
    apply isOpen_iff.mpr
    intro p v
    by_cases hv : v = 0
    · subst v
      by_cases hp : ofPlane p ∈ s <;> simp [line, preimage, hp]
    · exact h (p, ⟨v, hv⟩)
  · intro i t
    refine ⟨univ, isOpen_univ, trivial, fun a _ b _ he ↦ ?_⟩
    have hsm : a • i.2.val = b • i.2.val := add_left_cancel (ofPlane_injective he)
    exact (smul_left_injective ℝ i.2.property) hsm

end TopologyByExample
end

end _Consolidated_004
