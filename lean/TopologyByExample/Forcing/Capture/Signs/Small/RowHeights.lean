/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Height
public import TopologyByExample.Forcing.Capture.Signs.Small.Origin
public import TopologyByExample.Forcing.Capture.Signs.Small.PointRows

/-!
# Earlier tests at the height of a model

A numbering in an elementary model identifies its trace on the tests.
Hence it suffices to test the signs at the heights of countable models
which contain the numbering, and the original signs pass these tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Elementary Capture.Trace Check Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K θ S B A Z r s Y : ZFSet.{u}}

/-- Reading the members of an elementary model by an injection in
that model, with no requirement on the range of the injection. -/
theorem Ranked.inter (h : Ranked V B r) (hk : ElemModel V θ K) (hr : r ∈ K) :
    early B r (K ∩ aleph1In V) = K ∩ B := by
  ext x
  rw [mem_early, ZFSet.mem_inter, ZFSet.mem_inter]
  exact ⟨fun ⟨hx, h', _⟩ ↦ ⟨(hk.apply_mem_iff hr h.inj hx).mp h', hx⟩,
    fun ⟨h', hx⟩ ↦ ⟨hx, hk.lookup hr h', h.rank hx⟩⟩

/-- Testing just the codes belonging to the chosen models suffices.
There is no quantification over external sequences of variables. -/
theorem PointRows.of_models (hr : Ranked V B r)
    (h : ∃ᶠ δ in clubs V, ∃ θ K Y, CountableElemModel V θ K ∧ r ∈ K ∧
      K ∩ aleph1In V = δ ∧ ZFSet.omega ⊆ Y ∧ Graded S B (K ∩ B) Y (apply Z δ)) :
    PointRows S B (aleph1In V) Z := by
  apply of_frequently hr
  refine h.mono ?_
  rintro δ ⟨θ, K, Y, hk, hr', rfl, hy, hg⟩
  rw [hr.inter hk.toElemModel hr']
  exact ⟨Y, hy, hg⟩

/-- The original signs pass all tests from a countable model containing
the initial numbering, at every configuration parameter. -/
theorem Origin.Rows.in_model (h : Origin.Rows V S B r Z)
    (hk : CountableElemModel V θ K) (hr : r ∈ K) :
    Graded S B (K ∩ B) S (apply Z (K ∩ aleph1In V)) := by
  rw [← h.ranked.inter hk.toElemModel hr]
  exact h.graded _ hk.inter_aleph1_isOrdinal.2

end TopologyByExample.Forcing.CaptureSmall
