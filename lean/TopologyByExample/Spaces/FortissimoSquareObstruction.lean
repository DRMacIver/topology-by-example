/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Spaces.OmegaOne
import all TopologyByExample.Theorems.CoverGames

/-!
# The square of the Fortissimo space is not 2-Markov Menger

In the canonical partition at threshold a, a point (i,j) with i < a
belongs either to the tail of row i or to its own singleton. Alternate
high and low thresholds. The low innings will miss the row tail, and
the high innings will miss the singleton. Each step uses the fact that
only finitely many ordinals can be in all sufficiently late members of
an unboundedly indexed family of finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.FortissimoSquare

open CoverGames OmegaOne

private abbrev Factor := Fortissimo OmegaOne
private abbrev Square := Factor × Factor

private def tail (a : OmegaOne) : Set Factor :=
  (Fortissimo.some '' Iio a)ᶜ

private theorem tip_mem (a : OmegaOne) : Fortissimo.point ∈ tail a := by
  simp [tail]

private theorem some_mem {a i : OmegaOne} : Fortissimo.some i ∈ tail a ↔ a ≤ i := by
  simp [tail]

private theorem open_tail (a : OmegaOne) : IsOpen (tail a) := by
  apply Fortissimo.isOpen_iff.mpr
  intro _
  apply (OmegaOne.countable_Iio a).mono
  intro i hi
  exact lt_of_not_ge fun h ↦ hi (some_mem.mpr h)

private def row (a i : OmegaOne) : Set Square :=
  {Fortissimo.some i} ×ˢ tail a

private def cell (i j : OmegaOne) : Set Square :=
  {(Fortissimo.some i, Fortissimo.some j)}

private def partition (a : OmegaOne) : Set (Set Square) :=
  {U | U = tail a ×ˢ univ ∨ (∃ i < a, U = row a i) ∨ ∃ i < a, ∃ j < a, U = cell i j}

private theorem legal_partition (a : OmegaOne) : Legal .point (partition a) := by
  refine ⟨⟨_, Or.inl rfl⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
  · rintro U (rfl | ⟨i, -, rfl⟩ | ⟨i, -, j, -, rfl⟩)
    · exact (open_tail a).prod isOpen_univ
    · exact (Fortissimo.isOpen_singleton_some i).prod (open_tail a)
    · simpa only [cell, singleton_prod_singleton] using
        (Fortissimo.isOpen_singleton_some i).prod (Fortissimo.isOpen_singleton_some j)
  rintro _ ⟨⟨x, y⟩, rfl⟩
  by_cases hx : x ∈ tail a
  · exact ⟨_, Or.inl rfl, singleton_subset_iff.mpr ⟨hx, mem_univ _⟩⟩
  obtain ⟨i, hi, rfl⟩ := notMem_compl_iff.mp hx
  by_cases hy : y ∈ tail a
  · exact ⟨_, Or.inr (Or.inl ⟨_, hi, rfl⟩), singleton_subset_iff.mpr ⟨rfl, hy⟩⟩
  obtain ⟨j, hj, rfl⟩ := notMem_compl_iff.mp hy
  exact ⟨_, Or.inr (Or.inr ⟨i, hi, j, hj, rfl⟩), subset_rfl⟩

private theorem row_injective (a : OmegaOne) : Function.Injective (row a) := by
  intro i j h
  have hm : (Fortissimo.some i, Fortissimo.point) ∈ row a i := ⟨rfl, tip_mem a⟩
  rw [h] at hm
  exact Fortissimo.some_injective hm.1

private theorem cell_injective (i : OmegaOne) : Function.Injective (cell i) := by
  intro j k h
  exact Fortissimo.some_injective (congrArg Prod.snd (singleton_injective h))

