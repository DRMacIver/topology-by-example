/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.HomologySum

/-!
# Naturality of connecting maps for inclusions of stars

Including a family of legs of a star relabels the corresponding summands
in the Mayer–Vietoris boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon.Hub

open Bridge

variable {ι κ X : Type} [TopologicalSpace X] {A Y : ι → Type}
  [∀ i, TopologicalSpace (A i)] [∀ i, TopologicalSpace (Y i)]
  (f : ∀ i, C(A i, X)) (g : ∀ i, C(A i, Y i)) (u : κ → ι)

theorem delta_reindex (n : ℕ)
    (z : H (Hub (fun j ↦ f (u j)) (fun j ↦ g (u j))) (n + 1)) :
    hmap (collect fun j ↦ summand A (u j)) n
        (delta (collect fun j ↦ f (u j)) (family fun j ↦ g (u j)) n z) =
      delta (collect f) (family g) n (hmap (reindex f g u) (n + 1) z) :=
  delta_map (f := collect fun j ↦ f (u j)) (g := family fun j ↦ g (u j))
    (f' := collect f) (g' := family g) (.id _) (collect fun j ↦ summand Y (u j))
    (collect fun j ↦ summand A (u j)) (fun _ ↦ rfl) (fun _ ↦ rfl) n z

end TopologyByExample.CWOctagon.Hub
