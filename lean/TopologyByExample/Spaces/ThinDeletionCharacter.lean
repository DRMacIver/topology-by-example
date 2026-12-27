/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionWeight

/-!
# Character below the continuum

Less than continuum many deletions miss enough points of a large
nowhere dense set to defeat a proposed local base with a single
countable deletion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals IdealRefinement

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [Uncountable X]
  {κ : Cardinal.{0}}

theorem character_lower (hk : κ < 𝔠) : 𝔠 ≤ character (Space X κ) := by
  by_contra! h
  let μ := max (max ℵ₀ κ) (character (Space X κ))
  have hμ : ℵ₀ ≤ μ := (le_max_left _ _).trans (le_max_left _ _)
  obtain ⟨F, hn, he, -⟩ := large_set X
  obtain ⟨p, -, hp⟩ := condensation hμ
    ((max_lt (max_lt aleph0_lt_continuum hk) h).trans_eq he.symm)
  let x : Space X κ := toBase.symm p
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff hμ).mp (le_max_right _ _) x
  choose V hv hx E hm _ hs using fun i : B ↦
    IdealRefinement.mem_nhds_iff.mp ((ho _ i.property).1.mem_nhds (ho _ i.property).2)
  have hu : #(⋃ i, E i) ≤ μ := (mk_iUnion_le E).trans
    (Cardinal.mul_le_of_le hμ hc (ciSup_le' fun i ↦ (mem_ideal.mp (hm i)).2.trans
      (le_max_left _ _)))
  obtain ⟨U, hU⟩ := (𝓝 p).exists_antitone_basis
  have hy (n : ℕ) : ∃ y ∈ U n, y ∈ F \ {p} ∧ y ∉ ⋃ i, E i := by
    obtain ⟨W, hw, hwo, hpw⟩ := _root_.mem_nhds_iff.mp (hU.mem n)
    obtain ⟨y, ⟨hyw, hyf⟩, hye⟩ := not_subset.mp
      (fun hs ↦ (hp _ hwo hpw).not_ge ((mk_le_mk_of_subset hs).trans hu))
    exact ⟨y, hw hyw, hyf, hye⟩
  choose y hy hf he using hy
  have hN : range y ∈ ideal X κ := countable_mem
    (hn.mono (range_subset_iff.mpr fun n ↦ (hf n).1)) (countable_range _)
  have hxn : toBase x ∉ range y := by
    rintro ⟨n, hen⟩
    exact (hf n).2 hen
  obtain ⟨W, hw, hsub⟩ := hb _ (isClosed_of_mem hN).isOpen_compl hxn
  let i : B := ⟨W, hw⟩
  obtain ⟨n, hnv⟩ := hU.mem_iff.mp ((hv i).mem_nhds (hx i))
  exact hsub (hs i (a := toBase.symm (y n))
    ⟨hnv (hy n), fun h ↦ he n (mem_iUnion.mpr ⟨i, h⟩)⟩) (mem_range_self n)

theorem character_countable : character (Space X ℵ₀) = 𝔠 :=
  have h := (polish_size X).le
  ((character_le_weight _).trans (weight_upper h (control_small h))).antisymm
    (character_lower aleph0_lt_continuum)

theorem weight_lower : 𝔠 ≤ weight (Space X κ) := by
  rcases lt_or_ge κ 𝔠 with hk | hk
  · exact (character_lower hk).trans (character_le_weight _)
  · have hu := hereditaryLindelof_le_weight (Space X κ)
    rwa [covering.2.2.2, min_eq_right (hk.trans (le_max_right _ _))] at hu

theorem weight_countable : weight (Space X ℵ₀) = 𝔠 :=
  have h := (polish_size X).le
  (weight_upper h (control_small h)).antisymm weight_lower

/-- Countable deletions of an uncountable Polish space give weight and character continuum. -/
theorem weight_character_countable :
    weight (Space X ℵ₀) = 𝔠 ∧ character (Space X ℵ₀) = 𝔠 :=
  ⟨weight_countable, character_countable⟩

theorem weight_full (hk : 𝔠 ≤ κ) : weight (Space X κ) = 𝔠 :=
  have h := (polish_size X).le
  (weight_upper h (control_full h (h.trans hk))).antisymm weight_lower

end TopologyByExample.ThinDeletion
