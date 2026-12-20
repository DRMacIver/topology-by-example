/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.LeafBundle001
import all TopologyByExample.Theorems.LeafBundle001
import all TopologyByExample.Theorems.CoverGames

/-!
# Finite selections at the extra Kannan fan limit

The extra limit can omit finite selections from every ray simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.KannanFan

open Space Kannan.Space

private theorem omit_selections (B : ℕ → Set Space) (hb : ∀ n, B n ⊆ range (ray n))
    (hf : ∀ n, (B n).Finite) :
    IsOpen (insert (old top) (⋃ n, B n))ᶜ := by
  let U := (insert (old top) (⋃ n, B n))ᶜ
  have hm {i : ℤ} {x : List Kannan.D} (h : x ≠ [] ∨ i < 0) : old (pt i x) ∈ U := by
    rintro (he | ht)
    · cases he
    obtain ⟨n, hn⟩ := mem_iUnion.mp ht
    obtain ⟨k, hk⟩ := hb n hn
    obtain ⟨rfl, rfl⟩ := pt.inj (old.inj hk)
    exact h.elim (fun h' ↦ h' rfl) (fun h' ↦ (Int.natCast_nonneg _).not_gt h')
  apply open_iff.mpr
  constructor
  · apply Kannan.open_iff.mpr
    constructor
    · exact fun _ _ _ ↦ Eventually.of_forall fun _ ↦ hm (.inl (List.cons_ne_nil _ _))
    · intro i _ x _ _ s
      apply Eventually.of_forall
      intro b y hy
      apply hm
      exact Or.inl fun he ↦ by simpa [he] using hy.length_le
    · intro _
      filter_upwards [eventually_lt_atBot (0 : ℤ)] with i hi x
      exact hm (.inr hi)
    · exact fun h ↦ (h (mem_insert _ _)).elim
  intro _ n
  have hfin := (hf n).preimage (f := ray n)
    (fun _ _ _ _ h ↦ (ray_inj _ _ _ _ h).2)
  have hh := hfin.compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at hh
  filter_upwards [hh] with k hk
  rintro (he | ht)
  · cases he
  obtain ⟨m, hkm⟩ := mem_iUnion.mp ht
  obtain ⟨j, hj⟩ := hb m hkm
  obtain ⟨rfl, rfl⟩ := ray_inj _ _ _ _ hj
  exact hk hkm

/-- The family of rays witnesses failure of countable fan tightness. -/
theorem not_fanTightness : ¬ FanTightness .fin Space := by
  intro h
  have hc (n) : tip ∈ closure (range (ray n)) := mem_closure_of_tendsto (ray_tip n)
    (Eventually.of_forall fun k ↦ mem_range_self k)
  obtain ⟨B, hb, hf, hx⟩ := h.out _ _ hc
  have ht : tip ∈ (insert (old top) (⋃ n, B n))ᶜ := by
    rintro (he | ht)
    · cases he
    obtain ⟨n, hn⟩ := mem_iUnion.mp ht
    obtain ⟨k, he⟩ := hb n hn
    cases he
  obtain ⟨_, hu, hm⟩ := mem_closure_iff.mp hx _ (omit_selections B hb hf) ht
  exact hu (Or.inr hm)

end TopologyByExample.KannanFan
