/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsGround

/-!
# Unbounded sets of columns with pairwise bounded intersection

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix

theorem height_bound {s : Set Height} (hs : s.Countable) : ∃ b, ∀ i ∈ s, i < b := by
  obtain ⟨b, hb⟩ := bound_height (countable_le hs) Subtype.val
  exact ⟨b, fun i hi ↦ hb ⟨i, hi⟩⟩

theorem taller (i : Height) : ∃ b, i < b := by
  obtain ⟨b, hb⟩ := height_bound (countable_singleton i)
  exact ⟨b, hb _ rfl⟩

/-- A fixed upper bound on the possible positive entries of each row. -/
structure Template where
  /-- Allowed positive entries in each row. -/
  row : Label → Set Height
  cofinal : ∀ d i, ∃ j, i < j ∧ j ∈ row d
  separate : ∀ d e, d ≠ e → ∃ a, ∀ i, a ≤ i → i ∈ row d → i ∉ row e

theorem template_exists : Nonempty Template := by
  obtain ⟨f, hf⟩ := different
  have h : #(Height × Height) ≤ #Height := by
    simp only [mk_prod, lift_id]
    exact (mul_eq_self (aleph0_le_continuum.trans
      ((Order.le_succ _).trans_eq height_card.symm))).le
  obtain ⟨u⟩ := (Cardinal.le_def _ _).mp h
  refine ⟨⟨fun d ↦ range fun i ↦ u (i, f d i), fun d j ↦ ?_, fun d e hde ↦ ?_⟩⟩
  · by_contra! hn
    obtain ⟨b, hb⟩ := taller j
    have low (i : Height) : u (i, f d i) < b :=
      (le_of_not_gt fun hl ↦ hn _ hl (mem_range_self i)).trans_lt hb
    let v (i : Height) : Iio b := ⟨_, low i⟩
    have hv : Function.Injective v := fun _ _ he ↦
      congrArg Prod.fst (u.injective (congrArg Subtype.val he))
    exact (Order.lt_succ 𝔠).not_ge
      (height_card.symm.trans_le ((mk_le_of_injective hv).trans (height_segment _)))
  have : Nonempty Height := ⟨(height_bound countable_empty).choose⟩
  obtain ⟨a, ha⟩ := eventually_atTop.1 (hf d e hde)
  obtain ⟨b, hb⟩ := bound_height (height_segment a) (fun i ↦ u (i.val, f d i.val))
  refine ⟨b, ?_⟩
  rintro _ hi ⟨i, rfl⟩ ⟨j, hj⟩
  have hj' := u.injective hj
  have hji : j = i := congrArg Prod.fst hj'
  subst j
  exact (lt_or_ge i a).elim (fun h' ↦ (hb ⟨i, h'⟩).not_ge hi)
    (fun h' ↦ ha i h' (congrArg Prod.snd hj'.symm))

end Matrix

end TopologyByExample.TaggedRows
