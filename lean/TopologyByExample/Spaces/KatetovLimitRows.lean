/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovClopen
public import TopologyByExample.Spaces.LimitRows
public import TopologyByExample.Theorems.CozeroComplements

/-!
# The Katětov extension of the limit rows

The clopen traces give a small diagonal even in the extension.
On the other hand, the union of the rows of finite index cannot
have a cozero complement. Such a complement would omit the apex
and contain the last row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample

namespace LimitRows

open Space KatetovExtension

theorem extension_nontrivial : Nontrivial (KatetovExtension Space) :=
  KatetovExtension.nontrivial_iff.mpr inferInstance

theorem extension_nonempty : Nonempty (KatetovExtension Space) := ⟨base apex⟩

/-- The old apex can be adjoined to the closed discrete remainder. -/
theorem extension_smallDiagonal : SmallDiagonal (KatetovExtension Space) := by
  let R := (range (base : Space → KatetovExtension Space))ᶜ
  have hc : IsClosed R := embedding.isOpen_range.isClosed_compl
  have hd : IsDiscrete R := discrete_remainder
  have hr : IsDiscrete ({base apex} : Set (KatetovExtension Space)) :=
    subsingleton_singleton.isDiscrete
  have hp : IsClosed ({base apex} : Set (KatetovExtension Space)) := isClosed_singleton
  refine SmallDiagonal.of_clopen_traces (hc.union hp) (hd.union hr hc hp)
    fun A hs ha ↦ ?_
  have hx : apex ∉ base ⁻¹' A := fun h ↦ hs h (.inr rfl)
  have hA : A ⊆ range base := fun _ hx ↦ by_contra fun hn ↦ hs hx (.inl hn)
  have hb := clopen_small hx ((mk_preimage_of_injective _ _ embedding.injective).trans ha)
  have hpo : A ⊆ ({base apex} : Set (KatetovExtension Space))ᶜ := fun _ h e ↦ hs h (.inr e)
  refine ⟨_, isClopen_extendSet hb, ?_⟩
  rw [compl_union, show Rᶜ = range base from compl_compl _, ← inter_assoc,
    ← image_preimage_eq_inter_range, trace_extendSet, image_preimage_eq_of_subset hA,
    inter_eq_self_of_subset_left hpo]

private theorem row_cozero (n : ℕ) : IsCozero (range (row n)) := by
  classical
  refine ⟨(range (row n)).indicator (fun _ ↦ 1),
    (clopen_row n).continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ range (row n) <;> simp [hx]

/-- The union of the rows with finite indices witnesses failure of cozero complementation. -/
theorem not_cozeroComplemented : ¬ CozeroComplementedSpace Space := by
  intro h
  let U := ⋃₀ range fun n ↦ range (row n)
  have hu : IsCozero U := by
    refine isCozero_sUnion (countable_range _) ?_
    rintro _ ⟨n, rfl⟩
    exact row_cozero n
  obtain ⟨V, hv, hd, hh⟩ := h.out _ hu
  have hp : apex ∉ V := by
    intro he
    obtain ⟨n, x, hx⟩ := hit_row hv.isOpen he
    exact disjoint_left.mp hd (mem_sUnion.mpr ⟨_, mem_range_self n, mem_range_self x⟩) hx
  obtain ⟨f, hf, he⟩ := hv
  have hg : IsGδ Vᶜ := he ▸ isClosed_singleton.isGδ.preimage hf
  obtain ⟨x, hx⟩ := hit_last hg hp
  have hy : IsOpen ({last x} : Set Space) := fun h ↦ by simp at h
  obtain ⟨_, ⟨n, rfl⟩, _, e⟩ := mem_sUnion.mp ((hh.mem_of_isOpen_singleton hy).resolve_right hx)
  cases e

end LimitRows

end TopologyByExample
