/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseGraph
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.LocalPathlessCompactness
public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.LeafBundle005
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.TinyBundle031
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.TinyBundle045
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.SineContinuumNetwork

/-!
# Graphs with pathless edges

Join each ordered pair of distinct selected vertices by countably many copies
of the sine continuum network. A tube over an open vertex set contains entire
edges joining its vertices, and common neighbourhoods of the attached ends on
edges leaving the set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
namespace TopologyByExample

namespace PathlessGraph

/-- The model for a whole edge. -/
abbrev E := SineContinuumNetwork.Space

/-- Initial endpoint of the model edge. -/
def p : E := (exists_pair_ne E).choose

/-- Final endpoint of the model edge. -/
def q : E := (exists_pair_ne E).choose_spec.choose

/-- The two endpoints are distinct. -/
theorem ends : p ≠ q := (exists_pair_ne E).choose_spec.choose_spec

/-- The interior of an edge. -/
abbrev B := {z : E // z ≠ p ∧ z ≠ q}

private theorem open_interior : IsOpen {z : E | z ≠ p ∧ z ≠ q} :=
  isOpen_ne.inter isOpen_ne

end PathlessGraph

universe u
variable {X : Type u}

/-- The graph with vertex set X and pathless edges on S. -/
inductive PathlessGraph (S : Set X)
  /-- An original vertex. -/
  | v (x : X)
  /-- A point in an edge interior. -/
  | edge (i : DenseGraphEdge S) (t : PathlessGraph.B)

namespace PathlessGraph
variable {S : Set X}

/-- A whole edge with endpoints attached to the graph. -/
def branch (i : DenseGraphEdge S) (z : E) : PathlessGraph S := by
  classical
  exact if h : z = p then v i.a.val else if k : z = q then v i.b.val
    else edge i ⟨z,h,k⟩

@[simp] theorem branch_p (i : DenseGraphEdge S) : branch i p = v i.a.val := by simp [branch]

@[simp] theorem branch_q (i : DenseGraphEdge S) : branch i q = v i.b.val := by
  simp only [branch, ends.symm, ↓reduceDIte]

@[simp] theorem branch_edge (i : DenseGraphEdge S) (z : B) :
    branch i z.val = edge i z := by simp only [branch, ne_eq, z.property.1, ↓reduceDIte,
        z.property.2, Subtype.coe_eta]

/-- A tube over a set of vertices with uniform pieces on boundary edges. -/
def tube (S : Set X) (U : Set X) (P Q : Set E) : Set (PathlessGraph S) := Set.ofPred fun
  | v x => x ∈ U
  | edge i t => (i.a.val ∈ U ∧ i.b.val ∈ U) ∨
    (i.a.val ∈ U ∧ t.val ∈ P) ∨ (i.b.val ∈ U ∧ t.val ∈ Q)

private theorem tube_mono {U V : Set X} {P Q R T : Set E} (h : U ⊆ V)
    (k : P ⊆ R) (l : Q ⊆ T) : tube S U P Q ⊆ tube S V R T := by
  rintro (x|⟨i,t⟩)
  · exact fun hx ↦ h hx
  rintro (⟨ha,hb⟩ | ⟨ha,ht⟩ | ⟨hb,ht⟩)
  · exact Or.inl ⟨h ha,h hb⟩
  · exact Or.inr (Or.inl ⟨h ha,k ht⟩)
  · exact Or.inr (Or.inr ⟨h hb,l ht⟩)

variable [TopologicalSpace X]

instance : TopologicalSpace (PathlessGraph S) where
  IsOpen W := (∀ i, IsOpen (edge i ⁻¹' W)) ∧ ∀ x, v x ∈ W →
    ∃ U ∈ 𝓝 x, ∃ P ∈ 𝓝 p, ∃ Q ∈ 𝓝 q, tube S U P Q ⊆ W
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦
    ⟨univ, univ_mem, univ, univ_mem, univ, univ_mem, subset_univ _⟩⟩
  isOpen_inter W Z hW hZ := by
    refine ⟨fun i ↦ (hW.1 i).inter (hZ.1 i), fun x hx ↦ ?_⟩
    obtain ⟨U,hU,P,hP,Q,hQ,h⟩ := hW.2 x hx.1
    obtain ⟨V,hV,R,hR,T,hT,k⟩ := hZ.2 x hx.2
    exact ⟨_,inter_mem hU hV,_,inter_mem hP hR,_,inter_mem hQ hT,
      subset_inter ((tube_mono inter_subset_left inter_subset_left inter_subset_left).trans h)
        ((tube_mono inter_subset_right inter_subset_right inter_subset_right).trans k)⟩
  isOpen_sUnion C h := by
    refine ⟨fun i ↦ ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (h W hW).1 i
    obtain ⟨W,hW,hxW⟩ := hx
    obtain ⟨U,hU,P,hP,Q,hQ,k⟩ := (h W hW).2 x hxW
    exact ⟨U,hU,P,hP,Q,hQ,k.trans (subset_sUnion_of_mem hW)⟩

private theorem isOpen_tube {U : Set X} {P Q : Set E} (h : IsOpen U) (a : IsOpen P)
    (b : IsOpen Q) (hp : p ∈ P) (hq : q ∈ Q) : IsOpen (tube S U P Q) := by
  refine ⟨fun i ↦ ?_,fun _ hx ↦
    ⟨_,h.mem_nhds hx,_,a.mem_nhds hp,_,b.mem_nhds hq,Subset.rfl⟩⟩
  change IsOpen ({_x : B | i.a.val ∈ U ∧ i.b.val ∈ U} ∪
    ({_x : B | i.a.val ∈ U} ∩ Subtype.val ⁻¹' P ∪
      {_x : B | i.b.val ∈ U} ∩ Subtype.val ⁻¹' Q))
  exact isOpen_const.union ((isOpen_const.inter (a.preimage continuous_subtypeVal)).union
    (isOpen_const.inter (b.preimage continuous_subtypeVal)))

private theorem tube_basis {x : X} {W : Set (PathlessGraph S)} (h : W ∈ 𝓝 (v x)) :
    ∃ U ∈ 𝓝 x, ∃ P ∈ 𝓝 p, ∃ Q ∈ 𝓝 q, tube S U P Q ⊆ W := by
  obtain ⟨V,hV,hVo,hx⟩ := mem_nhds_iff.mp h
  obtain ⟨U,hU,P,hP,Q,hQ,k⟩ := hVo.2 x hx
  exact ⟨U,hU,P,hP,Q,hQ,k.trans hV⟩

private theorem tube_mem {x : X} {U : Set X} {P Q : Set E} (h : U ∈ 𝓝 x)
    (a : P ∈ 𝓝 p) (b : Q ∈ 𝓝 q) : tube S U P Q ∈ 𝓝 (v x) := by
  obtain ⟨V,hV,ho,hx⟩ := mem_nhds_iff.mp h
  obtain ⟨R,hR,hr,hp⟩ := mem_nhds_iff.mp a
  obtain ⟨T,hT,ht,hq⟩ := mem_nhds_iff.mp b
  exact mem_of_superset ((isOpen_tube ho hr ht hp hq).mem_nhds hx) (tube_mono hV hR hT)

private theorem continuous_v : Continuous (v (S := S)) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_def.mpr fun _ hw ↦ ?_
  obtain ⟨U,hU,P,hP,Q,hQ,k⟩ := tube_basis hw
  exact mem_of_superset hU fun _ h ↦ k (show v _ ∈ tube S U P Q from h)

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
        simp only [mem_preimage, mem_image, edge.injEq, h, false_and, and_false, exists_false,
            mem_empty_iff_false]
      rw [this]
      exact isOpen_empty
  · simp only [mem_image, reduceCtorEq, and_false, exists_false] at hx

/-- The vertices form a closed copy of the original space. -/
theorem isClosedEmbedding_v : IsClosedEmbedding (v (S := S)) := by
  have hi : IsEmbedding (v (S := S)) := by
    refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
      ((continuous_v.tendsto x).le_comap) ?_, fun x y h ↦ v.inj h⟩
    intro W hW
    obtain ⟨U,hU,hUo,hx⟩ := mem_nhds_iff.mp hW
    exact mem_comap.mpr ⟨tube S U univ univ,tube_mem (hUo.mem_nhds hx) univ_mem univ_mem,hU⟩
  refine ⟨hi, isOpen_compl_iff.mp ?_⟩
  refine ⟨fun i ↦ ?_, fun x hx ↦ (hx (mem_range_self x)).elim⟩
  have : edge i ⁻¹' (range v)ᶜ = univ := by ext; simp only [preimage_compl, mem_compl_iff,
      mem_preimage, mem_range, reduceCtorEq, exists_false, not_false_eq_true, mem_univ]
  rw [this]
  exact isOpen_univ

/-- Each edge is an open copy of the punctured network. -/
theorem isOpenEmbedding_edge (i : DenseGraphEdge S) : IsOpenEmbedding (edge i) :=
  .of_continuous_injective_isOpenMap (continuous_edge i) (fun _ _ h ↦ (edge.inj h).2)
    (isOpenMap_edge i)

omit [TopologicalSpace X] in
private theorem from_p (i : DenseGraphEdge S) {U : Set X} {P Q : Set E}
    (ha : i.a.val ∈ U) (hp : q ∉ P) : branch i '' P ⊆ tube S U P Q := by
  rintro _ ⟨z,hz,rfl⟩
  unfold branch
  split
  · exact ha
  split
  · exact (hp (by rwa [← ‹z = q›])).elim
  · exact Or.inr (Or.inl ⟨ha,hz⟩)

omit [TopologicalSpace X] in
private theorem from_q (i : DenseGraphEdge S) {U : Set X} {P Q : Set E}
    (hb : i.b.val ∈ U) (hq : p ∉ Q) : branch i '' Q ⊆ tube S U P Q := by
  rintro _ ⟨z,hz,rfl⟩
  unfold branch
  split
  · exact (hq (by rwa [← ‹z = p›])).elim
  split
  · exact hb
  · exact Or.inr (Or.inr ⟨hb,hz⟩)

private theorem continuous_branch (i : DenseGraphEdge S) : Continuous (branch i) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  change branch i z ∈ W at hz
  by_cases hp : z = p
  · subst z
    rw [branch_p] at hz
    obtain ⟨U,hU,P,hP,Q,_,k⟩ := hW.2 _ hz
    have hm := inter_mem hP (isOpen_ne.mem_nhds ends)
    exact mem_of_superset hm (image_subset_iff.mp
      ((from_p (P := P ∩ {q}ᶜ) i (mem_of_mem_nhds hU) (fun h ↦ h.2 rfl)).trans
        ((tube_mono Subset.rfl inter_subset_left Subset.rfl).trans k)))
  by_cases hq : z = q
  · subst z
    rw [branch_q] at hz
    obtain ⟨U,hU,P,_,Q,hQ,k⟩ := hW.2 _ hz
    have hm := inter_mem hQ (isOpen_ne.mem_nhds ends.symm)
    exact mem_of_superset hm (image_subset_iff.mp
      ((from_q (Q := Q ∩ {p}ᶜ) i (mem_of_mem_nhds hU) (fun h ↦ h.2 rfl)).trans
        ((tube_mono Subset.rfl Subset.rfl inter_subset_left).trans k)))
  let t : B := ⟨z,hp,hq⟩
  rw [show branch i z = edge i t from branch_edge i t] at hz
  exact mem_of_superset (open_interior.isOpenMap_subtypeVal.image_mem_nhds
    ((hW.1 i).mem_nhds (show t ∈ edge i ⁻¹' W from hz))) (by
      rintro _ ⟨y,hy,rfl⟩
      rwa [mem_preimage, branch_edge])

private theorem closed_tube {U : Set X} {P Q : Set E} (h : IsClosed U)
    (a : IsClosed P) (b : IsClosed Q) (hp : q ∉ P) (hq : p ∉ Q) :
    IsClosed (tube S U P Q) := by
  apply isOpen_compl_iff.mp
  refine ⟨fun i ↦ ?_, fun x hx ↦
    ⟨_,h.isOpen_compl.mem_nhds hx, _, b.isOpen_compl.mem_nhds hq,
      _, a.isOpen_compl.mem_nhds hp, ?_⟩⟩
  · rw [preimage_compl, isOpen_compl_iff]
    change IsClosed ({_x : B | i.a.val ∈ U ∧ i.b.val ∈ U} ∪
      ({_x : B | i.a.val ∈ U} ∩ Subtype.val ⁻¹' P ∪
        {_x : B | i.b.val ∈ U} ∩ Subtype.val ⁻¹' Q))
    exact isClosed_const.union ((isClosed_const.inter (a.preimage continuous_subtypeVal)).union
      (isClosed_const.inter (b.preimage continuous_subtypeVal)))
  · rintro (y|⟨i,t⟩)
    · exact id
    simp only [tube, mem_compl_iff, mem_ofPred]
    tauto

private theorem edge_closed [T1Space X] (i : DenseGraphEdge S) {K : Set E} (hK : IsClosed K)
    (hp : p ∉ K) (hq : q ∉ K) :
    IsClosed (edge i '' ((Subtype.val : B → E) ⁻¹' K)) := by
  refine isOpen_compl_iff.mp ⟨fun j ↦ ?_,fun x _ ↦ ?_⟩
  · rw [preimage_compl]
    by_cases hij : i = j
    · subst j
      rw [preimage_image_eq _ (isOpenEmbedding_edge i).injective]
      exact (hK.preimage continuous_subtypeVal).isOpen_compl
    · have : edge j ⁻¹' (edge i '' (Subtype.val ⁻¹' K)) = ∅ := by ext; simp only [ne_eq,
        mem_preimage, mem_image, edge.injEq, hij, false_and, and_false, exists_false,
        mem_empty_iff_false]
      rw [this]
      exact isClosed_empty.isOpen_compl
  obtain ⟨U,hU,hu⟩ : ∃ U ∈ 𝓝 x, ¬(i.a.val ∈ U ∧ i.b.val ∈ U) := by
    by_cases he : x = i.a.val
    · subst x
      exact ⟨_,isOpen_ne.mem_nhds (show i.a.val ≠ i.b.val from
        fun e ↦ i.ne (Subtype.ext e)),fun h ↦ h.2 rfl⟩
    · exact ⟨_,isOpen_ne.mem_nhds he,fun h ↦ h.1 rfl⟩
  refine ⟨U,hU,_,hK.isOpen_compl.mem_nhds hp,_,hK.isOpen_compl.mem_nhds hq,?_⟩
  rintro _ hz ⟨t,ht,rfl⟩
  rcases hz with h | ⟨_,h⟩ | ⟨_,h⟩
  · exact hu h
  · exact h ht
  · exact h ht

instance [T1Space X] : T1Space (PathlessGraph S) where
  t1 z := by
    cases z with
    | v x => simpa using isClosedEmbedding_v.isClosedMap {x} isClosed_singleton
    | edge i t =>
      have h := edge_closed i (isClosed_singleton (x := t.val)) t.property.1.symm t.property.2.symm
      have he : (Subtype.val : B → E) ⁻¹' {t.val} = {t} := by
        ext y
        exact Subtype.val_injective.eq_iff
      rw [he, image_singleton] at h
      exact h

instance [T3Space X] : RegularSpace (PathlessGraph S) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z W hW
  cases z with
  | v x =>
    obtain ⟨U,hU,P,hP,Q,hQ,k⟩ := tube_basis hW
    obtain ⟨V,hV,cv,sv⟩ := exists_mem_nhds_isClosed_subset hU
    obtain ⟨R,hR,cr,sr⟩ := exists_mem_nhds_isClosed_subset
      (inter_mem hP (isOpen_ne.mem_nhds ends))
    obtain ⟨T,hT,ct,st⟩ := exists_mem_nhds_isClosed_subset
      (inter_mem hQ (isOpen_ne.mem_nhds ends.symm))
    exact ⟨_,tube_mem hV hR hT,closed_tube cv cr ct
      (fun h ↦ (sr h).2 rfl) (fun h ↦ (st h).2 rfl),
      (tube_mono sv (sr.trans inter_subset_left) (st.trans inter_subset_left)).trans k⟩
  | edge i t =>
    have hm := (continuous_edge i).continuousAt.preimage_mem_nhds hW
    obtain ⟨K,hK,hc,hsub⟩ := exists_mem_nhds_isClosed_subset
      (open_interior.isOpenMap_subtypeVal.image_mem_nhds hm)
    have hn {z} (hz : z ∈ K) : z ≠ p ∧ z ≠ q := by
      obtain ⟨y,_,rfl⟩ := hsub hz
      exact y.property
    refine ⟨_, (isOpenMap_edge i).image_mem_nhds
      (continuous_subtypeVal.continuousAt.preimage_mem_nhds hK),
      edge_closed i hc (fun h ↦ (hn h).1 rfl) (fun h ↦ (hn h).2 rfl),?_⟩
    rintro _ ⟨y,hy,rfl⟩
    obtain ⟨z,hz,e⟩ := hsub hy
    exact Subtype.val_injective e ▸ (show edge i z ∈ W from hz)

private theorem piece {x : E} {A : Set E} (h : A ∈ 𝓝 x) {y : E} (hn : x ≠ y) :
    ∃ P ∈ 𝓝 x, P ⊆ A ∧ IsPreconnected P ∧ y ∉ P := by
  obtain ⟨P,hP,hc,hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace E) x _ (inter_mem h (isOpen_ne.mem_nhds hn))
  exact ⟨P,hP,hs.trans inter_subset_left,hc,fun h ↦ (hs h).2 rfl⟩

private theorem pre_tube (hd : Dense S) {U : Set X} (hU : IsOpen U) (hne : U.Nonempty)
    {P Q : Set E} (hp : p ∈ P) (hq : q ∈ Q) (cp : IsPreconnected P) (cq : IsPreconnected Q)
    (np : q ∉ P) (nq : p ∉ Q) : IsPreconnected (tube S U P Q) := by
  obtain ⟨a,ha,haS⟩ := hd.inter_open_nonempty U hU hne
  let T := tube S U P Q
  let C := connectedComponentIn T (v a)
  have h₀ : v a ∈ C := mem_connectedComponentIn ha
  have full (i : DenseGraphEdge S) (h : i.a.val ∈ U) (k : i.b.val ∈ U)
      (hi : v i.a.val ∈ C) : range (branch i) ⊆ C := by
    unfold C
    rw [connectedComponentIn_eq hi]
    apply (isPreconnected_range (continuous_branch i)).subset_connectedComponentIn
      ⟨p,branch_p i⟩
    rintro _ ⟨z,rfl⟩
    unfold branch
    split
    · exact h
    split
    · exact k
    · exact Or.inl ⟨h,k⟩
  have hv (b : S) (hb : b.val ∈ U) : v b.val ∈ C := by
    by_cases he : (⟨a,haS⟩ : S) = b
    · subst b; exact h₀
    let i : DenseGraphEdge S := ⟨⟨a,haS⟩,b,he,0⟩
    exact full i ha hb h₀ ⟨q,branch_q i⟩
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
    rcases hz with ⟨h,k⟩ | ⟨h,ht⟩ | ⟨k,ht⟩
    · exact full i h k (hv i.a h) ⟨t.val,branch_edge i t⟩
    · unfold C
      rw [connectedComponentIn_eq (hv i.a h)]
      exact (cp.image _ (continuous_branch i).continuousOn).subset_connectedComponentIn
        ⟨p,hp,branch_p i⟩ (from_p i h np) ⟨t.val,ht,branch_edge i t⟩
    · unfold C
      rw [connectedComponentIn_eq (hv i.b k)]
      exact (cq.image _ (continuous_branch i).continuousOn).subset_connectedComponentIn
        ⟨q,hq,branch_q i⟩ (from_q i k nq) ⟨t.val,ht,branch_edge i t⟩

/-- The whole graph is connected when its chosen vertices are dense. -/
theorem connected [Nonempty X] (hd : Dense S) : ConnectedSpace (PathlessGraph S) := by
  obtain ⟨P,hP,_,cp,np⟩ := piece univ_mem ends
  obtain ⟨Q,hQ,_,cq,nq⟩ := piece univ_mem ends.symm
  have h : tube S univ P Q = univ := by
    apply eq_univ_of_forall
    rintro (_ | _)
    · trivial
    · exact Or.inl ⟨trivial,trivial⟩
  have : PreconnectedSpace (PathlessGraph S) :=
    ⟨h ▸ pre_tube hd isOpen_univ univ_nonempty (mem_of_mem_nhds hP) (mem_of_mem_nhds hQ)
      cp cq np nq⟩
  exact ⟨⟨v (Classical.arbitrary X)⟩⟩

/-- Each vertex has a basis of connected tubes. -/
theorem locallyConnected (hd : Dense S) : LocallyConnectedSpace (PathlessGraph S) := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z W hW
  cases z with
  | v x =>
    obtain ⟨U,hU,P,hP,Q,hQ,k⟩ := tube_basis hW
    obtain ⟨V,hV,ho,hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨R,hR,sr,cr,nr⟩ := piece hP ends
    obtain ⟨T,hT,st,ct,nt⟩ := piece hQ ends.symm
    exact ⟨_,tube_mem (ho.mem_nhds hx) hR hT,
      pre_tube hd ho ⟨x,hx⟩ (mem_of_mem_nhds hR) (mem_of_mem_nhds hT) cr ct nr nt,
      (tube_mono hV sr st).trans k⟩
  | edge i t =>
    let : LocallyConnectedSpace B := open_interior.locallyConnectedSpace
    obtain ⟨V,hV,hp,k⟩ := locallyConnectedSpace_iff_connected_subsets.mp
      (inferInstance : LocallyConnectedSpace B) t _
      ((continuous_edge i).continuousAt.preimage_mem_nhds hW)
    exact ⟨_,(isOpenMap_edge i).image_mem_nhds hV,
      hp.image _ (continuous_edge i).continuousOn,image_subset_iff.mpr k⟩

omit [TopologicalSpace X] in
/-- The vertex set and the open edges cover the graph. -/
theorem univ_eq : (univ : Set (PathlessGraph S)) =
    range v ∪ ⋃ i : DenseGraphEdge S, range (edge i) := by
  symm
  apply eq_univ_of_forall
  intro z
  cases z with
  | v x => exact Or.inl (mem_range_self x)
  | edge i t => exact Or.inr (mem_iUnion.mpr ⟨i,mem_range_self t⟩)

instance [Countable S] [SeparableSpace X] : SeparableSpace (PathlessGraph S) := by
  rw [← isSeparable_univ_iff, univ_eq]
  exact (isSeparable_range continuous_v).union
    (isSeparable_iUnion.mpr fun i ↦ isSeparable_range (continuous_edge i))

instance [FirstCountableTopology X] : FirstCountableTopology (PathlessGraph S) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | edge i t =>
    rw [← (isOpenEmbedding_edge i).map_nhds_eq t]
    infer_instance
  | v x =>
    obtain ⟨U,hU⟩ := (𝓝 x).exists_antitone_basis
    obtain ⟨P,hP⟩ := (𝓝 p).exists_antitone_basis
    obtain ⟨Q,hQ⟩ := (𝓝 q).exists_antitone_basis
    have hb : (𝓝 (v (S := S) x)).HasBasis (fun _ : ℕ × ℕ × ℕ ↦ True)
        (fun j ↦ tube S (U j.1) (P j.2.1) (Q j.2.2)) := by
      refine ⟨fun W ↦ ⟨fun hW ↦ ?_,fun ⟨⟨l,m,n⟩,_,k⟩ ↦ ?_⟩⟩
      · obtain ⟨V,hV,R,hR,T,hT,k⟩ := tube_basis hW
        obtain ⟨l,_,hl⟩ := hU.toHasBasis.mem_iff.mp hV
        obtain ⟨m,_,hm⟩ := hP.toHasBasis.mem_iff.mp hR
        obtain ⟨n,_,hn⟩ := hQ.toHasBasis.mem_iff.mp hT
        exact ⟨(l,m,n),trivial,(tube_mono hl hm hn).trans k⟩
      · exact mem_of_superset (tube_mem (hU.toHasBasis.mem_of_mem (i := l) trivial)
          (hP.toHasBasis.mem_of_mem (i := m) trivial)
          (hQ.toHasBasis.mem_of_mem (i := n) trivial)) k
    exact hb.isCountablyGenerated

instance [Countable S] [SigmaCompactSpace X] : SigmaCompactSpace (PathlessGraph S) := by
  rw [← isSigmaCompact_univ_iff]
  have he : (univ : Set (PathlessGraph S)) =
      range v ∪ ⋃ i : DenseGraphEdge S, range (branch i) := by
    symm
    apply eq_univ_of_forall
    rintro (x|⟨i,t⟩)
    · exact Or.inl (mem_range_self x)
    · exact Or.inr (mem_iUnion.mpr ⟨i,t.val,branch_edge i t⟩)
  rw [he]
  let f : Option (DenseGraphEdge S) → Set (PathlessGraph S)
    | none => range v
    | some i => range (branch i)
  have h : IsSigmaCompact (⋃ j, f j) := isSigmaCompact_iUnion f fun
    | none => isSigmaCompact_range continuous_v
    | some i => isSigmaCompact_range (continuous_branch i)
  rwa [iUnion_option] at h

instance [Countable S] [LindelofSpace X] : LindelofSpace (PathlessGraph S) := by
  constructor
  rw [univ_eq]
  exact (isLindelof_range continuous_v).union
    (isLindelof_iUnion fun i ↦ isLindelof_range (continuous_edge i))

/-- Countable tightness passes to the vertices. -/
theorem countablyTight_seed [CountablyTightSpace (PathlessGraph S)] :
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

instance [Countable S] [CountablyTightSpace X] : CountablyTightSpace (PathlessGraph S) := by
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

/-- Sequentiality passes to the closed vertex set. -/
theorem sequential_seed [SequentialSpace (PathlessGraph S)] : SequentialSpace X :=
  PointExtension.sequential_closed (isClosedEmbedding_v (S := S))

/-- Use the same choice of endpoints as the real-edge graph. -/
abbrev onDense (X : Type u) [TopologicalSpace X] := PathlessGraph (DenseGraph.selected X)

instance [Nonempty X] : ConnectedSpace (onDense X) := connected DenseGraph.dense_selected

instance : LocallyConnectedSpace (onDense X) := locallyConnected DenseGraph.dense_selected

/-- Every subspace is covered by its trace on the vertices and countably many
traces in open edges, each a Lindelöf space. -/
theorem hereditarilyLindelof [HereditarilyLindelofSpace X] [Countable S] :
    HereditarilyLindelofSpace (PathlessGraph S) := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro A _
  have he : A = v '' (v ⁻¹' A) ∪ ⋃ i : DenseGraphEdge S, edge i '' (edge i ⁻¹' A) := by
    refine Subset.antisymm ?_ (union_subset (image_preimage_subset _ _)
      (iUnion_subset fun i ↦ image_preimage_subset _ _))
    intro z hz
    cases z with
    | v x => exact Or.inl (mem_image_of_mem _ hz)
    | edge i t => exact Or.inr (mem_iUnion.mpr ⟨i,mem_image_of_mem _ hz⟩)
  rw [he]
  exact ((HereditarilyLindelofSpace.isLindelof _).image continuous_v).union
    (isLindelof_iUnion fun i ↦
      (HereditarilyLindelofSpace.isLindelof _).image (continuous_edge i))

private theorem no_isolated : ¬ HasIsolatedPoint E := by
  intro h
  obtain ⟨x,hx⟩ := h.exists_isOpen_singleton
  have h := IsClopen.eq_univ ⟨isClosed_singleton,hx⟩ (singleton_nonempty x)
  obtain ⟨y,hy⟩ := exists_ne x
  exact hy (show y ∈ ({x} : Set E) by rw [h]; trivial)

private theorem near_end {P : Set E} (h : P ∈ 𝓝 p) : ∃ t : B, t.val ∈ P := by
  by_contra hn
  apply no_isolated
  have he : {p} ∈ 𝓝 p := by
    filter_upwards [h,isOpen_ne.mem_nhds ends] with y hy hq
    by_contra hp
    exact hn ⟨⟨y,hp,hq⟩,hy⟩
  exact ⟨p,isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact he)⟩

private theorem edge_meagre : IsMeagre (univ : Set B) := by
  let := nowhereLocallyCompact_of_locallyConnected_pathless_noIsolated no_isolated
  let : KCSpace E := ⟨fun _ h ↦ h.isClosed⟩
  have h : IsMeagre (univ : Set E) := meagre_of_sigmaCompact_kc_nowhere
  exact h.preimage_of_isOpenMap continuous_subtypeVal open_interior.isOpenMap_subtypeVal

/-- The vertex set is nowhere dense, and the edge interiors are meagre. -/
theorem meagre [Countable S] [Nontrivial S] (hd : Dense S) :
    ¬¬IsMeagre (univ : Set (PathlessGraph S)) := by
  apply not_not.mpr
  rw [univ_eq]
  refine IsMeagre.union ?_ (isMeagre_iUnion fun i ↦ ?_)
  · apply IsNowhereDense.isMeagre
    rw [isClosedEmbedding_v.isClosed_range.isNowhereDense_iff]
    refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    obtain ⟨x,rfl⟩ := interior_subset hz
    obtain ⟨U,hU,P,hP,Q,_,k⟩ := tube_basis (mem_interior_iff_mem_nhds.mp hz)
    obtain ⟨V,hv,ho,hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨a,ha,haS⟩ := hd.inter_open_nonempty V ho ⟨x,hx⟩
    obtain ⟨b,hb⟩ := exists_ne (⟨a,haS⟩ : S)
    let i : DenseGraphEdge S := ⟨⟨a,haS⟩,b,Ne.symm hb,0⟩
    obtain ⟨t,ht⟩ := near_end hP
    have he := k (show edge i t ∈ tube S U P Q from Or.inr (Or.inl ⟨hv ha,ht⟩))
    simp only [mem_range, reduceCtorEq, exists_false] at he
  · simpa only [image_univ] using (isOpenEmbedding_edge i).isInducing.isMeagre_image edge_meagre

private instance : TotallyPathDisconnectedSpace B :=
  TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal

private theorem path_edge [T1Space X] (γ : unitInterval → PathlessGraph S) (hc : Continuous γ)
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
    have he := TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.joined_subtype.map hf)
    have heq : γ t = γ u := congrArg Subtype.val (e.symm.injective he)
    exact heq.symm.trans ht'
  have hall := IsClopen.eq_univ ⟨hclosed,hopen⟩ (show K.Nonempty from ⟨s,rfl⟩)
  have hzero : γ 0 = γ s := (hall ▸ mem_univ (0 : unitInterval) : (0 : unitInterval) ∈ K)
  have hone : γ 1 = γ s := (hall ▸ mem_univ (1 : unitInterval) : (1 : unitInterval) ∈ K)
  exact hzero.trans hone.symm

instance [T1Space X] [TotallyPathDisconnectedSpace X] :
    TotallyPathDisconnectedSpace (PathlessGraph S) := by
  constructor
  rintro a b ⟨γ⟩
  by_cases h : ∃ i s, γ s ∈ range (edge i)
  · obtain ⟨i,s,hs⟩ := h
    simpa only [Path.source, Path.target] using path_edge γ γ.continuous i s hs
  have hv (s) : γ s ∈ range v := by
    have hm : γ s ∈ (univ : Set (PathlessGraph S)) := trivial
    rw [univ_eq] at hm
    exact hm.resolve_right fun hp ↦ h ⟨_,s,(mem_iUnion.mp hp).choose_spec⟩
  let e := (isClosedEmbedding_v (S := S)).isEmbedding.toHomeomorph
  let f : unitInterval → X := fun t ↦ e.symm ⟨γ t,hv t⟩
  have hf : Continuous f := e.symm.continuous.comp (γ.continuous.subtype_mk _)
  have he := TotallyPathDisconnectedSpace.eq_of_joined _ _
    ((show Joined (0 : unitInterval) 1 from ⟨⟨⟨id, continuous_id⟩, rfl, rfl⟩⟩).map hf)
  have heq : γ 0 = γ 1 := congrArg Subtype.val (e.symm.injective he)
  simpa only [Path.source, Path.target] using heq

/-- A path between vertices in the original space gives a path in the graph. -/
theorem pathless_seed [TotallyPathDisconnectedSpace (PathlessGraph S)] :
    TotallyPathDisconnectedSpace X :=
  TotallyPathDisconnectedSpace.of_injective (isClosedEmbedding_v (S := S)).injective continuous_v

private theorem dispersion_pull {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : Continuous f) (hi : Function.Injective f)
    (h : HasCountableDispersionSet Z) : HasCountableDispersionSet Y := by
  obtain ⟨D,hD,hT⟩ := h.exists_set
  exact ⟨f ⁻¹' D,hD.preimage hi,isTotallyDisconnected_of_image hf.continuousOn hi
    (fun A ha ↦ hT A (ha.trans (image_subset_iff.mpr fun _ h ↦ h)))⟩

/-- A countable dispersion set restricts to the vertices. -/
theorem dispersion_seed [HasCountableDispersionSet (PathlessGraph S)] :
    HasCountableDispersionSet X :=
  dispersion_pull continuous_v (isClosedEmbedding_v (S := S)).injective inferInstance

private theorem edge_entire_closed [T1Space X] (i : DenseGraphEdge S) :
    IsClosed (range (edge i) ∪ {v i.a.val, v i.b.val}) := by
  apply isOpen_compl_iff.mp
  refine ⟨fun j ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases h : i = j
    · subst j; simp only [preimage, union_insert, union_singleton, mem_compl_iff, mem_insert_iff,
        reduceCtorEq, mem_range, edge.injEq, true_and, exists_eq, or_true, not_true_eq_false,
        ofPred_false, isOpen_empty]
    · simp only [preimage, union_insert, union_singleton, mem_compl_iff, mem_insert_iff,
        reduceCtorEq, mem_range, edge.injEq, h, false_and, exists_false, or_self,
        not_false_eq_true, ofPred_true, isOpen_univ]
  · have h : x ∈ ({i.a.val,i.b.val} : Set X)ᶜ := by simpa only [mem_compl_iff, mem_insert_iff,
      mem_singleton_iff, not_or, union_insert, union_singleton, v.injEq, mem_range, reduceCtorEq,
      exists_false, or_false] using hx
    refine ⟨_,(Set.finite_singleton _ |>.insert _).isClosed.isOpen_compl.mem_nhds h,
      _,univ_mem,_,univ_mem,?_⟩
    rintro (y|⟨j,t⟩)
    · simp only [tube, mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or, ne_eq, mem_univ,
        and_true, mem_ofPred_eq, union_insert, union_singleton, v.injEq, mem_range, reduceCtorEq,
        exists_false, or_false, imp_self]
    rintro ht (⟨z,e⟩|he)
    · obtain rfl := (edge.inj e).1
      rcases ht with ⟨h,_⟩|⟨h,_⟩|⟨h,_⟩ <;> simp at h
    · simp only [mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self] at he

instance [T1Space X] [Countable S] [HasCountableDispersionSet X] :
    HasCountableDispersionSet (PathlessGraph S) := by
  obtain ⟨D,hD,hT⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨F,hF,hG⟩ := (dispersion_pull (Y := B) continuous_subtypeVal
    Subtype.val_injective SineContinuumNetwork.hasCountableDispersionSet).exists_set
  let Q := ⋃ i : DenseGraphEdge S, edge i '' F
  have hS : S.Countable := Set.countable_coe_iff.mp inferInstance
  refine ⟨v '' (D ∪ S) ∪ Q, ((hD.union hS).image _).union (countable_iUnion fun i ↦
    hF.image _), ?_⟩
  intro A hA hp
  by_cases h : A ⊆ range v
  · have he := image_preimage_eq_of_subset h
    have hpc : IsPreconnected (v ⁻¹' A) :=
      isClosedEmbedding_v.isInducing.isPreconnected_image.mp (he.symm ▸ hp)
    have hs := hT _ (show v ⁻¹' A ⊆ Dᶜ from fun x hx hxd ↦
      hA hx (Or.inl (mem_image_of_mem _ (Or.inl hxd)))) hpc
    exact he ▸ hs.image _
  obtain ⟨z,hz,hne⟩ := not_subset.mp h
  cases z with
  | v x => exact (hne (mem_range_self x)).elim
  | edge i t =>
    have hs : A ⊆ range (edge i) := by
      refine hp.subset_left_of_subset_union (isOpenEmbedding_edge i).isOpen_range
        (edge_entire_closed i).isOpen_compl (disjoint_compl_right.mono_left subset_union_left)
        ?_ ⟨_,hz,mem_range_self t⟩
      intro y hy
      by_cases he : y ∈ range (edge i)
      · exact Or.inl he
      refine Or.inr fun h ↦ ?_
      rcases h.resolve_left he with rfl|h
      · exact hA hy (Or.inl (mem_image_of_mem _ (Or.inr i.a.property)))
      · rw [mem_singleton_iff] at h
        subst y
        exact hA hy (Or.inl (mem_image_of_mem _ (Or.inr i.b.property)))
    have he := image_preimage_eq_of_subset hs
    have hc := (isOpenEmbedding_edge i).isInducing.isPreconnected_image.mp (he.symm ▸ hp)
    have ht := hG _ (show edge i ⁻¹' A ⊆ Fᶜ from fun x hx hxd ↦
      hA hx (Or.inr (mem_iUnion.mpr ⟨i,mem_image_of_mem _ hxd⟩))) hc
    exact he ▸ ht.image _

/-- Parallel edges prevent compact neighbourhoods at selected vertices. -/
theorem not_weaklyLocallyCompact [T1Space X] [Nontrivial S] :
    ¬ WeaklyLocallyCompactSpace (PathlessGraph S) := by
  intro h
  obtain ⟨a,b,hab⟩ := exists_pair_ne S
  obtain ⟨K,hK,hv⟩ := exists_compact_mem_nhds (v (S := S) a.val)
  obtain ⟨U,hU,P,hP,Q,_,k⟩ := tube_basis hv
  have ha := mem_of_mem_nhds hU
  let i : ℕ → DenseGraphEdge S := fun n ↦ ⟨a,b,hab,n⟩
  obtain ⟨t,ht⟩ := near_end hP
  let f : ℕ → PathlessGraph S := fun n ↦ edge (i n) t
  have hinj : Function.Injective f := fun _ _ h ↦
    congrArg DenseGraphEdge.index (edge.inj h).1
  have hsub : range f ⊆ K := range_subset_iff.mpr fun n ↦
    k (show edge (i n) t ∈ tube S U P Q from Or.inr (Or.inl ⟨ha,ht⟩))
  have hc : IsClosed (range f) := by
    refine isOpen_compl_iff.mp ⟨fun j ↦ ?_, ?_⟩
    · rw [preimage_compl,isOpen_compl_iff]
      by_cases hj : j ∈ range i
      · obtain ⟨n,rfl⟩ := hj
        have he : edge (i n) ⁻¹' range f = {t} := by
          ext s
          exact ⟨fun ⟨m,h⟩ ↦ (edge.inj h).2.symm, fun e ↦
            ⟨n,congrArg (edge (i n)) (show s = t from e).symm⟩⟩
        rw [he]
        exact isClosed_singleton
      · have he : edge j ⁻¹' range f = ∅ := eq_empty_of_forall_notMem fun s ⟨m,h⟩ ↦
          hj ⟨m,(edge.inj h).1⟩
        rw [he]
        exact isClosed_empty
    · intro x _
      obtain ⟨V,hV,hx,hn⟩ : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ¬(a.val ∈ V ∧ b.val ∈ V) := by
        by_cases hxa : x = a.val
        · exact ⟨{b.val}ᶜ,isOpen_compl_singleton,hxa ▸
            (show a.val ≠ b.val from fun e ↦ hab (Subtype.ext e)),fun h ↦ h.2 rfl⟩
        · exact ⟨{a.val}ᶜ,isOpen_compl_singleton,hxa,fun h ↦ h.1 rfl⟩
      refine ⟨V,hV.mem_nhds hx,_,isOpen_ne.mem_nhds t.property.1.symm,
        _,isOpen_ne.mem_nhds t.property.2.symm,?_⟩
      rintro _ hz ⟨m,rfl⟩
      rcases hz with h | ⟨_,h⟩ | ⟨_,h⟩
      · exact hn h
      · exact h rfl
      · exact h rfl
  have hd : IsDiscrete (range f) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨n,rfl⟩
    refine ⟨range (edge (i n)),(isOpenEmbedding_edge _).isOpen_range,?_⟩
    apply Subset.antisymm
    · rintro _ ⟨hz,m,rfl⟩
      obtain ⟨s,hs⟩ := hz
      have e : n = m := congrArg DenseGraphEdge.index (edge.inj hs).1
      rw [e]
      exact mem_singleton _
    · exact singleton_subset_iff.mpr ⟨mem_range_self _,mem_range_self _⟩
  exact (infinite_range_of_injective hinj) ((hK.of_isClosed_subset hc hsub).finite hd)

open Cardinal hiding univ

private theorem edge_card : #B = 𝔠 := by
  have hc : #E = 𝔠 := by
    refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
    have h : Icc (0 : ℝ) (dist p q) ⊆ range (dist p) :=
      (isPreconnected_range (continuous_const.dist continuous_id)).Icc_subset
        ⟨p,dist_self p⟩ ⟨q,rfl⟩
    exact (mk_Icc_real (dist_pos.mpr ends)).symm.le.trans
      ((mk_le_mk_of_subset h).trans mk_range_le)
  change #({z : E | z ≠ p ∧ z ≠ q} : Set E) = 𝔠
  rw [show {z : E | z ≠ p ∧ z ≠ q} = univ \ ({p,q} : Set E) by ext; simp]
  have hi : (univ : Set E).Infinite :=
    aleph0_le_mk_set.mp (by rw [mk_univ,hc]; exact aleph0_le_continuum)
  rw [mk_sdiff_eq_left_of_finite hi ((finite_singleton _).insert _),mk_univ,hc]

omit [TopologicalSpace X] in
/-- A countable nontrivial choice of endpoints contributes continuum many points. -/
theorem cardinality [Countable S] [Nontrivial S] :
    #(PathlessGraph S) = max #X 𝔠 := by
  let f : PathlessGraph S → X ⊕ (DenseGraphEdge S × B)
    | v x => Sum.inl x
    | edge i t => Sum.inr (i,t)
  have hf : Function.Injective f := by
    intro x y
    cases x <;> cases y <;> simp [f]
  apply le_antisymm
  · have h : #(DenseGraphEdge S) ≤ ℵ₀ := mk_le_aleph0
    calc #(PathlessGraph S) ≤ #(X ⊕ (DenseGraphEdge S × B)) := mk_le_of_injective hf
      _ = #X + #(DenseGraphEdge S) * 𝔠 := by simp only [mk_sum, lift_eq_id, id_eq, mk_prod,
          lift_uzero, edge_card, lift_continuum]
      _ ≤ #X + ℵ₀ * 𝔠 := add_le_add le_rfl (mul_le_mul' h le_rfl)
      _ = max #X 𝔠 := by
        rw [mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero,
          add_eq_max' aleph0_le_continuum]
  · refine max_le (mk_le_of_injective (f := v) fun _ _ h ↦ v.inj h) ?_
    obtain ⟨a,b,h⟩ := exists_pair_ne S
    let i : DenseGraphEdge S := ⟨a,b,h,0⟩
    have hi : Function.Injective (edge i) := fun _ _ h ↦ (edge.inj h).2
    simpa only [ge_iff_le, edge_card, lift_continuum,
        lift_uzero] using lift_mk_le_lift_mk_of_injective hi


end PathlessGraph
end TopologyByExample
