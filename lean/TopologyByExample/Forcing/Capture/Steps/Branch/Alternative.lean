/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Requests
public import TopologyByExample.Forcing.Capture.Steps.Branch.Fixed
public import TopologyByExample.Forcing.Capture.Frame.Start.Choice
public import TopologyByExample.Forcing.Capture.Steps.Cone.Order

/-!
# Discharging a tree request with a positive cone

Forcing with a tree adds a branch but might destroy the chain condition
of the trace algebra. In that case one finite power supplies a positive
cone forcing an uncountable antichain of old tree regions. Both choices
discharge the request, and both are ccc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel


open CaptureStart CaptureTraces

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X T : ZFSet.{u}}

/-- The alternative for an arbitrary ccc order adding no countable subsets
of ground sets. The second conclusion uses the actual restricted forcing. -/
theorem alternative (hp : HasCCC M.carrier P) (hx : X ∈ M.carrier)
    (hc : TraceCCC M.carrier X)
    (hf : ∀ G, ∀ hg : IsGeneric P G, FixedCounts M.carrier (M.extend _ hg).carrier) :
    (∀ G, ∀ hg : IsGeneric P G, TraceCCC (M.extend _ hg).carrier X) ∨
      ∃ n, ∃ C : PositiveCone M.carrier X n,
        ∀ G, ∀ hg : IsGeneric C.poset G, P.FailsCCCIn (M.extend _ hg).carrier := by
  rcases traceCCC_or_cone hp hx hc hf with h | ⟨n, hn, hpos, b, hb, h⟩
  · exact .inl h
  let C : PositiveCone M.carrier X n := ⟨hx, hn, b, hb⟩
  refine .inr ⟨n, C, ?_⟩
  apply (ForcingPoset.forall_below_iff (Q := positiveOrder hx (trans omega_mem hn) hpos)
    hb (fun W ↦ P.FailsCCCIn W.carrier)).mpr
  exact fun _ hg he ↦ ⟨_, h _ hg he⟩

/-- A tree request can always be discharged by a trace-preserving tree
step or by a positive cone. -/
theorem tree_or_cone (hx : X ∈ M.carrier) (hc : TraceCCC M.carrier X) :
    let J := effective_tall (V := M.carrier) (X := T) rfl
    (∀ G, ∀ hg : IsGeneric J.poset G,
      TraceCCC (M.extend _ hg).carrier X ∧ Resolved M.carrier (M.extend _ hg).carrier T) ∨
    ∃ n, ∃ C : PositiveCone M.carrier X n,
      ∀ G, ∀ hg : IsGeneric C.poset G, Resolved M.carrier (M.extend _ hg).carrier T := by
  intro J
  rcases alternative J.ccc hx hc (fun _ hg ↦ J.fixed hg) with h | ⟨n, C, h⟩
  · exact .inl fun G hg ↦ ⟨h G hg, .inl ⟨G, hg, genericSet_mem_genericExtension _ hg.toIsFilter⟩⟩
  exact .inr ⟨n, C, fun G hg ↦ .inr (h G hg)⟩

end TopologyByExample.Forcing.CaptureBranch
