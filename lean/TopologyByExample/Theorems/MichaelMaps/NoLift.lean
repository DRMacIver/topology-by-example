/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Forced
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Baire.Lemmas

/-!
# Why the full compact base has no compact lift

On the closure of the core, sequences with an even digit on past any
given bound are dense. By Baire's theorem one sequence in that closure
has infinitely many even digits on. The height forced by the core is
forbidden there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

open scoped OnePoint

variable {L : Set (Bits × Height)}

/-- A late change in the even digits stays inside the core. -/
theorem dense_future (hl : IsClosed L) (hs : L ⊆ exampleGraph) (i : ℕ) :
    Dense ((Subtype.val : closure (core L) → Bits) ⁻¹' future i) := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨y, hy, hc⟩ := mem_closure_iff.mp x.property V hv hx
  have ht : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
    tendsto_atTop_mono (f := id) (by intro n; simp; omega) tendsto_id
  have h₁ := ((tendsto_turn y).comp ht).eventually (hv.eventually_mem hy)
  have h₂ := ht.eventually (turn_avoids hl hs hc)
  obtain ⟨n, hn, hn', hi⟩ := (h₁.and (h₂.and (eventually_ge_atTop i))).exists
  have hcore : turn y (2 * n) ∈ core L :=
    ⟨turn_even hc.1 _, turn_finite hc.2.1 _, hn'⟩
  exact ⟨⟨_, subset_closure hcore⟩, hn, n, hi, turn_self _ _⟩

/-- No closed subrelation has full first projection. -/
theorem not_full (hl : IsClosed L) (hs : L ⊆ exampleGraph) (hc : Prod.fst '' L = univ) :
    False := by
  have : CompactSpace (closure (core L)) := isCompact_iff_compactSpace.mp
    isClosed_closure.isCompact
  have : Nonempty (closure (core L)) := (core_nonempty hs).closure.to_subtype
  have hd := dense_iInter_of_isOpen (fun i ↦ (future_open i).preimage
    (continuous_subtypeVal (p := fun x ↦ x ∈ closure (core L)))) (dense_future hl hs)
  obtain ⟨x, hx⟩ := hd.nonempty
  have hp : x.val ∈ plane := closure_minimal (show core L ⊆ plane from
    fun _ h ↦ h.1) plane_closed x.property
  have hf : x.val ∈ frequent := fun i ↦ mem_iInter.mp hx i
  have hz := closure_minimal (zero_forced hl hs hc) (isClosed_height hl _) x.property
  exact (at_height.mp (hs hz)).2 ⟨hp, hf⟩

/-- The whole Cantor space has no compact lift. -/
theorem no_full_lift : ¬Lifts exampleGraph univ := by
  rintro ⟨L, hl, hs, hc⟩
  have : WeaklyLocallyCompactSpace ℕ :=
    ⟨fun n ↦ ⟨{n}, isCompact_singleton, (isOpen_discrete _).mem_nhds (mem_singleton _)⟩⟩
  exact not_full hl.isClosed hs hc

end TopologyByExample.MichaelMaps
