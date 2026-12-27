/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored
public import TopologyByExample.Forcing.Capture.Signs.Small.Parameters
public import TopologyByExample.Forcing.Capture.Signs.Small.PointBasis
public import TopologyByExample.Forcing.Capture.Signs.Small.SplittingRows

/-!
# Reading a splitting family from the good rows

A basis and a table occur together on a club of initial segments.
Some good row contains both. For the splitting number we need only
the bases using natural numbers as variables. The argument applies
at each proper cut, so no numbering by countable ordinals is needed
at the end of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace CaptureFrame CaptureTraces Germ Program Check Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S B Ω Z r : ZFSet.{u}}

/-- Each pair of test codes, one a list of distinct natural numbers, is
covered by a row on which all the indicated probes succeed. -/
def PointRows (S B Ω Z : ZFSet.{u}) :=
  ∀ v, Basis S B ZFSet.omega v → ∀ e ∈ B, ∃ δ ∈ Ω, ∀ t ∈ S, Grade e t v (apply Z δ)

/-- Stationarily many graded rows suffice, even with a varying pool
of variables containing the natural numbers. -/
theorem PointRows.of_frequently (hr : Ranked V B r)
    (h : ∃ᶠ δ in clubs V, ∃ Y, ZFSet.omega ⊆ Y ∧ Graded S B (early B r δ) Y (apply Z δ)) :
    PointRows S B (aleph1In V) Z := by
  intro v hv e he
  obtain ⟨δ, ⟨Y, hY, hg⟩, ⟨hδ, -⟩, hv', he'⟩ := (h.and_eventually
    ((club_limit V).and ((hr.appears hv.mem).and (hr.appears he)))).exists
  exact ⟨δ, hδ, hg _ hv' ⟨hv.toArray, hv.inj, fun _ ht n ↦ hY (hv.pool ht n)⟩ _ he'⟩

/-- Both answers occur arbitrarily late on each infinite set in this model. -/
def SplitsAt (V : Set ZFSet.{u}) [TransitiveModel V] (Z : ZFSet.{u}) :=
  ∀ A ∈ V, IsInfiniteSubOmega A → ∃ δ ∈ aleph1In V,
    ∀ (b : Bool) (N : ℕ), ∃ n ≥ N, zfNat n ∈ A ∧ (zfNat n ∈ apply Z δ ↔ b = true)

/-- The single table of linear probes suffices to obtain splitting. -/
theorem PointRows.splits (h : PointRows S (tests V X S) (aleph1In V) Z)
    (hb : Base V X S) (hs : Sections V X)
    (he : ∃ e ∈ tests V X S, ∀ t ∈ S, exam e t = pointExam) :
    SplitsAt V Z := by
  obtain ⟨e, he, he'⟩ := he
  intro A ha hi
  obtain ⟨v, hv, hm⟩ := pointBasis hb hs ha hi
  obtain ⟨δ, hδ, hg⟩ := h _ hv _ he
  have ht := hb.domain.empty
  exact ⟨_, hδ, (hg _ ht).splits (he' _ ht) hv ht (hm _ ht)⟩

/-- At a cut satisfying CH the linear table always has a code. -/
theorem PointRows.splits_ch (h : PointRows S (tests V X S) (aleph1In V) Z)
    (hb : Base V X S) (hs : Sections V X) (hc : CHIn V) : SplitsAt V Z := by
  let := Language.numerical (hb.frame hs) (hb.stored hc)
  exact h.splits hb hs (store_pointExam (language (hb.frame hs)))

/-- Restricting the sign rows to natural numbers yields a small splitting family. -/
theorem SplitsAt.splitting (h : SplitsAt V Z) (hz : Z ∈ V) : SplittingNumberEqAleph1In V := by
  have hd : Definable2 V fun δ n ↦ n ∈ apply Z δ := by
    zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
  refine splitting_of_rows hd fun A ha hi ↦ ?_
  obtain ⟨δ, hδ, he⟩ := h A ha hi
  exact ⟨δ, hδ, by simpa using he true, by simpa using he false⟩

end TopologyByExample.Forcing.CaptureSmall
