/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Link

/-!
# Definability of the map from the quotient to the region forcing

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

open RandomGuess (checks checks_mem mem_checks)

/-- Evaluate membership in a pool name using only the prefix filter as
an internal set. -/
theorem mem_val {P : ForcingPoset M.carrier} (ho : P.one = ∅) (hg : IsGeneric P G)
    (ha : a ∈ pool M.carrier P.P) :
    x ∈ val G a ↔ ∃ u ∈ genericSet P G, ZFSet.pair (check ∅ x) u ∈ a := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hg.one_mem
  have h := prod_mem (checks_mem (empty_mem M.carrier) (nodes_mem aleph1In_mem)) P.P_mem
  have hs := ((mem_powersetIn h).mp ha).2
  constructor
  · intro h
    obtain ⟨c, u, hu, hug, he⟩ := Forcing.mem_val.mp h
    obtain ⟨t, -, rfl⟩ := mem_checks.mp (ZFSet.pair_mem_prod.mp (hs hu)).1
    rw [val_check h0] at he
    exact ⟨_, (mem_genericSet hg.subset).mpr hug, he ▸ hu⟩
  rintro ⟨u, hug, hu⟩
  exact Forcing.mem_val.mpr ⟨_, _, hu, (mem_genericSet hg.subset).mp hug, val_check h0 x⟩

include B

/-- The graph of the final coordinate map is definable in the prefix
extension. -/
theorem graph (hg : IsGeneric I.prev.poset G) : Definable2 (M.extend _ hg).carrier
    (fun p t ↦ p ∈ (I.quotient I.prev hg).P ∧ t = lastRegion M G X j p) :=
  (B.lastMap hg).graph

end Link


end TopologyByExample.Forcing.CaptureBranch
