/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.Waerden.Towers

/-!
# Separated finite blocks

Select the next block so far out that every one of its image values
exceeds twice all previous image values. In a progression only the first
step can cross such a gap. This costs at most one extra term in the bound
on lengths.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Waerden

open Set Filter

open Cardinal

variable {k : ℕ} {A B : Set ℕ}

theorem Sparse.mono (ha : Sparse A) (hs : B ⊆ A) : Sparse B := by
  obtain ⟨m, hm, h⟩ := ha
  exact ⟨m, hm, fun _ hx ht ↦ h _ hx fun i ↦ hs (ht i)⟩

theorem avoid_single {x : ℕ} (ha : A ⊆ {x}) : Avoid 2 A := by
  rintro f ⟨a, d, hd, hf⟩ h
  have he : f 0 = f 1 := (show f 0 = x from ha (h 0)).trans (ha (h 1) : f 1 = x).symm
  rw [hf, hf] at he
  simp at he
  omega

theorem collect (k : ℕ) (f : ℕ → ℕ) (P : ℕ → Set ℕ → Prop)
    (hp : ∀ n M : ℕ, ∃ S : Set ℕ, P n S ∧ S.Finite ∧ Avoid (k + 2) (f '' S) ∧
      ∀ x ∈ S, M < f x) :
    ∃ S : ℕ → Set ℕ, (∀ n, P n (S n)) ∧ Sparse (f '' ⋃ n, S n) := by
  choose T ht hfin hav hbig using hp
  have hex (n M) : ∃ m, M ≤ m ∧ ∀ x ∈ T n M, 2 * f x ≤ m := by
    obtain ⟨m, hm⟩ := ((hfin n M).image (fun x ↦ 2 * f x)).bddAbove
    exact ⟨max M m, le_max_left .., fun x hx ↦
      (hm (mem_image_of_mem (fun x ↦ 2 * f x) hx)).trans (le_max_right ..)⟩
  choose t hm hmax using hex
  let b : ℕ → ℕ := Nat.rec 0 t
  have hb : Monotone b := monotone_nat_of_le_succ fun n ↦ hm n _
  let S := fun n ↦ T n (b n)
  have hs {i j x y} (hij : i < j) (hx : x ∈ f '' S i) (hy : y ∈ f '' S j) :
      2 * x < y := by
    obtain ⟨x, hx, rfl⟩ := hx
    obtain ⟨y, hy, rfl⟩ := hy
    exact lt_of_le_of_lt ((hmax i _ _ hx).trans (hb (show i + 1 ≤ j from hij))) (hbig j _ _ hy)
  refine ⟨S, fun n ↦ ht n _, k + 3, by omega, ?_⟩
  rintro u ⟨a, d, hd, hu⟩ h
  rw [image_iUnion] at h
  choose j hj using fun i ↦ mem_iUnion.mp (h i)
  have hj' : ∀ i : Fin (k + 2), j i.succ = j 1 := by
    intro i
    induction i using Fin.induction with
    | zero => rfl
    | succ i ih =>
      refine Eq.trans ?_ ih
      have hstep : u i.castSucc.succ ≤ u i.succ.succ ∧
          u i.succ.succ ≤ 2 * u i.castSucc.succ := by
        rw [hu, hu]
        simp only [Fin.val_succ, Fin.val_castSucc, Nat.succ_mul]
        omega
      rcases lt_trichotomy (j i.succ.succ) (j i.castSucc.succ) with hl | he | hg
      · have := hs hl (hj _) (hj _)
        omega
      · exact he
      · have := hs hg (hj _) (hj _)
        omega
  apply hav (j 1) (b (j 1)) (fun i ↦ u i.succ) ⟨a + d, d, hd, fun i ↦ ?_⟩
  · intro i
    change u i.succ ∈ f '' S (j 1)
    rw [← hj' i]
    exact hj _
  · change u i.succ = _
    rw [hu, Fin.val_succ, Nat.succ_mul]
    omega

theorem sparse_finite (hA : A.Finite) : Sparse A := by
  obtain ⟨m, hm⟩ := hA.bddAbove
  refine ⟨m + 2, by omega, ?_⟩
  rintro u ⟨a, d, hd, hu⟩ h
  have he := hm (h (Fin.last (m + 1)))
  rw [hu, Fin.val_last] at he
  have := Nat.le_mul_of_pos_right (m + 1) hd
  omega

theorem select {J : Type} [Countable J] (T : J → Set ℕ) (f : ℕ → ℕ)
    (h : ∀ j, (f '' T j).Infinite) :
    ∃ A, A ⊆ ⋃ j, T j ∧ Sparse (f '' A) ∧ ∀ j, (A ∩ T j).Nonempty := by
  cases isEmpty_or_nonempty J with
  | inl _ => exact ⟨∅, empty_subset _, sparse_finite (finite_empty.image _), isEmptyElim⟩
  | inr _ =>
    obtain ⟨e, he⟩ := exists_surjective_nat J
    obtain ⟨S, hS, hs⟩ := collect 0 f (fun n A ↦ A.Nonempty ∧ A ⊆ T (e n)) (by
      intro n M
      obtain ⟨_, ⟨x, hx, rfl⟩, hM⟩ := (h (e n)).exists_gt M
      exact ⟨{x}, ⟨singleton_nonempty _, singleton_subset_iff.mpr hx⟩, finite_singleton _,
        avoid_single (x := f x) (by simp), by simpa using hM⟩)
    refine ⟨_, iUnion_subset fun n ↦ (hS n).2.trans (subset_iUnion _ _), hs, ?_⟩
    intro j
    obtain ⟨n, rfl⟩ := he j
    exact (hS n).1.mono (subset_inter (subset_iUnion _ n) (hS n).2)

private theorem base : System id Set.Infinite where
  full := infinite_univ
  nonempty ha := ha.nonempty
  mono := by
    rintro A B ha ⟨n, hn⟩
    apply (ha.sdiff (finite_Iio n)).mono
    exact fun x hx ↦ hn _ hx.1 (le_of_not_gt hx.2)
  split := by
    intro A ha B
    by_cases hb : (A ∩ B).Infinite
    · exact Or.inl hb
    · right
      apply (ha.sdiff (not_infinite.mp hb)).mono
      exact fun x hx ↦ ⟨hx.1, fun h ↦ hx.2 ⟨hx.1, h⟩⟩
  diagonal := by
    intro S hs hp
    choose x hx ht using fun n ↦ (hp n).exists_gt n
    refine ⟨range x, ?_, ?_⟩
    · intro hf
      obtain ⟨m, hm⟩ := hf.bddAbove
      exact (ht m).not_ge (hm (mem_range_self m))
    · intro n
      obtain ⟨m, hm⟩ := ((finite_Iio n).image x).bddAbove
      refine ⟨m + 1, ?_⟩
      rintro _ ⟨j, rfl⟩ hj
      exact hs (show n ≤ j from le_of_not_gt fun hn ↦ Nat.not_succ_le_self m
        (hj.trans (hm (mem_image_of_mem x hn)))) (hx j)
  thin := by
    intro A ha f
    by_cases hf : (f '' A).Finite
    · exact ⟨A, Subset.rfl, ha, sparse_finite hf⟩
    let T (n : ℕ) := A \ Iio n
    obtain ⟨B, hb, hs, ht⟩ := select T f (by
      intro n
      exact (Set.Infinite.sdiff hf ((finite_Iio n).image f)).mono
        (by rintro _ ⟨⟨x, hx, rfl⟩, h⟩; exact ⟨x, ⟨hx, fun ht ↦ h ⟨x, ht, rfl⟩⟩, rfl⟩))
    refine ⟨B, hb.trans (iUnion_subset fun _ ↦ sdiff_subset), ?_, hs⟩
    intro hB
    obtain ⟨m, hm⟩ := hB.bddAbove
    obtain ⟨x, hx, _, hn⟩ := ht (m + 1)
    exact hn (Nat.lt_succ_of_le (hm hx))

theorem exists_initial (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ u, Stage id u := by
  obtain ⟨u, hu, _⟩ := base.build ch
  exact ⟨u, hu⟩

end TopologyByExample.OpenProblems.Resolved.Waerden