private theorem only_member {a i j : OmegaOne} (hi : i < a)
    {U : Set Square} (hu : U ∈ partition a)
    (hx : (Fortissimo.some i, Fortissimo.some j) ∈ U) :
    (a ≤ j ∧ U = row a i) ∨ (j < a ∧ U = cell i j) := by
  rcases hu with rfl | ⟨k, -, rfl⟩ | ⟨k, -, l, hl, rfl⟩
  · exact (hi.not_ge (some_mem.mp hx.1)).elim
  · have he : i = k := Fortissimo.some_injective hx.1
    exact Or.inl ⟨some_mem.mp hx.2, he ▸ rfl⟩
  · have he : i = k ∧ j = l := by simpa [cell] using hx
    obtain ⟨rfl, rfl⟩ := he
    exact Or.inr ⟨hl, rfl⟩

private def eventual (P : OmegaOne → Prop) (F : OmegaOne → Set OmegaOne) : Set OmegaOne :=
  {i | ∃ b, ∀ a > b, P a → i ∈ F a}

private theorem finite_eventual {P : OmegaOne → Prop} {F : OmegaOne → Set OmegaOne}
    (hp : ∀ b, ∃ a > b, P a) (hf : ∀ a, (F a).Finite) : (eventual P F).Finite := by
  by_contra hinf
  obtain ⟨s, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  choose! b hb using fun i h ↦ show ∃ b, ∀ a > b, P a → i ∈ F a from hs (show i ∈ s from h)
  obtain ⟨c, h⟩ := bddAbove_of_countable (hc.image b)
  obtain ⟨a, ha, hpa⟩ := hp c
  exact hi ((hf a).subset fun i hmem ↦
    hb i hmem a (lt_of_le_of_lt (h (mem_image_of_mem b hmem)) ha) hpa)

private theorem avoid {P : ℕ → OmegaOne → Prop} {F : ℕ → OmegaOne → Set OmegaOne}
    (hp : ∀ k b, ∃ a > b, P k a) (hf : ∀ k a, (F k a).Finite) (d : OmegaOne) :
    ∃ i > d, ∀ k, ∃ a > i, P k a ∧ i ∉ F k a := by
  obtain ⟨c, hc⟩ := bddAbove_of_countable
    (countable_iUnion fun k ↦ (finite_eventual (hp k) (hf k)).countable)
  obtain ⟨i, hi⟩ := exists_gt (max c d)
  refine ⟨i, lt_of_le_of_lt (le_max_right c d) hi, ?_⟩
  intro k
  by_contra! h
  exact (lt_of_le_of_lt (le_max_left c d) hi).not_ge
    (hc (mem_iUnion.mpr ⟨k, i, h⟩))

private theorem choose_thresholds (R : ℕ → OmegaOne → OmegaOne → Set (Set Square))
    (hr : ∀ n a b, (R n a b).Finite) :
    ∃ (i j : OmegaOne) (α β : ℕ → OmegaOne), ∀ k,
      i < α k ∧ α k < j ∧ j < β k ∧
      row (α k) i ∉ R (2 * k + 1) (β k) (α k) ∧
      cell i j ∉ R (2 * k) (α (k - 1)) (β k) := by
  let low (k : ℕ) (a b : OmegaOne) := row a ⁻¹' R (2 * k + 1) b a
  have hlow (k a b) : (low k a b).Finite :=
    (hr _ _ _).preimage (row_injective a).injOn
  let S (k : ℕ) (a : OmegaOne) := eventual (fun _ ↦ True) (low k a)
  have ht (b : OmegaOne) : ∃ a > b, True := (exists_gt b).imp fun _ h ↦ ⟨h, trivial⟩
  have hs (k a) : (S k a).Finite := finite_eventual ht (hlow k a)
  obtain ⟨i, -, hi⟩ := avoid (fun _ ↦ ht) hs ⊥
  choose α ha _ hα using hi
  let P (k : ℕ) (b : OmegaOne) := i ∉ low k (α k) b
  have hp (k : ℕ) (c : OmegaOne) : ∃ b > c, P k b := by
    by_contra! h
    exact hα k ⟨c, fun b hb _ ↦ not_not.mp (h b hb)⟩
  let high (k : ℕ) (b : OmegaOne) := cell i ⁻¹' R (2 * k) (α (k - 1)) b
  have hhigh (k b) : (high k b).Finite :=
    (hr _ _ _).preimage (cell_injective i).injOn
  obtain ⟨d, hd⟩ := bddAbove_of_countable (countable_range α)
  obtain ⟨j, hj, hβ⟩ := avoid hp hhigh d
  choose β hb hrow hcell using hβ
  exact ⟨i, j, α, β, fun k ↦
    ⟨ha k, lt_of_le_of_lt (hd (mem_range_self k)) hj, hb k, hrow k, hcell k⟩⟩

