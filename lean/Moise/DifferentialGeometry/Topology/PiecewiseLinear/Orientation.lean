/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Re-export the orientation arguments and prove the face star results.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.Orientation.Subdivision
public import DifferentialGeometry.Topology.PiecewiseLinear.Orientation.Gluing
public import DifferentialGeometry.Topology.PiecewiseLinear.SingularGeneralPosition
import all Mathlib.Algebra.CharZero.Defs
import all Mathlib.Algebra.Group.Action.Pi
import all Mathlib.Algebra.Group.Basic
import all Mathlib.Algebra.Group.Int.Defs
import all Mathlib.Algebra.Group.Nat.Defs
import all Mathlib.Algebra.Group.Nat.Even
import all Mathlib.Algebra.Group.Semigroup
import all Mathlib.Algebra.GroupWithZero.Defs
import all Mathlib.Algebra.GroupWithZero.Nat
import all Mathlib.Algebra.GroupWithZero.Units.Fintype
import all Mathlib.Algebra.Module.Defs
import all Mathlib.Algebra.Module.Pi
import all Mathlib.Algebra.Module.Prod
import all Mathlib.Algebra.Notation.Defs
import all Mathlib.Algebra.Notation.Prod
import all Mathlib.Algebra.Order.Group.Defs
import all Mathlib.Algebra.Order.Group.Int
import all Mathlib.Algebra.Order.Group.Nat
import all Mathlib.Algebra.Order.IsBotOne
import all Mathlib.Algebra.Order.Monoid.Defs
import all Mathlib.Algebra.Order.Ring.Defs
import all Mathlib.Algebra.Order.Ring.Int
import all Mathlib.Algebra.Order.Ring.Nat
import all Mathlib.Algebra.Ring.Commute
import all Mathlib.Algebra.Ring.Defs
import all Mathlib.Algebra.Ring.Int.Defs
import all Mathlib.Algebra.Ring.Nat
import all Mathlib.Algebra.Ring.Units
import all Mathlib.Analysis.Normed.Group.Constructions
import all Mathlib.Analysis.Normed.Group.Defs
import all Mathlib.Analysis.Normed.Group.Real
import all Mathlib.Analysis.Normed.Group.Uniform
import all Mathlib.Analysis.RCLike.Lemmas
import all Mathlib.Data.Finset.BooleanAlgebra
import all Mathlib.Data.Finset.Lattice.Basic
import all Mathlib.Data.Finset.SDiff
import all Mathlib.Basic.FunLike.Basic
import all Mathlib.Basic.FunLike.Embedding
import all Mathlib.Basic.FunLike.Equiv
import all Mathlib.Data.Int.Basic
import all Mathlib.Data.Int.Order.Basic
import all Mathlib.Data.Nat.Basic
import all Mathlib.Order.Prod.Lex.Basic
import all Mathlib.Data.Set.BooleanAlgebra
import all Mathlib.Data.Set.Image
import all Mathlib.Data.ZMod.IntUnitsPower
import all Mathlib.GroupTheory.GroupAction.Ring
import all Mathlib.Order.BooleanAlgebra.Basic
import all Mathlib.Order.BourbakiWitt
import all Mathlib.Order.Interval.Finset.Fin
import all Mathlib.Order.Interval.Finset.Nat
import all Mathlib.Order.Notation
import all Mathlib.RingTheory.Finiteness.Prod
import all Mathlib.Tactic.Linarith.Lemmas
import all Mathlib.Tactic.LinearCombination.Lemmas
import all Mathlib.Tactic.NormNum.Basic
import all Mathlib.Tactic.NormNum.Eq
import all Mathlib.Tactic.NormNum.Result
import all Mathlib.Tactic.Ring.Basic
import all Mathlib.Tactic.Ring.Common
import all Mathlib.Topology.Algebra.Group.Defs

@[expose] public section

open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {E : Type*}

open Classical in
theorem subset_of_mem_faceStarComplex_faces_of_card_eq
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} {n : ℕ}
    (hbound : ∀ t ∈ K.faces, Finset.card t ≤ n) {s σ : Finset E}
    (hs : s ∈ (faceStarComplex K σ).faces) (hscard : s.card = n) : σ ⊆ s := by
  have hunion : s ∪ σ = s := (Finset.eq_of_subset_of_card_le Finset.subset_union_left
    (by rw [hscard]; exact hbound _ hs.2)).symm
  rw [← hunion]
  exact Finset.subset_union_right

open Classical in
theorem IsCombinatorialManifoldWithBoundary.faceStar
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K) {σ : Finset E} (hσ : σ ∈ K.faces) :
    IsCombinatorialManifoldWithBoundary n (faceStarComplex K σ) := by
  let _ : Finite (faceStarComplex K σ).faces := (faceStarComplex_faces_finite K σ).to_subtype
  cases n with
  | zero =>
    intro v hv
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro t ht
    obtain ⟨hne, hvt, hins⟩ :=
      (SimplicialComplex.mem_geometricLink_singleton (faceStarComplex K σ) v t).mp ht
    have htK := (SimplicialComplex.mem_geometricLink_singleton K v t).mpr ⟨hne, hvt, hins.1⟩
    rw [hK v hv.1] at htK
    exact htK
  | succ n => exact (hK.isPLBall_faceStarComplex K hσ).isCombinatorialManifoldWithBoundary

