/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarClosedSets
public import TopologyByExample.Theorems.Collectionwise
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Diagonal neighbourhoods when uncountable closed sets intersect

Such a space has countable extent. Fourfold composites of diagonal
neighbourhoods contain a square on a cocountable subset. The argument
applies to every compatible uniformity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open StarCover
open Cardinal hiding univ

/-- Every two uncountable closed subsets intersect. -/
def ClosedIntersection (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsClosed A → IsClosed B → ¬ A.Countable → ¬ B.Countable → (A ∩ B).Nonempty

variable {X : Type*} [TopologicalSpace X] [T1Space X] (h : ClosedIntersection X)

omit [TopologicalSpace X] [T1Space X] in
private theorem two_subsets {A : Set X} (ha : ¬ A.Countable) :
    ∃ B ⊆ A, ∃ C ⊆ A, ¬ B.Countable ∧ ¬ C.Countable ∧ Disjoint B C := by
  have : Uncountable A := not_countable_iff.mp (fun hx ↦ ha (countable_coe_iff.mp hx))
  have he : #(A × A) = #A := by rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk A)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let f (a i : A) : X := e (i,a)
  have hf (a) : ¬ (range (f a)).Countable := by
    have hi : Injective (f a) := fun _ _ h ↦ (Prod.mk.inj (e.injective (Subtype.ext h))).1
    intro hc
    apply not_countable_univ (α := A)
    refine (hc.preimage hi).mono ?_
    exact fun i _ ↦ ⟨i,rfl⟩
  obtain ⟨a,b,hab⟩ := exists_pair_ne A
  refine ⟨_, range_subset_iff.mpr (fun i ↦ (e (i,a)).property),
    _, range_subset_iff.mpr (fun i ↦ (e (i,b)).property), hf a, hf b, ?_⟩
  refine disjoint_left.mpr ?_
  rintro _ ⟨i,rfl⟩ ⟨j,h⟩
  exact hab (Prod.mk.inj (e.injective (Subtype.ext h))).2.symm

include h

omit [T1Space X] in
/-- A closed discrete set cannot split into two uncountable pieces. -/
theorem ClosedIntersection.extent :
    ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A) := by
  refine countableExtent_iff.mpr fun A hc hd ↦ by_contra fun hu ↦ ?_
  obtain ⟨B, hb, C, hc', hb', hc'', he⟩ := two_subsets hu
  obtain ⟨x,hx,hx'⟩ := h B C (isClosed_of_subset_discrete_closed hb hd hc)
    (isClosed_of_subset_discrete_closed hc' hd hc) hb' hc''
  exact disjoint_left.mp he hx hx'

private theorem large_section [Uncountable X] {R : X → X → Prop}
    (hr : DiagonalNeighbourhood R) : ∃ x, ¬ {y | R x y ∧ R y x}.Countable := by
  by_contra! hn
  choose U ho hu hs using hr
  have hc : ⋃₀ range U = univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,hu x⟩
  obtain ⟨D, hd, -, -, he⟩ := closed_discrete_selection h.extent (range U)
    (forall_mem_range.mpr ho) hc
  apply not_countable_univ (α := X)
  refine (hd.biUnion fun x _ ↦ hn x).mono ?_
  intro y _
  obtain ⟨_,⟨a,rfl⟩,hy,x,hx,hx'⟩ := mem_star.mp (he.symm.subset (mem_univ y))
  exact mem_iUnion₂.mpr ⟨x,hx,hs a _ hx' _ hy,hs a _ hy _ hx'⟩

/-- Four steps in a diagonal neighbourhood suffice to connect all
pairs outside a countable exceptional set. -/
theorem ClosedIntersection.square {R S T : X → X → Prop}
    (hr : DiagonalNeighbourhood R) (hs : ∀ x y z, R x y → R y z → S x z)
    (ht : ∀ x y z, S x y → S y z → T x z) :
    ∃ D : Set X, D.Countable ∧ ∀ x ∉ D, ∀ y ∉ D, T x y := by
  by_cases hu : Countable X
  · exact ⟨univ, countable_univ, fun x hx ↦ (hx (mem_univ x)).elim⟩
  · have : Uncountable X := not_countable_iff.mp hu
    obtain ⟨p,hp⟩ := large_section h hr
    let A := {y | R p y ∧ R y p}
    let B := {y | S p y ∧ S y p}
    have hsub : closure A ⊆ interior B := by
      intro x hx
      obtain ⟨U,ho,hx',hU⟩ := hr x
      obtain ⟨z,hz,hz'⟩ := mem_closure_iff.mp hx U ho hx'
      exact mem_interior_iff_mem_nhds.mpr (mem_of_superset (ho.mem_nhds hx') fun y hy ↦
        ⟨hs _ _ _ hz'.1 (hU z hz y hy), hs _ _ _ (hU y hy z hz) hz'.2⟩)
    have hc : (interior B)ᶜ.Countable := by
      by_contra hn
      obtain ⟨x,hx,hx'⟩ := h _ _ isClosed_closure isOpen_interior.isClosed_compl
        (fun hc ↦ hp (hc.mono subset_closure)) hn
      exact hx' (hsub hx)
    refine ⟨_, hc, fun x hx y hy ↦ ?_⟩
    have hx' : x ∈ B := interior_subset (not_not.mp hx)
    have hy' : y ∈ B := interior_subset (not_not.mp hy)
    exact ht _ _ _ hx'.2 hy'.1

end TopologyByExample.ChartOrdinal
