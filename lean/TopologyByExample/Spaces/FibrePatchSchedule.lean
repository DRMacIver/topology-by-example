/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchPlacement

/-!
# A simultaneous transfinite schedule

Reserve four positions at each stage, allowing equal codes only
for the two job targets when their labels differ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Cardinal TopologicalSpace BernsteinRecursion

variable (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] [Countable Y] [Nontrivial Y]

theorem stage (d : Index) (old : ∀ e, e < d → Place → Code) :
    ∃ p : Place → Code, Placement (listing Y d) p ∧ (∀ i, p i ∉ forbidden Y d) ∧
      ∀ e (he : e < d) i j, p i ≠ old e he j := by
  let B := range (fun z : Iio d × Place ↦ old z.1 z.1.property z.2)
  have hb : #B < 𝔠 := by
    apply mk_range_le.trans_lt
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le (cardinal_initial d)
      (mk_le_aleph0.trans_lt aleph0_lt_continuum)
  obtain ⟨p, hp, hn⟩ := placement (listing Y d) ((mk_union_le (forbidden Y d) B).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le (forbidden_lt _ _) hb))
  exact ⟨p, hp, fun i h ↦ hn i (Or.inl h),
    fun e he i j h ↦ hn i (Or.inr ⟨(⟨e, he⟩, j), h.symm⟩)⟩

/-- The chosen positions for the two targets and the two extra fibres. -/
def placed : Index → Place → Code :=
  wellFounded_lt.fix fun d old ↦ (stage Y d old).choose

theorem schedule (d : Index) :
    Placement (listing Y d) (placed Y d) ∧ (∀ i, placed Y d i ∉ forbidden Y d) ∧
      ∀ e < d, ∀ i j, placed Y d i ≠ placed Y e j := by
  rw [placed, WellFounded.fix_eq]
  exact (stage Y d fun e _ ↦ placed Y e).choose_spec

theorem same_stage {d e : Index} {i j : Place} (h : placed Y d i = placed Y e j) : d = e := by
  rcases lt_trichotomy d e with h' | h' | h'
  · exact ((schedule Y e).2.2 d h' j i h.symm).elim
  · exact h'
  exact ((schedule Y d).2.2 e h' i j h).elim

theorem earlier {d e : Index} (n i : ℕ) (b : Bool) {j : Place}
    (h : ((listing Y d).row n i b).1 = placed Y e j) : e < d := by
  by_contra! he
  exact (schedule Y e).2.1 j (Or.inr ⟨(⟨d, he⟩, n, i, b), h⟩)

theorem missed (d : Index) (i : Place) : placed Y d i ∉ range dense :=
  fun h ↦ (schedule Y d).2.1 i (Or.inl h)

end TopologyByExample.FibrePatches
