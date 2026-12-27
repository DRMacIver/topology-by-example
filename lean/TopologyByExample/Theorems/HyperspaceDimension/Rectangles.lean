/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Regions
public import TopologyByExample.Theorems.HyperspaceDimension.Faces
public import Mathlib.Topology.Connected.Basic
import Mathlib.Tactic.TypeStar

/-!
# Selection by disjoint closed rectangles

For a lower semicontinuous family of infinite sets over a finite-dimensional compactum,
choose a closed subset of the product meeting every member in its fibre. Its connected
subsets project into prescribed small neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {T X : Type*} [TopologicalSpace T] [TopologicalSpace X]

/-- A connected subset of a finite disjoint union of closed sets lies in one piece. -/
theorem one_piece {ι : Type*} [Finite ι] (R : ι → Set X) (hc : ∀ i, IsClosed (R i))
    (hd : Pairwise (Disjoint on R)) {A : Set X} (ha : IsConnected A) (hs : A ⊆ ⋃ i, R i) :
    ∃ i, A ⊆ R i := by
  classical
  obtain ⟨x, hx⟩ := ha.nonempty
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
  let B := ⋃ j : {j // i ≠ j}, R j
  have hb : IsClosed B := isClosed_iUnion_of_finite (fun j ↦ hc _)
  have hu : A ⊆ R i ∪ B := by
    intro y hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hs hy)
    by_cases e : i = j
    · exact Or.inl (e.symm ▸ hj)
    · exact Or.inr (mem_iUnion.mpr ⟨⟨j, e⟩, hj⟩)
  refine ⟨i, fun y hy ↦ ?_⟩
  by_contra h
  obtain ⟨z, -, hz, hz'⟩ := isPreconnected_closed_iff.mp ha.isPreconnected _ _ (hc i) hb hu
    ⟨x, hx, hi⟩ ⟨y, hy, (hu hy).resolve_left h⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hz'
  exact disjoint_left.mp (hd j.property) hz hj

/-- A finite-dimensional parameter space permits simultaneous small selections with
no connected set in their union projecting outside a prescribed neighborhood. -/
theorem rectangles [CompactSpace T] [T2Space T] [T2Space X] [RegularSpace X]
    {n : ℕ} (hd : CoveringDimLe T n) (K : T → Set X) (hi : ∀ t, (K t).Infinite)
    (hk : ∀ U, IsOpen U → IsOpen {t | (K t ∩ U).Nonempty})
    (U : X → Set X) (hu : ∀ x, U x ∈ 𝓝 x) :
    ∃ Z : Set (T × X), IsClosed Z ∧ (∀ t, ∃ x ∈ K t, (t, x) ∈ Z) ∧
      ∀ A ⊆ Z, IsConnected A → ∃ x, Prod.snd '' A ⊆ U x := by
  classical
  obtain ⟨B, hc, hs, hh, hb⟩ := fine_hits (Options n) K hi hk U hu
  obtain ⟨m, a, ha⟩ := finite_neighborhoods (fun t ↦ hits K (B t))
    (fun t ↦ open_hits hk _) hh
  obtain ⟨V, hcov, hcl, hsub, hcomp⟩ := face_refinement hd
    (fun i ↦ hits K (B (a i))) (fun i ↦ open_hits hk _) ha
  choose b hsmall using hsub
  let D := fun s ↦ B (a (b s))
  obtain ⟨p, hp⟩ := greedy D fun _ _ ↦ hb _ _
  let R := fun s ↦ V s ×ˢ D s (p s)
  have hclosed (s) : IsClosed (R s) := (hcl s).prod (hc _ _)
  have hpair : Pairwise (Disjoint on R) := by
    intro s t hne
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    rcases hcomp s t ⟨z.1, hz.1, hz'.1⟩ with h | h
    · exact disjoint_left.mp (hp _ _ (lt_of_le_of_ne h hne)) hz.2 hz'.2
    · exact disjoint_left.mp (hp _ _ (lt_of_le_of_ne h hne.symm)) hz'.2 hz.2
  refine ⟨⋃ s, R s, isClosed_iUnion_of_finite hclosed, ?_, ?_⟩
  · intro t
    obtain ⟨s, ht⟩ := mem_iUnion.mp (show t ∈ ⋃ s, V s by rw [hcov]; trivial)
    obtain ⟨x, hx, hj⟩ := mem_iInter.mp (hsmall s ht) (p s)
    exact ⟨x, hx, mem_iUnion.mpr ⟨s, ht, interior_subset hj⟩⟩
  · intro A hA hconn
    obtain ⟨s, hr⟩ := one_piece R hclosed hpair hconn hA
    obtain ⟨x, hx⟩ := hs (a (b s)) (p s)
    exact ⟨x, image_subset_iff.mpr fun z hz ↦ hx (hr hz).2⟩

end TopologyByExample.HyperspaceDimension