/-- The square of the Fortissimo space on the countable ordinals is
not 2-Markov Menger. -/
theorem not_twoMarkov :
    ¬ Wins .point .fin .two (Fortissimo OmegaOne × Fortissimo OmegaOne) := by
  rintro ⟨F, hF, hw⟩
  let test (n : ℕ) (a b : OmegaOne) (m : ℕ) := partition (if m = n then b else a)
  let R (n : ℕ) (a b : OmegaOne) := F (test n a b) n
  have hr (n a b) : (R n a b).Finite :=
    ((hw (test n a b) (fun _ ↦ legal_partition _)).1 n).2
  obtain ⟨i, j, α, β, h⟩ := choose_thresholds R hr
  let U (n : ℕ) := partition (if n % 2 = 0 then β (n / 2) else α (n / 2))
  have hl (n : ℕ) : Legal .point (U n) := legal_partition _
  have he (k : ℕ) : F U (2 * k) = R (2 * k) (α (k - 1)) (β k) := by
    apply hF
    intro m hm
    change m = 2 * k ∨ m + 1 = 2 * k at hm
    rcases hm with hm | hm
    · simp only [U, test, ite_eq_left hm, ite_eq_left (show m % 2 = 0 by omega),
        show m / 2 = k by omega]
    · simp only [U, test, ite_eq_right (show m ≠ 2 * k by omega),
        ite_eq_right (show m % 2 ≠ 0 by omega), show m / 2 = k - 1 by omega]
  have ho (k : ℕ) : F U (2 * k + 1) = R (2 * k + 1) (β k) (α k) := by
    apply hF
    intro m hm
    change m = 2 * k + 1 ∨ m + 1 = 2 * k + 1 at hm
    rcases hm with hm | hm
    · simp only [U, test, ite_eq_left hm, ite_eq_right (show m % 2 ≠ 0 by omega),
        show m / 2 = k by omega]
    · simp only [U, test, ite_eq_right (show m ≠ 2 * k + 1 by omega),
        ite_eq_left (show m % 2 = 0 by omega), show m / 2 = k by omega]
  obtain ⟨V, hV, hv⟩ := (hw U hl).2 {(Fortissimo.some i, Fortissimo.some j)} ⟨_, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hV
  have hm := (hw U hl).1 n |>.1 hn
  obtain ⟨k, hk⟩ : ∃ k : ℕ, n = 2 * k ∨ n = 2 * k + 1 := ⟨n / 2, by omega⟩
  obtain ⟨hi, hj, hb, hrow, hcell⟩ := h k
  rcases hk with rfl | rfl
  · rw [he] at hn
    rw [show U (2 * k) = partition (β k) by
      simp only [U, ite_eq_left (show 2 * k % 2 = 0 by omega), show 2 * k / 2 = k by omega]] at hm
    obtain ⟨-, rfl⟩ := (only_member ((hi.trans hj).trans hb) hm (hv rfl)).resolve_left
      (fun h ↦ hb.not_ge h.1)
    exact hcell hn
  rw [ho] at hn
  rw [show U (2 * k + 1) = partition (α k) by
    simp only [U, ite_eq_right (show (2 * k + 1) % 2 ≠ 0 by omega),
      show (2 * k + 1) / 2 = k by omega]] at hm
  obtain ⟨-, rfl⟩ := (only_member hi hm (hv rfl)).resolve_right (fun h ↦ hj.not_gt h.1)
  exact hrow hn

end TopologyByExample.FortissimoSquare
