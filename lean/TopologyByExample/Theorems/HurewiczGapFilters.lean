/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczSelection
public import TopologyByExample.Spaces.PairAlphaGapExample

/-!
# Gap filters fail Hurewicz selection

Use the tails of the coordinate cover. A gap avoiding the interval of selected
indices witnesses failure of eventual coverage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.GapFilter

open SelectionPrinciples CountableDeletion

/-- The gap condition precludes the Hurewicz property in the countable-deletion topology. -/
theorem not_hurewicz {F : Filter ℕ} (hf : CofiniteBasis F) (hg : Gaps F) :
    ¬Hurewicz (Space F) := by
  intro h
  have := hf.1
  let U (n : ℕ) (i : Ici n) := {x : Space F | i.val ∈ (out x).support}
  have ho (n : ℕ) (i : Ici n) : IsOpen (U n i) := by
    have hi : IsOpen {x : Point F | i.val ∈ x.support} := by
      intro x hx
      exact ⟨{i.val}, by simpa using hx, fun y hy ↦ hy (Finset.mem_singleton_self _)⟩
    exact hi.preimage continuousOut
  have hc (n : ℕ) (x : Space F) : ∃ i, x ∈ U n i := by
    have hn : Ici n ∈ F := hf.2 (by rw [Nat.cofinite_eq_atTop]; exact Ici_mem_atTop n)
    obtain ⟨i, hi, hx⟩ := Filter.nonempty_of_mem (inter_mem hn (out x).mem)
    exact ⟨⟨i, hi⟩, hx⟩
  obtain ⟨S, hs⟩ := h.select U ho hc
  obtain ⟨A, ha, hgap⟩ := hg (fun n ↦ (S n).sup Subtype.val)
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hs (mk ⟨A, ha⟩))
  obtain ⟨n, hn, hd⟩ := hgap k
  obtain ⟨i, hi, hA⟩ := hk n hn
  exact disjoint_left.mp hd hA ⟨i.property, Finset.le_sup (f := Subtype.val) hi⟩

/-- The ZFC example is ω-Menger but fails Hurewicz selection. -/
theorem FiniteChoice.not_hurewicz : ¬Hurewicz FiniteChoice.Example :=
  GapFilter.not_hurewicz exists_menger_filter_zfc.choose_spec.1
    exists_menger_filter_zfc.choose_spec.2.1

/-- The single-selection example under CH also fails Hurewicz selection. -/
theorem OneChoice.not_hurewicz (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬Hurewicz (OneChoice.Example hCH) :=
  GapFilter.not_hurewicz (exists_filter hCH).choose_spec.1 (exists_filter hCH).choose_spec.2.1

end TopologyByExample.GapFilter
