/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.BooleanIncidenceFactor
public import TopologyByExample.Theorems.LeafBundle013
public import TopologyByExample.Theorems.LeafBundle014
public import TopologyByExample.Theorems.LeafBundle015
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.TinyBundle031
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.LeafBundle021

/-!
# A graph on a dense subset

Join each pair of distinct points of a dense set by countably many open edges.
Neighbourhoods over a set of vertices contain all internal edges and uniform tails
on external edges.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
namespace TopologyByExample
universe u
variable {X : Type u}

/-- Parallel edges joining distinct points of the chosen set. -/
structure DenseGraphEdge (S : Set X) where
  /-- Source. -/
  a : S
  /-- Target. -/
  b : S
  /-- Ends are different. -/
  ne : a ≠ b
  /-- Index among parallel edges. -/
  index : ℕ

/-- The graph with vertex set X and edges between distinct points of S. -/
inductive DenseGraph (S : Set X)
  | v (x : X)
  | edge (i : DenseGraphEdge S) (t : ℝ)

namespace DenseGraph
variable {S : Set X}

/-- A tube over a set of vertices. -/
def tube (S : Set X) (U : Set X) (r : ℝ) : Set (DenseGraph S) := Set.ofPred fun
  | v x => x ∈ U
  | edge i t => (i.a.val ∈ U ∧ i.b.val ∈ U) ∨
    (i.a.val ∈ U ∧ t < -r) ∨ (i.b.val ∈ U ∧ r < t)

theorem tube_mono {U V : Set X} {r s : ℝ} (h : U ⊆ V) (k : s ≤ r) :
    tube S U r ⊆ tube S V s := by
  intro y; cases y with
  | v x => exact fun hx ↦ h hx
  | edge i t =>
    intro ht
    rcases ht with ⟨ha,hb⟩ | ⟨ha,ht⟩ | ⟨hb,ht⟩
    · exact Or.inl ⟨h ha,h hb⟩
    · exact Or.inr (Or.inl ⟨h ha, lt_of_lt_of_le ht (neg_le_neg k)⟩)
    · exact Or.inr (Or.inr ⟨h hb, lt_of_le_of_lt k ht⟩)

variable [TopologicalSpace X]

