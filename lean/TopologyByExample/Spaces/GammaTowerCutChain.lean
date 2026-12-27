/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerThreshold
public import TopologyByExample.Spaces.GammaTowerCoding

/-!
# A chain tracking branches in ZFC

Each stage accepts nodes on which its trace score reaches the threshold.
All sufficiently long prefixes of each earlier branch are accepted,
and only finitely many prefixes on each other designated branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter PsiPartitions GammaTowers.Tree


variable (C : Chain)

/-- Node codes satisfying the threshold at i. -/
def level (i : OmegaOne) : Set ℕ :=
  code '' {t | C.cut i t.1 ≤ score (C.part i) t}

theorem level_iff (i : OmegaOne) (r : Bits) (n : ℕ) :
    before r n ∈ C.level i ↔ C.cut i n ≤ score (C.part i) (node r n) :=
  code_injective.mem_set_image

theorem level_infinite (i : OmegaOne) : (C.level i).Infinite := by
  intro he
  obtain ⟨n, hn, hf⟩ := ((C.cut_spec i).2.1.and (avoid_finite (fun _ ↦ true) he)).exists
  exact hf ((C.level_iff _ _ _).mpr hn)

theorem level_exact (i j : OmegaOne) :
    ∀ᶠ n in atTop, before (C.path i) n ∈ C.level j ↔ i < j := by
  rcases lt_or_ge i j with h | h
  · filter_upwards [(C.cut_spec j).2.2 i h] with n hn
    exact iff_of_true ((C.level_iff _ _ _).mpr hn.1) h
  have hb := C.path_late h
  filter_upwards [(C.cut_spec j).1.eventually (eventually_gt_atTop
    (C.part j ∩ {k | C.path i k = true}).ncard)] with n hn
  exact iff_of_false (fun he ↦ hn.not_ge
    (((C.level_iff _ _ _).mp he).trans (scores_bounded hb n))) h.not_gt

theorem level_strict {i j : OmegaOne} (h : i < j) : (C.level j \ C.level i).Infinite := by
  intro he
  obtain ⟨n, hn, hm, hf⟩ := ((C.level_exact i i).and
    ((C.level_exact i j).and (avoid_finite (C.path i) he))).exists
  exact hf ⟨hm.mpr h, fun h' ↦ (lt_irrefl i) (hn.mp h')⟩

theorem level_mono {i j : OmegaOne} (h : i ≤ j) : C.level i ⊆* C.level j := by
  rcases h.eq_or_lt with rfl | h
  · rw [almostSubset_iff, sdiff_self]
    exact finite_empty
  obtain ⟨k, hk⟩ := eventually_atTop.mp ((C.cut_spec j).2.2 i h)
  apply ((finite_levels k).image Tree.code).subset
  rintro _ ⟨⟨t, ht, rfl⟩, hn⟩
  refine ⟨t, show t.1 < k from lt_of_not_ge fun hh ↦ hn ⟨t, ?_, rfl⟩, rfl⟩
  exact Nat.le_of_add_le_add_right (((hk t.1 hh).2.trans ht).trans (score_le (C.mono h.le) t))

/-- The tree coding obtained by comparing scores. -/
def scoreCoding : Coding where
  base := ⟨C.level, C.level_infinite, fun _ _ h ↦ C.level_mono h, fun _ _ h ↦ C.level_strict h⟩
  path := C.path
  blue := C.path_blue
  exact := C.level_exact

end TopologyByExample.GammaTowers.Chain
