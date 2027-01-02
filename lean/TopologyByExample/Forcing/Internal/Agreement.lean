/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Agreement
public import TopologyByExample.Forcing.Internal.Separation
public import TopologyByExample.Forcing.Internal.Frechet

/-!
# Agreement on a topological space

When both the underlying set and its topology are below the sequence
cutoff, the literal topology is still a topology. This is stronger than
extending the old topology by taking new unions. All witnesses in the
equivalences below are internal to their respective models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Agreement

open TransitiveModel Internal

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {e : Agreement M N} {X τ A : ZFSet.{u}}

/-- The two domains on which we need all subsets and all functions. -/
structure OnSpace (e : Agreement M N) (X τ : ZFSet.{u}) : Prop where
  carrier : e.Bounded X
  opens : e.Bounded τ

namespace OnSpace

omit [TransitiveZF N] in
theorem of_carrier (hx : e.Bounded X) (hp : e.Bounded (powersetIn M X))
    (ht : τ ∈ M) (ho : IsTopology M X τ) : e.OnSpace X τ :=
  ⟨hx, hp.of_subset ht fun _ hu ↦ (mem_powersetIn hx.mem).mpr ⟨trans ht hu, ho.subset hu⟩⟩

variable (h : e.OnSpace X τ)
include h

theorem topology : IsTopology N X τ ↔ IsTopology M X τ := by
  rw [IsTopology, IsTopology, h.opens.powerset]

theorem compact : Compact N X τ ↔ Compact M X τ := by
  rw [Compact, Compact, h.opens.powerset]
  refine forall₂_congr fun U hu ↦ ?_
  rw [e.finsets (h.opens.part hu).mem]

theorem countablyCompact : CountablyCompact N X τ ↔ CountablyCompact M X τ := by
  rw [CountablyCompact, CountablyCompact, h.opens.powerset]
  refine forall₂_congr fun U hu ↦ ?_
  have hm := (h.opens.part hu).mem
  rw [e.countable hm, e.finsets hm]

theorem tight : CountablyTight N X τ ↔ CountablyTight M X τ := by
  rw [CountablyTight, CountablyTight, h.carrier.powerset]
  refine forall₂_congr fun A ha ↦ ?_
  have hb := h.carrier.part ha
  rw [hb.powerset]
  refine forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
    exists_congr fun B ↦ and_congr_right fun hB ↦ ?_
  rw [e.countable (hb.part hB).mem]

theorem separable : Separable N X τ ↔ Separable M X τ := by
  rw [Separable, Separable, h.carrier.powerset]
  refine exists_congr fun D ↦ and_congr_right fun hd ↦ ?_
  rw [e.countable (h.carrier.part hd).mem]

theorem hereditary : HereditarilySeparable N X τ ↔ HereditarilySeparable M X τ := by
  rw [HereditarilySeparable, HereditarilySeparable, h.carrier.powerset]
  exact forall₂_congr fun Y hy ↦ (OnSpace.mk (h.carrier.part hy) h.opens).separable

theorem seqCompact : SeqCompact N X τ ↔ SeqCompact M X τ := by
  rw [SeqCompact, SeqCompact, e.naturals.functions h.carrier.mem, e.reals]

theorem sequential : Sequential N X τ ↔ Sequential M X τ := by
  rw [Sequential, Sequential, h.carrier.powerset]
  refine forall₂_congr fun A ha ↦ ?_
  rw [e.naturals.functions (h.carrier.part ha).mem]

theorem frechet : FrechetUrysohn N X τ ↔ FrechetUrysohn M X τ := by
  rw [FrechetUrysohn, FrechetUrysohn, h.carrier.powerset]
  refine forall₂_congr fun A ha ↦ ?_
  rw [e.naturals.functions (h.carrier.part ha).mem]

theorem small : Internal.Small N X ↔ Internal.Small M X := by
  rw [Internal.Small, Internal.Small, e.reals, h.carrier.injection (powersetIn_mem omega_mem)]

theorem normal : Normal N X τ ↔ Normal M X τ := by
  rw [Normal, Normal, h.carrier.powerset]

theorem gdelta (A : ZFSet.{u}) : GDelta N X τ A ↔ GDelta M X τ A := by
  rw [GDelta, GDelta, h.opens.powerset]
  refine exists_congr fun U ↦ and_congr_right fun hu ↦ ?_
  rw [e.countable (h.opens.part hu).mem]

theorem perfectlyNormal : PerfectlyNormal N X τ ↔ PerfectlyNormal M X τ := by
  simp only [PerfectlyNormal, h.normal, h.carrier.powerset, h.gdelta]

theorem completelyNormal : CompletelyNormal N X τ ↔ CompletelyNormal M X τ := by
  rw [CompletelyNormal, CompletelyNormal, h.carrier.powerset]

theorem firstCountable : FirstCountable N X τ ↔ FirstCountable M X τ := by
  rw [FirstCountable, FirstCountable, h.opens.powerset]
  refine forall₂_congr fun _ _ ↦ exists_congr fun B ↦ and_congr_right fun hb ↦ ?_
  rw [e.countable (h.opens.part hb).mem]

theorem expansion (ha : A ∈ powersetIn M X) :
    DisjointExpansion N X τ A ↔ DisjointExpansion M X τ A := by
  rw [DisjointExpansion, DisjointExpansion, h.carrier.powerset,
    (h.carrier.part ha).functions (powersetIn_mem h.carrier.mem)]

end OnSpace

end TopologyByExample.Forcing.Agreement
