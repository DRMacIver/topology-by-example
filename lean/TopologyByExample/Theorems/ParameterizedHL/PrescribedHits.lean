/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.PositiveLevels
import Mathlib.Data.Set.Finite.Powerset

/-!
# Prescribing the exact set of hits

Any selection made from initial segments that retains infinitely many points of
every infinite input has a continuous right inverse on all subsets of a thinner
set. For a diagonal ideal this thinner set may be kept positive. Applying this
to parametrised Halpern–Läuchli makes the successful levels themselves positive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set

/-- A selector retaining infinitely many points of every infinite subset of
the reservoir, whose decisions use only the input through the current index. -/
structure PrefixSelection (H : Set ℕ → Set ℕ) (A : Set ℕ) : Prop where
  /-- Only input indices may be selected. -/
  sub : ∀ B, H B ⊆ B
  /-- Selection commutes with restriction to any initial segment. -/
  take : ∀ B n, H (B ∩ Iio n) = H B ∩ Iio n
  /-- There are infinitely many successes on each infinite input in the reservoir. -/
  often : ∀ B ⊆ A, B.Infinite → (H B).Infinite

namespace PrefixSelection

variable {H : Set ℕ → Set ℕ} {A D : Set ℕ} {I : Set (Set ℕ)}

private def Next (A : Set ℕ) (H : Set ℕ → Set ℕ) (n : ℕ) (s : Set ℕ) (k : ℕ) : Prop :=
  ∃ u ⊆ A ∩ Iio (k + 1), u ∩ Iio n = s ∧ H u = insert k (H s)

