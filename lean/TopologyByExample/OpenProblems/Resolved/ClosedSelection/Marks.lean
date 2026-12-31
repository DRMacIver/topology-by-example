/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedSelection.Matrix
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Two points carrying a prescribed sequence of marks

A row carries mark m if its entries from m onward are all m. Each row
carries at most one mark. Every sufficiently large mark is compatible with
any given finite string. We use this to pass from stabilization on patches
of a single point to simultaneous tests for a pair of points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClosedSelection

@[expose] public noncomputable section

/-- The ambient space consists of countably many rows. -/
abbrev Plane := ℕ → ℕ → ℕ

/-- The countable alphabet used for rows with a mark. -/
abbrev Letter := Σ m : ℕ, Fin m → ℕ

/-- Write a marked row. -/
def read (a : Letter) (j : ℕ) : ℕ :=
  if h : j < a.1 then a.2 ⟨j, h⟩ else a.1

/-- Attach mark m to the initial segment of length m. -/
def tag (m : ℕ) (u : ℕ → ℕ) : Letter := ⟨m, fun j ↦ u j.val⟩

/-- Freeze the rows in s, leaving the other rows free. -/
def mask (s : Finset ℕ) (a : ℕ → Letter) (x : Plane) : Plane :=
  fun i ↦ if i ∈ s then read (a i) else x i

theorem continuous_mask (s : Finset ℕ) (a : ℕ → Letter) : Continuous (mask s a) := by
  apply continuous_pi
  intro i
  by_cases hi : i ∈ s
  · simpa [mask, hi] using (continuous_const (X := Plane) (y := read (a i)))
  simpa [mask, hi] using (continuous_apply (A := fun _ : ℕ ↦ ℕ → ℕ) i)

private theorem square {U : Set Plane} (hu : IsOpen U) {x : Plane} (hx : x ∈ U) :
    ∃ N : ℕ, ∀ y : Plane, (∀ i < N, ∀ j < N, y i j = x i j) → y ∈ U := by
  by_contra! h
  choose y hy hn using h
  have ht : Tendsto y atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_pi_nhds.mpr fun j ↦ ?_
    exact tendsto_const_nhds.congr' ((eventually_gt_atTop (max i j)).mono fun n hh ↦
      (hy n i (lt_of_le_of_lt (le_max_left _ _) hh)
        j (lt_of_le_of_lt (le_max_right _ _) hh)).symm)
  obtain ⟨n, h⟩ := (show ∀ᶠ n in atTop, y n ∈ U from ht (hu.mem_nhds hx)).exists
  exact hn n h

/-- Each open patch of every finite row restriction has a smaller open
patch on which the row of sets eventually stabilizes. -/
def Stable (C : ℕ → Set Plane) : Prop :=
  ∀ s a U, IsOpen U → U.Nonempty → ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧
    ∀ᶠ m in atTop, ∀ x ∈ V, mask s a x ∈ C m

/-- Finite information sufficient for membership of the encoded point. -/
def Trapped (C : Set Plane) (a : ℕ → Letter) : Prop :=
  ∃ s : Finset ℕ, ∀ x, mask s a x ∈ C

private theorem Trapped.change {C : Set Plane} {s : Finset ℕ} {a b : ℕ → Letter}
    (h : ∀ x, mask s a x ∈ C) (e : ∀ i ∈ s, b i = a i) : Trapped C b := by
  refine ⟨s, fun x ↦ ?_⟩
  convert h x using 1
  funext i
  by_cases hi : i ∈ s <;> simp [mask, hi, e]

variable {C : ℕ → Set Plane}

