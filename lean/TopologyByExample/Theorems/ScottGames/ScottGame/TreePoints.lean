/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.TreeBases

/-!
# Pairs of minimal points at the highest level

The support at height one has at most one entry at each node.
Every assignment with a prescribed root entry has a partner,
differing only at that root.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

open Columns

variable {H : CoverFamilies}

/-- The compact set of points at height one. -/
def level (H : CoverFamilies) := {x : Space H | x.ht = 1}

theorem level_compact (H : CoverFamilies) : IsCompact (level H) := by
  have he : level H = band (system H) 1 ∅ := by
    ext x
    simp [level, band, le_antisymm_iff, x.bound]
  rw [he]
  exact compact_band (stable H) (by simp) (by simp) _

theorem level_gdelta (H : CoverFamilies) : IsGδ (level H) := by
  let I := {s : ℚ // 0 ≤ (s : ℝ) ∧ (s : ℝ) < 1}
  have he : level H = ⋂ s : I, high (system H) s.val := by
    ext x
    constructor
    · intro hx
      exact mem_iInter.mpr fun s ↦ s.property.2.trans_eq (show x.ht = 1 from hx).symm
    intro hx
    refine le_antisymm x.bound (le_of_not_gt fun h ↦ ?_)
    obtain ⟨s, hs, ht⟩ := exists_rat_btwn h
    exact hs.not_ge (le_of_lt (mem_iInter.mp hx ⟨s, x.pos.trans hs.le, ht⟩))
  rw [he]
  exact IsGδ.iInter fun s ↦ (open_high _ _ s.property.1).isGδ

theorem unique_entry {x : Space H} (hx : x ∈ level H)
    {c : Cell} {a b : OmegaOne} (ha : code (c, a) ∈ x.E) (hb : code (c, b) ∈ x.E) : a = b := by
  apply word.injective
  funext n
  obtain ⟨s, hs, he, hd⟩ := due_all (c, n)
  have hv : Fits H s x.E := x.fit s (by exact_mod_cast hs)
    (by rw [show x.ht = 1 from hx]; exact_mod_cast he)
  exact hv.2 (c, n) hd _ ha _ hb

/-- Fill the rest of the tree according to the dependencies. -/
def assign (a : OmegaOne) : List ℕ → OmegaOne
  | [] => a
  | j :: p => next (assign a p) j

/-- The root node. -/
def root : Cell := path.symm []

/-- Presence of exactly one entry per node at height one. -/
def full (H : CoverFamilies) (a : OmegaOne) : Space H where
  ht := 1
  E := {z | (code.symm z).2 = assign a (path (code.symm z).1)}
  pos := zero_le_one
  bound := le_rfl
  zero h := (one_ne_zero h).elim
  fit _ _ _ := by
    apply Fits.of_single (fun c ↦ assign a (path c))
    intro c b hb
    change (code.symm (code (c, b))).2 = assign a (path (code.symm (code (c, b))).1) at hb
    simpa using hb
  deps := by
    intro z hz j
    change (code.symm z).2 = assign a (path (code.symm z).1) at hz
    change (code.symm (rule z j)).2 = assign a (path (code.symm (rule z j)).1)
    simp [rule, child, assign, hz]

theorem mem_full (H : CoverFamilies) (a b : OmegaOne) (c : Cell) :
    code (c, b) ∈ (full H a).E ↔ b = assign a (path c) := by
  simp [full]

theorem full_minimal (a : OmegaOne) {y : Space H} (hy : y ∈ level H)
    (hle : y ≤ full H a) : y = full H a := by
  refine Columns.X.ext (show y.ht = 1 from hy) (subset_antisymm ?_ hle.2)
  intro z hz
  obtain ⟨⟨c, b⟩, rfl⟩ := code.surjective z
  exact (mem_full H a b c).mpr (unique_entry hy hz
    (hle.2 ((mem_full H a _ c).mpr rfl)))

/-- Two full assignments over each ordinal. -/
def twin (H : CoverFamilies) (a : OmegaOne) (i : Bool) : level H :=
  ⟨full H (label (a, i)), rfl⟩

theorem minimal (a : OmegaOne) (i : Bool) (y : level H) (h : twin H a i ⤳ y) :
    y = twin H a i :=
  Subtype.ext (full_minimal _ y.property (FirstCountableScott.specLE_iff_le.mp
    (specLE_iff_specializes.mpr (h.map continuous_subtypeVal))))

theorem off_root (a : OmegaOne) (p : List ℕ) (hp : p ≠ []) :
    assign (label (a, false)) p = assign (label (a, true)) p := by
  induction p with
  | nil => contradiction
  | cons j p ih =>
    by_cases he : p = []
    · simp [he, assign, next]
    rw [assign, assign, ih he]

/-- An omitted token distinguishing this pair must be the root itself. -/
theorem distinguish (a : OmegaOne) {z : OmegaOne}
    (hn : z ∉ (twin H a true).val.E) (hm : z ∈ (twin H a false).val.E) :
    z = code (root, label (a, false)) := by
  obtain ⟨⟨c, b⟩, rfl⟩ := code.surjective z
  have hb := (mem_full H _ b c).mp hm
  by_cases hc : path c = []
  · rw [hb, hc, assign, show c = root from path.injective (by simp [root, hc])]
  exact (hn ((mem_full H _ b c).mpr (hb.trans (off_root a _ hc)))).elim

theorem separates (H : CoverFamilies) (a : OmegaOne) :
    code (root, label (a, false)) ∉ (twin H a true).val.E ∧
    code (root, label (a, false)) ∈ (twin H a false).val.E := by
  simp [twin, mem_full, root, assign]

end TopologyByExample.ScottGame.Tower
