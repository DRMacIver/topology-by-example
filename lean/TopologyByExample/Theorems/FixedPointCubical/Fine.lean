/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Line

/-!
# The filter of fine rational meshes

A finite number of requirements about both small step and exact
alignment of rational levels can always be met simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set Filter

/-- Small positive rational spacings aligning any prescribed finite set of rational levels. -/
def fine : Filter ℝ where
  sets := {U | ∃ ε > 0, ∃ L : Set ℝ, L.Finite ∧ (∀ a ∈ L, Level a) ∧
    ∀ h, Level h → 0 < h → h < ε → (∀ a ∈ L, Line h a) → h ∈ U}
  univ_sets := ⟨1, one_pos, ∅, finite_empty, by simp, fun _ _ _ _ _ ↦ mem_univ _⟩
  sets_of_superset := by
    rintro U V ⟨ε, he, L, hf, hl, hu⟩ hv
    exact ⟨ε, he, L, hf, hl, fun h hh hp hs ha ↦ hv (hu h hh hp hs ha)⟩
  inter_sets := by
    rintro U V ⟨ε, he, L, hf, hl, hu⟩ ⟨δ, hd, M, hg, hm, hv⟩
    exact ⟨min ε δ, lt_min he hd, L ∪ M, hf.union hg,
      fun a ha ↦ ha.elim (hl a) (hm a), fun h hh hp hs ha ↦
        ⟨hu h hh hp (lt_min_iff.mp hs).1 (fun a he ↦ ha a (.inl he)),
          hv h hh hp (lt_min_iff.mp hs).2 (fun a he ↦ ha a (.inr he))⟩⟩

instance : NeBot fine := by
  rw [neBot_iff]
  rintro he
  have hv : (∅ : Set ℝ) ∈ fine := he.symm ▸ mem_bot
  obtain ⟨ε, he, L, hf, hl, hu⟩ := hv
  obtain ⟨h, hh, hp, hs, ha⟩ := spacing hf hl he
  exact hu h hh hp hs ha

theorem eventually_small {ε : ℝ} (he : 0 < ε) :
    ∀ᶠ h in fine, Level h ∧ 0 < h ∧ h < ε :=
  ⟨ε, he, ∅, finite_empty, by simp, fun _ hh hp hs _ ↦ ⟨hh, hp, hs⟩⟩

theorem eventually_lines {L : Set ℝ} (hf : L.Finite) (hl : ∀ a ∈ L, Level a) :
    ∀ᶠ h in fine, ∀ a ∈ L, Line h a :=
  ⟨1, one_pos, L, hf, hl, fun _ _ _ _ ha ↦ ha⟩

theorem eventually_line {a : ℝ} (hl : Level a) : ∀ᶠ h in fine, Line h a := by
  filter_upwards [eventually_lines (finite_singleton a) (by simpa using hl)] with h hh
  exact hh _ rfl

theorem eventually_pos : ∀ᶠ h in fine, 0 < h :=
  (eventually_small one_pos).mono fun _ hh ↦ hh.2.1

end TopologyByExample.FixedPointIndex.Cubical
