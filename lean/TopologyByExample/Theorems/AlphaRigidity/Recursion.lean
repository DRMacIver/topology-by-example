/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Trace
import TopologyByExample.Spaces.WideDiscreteBounds

/-!
# The labelled first-gap recursion

Under 𝔭 = 𝔠 enumerate the possible heights of row tails and all matrices
simultaneously. Each step adds an infinite trace in those tails. For a
disjoint matrix not already ruled out by a trace there are two cases.
If a finite block destroys the invariant, choose the new trace inside
it. Otherwise a safe infinite block exists and can be thinned to a
promise capturing almost all of each row in the block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open Cardinal hiding univ

namespace TopologyByExample.Alpha.BranchPromises

open PsiPartitions CardinalCharacteristics

/-- A height to defeat, a matrix to handle and a requested label. -/
abbrev Task := (ℕ → ℕ) × (ℕ → Set ℕ) × Bits

/-- A step records the limit of the labels, the trace and a promise
for which all traces must be orthogonal. -/
structure Entry where
  /-- The limit label. -/
  point : Bits
  /-- A member of the almost disjoint family. -/
  trace : Set ℕ
  /-- The set preserved for this matrix, possibly empty. -/
  keep : Set ℕ
deriving Inhabited

variable {I : Type}

/-- The obligations of each step relative to previous choices. -/
structure Works (old : I → Entry) (d : Entry) (t : Task) : Prop where
  /-- The new promise preserves the invariant. -/
  rich : Rich (fun i ↦ (old i).keep) d.keep
  /-- The trace has the prescribed properties. -/
  chosen : NewTrace (fun i ↦ (old i).keep) (fun i ↦ (old i).point) t.1 d.keep d.point d.trace
  /-- The promise is orthogonal to previous traces. -/
  orthogonal : ∀ i, (d.keep ∩ (old i).trace).Finite
  /-- The matrix is either ruled out or handled by this promise. -/
  capture : Pairwise (Disjoint on t.2.1) → (∀ n i, (t.2.1 n ∩ (old i).trace).Finite) →
    (∀ n, (t.2.1 n ∩ d.trace).Finite) →
    d.keep ⊆ ⋃ n, t.2.1 n ∧ {n | (t.2.1 n \ d.keep).Finite}.Infinite
  /-- A task with a nondisjoint matrix can be used to include a new label. -/
  request : ¬Pairwise (Disjoint on t.2.1) → t.2.2 ∉ range (fun i ↦ (old i).point) →
    d.point = t.2.2

private theorem not_rich_univ (P : I → Set ℕ) : ¬Rich P univ := by
  intro hr
  obtain ⟨m, _, h⟩ := hr _ isOpen_univ univ_nonempty ∅ 0
  exact h (by simp [residual])

