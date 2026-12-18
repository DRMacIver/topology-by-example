/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseGraph
public import TopologyByExample.Theorems.DendriteArcAttachments
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.TinyBundle066
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.LeafBundle015
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatCantorIndiscrete
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PositiveDispersionCantor
public import TopologyByExample.Theorems.MediumCluster10MainClosures

/-!
# A graph with Bernstein edges over a dense set

Use Bernstein's connected set for each edge in the dense graph. Neighbourhoods
at vertices are pulled back along the first coordinate projection to the
real-edge graph. The two horizontal tails are connected, so the usual connected
tubes still work. A path meeting any edge must be constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
namespace TopologyByExample

universe u
variable {X : Type u}
local notation "B" => BernsteinPlane.carrier

/-- A vertex for each point, with Bernstein edges between selected pairs. -/
inductive DenseBernsteinGraph (S : Set X)
  /-- An original vertex. -/
  | v (x : X)
  /-- A point on a copy of the Bernstein set. -/
  | edge (i : DenseGraphEdge S) (t : B)

namespace DenseBernsteinGraph

variable {S : Set X}

/-- Horizontal coordinate on an edge. -/
def height (t : B) : ℝ := t.val.1

private theorem cont_height : Continuous height := continuous_subtypeVal.fst

/-- Collapse each vertical section to a point of the real-edge graph. -/
def project : DenseBernsteinGraph S → DenseGraph S
  | v x => DenseGraph.v x
  | edge i t => DenseGraph.edge i (height t)

private def tube (S : Set X) (U : Set X) (r : ℝ) : Set (DenseBernsteinGraph S) :=
  project ⁻¹' DenseGraph.tube S U r

variable [TopologicalSpace X]

