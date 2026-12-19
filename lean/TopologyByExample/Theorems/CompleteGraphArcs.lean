/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompleteArcSpace
import all TopologyByExample.Theorems.CountableArcSeparation

/-!
# Complete arc spaces on T₁ vertex sets

First give the vertices the discrete topology. Compact subsets of this finer
graph meet only finitely many nearest-vertex classes. In the original graph
those subsets are Hausdorff as soon as the vertex space is T₁. Thus the arcs
of the finer graph stay embedded. The path components of an original open
set computed in the finer graph are still open in the original graph.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompleteArcSpace

open CountableArcSeparation

variable {X : Type} [t : TopologicalSpace X]

private theorem finite_near [DiscreteTopology X] {K : Set (CompleteArcSpace X)}
    (hk : IsCompact K) : (near '' K).Finite := by
  refine hk.induction_on (p := fun A => (near '' A).Finite) (by simp)
    (fun _ _ h h' => h'.subset (image_mono h)) (fun _ _ h h' => ?_) ?_
  · rw [image_union]
    exact h.union h'
  rintro (x | ⟨e, s⟩) _
  · refine ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpen_openLiftWith
      (isOpen_discrete ({x} : Set X)) (show (0 : ℝ) < 1 / 2 by norm_num)).mem_nhds
      (show vertex x ∈ _ from rfl)), (finite_singleton x).subset ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact near_mem hy
  · refine ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpenEmbedding_edgePt e).isOpen_range.mem_nhds
      (mem_range_self s)), (finite_singleton e.val.2 |>.insert e.val.1).subset ?_⟩
    rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
    change (if r.val < 1 / 2 then e.val.1 else e.val.2) ∈ _
    split <;> simp

private theorem hausdorff_trace [T1Space X] {K : Set (CompleteArcSpace X)}
    (hk : (near '' K).Finite) : T2Space K := by
  refine ⟨fun a b hn => ?_⟩
  have aux : ∀ x y : CompleteArcSpace X, x ≠ y →
      ∃ U V : Set (CompleteArcSpace X), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
        ∀ z ∈ K, z ∈ U → z ∉ V := by
    intro a b hn
    rcases a with x | ⟨e, r⟩ <;> rcases b with y | ⟨f, s⟩
    · have h : x ≠ y := fun he => hn (congrArg vertex he)
      have hu := (hk.sdiff (t := {x})).isClosed.isOpen_compl
      refine ⟨_, _, isOpen_openLiftWith hu (show (0 : ℝ) < 1 / 2 by norm_num),
        isOpen_openLiftWith (isOpen_compl_singleton (x := x))
          (show (0 : ℝ) < 1 / 2 by norm_num), fun hx => hx.2 rfl, h.symm, ?_⟩
      exact fun z hz hzu hzv => near_mem hzu ⟨mem_image_of_mem near hz, near_mem hzv⟩
    · obtain ⟨_, _, hu, hv, hx, hy, h⟩ := vertex_edge x f s
      exact ⟨_, _, hu, hv, hx, hy, fun _ _ hw => disjoint_left.mp h hw⟩
    · obtain ⟨_, _, hu, hv, hy, hx, h⟩ := vertex_edge y e r
      exact ⟨_, _, hv, hu, hx, hy, fun _ _ hw => disjoint_left.mp h.symm hw⟩
    · by_cases he : e = f
      · subst f
        obtain ⟨U, V, hu, hv, hx, hy, h⟩ :=
          t2_separation (show r ≠ s from fun h => hn (congrArg (edgePt e) h))
        exact ⟨_, _, (isOpenEmbedding_edgePt e).isOpenMap U hu,
          (isOpenEmbedding_edgePt e).isOpenMap V hv, mem_image_of_mem _ hx, mem_image_of_mem _ hy,
          fun _ _ hw => disjoint_left.mp (disjoint_image_of_injective (edgePt_injective e) h) hw⟩
      · refine ⟨_, _, (isOpenEmbedding_edgePt e).isOpen_range,
          (isOpenEmbedding_edgePt f).isOpen_range, mem_range_self r, mem_range_self s, ?_⟩
        rintro _ _ ⟨_, rfl⟩ ⟨_, h⟩
        exact he (edgePt_eq_iff.mp h).1.symm
  obtain ⟨U, V, hu, hv, hx, hy, h⟩ := aux a b (Subtype.val_injective.ne hn)
  exact ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal, hx, hy,
    disjoint_left.mpr fun z hz => h z z.property hz⟩

open scoped unitInterval

