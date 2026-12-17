/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidTreeRefinement

/-!
# Closed embeddings in rigid separable spaces

Attach a dense open copy of the countable rigid tree layer to a separable space.
A clopen partition of the layer supplies countably many approximations to each term
of a dense sequence. At the old points keep the neighborhoods from the original
space and include all sufficiently late approximations to the terms in them.

Every self-homeomorphism fixes the intersection of the tree with its inverse image
by the ultrafilter projection argument. In the Hausdorff case density gives rigidity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.RigidTreeAttachment

open Kannan

/-- The countable rigid layer. -/
abbrev Tree := RigidTreeLayer.X

/-- A dense open copy of the tree forces rigidity in any Hausdorff space. -/
theorem rigid_of_dense_tree {Y : Type} [TopologicalSpace Y] [T2Space Y] {i : Tree → Y}
    (hi : IsOpenEmbedding i) (hd : DenseRange i) : RigidSpace Y := by
  classical
  constructor
  intro h
  have dense : Dense (range i) := hd
  suffices he : (h : Y → Y) = id from Homeomorph.ext fun x ↦ congrFun he x
  apply Continuous.ext_on
    (dense.inter_of_isOpen_left (dense.preimage h.isOpenMap) hi.isOpen_range)
    h.continuous continuous_id
  rintro _ ⟨⟨x, rfl⟩, y, hy⟩
  change i y = h (i x) at hy
  let f : D → Y := fun d ↦ h (i (d :: x))
  let g := invFun i ∘ f
  have ht : Tendsto f (u 0 x : Filter D) (𝓝 (i y)) := by
    rw [hy]
    have he : IsInducing RigidTreeLayer.incl := ⟨rfl⟩
    have hc : Tendsto (fun d ↦ show Tree from d :: x) (u 0 x : Filter D) (𝓝 x) :=
      he.tendsto_nhds_iff.mpr (child_tendsto 0 x)
    exact ((h.continuous.comp hi.continuous).tendsto x).comp hc
  have hgf : (i ∘ g) =ᶠ[(u 0 x : Filter D)] f := by
    filter_upwards [ht.eventually (hi.isOpen_range.eventually_mem (mem_range_self y))]
      with d hd'
    exact invFun_eq hd'
  have hxy : x = y := by
    apply RigidTreeRefinement.eq_of_tendsto (hi.tendsto_nhds_iff.mpr (ht.congr' hgf.symm))
    filter_upwards [hgf] with d he
    intro ha
    change i (g d) = h (i (d :: x)) at he
    rw [ha, hy] at he
    have e : x = d :: x := hi.injective (h.injective he)
    exact Nat.succ_ne_self (List.length x) (congrArg List.length e.symm)
  exact hy.symm.trans (congrArg i hxy.symm)

/-- The first coordinate chooses a term of the dense sequence and the second a stage. -/
def label : Tree → ℕ × ℕ
  | [] => (0, 0)
  | d :: x => if d.1 = 0 then (d.2.2.2, d.2.2.1.1.card) else label x

/-- Every term and stage occurs. -/
theorem label_surjective : Surjective label := by
  rintro ⟨n, k⟩
  exact ⟨[(0, 0, (Finset.range k, ∅), n)], by simp [label]⟩

private theorem label_open (P : ℕ × ℕ → Prop) : IsOpen {x | P (label x)} := by
  apply RigidTreeLayer.isOpen_iff_treeOpen.mpr
  intro x hx
  filter_upwards [late 0 x 0] with d hd
  change P (label (d :: x))
  rw [show label (d :: x) = label x by simp [label, hd.ne']]
  exact hx

/-- The space obtained by adding the tree to a separable space. -/
inductive Space (Z : Type)
  /-- A point of the closed retract. -/
  | base (z : Z)
  /-- A point of the dense open layer. -/
  | tree (t : Tree)

open Space

variable {Z : Type} [TopologicalSpace Z] [SeparableSpace Z] [Nonempty Z]

/-- Retraction onto the base space. -/
def proj : Space Z → Z
  | base z => z
  | tree t => denseSeq Z (label t).1

/-- Points of the base and the approximations at stages at least n. -/
def tailSet (Z : Type) (n : ℕ) : Set (Space Z) :=
  {x | match x with
    | base _ => True
    | tree t => n ≤ (label t).2}

instance : TopologicalSpace (Space Z) where
  IsOpen S := IsOpen (tree ⁻¹' S) ∧ ∀ z, base z ∈ S →
    ∃ U : Set Z, IsOpen U ∧ z ∈ U ∧ ∃ n, proj ⁻¹' U ∩ tailSet Z n ⊆ S
  isOpen_univ := ⟨isOpen_univ, fun z _ ↦ ⟨univ, isOpen_univ, trivial, 0, subset_univ _⟩⟩
  isOpen_inter S T hS hT := by
    refine ⟨hS.1.inter hT.1, ?_⟩
    intro z hz
    obtain ⟨U, ho, hu, n, hn⟩ := hS.2 z hz.1
    obtain ⟨V, hp, hv, m, hm⟩ := hT.2 z hz.2
    refine ⟨U ∩ V, ho.inter hp, ⟨hu, hv⟩, max n m, ?_⟩
    rintro (z | t) ⟨⟨hz₁, hz₂⟩, h⟩
    · exact ⟨hn ⟨hz₁, trivial⟩, hm ⟨hz₂, trivial⟩⟩
    · change max n m ≤ (label t).2 at h
      exact ⟨hn ⟨hz₁, (max_le_iff.mp h).1⟩, hm ⟨hz₂, (max_le_iff.mp h).2⟩⟩
  isOpen_sUnion u h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1
    · intro z hz
      obtain ⟨s, hs, hz⟩ := hz
      obtain ⟨U, ho, hu, n, hn⟩ := (h s hs).2 z hz
      exact ⟨U, ho, hu, n, hn.trans (subset_sUnion_of_mem hs)⟩

/-- The tree is an open subspace. -/
theorem tree_openEmbedding : IsOpenEmbedding (tree : Tree → Space Z) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ e ↦ tree.inj e) ?_
  intro S hS
  constructor
  · have hi : Injective (tree : Tree → Space Z) := fun _ _ e ↦ tree.inj e
    rwa [preimage_image_eq _ hi]
  · rintro _ ⟨_, _, h⟩
    cases h

/-- Every basic neighborhood at a base point meets the tree. -/
theorem tree_dense : DenseRange (tree : Tree → Space Z) := by
  intro x
  apply mem_closure_iff.mpr
  intro S ho hx
  cases x with
  | tree t => exact ⟨_, hx, mem_range_self t⟩
  | base z =>
    obtain ⟨U, hU, hu, n, hn⟩ := ho.2 z hx
    obtain ⟨k, hk⟩ := (denseRange_denseSeq Z).exists_mem_open hU ⟨z, hu⟩
    obtain ⟨t, ht⟩ := label_surjective (k, n)
    refine ⟨tree t, hn ⟨?_, ?_⟩, mem_range_self t⟩
    · change denseSeq Z (label t).1 ∈ U
      rwa [ht]
    · change n ≤ (label t).2
      rw [ht]

instance : SeparableSpace (Space Z) :=
  tree_dense.separableSpace tree_openEmbedding.continuous

/-- Projection onto the original space is continuous. -/
theorem continuous_proj : Continuous (proj : Space Z → Z) := by
  refine continuous_def.mpr fun U hU ↦ ⟨label_open fun p ↦ denseSeq Z p.1 ∈ U, ?_⟩
  exact fun _ hz ↦ ⟨U, hU, hz, 0, inter_subset_left⟩

/-- Including the original points is continuous. -/
theorem continuous_base : Continuous (base : Z → Space Z) := by
  apply continuous_def.mpr
  intro S ho
  apply isOpen_iff_forall_mem_open.mpr
  intro z hz
  obtain ⟨U, hu, hz, n, hn⟩ := ho.2 z hz
  exact ⟨U, fun _ hx ↦ hn ⟨hx, trivial⟩, hu, hz⟩

/-- Removing finitely many stages gives a clopen neighborhood of the entire base. -/
theorem tail_clopen (n : ℕ) : IsClopen (tailSet Z n) := by
  constructor
  · apply isOpen_compl_iff.mp
    exact ⟨label_open fun p ↦ ¬n ≤ p.2, fun _ h ↦ (h trivial).elim⟩
  · exact ⟨label_open fun p ↦ n ≤ p.2, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, n,
      inter_subset_right⟩⟩

private theorem tree_clopen {C : Set Tree} (hc : IsClopen C) {n : ℕ}
    (h : ∀ x ∈ C, (label x).2 < n) : IsClopen ((tree : Tree → Space Z) '' C) := by
  refine ⟨isOpen_compl_iff.mp ⟨?_, ?_⟩, tree_openEmbedding.isOpenMap _ hc.2⟩
  · rw [preimage_compl, preimage_image_eq _ tree_openEmbedding.injective]
    exact hc.1.isOpen_compl
  · intro z _
    refine ⟨univ, isOpen_univ, trivial, n, ?_⟩
    rintro _ ⟨_, hn⟩ ⟨t, ht, rfl⟩
    exact (h t ht).not_ge hn

instance [T2Space Z] : T2Space (Space Z) := by
  constructor
  rintro (x | x) (y | y) h
  · obtain ⟨U, V, hu, hv, hx, hy, dis⟩ := t2_separation (show x ≠ y from fun e ↦ h (e ▸ rfl))
    exact ⟨proj ⁻¹' U, proj ⁻¹' V, hu.preimage continuous_proj, hv.preimage continuous_proj,
      hx, hy, dis.preimage proj⟩
  · have hc := tail_clopen (Z := Z) ((label y).2 + 1)
    exact ⟨_, _, hc.2, hc.1.isOpen_compl, trivial, Nat.not_succ_le_self _, disjoint_compl_right⟩
  · have hc := tail_clopen (Z := Z) ((label x).2 + 1)
    exact ⟨_, _, hc.1.isOpen_compl, hc.2, Nat.not_succ_le_self _, trivial, disjoint_compl_left⟩
  · obtain ⟨U, V, hu, hv, hx, hy, dis⟩ :=
      t2_separation (show x ≠ y from fun e ↦ h (congrArg tree e))
    have he := tree_openEmbedding (Z := Z)
    exact ⟨_, _, he.isOpenMap _ hu, he.isOpenMap _ hv, mem_image_of_mem _ hx,
      mem_image_of_mem _ hy, Set.disjoint_image_of_injective he.injective dis⟩

instance [T2Space Z] : RigidSpace (Space Z) := rigid_of_dense_tree tree_openEmbedding tree_dense

/-- The base is a closed retract of the enlarged space. -/
theorem base_closedEmbedding [T2Space Z] : IsClosedEmbedding (base : Z → Space Z) :=
  (show LeftInverse proj base from fun _ ↦ rfl).isClosedEmbedding continuous_proj continuous_base

instance [ZeroDimensionalSpace Z] : ZeroDimensionalSpace (Space Z) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  rintro (z | x) S hx ho
  · obtain ⟨U, hu, hz, n, hn⟩ := ho.2 z hx
    obtain ⟨V, hv, hV, sub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hz hu
    exact ⟨_, ((show IsClopen V from hv).preimage continuous_proj).inter (tail_clopen n),
      ⟨hV, trivial⟩, (inter_subset_inter_left _ (preimage_mono sub)).trans hn⟩
  · have hm : IsOpen {y | (label y).2 < (label x).2 + 1} :=
      label_open fun p ↦ p.2 < (label x).2 + 1
    obtain ⟨V, hv, hV, sub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (a := x) (u := (tree ⁻¹' S) ∩ {y | (label y).2 < (label x).2 + 1})
      ⟨hx, Nat.lt_succ_self _⟩ (ho.1.inter hm)
    exact ⟨_, tree_clopen hv (n := (label x).2 + 1) (fun _ h ↦ (sub h).2),
      mem_image_of_mem tree hV, image_subset_iff.mpr (fun _ h ↦ (sub h).1)⟩

instance [CompactSpace Z] : SigmaCompactSpace (Space Z) := by
  let S := Set.range fun t : Tree ↦ ({tree t} : Set (Space Z))
  refine SigmaCompactSpace.of_countable (insert (range base) S)
    ((countable_range _).insert _) ?_ ?_
  · rintro _ (rfl | ⟨x, rfl⟩)
    · exact isCompact_range continuous_base
    · exact isCompact_singleton
  · apply eq_univ_of_forall
    rintro (z | x)
    · exact mem_sUnion.mpr ⟨_, mem_insert _ _, mem_range_self z⟩
    · exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_range_self x), rfl⟩

end TopologyByExample.RigidTreeAttachment