private theorem next_entry (hi : #I < pseudoIntersectionNumber) (old : I → Entry)
    (hr : Rich (fun i ↦ (old i).keep) ∅) (t : Task) : ∃ d, Works old d t := by
  let P i := (old i).keep
  let v i := (old i).point
  let s := t.2.1
  by_cases he : Pairwise (Disjoint on s) ∧ ∀ n i, (s n ∩ (old i).trace).Finite
  · by_cases hb : ∀ H : Set ℕ, H.Finite → Rich P (block s H)
    · obtain ⟨H, hH, hkeep⟩ :=
        exists_rich_block (hi.trans_le pseudoIntersectionNumber_le_continuum) he.1 hb
      obtain ⟨U, -, hu, hf⟩ := WideDiscrete.thin (s := s) (fun _ ↦ to_countable _)
        (fun i ↦ (old i).traceᶜ) (fun i n ↦ by simpa only [sdiff_compl] using he.2 n i)
        (hi.trans_le pseudoIntersectionNumber_le_boundingNumber)
      let C := U ∩ block s H
      have hc : Rich P C := hkeep.mono inter_subset_right
      obtain ⟨x, A, _, ha⟩ := exists_new_trace hi hc v t.1 (not_rich_univ P)
      refine ⟨⟨x, A, C⟩, hc, ha, fun i ↦ ?_, fun _ _ _ ↦ ⟨?_, hH.mono ?_⟩,
        fun hn ↦ (hn he.1).elim⟩
      · have h : (U ∩ (old i).trace).Finite := by simpa only [sdiff_compl] using hf i
        exact h.subset (inter_subset_inter inter_subset_left Subset.rfl)
      · rintro z ⟨_, hz⟩
        obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp hz
        exact mem_iUnion.mpr ⟨n, hn⟩
      intro n hn
      exact (hu n).subset fun z hz ↦
        ⟨hz.1, fun h ↦ hz.2 ⟨h, mem_iUnion₂.mpr ⟨n, hn, hz.1⟩⟩⟩
    push Not at hb
    obtain ⟨H, hH, hbad⟩ := hb
    obtain ⟨x, A, hA, ha⟩ := exists_new_trace hi hr v t.1 hbad
    refine ⟨⟨x, A, ∅⟩, hr, ha, by simp, fun _ _ hf ↦ (ha.infinite ?_).elim,
      fun hn ↦ (hn he.1).elim⟩
    apply (hH.biUnion (t := fun n ↦ s n ∩ A) (fun n _ ↦ hf n)).subset
    intro z hz
    obtain ⟨n, hn, hz'⟩ := mem_iUnion₂.mp (hA hz)
    exact mem_iUnion₂.mpr ⟨n, hn, hz', hz⟩
  obtain ⟨x, A, ha, hx⟩ := exists_trace_with_request hi hr v t.1 t.2.2
  exact ⟨⟨x, A, ∅⟩, hr, ha, by simp, fun h h' _ ↦ (he ⟨h, h'⟩).elim, fun _ ↦ hx⟩

/-- The stages are the initial ordinal of the continuum. -/
abbrev Stage := continuum.{0}.ord.ToType

private theorem size : #Stage = 𝔠 := by simp [Stage]

private theorem enumeration : ∃ e : Stage → Task, Surjective e := by
  have he : #Task = #Stage := by
    have hb : #Bits = 𝔠 := by simpa only [mk_univ] using cardinality_fullTree
    simp only [hb, Task, size, mk_prod, mk_arrow, mk_nat, lift_id, mk_set, aleph0_power_aleph0,
      two_power_aleph0, continuum_power_aleph0, continuum_mul_self]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  exact ⟨e, e.surjective⟩

private theorem small (h : pseudoIntersectionNumber = 𝔠) (a : Stage) :
    #(Iio a) < pseudoIntersectionNumber :=
  (mk_Iio_lt a (by rw [size, Ordinal.type_toType])).trans_eq (size.trans h.symm)