private def routes (U : Set (CompleteArcSpace X)) : Prop :=
  ∀ x ∈ U, ∀ y ∈ U, x ≠ y → ∃ f : I → CompleteArcSpace X, Continuous f ∧
    f 0 = x ∧ f 1 = y ∧ Function.Injective f ∧ range f ⊆ U ∧ (near '' range f).Finite

private theorem fine_routes [DiscreteTopology X] {U : Set (CompleteArcSpace X)}
    (hc : IsPathConnected U) : routes U := by
  have : PathConnectedSpace U := isPathConnected_iff_pathConnectedSpace.mp hc
  have : InjectivelyPathConnectedSpace U :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  intro x hx y hy h
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc (⟨x, hx⟩ : U) ⟨y, hy⟩
    (fun he => h (congrArg Subtype.val he))
  have hf := continuous_subtypeVal.comp p.continuous
  exact ⟨_, hf, congrArg Subtype.val p.source, congrArg Subtype.val p.target,
    Subtype.val_injective.comp hp.injective, range_subset_iff.mpr fun i => (p i).property,
    finite_near (isCompact_range hf)⟩

private theorem fine_open {U : Set (CompleteArcSpace X)} (ho : IsOpen U) :
    @IsOpen _ (@instTopologicalSpace X ⊥) U := by
  let _ : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  refine ⟨isOpen_discrete _, ho.2.1, ho.2.2.1, ?_⟩
  intro x hx
  refine ⟨{x}, isOpen_discrete _, rfl, singleton_subset_iff.mpr hx, ?_⟩
  rintro u (rfl : u = x) v (rfl : v = u) h
  exact (h rfl).elim

