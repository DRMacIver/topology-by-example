/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Pinch
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.GridBlock
import TopologyByExample.OpenProblems.Resolved.GridDegree
import TopologyByExample.OpenProblems.Resolved.DimGridSpace
import TopologyByExample.OpenProblems.Resolved.StackSmall
import TopologyByExample.OpenProblems.Resolved.StackSpace
import Mathlib.Tactic

/-!
# Small neighbourhoods in the product of the pinched interval and the interval

The points of the product of the pinched interval and the interval have small neighbourhoods whose
rims have large inductive dimension at most one and avoid given points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Pinch

open ClosedUnions Solutions.TbeOp1242

variable {ι : Type}

/-- Closed subsets of the interval which describe a neighbourhood in the product. -/
structure Nb (A : Pinch ι) where
  /-- The set over the closed neighbourhood. -/
  P : Set I
  /-- The set over the complement of the open neighbourhood. -/
  Q : Set I
  /-- The closed neighbourhood of the second coordinate. -/
  S : Set I
  /-- The complement of the open neighbourhood of the second coordinate. -/
  S' : Set I
  /-- The exceptional sets which meet the rim. -/
  Φ : Finset A.E
  /-- The sectors which meet the neighbourhood. -/
  l : A.E → ι
  isClosed_P : IsClosed P
  isClosed_Q : IsClosed Q
  union : P ∪ Q = univ
  isClosed_S : IsClosed S
  isClosed_S' : IsClosed S'
  union_S : S ∪ S' = univ
  finite : (P ∩ Q).Finite
  finite_S : (S ∩ S').Finite
  disjoint : Disjoint (P ∩ Q) A.Z
  sect : ∀ x ∈ A.Z ∩ P, ∀ x' ∈ A.Z ∩ Q, A.q x = A.q x' →
    ∃ e ∈ Φ, A.q x ∈ A.om e ∧ x ∈ A.sec e (some (l e))

namespace Nb

variable {A : Pinch ι} (N : Nb A)

/-- The open neighbourhood. -/
def low : Set (A.J × I) := (A.q '' N.Q)ᶜ ×ˢ N.S'ᶜ

/-- The closed neighbourhood. -/
def up : Set (A.J × I) := (A.q '' N.P) ×ˢ N.S

/-- The rim. -/
def rim : Set (A.J × I) := N.up \ N.low

theorem isOpen_low : IsOpen N.low :=
  ((N.isClosed_Q.isCompact.image A.continuous_q).isClosed.isOpen_compl).prod
    N.isClosed_S'.isOpen_compl

theorem isClosed_up : IsClosed N.up :=
  ((N.isClosed_P.isCompact.image A.continuous_q).isClosed).prod N.isClosed_S

theorem isClosed_rim : IsClosed N.rim := N.isClosed_up.sdiff N.isOpen_low

theorem low_subset_up : N.low ⊆ N.up := by
  rintro ⟨p, t⟩ ⟨hp, ht⟩
  obtain ⟨s, rfl⟩ := A.surjective_q p
  exact ⟨⟨s, (N.union.ge (mem_univ s)).resolve_right fun h ↦ hp ⟨s, h, rfl⟩, rfl⟩,
    (N.union_S.ge (mem_univ t)).resolve_right ht⟩

end Nb

variable (A : Pinch ι)

/-- The rims in the pinched interval are zero-dimensional. -/
theorem cut_one_rim {P Q : Set I} (hf : (P ∩ Q).Finite)
    {Φ : Finset A.E} (h : ∀ x ∈ A.Z ∩ P, ∀ x' ∈ A.Z ∩ Q, A.q x = A.q x' → ∃ e ∈ Φ, A.q x ∈ A.om e) :
    Cut 1 (A.q '' P ∩ A.q '' Q) := by
  have h1 : (A.q '' (P ∩ Q)).Finite := hf.image _
  have h2 := (Grid.cut_one_of_countable h1.countable h1.isClosed).union_one
    (Splits.cut_one_biUnion_finset Φ (fun e _ ↦ A.isClosed_om e) fun e _ ↦ A.cut_om e) h1.isClosed
    (isClosed_biUnion_finset fun e _ ↦ A.isClosed_om e)
  refine h2.mono ?_
  rintro _ ⟨⟨x, hx, rfl⟩, x', hx', hxx⟩
  by_cases hxZ : x ∈ A.Z
  · by_cases hxZ' : x' ∈ A.Z
    · obtain ⟨e, he, h3⟩ := h x ⟨hxZ, hx⟩ x' ⟨hxZ', hx'⟩ hxx.symm
      exact .inr (mem_iUnion₂.2 ⟨e, he, h3⟩)
    · obtain rfl := A.injOn_q x' hxZ' x hxx.symm
      exact .inl ⟨x, ⟨hx, hx'⟩, rfl⟩
  · obtain rfl := A.injOn_q x hxZ x' hxx
    exact .inl ⟨x', ⟨hx, hx'⟩, rfl⟩

theorem cut_two_base : Cut 2 (univ : Set A.J) := by
  refine Splits.cut_two_of_small fun p O hO hp ↦ ?_
  obtain ⟨P, Q, Φ, l, hP, hQ, hPQ, h1, h2, h3, -, h4⟩ := A.near p O hO hp ∅ countable_empty
  have hQc := (hQ.isCompact.image A.continuous_q).isClosed
  have hPc := (hP.isCompact.image A.continuous_q).isClosed
  have hs : (A.q '' Q)ᶜ ⊆ A.q '' P := by
    intro x hx
    obtain ⟨s, rfl⟩ := A.surjective_q x
    exact ⟨s, (hPQ.ge (mem_univ s)).resolve_right fun h ↦ hx ⟨s, h, rfl⟩, rfl⟩
  refine ⟨(A.q '' Q)ᶜ, hQc.isOpen_compl, ?_, hs.trans h2.image_subset, ?_⟩
  · rintro ⟨s, hs, h⟩
    exact h1 s hs h
  · refine smallInductiveDimLe_of_largeInductiveDimLe ((cut_succ_iff isClosed_frontier).1 ?_)
    refine (A.cut_one_rim h3 (Φ := Φ) fun x hx x' hx' hxx ↦ ?_).mono fun x hx ↦ ?_
    · obtain ⟨e, he, h5, -⟩ := h4 x hx x' hx' hxx
      exact ⟨e, he, h5⟩
    · rw [hQc.isOpen_compl.frontier_eq, sdiff_compl] at hx
      exact ⟨closure_minimal hs hPc hx.1, hx.2⟩

/-- The product of a zero-dimensional closed set and the interval. -/
theorem cut_two_prod {N : Set A.J} (hN : IsClosed N) (h : Cut 1 N) :
    Cut 2 (N ×ˢ (univ : Set I)) := by
  have h1 : CompactSpace N := isCompact_iff_compactSpace.1 hN.isCompact
  have h2 : TotallyDisconnectedSpace N :=
    totallyDisconnectedSpace_subtype_iff.2 ((Splits.cut_one_iff hN).1 h)
  have h3 := (Splits.splitCut_prod (D := N) Grid.cut_interval continuous_id
    (Splits.fine_ultraLim (C := I))).cut
  have h4 : IsClosedEmbedding fun p : N × I ↦ (p.1.val, p.2) :=
    Continuous.isClosedEmbedding (by fun_prop) fun p p' h ↦
      Prod.ext (Subtype.ext (Prod.ext_iff.1 h).1) (Prod.ext_iff.1 h).2
  refine (Splits.cut_image h4 h3).mono ?_
  rintro ⟨x, t⟩ ⟨hx, -⟩
  exact ⟨(⟨x, hx⟩, t), mem_univ _, rfl⟩

theorem cut_two_finite {T : Set I} (hT : T.Finite) : Cut 2 ((univ : Set A.J) ×ˢ T) := by
  induction T, hT using Set.Finite.induction_on with
  | empty => exact GeneralPosition.cut_le (Nat.zero_le 2) (show Cut 0 _ by simp [Cut])
  | @insert t T _ hT ih =>
    rw [insert_eq, prod_union]
    refine GeneralPosition.cut_union (isClosed_univ.prod isClosed_singleton)
      (isClosed_univ.prod hT.isClosed) ?_ ih
    have h : IsClosedEmbedding fun x : A.J ↦ (x, t) :=
      Continuous.isClosedEmbedding (by fun_prop) fun p p' h ↦ (Prod.ext_iff.1 h).1
    refine (Splits.cut_image h A.cut_two_base).mono ?_
    rintro ⟨x, t'⟩ ⟨-, rfl⟩
    exact ⟨x, mem_univ _, rfl⟩

/-- Small neighbourhoods which avoid given points. -/
theorem exists_nb {p : A.J} {t : I} {O : Set (A.J × I)} (hO : IsOpen O) (hp : (p, t) ∈ O)
    {D T : Set I} (hD : D.Countable) (hT : T.Countable) : ∃ N : Nb A, (p, t) ∈ N.low ∧ N.up ⊆ O ∧
      Disjoint (N.P ∩ N.Q) D ∧ Disjoint (N.S ∩ N.S') T ∧ Cut 2 N.rim := by
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (hO.mem_nhds hp)
  obtain ⟨P, Q, Φ, l, hP, hQ, hPQ, h1, h2, h3, h4, h5⟩ := A.near p (interior u) isOpen_interior
    (mem_interior_iff_mem_nhds.2 hu) D hD
  obtain ⟨S, S', hS, hS', hSS, h6, h7, h8, h9⟩ := Grid.exists_grid (K := {t}) (K' := (interior v)ᶜ)
    isClosed_singleton isOpen_interior.isClosed_compl
    (disjoint_singleton_left.2 fun h ↦ h (mem_interior_iff_mem_nhds.2 hv)) hT
  let N : Nb A := ⟨P, Q, S, S', Φ, l, hP, hQ, hPQ, hS, hS', hSS, h3, h8,
    h4.mono_right subset_union_left, h5⟩
  refine ⟨N, ⟨?_, disjoint_singleton_right.1 h7⟩, ?_, h4.mono_right subset_union_right, h9, ?_⟩
  · rintro ⟨s, hs, h⟩
    exact h1 s hs h
  · rintro ⟨x, t'⟩ ⟨⟨s, hs, rfl⟩, ht'⟩
    refine huv ⟨interior_subset (h2 hs), interior_subset (not_not.1 fun h ↦ h6.le_bot ⟨ht', h⟩)⟩
  · have hc := A.cut_one_rim h3 (Φ := Φ) fun x hx x' hx' hxx ↦ by
      obtain ⟨e, he, h10, -⟩ := h5 x hx x' hx' hxx
      exact ⟨e, he, h10⟩
    have hcl : IsClosed (A.q '' P ∩ A.q '' Q) := (hP.isCompact.image A.continuous_q).isClosed.inter
      (hQ.isCompact.image A.continuous_q).isClosed
    refine (GeneralPosition.cut_union (hcl.prod isClosed_univ) (isClosed_univ.prod h8.isClosed)
      (A.cut_two_prod hcl hc) (A.cut_two_finite h8)).mono ?_
    rintro ⟨x, t'⟩ ⟨⟨hx, ht'⟩, h⟩
    by_cases h10 : x ∈ A.q '' Q
    · exact .inl ⟨⟨hx, h10⟩, mem_univ _⟩
    · exact .inr ⟨mem_univ _, ht', not_not.1 fun h11 ↦ h ⟨h10, h11⟩⟩

end TopologyByExample.OpenProblems.Resolved.Pinch
