/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidGapCompact
public import TopologyByExample.Theorems.RigidMetricBouquet

/-!
# A noncompact metric bouquet with repeated arms

Permutations among equal copies of each punctured square preserve the
uniform distance. Thus all the homeomorphisms of the punctured sum
extend across the centre of the metric bouquet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval Equiv
open scoped UniformConvergence

namespace TopologyByExample.RepeatedBouquet.Uniform

open PuncturedRigidSquareSum (puncture)

local instance : MetrizableSpace RigidSquare := RigidSquare.metrizableSpace
/-- A compatible metric for measuring distances along each arm. -/
local instance squareMetric : MetricSpace RigidSquare := metrizableSpaceMetric RigidSquare
/-- Use the uniformity from the chosen compatible metric. -/
local instance : UniformSpace RigidSquare := squareMetric.toUniformSpace

/-- The label of a copy does not affect the point at which it is attached. -/
def mark (n : ℕ) (i : I × Fin n) : RigidSquare := puncture i.1

/-- The uniform bouquet with a fixed multiplicity at every height. -/
def Space (n : ℕ) := MetricBouquet.Space (mark n)

instance (n : ℕ) : TopologicalSpace (Space n) :=
  inferInstanceAs (TopologicalSpace (MetricBouquet.Space (mark n)))

instance (n : ℕ) [NeZero n] : Nonempty (Space n) := ⟨MetricBouquet.centre (mark n)⟩

/-- The topology inherited from the space of functions is metrizable. -/
theorem metrizable (n : ℕ) : MetrizableSpace (Space n) :=
  inferInstanceAs (MetrizableSpace (MetricBouquet.Space (mark n)))

/-- The arms are connected and share the centre. -/
theorem preconnected (n : ℕ) [NeZero n] : PreconnectedSpace (Space n) := by
  let := RigidSquare.preconnectedSpace
  exact MetricBouquet.preconnectedSpace (mark n)

variable {n : ℕ}

private def relabel (π : I → Perm (Fin n)) : Perm (I × Fin n) where
  toFun i := (i.1, π i.1 i.2)
  invFun i := (i.1, (π i.1).symm i.2)
  left_inv := by rintro ⟨i, j⟩; simp
  right_inv := by rintro ⟨i, j⟩; simp

private def reindex (π : I → Perm (Fin n)) (f : MetricBouquet.Space (mark n)) :
    MetricBouquet.Space (mark n) := by
  refine ⟨UniformFun.ofFun (UniformFun.toFun f.val ∘ (relabel π).symm), ?_⟩
  obtain ⟨i, hi⟩ := f.property
  refine ⟨relabel π i, ?_⟩
  exact fun j hj ↦ hi _ fun h ↦ hj ((relabel π).symm_apply_eq.mp h)

private theorem continuous_reindex (π : I → Perm (Fin n)) : Continuous (reindex π) := by
  have h : LipschitzWith 1 (fun f : (I × Fin n) →ᵤ RigidSquare ↦
      UniformFun.ofFun (UniformFun.toFun f ∘ (relabel π).symm)) :=
    UniformFun.lipschitzWith_iff.mpr fun i ↦ UniformFun.lipschitzWith_eval _
  exact (h.continuous.comp continuous_subtypeVal).subtype_mk _

private theorem inverse (π : I → Perm (Fin n)) :
    LeftInverse (reindex (fun i ↦ (π i).symm)) (reindex π) := by
  intro f
  apply Subtype.ext
  apply UniformFun.toFun.injective
  funext i
  change UniformFun.toFun f.val ((relabel π).symm (relabel π i)) = _
  rw [Equiv.symm_apply_apply]

/-- Permutations of duplicate labels extend by reindexing coordinates. -/
theorem extends_relabel (π : I → Perm (Fin n)) :
    ∃ h : Space n ≃ₜ Space n, ∀ x : Arms (Embedding.refl I) n,
    h (MetricBouquet.incl (mark n) x) =
      MetricBouquet.incl (mark n) (permute (Embedding.refl I) π x) := by
  classical
  let : DecidableEq (I × Fin n) := Classical.typeDecidableEq _
  refine ⟨⟨⟨reindex π, reindex fun i ↦ (π i).symm, inverse π,
    inverse (fun i ↦ (π i).symm)⟩, continuous_reindex π,
      continuous_reindex (fun i ↦ (π i).symm)⟩, ?_⟩
  rintro ⟨j, x⟩
  apply Subtype.ext
  apply UniformFun.toFun.injective
  funext i
  change update (mark n) j x.val ((relabel π).symm i) = update (mark n) (relabel π j) x.val i
  by_cases h : i = relabel π j
  · simp only [h, Equiv.symm_apply_apply, update_self]
  rw [update_of_ne (mt (relabel π).symm_apply_eq.mp h), update_of_ne h]
  rfl

/-- Only the centre has no separable neighbourhood. -/
theorem fixes (n : ℕ) [NeZero n] (h : Space n ≃ₜ Space n) :
    h (MetricBouquet.centre (mark n)) = MetricBouquet.centre (mark n) := by
  let := RigidSquare.separableSpace
  let : Uncountable I := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
    exact Cardinal.aleph0_lt_continuum
  exact MetricBouquet.fixes_centre (mark n)
    (fun i ho ↦ RigidSquare.not_hasIsolatedPoint ⟨mark n i, ho⟩) h

/-- Independent permutations of the copies extend to the bouquet. -/
def chart (n : ℕ) [NeZero n] : Chart (Embedding.refl I) n (Space n) where
  centre := MetricBouquet.centre (mark n)
  incl := MetricBouquet.incl (mark n)
  emb := MetricBouquet.embedding (mark n)
  cover := MetricBouquet.range_incl (mark n)
  fixes := fixes n
  extend := extends_relabel

end TopologyByExample.RepeatedBouquet.Uniform
