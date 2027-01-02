/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Psi
public import TopologyByExample.Theorems.AlphaMoving.Strong

/-!
# Products with a compactified Ψ-space

Pseudonormality after deleting infinity suffices for the compactum
to preserve α₄ and strong Fréchet–Urysohn selection in arbitrary
binary products. The same is true of every subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology OnePoint

namespace TopologyByExample.PsiPartitions.Data

open Alpha Alpha.CompactProducts

variable {I : Type} (A : Data I) {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]

/-- The remaining points are first countable. -/
theorem moving_of_pseudonormal (hp : PseudonormalSpace A.Space) (z : A.compactum) :
    MovingOpen z := by
  induction z using OnePoint.rec with
  | infty => exact A.movingOpen_of_pseudonormal hp
  | coe z =>
    apply movingOpen_of_first
    rw [nhds_coe_eq]
    infer_instance

/-- No condition on the other factor apart from α₄. -/
theorem prod_four (hp : PseudonormalSpace A.Space) (hy : Alpha.Space .four Y) :
    Alpha.Space .four (A.compactum × Y) := by
  have := A.t2Space
  have := A.frechet_of_pseudonormal hp
  exact Moving.prod clusters_regular (fun z ↦ (A.moving_of_pseudonormal hp z).tails.rows) hy

/-- The same hypothesis suffices for preserving strong selection. -/
theorem prod_strong (hp : PseudonormalSpace A.Space) (hy : StronglyFrechetUrysohn Y) :
    StronglyFrechetUrysohn (A.compactum × Y) := by
  have := A.t2Space
  have := A.frechet_of_pseudonormal hp
  exact Moving.strong clusters_regular (fun z ↦ (A.moving_of_pseudonormal hp z).tails.rows) hy

/-- Every subspace inherits both product conclusions. -/
theorem subspace_products (hp : PseudonormalSpace A.Space) {f : Z → A.compactum}
    (hf : IsEmbedding f) :
    (Alpha.Space .four Y → Alpha.Space .four (Z × Y)) ∧
    (StronglyFrechetUrysohn Y → StronglyFrechetUrysohn (Z × Y)) := by
  have he := hf.prodMap (IsEmbedding.id (X := Y))
  exact ⟨fun hy ↦ of_embedding (h := A.prod_four hp hy) he,
    fun hy ↦ (A.prod_strong hp hy).inducing he.isInducing⟩

end TopologyByExample.PsiPartitions.Data
