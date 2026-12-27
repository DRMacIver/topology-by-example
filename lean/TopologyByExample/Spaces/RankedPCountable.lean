/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPCenters
public import TopologyByExample.Spaces.RankedPFull
public import TopologyByExample.Spaces.RankedPDiagonal
public import TopologyByExample.Theorems.Refinements

/-!
# Disjoint refinements and closed discrete kernels in the countable mode

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

theorem Centres.ultra {X : Type} [TopologicalSpace X] (h : Centres X) :
    UltraparacompactSpace X := by
  constructor
  intro U ho hc
  choose V hv hx using fun x : X ↦ mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
  obtain ⟨r, hr, _, hs⟩ := h V fun x ↦ ⟨hx x, ho _ (hv x)⟩
  let B (x : X) := {y | r y = r x}
  refine ⟨fun _ ↦ range B, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact hs x
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨B x, mem_range_self _, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨V (r x), hv _, fun y (hy : r y = r x) ↦ hy ▸ hr y⟩
  rintro x _ ⟨⟨s, rfl⟩, hs⟩ _ ⟨⟨t, rfl⟩, ht⟩
  have he : r s = r t := (show r x = r s from hs).symm.trans ht
  simp only [B, he]

theorem d_countable (A : Type) : VanDouwenDSpace (Space A .countable) :=
  (countable_centres (valids A)).isD

theorem ultra_countable (A : Type) : UltraparacompactSpace (Space A .countable) :=
  (countable_centres (valids A)).ultra

theorem d_iff (A : Type) [Nonempty A] (q : Mode) :
    VanDouwenDSpace (Space A q) ↔ q = .countable := by
  cases q with
  | countable => exact iff_of_true (d_countable A) rfl
  | sparse => exact iff_of_false (not_d_sparse A) (by nofun)
  | full => exact iff_of_false (not_d_full A) (by nofun)

end TopologyByExample.RankedP
