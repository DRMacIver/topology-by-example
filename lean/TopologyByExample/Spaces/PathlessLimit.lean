/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PathlessStage

/-!
# Inverse limits of maps collapsing paths

Each path in the limit projects to a constant path at every stage, since
its projection factors through the next stage. Separability follows by
lifting a countable dense set from each stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.SequentialInverseLimit

/-- An inverse sequence of separable compact Hausdorff spaces with surjective
bonding maps has separable limit. -/
theorem separableSpace_of_surjective {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)] [∀ n, SeparableSpace (X n)]
    [∀ n, Nonempty (X n)] (f : ∀ n, C(X (n + 1), X n))
    (hs : ∀ n, Function.Surjective (f n)) : SeparableSpace (Limit f) := by
  choose lift hlift using fun n i ↦ surjective_projection f hs n (denseSeq (X n) i)
  refine ⟨range (fun a : ℕ × ℕ ↦ lift a.1 a.2), countable_range _, ?_⟩
  intro x
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨n, V, hv, hxv, sub⟩ := exists_coordinate_neighborhood f x (ho.mem_nhds hx)
  obtain ⟨_, hy, i, rfl⟩ := mem_closure_iff.mp
    (denseRange_denseSeq (X n) (projection f n x)) V hv hxv
  refine ⟨lift n i, sub ?_, ⟨(n, i), rfl⟩⟩
  rwa [mem_preimage, hlift]

/-- If every bonding map takes paths to points, so does every projection. -/
theorem totallyPathDisconnectedSpace_of_constant_paths {X : ℕ → Type*}
    [∀ n, TopologicalSpace (X n)] (f : ∀ n, C(X (n + 1), X n))
    (hk : ∀ n, ∀ γ : C(I, X (n + 1)), ∀ s t, f n (γ s) = f n (γ t)) :
    TotallyPathDisconnectedSpace (Limit f) := by
  constructor
  rintro x y ⟨γ⟩
  apply Subtype.ext
  funext n
  have h := hk n ((projection f (n + 1)).comp γ.toContinuousMap) 0 1
  change f n (projection f (n + 1) (γ 0)) = f n (projection f (n + 1) (γ 1)) at h
  rw [bonding_projection, bonding_projection, γ.source, γ.target] at h
  exact h

end TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.Pathless

open SequentialInverseLimit

private theorem fromSequence (S : ℕ → Stage) (b : ∀ n, Step (S n) (S (n + 1))) :
    ∃ Y : Stage, TotallyPathDisconnectedSpace Y ∧
      ∃ f : C(Y, (S 0).carrier), Function.Surjective f := by
  let f (n : ℕ) := (b n).f
  have hs (n) : Function.Surjective (f n) := (b n).onto
  let A (n : ℕ) : Type := (S n).carrier
  have h0 := surjective_projection (X := A) f hs 0
  let : Nontrivial (Limit (X := A) f) := h0.nontrivial
  let := separableSpace_of_surjective (X := A) f hs
  let := locallyConnectedSpace_of_monotone (X := A) f hs (fun n ↦ (b n).mono)
  exact ⟨{ carrier := Limit (X := A) f },
    totallyPathDisconnectedSpace_of_constant_paths (X := A) f (fun n ↦ (b n).kill),
    projection (X := A) f 0, h0⟩

/-- Iterating monotone resolutions that collapse paths gives a pathless
locally connected continuum mapping onto the initial stage. -/
theorem limit (h : ∀ X : Stage, ∃ Y : Stage, Nonempty (Step X Y)) (X : Stage) :
    ∃ Y : Stage, TotallyPathDisconnectedSpace Y ∧ ∃ f : C(Y, X), Function.Surjective f := by
  choose next step using h
  let S : ℕ → Stage := Nat.rec X (fun _ ↦ next)
  let b (n : ℕ) : Step (S n) (S (n + 1)) := Classical.choice (step (S n))
  exact fromSequence S b

end TopologyByExample.Pathless