private theorem Stable.block (h : Stable C) (s : Finset ℕ) (a : ℕ → Letter) :
    ∃ N : ℕ, ∀ᶠ m in atTop, ∀ g : ℕ → ℕ, (∀ i, N ≤ g i) →
      ∃ b : ℕ → Letter, (∀ i ∈ s, b i = a i) ∧ (∀ i ∉ s, (b i).1 = g i) ∧
        ∀ x, mask (s ∪ Finset.range N) b x ∈ C m := by
  obtain ⟨V, -, hv, ⟨z, hz⟩, hm⟩ := h s a univ isOpen_univ univ_nonempty
  obtain ⟨N, hN⟩ := square hv hz
  refine ⟨N, hm.mono fun m hm g hg ↦ ?_⟩
  let b (i : ℕ) := if i ∈ s then a i else tag (g i) (z i)
  refine ⟨b, fun i hi ↦ by simp [b, hi], fun i hi ↦ by simp [b, hi, tag], fun x ↦ ?_⟩
  let y : Plane := fun i ↦ if i ∈ s then z i else mask (s ∪ Finset.range N) b x i
  have hy : y ∈ V := by
    refine hN y fun i hi j hj ↦ ?_
    by_cases he : i ∈ s
    · simp [y, he]
    have hy' : y i = read (tag (g i) (z i)) := by simp [y, he, mask, hi, b]
    rw [hy']
    simp [tag, read, hj.trans_le (hg i)]
  have he : mask (s ∪ Finset.range N) b x = mask s a y := by
    funext i
    by_cases hi : i ∈ s <;> simp [mask, hi, b, y]
  exact he.symm ▸ hm y hy

/-- Any finitely many unfrozen rows can be marked as prescribed, with
one eventual threshold working for all prescriptions. -/
private theorem Stable.finite_marks (h : Stable C) (F s : Finset ℕ) (a : ℕ → Letter)
    (hd : ∀ i ∈ F, i ∉ s) :
    ∀ᶠ m in atTop, ∀ g : ℕ → ℕ, ∃ b : ℕ → Letter, (∀ i ∈ s, b i = a i) ∧
      (∀ i ∈ F, (b i).1 = g i) ∧ Trapped (C m) b := by
  induction F using Finset.strongInductionOn generalizing s a with
  | _ F ih =>
    obtain ⟨N, hN⟩ := h.block s a
    have aux (i) (hi : i ∈ F) (j : ℕ) :=
      ih (F.erase i) (Finset.erase_ssubset hi) (insert i s)
        (Function.update a i (tag j (fun _ ↦ 0))) (fun t ht ↦ by
          obtain ⟨hne, ht⟩ := Finset.mem_erase.mp ht
          simp [hne, hd t ht])
    have haux := (eventually_all_finite F.finite_toSet).mpr fun i hi ↦
      (eventually_all_finite (finite_Iio N)).mpr fun j _ ↦ aux i hi j
    refine (hN.and haux).mono fun m hm g ↦ ?_
    by_cases hg : ∀ i ∈ F, N ≤ g i
    · obtain ⟨b, hb, hb', hcov⟩ := hm.1 (fun i ↦ max N (g i)) fun i ↦ le_max_left _ _
      exact ⟨b, hb, fun i hi ↦ (hb' i (hd i hi)).trans (max_eq_right (hg i hi)),
        _, hcov⟩
    push Not at hg
    obtain ⟨i, hi, hgi⟩ := hg
    obtain ⟨b, hb, hb', hcov⟩ := hm.2 i hi (g i) hgi g
    refine ⟨b, fun t ht ↦ ?_, fun t ht ↦ ?_, hcov⟩
    · have hne : t ≠ i := by rintro rfl; exact hd t hi ht
      simpa [hne] using hb t (Finset.mem_insert_of_mem ht)
    by_cases he : t = i
    · subst t
      simpa [tag] using congrArg Sigma.fst (hb i (Finset.mem_insert_self _ _))
    exact hb' t (Finset.mem_erase.mpr ⟨he, ht⟩)

/-- Extend a pair of finite assignments to points trapped in the same
member of the sequence and jointly carrying every remaining mark. -/
def PairTest (s : Finset ℕ) (a b : ℕ → Letter) (U : Set Plane) : Prop :=
  ∀ g : ℕ → ℕ, ∃ x y : ℕ → Letter, (∀ i ∈ s, x i = a i ∧ y i = b i) ∧
    (∀ i ∉ s, (x i).1 = g i ∨ (y i).1 = g i) ∧ Trapped U x ∧ Trapped U y

theorem Stable.pair (h : Stable C) (s : Finset ℕ) (a b : ℕ → Letter) :
    ∀ᶠ m in atTop, PairTest s a b (C m) := by
  obtain ⟨N, hN⟩ := h.block s a
  let L := s ∪ Finset.range N
  have hF := h.finite_marks (L \ s) s b fun i hi ↦ (Finset.mem_sdiff.mp hi).2
  refine (hN.and hF).mono fun m hm g ↦ ?_
  obtain ⟨x, hx, -, hcx⟩ := hm.1 (fun _ ↦ N) fun _ ↦ le_rfl
  obtain ⟨y, hy, hy', hcy⟩ := hm.2 g
  let z (i : ℕ) := if i ∈ L then x i else tag (g i) (fun _ ↦ 0)
  have he (i) (hi : i ∈ L) : z i = x i := by simp [z, hi]
  refine ⟨z, y, (fun i hi ↦ ⟨(he i (Finset.mem_union_left _ hi)).trans (hx i hi), hy i hi⟩),
    fun i hi ↦ ?_, Trapped.change hcx he, hcy⟩
  by_cases hl : i ∈ L
  · exact .inr (hy' i (Finset.mem_sdiff.mpr ⟨hl, hi⟩))
  exact .inl (by simp [z, hl, tag])

end

end TopologyByExample.OpenProblems.Resolved.ClosedSelection
