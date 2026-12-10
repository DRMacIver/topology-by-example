/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.HereditaryUnicoherence
public import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Hyperspaces commute with sequential compact inverse limits

A compact set in the limit is determined by its coordinate images. Conversely, compatible
nonempty compact sets are precisely the coordinate images of their restricted inverse limit.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1984

open SequentialInverseLimit

/-- Sending a nonempty compact set to its continuous image. -/
def expMap {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q] (f : C(P, Q)) :
    C(NonemptyCompacts P, NonemptyCompacts Q) :=
  ⟨NonemptyCompacts.map f f.continuous, f.continuous.nonemptyCompacts_map⟩

/-- The hyperspace map of a compact-to-Hausdorff surjection is surjective. -/
theorem surjective_expMap {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q]
    [CompactSpace P] [T2Space Q] (f : C(P, Q)) (hf : Surjective f) : Surjective (expMap f) := by
  intro B
  let A : NonemptyCompacts P :=
    ⟨⟨f ⁻¹' (B : Set Q), (B.isCompact.isClosed.preimage f.continuous).isCompact⟩,
      B.nonempty.preimage hf⟩
  exact ⟨A, SetLike.coe_injective (image_preimage_eq _ hf)⟩

variable {P : ℕ → Type} [∀ n, TopologicalSpace (P n)]
variable (f : ∀ n, C(P (n + 1), P n))

private def imageFamily :
    C(NonemptyCompacts (Limit f), Limit (X := fun n => NonemptyCompacts (P n))
      (fun n => expMap (f n))) :=
  lift _ (fun n => expMap (projection f n)) fun n A =>
    SetLike.coe_injective (bonding_image_projection f (A : Set (Limit f)) n)

variable [∀ n, T2Space (P n)]

private theorem injective_imageFamily : Injective (imageFamily f) := by
  intro A B he
  have eqn (n : ℕ) : projection f n '' (A : Set (Limit f)) = projection f n '' B :=
    congrArg (fun u => ((projection (X := fun n => NonemptyCompacts (P n))
      (fun n => expMap (f n)) n u) : Set (P n))) he
  apply SetLike.ext
  intro x
  change x ∈ (A : Set (Limit f)) ↔ x ∈ (B : Set (Limit f))
  rw [mem_compact_iff_projections f A.isCompact,
    mem_compact_iff_projections f B.isCompact]
  simp_rw [eqn]

private theorem surjective_imageFamily : Surjective (imageFamily f) := by
  intro a
  let S (n : ℕ) := (a.val n : Set (P n))
  have he (n : ℕ) : f n '' S (n + 1) = S n :=
    congrArg SetLike.coe (a.property n)
  have hS (n : ℕ) : MapsTo (f n) (S (n + 1)) (S n) :=
    fun x hx => he n ▸ mem_image_of_mem _ hx
  let g := restrictBonding f S hS
  let j := restrictInclusion f S hS
  have hg (n : ℕ) : Surjective (g n) := by
    intro y
    have hy : y.val ∈ f n '' S (n + 1) := (he n).symm ▸ y.property
    obtain ⟨x, hx, hx'⟩ := hy
    exact ⟨⟨x, hx⟩, Subtype.ext hx'⟩
  let (n : ℕ) : CompactSpace (S n) := (a.val n).toCompactSpace
  let (n : ℕ) : Nonempty (S n) := (a.val n).toNonempty
  let A : NonemptyCompacts (Limit f) :=
    ⟨⟨range j, isCompact_range j.continuous⟩, range_nonempty _⟩
  refine ⟨A, Subtype.ext (funext fun n => SetLike.ext fun x => ?_)⟩
  change x ∈ projection f n '' range j ↔ x ∈ S n
  constructor
  · rintro ⟨_, ⟨z, rfl⟩, rfl⟩
    exact (z.val n).property
  · intro hx
    obtain ⟨z, hz⟩ := surjective_projection (X := fun n => S n) g hg n ⟨x, hx⟩
    exact ⟨j z, mem_range_self _, congrArg Subtype.val hz⟩

/-- The nonempty compact subsets of a compact Hausdorff inverse limit form the inverse
limit of the nonempty hyperspaces of its stages. -/
def expLimitHomeo [∀ n, CompactSpace (P n)] :
    NonemptyCompacts (Limit f) ≃ₜ
      Limit (X := fun n => NonemptyCompacts (P n)) (fun n => expMap (f n)) :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (imageFamily f) ⟨injective_imageFamily f, surjective_imageFamily f⟩)
    (imageFamily f).continuous

end TopologyByExample.OpenProblems.Solutions.TbeOp1984
