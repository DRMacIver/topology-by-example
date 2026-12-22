/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinBranches
public import TopologyByExample.Theorems.ArtinianMinTerminals
import all TopologyByExample.Theorems.ArtinianBranchChoice
import TopologyByExample.Theorems.ArtinianMarkedCaps
import TopologyByExample.Theorems.ArtinianOrdinal

/-!
# A choice of pseudonormality for extensions with isolated cut points

The branch ordinal controls the existence of nonempty countable
closed sets on the branches. The second factor of the old product
controls their existence on each closed vertical line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.MultiMarks

open Branches
open MarkedFibres.InfiniteBase (Controlled IsolatedCuts)

universe u

/-- The properties of a product with unbounded branches at the marks. -/
structure Branched (F Y E : Type u) [TopologicalSpace F] [TopologicalSpace Y]
    [TopologicalSpace E] (P : Prop) : Prop extends ChainAttachment.Agreement E (F × Y) where
  /-- There are no closed points. -/
  noClosed : ¬HasClosedPoint E
  /-- The new joints are cut points. -/
  cuts : HasCutPoint E
  /-- Every cut point is isolated. -/
  isolated : IsolatedCuts E
  /-- Each point is controlled by one neither isolated nor closed. -/
  control : Controlled (univ : Set E)
  /-- There are no nonempty closed discrete subsets. -/
  collectionwise : CollectionwiseHausdorffSpace E
  /-- A branch cannot be separated from the old subspace. -/
  notNormal : ¬NormalSpace E
  /-- Two joints have intersecting closures. -/
  notExtremal : ¬ExtremallyDisconnected E
  /-- Pseudonormality holds according to the chosen parameter. -/
  pseudo : PseudonormalSpace E ↔ P
  /-- The covering dimension test is unchanged. -/
  dimension : DimAtMostOneSpace E ↔ DimAtMostOneSpace (F × Y)

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]
  [Finite F] [Nonempty F] [T0Space F] [PreconnectedSpace F]
  [Infinite Y] [ArtinianSpace Y] [T0Space Y] [UltraconnectedSpace Y]

/-- Choose the pseudonormality of an extension with cut points but without closed points.
Countable compactness requires the positive choice. A countable nonempty closed set
in the second factor requires the negative choice. -/
theorem branch_choice (h : InitialChains Y (Nat.card F)) (hy : ¬HasClosedPoint Y)
    (hm : ¬HomeomorphismFixedPointProperty Y) (P : Prop)
    (hu : P → ∀ K : Set Y, IsClosed K → K.Nonempty → ¬K.Countable)
    (hc : CountablyCompactSpace (F × Y) → P) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, Branched F Y E P := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have hn : ¬HasClosedPoint (F × Y) := ChainAttachment.product_no_closed hy
  have hk : ¬HasCutPoint (F × Y) := no_cut hy
  have hl : RigidChainProduct.PreservesLines F Y := h.preserves
  have hus (hp : P) (ht : Countable (F × Y)) : False := by
    have : Countable Y := Function.Surjective.countable (Prod.snd_surjective (α := F))
    exact hu hp univ isClosed_univ univ_nonempty (to_countable _)
  obtain ⟨a, ha, ht, hs, hf, hloc, hcc, hll, hp⟩ := Branches.choice hn P hus hc
  have : Nonempty (Indices F Y) := nonempty
  have : Finite (Indices F Y) := finite
  let T := LowerOrdinal a
  have : UltraconnectedSpace T := HereditarilyConnectedSpace.ultraconnectedSpace
  let E := Branches (point (F := F) (Y := Y)) T
  obtain ⟨i, j, z, hne, hi, hj⟩ := common (F := F) hm
  have hin : ∃ x y : F × Y, ¬x ⤳ y ∧ ¬y ⤳ x :=
    ⟨point i, point j, fun he ↦ hne (antichain i j he),
      fun he ↦ hne (antichain j i he).symm⟩
  have hcl : ¬HasClosedPoint E := no_closed hn ht
  have hmov : PreservesOld (point (F := F) (Y := Y)) T := preserves hn hk hin
  have : PreconnectedSpace E := preconnected
  refine ⟨E, inferInstance, agreement hn hk hin antichain (permuted hl) ht hs hf hloc hcc hll,
    hcl, hasCutPoint, ChainAttachment.isolated_cuts_no_closed hcl,
    controlled_branches hmov antichain (permuted hl) (controlled_product hl (controlled h hy)),
    collectionwise hn ht, not_normal, ?_,
    pseudo_iff.trans ⟨fun hh ↦ hp.mp hh.2, fun hh ↦ ⟨hu hh, hp.mpr hh⟩⟩,
    ⟨fun d ↦ ⟨(branch_dimension le_rfl).mp d.out⟩,
      fun d ↦ ⟨(branch_dimension le_rfl).mpr d.out⟩⟩⟩
  exact MultiMarks.not_extremal (fun he ↦ hne (joint.inj he)) (open_joint i) (open_joint j)
    ((to_mark i).trans (hi.map old_closed.continuous))
    ((to_mark j).trans (hj.map old_closed.continuous))

end TopologyByExample.MultiMarks