private theorem finite_bad (h : PrefixSelection H A) (n : ℕ) (s : Set ℕ)
    (hs : s ⊆ A ∩ Iio n) : {k ∈ A | ¬ Next A H n s k}.Finite := by
  classical
  let F := {k ∈ A | ¬ Next A H n s k}
  change F.Finite
  by_contra hf
  let B := s ∪ (F \ Iio n)
  have hb : B ⊆ A := union_subset (hs.trans inter_subset_left) (fun _ hi ↦ hi.1.1)
  have hi : B.Infinite := ((show F.Infinite from hf).sdiff (finite_Iio n)).mono subset_union_right
  have he : B ∩ Iio n = s := by
    ext i
    exact ⟨fun ht ↦ ht.1.resolve_right fun hn ↦ hn.2 ht.2, fun ht ↦ ⟨.inl ht, (hs ht).2⟩⟩
  have ex : ∃ k, n ≤ k ∧ k ∈ H B := by
    obtain ⟨k, hk, hl⟩ := (h.often _ hb hi).exists_gt n
    exact ⟨k, hl.le, hk⟩
  let k := Nat.find ex
  have hk : n ≤ k ∧ k ∈ H B := Nat.find_spec ex
  have hk' : k ∈ F :=
    ((h.sub _ hk.2).resolve_left fun ht ↦ hk.1.not_gt (hs ht).2).1
  apply hk'.2
  refine ⟨B ∩ Iio (k + 1), inter_subset_inter_left _ hb, ?_, ?_⟩
  · rw [inter_assoc, inter_eq_self_of_subset_right
      (Iio_subset_Iio (hk.1.trans (Nat.le_succ k))), he]
  · rw [h.take, ← he, h.take]
    ext i
    constructor
    · rintro ⟨hi, hil⟩
      rcases lt_or_ge i n with hn | hn
      · exact .inr ⟨hi, hn⟩
      exact .inl (le_antisymm (Nat.le_of_lt_succ hil) (Nat.find_min' ex ⟨hn, hi⟩))
    rintro (rfl | ⟨hi, hn⟩)
    · exact ⟨hk.2, Nat.lt_succ_self _⟩
    exact ⟨hi, lt_of_lt_of_le (show i < n from hn) (hk.1.trans (Nat.le_succ _))⟩

private def Good (A : Set ℕ) (H : Set ℕ → Set ℕ) (n : ℕ) : Set ℕ :=
  {k ∈ A | ∀ i ≤ n, ∀ s ⊆ A ∩ Iio i, Next A H i s k}

private theorem finite_exceptions (h : PrefixSelection H A) (n : ℕ) :
    (A \ Good A H n).Finite := by
  refine ((finite_Iic n).biUnion fun i _ ↦
    ((finite_Iio i).subset (inter_subset_right (s := A))).powerset.biUnion
      fun s hs ↦ h.finite_bad i s hs).subset ?_
  rintro k ⟨ha, hk⟩
  by_contra hb
  apply hk
  refine ⟨ha, fun i hi s hs ↦ ?_⟩
  by_contra h'
  exact hb (mem_biUnion hi (mem_biUnion hs ⟨ha, h'⟩))

private theorem thin (h : PrefixSelection H A) (hI : DiagonalIdeal I) (ha : A ∉ I) :
    ∃ D ∉ I, Diagonal (Good A H) D := by
  apply hI.diagonal
  · intro i j hij k hk
    exact ⟨hk.1, fun l hl ↦ hk.2 l (hl.trans hij)⟩
  intro n hn
  apply ha
  refine hI.lower ?_ (hI.union hn (hI.finite _ (h.finite_exceptions n)))
  intro k hk
  exact (em (k ∈ Good A H n)).imp_right (And.intro hk)

private def start (D : Set ℕ) : ℕ → ℕ := by
  classical
  exact Nat.rec 0 fun i j ↦ if i ∈ D then i + 1 else j

private theorem start_le (D : Set ℕ) (n : ℕ) : start D n ≤ n := by
  classical
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    change (if n ∈ D then n + 1 else start D n) ≤ n + 1
    split
    · exact le_rfl
    · exact ih.trans (Nat.le_succ _)

private theorem start_step (D : Set ℕ) (n : ℕ) [Decidable (n ∈ D)] :
    start D (n + 1) = if n ∈ D then n + 1 else start D n := by
  classical
  unfold start
  simp

private theorem start_mono (D : Set ℕ) : Monotone (start D) := by
  classical
  apply monotone_nat_of_le_succ
  intro n
  rw [start_step]
  split
  · exact (start_le D n).trans (Nat.le_succ n)
  · exact le_rfl

private theorem allows (hd : Diagonal (Good A H) D) (k : ℕ) (hk : k ∈ D) :
    ∀ n ≤ k, k ∈ Good A H (start D n) := by
  classical
  intro n hn
  induction n with
  | zero => exact hd.1 hk
  | succ n ih =>
    rw [start_step]
    split
    · exact hd.2 _ ‹n ∈ D› _ hk hn
    · exact ih (Nat.le_of_succ_le hn)

/-- A right inverse for the selection operation. It recovers precisely the
requested indices, also by intersection with the thinner reservoir. Decisions
through each retained level use just the requested indices through that level. -/
structure SectionOn (H : Set ℕ → Set ℕ) (A D : Set ℕ) (θ : Set ℕ → Set ℕ) : Prop where
  /-- The expanded set uses only indices in the reservoir. -/
  within : ∀ C ⊆ D, θ C ⊆ A
  /-- The additional indices lie outside the thinner reservoir. -/
  trace : ∀ C ⊆ D, θ C ∩ D = C
  /-- The requested indices are exactly the hits. -/
  hits : ∀ C ⊆ D, H (θ C) = C
  /-- A modulus of continuity at each retained index. -/
  agree : ∀ k ∈ D, ∀ C ⊆ D, ∀ C' ⊆ D, C ∩ Iio (k + 1) = C' ∩ Iio (k + 1) →
    θ C ∩ Iio (k + 1) = θ C' ∩ Iio (k + 1)

/-- On a positive set of indices, every subset can be prescribed as the
exact set of successes, with a continuous choice of the input. -/
theorem exists_section (h : PrefixSelection H A) (hI : DiagonalIdeal I) (ha : A ∉ I) :
    ∃ D ⊆ A, D ∉ I ∧ ∃ θ, SectionOn H A D θ := by
  classical
  obtain ⟨D, hp, hd⟩ := h.thin hI ha
  have hda : D ⊆ A := fun _ hk ↦ (hd.1 hk).1
  have hi : D.Infinite := fun hf ↦ hp (hI.finite _ hf)
  have next (n : ℕ) (s : Set ℕ) (hn : n ∈ D) (hs : s ⊆ A ∩ Iio (start D n)) :
      Next A H (start D n) s n :=
    (allows hd n hn n le_rfl).2 _ le_rfl s hs
  unfold Next at next
  choose! fill hfill heq hhit using next
  let q (C : Set ℕ) : ℕ → Set ℕ :=
    Nat.rec ∅ fun n s ↦ if n ∈ C then fill n s else s
  have eq (C : Set ℕ) (n : ℕ) :
      q C (n + 1) = if n ∈ C then fill n (q C n) else q C n := rfl
  have sub (C : Set ℕ) (hc : C ⊆ D) (n : ℕ) : q C n ⊆ A ∩ Iio (start D n) := by
    induction n with
    | zero => exact empty_subset _
    | succ n ih =>
      rw [eq]
      split
      · next hn =>
        rw [start_step, ite_eq_left (hc hn)]
        exact hfill n _ (hc hn) ih
      exact ih.trans (inter_subset_inter_right _ (Iio_subset_Iio (start_mono D (Nat.le_succ n))))
  have step (C : Set ℕ) (hc : C ⊆ D) (n : ℕ) : q C (n + 1) ∩ Iio (start D n) = q C n := by
    rw [eq]
    split
    · exact heq n _ (hc ‹n ∈ C›) (sub C hc n)
    · exact inter_eq_self_of_subset_left ((sub C hc n).trans inter_subset_right)
  have succ (C : Set ℕ) (hc : C ⊆ D) (n : ℕ) : H (q C n) = C ∩ Iio n := by
    induction n with
    | zero =>
      have ht : H ∅ = ∅ := eq_empty_of_subset_empty (h.sub ∅)
      exact ht.trans (by simp)
    | succ n ih =>
      rw [eq]
      split
      · next hn =>
        rw [hhit n _ (hc hn) (sub C hc n), ih]
        ext i
        simp only [mem_insert_iff, mem_inter_iff, mem_Iio, Nat.lt_succ_iff]
        exact ⟨fun h' ↦ h'.elim (fun he ↦ ⟨he.symm ▸ hn, he.le⟩)
            (fun h' ↦ ⟨h'.1, h'.2.le⟩),
          fun h' ↦ h'.2.eq_or_lt.imp_right (And.intro h'.1)⟩
      · next hn =>
        rw [ih]
        ext i
        exact ⟨fun h' ↦ ⟨h'.1, Nat.lt_succ_of_lt h'.2⟩,
          fun h' ↦ ⟨h'.1, lt_of_le_of_ne (Nat.le_of_lt_succ h'.2) (fun he ↦ hn (he ▸ h'.1))⟩⟩
  let θ (C : Set ℕ) := ⋃ n, q C n
  have limit (C : Set ℕ) (hc : C ⊆ D) (n : ℕ) : θ C ∩ Iio (start D n) = q C n := by
    have mono : Monotone (q C) := by
      apply monotone_nat_of_le_succ
      intro m
      exact (step C hc m).symm.subset.trans inter_subset_left
    ext i
    refine ⟨?_, fun h' ↦ ⟨mem_iUnion.mpr ⟨n, h'⟩, (sub C hc n h').2⟩⟩
    rintro ⟨h', hl⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp h'
    rcases le_total m n with le | le
    · exact mono le hm
    induction m, le using Nat.le_induction with
    | base => exact hm
    | succ m le ih =>
      apply ih
      rw [← step C hc m]
      exact ⟨hm, Iio_subset_Iio (start_mono D le) hl⟩
  have atD (C : Set ℕ) (hc : C ⊆ D) (n : ℕ) (hn : n ∈ D) :
      θ C ∩ Iio (n + 1) = q C (n + 1) := by
    simpa only [start_step, ite_eq_left hn] using limit C hc (n + 1)
  have hits (C : Set ℕ) (hc : C ⊆ D) : H (θ C) = C := by
    ext i
    obtain ⟨n, hn, hi'⟩ := hi.exists_gt i
    have ht := succ C hc (n + 1)
    rw [← atD C hc n hn, h.take] at ht
    simpa only [mem_inter_iff, mem_Iio, Nat.lt_succ_of_lt hi', and_true] using Set.ext_iff.mp ht i
  refine ⟨D, hda, hp, θ, ?_, ?_, hits, ?_⟩
  · intro C hc
    exact iUnion_subset fun n ↦ (sub C hc n).trans inter_subset_left
  · intro C hc
    apply Subset.antisymm _ (subset_inter ((hits C hc).symm.subset.trans (h.sub _)) hc)
    rintro n ⟨hn, hd'⟩
    by_contra hn'
    have hq : n ∈ q C (n + 1) := by
      rw [← atD C hc n hd']
      exact ⟨hn, Nat.lt_succ_self n⟩
    rw [eq, ite_eq_right hn'] at hq
    exact (start_le D n).not_gt (sub C hc n hq).2
  · intro k hk C hc C' hc' he
    rw [atD C hc k hk, atD C' hc' k hk]
    have same (n : ℕ) (hn : n ≤ k + 1) : q C n = q C' n := by
      induction n with
      | zero => rfl
      | succ n ih =>
        have eqn : n ∈ C ↔ n ∈ C' := by
          simpa only [mem_inter_iff, mem_Iio, show n < k + 1 from hn, and_true]
            using Set.ext_iff.mp he n
        rw [eq, eq, ih (Nat.le_of_succ_le hn), if_congr eqn rfl rfl]
    exact same _ le_rfl

end PrefixSelection

variable {d : ℕ} {D : Type} {I : Set (Set ℕ)}

/-- The levels belonging to the input where the prescribed colour occurs
throughout the product of projections of the given perfect sets. -/
def hits (g : Colouring d D) (P : Fin d → Set Path) (e : D) (B : Set ℕ) : Set ℕ :=
  {k ∈ B | ∀ u : Fin d → Fin k → Bool, (∀ j, u j ∈ initial k '' P j) →
    g k {i | i.val ∈ B} u = e}

private theorem hits_prefix (g : Colouring d D) (P : Fin d → Set Path) (e : D)
    (B : Set ℕ) (n : ℕ) : hits g P e (B ∩ Iio n) = hits g P e B ∩ Iio n := by
  ext k
  by_cases h : k < n
  · have he : {i : Fin k | i.val ∈ B ∩ Iio n} = {i : Fin k | i.val ∈ B} := by
      ext i
      simp [i.isLt.trans h]
    simp only [hits, mem_ofPred_eq, he]
    simp [h]
  · simp [hits, h]

/-- One fixed colour and perfect product work on every infinite subset of
a positive reservoir. Moreover, we may prescribe the exact successes on any
subset of a positive thinner reservoir by continuously inserting extra points. -/
theorem DiagonalIdeal.prescribed_hits (h : DiagonalIdeal I) {S : Set ℕ} (hs : S ∉ I)
    [Finite D] [Nonempty D] (g : Colouring d D) :
    ∃ A ⊆ S, A ∉ I ∧ ∃ e P, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
      PrefixSelection (hits g P e) A ∧
      ∃ T ⊆ A, T ∉ I ∧ ∃ θ, PrefixSelection.SectionOn (hits g P e) A T θ := by
  obtain ⟨A, has, ha, e, P, hp, hh⟩ := h.positive_levels hs g
  have sel : PrefixSelection (hits g P e) A :=
    ⟨fun _ _ hk ↦ hk.1, hits_prefix g P e, hh⟩
  exact ⟨A, has, ha, e, P, hp, sel, sel.exists_section h ha⟩

end TopologyByExample.ParameterizedHL
