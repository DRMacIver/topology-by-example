/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MillerBiconnectedSet
public import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Every subspace of the bucket handle has dimension at most one

The bucket handle `K = {x ∈ I^ℕ | x n = tent (x (n + 1))}` is the union of the two subspaces
`{x | x 0 ∈ ℚ}` and `{x | x 0 ∉ ℚ}`. The tent map sends a point to `2t` or `2 - 2t`, so
rationality of a coordinate does not depend on the coordinate index. A basic neighbourhood
depending on the `n`-th coordinate alone can be shrunk to the preimage of an interval whose
endpoints are of the opposite kind (irrational for the first piece, rational for the second).
Its boundary then misses the piece, so it is clopen in the piece. Hence both pieces are
zero-dimensional, and every separable metrizable space embedded in `K` has covering dimension at
most one. In particular so does Miller's biconnected set (which is `∅` unless CH holds).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologyByExample.SequentialInverseLimit

universe u

namespace TopologyByExample

namespace BucketHandle

/-- Each coordinate of the bucket handle is an iterated tent image of a later coordinate. -/
theorem coord_eq_iterate (x : Space) (i k : ℕ) :
    x.val i = (⇑tent)^[k] (x.val (i + k)) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply]
    have h : tent (x.val (i + k + 1)) = x.val (i + k) := x.property (i + k)
    rw [show i + (k + 1) = i + k + 1 from rfl, h]
    exact ih

/-- A property of reals invariant under the tent map. -/
def TentInvariant (C : Set ℝ) : Prop := ∀ t : unitInterval, ((tent t : unitInterval) : ℝ) ∈ C ↔
  (t : ℝ) ∈ C

/-- Membership of a coordinate in a tent-invariant set does not depend on the coordinate. -/
theorem coord_mem_iff {C : Set ℝ} (hC : TentInvariant C) (x : Space) (n : ℕ) :
    ((x.val n : unitInterval) : ℝ) ∈ C ↔ ((x.val 0 : unitInterval) : ℝ) ∈ C := by
  induction n with
  | zero => exact Iff.rfl
  | succ n ih =>
    have h : x.val n = tent (x.val (n + 1)) := (x.property n).symm
    rw [← ih, h]
    exact (hC _).symm

