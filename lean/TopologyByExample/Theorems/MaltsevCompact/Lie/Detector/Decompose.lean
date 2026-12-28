/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Positive
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Exponentiate
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Column
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Adjoint

/-!
# Decomposition of short special unitary actions

The intertwining maps for two- and three-dimensional strings allow us
to remove one nontrivial summand at a time. Orthogonal complements are
stable by the trace pairing. Any nonzero action of the coroot yields
strictly positive multiplicity in the decomposition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

namespace Action

variable (R : Action S 1)

open SpecialTwo Standard

variable {R} {I : Submodule ℂ (Mat ι)} {v : Mat ι}

attribute [local instance] tracePair

open scoped InnerProductSpace

/-- Conjugation by the integrated action on a stable subspace. -/
def onSpace (R : Action S 1) (I : Submodule ℂ (Mat ι)) (g : SU) (x : I) : I :=
  I.orthogonalProjectionOnto (R.integrate g * x.val * (R.integrate g)ᴴ)

theorem Stable.onSpace_val (hs : R.Stable I) (g : SU) (x : I) :
    (R.onSpace I g x).val = R.integrate g * x.val * (R.integrate g)ᴴ := by
  change I.starProjection _ = _
  obtain ⟨X, _, _, _, he, he'⟩ := R.integrate_log g
  have hc (Y) : ⁅R.ρ X, I.starProjection Y⁆ = I.starProjection ⁅R.ρ X, Y⁆ :=
    (project_bracket (hs X) (by rw [← R.adj]; exact hs Xᴴ) Y).symm
  have hk := intertwine_exp I.starProjection.toLinearMap (R.ρ X) (R.ρ X) hc x.val
  rw [he', he]
  exact hk.trans (by rw [ContinuousLinearMap.coe_coe, I.starProjection_mem_subspace_eq_self])

theorem OneString.shape (s : R.OneString v) (ho : R.ρ 1 = 0) :
    Shape (R.onSpace (LinearMap.range (R.column v))) 1 := by
  refine Shape.vector (LinearEquiv.ofInjective _ s.injective) fun g w ↦ Subtype.ext ?_
  rw [(s.stable ho).onSpace_val]
  exact (R.integrate_vector _ (s.intertwine ho) g w).symm

theorem TwoString.shape (s : R.TwoString v) (ho : R.ρ 1 = 0) :
    Shape (R.onSpace (LinearMap.range (R.adjointBlock v))) 4 := by
  refine Shape.matrix s.equiv fun g X ↦ Prod.ext (Subtype.ext ?_) ?_
  · rw [s.equiv_fst, R.integrate_matrix _ (s.intertwine ho)]
    exact ((s.stable ho).onSpace_val g (s.equiv X).1).symm
  · change (g.val * X * g.valᴴ).trace = X.trace
    rw [trace_mul_comm, ← mul_assoc, show g.valᴴ * g.val = 1 from g.property.1.1, one_mul]

theorem block (hs : R.Stable I) (ht : R.Short I) (ho : R.ρ 1 = 0)
    (h : ∃ x ∈ I, ⁅R.hh, x⁆ ≠ 0) :
    ∃ W ≤ I, R.Stable W ∧ W ≠ ⊥ ∧ ∃ n > 0, Shape (R.onSpace W) n := by
  obtain ⟨v, hi, hn, hw | hw⟩ := positive hs ht h
  · have s := oneString hs ht hi hn hw
    refine ⟨_, column_le hs hi, s.stable ho, ?_, 1, by decide, s.shape ho⟩
    have h₀ : R.column v ![1, 0] = v := by simp [column_apply]
    exact fun he ↦ hn (show v ∈ (⊥ : Submodule ℂ (Mat ι)) by
      rw [← he]; exact ⟨_, h₀⟩)
  · have s := twoString hs ht hi hn hw
    exact ⟨_, adjointBlock_le hs hi, s.stable ho, fun he ↦ hn
      (show v ∈ (⊥ : Submodule ℂ (Mat ι)) by rw [← he]; exact ⟨_, adjointBlock_upper⟩),
      4, by decide, s.shape ho⟩

theorem decompose {I : Submodule ℂ (Mat ι)} (hs : R.Stable I) (ht : R.Short I) (ho : R.ρ 1 = 0) :
    ∃ n, Shape (R.onSpace I) n ∧ ((∃ x ∈ I, ⁅R.hh, x⁆ ≠ 0) → 0 < n) := by
  by_cases h : ∃ x ∈ I, ⁅R.hh, x⁆ ≠ 0
  · obtain ⟨W, hw, hs', hn, n, hp, hb⟩ := block hs ht ho h
    have hk := hs.perp hs'
    obtain ⟨m, hm, _⟩ := decompose hk (ht.mono inf_le_left) ho
    refine ⟨_, Shape.sum (addPerp hw) ?_ hb hm, fun _ ↦ Nat.add_pos_left hp _⟩
    intro g x y
    apply Subtype.ext
    rw [hs.onSpace_val, addPerp_apply, addPerp_apply, hs'.onSpace_val, hk.onSpace_val,
      mul_add, add_mul]
  refine ⟨0, Shape.trivial ?_, fun ha ↦ (h ha).elim⟩
  intro g x
  apply Subtype.ext
  rw [hs.onSpace_val]
  exact R.integrate_fixed (fun X ↦ annihilate hs ho h X x.property) g
termination_by Module.finrank ℂ I
decreasing_by exact finrank_perp_lt hw hn

end Action

end TopologyByExample.MaltsevCompact.Lie
