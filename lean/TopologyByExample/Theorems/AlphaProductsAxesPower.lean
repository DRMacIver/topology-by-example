/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsAxesFinite
public import TopologyByExample.Theorems.AlphaProductsStrongPower
import all TopologyByExample.Theorems.AlphaProductsStrongPower

/-!
# Countable strong fan tightness in the full power of the axes

Reducing each closure to countably many candidates permits the
simultaneous selection theorem to apply. The two-stage limit is
enough to witness closure of the chosen range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Axes

open Crossed

variable {I : Type} {P : Supports I}

/-- In the countable power a single selection still preserves closure. -/
theorem power (H : Complete P) : FanTightness .one (ℕ → Point P) := by
  have hn : CountableNetwork (ℕ → Point P) :=
    CountableNetwork.power_iff.mpr CountableNetwork.of_countable
  have hl : LocallyCountableNetwork (ℕ → Point P) := LocallyCountableNetwork.of_global
  have ht : CountablyTightSpace (ℕ → Point P) := Cardinals.tightness_of_locallyCountableNetwork
  constructor
  intro x S hs
  choose u hu hx using fun n ↦ Strong.enumerate x (S n) (hs n)
  let s (a : ℕ × ℕ) := u a.1 a.2
  obtain ⟨v, hv, hv'⟩ := select H (s := s) hx
  let r (n) := (v n).1
  let m (k) := (v (invFun r k)).2
  refine ⟨fun k ↦ {u k (m k)}, fun k ↦ singleton_subset_iff.mpr (hu _ _),
    fun k ↦ CoverGames.Size.allows_singleton .one _, mem_closure_iff_nhds.mpr ?_⟩
  intro W hW
  obtain ⟨n, hn⟩ := Strong.blocks_exists (hv'.limit.eventually (eventually_mem_set.mpr hW))
  refine ⟨u (v n).1 (v n).2, hn, mem_iUnion.mpr ⟨r n, ?_⟩⟩
  change u (r n) (v n).2 = u (r n) (v (invFun r (r n))).2
  rw [leftInverse_invFun (show Injective r from hv.injective) n]

end TopologyByExample.Alpha.Axes
