/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CubeModels

/-!
# Compact cylinders about a space of threads

At level n allow all sequences of cubes whose initial segment
through n comes from a point in the prescribed nth subset.
Compatibility of the subsets makes the cylinders nested.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace

namespace Inverse

variable {X : ℕ → Type*} [∀ i, TopologicalSpace (X i)]
  (f : ∀ i, C(X (i + 1), X i))

namespace Models

variable [∀ i, Nonempty (X i)] (M : Models X) (S : ∀ i, Set (X i))

/-- Allowed cube prefixes, with unrestricted tails. -/
def initial (n : ℕ) : Set (ℕ → Cube) :=
  {z | ∃ x ∈ S n, ∀ i ≤ n, z i = M.e i (extend f n x i)}

theorem closed_initial [∀ i, CompactSpace (X i)] (hc : ∀ i, IsClosed (S i)) (n : ℕ) :
    IsClosed (M.initial f S n) := by
  have : CompactSpace (S n) := isCompact_iff_compactSpace.mp (hc n).isCompact
  let K := {u : ↥(S n) × (ℕ → Cube) | ∀ i ≤ n, u.2 i = M.e i (extend f n u.1.val i)}
  have hk : IsClosed K := by
    simp only [K, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply i).comp continuous_snd)
        ((M.embedding i).continuous.comp ((continuous_apply i).comp ((continuous_extend f n).comp
          (continuous_subtypeVal.comp continuous_fst))))
  have eq : M.initial f S n = Prod.snd '' K := by
    ext z
    constructor
    · rintro ⟨x, hx, ex⟩
      exact ⟨(⟨x, hx⟩, z), ex, rfl⟩
    · rintro ⟨⟨x, z⟩, hz, rfl⟩
      exact ⟨_, x.property, hz⟩
  rw [eq]
  exact isClosedMap_snd_of_compactSpace _ hk

theorem antitone_initial (hm : ∀ i, MapsTo (f i) (S (i + 1)) (S i)) :
    Antitone (M.initial f S) := by
  refine antitone_nat_of_succ_le fun n z hz ↦ ?_
  obtain ⟨x, hx, ex⟩ := hz
  refine ⟨_, hm n hx, fun i hi ↦ ?_⟩
  rw [ex i (hi.trans (Nat.le_succ n))]
  apply congrArg
  refine earlier f hi (antitone_prefix f (Nat.le_succ n) (extend_mem f _ _))
    (extend_mem f _ _) ?_
  rw [← extend_mem f (n + 1) x n (Nat.lt_succ_self n), extend_last, extend_last]

theorem iInter_initial :
    (⋂ n, M.initial f S n) = range (M.coordinates f S) := by
  ext z
  constructor
  · intro hz
    choose x hx ex using fun n ↦ show ∃ x ∈ S n, ∀ i ≤ n,
      z i = M.e i (extend f n x i) from mem_iInter.mp hz n
    have eq (n) : z n = M.e n (x n) := by rw [ex n n le_rfl, extend_last]
    have ht (n) : f n (x (n + 1)) = x n := by
      apply (M.embedding n).injective
      have e := ex (n + 1) n (Nat.le_succ n)
      rw [← extend_mem f (n + 1) (x (n + 1)) n (Nat.lt_succ_self n), extend_last] at e
      exact e.symm.trans (eq n)
    exact ⟨⟨⟨x, ht⟩, hx⟩, (funext eq).symm⟩
  · rintro ⟨x, rfl⟩
    exact mem_iInter.mpr fun n ↦ ⟨x.val.val n, x.property n,
      fun _ hi ↦ congrArg _ (extend_projection f x.val hi).symm⟩

end Models

end Inverse

end TopologyByExample.CellLike