open Classical in
theorem IsCombinatorialManifoldWithBoundary.dualGraph_faceStarComplex_preconnected
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K) {σ : Finset E} (hσ : σ ∈ K.faces) :
    (dualGraph n (faceStarComplex K σ)).Preconnected := by
  let _ : Finite (faceStarComplex K σ).faces := (faceStarComplex_faces_finite K σ).to_subtype
  cases n with
  | zero =>
    intro s t
    obtain ⟨v, hv⟩ := K.nonempty_of_mem_faces hσ
    have hvs : v ∈ s.1 :=
      subset_of_mem_faceStarComplex_faces_of_card_eq (fun _ ht => hK.card_le_one ht) s.2.1 s.2.2 hv
    have hvt : v ∈ t.1 :=
      subset_of_mem_faceStarComplex_faces_of_card_eq (fun _ ht => hK.card_le_one ht) t.2.1 t.2.2 hv
    have hs : ({v} : Finset E) = s.1 := Finset.eq_of_subset_of_card_le
      (Finset.singleton_subset_iff.mpr hvs) (by rw [s.2.2]; simp)
    have ht : ({v} : Finset E) = t.1 := Finset.eq_of_subset_of_card_le
      (Finset.singleton_subset_iff.mpr hvt) (by rw [t.2.2]; simp)
    have heq : s = t := Subtype.ext (hs.symm.trans ht)
    rw [heq]
  | succ n =>
    exact (hK.faceStar hσ).dualGraph_preconnected
      (hK.isPLBall_faceStarComplex K hσ).isConnected.isPreconnected

open Classical in
theorem isOrientable_faceStarComplex
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K) {σ : Finset E} (hσ : σ ∈ K.faces) :
    letI := (faceStarComplex_faces_finite K σ).to_subtype
    IsOrientable n (faceStarComplex K σ) := by
  let _ := (faceStarComplex_faces_finite K σ).to_subtype
  cases n with
  | zero => exact isOrientable_zero _
  | succ n => exact isOrientable_of_isPLBall (hK.isPLBall_faceStarComplex K hσ)

open Classical in
theorem coherentOrientation_eq_or_eq_neg_faceStarComplex
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K) {σ : Finset E} (hσ : σ ∈ K.faces) :
    letI := (faceStarComplex_faces_finite K σ).to_subtype
    ∀ o o' : CoherentOrientation n (faceStarComplex K σ),
      (∀ s ∈ (faceStarComplex K σ).faces, s.card = n + 1 →
        o.sign s = (o'.changeVertexOrder o.vertexOrder).sign s) ∨
      (∀ s ∈ (faceStarComplex K σ).faces, s.card = n + 1 →
        o.sign s = -(o'.changeVertexOrder o.vertexOrder).sign s) := by
  let _ := (faceStarComplex_faces_finite K σ).to_subtype
  exact coherentOrientation_eq_or_eq_neg (hK.faceStar hσ)
    (hK.dualGraph_faceStarComplex_preconnected hσ)

open Classical in
theorem exists_unique_coherentOrientation_comparison
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K) (hconn : (dualGraph n K).Preconnected)
    (hne : K.space.Nonempty) (o o' : CoherentOrientation n K) :
    ∃! ε : ℤ, (ε = 1 ∨ ε = -1) ∧ ∀ s ∈ K.faces, s.card = n + 1 →
      o.sign s = ε * (o'.changeVertexOrder o.vertexOrder).sign s := by
  obtain ⟨ε, hεunit, hε⟩ : ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ ∀ s ∈ K.faces, s.card = n + 1 →
      o.sign s = ε * (o'.changeVertexOrder o.vertexOrder).sign s := by
    rcases coherentOrientation_eq_or_eq_neg hK hconn o o' with h | h
    · exact ⟨1, Or.inl rfl, fun s hs hscard => by simpa only [one_mul] using h s hs hscard⟩
    · exact ⟨-1, Or.inr rfl, fun s hs hscard => by simpa only [neg_one_mul] using h s hs hscard⟩
  refine ⟨ε, ⟨hεunit, hε⟩, ?_⟩
  intro δ hδ
  obtain ⟨x, hx⟩ := hne
  obtain ⟨f, hf, _⟩ := K.mem_space_iff.mp hx
  obtain ⟨s, hs, _, hscard⟩ := hK.exists_face_superset_card_eq hf
  have hεs := hε s hs hscard
  have hδs := hδ.2 s hs hscard
  rcases (o'.changeVertexOrder o.vertexOrder).sign_top s hs hscard with hq | hq <;>
    rw [hq] at hεs hδs <;> linarith

open Classical in
theorem exists_unique_coherentOrientation_comparison_faceStarComplex
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary n K) {σ : Finset E} (hσ : σ ∈ K.faces) :
    letI := (faceStarComplex_faces_finite K σ).to_subtype
    ∀ o o' : CoherentOrientation n (faceStarComplex K σ),
      ∃! ε : ℤ, (ε = 1 ∨ ε = -1) ∧ ∀ s ∈ (faceStarComplex K σ).faces, s.card = n + 1 →
        o.sign s = ε * (o'.changeVertexOrder o.vertexOrder).sign s := by
  let _ := (faceStarComplex_faces_finite K σ).to_subtype
  apply exists_unique_coherentOrientation_comparison (hK.faceStar hσ)
    (hK.dualGraph_faceStarComplex_preconnected hσ)
  obtain ⟨v, hv⟩ := K.nonempty_of_mem_faces hσ
  exact ⟨v, (faceStarComplex K σ).subset_space ⟨hσ, by rwa [Finset.union_self]⟩ hv⟩

end DifferentialGeometry.Topology.PiecewiseLinear
