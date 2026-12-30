/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Partition
public import TopologyByExample.Theorems.RigidTraces.Basic
public import TopologyByExample.Theorems.RigidTraces.Projection

/-!
# A continuum of countable rigid dense subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin

/-- The subspace on one eventual equality class. -/
abbrev Piece (i : Index) := Lift (fibre i)

instance (i : Index) : Nonempty (Piece i) := ⟨⟨⟨i.out, out_mem i⟩⟩⟩

instance (i : Index) : Nontrivial (Piece i) := by
  by_contra! h
  obtain ⟨x⟩ := (inferInstance : Nonempty (Piece i))
  have he : ({x} : Set (Piece i)) = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim y x
  exact no_isolated (dense_fibre i) ⟨x, he.symm ▸ isOpen_univ⟩

instance (i : Index) : Countable (Piece i) := by
  have : Countable (fibre i) := (countable_fibre i).to_subtype
  apply Injective.countable (f := fun y : Piece i ↦ y.val)
  exact fun _ _ h ↦ project_injective (congrArg (Subtype.val : fibre i → Branch) h)

instance (i : Index) : RegularSpace (Piece i) := by
  refine RegularSpace.of_hasBasis (fun x ↦
    zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x) ?_
  exact fun _ _ h ↦ h.1.isClosed

/-- Each class remains dense in the full refinement. -/
theorem dense_piece (i : Index) :
    DenseRange (includeTrace (q := direction) (S := fibre i)) := by
  apply (dense_preimage direction (dense_fibre i) (subset_univ _)).mono
  intro y hy
  exact ⟨⟨⟨project y, hy⟩⟩, project_injective rfl⟩

/-- Two pieces share no homeomorphic nonempty open subspaces. -/
theorem distinct {i j : Index} {Y : Type*} [TopologicalSpace Y] [Nonempty Y]
    {f : Y → Piece i} {g : Y → Piece j} (hf : IsOpenEmbedding f) (hg : IsOpenEmbedding g) :
    i = j := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  have he := agree (dense_fibre i) (dense_fibre j) hf hg y
  exact (show label (project (f y)) = i from (f y).val.property).symm.trans
    ((congrArg label he).trans (g y).val.property)

open Cardinal hiding univ in
/-- Eventual equality splits the refinement of Baire space into continuum many
countable dense classes, no two of which share a nonempty open piece. -/
theorem class_partition :
    #Index = 𝔠 ∧
    (∀ x y : Branch, label x = label y ↔ ∃ n, ∀ k ≥ n, x k = y k) ∧
    (∀ i : Index, (fibre i).Countable ∧
      IsEmbedding (includeTrace (q := direction) (S := fibre i)) ∧
      DenseRange (includeTrace (q := direction) (S := fibre i))) ∧
    ∀ i j : Index, i ≠ j →
      ¬ ∃ (Z : Type) (_ : TopologicalSpace Z) (_ : Nonempty Z)
        (e : Z → Piece i) (g : Z → Piece j), IsOpenEmbedding e ∧ IsOpenEmbedding g := by
  refine ⟨classes_card, fun x y ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩,
    fun i ↦ ⟨countable_fibre i, embedding direction _, dense_piece i⟩, ?_⟩
  · have he : x =ᶠ[atTop] y := Quotient.exact h
    exact eventually_atTop.mp he
  · have he : x =ᶠ[atTop] y := eventually_atTop.mpr h
    exact Quotient.sound he
  · rintro i j h ⟨Z, _, _, e, g, he, hg⟩
    exact h (distinct he hg)

/-- The countable dense set of eventually zero branches. -/
abbrev Core := Piece (label 0)

theorem core_rigid : RigidSpace Core := rigid (dense_fibre _)

theorem core_nodec : NodecSpace Core := nodec (dense_fibre _)

theorem core_extremal : ExtremallyDisconnected Core := extremal (dense_fibre _)

theorem core_countable_pi : CountablePiWeight Core := pi_weight (dense_fibre _)

theorem core_crowded : ¬ HasIsolatedPoint Core := no_isolated (dense_fibre _)

theorem core_submetrizable : SubmetrizableSpace Core := submetrizable

end TopologyByExample.RigidTraces
