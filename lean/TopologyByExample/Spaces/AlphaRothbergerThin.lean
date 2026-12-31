/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaRothbergerBasic
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Logic.Equiv.List

/-!
# Protecting countable choices while amalgamating a matrix

To retain whole sets, protect each omission against an initial segment
of the input before trimming all later sets. For the other requirements,
choose one point at a time. A running upper bound on their codes lets
each omission miss all points chosen before it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Rothberger

open TraceFan

private theorem refine_inputs (k : Kind) (s : Family) (hs : ∀ i, (s i).Infinite)
    (R : Set (Family × Set Y)) (hr : R.Countable)
    (he : ∀ r ∈ R, Avoids r.1 r.2 ∧ (∀ n i, (s i ∩ r.1 n).Finite) ∧
      (Whole k → ∀ m : ℕ, Avoids r.1 (r.2 ∪ ⋃ i ∈ Iic m, s i))) :
    ∃ t : Family, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      (Whole k → ∀ i, (s i \ t i).Finite) ∧ ∀ r ∈ R, Avoids r.1 (r.2 ∪ ⋃ i, t i) := by
  classical
  by_cases hn : R.Nonempty
  swap
  · exact ⟨s, fun _ ↦ Subset.rfl, hs, fun _ _ ↦ by rw [sdiff_self]; exact finite_empty,
      fun r h ↦ (hn ⟨r, h⟩).elim⟩
  let := hn.to_subtype
  let := hr.to_subtype
  obtain ⟨e, hsurj⟩ := exists_surjective_nat (R × Finset Y)
  let r (j : ℕ) := (e j).1.val
  let F (j : ℕ) := (e j).2
  have h (j : ℕ) := he _ (e j).1.property
  have finish (t : Family) (ht : ∀ j, ∃ n, Disjoint ((r j).1 n)
      (((r j).2 ∪ (F j : Set Y)) ∪ ⋃ i, t i)) :
      ∀ u ∈ R, Avoids u.1 (u.2 ∪ ⋃ i, t i) := by
    intro u hu B
    obtain ⟨j, hj⟩ := hsurj (⟨u, hu⟩, B)
    have hu' : u = r j := congrArg (fun p ↦ p.1.val) hj.symm
    have hb : B = F j := congrArg Prod.snd hj.symm
    rw [hu', hb, union_right_comm]
    exact ht j
  by_cases hw : Whole k
  · choose n hn using fun j ↦ (h j).2.2 hw j (F j)
    let t (i : ℕ) := s i \ ⋃ j ∈ Iic i, (r j).1 (n j)
    have hf (i) : (s i \ t i).Finite := by
      refine ((finite_Iic i).biUnion fun j _ ↦ (h j).2.1 (n j) i).subset ?_
      intro x hx
      have hm : x ∈ ⋃ j ∈ Iic i, (r j).1 (n j) :=
        Classical.byContradiction fun h' ↦ hx.2 ⟨hx.1, h'⟩
      obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp hm
      exact mem_iUnion₂.mpr ⟨j, hj, hx.1, hj'⟩
    refine ⟨t, fun _ ↦ sdiff_subset, fun i ↦ fun ht ↦ hs i ((hf i).of_sdiff ht),
      fun _ ↦ hf, finish t fun j ↦ ⟨n j, ?_⟩⟩
    apply disjoint_union_right.mpr
    have hj := hn j
    rw [union_right_comm] at hj
    refine ⟨(disjoint_union_right.mp hj).1, disjoint_iUnion_right.mpr fun i ↦ ?_⟩
    rcases le_total i j with hij | hji
    · exact (disjoint_iUnion₂_right.mp (disjoint_union_right.mp hj).2 i hij).mono_right
        sdiff_subset
    exact disjoint_left.mpr fun x hx ht ↦ ht.2 (mem_iUnion₂.mpr ⟨j, hji, hx⟩)
  obtain ⟨code, hc⟩ := Countable.exists_injective_nat Y
  let init (m : ℕ) := ((finite_Iic m).preimage hc.injOn).toFinset
  choose n hn using fun j m ↦ (h j).1 (F j ∪ init m)
  have pick (j m : ℕ) : ∃ x ∈ s j.unpair.1, j < code x ∧
      ∀ l ≤ j, ∀ b ≤ m, x ∉ (r l).1 (n l b) := by
    have hf := (finite_Iic j).biUnion fun l _ ↦ (finite_Iic m).biUnion fun b _ ↦
      (h l).2.1 (n l b) j.unpair.1
    obtain ⟨_, ⟨x, hx, rfl⟩, hgt⟩ := (((hs j.unpair.1).sdiff hf).image hc.injOn).exists_gt j
    exact ⟨x, hx.1, hgt, fun l hl b hb hx' ↦
      hx.2 (mem_iUnion₂.mpr ⟨l, hl, mem_iUnion₂.mpr ⟨b, hb, hx.1, hx'⟩⟩)⟩
  choose f hf hgt hex using pick
  let a : ℕ → ℕ := Nat.rec 0 (fun j m ↦ max m (code (f j m)))
  have hm : Monotone a := monotone_nat_of_le_succ fun _ ↦ le_max_left _ _
  let x (j : ℕ) := f j (a j)
  let t (i : ℕ) := range fun m ↦ x (Nat.pair i m)
  refine ⟨t, fun i ↦ ?_, fun i ↦ ?_, fun h ↦ (hw h).elim, finish t fun j ↦ ?_⟩
  · apply range_subset_iff.mpr
    intro m
    simpa only [Nat.unpair_pair] using hf (Nat.pair i m) (a (Nat.pair i m))
  · apply Set.Infinite.of_image code
    apply infinite_of_forall_exists_gt
    exact fun m ↦ ⟨_, mem_image_of_mem code (mem_range_self (f := fun m ↦ x (Nat.pair i m)) m),
      (Nat.right_le_pair i m).trans_lt (hgt _ _)⟩
  refine ⟨n j (a j), disjoint_left.mpr fun z hz hz' ↦ ?_⟩
  rcases hz' with (h' | h') | h'
  · exact disjoint_left.mp (hn j (a j)) hz (Or.inl h')
  · exact disjoint_left.mp (hn j (a j)) hz (Or.inr (Finset.mem_union.mpr (Or.inl h')))
  obtain ⟨i, m, rfl⟩ := mem_iUnion.mp h'
  rcases le_or_gt j (Nat.pair i m) with hj | hj
  · exact hex _ _ j hj _ (hm hj) hz
  have hle : code (x (Nat.pair i m)) ≤ a j :=
    (show code (x (Nat.pair i m)) ≤ a (Nat.pair i m + 1) from le_max_right _ _).trans
      (hm (Nat.succ_le_of_lt hj))
  have he : x (Nat.pair i m) ∈ init (a j) :=
    ((finite_Iic _).preimage hc.injOn).mem_toFinset.mpr hle
  exact disjoint_left.mp (hn j (a j)) hz (Or.inr (Finset.mem_union.mpr (Or.inr he)))

private theorem lift_capture {k : Kind} {s t : Family} {H : Set Y} (ht : ∀ i, t i ⊆ s i)
    (hw : Whole k → ∀ i, (s i \ t i).Finite) (hc : Captures t H k) : Captures s H k := by
  by_cases h : Whole k
  · exact Matrix.lifts ht (hw h) hc
  cases k with
  | one => exact (h (Or.inl rfl)).elim
  | half => exact (h (Or.inr rfl)).elim
  | two =>
    simp only [Captures] at hc ⊢
    exact fun i ↦ (hc i).mono (inter_subset_inter (ht i) Subset.rfl)
  | three =>
    simp only [Captures] at hc ⊢
    exact hc.mono fun i hi ↦ Set.Infinite.mono (inter_subset_inter (ht i) Subset.rfl) hi
  | four =>
    simp only [Captures] at hc ⊢
    exact hc.mono fun i hi ↦ Set.Nonempty.mono (inter_subset_inter (ht i) Subset.rfl) hi

/-- Refine the inputs so their entire union preserves the required avoidances,
then apply the matrix amalgamation lemma with its countable family of tests. -/
theorem protected_amalgamation (p : Matrix.Plan) (s : Family) (hs : Matrix.Eligible p.yes s)
    (F : Set (Set Y)) (hf : F.Countable) (ho : ∀ i, ∀ B ∈ F, (s i ∩ B).Finite)
    (R : Set (Family × Set Y)) (hr : R.Countable)
    (he : ∀ r ∈ R, Avoids r.1 r.2 ∧ (∀ n i, (s i ∩ r.1 n).Finite) ∧
      (Whole p.yes → ∀ m : ℕ, Avoids r.1 (r.2 ∪ ⋃ i ∈ Iic m, s i))) :
    ∃ H ⊆ ⋃ i, s i, H.Infinite ∧ p.small H ∧ Captures s H p.yes ∧
      (∀ B ∈ F, (H ∩ B).Finite) ∧ ∀ r ∈ R, Avoids r.1 (r.2 ∪ H) := by
  obtain ⟨t, ht, hi, hw, ha⟩ := refine_inputs p.yes s hs.1 R hr he
  have hte : Matrix.Eligible p.yes t :=
    ⟨hi, fun h i j hij ↦ (hs.2 h hij).mono (ht i) (ht j)⟩
  obtain ⟨H, hH, hI, hS, hC, hF⟩ := Matrix.add p hf hte fun i B hb ↦
    (ho i B hb).subset (inter_subset_inter (ht i) Subset.rfl)
  refine ⟨H, hH.trans (iUnion_mono ht), hI, hS, lift_capture ht hw hC, hF, fun r hr' Z ↦ ?_⟩
  obtain ⟨n, hn⟩ := ha r hr' Z
  exact ⟨n, hn.mono_right (union_subset_union_left _ (union_subset_union_right _ hH))⟩

end TopologyByExample.Alpha.Rothberger
