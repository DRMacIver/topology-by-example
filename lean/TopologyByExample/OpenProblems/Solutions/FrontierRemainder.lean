/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import TopologyByExample.Spaces.DoubleArrow
import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Theorems.CompleteArcSpace
import TopologyByExample.Theorems.Katetov

/-!
# Products of the double arrow and subspaces of complete arc spaces

The square of the double arrow cannot be perfectly normal, since a compact Hausdorff space
with a countable intersection of open sets as its diagonal is metrizable. Multiplication by
Cantor space then rules out complete normality by Katětov's theorem. Both operations preserve
first countability, separability and zero-dimensionality.

In the complete arc space over a separable vertex space, retain all vertices and only the edges
between points of a countable dense set. The resulting closed subspace is separable and locally
connected. Applied to the Franklin–Rajagopalan space, it retains a closed non-Lindelöf subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.FrontierRemainder

open TopologicalSpace FrontierMined

private theorem square_not_perfect : ¬ PerfectlyNormalSpace (DoubleArrow × DoubleArrow) :=
  CompactHausdorff.compact_t2_not_metrizable_prod_not_perfectlyNormal
    DoubleArrow.not_metrizableSpace

/-- TBE-OP-5008. The double arrow square is compact, separable, first countable and
zero-dimensional, but fails perfect normality. -/
theorem op5008 :
    CompactHausdorffRowMUA4x013SeparableAndFirstCountableAndNotPerfectlyNormaHE3E3D4 :=
  ⟨DoubleArrow × DoubleArrow, inferInstance, inferInstance, inferInstance, square_not_perfect,
    inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-5009. Multiplying the square by Cantor space obstructs hereditary paracompactness. -/
theorem op5009 :
    CompactHausdorffRowMUA4x014CountableChainConditionAndFirstCountableAndNotH8570DF := by
  refine ⟨(DoubleArrow × DoubleArrow) × (ℕ → Bool), inferInstance, inferInstance,
    countableChainCondition_of_separableSpace, inferInstance, fun _ ↦ ?_,
    inferInstance, inferInstance⟩
  exact not_completelyNormalSpace_prod square_not_perfect Sweep29E1.tendsto_indicator_singleton
    Sweep29E1.indicator_singleton_ne CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

section SparseGraph

open Set Topology CompleteArcSpace

variable {X : Type*} [TopologicalSpace X]

/-- The closed subspace of the complete arc space retaining all vertices and only those edges
whose two endpoints belong to the prescribed set. -/
def graph (D : Set X) : Set (CompleteArcSpace X) := { z |
  match z with
  | Sum.inl _ => True
  | Sum.inr (e, _) => e.val.1 ∈ D ∧ e.val.2 ∈ D }

/-- The selected vertices and edges form a closed subspace. -/
theorem closed_graph (D : Set X) : IsClosed (graph D) := by
  rw [← isOpen_compl_iff]
  apply isOpen_of_disjoint_range_vertex (W := (graph D)ᶜ) (fun _ h ↦ h trivial)
  intro e
  exact isOpen_const (p := ¬ (e.val.1 ∈ D ∧ e.val.2 ∈ D))

private def vert (D : Set X) (x : X) : graph D := ⟨vertex x, trivial⟩

private theorem vertex_closed (D : Set X) : IsClosedEmbedding (vert D) :=
  (closed_graph D).isClosedEmbedding_subtypeVal.of_comp_iff.mp isClosedEmbedding_vertex

private def incEdge {D : Set X} (e : Edge D) := (⟨(e.val.1.val, e.val.2.val),
  fun h ↦ e.property (Subtype.ext h)⟩ : Edge X)

