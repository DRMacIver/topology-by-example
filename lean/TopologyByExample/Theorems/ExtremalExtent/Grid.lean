/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalExtent.Diagonal
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin013

/-!
# A closed discrete transversal in a topological array

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ExtremalExtent

open Cardinal hiding univ

universe u

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- A set is closed and discrete if each point of its closure has
an open neighbourhood meeting it only finitely. -/
theorem closed_discrete_of_finite {D : Set X}
    (h : ∀ x ∈ closure D, ∃ W, IsOpen W ∧ x ∈ W ∧ (W ∩ D).Finite) :
    IsClosed D ∧ IsDiscrete D := by
  apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
  intro y hy
  rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot] at hy
  obtain ⟨W, hw, hm, hf⟩ := h y (closure_mono sdiff_subset hy)
  have hs : W ∩ (D \ {y}) ⊆ W ∩ D := fun _ hx ↦ ⟨hx.1, hx.2.1⟩
  have hc := (hf.subset hs).isClosed
  exact (hc.closure_subset (hw.inter_closure ⟨hm, hy⟩)).2.2 rfl

/-- Suppose the closure of each graph in an uncountable array lies
in an open set meeting each row only at its graph entry. If the union
of these open sets is meta-Lindelöf, some graph is closed discrete. -/
theorem closed_discrete_graph {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (hu : ℵ₀ < #I) (ho : (#I).ord = Ordinal.type ((· < ·) : I → I → Prop))
    (x : I → I → X) (U : (I → I) → Set X) (hop : ∀ f, IsOpen (U f))
    (hcl : ∀ f, closure (range fun i ↦ x i (f i)) ⊆ U f)
    (hrow : ∀ f i j, x i j ∈ U f → j = f i)
    (hml : MetaLindelofSpace (⋃ f, U f)) :
    ∃ f : I → I, IsClosed (range fun i ↦ x i (f i)) ∧
      IsDiscrete (range fun i ↦ x i (f i)) := by
  let O := ⋃ f, U f
  let W (f : I → I) := (Subtype.val : O → X) ⁻¹' U f
  have hw : ⋃₀ range W = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨f, hf⟩ := mem_iUnion.mp z.property
    exact mem_sUnion.mpr ⟨_, mem_range_self f, hf⟩
  obtain ⟨V, hv, hc⟩ := hml.refineCover (range W)
    (by rintro _ ⟨f, rfl⟩; exact (hop f).preimage continuous_subtypeVal) hw
  let z (i j : I) : O :=
    ⟨x i j, mem_iUnion.mpr ⟨fun _ ↦ j, hcl _ (subset_closure (mem_range_self i))⟩⟩
  have ht (A) (ha : A ∈ V 0) (i) : {j | z i j ∈ A}.Subsingleton := by
    obtain ⟨_, ⟨f, rfl⟩, hs⟩ := (hv 0).refines A ha
    exact fun j hj k hk ↦ (hrow f i j (hs hj)).trans (hrow f i k (hs hk)).symm
  obtain ⟨f, hf⟩ := transversal hu ho z (V 0) hc ht
  refine ⟨f, closed_discrete_of_finite fun y hy ↦ ?_⟩
  let p : O := ⟨y, mem_iUnion.mpr ⟨f, hcl _ hy⟩⟩
  obtain ⟨A, ha, hp⟩ := Refinements.member (hv 0).cover p
  obtain ⟨B, hb, he⟩ := isOpen_induced_iff.mp ((hv 0).isOpen A ha)
  rw [← he] at hp
  refine ⟨B, hb, hp, Set.Subsingleton.finite ?_⟩
  rintro _ ⟨hy, i, rfl⟩ _ ⟨hy', j, rfl⟩
  exact congrArg (fun k ↦ x k (f k)) (hf _ ha
    (show z i (f i) ∈ A by rw [← he]; exact hy)
    (show z j (f j) ∈ A by rw [← he]; exact hy'))

end TopologyByExample.ExtremalExtent
