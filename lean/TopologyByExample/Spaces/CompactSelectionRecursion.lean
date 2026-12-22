/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionSpace
public import TopologyByExample.Theorems.GapFilterCH
import all TopologyByExample.Spaces.CompactSelectionFusion
import all TopologyByExample.Theorems.GapFilterCH

/-!
# Simultaneous recursion for the filter and the labelled ladders

At each stage answer the next gap and selection requests, then attach a ladder
preserving the answers, then assign the scheduled label if it belongs to the filter.
Every filter member appears eventually because the schedule repeats cofinally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Filter

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics GapFilter Cardinal

private structure Row where
  T : Stage
  B : Set ℕ
  mem : B ∈ T.F
  R : Set I

private def past {a : I} (p : Iio a → Row) (i : I) :=
  if h : i < a then (p ⟨i, h⟩).B else univ

private structure Step (o : Oracle) (C : Challenge) (a : I) (p : Iio a → Row)
    (r : Row) : Prop where
  ext : ∀ i, Extends (p i).T r.T
  answers : Answers r.T C
  put : o.label a ∈ r.T.F → r.B = o.label a
  attached : ∃ V, Attaches V a (past p) (o.tip a) (o.pool a) r.T r.R

private theorem choose_row (o : Oracle) (C : Challenge) (a : I) (p : Iio a → Row) :
    ∃ r, Chain (fun i ↦ (p i).T) → Step o C a p r := by
  classical
  by_cases h : Chain (fun i ↦ (p i).T)
  · let : Countable (Iio a) := (to_countable (Iio a)).to_subtype
    obtain ⟨V, hv⟩ := upper h
    obtain ⟨T, he, hans⟩ := advance V C
    have ht (i) := (hv i).trans he
    have hb (i : I) (hi : i < a) : past p i ∈ T.F := by
      rw [past, dite_eq_left hi]
      exact (ht ⟨i, hi⟩).1 (p ⟨i, hi⟩).mem
    obtain ⟨U, R, hu⟩ := attach T a _ (o.tip a) (o.pool a) hb
    let L := if o.label a ∈ U.F then o.label a else univ
    have hl : L ∈ U.F := by
      unfold L
      split
      · assumption
      · exact univ_mem
    have hA : Answers U C := by
      obtain ⟨⟨A, ha, hgap⟩, hr⟩ := hans
      refine ⟨⟨A, hu.ext.1 ha, hgap⟩, fun hh ↦ ?_⟩
      obtain ⟨s, hs, hq⟩ := hr fun n A hA ↦ hh n A (hu.ext.1 hA)
      exact ⟨s, hs, hu.ext.2 hq⟩
    exact ⟨⟨U, L, hl, R⟩, fun _ ↦
      ⟨fun i ↦ (ht i).trans hu.ext, hA, fun hmem ↦ ite_eq_left hmem, T, hu⟩⟩
  exact ⟨⟨start, univ, univ_mem, ∅⟩, fun h' ↦ (h h').elim⟩

private def rows (o : Oracle) (C : I → Challenge) : I → Row :=
  wellFounded_lt.fix fun a f ↦ (choose_row o (C a) a (fun i ↦ f i i.property)).choose

private def before (p : I → Row) (a : I) (i : Iio a) := p i

private theorem valid (o : Oracle) (C : I → Challenge) (a : I) :
    Step o (C a) a (before (rows o C) a) (rows o C a) := by
  induction a using (wellFounded_lt (α := I)).induction with
  | h a ih =>
    have hc : Chain (fun i : Iio a ↦ (rows o C i).T) := by
      intro i j hij
      rcases hij.eq_or_lt with rfl | hij
      · exact ⟨le_rfl, Subset.rfl⟩
      exact (ih j j.property).ext ⟨i, hij⟩
    have e : rows o C a = (choose_row o (C a) a (before (rows o C) a)).choose := by
      rw [rows, WellFounded.fix_eq]
      rfl
    rw [e]
    exact (choose_row _ _ _ _).choose_spec hc

