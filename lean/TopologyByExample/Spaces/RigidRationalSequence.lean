/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Topology.DenseEmbedding

/-!
# A rigid zero-dimensional space over the rational sequence space

Partition the countable rigid tree into clopen sets indexed by the rationals. Replace
each isolated rational in the rational sequence space by the corresponding clopen set.
The tree is the dense open subspace of points at which all convergent sequences are
eventually constant. Every homeomorphism therefore preserves the tree and fixes it
pointwise. A closed copy of the rational sequence space obstructs normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.RigidRationalSequence

open RigidTreeLayer (X)
open RationalSequence (irrationals toReal)

/-- Read the final coordinate of the first row-zero letter, or zero if there is none. -/
def label : Kannan.Node → ℕ
  | [] => 0
  | d :: x => if d.1 = 0 then d.2.2.2 else label x

/-- The rational assigned to a node. -/
def rational (x : X) : RationalSequence := toReal.symm (Kannan.reindex ℕ ℚ (label x) : ℝ)

/-- Each node projects to an isolated point. -/
theorem rational_not_irrational (x : X) : ¬Irrational (toReal (rational x)) :=
  Rat.not_irrational _

/-- Every set of labels gives an open union of fibers. -/
theorem isOpen_preimage_rational (V : Set RationalSequence) : IsOpen (rational ⁻¹' V) := by
  apply RigidTreeLayer.isOpen_iff_treeOpen.mpr
  intro x hx
  filter_upwards [Kannan.late 0 x 0] with d hd
  have he : label (d :: x) = label x := by simp [label, hd.ne']
  change toReal.symm (Kannan.reindex ℕ ℚ (label (d :: x)) : ℝ) ∈ V
  rwa [he]

/-- Nodes of the tree and one further point over each irrational. -/
inductive Space
  /-- A point of the dense open tree. -/
  | tree (x : X)
  /-- A point over an irrational. -/
  | point (a : irrationals)

open Space

/-- Projection onto the rational sequence space. -/
def proj : Space → RationalSequence
  | tree x => rational x
  | point a => a.val

/-- Each rational has a one-letter preimage. -/
theorem surjective_proj : Function.Surjective proj := by
  intro y
  by_cases hy : Irrational (toReal y)
  · exact ⟨point ⟨y, hy⟩, rfl⟩
  obtain ⟨q, hq⟩ := not_not.mp hy
  obtain ⟨n, rfl⟩ := (Kannan.reindex ℕ ℚ).surjective q
  exact ⟨tree [(0, 0, (∅, ∅), n)], hq⟩

/-- Irrational fibers are singletons. -/
theorem eq_point_of_proj_eq {z : Space} {a : irrationals} (h : proj z = a.val) :
    z = point a := by
  cases z with
  | tree x =>
    change rational x = a.val at h
    exact (rational_not_irrational x (h.symm ▸ a.property)).elim
  | point b => exact congrArg point (Subtype.ext h)

/-- Openness on the tree together with full inverse images of neighborhoods at irrationals. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (tree ⁻¹' U) ∧
    ∀ a, point a ∈ U → ∃ V : Set RationalSequence, IsOpen V ∧ a.val ∈ V ∧ proj ⁻¹' V ⊆ U
  isOpen_univ := ⟨isOpen_univ, fun a _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun a ha ↦ ?_⟩
    obtain ⟨B, hb, hab, hbu⟩ := hU.2 a ha.1
    obtain ⟨C, hc, hac, hcv⟩ := hV.2 a ha.2
    exact ⟨B ∩ C, hb.inter hc, ⟨hab, hac⟩, inter_subset_inter hbu hcv⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hS U hu).1
    · rintro a ⟨U, hu, ha⟩
      obtain ⟨V, hv, hav, hsub⟩ := (hS U hu).2 a ha
      exact ⟨V, hv, hav, hsub.trans (subset_sUnion_of_mem hu)⟩

/-- The defining criterion for openness. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔ IsOpen (tree ⁻¹' U) ∧
    ∀ a, point a ∈ U → ∃ V : Set RationalSequence, IsOpen V ∧ a.val ∈ V ∧ proj ⁻¹' V ⊆ U :=
  Iff.rfl

/-- The original tree embeds as an open subspace. -/
theorem openEmbedding_tree : IsOpenEmbedding tree := by
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap
  · exact continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1
  · exact fun _ _ h ↦ tree.inj h
  · intro U hu
    apply isOpen_iff.mpr
    rw [preimage_image_eq _ (show Function.Injective tree from fun _ _ h ↦ tree.inj h)]
    exact ⟨hu, by simp⟩

/-- The projection is continuous. -/
theorem continuous_proj : Continuous proj := by
  apply continuous_def.mpr
  intro V hv
  exact isOpen_iff.mpr ⟨isOpen_preimage_rational V, fun a ha ↦ ⟨V, hv, ha, Subset.rfl⟩⟩

/-- Points are closed, using the tree on rational fibers and the projection elsewhere. -/
instance t1Space : T1Space Space := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  constructor
  · cases z with
    | tree x =>
      rw [preimage_compl, show tree ⁻¹' {tree x} = {x} by ext; simp]
      exact isClosed_singleton.isOpen_compl
    | point a =>
      rw [preimage_compl, show tree ⁻¹' {point a} = ∅ by ext; simp]
      exact isClosed_empty.isOpen_compl
  · intro a ha
    exact ⟨{proj z}ᶜ, isClosed_singleton.isOpen_compl,
      fun h ↦ ha (eq_point_of_proj_eq (Eq.symm h)).symm, fun y hy e ↦ hy (congrArg proj e)⟩

/-- Clopen sets inside a single rational fiber remain clopen in the extension. -/
theorem isClopen_image_tree {C : Set X} (hc : IsClopen C) {x : X}
    (hcx : C ⊆ rational ⁻¹' {rational x}) : IsClopen (tree '' C) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, ?_⟩), openEmbedding_tree.isOpenMap C hc.isOpen⟩
  · rw [preimage_compl, preimage_image_eq _ openEmbedding_tree.injective]
    exact hc.isClosed.isOpen_compl
  intro a _
  refine ⟨{rational x}ᶜ, isClosed_singleton.isOpen_compl, ?_, ?_⟩
  · intro h
    exact rational_not_irrational x ((show a.val = rational x from h) ▸ a.property)
  · rintro _ hy ⟨z, hz, rfl⟩
    exact hy (hcx hz)

/-- At irrational points pull back a clopen basis. At tree nodes shrink inside the fiber. -/
instance zeroDimensional : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  intro z U hz hu
  cases z with
  | tree x =>
    obtain ⟨C, hc, hx, hsub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (show x ∈ tree ⁻¹' U ∩ rational ⁻¹' {rational x} from ⟨hz, rfl⟩)
      ((isOpen_iff.mp hu).1.inter (isOpen_preimage_rational _))
    exact ⟨tree '' C, isClopen_image_tree hc (hsub.trans inter_subset_right),
      mem_image_of_mem tree hx, image_subset_iff.mpr (hsub.trans inter_subset_left)⟩
  | point a =>
    obtain ⟨V, hv, ha, hsub⟩ := (isOpen_iff.mp hu).2 a hz
    obtain ⟨n, _, hn⟩ := (RationalSequence.hasBasis_nhds a.val).mem_iff.mp (hv.mem_nhds ha)
    exact ⟨_, (RationalSequence.isClopen_basicNhd a.val n).preimage continuous_proj,
      RationalSequence.mem_basicNhd_self _ _, (preimage_mono hn).trans hsub⟩

/-- Clopen neighborhoods distinguish distinct points. -/
theorem totallySeparated : TotallySeparatedSpace Space := inferInstance

/-- Choose one representative of each fiber. -/
def liftPoint : RationalSequence → Space := Function.surjInv surjective_proj

/-- Projection takes each representative to its index. -/
theorem proj_liftPoint (y : RationalSequence) : proj (liftPoint y) = y :=
  Function.surjInv_eq surjective_proj y

/-- Over an irrational the choice of representative is forced. -/
theorem liftPoint_eq_point (a : irrationals) : liftPoint a.val = point a :=
  eq_point_of_proj_eq (proj_liftPoint a.val)

/-- Every neighborhood of a representative over an irrational contains the lifts
of a neighborhood in the rational sequence space. -/
theorem continuous_liftPoint : Continuous liftPoint := by
  apply continuous_def.mpr
  intro U hu
  rw [isOpen_iff_mem_nhds]
  intro y hy
  by_cases h : Irrational (toReal y)
  · let a : irrationals := ⟨y, h⟩
    have hp : point a ∈ U := liftPoint_eq_point a ▸ (show liftPoint a.val ∈ U from hy)
    obtain ⟨V, hv, ha, hsub⟩ := (isOpen_iff.mp hu).2 a hp
    exact mem_of_superset (hv.mem_nhds ha) fun z hz ↦
      hsub (show proj (liftPoint z) ∈ V by rwa [proj_liftPoint])
  rw [RationalSequence.nhds_of_not_irrational h]
  exact hy

/-- The representatives form a retract, hence a closed copy of the rational sequence space. -/
theorem closedEmbedding_liftPoint : IsClosedEmbedding liftPoint :=
  Function.LeftInverse.isClosedEmbedding proj_liftPoint continuous_proj continuous_liftPoint

/-- A closed subspace already fails normality. -/
theorem not_normal : ¬NormalSpace Space :=
  fun _ ↦ RationalSequence.not_normalSpace closedEmbedding_liftPoint.normalSpace

/-- The rational sequence space is a non-Lindelöf continuous image. -/
theorem not_lindelof : ¬LindelofSpace Space := fun _ ↦
  RationalSequence.not_lindelofSpace (.of_continuous_surjective continuous_proj surjective_proj)

/-- The irrational representatives form an uncountable discrete subspace. -/
theorem not_hereditarilySeparable : ¬HereditarilySeparableSpace Space := by
  intro h
  have : CountableSpread Space := countableSpread_of_hereditarilySeparable
  have : CountableSpread RationalSequence :=
    countableSpread_of_embedding closedEmbedding_liftPoint.isEmbedding
  exact RationalSequence.not_countable_irrationals
    (CountableSpread.out _ RationalSequence.isDiscrete_irrationals)

/-- Each irrational representative is approached by a sequence of tree nodes. -/
theorem point_limit (a : irrationals) :
    ∃ u : ℕ → Space, Tendsto u atTop (𝓝 (point a)) ∧ ∀ n, u n ∈ range tree := by
  refine ⟨liftPoint ∘ RationalSequence.seq a.val, ?_, ?_⟩
  · rw [← liftPoint_eq_point]
    exact (continuous_liftPoint.tendsto a.val).comp (RationalSequence.tendsto_seq a.val)
  · intro n
    have he := proj_liftPoint (RationalSequence.seq a.val n)
    change liftPoint (RationalSequence.seq a.val n) ∈ range tree
    cases h : liftPoint (RationalSequence.seq a.val n) with
    | tree x => exact mem_range_self x
    | point b =>
      rw [h] at he
      change b.val = _ at he
      exact (RationalSequence.not_irrational_seq a.val n (he ▸ b.property)).elim

/-- The tree is dense. -/
theorem denseRange_tree : DenseRange tree := by
  rintro (x | a)
  · exact subset_closure (mem_range_self x)
  obtain ⟨u, hu, hmem⟩ := point_limit a
  exact mem_closure_of_tendsto hu (Eventually.of_forall hmem)

/-- The tree is countable and dense. -/
instance separable : SeparableSpace Space := .of_denseRange tree denseRange_tree

private def readTree : Space → X
  | tree x => x
  | point _ => []

/-- At tree nodes all convergent sequences eventually equal their limit. -/
theorem eventually_eq_tree {u : ℕ → Space} {x : X} (hu : Tendsto u atTop (𝓝 (tree x))) :
    ∀ᶠ n in atTop, u n = tree x := by
  have hc : ContinuousAt readTree (tree x) :=
    openEmbedding_tree.continuousAt_iff.mp (show ContinuousAt (readTree ∘ tree) x from
      continuousAt_id)
  have he :=
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto (readTree ∘ u) x (hc.tendsto.comp hu)
  filter_upwards [he, hu.eventually (openEmbedding_tree.isOpen_range.mem_nhds
      (mem_range_self x))] with n hn hmem
  obtain ⟨y, hy⟩ := hmem
  change readTree (u n) = x at hn
  rw [← hy] at hn ⊢
  exact congrArg tree hn

/-- Homeomorphisms preserve the tree because an irrational point is approached by
a sequence avoiding it. -/
theorem map_tree_mem (h : Space ≃ₜ Space) (x : X) : h (tree x) ∈ range tree := by
  cases he : h (tree x) with
  | tree y => exact mem_range_self y
  | point a =>
    obtain ⟨u, hu, hmem⟩ := point_limit a
    rw [← he] at hu
    have ht := (h.symm.continuous.tendsto _).comp hu
    rw [h.symm_apply_apply] at ht
    obtain ⟨n, hn⟩ := (eventually_eq_tree ht).exists
    obtain ⟨y, hy⟩ := hmem n
    exact absurd (hy.trans ((h.symm_apply_eq.mp hn).trans he)) (by simp)

/-- A homeomorphism fixes the dense tree pointwise, hence is the identity. -/
instance rigid : RigidSpace Space := by
  constructor
  intro h
  choose f hf using map_tree_mem h
  have he : tree ∘ f = h ∘ tree := funext hf
  have hc : Continuous f := openEmbedding_tree.isInducing.continuous_iff.mpr
    (he.symm ▸ h.continuous.comp openEmbedding_tree.continuous)
  have hi : Function.Injective f := by
    intro x y hxy
    exact openEmbedding_tree.injective (h.injective
      ((hf x).symm.trans ((congrArg tree hxy).trans (hf y))))
  have heq : (h : Space → Space) = id :=
    denseRange_tree.equalizer h.continuous continuous_id (funext fun x ↦
      (hf x).symm.trans (congrArg tree (RigidTreeLayer.apply_eq_self hc hi x)))
  exact Homeomorph.ext fun x ↦ congrFun heq x

/-- There is a surjection onto the infinite rational sequence space. -/
instance infinite : Infinite Space := Infinite.of_surjective proj surjective_proj

open Cardinal in
/-- Adding a countable tree to the set of irrationals preserves its cardinality. -/
theorem cardinality : #Space = 𝔠 := by
  let e : Space ≃ X ⊕ irrationals :=
    { toFun := fun z ↦ match z with
      | tree x => .inl x
      | point a => .inr a
      invFun := Sum.elim tree point
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  rw [mk_congr e, mk_sum, lift_id, lift_id, RationalSequence.cardinal_irrationals]
  exact add_eq_right aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum)

/-- The complement of a singleton tree node is sequentially closed but not closed. -/
theorem not_sequential : ¬SequentialSpace Space := by
  intro h
  let x : X := []
  have hs : IsSeqClosed ({tree x}ᶜ : Set Space) := by
    intro u z hu hz he
    rw [show z = tree x from he] at hz
    obtain ⟨n, hn⟩ := (eventually_eq_tree hz).exists
    exact hu n hn
  have ho := (isOpen_compl_iff.mpr hs.isClosed).preimage openEmbedding_tree.continuous
  rw [compl_compl, show tree ⁻¹' {tree x} = {x} by ext; simp] at ho
  exact RigidTreeLayer.not_isOpen_singleton x ho

/-- The space is not first countable, since first countability implies sequentiality. -/
theorem not_firstCountable : ¬FirstCountableTopology Space :=
  fun _ ↦ not_sequential inferInstance

/-- At an irrational point a sequence of tree nodes has a nontrivial limit. -/
instance hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  by_contra h
  have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h
  obtain ⟨a, ha⟩ := (show irrationals.Infinite from fun hf ↦
    RationalSequence.not_countable_irrationals hf.countable).nonempty
  obtain ⟨u, hu, hm⟩ := point_limit ⟨a, ha⟩
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u _ hu).exists
  obtain ⟨x, hx⟩ := hm n
  exact absurd (hx.trans hn) (by simp)

/-- The tree is meagre and its complement is nowhere dense. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  have ht : IsMeagre (range tree) := by
    rw [← image_univ]
    exact openEmbedding_tree.isInducing.isMeagre_image RigidTreeLayer.meagre
  have hc := (isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨openEmbedding_tree.isOpen_range, denseRange_tree⟩).2
  simpa using ht.union hc.isMeagre

/-- The closed copy of the rational sequence space rules out countable paracompactness. -/
theorem not_countablyParacompact : ¬CountablyParacompactSpace Space := fun _ ↦
  RationalSequence.not_countablyParacompactSpace closedEmbedding_liftPoint.countablyParacompactSpace

/-- The space is separable, so metacompactness would imply the Lindelöf property. -/
theorem not_metacompact : ¬MetacompactSpace Space :=
  fun _ ↦ not_lindelof lindelofSpace_of_separableSpace_of_metacompactSpace

/-- The rational sequence space is a continuous image that fails pseudocompactness. -/
theorem not_pseudocompact : ¬PseudocompactSpace Space := fun _ ↦
  RationalSequence.not_pseudocompactSpace (.of_surjective continuous_proj surjective_proj)

end TopologyByExample.RigidRationalSequence
