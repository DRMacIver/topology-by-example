/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Closed
public import TopologyByExample.Forcing.Tracked.Limit
public import TopologyByExample.Forcing.Tracked.Joint
public import TopologyByExample.Forcing.Tracked.Persists
public import TopologyByExample.Forcing.CompactChains.Stage
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Closure at the remainder through the iteration

The properties of the compactification persist in extensions preserving
the first uncountable ordinal and adding no countable sets of old objects.
Induction on the iteration now handles closure along the fibres, using
the two sorts of orders at successors and fusion at limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open ProperIteration NoNewReals CompactPoints.Cells

variable {M : CTM.{u}} {T : Space.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

theorem Space.Stable.stage {C : ∀ W : Set ZFSet.{u}, [TransitiveModel W] → Prop}
    (hl : Space.Stable M.carrier C) (hprop : CSIterAllProper M S)
    {a : ZFSet.{u}} {ha : a ∈ insert κ κ} (hno : NoNew (csIterPoset M S ha))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S ha) G) :
    C (M.extend _ hG).carrier :=
  hl _ (subset_genericExtension _ hG.one_mem) (aleph1_stage hprop ha hG) (hno _ hG)

/-- Closure along the fibres persists at every stage if the posets with
joint presentations preserve it at a single step. -/
theorem close_iteration (hT : T.Good M.carrier) (hc : T.Close M.carrier)
    (hl : Space.Stable M.carrier T.Good) (hprop : CSIterAllProper M S)
    (hno : ∀ {a} (ha : a ∈ insert κ κ), NoNew (csIterPoset M S ha))
    (hs : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q ∨
      ∃ A : Presentation Q, Joint N.carrier T A.R A.k A.I)
    (hstep : ∀ (N : CTM.{u}) (Q : ForcingPoset N.carrier) (A : Presentation Q),
      T.Good N.carrier → T.Close N.carrier → Joint N.carrier T A.R A.k A.I →
        ∀ G (hG : IsGeneric Q G), T.Close (N.extend _ hG).carrier) :
    ∀ a (ha : a ∈ insert κ κ) G (hG : IsGeneric (csIterPoset M S ha) G),
      T.Close (M.extend _ hG).carrier := by
  refine ProperPreservation.extension_induction (C := fun N ↦ T.Close N.carrier) hc ?_ ?_
  · intro a ha G hG ih H hH
    have hg := hl.stage hprop (hno _) hG
    rcases hs.stage a ha G hG with h | ⟨A, h⟩
    · exact close_of_closed hg ih h hH
    exact hstep _ _ A hg ih h H hH
  · intro a ha hne hlim ih G hG
    exact Space.close_limit hprop hT hc hne hlim (fun _ _ ↦ hno) ih hG

end TopologyByExample.Forcing.Tracked