instance : TopologicalSpace (DenseBernsteinGraph S) where
  IsOpen W := (∀ i, IsOpen (edge i ⁻¹' W)) ∧ ∀ x, v x ∈ W →
    ∃ U ∈ 𝓝 (DenseGraph.v (S := S) x), project ⁻¹' U ⊆ W
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨univ, univ_mem, subset_univ _⟩⟩
  isOpen_inter W Z hW hZ := by
    refine ⟨fun i ↦ (hW.1 i).inter (hZ.1 i), fun x hx ↦ ?_⟩
    obtain ⟨U,hU,hu⟩ := hW.2 x hx.1
    obtain ⟨V,hV,hv⟩ := hZ.2 x hx.2
    exact ⟨U ∩ V,inter_mem hU hV,inter_subset_inter hu hv⟩
  isOpen_sUnion C h := by
    refine ⟨fun i ↦ ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (h W hW).1 i
    obtain ⟨W,hW,hxW⟩ := hx
    obtain ⟨U,hU,k⟩ := (h W hW).2 x hxW
    exact ⟨U,hU,k.trans (subset_sUnion_of_mem hW)⟩

private theorem cont_project : Continuous (project (S := S)) := by
  refine continuous_def.mpr fun W hW ↦ ⟨fun i ↦ ?_,fun x hx ↦ ⟨W,hW.mem_nhds hx,Subset.rfl⟩⟩
  exact (hW.preimage (DenseGraph.continuous_edge i)).preimage cont_height

private theorem vertex_nhds {x : X} {W : Set (DenseBernsteinGraph S)} (h : W ∈ 𝓝 (v x)) :
    ∃ U ∈ 𝓝 (DenseGraph.v (S := S) x), project ⁻¹' U ⊆ W := by
  obtain ⟨V,hV,hVo,hx⟩ := mem_nhds_iff.mp h
  obtain ⟨U,hU,hUV⟩ := hVo.2 x hx
  exact ⟨U,hU,hUV.trans hV⟩

private theorem isOpen_tube {U : Set X} (h : IsOpen U) {r : ℝ} (hr : 0 < r) :
    IsOpen (tube S U r) := (DenseGraph.isOpen_tube h hr).preimage cont_project

private theorem tube_basis {x : X} {W : Set (DenseBernsteinGraph S)} (h : W ∈ 𝓝 (v x)) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ r : ℝ, 0 < r ∧ tube S U r ⊆ W := by
  obtain ⟨V,hV,hVW⟩ := vertex_nhds h
  obtain ⟨U,hU,hx,r,hr,k⟩ := DenseGraph.tube_basis hV
  exact ⟨U,hU,hx,r,hr,(preimage_mono k).trans hVW⟩

private theorem continuous_v : Continuous (v (S := S)) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U,hU,hxU,r,hr,k⟩ := tube_basis (hW.mem_nhds (show v x ∈ W from hx))
  exact mem_of_superset (hU.mem_nhds hxU) fun _ hy ↦ k (show v _ ∈ tube S U r from hy)

private theorem continuous_edge (i : DenseGraphEdge S) : Continuous (edge i) :=
  continuous_def.mpr fun _ h ↦ h.1 i

/-- Each open subset of an edge is open in the graph. -/
theorem isOpenMap_edge (i : DenseGraphEdge S) : IsOpenMap (edge i) := by
  intro U hU
  refine ⟨fun j ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases h : i = j
    · subst j
      rw [preimage_image_eq _ (show Function.Injective (edge i) from
        fun _ _ h ↦ (edge.inj h).2)]
      exact hU
    · have : edge j ⁻¹' (edge i '' U) = ∅ := by
        ext t
        simp [h]
      rw [this]
      exact isOpen_empty
  · simp at hx

/-- The vertices form a closed copy of the original space. -/
theorem isClosedEmbedding_v : IsClosedEmbedding (v (S := S)) := by
  have hi : IsEmbedding (v (S := S)) := by
    refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
      ((continuous_v.tendsto x).le_comap) ?_, fun x y h ↦ v.inj h⟩
    intro W hW
    obtain ⟨U,hU,hUo,hx⟩ := mem_nhds_iff.mp hW
    exact mem_comap.mpr ⟨tube S U 1,(isOpen_tube hUo one_pos).mem_nhds hx,hU⟩
  refine ⟨hi, isOpen_compl_iff.mp ?_⟩
  refine ⟨fun i ↦ ?_, fun x hx ↦ (hx (mem_range_self x)).elim⟩
  have : edge i ⁻¹' (range v)ᶜ = univ := by ext; simp
  rw [this]
  exact isOpen_univ

/-- Each edge is an open copy of the Bernstein set. -/
theorem isOpenEmbedding_edge (i : DenseGraphEdge S) : IsOpenEmbedding (edge i) :=
  .of_continuous_injective_isOpenMap (continuous_edge i) (fun _ _ h ↦ (edge.inj h).2)
    (isOpenMap_edge i)


private theorem edge_closed [T1Space X] (i : DenseGraphEdge S) {K : Set B} (hK : IsClosed K)
    {a b : ℝ} (hb : K ⊆ height ⁻¹' Icc a b) : IsClosed (edge i '' K) := by
  refine isOpen_compl_iff.mp ⟨fun j ↦ ?_,fun x _ ↦ ?_⟩
  · rw [preimage_compl]
    by_cases hij : i = j
    · subst j
      rw [preimage_image_eq _ (isOpenEmbedding_edge i).injective]
      exact hK.isOpen_compl
    · have : edge j ⁻¹' (edge i '' K) = ∅ := by ext; simp [hij]
      rw [this]
      exact isClosed_empty.isOpen_compl
  refine ⟨_,
    (DenseGraph.isClosed_edge_image i (isCompact_Icc (a := a) (b := b))).isOpen_compl.mem_nhds
    (by simp), fun z hz h ↦ ?_⟩
  obtain ⟨t,ht,rfl⟩ := h
  exact hz (mem_image_of_mem _ (hb ht))

instance [T1Space X] : T1Space (DenseBernsteinGraph S) where
  t1 z := by
    cases z with
    | v x => simpa using isClosedEmbedding_v.isClosedMap {x} isClosed_singleton
    | edge i t =>
      simpa using edge_closed i (isClosed_singleton (x := t))
        (show {t} ⊆ height ⁻¹' Icc (height t) (height t) by simp)

instance [T3Space X] : RegularSpace (DenseBernsteinGraph S) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z W hW
  cases z with
  | v x =>
    obtain ⟨U,hU,hu⟩ := vertex_nhds hW
    obtain ⟨V,hV,hc,hv⟩ := exists_mem_nhds_isClosed_subset hU
    exact ⟨project ⁻¹' V,(cont_project.tendsto (v x)) hV,
      hc.preimage cont_project,(preimage_mono hv).trans hu⟩
  | edge i t =>
    have hm := (continuous_edge i).continuousAt.preimage_mem_nhds hW
    have he := cont_height.continuousAt.preimage_mem_nhds
      (Icc_mem_nhds (show height t - 1 < height t by linarith)
        (show height t < height t + 1 by linarith))
    obtain ⟨V,hV,hc,hv⟩ := exists_mem_nhds_isClosed_subset (inter_mem hm he)
    exact ⟨_, (isOpenMap_edge i).image_mem_nhds hV, edge_closed i hc (hv.trans inter_subset_right),
      image_subset_iff.mpr (hv.trans inter_subset_left)⟩

private theorem pre_left (r : ℝ) : IsPreconnected (height ⁻¹' Iio r) := by
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' (height ⁻¹' Iio r) = B ∩ (Prod.fst ⁻¹' Iio r) := by
    ext p
    exact ⟨by rintro ⟨b,hb,rfl⟩; exact ⟨b.property,hb⟩,fun h ↦ ⟨⟨p,h.1⟩,h.2,rfl⟩⟩
  rw [he]
  exact BernsteinPlane.isPreconnected_inter_open_convex (isOpen_Iio.preimage continuous_fst)
    ((convex_Iio r).linear_preimage (LinearMap.fst ℝ ℝ ℝ))

private theorem pre_right (r : ℝ) : IsPreconnected (height ⁻¹' Ioi r) := by
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' (height ⁻¹' Ioi r) = B ∩ (Prod.fst ⁻¹' Ioi r) := by
    ext p
    exact ⟨by rintro ⟨b,hb,rfl⟩; exact ⟨b.property,hb⟩,fun h ↦ ⟨⟨p,h.1⟩,h.2,rfl⟩⟩
  rw [he]
  exact BernsteinPlane.isPreconnected_inter_open_convex (isOpen_Ioi.preimage continuous_fst)
    ((convex_Ioi r).linear_preimage (LinearMap.fst ℝ ℝ ℝ))

private theorem height_surjective : Function.Surjective height := by
  intro r
  obtain ⟨p,hp,hb⟩ := BernsteinPlane.meets (BernsteinPlane.vertical r)
  exact ⟨⟨p,hb⟩,hp⟩

/-- The source lies in the closure of every left tail. -/
theorem source_closure (i : DenseGraphEdge S) (r : ℝ) :
    v i.a.val ∈ closure (edge i '' (height ⁻¹' Iio r)) := by
  apply mem_closure_iff.mpr
  intro W hW hx
  obtain ⟨U,_,ha,s,_,k⟩ := tube_basis (hW.mem_nhds hx)
  obtain ⟨t,ht⟩ := exists_lt (min r (-s))
  obtain ⟨u,rfl⟩ := height_surjective t
  exact ⟨edge i u,k (Or.inr (Or.inl ⟨ha,ht.trans_le (min_le_right _ _)⟩)),
    mem_image_of_mem _ (show u ∈ height ⁻¹' Iio r from ht.trans_le (min_le_left _ _))⟩

/-- The target lies in the closure of every right tail. -/
theorem target_closure (i : DenseGraphEdge S) (r : ℝ) :
    v i.b.val ∈ closure (edge i '' (height ⁻¹' Ioi r)) := by
  apply mem_closure_iff.mpr
  intro W hW hx
  obtain ⟨U,_,hb,s,_,k⟩ := tube_basis (hW.mem_nhds hx)
  obtain ⟨t,ht⟩ := exists_gt (max r s)
  obtain ⟨u,rfl⟩ := height_surjective t
  exact ⟨edge i u,k (Or.inr (Or.inr ⟨hb,(le_max_right _ _).trans_lt ht⟩)),
    mem_image_of_mem _ (show u ∈ height ⁻¹' Ioi r from (le_max_left _ _).trans_lt ht)⟩

private theorem extend_component {A T : Set (DenseBernsteinGraph S)} {x y z : DenseBernsteinGraph S}
    (hy : y ∈ connectedComponentIn T x) (h : IsPreconnected A) (k : A ⊆ T)
    (hyA : y ∈ closure A) (hz : z ∈ T) (hzA : z ∈ closure A) :
    z ∈ connectedComponentIn T x := by
  rw [connectedComponentIn_eq hy]
  have hp : IsPreconnected (T ∩ closure A) :=
    h.subset_closure (subset_inter k subset_closure) inter_subset_right
  exact hp.subset_connectedComponentIn ⟨connectedComponentIn_subset _ _ hy,hyA⟩
    inter_subset_left ⟨hz,hzA⟩

private theorem isPreconnected_tube (hd : Dense S) {U : Set X} (hU : IsOpen U) (hne : U.Nonempty)
    (r : ℝ) : IsPreconnected (tube S U r) := by
  obtain ⟨a,ha,haS⟩ := hd.inter_open_nonempty U hU hne
  let T := tube S U r
  let C := connectedComponentIn T (v a)
  have h₀ : v a ∈ C := mem_connectedComponentIn ha
  have hv (b : S) (hb : b.val ∈ U) : v b.val ∈ C := by
    by_cases he : (⟨a,haS⟩ : S) = b
    · subst b; exact h₀
    let i : DenseGraphEdge S := ⟨⟨a,haS⟩,b,he,0⟩
    have hs : range (edge i) ⊆ T := by
      rintro _ ⟨t,rfl⟩
      exact Or.inl ⟨ha,hb⟩
    exact extend_component h₀ (isPreconnected_range (continuous_edge i)) hs
      (closure_mono (image_subset_range _ _) (source_closure i 0)) hb
      (closure_mono (image_subset_range _ _) (target_closure i 0))
  apply (show IsPreconnected C from isPreconnected_connectedComponentIn).subset_closure
    (connectedComponentIn_subset _ _)
  intro z hz
  cases z with
  | v x =>
    apply mem_closure_iff.mpr
    intro W hW hx
    obtain ⟨b,⟨hb,hbW⟩,hbS⟩ := hd.inter_open_nonempty _
      (hU.inter (hW.preimage continuous_v)) ⟨x,hz,hx⟩
    exact ⟨v b,hbW,hv ⟨b,hbS⟩ hb⟩
  | edge i t =>
    apply subset_closure
    rcases hz with ⟨ha,hb⟩ | ⟨ha,ht⟩ | ⟨hb,ht⟩
    · refine extend_component (hv i.a ha) (isPreconnected_range (continuous_edge i)) ?_
        (closure_mono (image_subset_range _ _) (source_closure i 0))
        (Or.inl ⟨ha,hb⟩) (subset_closure (mem_range_self t))
      rintro _ ⟨_,rfl⟩
      exact Or.inl ⟨ha,hb⟩
    · refine extend_component (hv i.a ha)
        ((pre_left (-r)).image _ (continuous_edge i).continuousOn) ?_
        (source_closure i (-r)) (Or.inr (Or.inl ⟨ha,ht⟩))
        (subset_closure (mem_image_of_mem _ ht))
      rintro _ ⟨s,hs,rfl⟩
      exact Or.inr (Or.inl ⟨ha,hs⟩)
    · refine extend_component (hv i.b hb)
        ((pre_right r).image _ (continuous_edge i).continuousOn) ?_
        (target_closure i r) (Or.inr (Or.inr ⟨hb,ht⟩))
        (subset_closure (mem_image_of_mem _ ht))
      rintro _ ⟨s,hs,rfl⟩
      exact Or.inr (Or.inr ⟨hb,hs⟩)

/-- All the vertices and edges form one connected set. -/
theorem connected [Nonempty X] (hd : Dense S) : ConnectedSpace (DenseBernsteinGraph S) := by
  have h : tube S univ 1 = univ := by
    apply eq_univ_of_forall
    rintro (_ | _)
    · trivial
    · exact Or.inl ⟨trivial,trivial⟩
  have : PreconnectedSpace (DenseBernsteinGraph S) :=
    ⟨h ▸ isPreconnected_tube hd isOpen_univ univ_nonempty 1⟩
  exact ⟨⟨v (Classical.arbitrary X)⟩⟩

/-- The connected tubes form a basis at each vertex. -/
theorem locallyConnected (hd : Dense S) : LocallyConnectedSpace (DenseBernsteinGraph S) := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z W hW
  cases z with
  | v x =>
    obtain ⟨U,hU,hx,r,hr,k⟩ := tube_basis hW
    exact ⟨_,(isOpen_tube hU hr).mem_nhds hx,isPreconnected_tube hd hU ⟨x,hx⟩ r,k⟩
  | edge i t =>
    obtain ⟨V,hV,hp,k⟩ := locallyConnectedSpace_iff_connected_subsets.mp
      BernsteinPlane.locallyConnectedSpace t _
      ((continuous_edge i).continuousAt.preimage_mem_nhds hW)
    exact ⟨_,(isOpenMap_edge i).image_mem_nhds hV,
      hp.image _ (continuous_edge i).continuousOn,image_subset_iff.mpr k⟩

omit [TopologicalSpace X] in
/-- The vertex set and the open edges cover the graph. -/
theorem univ_eq : (univ : Set (DenseBernsteinGraph S)) =
    range v ∪ ⋃ i : DenseGraphEdge S, range (edge i) := by
  symm
  apply eq_univ_of_forall
  intro z
  cases z with
  | v x => exact Or.inl (mem_range_self x)
  | edge i t => exact Or.inr (mem_iUnion.mpr ⟨i,mem_range_self t⟩)

instance [Countable S] [SeparableSpace X] : SeparableSpace (DenseBernsteinGraph S) := by
  rw [← isSeparable_univ_iff, univ_eq]
  exact (isSeparable_range continuous_v).union
    (isSeparable_iUnion.mpr fun i ↦ isSeparable_range (continuous_edge i))

instance [FirstCountableTopology X] : FirstCountableTopology (DenseBernsteinGraph S) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | edge i t =>
    rw [← (isOpenEmbedding_edge i).map_nhds_eq t]
    infer_instance
  | v x =>
    have he : 𝓝 (v (S := S) x) = comap project (𝓝 (DenseGraph.v x)) := by
      refine le_antisymm ((cont_project.tendsto (v x)).le_comap) ?_
      exact fun _ hw ↦ mem_comap.mpr (vertex_nhds hw)
    rw [he]
    infer_instance

instance [Countable S] [LindelofSpace X] : LindelofSpace (DenseBernsteinGraph S) := by
  constructor
  rw [univ_eq]
  exact (isLindelof_range continuous_v).union
    (isLindelof_iUnion fun i ↦ isLindelof_range (continuous_edge i))

/-- Countable tightness passes to the vertices. -/
theorem countablyTight_seed [CountablyTightSpace (DenseBernsteinGraph S)] :
    CountablyTightSpace X := by
  constructor
  intro A x hx
  have hv : v (S := S) x ∈ closure (v '' A) :=
    image_closure_subset_closure_image continuous_v (mem_image_of_mem _ hx)
  obtain ⟨C,hC,hCc,hxC⟩ := CountablyTightSpace.out _ _ hv
  have hi := (isClosedEmbedding_v (S := S)).injective
  refine ⟨v ⁻¹' C,fun y hy ↦ (hi.mem_set_image.mp (hC hy)),
    hCc.preimage hi,?_⟩
  rw [isClosedEmbedding_v.isInducing.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hC.trans (image_subset_range _ _))]
  exact hxC

instance [Countable S] [CountablyTightSpace X] : CountablyTightSpace (DenseBernsteinGraph S) := by
  constructor
  intro A x hx
  choose C hc hsub hd using fun i : DenseGraphEdge S ↦
    exists_countable_dense_subset (edge i ⁻¹' A)
  let D := ⋃ i, edge i '' C i
  have hD : D.Countable := countable_iUnion fun i ↦ (hc i).image _
  have hDA : D ⊆ A := iUnion_subset fun i ↦ image_subset_iff.mpr (hsub i)
  have h : A ⊆ (v '' (v ⁻¹' A)) ∪ closure D := by
    intro z hz
    cases z with
    | v y => exact Or.inl ⟨y,hz,rfl⟩
    | edge i t =>
      exact Or.inr (closure_mono (subset_iUnion (fun j ↦ edge j '' C j) i)
        (image_closure_subset_closure_image (continuous_edge i)
          (mem_image_of_mem _ (hd i hz))))
  have hx' := closure_mono h hx
  rw [closure_union,closure_closure,isClosedEmbedding_v.closure_image_eq] at hx'
  rcases hx' with ⟨y,hy,rfl⟩ | h
  · obtain ⟨E,k,he,hyE⟩ := CountablyTightSpace.out _ _ hy
    exact ⟨v '' E,image_subset_iff.mpr k,he.image _,
      image_closure_subset_closure_image continuous_v (mem_image_of_mem _ hyE)⟩
  · exact ⟨D,hDA,hD,h⟩

open Cardinal hiding univ
omit [TopologicalSpace X] in
/-- A countable nontrivial choice of endpoints contributes continuum many points. -/
theorem cardinality [Countable S] [Nontrivial S] :
    #(DenseBernsteinGraph S) = max #X 𝔠 := by
  let f : DenseBernsteinGraph S → X ⊕ (DenseGraphEdge S × B)
    | v x => Sum.inl x
    | edge i t => Sum.inr (i,t)
  have hf : Function.Injective f := by
    intro x y
    cases x <;> cases y <;> simp [f]
  apply le_antisymm
  · have h : #(DenseGraphEdge S) ≤ ℵ₀ := mk_le_aleph0
    calc #(DenseBernsteinGraph S) ≤ #(X ⊕ (DenseGraphEdge S × B)) := mk_le_of_injective hf
      _ = #X + #(DenseGraphEdge S) * 𝔠 := by simp [mk_sum,mk_prod,BernsteinPlane.cardinal_carrier]
      _ ≤ #X + ℵ₀ * 𝔠 := add_le_add le_rfl (mul_le_mul' h le_rfl)
      _ = max #X 𝔠 := by
        rw [mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero,
          add_eq_max' aleph0_le_continuum]
  · refine max_le (mk_le_of_injective (f := v) fun _ _ h ↦ v.inj h) ?_
    obtain ⟨a,b,h⟩ := exists_pair_ne S
    let i : DenseGraphEdge S := ⟨a,b,h,0⟩
    have hi : Function.Injective (edge i) := fun _ _ h ↦ (edge.inj h).2
    simpa [BernsteinPlane.cardinal_carrier] using lift_mk_le_lift_mk_of_injective hi



/-- Sequentiality passes to the closed vertex set. -/
theorem sequential_seed [SequentialSpace (DenseBernsteinGraph S)] : SequentialSpace X :=
  PointExtension.sequential_closed (isClosedEmbedding_v (S := S))

private theorem band [T1Space X] [SigmaCompactSpace (DenseBernsteinGraph S)]
    (i : DenseGraphEdge S) (n : ℕ) :
    IsSigmaCompact (height ⁻¹' Icc (-(n : ℝ)) n) := by
  let K := height ⁻¹' Icc (-(n : ℝ)) n
  have hc : IsClosed (edge i '' K) := edge_closed i (isClosed_Icc.preimage cont_height) Subset.rfl
  let f := edge i ∘ (Subtype.val : K → B)
  have hf : IsClosedEmbedding f := by
    refine ⟨(isOpenEmbedding_edge i).isEmbedding.comp IsEmbedding.subtypeVal, ?_⟩
    simpa only [f, range_comp, Subtype.range_val] using hc
  exact isSigmaCompact_iff_sigmaCompactSpace.mpr hf.sigmaCompactSpace

/-- A single edge already prevents a countable compact cover. -/
theorem not_sigmaCompact [T1Space X] [Nontrivial S] :
    ¬ SigmaCompactSpace (DenseBernsteinGraph S) := by
  intro h
  obtain ⟨a,b,hab⟩ := exists_pair_ne S
  let i : DenseGraphEdge S := ⟨a,b,hab,0⟩
  apply BernsteinPlane.not_sigmaCompactSpace
  rw [← isSigmaCompact_univ_iff]
  have he : (⋃ n : ℕ, height ⁻¹' Icc (-(n : ℝ)) n) = univ := by
    refine eq_univ_of_forall fun t ↦ ?_
    obtain ⟨n,hn⟩ := exists_nat_gt |height t|
    exact mem_iUnion.mpr ⟨n,abs_le.mp hn.le⟩
  rw [← he]
  exact isSigmaCompact_iUnion _ (band i)

/-- No countable dispersion set can disperse even a single edge. -/
theorem no_dispersion [Nontrivial S] : ¬HasCountableDispersionSet (DenseBernsteinGraph S) := by
  obtain ⟨a,b,hab⟩ := exists_pair_ne S
  let i : DenseGraphEdge S := ⟨a,b,hab,0⟩
  intro h
  obtain ⟨T,hs,ht⟩ := h.exists_set
  have hi := (isOpenEmbedding_edge i).injective
  apply Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
  refine ⟨edge i ⁻¹' T,hs.preimage hi,?_⟩
  exact isTotallyDisconnected_of_image (continuous_edge i).continuousOn hi
    (fun t ht' ↦ ht t (ht'.trans (image_subset_iff.mpr fun _ h ↦ h)))

/-- A countable family of meagre edges and a nowhere dense vertex set. -/
theorem meagre [Countable S] [Nontrivial S] (hd : Dense S) :
    ¬¬IsMeagre (univ : Set (DenseBernsteinGraph S)) := by
  apply not_not.mpr
  rw [univ_eq]
  refine IsMeagre.union ?_ (isMeagre_iUnion fun i ↦ ?_)
  · apply IsNowhereDense.isMeagre
    rw [isClosedEmbedding_v.isClosed_range.isNowhereDense_iff]
    refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    obtain ⟨x,rfl⟩ := interior_subset hz
    obtain ⟨U,ho,hx,r,hr,k⟩ := tube_basis (mem_interior_iff_mem_nhds.mp hz)
    obtain ⟨a,ha,haS⟩ := hd.inter_open_nonempty U ho ⟨x,hx⟩
    obtain ⟨b,hb⟩ := exists_ne (⟨a,haS⟩ : S)
    let i : DenseGraphEdge S := ⟨⟨a,haS⟩,b,Ne.symm hb,0⟩
    obtain ⟨t,ht⟩ := height_surjective (-r-1)
    have he := k (show edge i t ∈ tube S U r from
      Or.inr (Or.inl ⟨ha,show height t < -r by linarith⟩))
    simp at he
  · simpa using (isOpenEmbedding_edge i).isInducing.isMeagre_image BernsteinPlane.isMeagre_univ


/-- A nonconstant convergent sequence is visible inside each open edge. -/
theorem not_sequentiallyDiscrete [Nontrivial S] :
    ¬SequentiallyDiscreteSpace (DenseBernsteinGraph S) := by
  have : Nontrivial B := by
    rw [← one_lt_iff_nontrivial, BernsteinPlane.cardinal_carrier]
    exact one_lt_aleph0.trans_le aleph0_le_continuum
  have hn : ¬DiscreteTopology B :=
    fun _ ↦ not_subsingleton B subsingleton_of_preconnected_totallyDisconnected
  obtain ⟨u,y,ht,hu⟩ := exists_tendsto_ne_of_not_discreteTopology hn
  obtain ⟨a,b,h⟩ := exists_pair_ne S
  let i : DenseGraphEdge S := ⟨a,b,h,0⟩
  intro hd
  obtain ⟨n,he⟩ := (hd.eventually_eq_of_tendsto _ _
    (((continuous_edge i).tendsto _).comp ht)).exists
  exact hu n ((isOpenEmbedding_edge i).injective he)

private theorem path_edge [T1Space X] (γ : unitInterval → DenseBernsteinGraph S) (hc : Continuous γ)
    (i : DenseGraphEdge S) (s : unitInterval) (hs : γ s ∈ range (edge i)) :
    γ 0 = γ 1 := by
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let e := (isOpenEmbedding_edge i).isEmbedding.toHomeomorph
  let V := range (edge i)
  have hv : IsOpen V := (isOpenEmbedding_edge i).isOpen_range
  let K := γ ⁻¹' {γ s}
  have hclosed : IsClosed K := isClosed_singleton.preimage hc
  have hopen : IsOpen K := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    have ht' : γ t = γ s := ht
    have htV : t ∈ γ ⁻¹' V := show γ t ∈ V from ht'.symm ▸ hs
    refine mem_of_superset (pathComponentIn_mem_nhds ((hv.preimage hc).mem_nhds htV)) ?_
    intro u hu
    have huV := pathComponentIn_subset hu
    let f : ↥(γ ⁻¹' V) → B := fun v ↦ e.symm ⟨γ v.val, v.property⟩
    have hf : Continuous f := e.symm.continuous.comp ((hc.comp continuous_subtypeVal).subtype_mk _)
    have hj : JoinedIn (γ ⁻¹' V) t u := hu
    have he := BernsteinPlane.totally_path_disconnected.eq_of_joined _ _ (hj.joined_subtype.map hf)
    have heq : γ t = γ u := congrArg Subtype.val (e.symm.injective he)
    exact heq.symm.trans ht'
  have hall := IsClopen.eq_univ ⟨hclosed,hopen⟩ (show K.Nonempty from ⟨s,rfl⟩)
  have hzero : γ 0 = γ s := (hall ▸ mem_univ (0 : unitInterval) : (0 : unitInterval) ∈ K)
  have hone : γ 1 = γ s := (hall ▸ mem_univ (1 : unitInterval) : (1 : unitInterval) ∈ K)
  exact hzero.trans hone.symm

instance [T1Space X] [TotallyPathDisconnectedSpace X] :
    TotallyPathDisconnectedSpace (DenseBernsteinGraph S) := by
  constructor
  rintro a b ⟨γ⟩
  by_cases h : ∃ i s, γ s ∈ range (edge i)
  · obtain ⟨i,s,hs⟩ := h
    simpa using path_edge γ γ.continuous i s hs
  have hv (s) : γ s ∈ range v := by
    have hm : γ s ∈ (univ : Set (DenseBernsteinGraph S)) := trivial
    rw [univ_eq] at hm
    exact hm.resolve_right fun hp ↦ h ⟨_,s,(mem_iUnion.mp hp).choose_spec⟩
  let e := (isClosedEmbedding_v (S := S)).isEmbedding.toHomeomorph
  let f : unitInterval → X := fun t ↦ e.symm ⟨γ t,hv t⟩
  have hf : Continuous f := e.symm.continuous.comp (γ.continuous.subtype_mk _)
  have he := TotallyPathDisconnectedSpace.eq_of_joined _ _
    ((show Joined (0 : unitInterval) 1 from ⟨⟨⟨id, continuous_id⟩, rfl, rfl⟩⟩).map hf)
  have heq : γ 0 = γ 1 := congrArg Subtype.val (e.symm.injective he)
  simpa using heq

/-- Use the same choice of endpoints as the real-edge graph. -/
abbrev onDense (X : Type u) [TopologicalSpace X] := DenseBernsteinGraph (DenseGraph.selected X)

instance [Nonempty X] : ConnectedSpace (onDense X) := connected DenseGraph.dense_selected

instance : LocallyConnectedSpace (onDense X) := locallyConnected DenseGraph.dense_selected

/-- The edges of a graph on an uncountable separable T₁ space preclude several properties. -/
theorem edge_obstructions [T1Space X] [SeparableSpace X] (hn : ¬Countable X) :
    ¬SigmaCompactSpace (onDense X) ∧ ¬HasCountableDispersionSet (onDense X) ∧
    ¬SequentiallyDiscreteSpace (onDense X) ∧ ¬¬IsMeagre (univ : Set (onDense X)) := by
  have : Uncountable X := ⟨hn⟩
  exact ⟨not_sigmaCompact,no_dispersion,not_sequentiallyDiscrete,meagre DenseGraph.dense_selected⟩

/-- For a separable T₁ vertex set of size continuum the graph also has size continuum. -/
theorem card_continuum [T1Space X] [SeparableSpace X] (hc : #X = 𝔠) :
    #(onDense X) = 𝔠 := by
  have : Nontrivial X := one_lt_iff_nontrivial.mp (hc.symm ▸
    one_lt_aleph0.trans_le aleph0_le_continuum)
  rw [cardinality, hc, max_self]

end DenseBernsteinGraph

end TopologyByExample
