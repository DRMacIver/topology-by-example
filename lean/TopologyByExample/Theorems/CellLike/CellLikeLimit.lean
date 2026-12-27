/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CubeContraction

/-!
# Cell-like inverse limits

An inverse sequence of nonempty compact metrizable spaces
whose bonding maps are homotopic to constants has a cell-like
limit. The result also applies to compatible closed subsets of
the stages and their restricted bonding maps.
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

variable [∀ i, CompactSpace (X i)] [∀ i, MetrizableSpace (X i)]

theorem compactum_threads {S : ∀ i, Set (X i)} (hc : ∀ i, IsClosed (S i))
    (he : ∀ i, (S i).Nonempty) (hm : ∀ i, MapsTo (f i) (S (i + 1)) (S i))
    (h : ∀ i, ContractsWithin (fun x : S (i + 1) ↦ f i x.val) (S i)) :
    Compactum (threads f S) := by
  have : ∀ i, Nonempty (X i) := fun i ↦ (he i).nonempty
  have : Nonempty (threads f S) := (nonempty_threads f hc he hm).to_subtype
  have : CompactSpace (threads f S) := isCompact_iff_compactSpace.mp
    (closed_threads f hc).isCompact
  obtain ⟨M⟩ := Models.exists_models X
  exact Compactum.of_embedding (M.continuous_coordinates f S) (M.injective_coordinates f S)
    (M.contracts_neighborhood f S hc hm h) continuous_flatten injective_flatten

theorem compactum [∀ i, Nonempty (X i)]
    (h : ∀ i, ContractsWithin (f i) univ) : Compactum (Limit f) := by
  let S := fun i ↦ (univ : Set (X i))
  have hs : threads f S = univ := eq_univ_of_forall fun _ _ ↦ trivial
  have hc : Compactum (threads f S) := compactum_threads f (S := S)
    (fun _ ↦ isClosed_univ) (fun _ ↦ univ_nonempty) (fun _ _ _ ↦ trivial)
    (fun i ↦ (h i).pre continuous_subtypeVal)
  rw [hs] at hc
  exact hc.of_homeomorph (Homeomorph.Set.univ _).symm

end Inverse

end TopologyByExample.CellLike
