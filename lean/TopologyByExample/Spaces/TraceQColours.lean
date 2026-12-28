/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceQSpace
public import TopologyByExample.Theorems.OmegaResolvable
import Mathlib.Data.Nat.Pairing

/-!
# Disjoint dense sets in the trace table

The values in one column can be prescribed in any unbounded subset
of the natural numbers without losing density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.TraceQSpace

/-- Group rows by the first projection of a fixed column. -/
theorem omegaResolvable : OmegaResolvableSpace Point := by
  classical
  let t : Tag := .inr ∅
  let c (x : Point) := (Nat.unpair (table x t)).1
  refine ⟨fun i ↦ c ⁻¹' {i}, fun i ↦ dense_iff_inter_open.mpr ?_, ?_⟩
  · rintro U hu ⟨x, hx⟩
    obtain ⟨T, H, hh, -, hs⟩ := hu x hx
    let n := T.sup bound + 1
    obtain ⟨y, hy, he⟩ := outside _ ((T.countable_toSet.image Prod.fst).insert t)
      (fun _ ↦ Nat.pair i n) H ((mk_le_aleph0_iff.mpr hh.to_subtype).trans aleph0_le_continuum)
    refine ⟨y, hs ⟨hy, fun p hp h ↦ ?_⟩, ?_⟩
    · have hn : bound p < n := Nat.lt_succ_of_le (Finset.le_sup hp)
      exact hn.not_ge ((Nat.right_le_pair i n).trans
        ((he _ (.inr (mem_image_of_mem Prod.fst hp))).symm.trans_le h.2))
    · change (Nat.unpair (table y t)).1 = i
      rw [he _ (mem_insert _ _), Nat.unpair_pair]
  exact fun i j hij ↦ (disjoint_singleton.mpr hij).preimage c

end TopologyByExample.TraceQSpace