/-- The part of the bucket handle whose zeroth coordinate avoids `C` is zero-dimensional,
when `C` is tent-invariant and meets every open interval. -/
theorem zeroDimensional_piece {C : Set ℝ} (hC : TentInvariant C)
    (hdense : ∀ a b : ℝ, a < b → ∃ c ∈ C, a < c ∧ c < b) :
    ZeroDimensionalSpace {x : Space // ((x.val 0 : unitInterval) : ℝ) ∉ C} := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {V | IsClopen V}) (fun s hs ↦ hs) ?_
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) ?_
  intro p O hpO hO
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  have hpO' : p.val ∈ O' := hpO
  obtain ⟨_, ⟨s, U, hU, rfl⟩, hpc, hcO⟩ :=
    (isTopologicalBasis_cylinders (X := fun _ : ℕ ↦ unitInterval)
      (fun _ : ℕ ↦ tent)).exists_subset_of_mem_open (a := p.val) hpO' hO'
  set n : ℕ := s.sup id with hn
  let W : Set unitInterval := {t | ∀ i ∈ s, (⇑tent)^[n - i] t ∈ U i}
  have hWo : IsOpen W := by
    have : W = ⋂ i ∈ s, (⇑tent)^[n - i] ⁻¹' U i := by ext t; simp [W]
    rw [this]
    exact isOpen_biInter_finset fun i hi ↦ (hU i hi).preimage (tent.continuous.iterate _)
  have hcoord (q : Space) (i : ℕ) (hi : i ∈ s) :
      q.val i = (⇑tent)^[n - i] (q.val n) := by
    have hle : i ≤ n := Finset.le_sup (f := id) hi
    simpa [Nat.add_sub_cancel' hle] using coord_eq_iterate q i (n - i)
  have hp0 : p.val.val n ∈ W := by
    intro i hi
    rw [← hcoord p.val i hi]
    exact (mem_cylinder _ s U p.val).1 hpc i hi
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo _ hp0
  set t0 : ℝ := ((p.val.val n : unitInterval) : ℝ) with ht0
  obtain ⟨a, haC, ha1, ha2⟩ := hdense (t0 - ε) t0 (by linarith)
  obtain ⟨b, hbC, hb1, hb2⟩ := hdense t0 (t0 + ε) (by linarith)
  let f : {x : Space // ((x.val 0 : unitInterval) : ℝ) ∉ C} → ℝ :=
    fun q ↦ ((q.val.val n : unitInterval) : ℝ)
  have hf : Continuous f :=
    continuous_subtypeVal.comp
      ((continuous_apply n).comp (continuous_subtypeVal.comp continuous_subtypeVal))
  have hfC (q : {x : Space // ((x.val 0 : unitInterval) : ℝ) ∉ C}) : f q ∉ C := by
    intro h
    exact q.property ((coord_mem_iff hC q.val n).1 h)
  have hIoo : f ⁻¹' Ioo a b = f ⁻¹' Icc a b := by
    ext q
    simp only [mem_preimage, mem_Ioo, mem_Icc]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨h1.le, h2.le⟩
    · rintro ⟨h1, h2⟩
      exact ⟨lt_of_le_of_ne h1 fun h ↦ hfC q (h ▸ haC), lt_of_le_of_ne h2 fun h ↦ hfC q (h ▸ hbC)⟩
  refine ⟨f ⁻¹' Ioo a b, ⟨?_, ?_⟩, ⟨ha2, hb1⟩, ?_⟩
  · rw [hIoo]; exact isClosed_Icc.preimage hf
  · exact isOpen_Ioo.preimage hf
  · intro q hq
    have hqW : q.val.val n ∈ W := by
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      obtain ⟨h1, h2⟩ := hq
      constructor <;> linarith
    apply hcO
    rw [mem_cylinder]
    intro i hi
    change q.val.val i ∈ U i
    rw [hcoord q.val i hi]
    exact hqW i hi

/-- Irrationality of a point of the unit interval is invariant under the tent map. -/
theorem tentInvariant_irrational : TentInvariant {x : ℝ | Irrational x} := by
  intro t
  have h2 : Irrational (2 * (t : ℝ)) ↔ Irrational (t : ℝ) := by
    simpa using irrational_natCast_mul_iff (n := 2) (x := (t : ℝ))
  have h3 : Irrational (2 - 2 * (t : ℝ)) ↔ Irrational (t : ℝ) := by
    rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, irrational_natCast_sub_iff]
    simpa using h2
  simp only [mem_ofPred_eq]
  rcases le_total (t : ℝ) (1 / 2) with h | h
  · rw [tent_of_le_half t h]; exact h2
  · rw [tent_of_half_le t h]; exact h3

/-- Rationality of a point of the unit interval is invariant under the tent map. -/
theorem tentInvariant_not_irrational : TentInvariant {x : ℝ | ¬ Irrational x} := fun t ↦
  not_congr (tentInvariant_irrational t)

/-- Every subspace of the bucket handle (that is a separable metric space) has covering dimension
at most one: it is the union of the points whose zeroth coordinate is rational and the points
whose zeroth coordinate is irrational, and each of these pieces is zero-dimensional. -/
theorem dimAtMostOneSpace_of_isInducing {X : Type u} [MetricSpace X] [SecondCountableTopology X]
    {g : X → Space} (hg : IsInducing g) : DimAtMostOneSpace X := by
  classical
  let S₁ : Set X := {x | ¬ Irrational (((g x).val 0 : unitInterval) : ℝ)}
  let S₂ : Set X := {x | Irrational (((g x).val 0 : unitInterval) : ℝ)}
  have hZ₁ : ZeroDimensionalSpace S₁ := by
    have := zeroDimensional_piece (C := {x : ℝ | Irrational x}) tentInvariant_irrational
      (fun a b hab ↦ by
        obtain ⟨r, hr, h1, h2⟩ := exists_irrational_btwn hab
        exact ⟨r, hr, h1, h2⟩)
    refine zeroDimensionalSpace_of_isInducing
      (f := fun x : S₁ ↦ (⟨g x.val, x.property⟩ :
        {y : Space // ((y.val 0 : unitInterval) : ℝ) ∉ {x : ℝ | Irrational x}})) ?_
    refine IsInducing.of_comp (g := Subtype.val) (by fun_prop) continuous_subtypeVal ?_
    exact hg.comp IsInducing.subtypeVal
  have hZ₂ : ZeroDimensionalSpace S₂ := by
    have := zeroDimensional_piece (C := {x : ℝ | ¬ Irrational x}) tentInvariant_not_irrational
      (fun a b hab ↦ by
        obtain ⟨r, h1, h2⟩ := exists_rat_btwn hab
        exact ⟨r, by simp, h1, h2⟩)
    refine zeroDimensionalSpace_of_isInducing
      (f := fun x : S₂ ↦ (⟨g x.val, fun h ↦ h x.property⟩ :
        {y : Space // ((y.val 0 : unitInterval) : ℝ) ∉ {x : ℝ | ¬ Irrational x}})) ?_
    refine IsInducing.of_comp (g := Subtype.val) (by fun_prop) continuous_subtypeVal ?_
    exact hg.comp IsInducing.subtypeVal
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional S₁ S₂
    (eq_univ_of_forall fun x ↦ by
      by_cases h : Irrational (((g x).val 0 : unitInterval) : ℝ)
      · exact Or.inr h
      · exact Or.inl h)

end BucketHandle

namespace MillerBiconnectedSet

/-- Miller's biconnected set has covering dimension at most one. This holds outright (it is
empty unless CH holds), since it is a subspace of the planar bucket handle. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace MillerBiconnectedSet := by
  refine BucketHandle.dimAtMostOneSpace_of_isInducing
    (g := fun m : MillerBiconnectedSet ↦ MillerPlane.carrierHomeomorph.symm m.val) ?_
  exact MillerPlane.carrierHomeomorph.symm.isInducing.comp IsInducing.subtypeVal

end MillerBiconnectedSet

end TopologyByExample
