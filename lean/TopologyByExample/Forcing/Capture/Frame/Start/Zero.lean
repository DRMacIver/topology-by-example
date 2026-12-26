/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Product
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Order

/-!
# Trace properties at the first cut

The coherent iteration before its first coordinate has only the empty
condition. The augmented order at this cut therefore has exactly the
preservation properties of the pattern order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureTraces
open PartitionForcing
open Capture.Trace (Budget Alphabet)

open CapturePatterns CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {X D f : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- The iteration at the empty cut is trivial. -/
theorem zero_trivial {wide : Bool} {C : Plan V wide} (I : C.Iter f ∅) :
    ∀ p ∈ I.poset.P, p = I.poset.one := by
  intro p hp
  have h := I.mem_iff.mp hp
  change p = ∅
  ext z
  refine ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
  obtain ⟨j, -, e, -, rfl⟩ := ZFSet.mem_prod.mp (h.sub hz)
  exact (ZFSet.notMem_empty _ (h.bound (mem_dom.mpr ⟨_, hz⟩))).elim

variable {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD) G) (ho : ZFSet.IsOrdinal D)

/-- The iteration plan from a generic coherent preparation on an ordinal. -/
def plan : Plan (M.extend _ hG).carrier := ⟨D, anchors hG, generic_system hG, ho⟩

variable (I : (plan hG ho).Iter f ∅)
  (hH : IsGeneric (prodPoset I.poset ((plan hG ho).sys.tail I.mem)) H)

/-- The initial augmented forcing preserves the countable subsets of old sets. -/
theorem zero_fixed :
    FixedCounts (M.extend _ hG).carrier ((M.extend _ hG).extend _ hH).carrier :=
  product_fixed hG (zero_trivial I) hH

/-- All trace properties in the extension by the initial augmented order. -/
theorem Setup.zero (s : Setup M.carrier X) :
    Setup ((M.extend _ hG).extend _ hH).carrier X :=
  s.product hG (zero_trivial I) hH

/-- Initial localization for bounds and alphabets in the prepared model. -/
theorem Setup.zero_localizes (s : Setup M.carrier X) :
    Localizes (M.extend _ hG).carrier ((M.extend _ hG).extend _ hH).carrier X :=
  s.product_localizes hG (zero_trivial I) hH

end TopologyByExample.Forcing.CaptureStart
