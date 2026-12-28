/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTraces

/-!
# Reading a cut from countably many tests

Use a finite initial segment containing the chosen tests at each tip.
The shorter of two segments already detects a conflict.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

variable {D} {A : Set D.Y}

theorem Traces.localCut {L : Set D.I} (ht : D.Traces A L) (hl : L.Countable) :
    D.LocalCut A := by
  classical
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.mp hl
  have hf (n : ℕ) : {i ∈ L | e i ≤ n}.Finite := by
    apply Finite.of_injOn (f := e) _
      (he.mono (show {i ∈ L | e i ≤ n} ⊆ L from fun _ hi ↦ hi.1)) (finite_Iic n)
    exact fun _ hi ↦ hi.2
  choose h hh hd using ht
  choose n hn using fun y ↦ ((h y).finite_toSet.image e).bddAbove
  let J (y) := (hf (n y)).toFinset
  have hs {x y} (hle : n x ≤ n y) : h x ⊆ J y := fun _ hi ↦
    (hf _).mem_toFinset.mpr ⟨hh x hi, (hn x (mem_image_of_mem _ hi)).trans hle⟩
  refine ⟨J, fun x hx z hz ↦ ?_⟩
  by_contra hn
  rcases le_total (n x) (n z) with h | h
  · refine hz ((hd x z fun i hi ↦ ?_).mp hx)
    exact Classical.byContradiction fun hn' ↦ hn ⟨i, hs le_rfl hi, hs h hi, hn'⟩
  refine hz ((hd z x fun i hi ↦ ?_).mpr hx)
  exact Classical.byContradiction fun hn' ↦ hn ⟨i, hs h hi, hs le_rfl hi, fun h ↦ hn' h.symm⟩

theorem SmallColumns.cut_iff (hc : D.SmallColumns) :
    D.LocalCut A ↔ ∃ L : Set D.I, L.Countable ∧ D.Traces A L :=
  ⟨hc.traces, fun ⟨_, hl, ht⟩ ↦ ht.localCut hl⟩

end TopologyByExample.FiniteTests.Data