private theorem schedule (h : Diamond) :
    ∃ C : I → Challenge, Function.Surjective C := by
  have hF : #(Set (Finset ℕ)) ≤ 𝔠 := by
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have hsize : #Challenge ≤ #I := by
    change #((ℕ → ℕ) × (ℕ → Set (Finset ℕ))) ≤ #(RudinDowker.Index 0)
    simp only [mk_prod, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0,
      RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
    rw [← h.continuum_hypothesis]
    exact (mul_le_mul' le_rfl (power_le_power_right hF)).trans_eq
      (by rw [continuum_power_aleph0, continuum_mul_self])
  obtain ⟨e⟩ := hsize
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- The stronger conclusions of the diamond construction. Every filter member
appears literally, and a predicted set contains an entire infinite ladder. -/
def System.Full (d : System) : Prop :=
  (∀ A ∈ d.F, ∃ i, d.label i = A) ∧
  ∀ (x : I) (S : Set I),
    (∀ t : Finset ℕ, (t : Set ℕ) ⊆ d.label x → ¬{i ∈ S | (t : Set ℕ) ⊆ d.label i}.Countable) →
    ∃ a, d.tip a = x ∧ d.row a ⊆ S ∧ (d.row a).Infinite

/-- Diamond gives a system whose label filter has gaps and single selections. -/
theorem exists_system (h : Diamond) :
    ∃ d : System, CofiniteBasis d.F ∧ Gaps d.F ∧ Rothberger d.F ∧ d.Full := by
  classical
  obtain ⟨o⟩ := exists_oracle h
  obtain ⟨C, hC⟩ := schedule h
  let p := rows o C
  have hs : ∀ a, Step o (C a) a (before p a) (p a) := valid o C
  have hc : Chain (fun i ↦ (p i).T) := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | hij
    · exact ⟨le_rfl, Subset.rfl⟩
    exact (hs j).ext ⟨i, hij⟩
  let F := ⨅ i, (p i).T.F
  have hle (i : I) : F ≤ (p i).T.F := iInf_le _ i
  let B (i : I) := (p i).B
  have hp (a i : I) (hi : i < a) : past (before p a) i = B i := dite_eq_left hi
  have hsub (a i : I) : B i ⊆ past (before p a) i := by
    by_cases hi : i < a
    · exact (hp a i hi).symm.subset
    rw [past, dite_eq_right hi]
    exact subset_univ _
  choose V hv using fun a ↦ (hs a).attached
  have onto : ∀ A ∈ F, ∃ i, B i = A := by
    intro A ha
    obtain ⟨i, hi⟩ := appears hc ha
    obtain ⟨j, hij, hj⟩ := o.late A i
    exact ⟨j, ((hs j).put (hj.symm ▸ (hc i j hij.le).1 hi)).trans hj⟩
  have guess : ∀ (x : I) (S : Set I),
      (∀ t : Finset ℕ, (t : Set ℕ) ⊆ B x → ¬{i ∈ S | (t : Set ℕ) ⊆ B i}.Countable) →
      ∃ a, o.tip a = x ∧ (p a).R ⊆ S ∧ (p a).R.Infinite := by
    intro x S hh
    obtain ⟨a, hx, hs', hr⟩ := o.ready B x S hh
    refine ⟨a, hx, (hv a).pool.trans hs', (hv a).hit ?_⟩
    refine ⟨hr.1, hr.2.1, fun t ht b hb ↦ ?_⟩
    rw [hp a _ hr.2.1] at ht
    obtain ⟨y, hy, hy', hby, hty⟩ := hr.2.2 t ht b hb
    exact ⟨y, hy, hy', hby, hty.trans (hsub _ _)⟩
  let d : System := {
    F := F
    label := B
    mem := fun i ↦ hle i (p i).mem
    base := fun A ha ↦ (onto A ha).imp fun _ he ↦ he.subset
    row := fun a ↦ (p a).R
    tip := o.tip
    below := fun a ↦ (hv a).below
    thin := fun a ↦ (hv a).thin
    converge := by
      intro a t ht
      refine ((hv a).approx t (ht.trans (hsub _ _))).subset ?_
      rintro i ⟨hi, hn⟩
      exact ⟨hi, by rwa [hp a i ((hv a).below hi)]⟩
    common := by
      intro a
      obtain ⟨D, hD, hs'⟩ := (hv a).shared
      refine ⟨D, hle a hD, fun i hi ↦ ?_⟩
      rw [← hp a i ((hv a).below hi)]
      exact hs' i hi
    hit := by
      intro x S hh
      obtain ⟨a, hx, hsub, hi⟩ := guess x S hh
      exact ⟨a, hx, hi.mono (subset_inter Subset.rfl hsub)⟩
    quiet := by
      intro f
      obtain ⟨a, hl, hf, _, _, hg⟩ := o.guess ⊥ ∅ f
      exact ⟨a, hl, subset_empty_iff.mp ((hv a).pool.trans
        (hg.subset.trans inter_subset_left)), hf⟩ }
  refine ⟨d, ⟨?_, (hle ⊥).trans (p ⊥).T.cof⟩, ?_, ?_, onto, guess⟩
  · apply forall_mem_nonempty_iff_neBot.mp
    intro A ha
    obtain ⟨i, hi⟩ := appears hc ha
    exact (p i).T.proper.nonempty_of_mem hi
  · intro f
    obtain ⟨i, hi⟩ := hC (f, fun _ ↦ ∅)
    have h := (hs i).answers
    rw [hi] at h
    obtain ⟨A, ha, hgap⟩ := h.1
    exact ⟨A, hle i ha, hgap⟩
  intro P hP
  obtain ⟨i, hi⟩ := hC (id, P)
  have h := (hs i).answers
  rw [hi] at h
  obtain ⟨s, hs, hr⟩ := h.2 fun n A ha ↦ hP n A (hle i ha)
  refine ⟨s, hs, fun A ha ↦ ?_⟩
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ :=
    persists hc (P := range s) (mem_iUnion.mpr ⟨i, hr⟩) A ha
  exact ⟨j, hj⟩

end TopologyByExample.LabelledLadders