/-- Every exclusion list has a last member unless it is empty. Thus
the invariant for the history follows from the invariants at past stages. -/
private theorem history {a : Stage} (P : Stage → Set ℕ)
    (h : ∀ b < a, Rich (fun j : Iio b ↦ P j.val) (P b)) :
    Rich (fun j : Iio a ↦ P j.val) ∅ := by
  classical
  intro U ho hu J k
  rcases J.eq_empty_or_nonempty with rfl | hj
  · exact ⟨k, le_rfl, by simpa [residual, block] using infinite_row ho hu k⟩
  let b := J.max' hj
  let F := (J.image Subtype.val).subtype (· < b.val)
  obtain ⟨m, hm, hR⟩ := h b.val b.property U ho hu F k
  refine ⟨m, hm, hR.mono ?_⟩
  rintro z ⟨hz, hneg⟩
  refine ⟨hz, fun hn ↦ hneg ?_⟩
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hn.resolve_left (notMem_empty _))
  rcases (show i ≤ b from J.le_max' i hi).eq_or_lt with rfl | hlt
  · exact .inl hzi
  exact .inr (mem_iUnion₂.mpr ⟨⟨i.val, hlt⟩, Finset.mem_subtype.mpr
    (Finset.mem_image.mpr ⟨i, hi, rfl⟩), hzi⟩)

section Recursion

variable (P : Entry → Set ℕ) (W : ∀ I : Type, (I → Entry) → Entry → Task → Prop)
    (step : ∀ {I : Type}, #I < pseudoIntersectionNumber → ∀ old : I → Entry,
      Rich (P ∘ old) ∅ → ∀ t : Task, ∃ d, Rich (P ∘ old) (P d) ∧ W I old d t)

include step

private def stage (h : pseudoIntersectionNumber = 𝔠) (e : Stage → Task) : Stage → Entry := by
  classical
  exact wellFounded_lt.fix fun a old ↦
    if hr : Rich (fun i : Iio a ↦ P (old i.val i.property)) ∅ then
      (step (small h a) (fun i ↦ old i.val i.property) hr (e a)).choose
    else default

private theorem spec (h : pseudoIntersectionNumber = 𝔠) (e : Stage → Task) (a : Stage) :
    let f := stage P W step h e
    Rich (fun i : Iio a ↦ P (f i.val)) (P (f a)) ∧
      W _ (fun i : Iio a ↦ f i.val) (f a) (e a) := by
  let f := stage P W step h e
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have hr := history (a := a) (P ∘ f) (fun b hb ↦ (ih b hb).1)
    let old (i : Iio a) := f i.val
    have he : f a = (step (small h a) old hr (e a)).choose := by
      conv => lhs; unfold f; rw [stage, WellFounded.fix_eq]
      split
      · rfl
      next hn => exact (hn hr).elim
    change Rich (P ∘ old) (P (f a)) ∧ W _ old (f a) (e a)
    rw [he]
    exact (step (small h a) old hr (e a)).choose_spec

/-- Carry out a succession of choices with the invariant on the
specified encoding of each promise, under 𝔭 = 𝔠. -/
theorem run (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (e : Stage → Task) (f : Stage → Entry), Surjective e ∧
      ∀ a, W _ (fun i : Iio a ↦ f i.val) (f a) (e a) := by
  obtain ⟨e, he⟩ := enumeration
  exact ⟨e, stage P W step h e, he, fun a ↦ (spec P W step h e a).2⟩

end Recursion

/-- Under 𝔭 = 𝔠 all tasks can be met in one labelled family. -/
theorem exists_entries (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (e : Stage → Task) (f : Stage → Entry), Surjective e ∧
      ∀ a, Works (fun i : Iio a ↦ f i.val) (f a) (e a) := by
  refine run Entry.keep (@Works) ?_ h
  intro I hi old hr t
  obtain ⟨d, hd⟩ := next_entry hi old hr t
  exact ⟨d, hd.rich, hd⟩

/-- A matrix neither disjoint nor infinite in its rows, for scheduling
a requested label. -/
def dummy (_ : ℕ) : Set ℕ := {0}

/-- Fresh limits at every step and a request for every label ensure
that the limit map is bijective. -/
theorem bijective_limits {e : Stage → Task} {f : Stage → Entry} (he : Surjective e)
    (hf : ∀ a, (f a).point ∉ range (fun i : Iio a ↦ (f i.val).point))
    (hr : ∀ a, (e a).2.1 = dummy → (e a).2.2 ∉ range (fun i : Iio a ↦ (f i.val).point) →
      (f a).point = (e a).2.2) : Bijective fun a ↦ (f a).point := by
  constructor
  · intro a b h
    rcases lt_trichotomy a b with hlt | he' | hgt
    · exact (hf b ⟨⟨a, hlt⟩, h⟩).elim
    · exact he'
    exact (hf a ⟨⟨b, hgt⟩, h.symm⟩).elim
  intro x
  obtain ⟨a, ha⟩ := he (0, dummy, x)
  have hx := hr a
  rw [ha] at hx
  by_cases h : x ∈ range (fun i : Iio a ↦ (f i.val).point)
  · obtain ⟨i, hi⟩ := h
    exact ⟨i.val, hi⟩
  exact ⟨a, hx rfl h⟩

end TopologyByExample.Alpha.BranchPromises
