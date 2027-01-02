/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Agreement
public import TopologyByExample.Forcing.Cardinals.Powerset

/-!
# Preserving a carrier and families of its subsets

Bounding the full ground power set suffices to preserve all subsets
of the carrier, families of such subsets, and functions on them.
The bound passes to any other set which injects into this carrier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Agreement

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] {e : Agreement M N}
  {X Y : ZFSet.{u}}

/-- Enough agreement for all topologies on an old carrier. -/
structure Protects (e : Agreement M N) (X : ZFSet.{u}) : Prop where
  carrier : e.Bounded X
  parts : e.Bounded (powersetIn M X)

theorem protects_of_parts (hx : X ∈ M) (hp : e.Bounded (powersetIn M X)) :
    e.Protects X :=
  ⟨hp.of_injection hx (hasInjectionIn_self_powersetIn hx), hp⟩

namespace Protects

variable (h : e.Protects X)
include h

theorem mem : X ∈ M := h.carrier.mem

theorem of_injection (hy : Y ∈ M) (hi : HasInjectionIn M Y X) : e.Protects Y :=
  ⟨h.carrier.of_injection hy hi, h.parts.of_injection (powersetIn_mem hy)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hy h.mem hi)⟩

theorem of_subset (hy : Y ∈ M) (hs : Y ⊆ X) : e.Protects Y :=
  h.of_injection hy (hasInjectionIn_of_subset hy hs)

omit h

theorem left {A B : ZFSet.{u}} (ha : A ∈ M) (h : e.Protects (A ∪ B)) : e.Protects A :=
  h.of_subset ha fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)

theorem right {A B : ZFSet.{u}} (hb : B ∈ M) (h : e.Protects (A ∪ B)) : e.Protects B :=
  h.of_subset hb fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)

end Protects

section

variable [TransitiveZF N] (e)

include e

/-- CH cannot be created by a comparison which preserves maps on the reals. -/
theorem ch (h : e.Bounded (powersetIn M ZFSet.omega)) : CHIn N ↔ CHIn M := by
  rw [CHIn, CHIn, e.reals, e.aleph1, h.injection aleph1In_mem]

/-- CH is preserved upwards as soon as there are no new countable sequences. -/
theorem ch_up (h : CHIn M) : CHIn N := by
  rw [CHIn, e.reals, e.aleph1]
  exact HasInjectionIn.mono h e.subset

end

end TopologyByExample.Forcing.Agreement
