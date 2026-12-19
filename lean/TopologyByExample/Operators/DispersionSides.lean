/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Two copies of a rigid space attached at different points

If the complement of the attaching point is connected in each copy, the punctured
summands are the two connected components of the punctured wedge. A homeomorphism
fixing the glued point permutes these components and hence also the full summands.
As the original space is rigid, a homeomorphism from one copy onto another must
preserve the original point labels. A swap would identify the labels of the two
attachment points. Thus distinct labels force pointwise fixation on both summands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.WedgeAt

variable {X W : Type*} [TopologicalSpace X] [TopologicalSpace W]

private structure Side (p : W) (c : X) (f : X → W) : Prop where
  emb : IsClosedEmbedding f
  base : f c = p
  conn : IsPreconnected ({c}ᶜ : Set X)
  punctured : IsOpen (f '' ({c}ᶜ : Set X))

variable {p : W} {c d : X} {f g : X → W}

private theorem Side.map (hf : Side p c f) (e : W ≃ₜ W) (he : e p = p) :
    Side p c (e ∘ f) := by
  refine ⟨e.isClosedEmbedding.comp hf.emb, by simp [hf.base, he], hf.conn, ?_⟩
  rw [Set.image_comp]
  exact e.isOpenMap _ hf.punctured

private theorem Side.subset (hf : Side p c f) (hg : Side p d g) {x y : X}
    (hx : x ≠ c) (he : f x = g y) : range f ⊆ range g := by
  have sep : ∀ z, z ≠ c → f z ≠ p :=
    fun z hz h ↦ hz (hf.emb.injective (h.trans hf.base.symm))
  have hy : y ≠ d := fun h ↦ sep x hx (he.trans (h ▸ hg.base))
  have hsub : f '' ({c}ᶜ : Set X) ⊆ g '' ({d}ᶜ : Set X) := by
    refine (hf.conn.image f hf.emb.continuous.continuousOn).subset_left_of_subset_union
      hg.punctured hg.emb.isClosed_range.isOpen_compl
      (disjoint_compl_right.mono_left (image_subset_range _ _)) ?_
      ⟨f x, ⟨x, hx, rfl⟩, y, hy, he.symm⟩
    rintro _ ⟨z, hz, rfl⟩
    by_cases ht : f z ∈ range g
    · obtain ⟨w, hw⟩ := ht
      exact Or.inl ⟨w, fun h ↦ sep z hz (hw.symm.trans (h ▸ hg.base)), hw⟩
    · exact Or.inr ht
  rintro _ ⟨z, rfl⟩
  by_cases hz : z = c
  · exact ⟨d, by rw [hz, hf.base, hg.base]⟩
  · exact image_subset_range _ _ (hsub ⟨z, hz, rfl⟩)

private theorem Side.eq [RigidSpace X] (hf : Side p c f) (hg : Side p d g) {x y : X}
    (hx : x ≠ c) (he : f x = g y) : f = g := by
  have hy : y ≠ d := by
    rintro rfl
    exact hx (hf.emb.injective (he.trans (hg.base.trans hf.base.symm)))
  have hr := Set.Subset.antisymm (hf.subset hg hx he) (hg.subset hf hy he.symm)
  let i := hf.emb.isEmbedding.toHomeomorph
  let j := hg.emb.isEmbedding.toHomeomorph
  have h := RigidSpace.out ((i.trans (Homeomorph.setCongr hr)).trans j.symm)
  funext z
  have hz : j.symm ((Homeomorph.setCongr hr) (i z)) = z := DFunLike.congr_fun h z
  exact congrArg Subtype.val (j.symm_apply_eq.mp hz)

/-- A wedge of two copies of a rigid space at distinct non-cut points is rigid if
all its self-homeomorphisms fix the glued point. -/
theorem rigid_of_fixed_glue [T1Space X] [Nontrivial X] [RigidSpace X] {a b : X}
    (hab : a ≠ b) (ha : IsPreconnected ({a}ᶜ : Set X)) (hb : IsPreconnected ({b}ᶜ : Set X))
    (hf : ∀ e : WedgeAt X X a b ≃ₜ WedgeAt X X a b, e glue = glue) :
    RigidSpace (WedgeAt X X a b) := by
  let L : X → WedgeAt X X a b := inl
  let R : X → WedgeAt X X a b := inr
  have hl : Side glue a L :=
    ⟨isClosedEmbedding_inl isClosed_singleton, inl_base, ha,
      isOpen_image_inl_of_notMem isClosed_singleton.isOpen_compl (by simp)⟩
  have hr : Side glue b R :=
    ⟨isClosedEmbedding_inr isClosed_singleton, inr_base, hb,
      isOpen_image_inr_of_notMem isClosed_singleton.isOpen_compl (by simp)⟩
  have cover (z : WedgeAt X X a b) : z ∈ range L ∪ range R :=
    range_inl_union_range_inr.symm ▸ mem_univ z
  constructor
  intro e
  have perm {c : X} {u : X → WedgeAt X X a b} (hu : Side glue c u) :
      e ∘ u = L ∨ e ∘ u = R := by
    obtain ⟨x, hx⟩ := exists_ne c
    rcases cover (e (u x)) with ⟨y, hy⟩ | ⟨y, hy⟩
    · exact Or.inl ((hu.map e (hf e)).eq hl hx hy.symm)
    · exact Or.inr ((hu.map e (hf e)).eq hr hx hy.symm)
  have hL := (perm hl).resolve_right fun h ↦ hab (hr.emb.injective <|
    calc R a = (e ∘ L) a := congrFun h.symm a
      _ = R b := by rw [Function.comp_apply, hl.base, hf e, hr.base])
  have hR := (perm hr).resolve_left fun h ↦ hab (hl.emb.injective <|
    calc L a = (e ∘ R) b := by rw [Function.comp_apply, hr.base, hf e, hl.base]
      _ = L b := congrFun h b)
  ext z
  rcases cover z with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · exact congrFun hL x
  · exact congrFun hR x

end TopologyByExample.WedgeAt
