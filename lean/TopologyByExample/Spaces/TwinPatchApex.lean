/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchEnumeration

/-!
# Choosing fresh apex codes

A pair of fresh codes is chosen for every request. The first may
be used as an apex and the second will remain isolated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set BernsteinRecursion

/-- A code at which we can attach sequences for the request. -/
def apex (d : Index) : Code := (pairs candidates candidates_size d).1

/-- A code kept aside from all attachments. -/
def reserve (d : Index) : Code := (pairs candidates candidates_size d).2

theorem apex_injective : Function.Injective apex := first_injective candidates candidates_size

theorem reserve_injective : Function.Injective reserve := by
  intro a b he
  rcases lt_trichotomy a b with h | rfl | h
  · exact False.elim (((pairs_spec _ candidates_size b).2.2.2 a h).2.2.2 he.symm)
  · rfl
  · exact False.elim (((pairs_spec _ candidates_size a).2.2.2 b h).2.2.2 he)

theorem reserve_not_apex (d : Index) : reserve d ∉ range apex :=
  fun hd ↦ disjoint_left.mp (disjoint_ranges candidates candidates_size) hd (mem_range_self d)

theorem apex_mem {d : Index} (h : ¬(listing d).target.Countable) :
    apex d ∈ (listing d).target :=
  (pairs_spec candidates candidates_size d).1.1 h

theorem earlier {d e : Index} (n i : ℕ) (h : (listing d n i).1.1 = apex e) : e < d := by
  by_contra! hde
  exact (pairs_spec candidates candidates_size e).1.2 ⟨(⟨d, hde⟩, n, i), h⟩

theorem fresh (d : Index) (n i : ℕ) : (listing d n i).1.1 ≠ apex d :=
  fun h ↦ (lt_irrefl d) (earlier n i h)

end TopologyByExample.TwinPatches
