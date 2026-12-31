/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Coverage
public import TopologyByExample.Forcing.Tracked.Boundary.Restores
public import TopologyByExample.Forcing.Tracked.BoundaryCluster

/-!
# Applying the algebra condition in a completed path space

Once the path space has been reconstructed, coverage of compact sets of
branches gives both recurrence of hit codes and restoration of the algebra
condition after a step introducing no countable subsets of old sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}} {H : ZFSet.{u}}

/-- The two preservation conclusions obtained from a completed path space. -/
theorem cluster_and_restores (hA : A.T.Internal V) (h : (space V H).Good V)
    (hl : A.Lifting (space V H)) (hj : A.J = exceptions V)
    (hs : Splits V H (aleph1In V)) (hf : Lines V H (aleph1In V))
    (hn : ∀ p ∈ A.T.R, ∀ a ∈ aleph1In V, ∃ x ∈ A.T.X, A.T.At p a x)
    (ho : A.Holds V) (hp : (space V H).Persists V) :
    A.Cluster V ∧ A.Restores (space V H) V := by
  have hc := covered_of_holds hA h hl hj hs hf hn ho
  have hk : branches V ⊆ A.T.K := fun _ hx ↦ hl.oldR
    (hl.rem ▸ (show _ ∈ (space V H).R from hx))
  exact ⟨cluster_of_lines hA hj hk h hs hf hl.trace hl.lift (represent_hit hA h hl.trace) hc,
    restores_of_covered hA h hl hj rfl hp hc⟩

end TopologyByExample.Forcing.Tracked.Boundary