instance : TopologicalSpace (DenseGraph S) where
  IsOpen W := (∀ i, IsOpen (edge i ⁻¹' W)) ∧ ∀ x, v x ∈ W →
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ r : ℝ, 0 < r ∧ tube S U r ⊆ W
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦
    ⟨univ, isOpen_univ, trivial, 1, one_pos, subset_univ _⟩⟩
  isOpen_inter W Z hW hZ := by
    refine ⟨fun i ↦ (hW.1 i).inter (hZ.1 i), fun x hx ↦ ?_⟩
    obtain ⟨U,hU,hxU,r,hr,h⟩ := hW.2 x hx.1
    obtain ⟨V,hV,hxV,s,_,k⟩ := hZ.2 x hx.2
    exact ⟨U ∩ V, hU.inter hV, ⟨hxU,hxV⟩, max r s, hr.trans_le (le_max_left _ _),
      subset_inter ((tube_mono inter_subset_left (le_max_left _ _)).trans h)
        ((tube_mono inter_subset_right (le_max_right _ _)).trans k)⟩
  isOpen_sUnion C h := by
    refine ⟨fun i ↦ ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (h W hW).1 i
    · obtain ⟨W,hW,hxW⟩ := hx
      obtain ⟨U,hU,hxU,r,hr,k⟩ := (h W hW).2 x hxW
      exact ⟨U,hU,hxU,r,hr,k.trans (subset_sUnion_of_mem hW)⟩

theorem isOpen_tube {U : Set X} (h : IsOpen U) {r : ℝ} (hr : 0 < r) :
    IsOpen (tube S U r) := by
  refine ⟨fun i ↦ ?_, fun _ hx ↦ ⟨U,h,hx,r,hr,Subset.rfl⟩⟩
  change IsOpen ({_x : ℝ | i.a.val ∈ U ∧ i.b.val ∈ U} ∪
    ({_x : ℝ | i.a.val ∈ U} ∩ Iio (-r) ∪ {_x : ℝ | i.b.val ∈ U} ∩ Ioi r))
  exact isOpen_const.union ((isOpen_const.inter isOpen_Iio).union
    (isOpen_const.inter isOpen_Ioi))

theorem tube_basis {x : X} {W : Set (DenseGraph S)} (h : W ∈ 𝓝 (v x)) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ r : ℝ, 0 < r ∧ tube S U r ⊆ W := by
  obtain ⟨V,hV,hVo,hx⟩ := mem_nhds_iff.mp h
  obtain ⟨U,hU,hxU,r,hr,k⟩ := hVo.2 x hx
  exact ⟨U,hU,hxU,r,hr,k.trans hV⟩

@[fun_prop]
theorem continuous_edge (i : DenseGraphEdge S) : Continuous (edge i) :=
  continuous_def.mpr fun _ h ↦ h.1 i

@[fun_prop]
theorem continuous_v : Continuous (v (S := S)) := by
  apply continuous_def.mpr
  intro W hW
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨U,hU,hxU,r,hr,k⟩ := hW.2 x hx
  exact ⟨U,fun _ hy ↦ k (show v _ ∈ tube S U r from hy),hU,hxU⟩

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


theorem isClosed_of_traces {F : Set (DenseGraph S)}
    (he : ∀ i, IsClosed (edge i ⁻¹' F))
    (hv : ∀ x, v x ∉ F → ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∃ r : ℝ, 0 < r ∧ tube S U r ⊆ Fᶜ) : IsClosed F :=
  isOpen_compl_iff.mp ⟨fun i ↦ (he i).isOpen_compl,hv⟩

/-- A tube with its boundary tails included. -/
def closedTube (S : Set X) (U : Set X) (r : ℝ) : Set (DenseGraph S) := Set.ofPred fun
  | v x => x ∈ U
  | edge i t => (i.a.val ∈ U ∧ i.b.val ∈ U) ∨
    (i.a.val ∈ U ∧ t ≤ -r) ∨ (i.b.val ∈ U ∧ r ≤ t)

theorem isClosed_closedTube {U : Set X} (h : IsClosed U) {r : ℝ} (hr : 0 < r) :
    IsClosed (closedTube S U r) := by
  refine isClosed_of_traces (fun i ↦ ?_) fun x hx ↦
    ⟨Uᶜ,h.isOpen_compl,hx,r,hr,?_⟩
  · change IsClosed ({_x : ℝ | i.a.val ∈ U ∧ i.b.val ∈ U} ∪
      ({_x : ℝ | i.a.val ∈ U} ∩ Iic (-r) ∪ {_x : ℝ | i.b.val ∈ U} ∩ Ici r))
    exact isClosed_const.union ((isClosed_const.inter isClosed_Iic).union
      (isClosed_const.inter isClosed_Ici))
  · intro z hz hf
    cases z with
    | v _ => exact hz hf
    | edge i t =>
      change (_ ∧ _ ∨ _ ∧ t < -r ∨ _ ∧ r < t) at hz
      change (_ ∧ _ ∨ _ ∧ t ≤ -r ∨ _ ∧ r ≤ t) at hf
      simp only [mem_compl_iff] at hz
      have hneg : -r < r := neg_lt_self hr
      grind

theorem isClosed_edge_image [T1Space X] (i : DenseGraphEdge S)
    {K : Set ℝ} (h : IsCompact K) : IsClosed (edge i '' K) := by
  refine isClosed_of_traces (fun j ↦ ?_) fun x _ ↦ ?_
  · by_cases h' : i = j
    · subst j
      rw [preimage_image_eq _ (show Function.Injective (edge i) from
        fun _ _ h ↦ (edge.inj h).2)]
      exact h.isClosed
    · have : edge j ⁻¹' (edge i '' K) = ∅ := by ext; simp [h']
      rw [this]
      exact isClosed_empty
  · obtain ⟨a,ha⟩ := h.bddBelow
    obtain ⟨b,hb⟩ := h.bddAbove
    obtain ⟨U,hU,hx,hne⟩ : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
        ¬(i.a.val ∈ U ∧ i.b.val ∈ U) := by
      by_cases hxa : x = i.a.val
      · exact ⟨{i.b.val}ᶜ,isOpen_compl_singleton,hxa ▸
          (show i.a.val ≠ i.b.val from fun e ↦ i.ne (Subtype.ext e)),fun h ↦ h.2 rfl⟩
      · exact ⟨{i.a.val}ᶜ,isOpen_compl_singleton,hxa,fun h ↦ h.1 rfl⟩
    obtain ⟨r,hr⟩ := exists_gt (max 0 (max (-a) b))
    refine ⟨U,hU,hx,r,(le_max_left _ _).trans_lt hr,?_⟩
    rintro z hz ⟨t,ht,rfl⟩
    have h₁ := ha ht
    have h₂ := hb ht
    rcases hz with h | ⟨_,h⟩ | ⟨_,h⟩
    · exact hne h
    · linarith [le_max_left (-a) b, le_max_right (0 : ℝ) (max (-a) b)]
    · linarith [le_max_right (-a) b, le_max_right (0 : ℝ) (max (-a) b)]

instance [T1Space X] : T1Space (DenseGraph S) where
  t1 z := by
    cases z with
    | v x => simpa using isClosedEmbedding_v.isClosedMap {x} isClosed_singleton
    | edge i t => simpa using isClosed_edge_image i (isCompact_singleton (x := t))

instance [T3Space X] : RegularSpace (DenseGraph S) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z W hW
  cases z with
  | v x =>
    obtain ⟨U,hU,hx,r,hr,k⟩ := tube_basis hW
    obtain ⟨V,hV,hVc,hVU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    obtain ⟨P,hP,hPo,hxP⟩ := mem_nhds_iff.mp hV
    obtain ⟨s,hs⟩ := exists_gt r
    refine ⟨closedTube S V s,?_,isClosed_closedTube hVc (hr.trans hs),?_⟩
    · refine mem_of_superset ((isOpen_tube hPo (hr.trans hs)).mem_nhds
        (show v x ∈ tube S P s from hxP)) ?_
      intro y hy
      cases y with
      | v _ => exact hP hy
      | edge i t =>
        rcases hy with ⟨ha,hb⟩ | ⟨ha,ht⟩ | ⟨hb,ht⟩
        · exact Or.inl ⟨hP ha,hP hb⟩
        · exact Or.inr (Or.inl ⟨hP ha,ht.le⟩)
        · exact Or.inr (Or.inr ⟨hP hb,ht.le⟩)
    · refine Subset.trans ?_ k
      intro y hy
      cases y with
      | v _ => exact hVU hy
      | edge i t =>
        rcases hy with ⟨ha,hb⟩ | ⟨ha,ht⟩ | ⟨hb,ht⟩
        · exact Or.inl ⟨hVU ha,hVU hb⟩
        · exact Or.inr (Or.inl ⟨hVU ha,ht.trans_lt (neg_lt_neg hs)⟩)
        · exact Or.inr (Or.inr ⟨hVU hb,hs.trans_le ht⟩)
  | edge i t =>
    obtain ⟨K,⟨hK,hKc⟩,k⟩ := (compact_basis_nhds t).mem_iff.mp
      ((continuous_edge i).continuousAt.preimage_mem_nhds hW)
    exact ⟨_,(isOpenMap_edge i).image_mem_nhds hK,isClosed_edge_image i hKc,
      image_subset_iff.mpr k⟩


theorem source_closure (i : DenseGraphEdge S) (r : ℝ) :
    v i.a.val ∈ closure (edge i '' Iio r) := by
  apply mem_closure_iff.mpr
  intro W hW hx
  obtain ⟨U,_,ha,s,_,k⟩ := tube_basis (hW.mem_nhds hx)
  obtain ⟨t,ht⟩ := exists_lt (min r (-s))
  exact ⟨edge i t,k (Or.inr (Or.inl ⟨ha,ht.trans_le (min_le_right _ _)⟩)),
    mem_image_of_mem _ (ht.trans_le (min_le_left _ _))⟩

theorem target_closure (i : DenseGraphEdge S) (r : ℝ) :
    v i.b.val ∈ closure (edge i '' Ioi r) := by
  apply mem_closure_iff.mpr
  intro W hW hx
  obtain ⟨U,_,hb,s,_,k⟩ := tube_basis (hW.mem_nhds hx)
  obtain ⟨t,ht⟩ := exists_gt (max r s)
  exact ⟨edge i t,k (Or.inr (Or.inr ⟨hb,(le_max_right _ _).trans_lt ht⟩)),
    mem_image_of_mem _ ((le_max_left _ _).trans_lt ht)⟩

private theorem extend_component {A T : Set (DenseGraph S)} {x y z : DenseGraph S}
    (hy : y ∈ connectedComponentIn T x) (h : IsPreconnected A) (k : A ⊆ T)
    (hyA : y ∈ closure A) (hz : z ∈ T) (hzA : z ∈ closure A) :
    z ∈ connectedComponentIn T x := by
  rw [connectedComponentIn_eq hy]
  have hp : IsPreconnected (T ∩ closure A) :=
    h.subset_closure (subset_inter k subset_closure) inter_subset_right
  exact hp.subset_connectedComponentIn ⟨connectedComponentIn_subset _ _ hy,hyA⟩
    inter_subset_left ⟨hz,hzA⟩

theorem isPreconnected_tube (hd : Dense S) {U : Set X} (hU : IsOpen U) (hne : U.Nonempty)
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
        (isPreconnected_Iio.image _ (continuous_edge i).continuousOn) ?_
        (source_closure i (-r)) (Or.inr (Or.inl ⟨ha,ht⟩))
        (subset_closure (mem_image_of_mem _ ht))
      rintro _ ⟨s,hs,rfl⟩
      exact Or.inr (Or.inl ⟨ha,hs⟩)
    · refine extend_component (hv i.b hb)
        (isPreconnected_Ioi.image _ (continuous_edge i).continuousOn) ?_
        (target_closure i r) (Or.inr (Or.inr ⟨hb,ht⟩))
        (subset_closure (mem_image_of_mem _ ht))
      rintro _ ⟨s,hs,rfl⟩
      exact Or.inr (Or.inr ⟨hb,hs⟩)

theorem connected [Nonempty X] (hd : Dense S) : ConnectedSpace (DenseGraph S) := by
  have h : tube S univ 1 = univ := by
    apply eq_univ_of_forall
    rintro (_ | _)
    · trivial
    · exact Or.inl ⟨trivial,trivial⟩
  have : PreconnectedSpace (DenseGraph S) :=
    ⟨h ▸ isPreconnected_tube hd isOpen_univ univ_nonempty 1⟩
  exact ⟨⟨v (Classical.arbitrary X)⟩⟩

theorem locallyConnected (hd : Dense S) : LocallyConnectedSpace (DenseGraph S) := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z W hW
  cases z with
  | v x =>
    obtain ⟨U,hU,hx,r,hr,k⟩ := tube_basis hW
    exact ⟨_,(isOpen_tube hU hr).mem_nhds hx,isPreconnected_tube hd hU ⟨x,hx⟩ r,k⟩
  | edge i t =>
    obtain ⟨V,hV,hp,k⟩ := locallyConnectedSpace_iff_connected_subsets.mp
      (inferInstance : LocallyConnectedSpace ℝ) t _
      ((continuous_edge i).continuousAt.preimage_mem_nhds hW)
    exact ⟨_,(isOpenMap_edge i).image_mem_nhds hV,
      hp.image _ (continuous_edge i).continuousOn,image_subset_iff.mpr k⟩


instance [Countable S] : Countable (DenseGraphEdge S) := by
  apply Function.Injective.countable (f := fun i : DenseGraphEdge S ↦ (i.a,i.b,i.index))
  rintro ⟨a,b,h,n⟩ ⟨a',b',h',n'⟩
  simp

omit [TopologicalSpace X] in
theorem univ_eq : (univ : Set (DenseGraph S)) =
    range v ∪ ⋃ i : DenseGraphEdge S, range (edge i) := by
  symm
  apply eq_univ_of_forall
  intro z
  cases z with
  | v x => exact Or.inl (mem_range_self x)
  | edge i t => exact Or.inr (mem_iUnion.mpr ⟨i,mem_range_self t⟩)

instance [Countable S] [SigmaCompactSpace X] : SigmaCompactSpace (DenseGraph S) := by
  rw [← isSigmaCompact_univ_iff, univ_eq]
  let f : Option (DenseGraphEdge S) → Set (DenseGraph S)
    | none => range v
    | some i => range (edge i)
  have h : IsSigmaCompact (⋃ j, f j) := isSigmaCompact_iUnion f fun
    | none => isSigmaCompact_range continuous_v
    | some i => isSigmaCompact_range (continuous_edge i)
  rwa [iUnion_option] at h

instance [Countable S] [SeparableSpace X] : SeparableSpace (DenseGraph S) := by
  rw [← isSeparable_univ_iff, univ_eq]
  exact (isSeparable_range continuous_v).union
    (isSeparable_iUnion.mpr fun i ↦ isSeparable_range (continuous_edge i))

theorem not_meagre (i : DenseGraphEdge S) : ¬ IsMeagre (univ : Set (DenseGraph S)) := by
  intro h
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty
    (IsMeagre.preimage_of_isOpenMap (continuous_edge i) (isOpenMap_edge i) h)

theorem isOpenEmbedding_edge (i : DenseGraphEdge S) : IsOpenEmbedding (edge i) :=
  .of_continuous_injective_isOpenMap (continuous_edge i) (fun _ _ h ↦ (edge.inj h).2)
    (isOpenMap_edge i)

private theorem edge_subsingleton [T1Space X] {A : Set (DenseGraph S)} (hp : IsPreconnected A)
    (i : DenseGraphEdge S) (t : ℝ) (ht : edge i t ∈ A)
    (h : ∀ q : ℚ, edge i q ∉ A) : A.Subsingleton := by
  obtain ⟨a,ha⟩ := exists_rat_lt t
  obtain ⟨b,hb⟩ := exists_rat_gt t
  have k : A ⊆ edge i '' Ioo (a : ℝ) b := by
    refine hp.subset_left_of_subset_union
      (isOpenMap_edge i _ isOpen_Ioo) (isClosed_edge_image i isCompact_Icc).isOpen_compl
      (disjoint_compl_right.mono_left (image_mono Ioo_subset_Icc_self)) ?_
      ⟨edge i t,ht,mem_image_of_mem _ ⟨ha,hb⟩⟩
    intro y hy
    by_cases hy' : y ∈ edge i '' Icc (a : ℝ) b
    · obtain ⟨z,⟨hz,hz'⟩,rfl⟩ := hy'
      exact Or.inl (mem_image_of_mem _ ⟨hz.lt_of_ne fun he ↦ h a (he.symm ▸ hy),
        hz'.lt_of_ne fun he ↦ h b (he ▸ hy)⟩)
    · exact Or.inr hy'
  have he := image_preimage_eq_of_subset (k.trans (image_subset_range _ _))
  have hc := (isOpenEmbedding_edge i).isInducing.isPreconnected_image.mp (he.symm ▸ hp)
  have hs : (edge i ⁻¹' A).Subsingleton := by
    have aux {x y : ℝ} (hx : x ∈ edge i ⁻¹' A) (hy : y ∈ edge i ⁻¹' A)
        (hxy : x < y) : False := by
      obtain ⟨q,hq,hq'⟩ := exists_rat_btwn hxy
      exact h q (hc.ordConnected.out hx hy ⟨hq.le,hq'.le⟩)
    exact fun _ hx _ hy ↦ le_antisymm (not_lt.mp (aux hy hx)) (not_lt.mp (aux hx hy))
  exact he ▸ hs.image _

instance [T1Space X] [Countable S] [HasCountableDispersionSet X] :
    HasCountableDispersionSet (DenseGraph S) := by
  obtain ⟨D,hD,hT⟩ := HasCountableDispersionSet.exists_set (X := X)
  let Q := ⋃ i : DenseGraphEdge S, range (fun q : ℚ ↦ edge i q)
  refine ⟨v '' D ∪ Q,(hD.image _).union (countable_iUnion fun i ↦ countable_range _),?_⟩
  intro A hA hp
  by_cases h : A ⊆ range v
  · have he := image_preimage_eq_of_subset h
    have hpc : IsPreconnected (v ⁻¹' A) :=
      isClosedEmbedding_v.isInducing.isPreconnected_image.mp (he.symm ▸ hp)
    have hs := hT _ (show v ⁻¹' A ⊆ Dᶜ from fun x hx hxd ↦
      hA hx (Or.inl (mem_image_of_mem _ hxd))) hpc
    exact he ▸ hs.image _
  · obtain ⟨z,hz,hne⟩ := not_subset.mp h
    cases z with
    | v x => exact (hne (mem_range_self x)).elim
    | edge i t =>
      exact edge_subsingleton hp i t hz fun q hq ↦
        hA hq (Or.inr (mem_iUnion.mpr ⟨i,mem_range_self q⟩))


theorem not_weaklyLocallyCompact [T1Space X] [Nontrivial S] :
    ¬ WeaklyLocallyCompactSpace (DenseGraph S) := by
  intro h
  obtain ⟨a,b,hab⟩ := exists_pair_ne S
  obtain ⟨K,hK,hv⟩ := exists_compact_mem_nhds (v (S := S) a.val)
  obtain ⟨U,_,ha,r,hr,k⟩ := tube_basis hv
  let i : ℕ → DenseGraphEdge S := fun n ↦ ⟨a,b,hab,n⟩
  let t := -(r+1)
  let f : ℕ → DenseGraph S := fun n ↦ edge (i n) t
  have hinj : Function.Injective f := fun _ _ h ↦
    congrArg DenseGraphEdge.index (edge.inj h).1
  have hsub : range f ⊆ K := range_subset_iff.mpr fun n ↦
    k (show edge (i n) t ∈ tube S U r from Or.inr (Or.inl ⟨ha,by unfold t; linarith⟩))
  have hc : IsClosed (range f) := by
    apply isClosed_of_traces
    · intro j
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
      refine ⟨V,hV,hx,r+1,by positivity,?_⟩
      rintro _ hz ⟨m,rfl⟩
      rcases hz with h | ⟨_,h⟩ | ⟨_,h⟩
      · exact hn h
      · exact lt_irrefl t h
      · change r+1 < -(r+1) at h
        linarith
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

instance [FirstCountableTopology X] : FirstCountableTopology (DenseGraph S) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | edge i t =>
    rw [← (isOpenEmbedding_edge i).map_nhds_eq t]
    infer_instance
  | v x =>
    obtain ⟨B,hB⟩ := (𝓝 x).exists_antitone_basis
    have hb : (𝓝 (v (S := S) x)).HasBasis (fun _ : ℕ × ℕ ↦ True)
        (fun p ↦ tube S (B p.1) (p.2 + 1)) := by
      refine ⟨fun W ↦ ⟨fun hW ↦ ?_,fun ⟨⟨m,n⟩,_,k⟩ ↦ ?_⟩⟩
      · obtain ⟨U,hU,hx,r,_,k⟩ := tube_basis hW
        obtain ⟨m,_,hm⟩ := hB.toHasBasis.mem_iff.mp (hU.mem_nhds hx)
        obtain ⟨n,hn⟩ := exists_nat_gt r
        exact ⟨(m,n),trivial,(tube_mono hm (by dsimp; linarith)).trans k⟩
      · obtain ⟨U,hU,hUo,hx⟩ := mem_nhds_iff.mp (hB.toHasBasis.mem_of_mem (i := m) trivial)
        exact mem_of_superset ((isOpen_tube hUo (by positivity : (0:ℝ) < n + 1)).mem_nhds hx)
          ((tube_mono hU le_rfl).trans k)
    exact hb.isCountablyGenerated


theorem countablyTight_seed [CountablyTightSpace (DenseGraph S)] :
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

instance [Countable S] [CountablyTightSpace X] : CountablyTightSpace (DenseGraph S) := by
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

open Cardinal
omit [TopologicalSpace X] in
theorem cardinality [Countable S] [Nontrivial S] :
    #(DenseGraph S) = max #X 𝔠 := by
  let f : DenseGraph S → X ⊕ (DenseGraphEdge S × ℝ)
    | v x => Sum.inl x
    | edge i t => Sum.inr (i,t)
  have hf : Function.Injective f := by
    intro x y
    cases x <;> cases y <;> simp [f]
  apply le_antisymm
  · have h : #(DenseGraphEdge S) ≤ ℵ₀ := mk_le_aleph0
    calc #(DenseGraph S) ≤ #(X ⊕ (DenseGraphEdge S × ℝ)) := mk_le_of_injective hf
      _ = #X + #(DenseGraphEdge S) * 𝔠 := by simp [mk_sum,mk_prod,mk_real]
      _ ≤ #X + ℵ₀ * 𝔠 := add_le_add le_rfl (mul_le_mul' h le_rfl)
      _ = max #X 𝔠 := by
        rw [mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero,
          add_eq_max' aleph0_le_continuum]
  · refine max_le (mk_le_of_injective (f := v) fun _ _ h ↦ v.inj h) ?_
    obtain ⟨a,b,h⟩ := exists_pair_ne S
    let i : DenseGraphEdge S := ⟨a,b,h,0⟩
    have hi : Function.Injective (edge i) := fun _ _ h ↦ (edge.inj h).2
    simpa [mk_real] using lift_mk_le_lift_mk_of_injective hi


theorem not_totallyPathDisconnected [Nontrivial S] :
    ¬ TotallyPathDisconnectedSpace (DenseGraph S) := by
  intro h
  obtain ⟨a,b,hne⟩ := exists_pair_ne S
  let i : DenseGraphEdge S := ⟨a,b,hne,0⟩
  exact zero_ne_one ((isOpenEmbedding_edge i).injective
    (h.eq_of_joined _ _ ((PathConnectedSpace.joined (0 : ℝ) 1).map (continuous_edge i))))

theorem secondCategory [Nontrivial S] : ¬ IsMeagre (univ : Set (DenseGraph S)) := by
  obtain ⟨a,b,hne⟩ := exists_pair_ne S
  exact not_meagre ⟨a,b,hne,0⟩

theorem sequential_seed [SequentialSpace (DenseGraph S)] : SequentialSpace X := by
  have he := isClosedEmbedding_v (S := S)
  refine ⟨fun A hA ↦ ?_⟩
  have hs : IsSeqClosed (v (S := S) '' A) := by
    intro u y hu hy
    choose g hg hk using hu
    have hmem : y ∈ range (v (S := S)) :=
      he.isClosed_range.mem_of_tendsto hy (Eventually.of_forall fun n ↦ ⟨_,hk n⟩)
    obtain ⟨x,rfl⟩ := hmem
    have ht : Tendsto g atTop (𝓝 x) :=
      he.isInducing.tendsto_nhds_iff.mpr (by simpa only [Function.comp_def,hk] using hy)
    exact ⟨x,hA hg ht,rfl⟩
  rw [← preimage_image_eq A he.injective]
  exact hs.isClosed.preimage he.continuous

/-- Choose a countable set whose sequential closure is the whole space if one exists, otherwise a
countable dense set if one exists, otherwise the whole space. -/
def selected (X : Type u) [TopologicalSpace X] : Set X := by
  classical
  exact if h : ∃ S : Set X, S.Countable ∧ seqClosure S = Set.univ then h.choose
    else if h : SeparableSpace X then (exists_countable_dense X).choose else Set.univ

/-- The chosen set is sequentially dense if some countable set is. -/
theorem seqClosure_selected (h : ∃ S : Set X, S.Countable ∧ seqClosure S = Set.univ) :
    seqClosure (selected X) = Set.univ := by
  classical
  unfold selected
  rw [dite_eq_left h]
  exact h.choose_spec.2

theorem dense_selected : Dense (selected X) := by
  classical
  by_cases h : ∃ S : Set X, S.Countable ∧ seqClosure S = Set.univ
  · intro x
    exact seqClosure_subset_closure ((seqClosure_selected h).symm ▸ mem_univ x)
  unfold selected
  rw [dite_eq_right h]
  split
  · exact (exists_countable_dense X).choose_spec.2
  · exact dense_univ

instance [SeparableSpace X] : Countable (selected X) := by
  classical
  unfold selected
  split
  · next h => exact h.choose_spec.1.to_subtype
  · exact (exists_countable_dense X).choose_spec.1.to_subtype

instance [T1Space X] [Nontrivial X] : Nontrivial (selected X) := by
  obtain ⟨x,hx⟩ := (dense_selected (X := X)).nonempty
  obtain ⟨z,hz⟩ := exists_ne x
  obtain ⟨y,hxy,hy⟩ := (dense_selected (X := X)).inter_open_nonempty {x}ᶜ
    isOpen_compl_singleton ⟨z,hz⟩
  exact ⟨⟨⟨y,hy⟩,⟨x,hx⟩,fun e ↦ hxy (congrArg Subtype.val e)⟩⟩

/-- Attach edges over the selected dense set. -/
abbrev onDense (X : Type u) [TopologicalSpace X] := DenseGraph (selected X)

instance [Nonempty X] : ConnectedSpace (onDense X) := connected dense_selected

instance : LocallyConnectedSpace (onDense X) := locallyConnected dense_selected

end DenseGraph
end TopologyByExample
