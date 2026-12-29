/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Space
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Capture.Frame.Patterns.Generic
import TopologyByExample.Forcing.PartitionForcing.Cardinals

/-!
# Persistence of the compactification properties

An extension that preserves the first uncountable ordinal also preserves
uncountability of old sets. Thus preservation of countable subsets of
old sets composes through such extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Space

/-- The compactification retains its properties when the first uncountable
ordinal and countable subsets of old sets are preserved. -/
@[expose] def Persists (T : Space.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W → aleph1In W = aleph1In V →
    (∀ A ∈ V, ∀ x ∈ W, x ⊆ A → IsCountableIn W x → x ∈ V) → T.Good W

variable {T : Space.{u}} {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

theorem Persists.mono (hl : T.Persists V) (hsub : V ⊆ W)
    (h1 : aleph1In W = aleph1In V)
    (hno : ∀ A ∈ V, ∀ x ∈ W, x ⊆ A → IsCountableIn W x → x ∈ V) :
    T.Persists W := by
  intro U _ hWU h1' hno'
  refine hl U (hsub.trans hWU) (h1'.trans h1) ?_
  intro A hA x hx hs hc
  have hxW := hno' A (hsub hA) x hx hs hc
  exact hno A hA x hxW hs (by_contra fun hn ↦
    PartitionForcing.not_isCountableIn_of_aleph1_eq hWU h1' hxW hn hc)

theorem Persists.of_closed (hl : T.Persists M.carrier) (hP : IsCountablyClosedIn M.carrier P)
    (hG : IsGeneric P G) : T.Good (M.extend _ hG).carrier :=
  hl _ (subset_genericExtension _ hG.one_mem) (countablyClosed_aleph1In_eq M _ hP hG)
    fun _ hA _ hx hs hc ↦ (CapturePatterns.old_countable hP hG hA hx hs hc).1

end TopologyByExample.Forcing.Tracked.Space
