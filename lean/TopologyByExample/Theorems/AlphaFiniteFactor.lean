/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The property α₄ and finite factors

The product of a space with the property α₄ and a finite space has the property α₄.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha

/-- A finite factor preserves the property α₄. -/
theorem four_prod_finite {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Finite Y]
    (h : Space .four X) : Space .four (X × Y) := by
  refine ⟨fun ⟨x, y⟩ s hs _ ↦ ?_⟩
  -- The least neighbourhood of `y`.
  let M : Set Y := nhdsKer {y}
  have hM : M ∈ 𝓝 y := isOpen_nhdsKer.mem_nhds (subset_nhdsKer rfl)
  have hMV {V : Set Y} (hV : V ∈ 𝓝 y) : M ⊆ V :=
    nhdsKer_subset_iff_mem_nhdsSet.2 (by simpa using hV)
  let t (n : ℕ) : Set X := Prod.fst '' (s n ∩ Prod.snd ⁻¹' M)
  have ht (n : ℕ) : (t n).Countable ∧ (t n).Infinite ∧ Converges x (t n) := by
    obtain ⟨hc, hi, hx⟩ := hs n
    refine ⟨(hc.mono inter_subset_left).image _, fun hf ↦ hi ?_, fun U hU ↦ ?_⟩
    · have h1 := hx (Prod.snd ⁻¹' M) (continuous_snd.continuousAt.preimage_mem_nhds hM)
      refine (h1.union (hf.prod (toFinite (univ : Set Y)))).subset fun p hp ↦ ?_
      by_cases hpM : p.2 ∈ M
      · exact Or.inr ⟨mem_image_of_mem _ ⟨hp, hpM⟩, trivial⟩
      · exact Or.inl ⟨hp, hpM⟩
    · refine ((hx (Prod.fst ⁻¹' U)
        (continuous_fst.continuousAt.preimage_mem_nhds hU)).image Prod.fst).subset ?_
      rintro _ ⟨⟨p, hp, rfl⟩, hpU⟩
      exact ⟨p, ⟨hp.1, hpU⟩, rfl⟩
  obtain ⟨A, hA, -, hi, hx, hk⟩ := h.out x t ht (by simp)
  let B : Set (X × Y) := {p | (∃ n, p ∈ s n) ∧ p.1 ∈ A ∧ p.2 ∈ M}
  have hB : B ⊆ ⋃ n, s n := fun p hp ↦ mem_iUnion.2 hp.1
  refine ⟨B, hB, (countable_iUnion fun n ↦ (hs n).1).mono hB, fun hf ↦ ?_, fun W hW ↦ ?_, ?_⟩
  · refine hi ((hf.image Prod.fst).subset fun a ha ↦ ?_)
    obtain ⟨n, p, hp, rfl⟩ := mem_iUnion.1 (hA ha)
    exact ⟨p, ⟨⟨n, hp.1⟩, ha, hp.2⟩, rfl⟩
  · obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hW
    refine ((hx U hU).prod (toFinite (univ : Set Y))).subset fun p hp ↦
      ⟨⟨hp.1.2.1, fun h ↦ hp.2 (hUV ⟨h, hMV hV hp.1.2.2⟩)⟩, trivial⟩
  · refine hk.mono ?_
    rintro n ⟨_, ⟨p, hp, rfl⟩, ha⟩
    exact ⟨p, hp.1, ⟨n, hp.1⟩, ha, hp.2⟩

end TopologyByExample.Alpha
