/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerNodes

/-!
# Adding one colour of nodes to each stage

The trace at i acquires those nodes of its branch whose next bit is true.
The remaining nodes witness strict inclusion at the next stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Tree

open Set Filter Function Order PsiPartitions


/-- A chain that admits the earlier branches and excludes all later ones,
with finite errors along each branch. -/
structure Coding where
  /-- The unmodified chain. -/
  base : Chain
  /-- One branch for each ordinal. -/
  path : OmegaOne → Bits
  /-- There are arbitrarily late nodes with next bit false. -/
  blue : ∀ i, ∃ᶠ n in atTop, path i n ≠ true
  /-- Each branch enters precisely at the successor of its index. -/
  exact : ∀ i j, ∀ᶠ n in atTop, before (path i) n ∈ base.part j ↔ i < j

namespace Coding

variable (D : Coding)

theorem path_ne_lt {i j : OmegaOne} (h : i < j) : D.path i ≠ D.path j := by
  intro he
  obtain ⟨n, hi, hj⟩ := ((D.exact i j).and (D.exact j j)).exists
  rw [he] at hi
  exact (lt_irrefl j) (hj.mp (hi.mpr h))

theorem path_injective : Injective D.path := by
  intro i j he
  exact le_antisymm (le_of_not_gt fun h ↦ D.path_ne_lt h he.symm)
    (le_of_not_gt fun h ↦ D.path_ne_lt h he)

/-- The added colour consists of nodes followed by a true bit. -/
def red (i : OmegaOne) := before (D.path i) '' {n | D.path i n = true}

theorem mem_red (i : OmegaOne) (n : ℕ) :
    before (D.path i) n ∈ D.red i ↔ D.path i n = true :=
  (before_injective _).mem_set_image

/-- A stage after adding its own red nodes. -/
def stage (i : OmegaOne) := D.base.part i ∪ D.red i

theorem stage_mono {i j : OmegaOne} (h : i ≤ j) : D.stage i ⊆* D.stage j := by
  rcases h.eq_or_lt with rfl | h
  · rw [almostSubset_iff, sdiff_self]
    exact finite_empty
  obtain ⟨k, hk⟩ := eventually_atTop.mp (D.exact i j)
  apply ((D.base.mono h.le).union ((finite_Iio k).image (before (D.path i)))).subset
  rintro _ ⟨hx | ⟨n, _, rfl⟩, hy⟩
  · exact Or.inl ⟨hx, fun h' ↦ hy (Or.inl h')⟩
  exact Or.inr ⟨n, lt_of_not_ge fun hn ↦ hy (Or.inl ((hk _ hn).mpr h)), rfl⟩

theorem later_blue {i j : OmegaOne} (h : i < j) :
    ∀ᶠ n in atTop, D.path i n ≠ true → before (D.path i) n ∈ D.stage j \ D.stage i := by
  filter_upwards [D.exact i i, D.exact i j] with n hi hj hn
  exact ⟨Or.inl (hj.mpr h), fun he ↦ he.elim (fun hm ↦ (lt_irrefl i) (hi.mp hm))
    (fun hr ↦ hn ((D.mem_red i n).mp hr))⟩

theorem stage_strict {i j : OmegaOne} (h : i < j) : (D.stage j \ D.stage i).Infinite := by
  intro he
  apply D.blue i
  filter_upwards [D.later_blue h, avoid_finite _ he] with n hm hn h'
  exact hn (hm h')

/-- The chain after adding the chosen colour at each stage. -/
def coloured : Chain where
  part := D.stage
  infinite i := (D.base.infinite i).mono subset_union_left
  mono _ _ h := D.stage_mono h
  strict _ _ h := D.stage_strict h

theorem hits (h : D.base.Hits) : D.coloured.Hits := by
  intro S hs
  obtain ⟨i, hi⟩ := h S hs
  refine ⟨i, hi.mono ?_⟩
  exact fun _ hn ↦ ⟨hn.1, Or.inl hn.2⟩

end Coding

end TopologyByExample.GammaTowers.Tree
