/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidGapFinite
public import TopologyByExample.Theorems.RigidGapCentre

/-!
# Connected noncompact metric spaces with a finite symmetry group

A uniform metric bouquet of rigid squares, with a single repeated height.
The number of distinct heights can be countable or uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval Equiv
open scoped UniformConvergence

namespace TopologyByExample.ThinBouquet

open PuncturedRigidSquareSum (puncture Fiber)

/-- A countably infinite set of distinct nonzero heights. -/
def sequence : ℕ ↪ Height := Infinite.natEmbedding _

/-- All nonzero heights, with no repetitions. -/
def allHeights : Height ↪ Height := Embedding.refl _

variable {J : Type} (p : J ↪ Height) (n : ℕ)

namespace Uniform

local instance : MetrizableSpace RigidSquare := RigidSquare.metrizableSpace
/-- A compatible metric on a square. -/
local instance squareMetric : MetricSpace RigidSquare := metrizableSpaceMetric RigidSquare
/-- The uniformity of the chosen square metric. -/
local instance : UniformSpace RigidSquare := squareMetric.toUniformSpace
local instance : CompactSpace RigidSquare := RigidSquare.compactSpace
local instance : Nontrivial RigidSquare := RigidSquare.nontrivial
local instance : PreconnectedSpace RigidSquare := RigidSquare.preconnectedSpace

/-- The point of attachment in each copy. -/
abbrev mark (i : J ⊕ Fin n) : RigidSquare := puncture (height p n i)

/-- The uniform bouquet with a single repeated height. -/
def Space := MetricBouquet.Space (mark p n)

instance : TopologicalSpace (Space p n) :=
  inferInstanceAs (TopologicalSpace (MetricBouquet.Space (mark p n)))

instance [Infinite J] : Nonempty (Space p n) := ⟨MetricBouquet.centre (mark p n)⟩

/-- The uniform metric induces this topology. -/
theorem metrizable : MetrizableSpace (Space p n) :=
  inferInstanceAs (MetrizableSpace (MetricBouquet.Space (mark p n)))

/-- The arms are connected and have their centre in common. -/
theorem preconnected [Infinite J] : PreconnectedSpace (Space p n) :=
  MetricBouquet.preconnectedSpace (mark p n)

/-- No compact neighbourhood of the centre exists. -/
theorem not_compact [Infinite J] : ¬CompactSpace (Space p n) := by
  intro h
  exact MetricBouquet.not_compact_nhds (mark p n) (isCompact_univ (X := Space p n))
    Filter.univ_mem

variable {n}

private def reindex (s : Perm (Fin n)) (f : MetricBouquet.Space (mark p n)) :
    MetricBouquet.Space (mark p n) := by
  let e := Equiv.sumCongr (Equiv.refl J) s
  refine ⟨UniformFun.ofFun (UniformFun.toFun f.val ∘ e.symm), ?_⟩
  obtain ⟨i, hi⟩ := f.property
  refine ⟨e i, fun j hj ↦ ?_⟩
  have hm : mark p n (e.symm j) = mark p n j := by cases j <;> rfl
  exact (hi _ (mt e.symm_apply_eq.mp hj)).trans hm

private theorem continuous_reindex (s : Perm (Fin n)) : Continuous (reindex p s) := by
  let e := Equiv.sumCongr (Equiv.refl J) s
  have h : LipschitzWith 1 (fun f : (J ⊕ Fin n) →ᵤ RigidSquare ↦
      UniformFun.ofFun (UniformFun.toFun f ∘ e.symm)) :=
    UniformFun.lipschitzWith_iff.mpr fun i ↦ UniformFun.lipschitzWith_eval _
  exact (h.continuous.comp continuous_subtypeVal).subtype_mk _

private theorem inverse (s : Perm (Fin n)) : LeftInverse (reindex p s.symm) (reindex p s) := by
  intro f
  apply Subtype.ext
  apply UniformFun.toFun.injective
  funext i
  let e := Equiv.sumCongr (Equiv.refl J) s
  change UniformFun.toFun f.val (e.symm (e i)) = _
  rw [Equiv.symm_apply_apply]

/-- Reindexing the repeated copies extends each permutation over the centre. -/
theorem extends_relabel (s : Perm (Fin n)) : ∃ h : Space p n ≃ₜ Space p n, ∀ x : Arms p n,
    h (MetricBouquet.incl (mark p n) x) = MetricBouquet.incl (mark p n) (move p s x) := by
  classical
  let : DecidableEq (J ⊕ Fin n) := Classical.typeDecidableEq _
  refine ⟨⟨⟨reindex p s, reindex p s.symm, inverse p s, inverse p s.symm⟩,
    continuous_reindex p s, continuous_reindex p s.symm⟩, ?_⟩
  rintro ⟨j, x⟩
  apply Subtype.ext
  apply UniformFun.toFun.injective
  funext i
  let e := Equiv.sumCongr (Equiv.refl J) s
  have ht : update (mark p n) j x.val (e.symm i) = update (mark p n) (e j) x.val i := by
    by_cases h : i = e j
    · simp only [h, Equiv.symm_apply_apply, update_self]
    rw [update_of_ne (mt e.symm_apply_eq.mp h), update_of_ne h]
    cases i <;> rfl
  cases j <;> exact ht

/-- All homeomorphisms are induced by permutations of the copies at zero. -/
def chart (n : ℕ) [Infinite J] : Chart p n (Space p n) where
  centre := MetricBouquet.centre (mark p n)
  incl := MetricBouquet.incl (mark p n)
  emb := MetricBouquet.embedding (mark p n)
  cover := MetricBouquet.range_incl (mark p n)
  fixes := MetricBouquet.fixes_centre_of_infinite (mark p n)
  extend := extends_relabel p

/-- Countably many arms suffice for a separable bouquet. -/
theorem separable (n : ℕ) [Infinite J] [Countable J] : SeparableSpace (Space p n) := by
  let := RigidSquare.secondCountableTopology
  let b := chart p n
  obtain ⟨S, hs, hd⟩ := exists_countable_dense (Arms p n)
  refine ⟨⟨insert b.centre (b.incl '' S), (hs.image _).insert _, fun y ↦ ?_⟩⟩
  by_cases he : y = b.centre
  · exact subset_closure (mem_insert_iff.mpr (Or.inl he))
  obtain ⟨x, rfl⟩ := (show y ∈ range b.incl by rw [b.cover]; exact he)
  exact closure_mono (subset_insert _ _) (image_closure_subset_closure_image
    b.emb.continuous ⟨_, hd x, rfl⟩)

end Uniform

end TopologyByExample.ThinBouquet
