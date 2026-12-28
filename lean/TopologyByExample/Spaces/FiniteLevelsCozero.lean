/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsSequence
public import TopologyByExample.Theorems.CozeroComplements

/-!
# A cozero set without a cozero complement

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

open Filter

private theorem singleton_cozero {X : Type} [TopologicalSpace X] [T1Space X]
    {x : X} (h : IsOpen ({x} : Set X)) : IsCozero ({x} : Set X) := by
  classical
  have hc : IsClopen ({x} : Set X) := ⟨isClosed_singleton, h⟩
  refine ⟨({x} : Set X).indicator (fun _ ↦ 1), hc.continuous_indicator continuous_const, ?_⟩
  ext y
  by_cases he : y = x <;> simp [he]

private theorem zero_gdelta {X : Type} [TopologicalSpace X] {S : Set X}
    (h : IsCozero S) : IsGδ Sᶜ := by
  obtain ⟨f, hf, he⟩ := h
  rw [← he]
  exact isClosed_singleton.isGδ.preimage hf

namespace Point

variable {D : Type} [Uncountable D] {k n : ℕ}

theorem not_cozero (h : k < n) : ¬CozeroComplementedSpace (Point D k n) := by
  intro hc
  obtain ⟨x, f, hx, _, ho, hn, hf⟩ := isolate_limit (D := D) h
  have hu : IsCozero (range f) := by
    have he : range f = ⋃₀ range (fun i ↦ ({f i} : Set (Point D k n))) := by simp
    rw [he]
    apply isCozero_sUnion (countable_range _)
    rintro _ ⟨i, rfl⟩
    exact singleton_cozero (ho i)
  obtain ⟨V, hv, hd, hdense⟩ := hc.out _ hu
  have hne : x ∉ V := by
    intro he
    obtain ⟨i, hi⟩ := (hf.eventually (hv.isOpen.eventually_mem he)).exists
    exact disjoint_left.mp hd (mem_range_self i) hi
  have he : {x} = star x.val ∩ (range f)ᶜ ∩ Vᶜ := by
    refine Subset.antisymm (singleton_subset_iff.mpr
      ⟨⟨Finset.Subset.refl _, by rintro ⟨i, hi⟩; exact hn i hi⟩, hne⟩) ?_
    rintro y ⟨⟨hy, hy'⟩, hy''⟩
    by_contra hxy
    have hl : x.val.card < y.val.card := lt_of_not_ge fun hl ↦
      hxy (Point.ext (Finset.eq_of_subset_of_card_le hy hl).symm)
    have ht := top_open y (le_antisymm y.upper (by omega))
    obtain ⟨_, rfl, hu' | hv'⟩ := hdense.inter_open_nonempty _ ht (singleton_nonempty _)
    · exact hy' hu'
    exact hy'' hv'
  apply not_gdelta_at x (by omega)
  rw [he]
  exact ((clopen _).isOpen.isGδ.inter (zero_gdelta hu)).inter (zero_gdelta hv)

end Point

end TopologyByExample.FiniteLevels
