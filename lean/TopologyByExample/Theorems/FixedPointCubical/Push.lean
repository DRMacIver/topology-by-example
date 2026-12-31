/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Plateau
public import TopologyByExample.Theorems.FixedPointCubical.Sphere

/-!
# Normal displacements on transverse walls

At each point each coordinate is active on at most one wall. Thus its
displacement can be made zero for the stationary wall and equal to the
preferred signed increment for the moving wall. Further closed sets may
also be protected one coordinate at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}
  {σ τ : Signs} {V W C A D : Set X} {i j : Axis} {f g : Mask}

/-- A normal field along the moving wall, tangent to the stationary wall. -/
structure Push (π : X → Pt) (S T : Set X) (σ : Signs) (w : X → Pt) : Prop where
  field : VectorField w
  stationary ⦃x : X⦄ ⦃i : Axis⦄ : x ∈ locus π S i → ∀ᶠ y in 𝓝 x, w y i = 0
  shifts ⦃x : X⦄ ⦃i : Axis⦄ : x ∈ locus π T i → ∀ᶠ y in 𝓝 x, w y i = stepSign (σ i (π x i))

theorem push_exists (hp : Sheet π) (hs : Orthogonal π S) (ht : Orthogonal π T)
    (hu : Transverse π S T) (σ : Signs) (F : Axis → Set X)
    (hf : ∀ i, IsClosed (F i)) (hd : ∀ i, Disjoint (locus π T i) (F i)) :
    ∃ w, Push π S T σ w ∧ ∀ i, ∀ x ∈ F i, ∀ᶠ y in 𝓝 x, w y i = 0 := by
  have hz (i : Axis) : Disjoint (locus π T i) (locus π S i ∪ F i) :=
    disjoint_union_right.mpr ⟨disjoint_left.mpr fun _ ht' hs' ↦ hu hs' ht', hd i⟩
  have hb (i : Axis) (x : X) (_ : x ∈ locus π T i) :
      ∀ᶠ y in 𝓝 x, y ∈ locus π T i → σ i (π y i) = σ i (π x i) := by
    filter_upwards [(ht.model x).active hp] with y hy he
    exact congrArg _ (hy i he).2.symm
  choose f k hk hf' hl hu' hz' using fun i ↦
    signed_cutoff (b := fun x ↦ σ i (π x i)) (ht.locus_compact hp i)
      (((hs.locus_compact hp i).isClosed).union (hf i)) (hz i) (hb i)
  let v : X → Pt := fun x i ↦ f i x
  refine ⟨v, ⟨⟨fun x ↦ ?_, ?_⟩, fun x i hx ↦ hz' i x (Or.inl hx), fun x i ↦ hu' i x⟩,
    fun i x hx ↦ hz' i x (Or.inr hx)⟩
  · rw [← dist_zero_right, dist_pi_le_iff zero_le_one]
    intro i
    simpa [Real.dist_eq, v] using hf' i x
  obtain ⟨c, hc⟩ := (finite_range k).bddAbove
  have hk' : 0 < c := (hk 0).trans_le (hc (mem_range_self _))
  refine ⟨c, hk', fun x y ↦ ?_⟩
  rw [dist_pi_le_iff (mul_nonneg hk'.le dist_nonneg)]
  intro i
  rw [Real.dist_eq]
  exact (hl i x y).trans (mul_le_mul_of_nonneg_right (hc (mem_range_self _)) dist_nonneg)

theorem Push.shift (h : Push π S T σ w) (hi : x ∈ locus π T i) :
    w x i = stepSign (σ i (π x i)) :=
  (h.shifts hi).self_of_nhds

theorem Push.zero (h : Push π S T σ w) (hi : x ∈ locus π S i) : w x i = 0 :=
  (h.stationary hi).self_of_nhds

end TopologyByExample.FixedPointIndex.Cubical
