/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CutQueries

/-!
# Definability on a proper initial segment

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record

variable {L A : Type} [LinearOrder L] {a : L} {b : Record L}

/-- The constant variables corresponding to a tuple of parameters. -/
def constants {T : Type} (A : Type) (p : List T) : List (A → T) := p.map (fun t _ ↦ t)

@[simp] theorem values_constants {T : Type} (p : List T) (i : A) :
    values (constants A p) i = p := by simp [values, constants, Function.comp_def]

theorem constant_level (A : Type) (h : b.level = a) :
    AtLevel (fun _ ↦ a) b.tag (constants A (b.args.map mark)) (fun _ ↦ b) :=
  ⟨fun _ ↦ h, fun _ ↦ rfl, fun _ ↦ values_constants _ _⟩

theorem constant_lower (h : b.level = a) : Inside (Iio (mark a)) (b.args.map mark) := by
  intro x hx
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
  exact mark_lt_mark.mpr (WithBot.coe_lt_coe.mp ((b.valid i hi).trans_eq h))

/-- Extra parameters on the level of the last element can be replaced by
finitely many parameters from earlier levels. -/
theorem constant_parameters (h : b.level = a) {p : List (Record L)}
    (hp : Inside (Iic b) p) :
    ∃ r, Inside (Iio (mark a)) r ∧ ∀ (A : Type) (v : List (A → Record L)),
      constants A r ⊆ v → DescribesList (fun _ ↦ a) v (constants A p) := by
  induction p with
  | nil => exact ⟨[], inside_nil _, fun _ _ _ ↦ described_nil⟩
  | cons x p ih =>
    obtain ⟨hx, hp⟩ := inside_cons.mp hp
    obtain ⟨r, hr, hd⟩ := ih hp
    have hl : x.level ≤ a := by
      apply le_of_not_gt
      exact fun he ↦ (show x ≤ b from hx).not_gt (lt_iff.mpr (.inl (h.trans_lt he)))
    rcases hl.lt_or_eq with hl | hl
    · refine ⟨x :: r, inside_cons.mpr ⟨lt_mark_iff.mpr hl, hr⟩, fun A v hv ↦ ?_⟩
      obtain ⟨hx', hr'⟩ := List.cons_subset.mp hv
      exact described_cons.mpr ⟨.earlier hx' fun _ ↦ lt_mark_iff.mpr hl, hd A v hr'⟩
    · refine ⟨x.args.map mark ++ r, inside_append.mpr ⟨constant_lower hl, hr⟩,
        fun A v hv ↦ ?_⟩
      rw [constants, List.map_append, List.append_subset] at hv
      exact described_cons.mpr ⟨.top hv.1 (constant_level A hl), hd A v hv.2⟩

variable [WellFoundedLT L] {f : Table L}

theorem reduce_segment (hf : Complete f) (h : b.level = a) (hc : (Iic b.tag).Countable)
    (q : Query) (n : ℕ) {p : List (Record L)} (hp : Inside (Iic b) p) :
    ∃ r, Inside (Iio (mark a)) r ∧ ∃ q' : Query,
      ∀ w : List (Record L), w.length = n → Inside (Iio (mark a)) w →
        (q'.eval (prior f a) (w ++ r) ↔ q.eval (view f (Iic b)) (w ++ p)) := by
  let A := {w : List (Record L) // w.length = n ∧ Inside (Iio (mark a)) w}
  obtain ⟨r, hr, hd⟩ := constant_parameters h hp
  let s := b.args.map mark ++ r
  have hs : Inside (Iio (mark a)) s := inside_append.mpr ⟨constant_lower h, hr⟩
  obtain ⟨w, _, he⟩ := coordinates (f := fun i : A ↦ i.val) (fun i ↦ i.property.1)
  let v := w ++ constants A s
  have hv : w ⊆ v ∧ constants A (b.args.map mark) ⊆ v ∧ constants A r ⊆ v := by
    simp [v, s, constants]
  have hw : DescribesList (fun _ ↦ a) v w := DescribesList.of_sub hv.1 fun i ↦ by
    rw [he]; exact i.property.2
  have hd' : DescribesList (fun _ ↦ a) v (w ++ constants A p) := by
    intro x hx
    exact (List.mem_append.mp hx).elim (hw x) (hd A v hv.2.2 x)
  obtain ⟨q', hq⟩ := cut_query hf hc q hv.2.1 (constant_level A h) hd'
  exact ⟨s, hs, q', fun u hu hi ↦ by
    simpa only [v, values_append, values_constants, he, Before, Function.comp_apply]
      using hq ⟨u, hu, hi⟩⟩

end TopologyByExample.Approachability