private theorem arcs_of_fine [T1Space X] {U : Set (CompleteArcSpace X)}
    (hr : @routes X ⊥ U) : ArcConnectedSpace U := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨f, hc, h0, h1, hi, hu, hk⟩ := hr x x.property y y.property
    (Subtype.val_injective.ne hxy)
  have hfc : Continuous f :=
    continuous_def.mpr fun _ ho => (@continuous_def _ _ _ (@instTopologicalSpace X ⊥) f).mp
      hc _ (fine_open ho)
  have : T2Space (range f) := hausdorff_trace hk
  have he : IsEmbedding f := by
    have hci := hfc.subtype_mk fun i => mem_range_self i
    have hinj : Function.Injective (rangeFactorization f) :=
      fun _ _ e => hi (congrArg Subtype.val e)
    exact IsEmbedding.subtypeVal.comp (hci.isClosedEmbedding hinj).isEmbedding
  let p : Path x y :=
    { toFun i := ⟨f i, hu (mem_range_self i)⟩
      continuous_toFun := hfc.subtype_mk _
      source' := Subtype.ext h0
      target' := Subtype.ext h1 }
  exact ⟨p, IsEmbedding.of_comp p.continuous continuous_subtypeVal he⟩

omit t in
private theorem full_edges {U : Set (CompleteArcSpace X)} {B : Set X}
    (hv : B ⊆ vertex ⁻¹' U)
    (he : ∀ u ∈ B, ∀ v ∈ B, ∀ h : u ≠ v, ∀ r, edgePt ⟨(u, v), h⟩ r ∈ U)
    (x : X) (hx : x ∈ B) (y : X) (hy : y ∈ B) (h : x ≠ y) :
    range (edgeArcFun ⟨(x, y), h⟩) ⊆ U := by
  rintro _ ⟨r, rfl⟩
  by_cases h0 : r.val = 0
  · rw [show r = 0 from Subtype.ext h0, edgeArcFun_zero]
    exact hv hx
  by_cases h1 : r.val = 1
  · rw [show r = 1 from Subtype.ext h1, edgeArcFun_one]
    exact hv hy
  let s : OpenI := ⟨r.val, lt_of_le_of_ne r.property.1 (Ne.symm h0),
    lt_of_le_of_ne r.property.2 h1⟩
  exact (edgeArcFun_of_mem_Ioo ⟨(x, y), h⟩ s).symm ▸ he x hx y hy h s

private theorem vertex_component {U : Set (CompleteArcSpace X)} {B : Set X}
    (hv : B ⊆ vertex ⁻¹' U)
    (he : ∀ u ∈ B, ∀ v ∈ B, ∀ h : u ≠ v, ∀ r, edgePt ⟨(u, v), h⟩ r ∈ U)
    {z : CompleteArcSpace X} {x : X} (hx : x ∈ B)
    (hz : vertex x ∈ pathComponentIn U z) :
    B ⊆ vertex ⁻¹' pathComponentIn U z ∧
    ∀ u ∈ B, ∀ v ∈ B, ∀ h : u ≠ v, ∀ r, edgePt ⟨(u, v), h⟩ r ∈ pathComponentIn U z := by
  have hv' : B ⊆ vertex ⁻¹' pathComponentIn U z := by
    intro y hy
    by_cases h : x = y
    · exact h ▸ hz
    exact JoinedIn.trans hz ⟨edgeArc ⟨(x, y), h⟩, fun r =>
      full_edges hv he x hx y hy h (mem_range_self r)⟩
  refine ⟨hv', fun u hu v hv'v h r => ?_⟩
  let : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
  have hj := isPathConnected_range (continuous_edgeArcFun (X := X) ⟨(u, v), h⟩)
  exact JoinedIn.trans (hv' hu) ((hj.joinedIn _ ⟨0, edgeArcFun_zero _⟩ _
    ⟨_, edgeArcFun_of_mem_Ioo _ r⟩).mono (full_edges hv he u hu v hv'v h))

/-- A complete arc space on any T₁ vertex space is arc connected. -/
public theorem arcs_of_t1 [T1Space X] : ArcConnectedSpace (CompleteArcSpace X) := by
  refine ⟨fun x y h => ?_⟩
  have hr : @routes X ⊥ univ := by
    let _ : TopologicalSpace X := ⊥
    have : DiscreteTopology X := ⟨rfl⟩
    have : Nonempty (CompleteArcSpace X) := ⟨x⟩
    have : PathConnectedSpace (CompleteArcSpace X) := PathPreconnectedSpace.pathConnectedSpace
    exact fine_routes isPathConnected_univ
  have := arcs_of_fine hr
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc (⟨x, trivial⟩ : (univ : Set (CompleteArcSpace X)))
    ⟨y, trivial⟩ (fun e => h (congrArg Subtype.val e))
  exact ⟨p.map continuous_subtypeVal, IsEmbedding.subtypeVal.comp hp⟩

/-- The local version also needs only T₁. -/
public theorem local_arcs_of_t1 [T1Space X] : LocallyArcConnectedSpace (CompleteArcSpace X) := by
  refine ⟨fun x U ho hx => ?_⟩
  let V := @pathComponentIn _ (@instTopologicalSpace X ⊥) U x
  have aux : @IsOpen _ (@instTopologicalSpace X ⊥) V ∧ x ∈ V ∧ V ⊆ U ∧ @routes X ⊥ V := by
    have hu := fine_open ho
    let _ : TopologicalSpace X := ⊥
    have : DiscreteTopology X := ⟨rfl⟩
    exact ⟨IsOpen.pathComponentIn hu x, mem_pathComponentIn_self hx, pathComponentIn_subset,
      fine_routes (isPathConnected_pathComponentIn hx)⟩
  obtain ⟨hV, hxV, hs, hr⟩ := aux
  refine ⟨V, ?_, hxV, hs, arcs_of_fine hr⟩
  have hv : ∀ y, vertex y ∈ V → ∃ B : Set X, IsOpen B ∧ y ∈ B ∧ B ⊆ vertex ⁻¹' V ∧
      ∀ a ∈ B, ∀ b ∈ B, ∀ h : a ≠ b, ∀ r, edgePt ⟨(a, b), h⟩ r ∈ V := by
    intro y hy
    obtain ⟨B, hB, hby, hbu, he⟩ := ho.2.2.2 y (hs hy)
    exact ⟨B, hB, hby, @vertex_component X ⊥ U B hbu he x y hby hy⟩
  refine ⟨isOpen_iff_forall_mem_open.mpr ?_, hV.2.1, hV.2.2.1, hv⟩
  intro y hy
  obtain ⟨B, hB, hby, hbv, _⟩ := hv y hy
  exact ⟨B, hbv, hB, hby⟩

/-- The complete arc construction preserves the T₁ axiom. -/
public theorem t1_of_t1 [T1Space X] : T1Space (CompleteArcSpace X) := by
  refine t1Space_iff_specializes_imp_eq.mpr fun x y h => ?_
  let K : Set (CompleteArcSpace X) := {x, y}
  have : T2Space K := hausdorff_trace (((finite_singleton y).insert x).image near)
  let a : K := ⟨x, mem_insert x _⟩
  let b : K := ⟨y, mem_insert_of_mem x (mem_singleton y)⟩
  have hab : a ⤳ b := IsInducing.subtypeVal.specializes_iff.mp h
  exact congrArg Subtype.val (t1Space_iff_specializes_imp_eq.mp inferInstance hab)

end TopologyByExample.CompleteArcSpace
