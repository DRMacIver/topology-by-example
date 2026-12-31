/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StarUltrafilters.ExampleInvariants
public import TopologyByExample.Theorems.StarUltrafilters.Resolution

/-!
# Many dense star-compact subspaces in the Fort example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

theorem omega_resolvable_example : OmegaResolvableSpace Example :=
  omega_resolvable code mk_target.le

theorem example_partition :
    ∃ D : firstScale.Atom → Set Example, (⋃ i, D i) = univ ∧
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧
      ∀ i, Dense (D i) ∧ StarCover.StarCompact (D i) ∧
        Full (fun x : D i ↦ eval code x.val) firstScale.bound ∧
        ∃ H : StoneCech (D i) ≃ₜ Target × (firstScale.Column → Bool),
          ∀ x, H (stoneCechUnit x) = eval code x.val :=
  resolution code mk_target.le

end

end TopologyByExample.StarUltrafilters
