/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Basic

/-!
# Uniqueness of rows read from the same filter

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

/-- Two binary sequences read from the same table at the same row coincide. -/
theorem Reads.unique {T g ξ x y : ZFSet.{u}} (h : Reads T g ξ x) (h' : Reads T g ξ y)
    (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y) :
    x = y := by
  ext z
  constructor
  · intro hz
    obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hz)
    exact (h' n hn b hb).mpr ((h n hn b hb).mp hz)
  intro hz
  obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hy.1 hz)
  exact (h n hn b hb).mpr ((h' n hn b hb).mp hz)

end TopologyByExample.Forcing.FreeQSet
