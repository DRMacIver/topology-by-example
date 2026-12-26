/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalSquare
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# Local and global arcs in powers of a directional interval

Refine each basic open set to a product of blocks and transport the
constructed arcs back along the natural product inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

variable {ι : Type*}

/-- Forget the restriction to the unit segment in every coordinate. -/
def incl (x : ι → Space) : ι → Point := fun i ↦ x i

/-- The product inclusion retains the product topology. -/
theorem embedding_incl : IsEmbedding (incl (ι := ι)) :=
  IsEmbedding.piMap (f := fun _ : ι ↦ (Subtype.val : Space → Point))
    fun _ ↦ IsEmbedding.subtypeVal

/-- The product of unit blocks is the range of the product inclusion. -/
theorem range_incl : range (incl (ι := ι)) = box (fun _ ↦ Block.unit) := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩ i
    exact (y i).property
  intro hx
  exact ⟨fun i ↦ ⟨x i, hx i⟩, rfl⟩

/-- A product of blocks can be recovered as the image of an open subspace in
any prescribed open neighbourhood. -/
theorem refine_box {U : Set (ι → Space)} {x : ι → Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set (ι → Space), IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      ∃ B : ι → Block, range (incl ∘ (Subtype.val : V → (ι → Space))) = box B := by
  classical
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp ho x hx
  have step (i : ι) : ∃ B : Block, (x i).val ∈ B.carrier ∧
      B.carrier ⊆ segment 0 1 ∧ (i ∈ F → B.carrier ⊆ Subtype.val '' u i) ∧
      (i ∉ F → B = Block.unit) := by
    by_cases h : i ∈ F
    · have h₁ := (isOpen_segment zero_lt_one).isOpenEmbedding_subtypeVal.isOpenMap
      obtain ⟨B, hb, hs⟩ := Block.refine_open (h₁ _ (hu i h).1)
        (mem_image_of_mem Subtype.val (hu i h).2)
      refine ⟨B, hb, ?_, fun _ ↦ hs, fun hn ↦ (hn h).elim⟩
      intro y hy
      obtain ⟨z, -, rfl⟩ := hs hy
      exact z.property
    exact ⟨Block.unit, (x i).property, Subset.rfl, fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
  choose B hB using step
  let V := (F : Set ι).pi fun i ↦ (Subtype.val : Space → Point) ⁻¹' (B i).carrier
  refine ⟨V, isOpen_set_pi F.finite_toSet (fun i _ ↦ (B i).isOpen.preimage
    continuous_subtypeVal), fun i _ ↦ (hB i).1, ?_, B, ?_⟩
  · intro y hy
    apply hsub
    intro i hi
    obtain ⟨z, hz, he⟩ := (hB i).2.2.1 hi (hy i hi)
    exact Subtype.ext he ▸ hz
  ext y
  constructor
  · rintro ⟨z, rfl⟩ i
    by_cases hi : i ∈ F
    · exact z.property i hi
    rw [(hB i).2.2.2 hi]
    exact (z.val i).property
  intro hy
  exact ⟨⟨fun i ↦ ⟨y i, (hB i).2.1 (hy i)⟩, fun i _ ↦ hy i⟩, rfl⟩

/-- A space represented by a box with at least two coordinates is arc connected. -/
theorem arcConnected_of_box {X : Type*} [TopologicalSpace X] {f : X → (ι → Point)}
    {B : ι → Block} (hf : IsEmbedding f) (hr : range f = box B) [Nontrivial ι] :
    ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (hf.injective.ne hxy)
  have hm (z : X) : f z ∈ box B := hr ▸ mem_range_self z
  have join : ∃ p : Path (f x) (f y), IsEmbedding p ∧ ∀ t, p t ∈ box B := by
    by_cases hι : HasRoom ι
    · obtain ⟨j, k, hij, hik, hjk⟩ := hι i
      exact arc_in_box (hm x) (hm y) i j k hij hik hjk hi
    obtain ⟨j, hj⟩ := exists_ne i
    exact arc_two_coordinates (hm x) (hm y) hj.symm hi
  obtain ⟨p, hp, hs⟩ := join
  rw [← hr] at hs
  choose g hg using hs
  have he : f ∘ g = p := funext hg
  have hc : Continuous g := hf.toIsInducing.continuous_iff.mpr (he.symm ▸ p.continuous)
  let q : Path x y := ⟨⟨g, hc⟩, hf.injective ((hg 0).trans p.source),
    hf.injective ((hg 1).trans p.target)⟩
  refine ⟨q, (IsEmbedding.of_comp_iff hf).mp ?_⟩
  change IsEmbedding (f ∘ g)
  rwa [he]

/-- Global arcs in powers with at least two coordinates. -/
theorem arcConnected [Nontrivial ι] : ArcConnectedSpace (ι → Space) :=
  arcConnected_of_box embedding_incl range_incl

/-- Local arcs in powers with at least two coordinates. -/
theorem locallyArcConnected [Nontrivial ι] : LocallyArcConnectedSpace (ι → Space) := by
  refine ⟨fun x U ho hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, B, he⟩ := refine_box ho hx
  exact ⟨V, hv, hxv, hs, arcConnected_of_box (embedding_incl.comp IsEmbedding.subtypeVal) he⟩

end TopologyByExample.DirectionalInterval
