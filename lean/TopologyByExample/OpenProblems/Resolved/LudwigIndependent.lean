/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0838

/-!
# Finite interpolation of labels

This is the finite version of the product density argument in `NovakRows`.
Embed the labels into binary strings. A finite set of strings is distinguished
by finitely many coordinates, so an arbitrary prescription of colours on it
can be encoded by a finite table.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.Solutions.TbeOp0838 Set Cardinal Order

namespace TopologyByExample.OpenProblems.Resolved.Ludwig

private abbrev Table (A : Type) := Σ s : Finset A, (s → Bool) → Prop

private theorem table_le (A : Type) [Infinite A] : #(Table A) ≤ #A := by
  classical
  rw [Table, mk_sigma]
  apply (sum_le_mk_mul_iSup _).trans
  apply mul_le_of_le (aleph0_le_mk A) (mk_finset_of_infinite A).le
  refine ciSup_le' fun s ↦ ?_
  exact (lt_aleph0_of_finite _).le.trans (aleph0_le_mk A)

private theorem interpolate (A R : Type) [Infinite A] (b : R ↪ (A → Bool)) :
    ∃ h : R → A → Prop, ∀ F : Finset R, ∀ f : R → Prop, ∃ t, ∀ l ∈ F, h l t = f l := by
  classical
  obtain ⟨e⟩ := (le_def _ _).mp (table_le A)
  let a₀ := Classical.arbitrary A
  let read (l : R) (p : Table A) : Prop := p.2 fun i ↦ b l i.val
  refine ⟨fun l ↦ Function.extend e (read l) (fun _ ↦ False), ?_⟩
  intro F f
  have sep (r s : F) : ∃ i, b r.val i = b s.val i → r = s := by
    by_cases h : r = s
    · exact ⟨a₀, fun _ ↦ h⟩
    obtain ⟨i, hi⟩ := Function.ne_iff.mp (b.injective.ne (Subtype.val_injective.ne h))
    exact ⟨i, fun he ↦ (hi he).elim⟩
  choose test htest using sep
  let S := Finset.univ.image fun x : F × F ↦ test x.1 x.2
  let key (r : F) (i : S) := b r.val i.val
  have inj : Function.Injective key := by
    intro r s hrs
    exact htest r s (congrFun hrs ⟨test r s, Finset.mem_image.mpr ⟨(r, s),
      Finset.mem_univ _, rfl⟩⟩)
  let p : Table A := ⟨S, Function.extend key (fun r ↦ f r.val) (fun _ ↦ False)⟩
  refine ⟨e p, fun l hl ↦ ?_⟩
  change Function.extend e (read l) (fun _ ↦ False) (e p) = f l
  rw [e.injective.extend_apply]
  exact inj.extend_apply (fun r ↦ f r.val) (fun _ ↦ False) ⟨l, hl⟩

/-- A marker for a stage or a pair of sets on its initial segment. -/
public abbrev Label := Σ b : Index, Option (Set (Iio b) × Set (Iio b))

private theorem label_le : #Label ≤ 2 ^ M := by
  have hi := large_M.le.trans (cantor M).le
  rw [Label, mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le hi ?_ ?_)
  · rw [Index, mk_ix]
    exact succ_le_of_lt (cantor M)
  · refine ciSup_le' fun b ↦ ?_
    have h : #(Set (Iio b)) ≤ 2 ^ M := by
      rw [mk_set]
      exact power_le_power_left two_ne_zero (mk_Iio_succ_le b)
    rw [mk_option]
    refine add_le_of_le hi ?_ (one_le_aleph0.trans hi)
    simpa only [mk_prod, lift_id] using mul_le_of_le hi h h

/-- Every finite prescription of truth values appears at a common index. -/
public theorem independent : ∃ h : Label → Ix M → Prop, ∀ F : Finset Label,
    ∀ f : Label → Prop, ∃ t, ∀ l ∈ F, h l t = f l := by
  have h : #Label ≤ #(Ix M → Bool) := by
    simpa only [mk_ix, mk_arrow, lift_id, mk_bool] using label_le
  obtain ⟨b⟩ := (le_def _ _).mp h
  have : Infinite (Ix M) := aleph0_le_mk_iff.mp (by rw [mk_ix]; exact large_M.le)
  exact interpolate _ _ b

end TopologyByExample.OpenProblems.Resolved.Ludwig