/-- Countably many edges over a separable vertex set give a separable graph. -/
theorem graph_separable {D : Set X} [Countable D] [SeparableSpace X] :
    SeparableSpace (graph D) := by
  let edge (e : Edge D) (t : OpenI) : graph D :=
    ⟨edgePt (incEdge e) t, e.val.1.property, e.val.2.property⟩
  have hcov : range (vert D) ∪ (⋃ e, range (edge e)) = univ := by
    apply eq_univ_of_forall
    rintro ⟨x | ⟨e, t⟩, hx⟩
    · exact Or.inl (mem_range_self x)
    · let f : Edge D := ⟨(⟨_, hx.1⟩, ⟨_, hx.2⟩), fun h ↦ e.property (congrArg Subtype.val h)⟩
      exact Or.inr (mem_iUnion.2 ⟨f, t, rfl⟩)
  apply isSeparable_univ_iff.1
  rw [← hcov]
  exact (isSeparable_range (vertex_closed D).continuous).union (IsSeparable.iUnion fun e ↦
    isSeparable_range ((continuous_edgePt (incEdge e)).subtype_mk _))

omit [TopologicalSpace X] in
/-- An edge interval lies in a set as soon as its endpoints and interior parameter values do. -/
private theorem arc_maps {e : Edge X} {B : Set unitInterval} {V : Set (CompleteArcSpace X)}
    (h₀ : 0 ∈ B → vertex e.val.1 ∈ V) (h₁ : 1 ∈ B → vertex e.val.2 ∈ V)
    (ht : ∀ s : OpenI, (⟨s.val, s.property.1.le, s.property.2.le⟩ : unitInterval) ∈ B →
      edgePt e s ∈ V) : MapsTo (edgeArcFun e) B V := by
  intro r hr
  by_cases h : r = 0
  · subst r; simpa only [edgeArcFun_zero] using h₀ hr
  by_cases h' : r = 1
  · subst r; simpa only [edgeArcFun_one] using h₁ hr
  let s : OpenI := ⟨r.val, lt_of_le_of_ne r.property.1 (fun he ↦ h (Subtype.ext he.symm)),
    lt_of_le_of_ne r.property.2 (fun he ↦ h' (Subtype.ext he))⟩
  rw [show r = ⟨s.val, s.property.1.le, s.property.2.le⟩ from rfl, edgeArcFun_of_mem_Ioo]
  exact ht s hr

private theorem preconnected_half {D U : Set X} (hd : Dense D) (ho : IsOpen U)
    {a : X} (ha : a ∈ U ∩ D) (ε : X → X → ℝ) :
    IsPreconnected (halfEdgeNbhd U (fun _ ↦ U) ε ∩ graph D) := by
  let N := halfEdgeNbhd U (fun _ ↦ U) ε ∩ graph D
  let A := connectedComponentIn N (vertex a)
  have hbase : vertex a ∈ A := mem_connectedComponentIn ⟨ha.1, trivial⟩
  have hpass {B : Set unitInterval} {e : Edge X} (hc : IsPreconnected B)
      (hm : MapsTo (edgeArcFun e) B N) {r : unitInterval} (hr : r ∈ B)
      (hA : edgeArcFun e r ∈ A) :
      ∀ s ∈ B, edgeArcFun e s ∈ A := by
    have he := connectedComponentIn_eq hA
    intro s hs
    change _ ∈ connectedComponentIn N (vertex a)
    rw [he]
    exact (hc.image _ (continuous_edgeArcFun e).continuousOn).subset_connectedComponentIn
      (mem_image_of_mem _ hr) hm.image_subset (mem_image_of_mem _ hs)
  have hv {u : X} (hu : u ∈ U ∩ D) : vertex u ∈ A := by
    by_cases he : a = u
    · exact he ▸ hbase
    let e : Edge X := ⟨(a, u), he⟩
    have hm : MapsTo (edgeArcFun e) univ N := arc_maps
      (fun _ ↦ ⟨ha.1, trivial⟩) (fun _ ↦ ⟨hu.1, trivial⟩)
      (fun _ _ ↦ ⟨Or.inl ⟨a, ha.1, ha.1, hu.1⟩, ha.2, hu.2⟩)
    simpa only [edgeArcFun_one] using hpass isPreconnected_univ hm (mem_univ 0)
      (by simpa only [edgeArcFun_zero] using hbase) 1 (mem_univ _)
  apply isPreconnected_connectedComponentIn.subset_closure
    (connectedComponentIn_subset N (vertex a))
  rintro (u | ⟨e,t⟩) hz
  · exact closure_mono (image_subset_iff.2 fun _ hu ↦ hv hu)
      (mem_closure_image continuous_vertex.continuousAt (ho.inter_closure ⟨hz.1, hd u⟩))
  · obtain ⟨hc, hb, hd'⟩ := hz
    let r : unitInterval := ⟨t.val, t.property.1.le, t.property.2.le⟩
    change edgePt e t ∈ closure A
    apply subset_closure
    rw [← edgeArcFun_of_mem_Ioo e t]
    change edgeArcFun e r ∈ A
    rcases hc with ⟨_, _, hu, hv'⟩ | ⟨hu, ht⟩ | ⟨hv', ht⟩
    · have hm : MapsTo (edgeArcFun e) univ N := arc_maps (fun _ ↦ ⟨hu, trivial⟩)
        (fun _ ↦ ⟨hv', trivial⟩) fun _ _ ↦ ⟨Or.inl ⟨_, hu, hu, hv'⟩, hb, hd'⟩
      exact hpass isPreconnected_univ hm (mem_univ 0)
        (by simpa only [edgeArcFun_zero] using hv ⟨hu, hb⟩) r (mem_univ _)
    · have hm : MapsTo (edgeArcFun e) (Iic r) N := arc_maps (fun _ ↦ ⟨hu, trivial⟩)
        (fun h ↦ (t.property.2.not_ge (show (1 : ℝ) ≤ t.val from h)).elim)
        fun s hs ↦ ⟨Or.inr (Or.inl ⟨hu, lt_of_le_of_lt (show s.val ≤ t.val from hs) ht⟩),
          hb, hd'⟩
      exact hpass isPreconnected_Iic hm (show (0 : unitInterval) ∈ Iic r from r.property.1)
        (by simpa only [edgeArcFun_zero] using hv ⟨hu, hb⟩) r le_rfl
    · have hm : MapsTo (edgeArcFun e) (Ici r) N := arc_maps
        (fun h ↦ (t.property.1.not_ge (show t.val ≤ 0 from h)).elim) (fun _ ↦ ⟨hv', trivial⟩)
        fun s hs ↦ ⟨Or.inr (Or.inr ⟨hv', lt_of_lt_of_le ht (show t.val ≤ s.val from hs)⟩),
          hb, hd'⟩
      exact hpass isPreconnected_Ici hm (show (1 : unitInterval) ∈ Ici r from r.property.2)
        (by simpa only [edgeArcFun_one] using hv ⟨hv', hd'⟩) r le_rfl

/-- Keeping all edges between a dense set of vertices gives a locally connected graph. -/
theorem graph_locallyConnected {D : Set X} (hd : Dense D) :
    LocallyConnectedSpace (graph D) := by
  classical
  rw [locallyConnectedSpace_iff_connected_subsets]
  rintro ⟨z, hzD⟩ S hS
  obtain ⟨V, hVS, hV, hzV⟩ := mem_nhds_iff.1 hS
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
  rcases z with x | ⟨e, t⟩
  · obtain ⟨U, ho, hx, hv, he⟩ := (isOpen_iff.1 hW).2.2.2 x hzV
    obtain ⟨a, haU, haD⟩ := hd.inter_open_nonempty U ho ⟨x, hx⟩
    have hwidth (u v : X) : ∃ r : ℝ, 0 < r ∧
        ∀ hu : u ∈ U, ∀ h : u ≠ v,
          (∀ t : OpenI, t.val < r → edgePt ⟨(u, v), h⟩ t ∈ W) ∧
          (∀ t : OpenI, 1 - r < t.val → edgePt ⟨(v, u), h.symm⟩ t ∈ W) := by
      by_cases h : u ∈ U ∧ u ≠ v
      · obtain ⟨⟨r, hr, hrW⟩, s, hs, hsW⟩ := (isOpen_iff.1 hW).2.2.1 u (hv h.1) v h.2
        exact ⟨min r s, lt_min hr hs, fun _ _ ↦
          ⟨fun t ht ↦ hrW t (ht.trans_le (min_le_left ..)), fun t ht ↦
            hsW t ((sub_le_sub_left (min_le_right ..) _).trans_lt ht)⟩⟩
      · exact ⟨1, one_pos, fun hu huv ↦ (h ⟨hu, huv⟩).elim⟩
    choose ε hε hεW using hwidth
    let C := halfEdgeNbhd U (fun _ ↦ U) ε
    have hC : IsOpen C := isOpen_halfEdgeNbhd ho (fun _ _ ↦ ho) (fun _ hu ↦ hu)
      (fun _ _ ↦ Subset.rfl) (fun u _ v _ ↦ hε u v)
    have hCW : C ⊆ W := by
      rintro (u | ⟨e, s⟩) hu
      · exact hv hu
      · rcases hu with ⟨_, _, h₁, h₂⟩ | ⟨h₁, ht⟩ | ⟨h₂, ht⟩
        · exact he _ h₁ _ h₂ _ s
        · exact (hεW _ _ h₁ e.property).1 s ht
        · exact (hεW _ _ h₂ e.property.symm).2 s ht
    refine ⟨Subtype.val ⁻¹' C, (hC.preimage continuous_subtypeVal).mem_nhds hx, ?_,
      (preimage_mono hCW).trans hVS⟩
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_inter_range, Subtype.range_coe]
    exact preconnected_half hd ho ⟨haU, haD⟩ ε
  · have hWt : edgePt e ⁻¹' W ∈ 𝓝 t :=
      ((isOpen_iff.1 hW).2.1 e).mem_nhds hzV
    obtain ⟨P, hP, hPc, hPW⟩ := locallyConnectedSpace_iff_connected_subsets.1
      (isOpen_Ioo.isOpenEmbedding_subtypeVal.locallyConnectedSpace : LocallyConnectedSpace OpenI)
      t _ hWt
    let emb (s : OpenI) : graph D := ⟨edgePt e s, hzD⟩
    have hEmb : IsOpenEmbedding emb := by
      apply IsOpenEmbedding.of_continuous_injective_isOpenMap
        ((continuous_edgePt e).subtype_mk _)
        (fun _ _ h ↦ edgePt_injective e (congrArg Subtype.val h))
      intro Q hQ
      have hEq : emb '' Q = Subtype.val ⁻¹' (edgePt e '' Q) := by
        ext z
        exact ⟨fun ⟨u, hu, h⟩ ↦ ⟨u, hu, congrArg Subtype.val h⟩,
          fun ⟨u, hu, h⟩ ↦ ⟨u, hu, Subtype.ext h⟩⟩
      rw [hEq]
      exact ((isOpenEmbedding_edgePt e).isOpenMap _ hQ).preimage continuous_subtypeVal
    obtain ⟨O, hOP, hO, htO⟩ := mem_nhds_iff.1 hP
    exact ⟨emb '' P, Filter.mem_of_superset ((hEmb.isOpenMap O hO).mem_nhds
      (mem_image_of_mem emb htO)) (image_mono hOP), hPc.image _ hEmb.continuous.continuousOn,
      fun _ ⟨s, hs, h⟩ ↦ h ▸ hVS (hPW hs)⟩

end SparseGraph

/-- TBE-OP-5157. The sparse graph over the Franklin–Rajagopalan space retains a closed
non-Lindelöf copy of its vertex space while gaining local connectedness. -/
theorem op5157 :
    OtherPropertiesRowMUA5x009RegularAndNormalAndLocallyConnectedAndSeparableH99CCED := by
  let D := Set.range FranklinRajagopalan.nat
  have hD : Countable D := (Set.countable_range _).to_subtype
  have : NormalSpace (graph D) := (closed_graph D).isClosedEmbedding_subtypeVal.normalSpace
  refine ⟨graph D, inferInstance, fun _ ↦ ?_, graph_locallyConnected
    FranklinRajagopalan.dense_range_nat, inferInstance, inferInstance, graph_separable⟩
  have : LindelofSpace FranklinRajagopalan := (vertex_closed D).LindelofSpace
  exact FranklinRajagopalan.not_compactSpace LindelofSpace.compactSpace

end TopologyByExample.OpenProblems.Solutions.FrontierRemainder
