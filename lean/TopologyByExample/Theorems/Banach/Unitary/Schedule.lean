/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Stages
public import Mathlib.Data.Nat.Pairing

/-!
# Scheduling all allowed values

The generators with fixed first pairing coordinate have values dense
in a common open neighborhood, and act almost trivially on a prescribed
finite collection of orbit vectors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup hiding map_inv map_mul map_one

universe u v w z

open TopologyByExample.Banach.Unitary TopologicalSpace

variable {G : Type w} [Group G] [MetricSpace G] {n k : ℕ} [SeparableSpace G]

/-- A fixed dense sequence in a set containing the identity. -/
def sample (U : Set G) (h : 1 ∈ U) : ℕ → G :=
  haveI : Nonempty U := ⟨⟨1, h⟩⟩
  Subtype.val ∘ denseSeq U

theorem sample_mem (U : Set G) (h : 1 ∈ U) (j : ℕ) : sample U h j ∈ U := by
  have : Nonempty U := ⟨⟨1, h⟩⟩
  exact (denseSeq U j).property

theorem sample_dense (U : Set G) (h : 1 ∈ U) : U ⊆ closure (range (sample U h)) := by
  have : Nonempty U := ⟨⟨1, h⟩⟩
  rw [sample, range_comp]
  exact Subtype.dense_iff.mp (denseRange_denseSeq U)

theorem sample_eq {U V : Set G} {h : 1 ∈ U} {h' : 1 ∈ V} (e : U = V) (j : ℕ) :
    sample U h j = sample V h' j := by subst V; rfl

namespace Stage

variable (S : Stage G n)

/-- The scalar coefficient used throughout the construction. -/
def coeff (w : Γ) : ℂ := ⟪S.v, S.π w S.v⟫_ℂ

omit [SeparableSpace G] in
theorem coeff_pair (x y : Γ) : S.coeff (x⁻¹ * y) = ⟪S.π x S.v, S.π y S.v⟫_ℂ := by
  rw [coeff, map_mul, map_inv, LinearIsometryEquiv.inner_map_eq_flip]
  rfl

variable [IsTopologicalGroup G] [IsIsometricSMul G G]

/-- At step n use the two coordinates of n as test index and sample index. -/
def step : Stage G (n + 1) :=
  let t := S.test n.unpair.1 (Nat.unpair_left_le n)
  S.advance t _ (sample_mem t.U t.one n.unpair.2)

theorem step_test (hk : k ≤ n) :
    (S.step.test k (hk.trans n.le_succ)).U = (S.test k hk).U :=
  S.test_advance _ _ (sample_mem _ _ _) _ hk

theorem step_target {w : Γ} (hw : w ∈ level n) : S.step.τ w = S.τ w :=
  adjoinTarget_old _ _ hw

theorem step_coeff {w : Γ} (hw : w ∈ level n) : S.step.coeff w = S.coeff w := by
  let t := S.test n.unpair.1 (Nat.unpair_left_le n)
  exact (t.comparison (sample_mem t.U t.one n.unpair.2)).coefficient w hw

theorem step_generator :
    S.step.τ (of n) = let t := S.test n.unpair.1 (Nat.unpair_left_le n)
      sample t.U t.one n.unpair.2 := adjoinTarget_of _ _ _

theorem step_trained {w : Γ} (hw : w ∈ train n.unpair.1) :
    S.step.coeff (w⁻¹ * (of n * w)) = (factor n.unpair.1 : ℂ) := by
  rw [coeff_pair, map_mul]
  exact (S.test n.unpair.1 (Nat.unpair_left_le n)).trained S.hv (Nat.unpair_left_le n) hw

end Stage

variable [IsTopologicalGroup G] [IsIsometricSMul G G]

/-- The entire sequence of finite stages. -/
def run (G : Type w) [Group G] [MetricSpace G] [SeparableSpace G] [IsTopologicalGroup G]
    [IsIsometricSMul G G] : ∀ n, Stage G n :=
  Nat.rec (Stage.start G) (fun _ S ↦ S.step)

end TopologyByExample.Banach.FreeStage
