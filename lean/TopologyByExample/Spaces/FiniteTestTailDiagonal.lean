/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTailClosure
public import TopologyByExample.Theorems.RegularDiagonal

/-!
# Failure of the regular diagonal property

Every open neighbourhood of the diagonal has closure containing the
square of a final segment of the tips. This persists under countable
intersections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Filter Topology

variable (D : Data)

open Space

variable {D} {e : OmegaOne ↪ D.Y}

theorem Stabilises.square (hs : D.Stabilises e) {U : Set (D.Space × D.Space)}
    (ho : IsOpen U) (hd : diagonal D.Space ⊆ U) :
    ∃ a, ∀ z w, a < z → a < w → (tip (e z), tip (e w)) ∈ closure U := by
  have h (y) : ∃ W ∈ 𝓝 (tip (e y) : D.Space), W ×ˢ W ⊆ U := by
    have hm : (tip (e y), tip (e y)) ∈ U := hd rfl
    obtain ⟨V, hv, W, hw, h⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hm)
    exact ⟨V ∩ W, inter_mem hv hw, fun _ h' ↦ h ⟨h'.1.1, h'.2.2⟩⟩
  choose W hw hh using h
  obtain ⟨a, x, _, hm⟩ := hs.meet not_bddAbove_univ W fun y _ ↦ hw y
  refine ⟨a, fun z w hz hw ↦ mem_closure_iff_nhds.mpr fun O hO ↦ ?_⟩
  obtain ⟨V, hv, R, hr, h⟩ := mem_nhds_prod_iff.mp hO
  obtain ⟨n, ⟨p, hp, hp'⟩, q, hq, hq'⟩ := ((hm z hz V hv).and (hm w hw R hr)).exists
  exact ⟨(p, q), h ⟨hp, hq⟩, hh (x n) ⟨hp', hq'⟩⟩

theorem Stabilises.no_regular_diagonal (hs : D.Stabilises e) :
    ¬ RegularGDeltaDiagonal D.Space := by
  rintro ⟨U, hc, ho, he⟩
  choose! a ha using fun u hu ↦ hs.square (ho u hu).1 (ho u hu).2
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image a)
  obtain ⟨z, hz⟩ := exists_gt b
  obtain ⟨w, hw⟩ := exists_gt z
  have hm : (tip (e z), tip (e w)) ∈ diagonal D.Space := by
    rw [← he]
    refine mem_iInter₂.mpr fun u hu ↦ ?_
    have hlu := (hb (mem_image_of_mem a hu)).trans_lt hz
    exact ha u hu z w hlu (hlu.trans hw)
  exact hw.ne (e.injective (D.tip_injective hm))

end TopologyByExample.FiniteTests.Data
