/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSamples
import Mathlib.Topology.Order.Lattice

/-!
# Reading a nonnegative signal from each row

Read the smallest absolute difference in a finite row of pairs.
To change this minimum by t, move one endpoint of each pair by
distance |t|, in the direction which adds t to its absolute difference.
Disjoint perturbations implement the resulting null sequence of moves.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology Function

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CpSignals.Sites

variable {X : Type} [TopologicalSpace X] (d : Sites X)

/-- Minimum oscillation on the first n+1 sample pairs in row n. -/
def row (f : CpSpace X) (n : ℕ) : ℝ :=
  (Finset.Iic n).inf' ⟨n, Finset.mem_Iic.mpr le_rfl⟩
    (fun i ↦ |f.val (d.a n i) - f.val (d.b n i)|)

theorem row_continuous (n : ℕ) : Continuous (fun f ↦ d.row f n) := by
  have hc (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  exact Continuous.finset_inf'_apply
    (f := fun i (f : CpSpace X) ↦ |f.val (d.a n i) - f.val (d.b n i)|)
    ⟨n, Finset.mem_Iic.mpr le_rfl⟩
    (fun _ _ ↦ ((hc _).sub (hc _)).abs)

theorem row_nonneg (f : CpSpace X) (n : ℕ) : 0 ≤ d.row f n :=
  Finset.le_inf' _ _ (fun _ _ ↦ abs_nonneg _)

private theorem row_le (f : CpSpace X) (n i : ℕ) (hi : i ≤ n) :
    d.row f n ≤ |f.val (d.a n i) - f.val (d.b n i)| :=
  Finset.inf'_le (fun j ↦ |f.val (d.a n j) - f.val (d.b n j)|) (Finset.mem_Iic.mpr hi)

theorem row_congr {f g : CpSpace X} (n : ℕ)
    (h : ∀ i ≤ n, f.val (d.a n i) = g.val (d.a n i) ∧ f.val (d.b n i) = g.val (d.b n i)) :
    d.row f n = d.row g n := by
  have hc (i : ℕ) (hi : i ∈ Finset.Iic n) :=
    h i (Finset.mem_Iic.mp hi)
  apply le_antisymm
  · refine Finset.le_inf' _ _ fun i hi ↦ ?_
    rw [← (hc i hi).1, ← (hc i hi).2]
    exact d.row_le f n i (Finset.mem_Iic.mp hi)
  · refine Finset.le_inf' _ _ fun i hi ↦ ?_
    rw [(hc i hi).1, (hc i hi).2]
    exact d.row_le g n i (Finset.mem_Iic.mp hi)

private def move (a b t : ℝ) := if b ≤ a then t else -t

private theorem moved {a b t : ℝ} (h : 0 ≤ |a - b| + t) :
    |a + move a b t - b| = |a - b| + t := by
  unfold move
  split_ifs with hab
  · rw [abs_of_nonneg (sub_nonneg.mpr hab)] at h ⊢
    rw [abs_of_nonneg (by linarith)]
    ring
  · rw [abs_of_nonpos (sub_nonpos.mpr (le_of_not_ge hab))] at h ⊢
    rw [abs_of_nonpos (by linarith)]
    ring

private theorem moved_row {u v : CpSpace X} {x : ℝ} (hx : 0 ≤ x) (n : ℕ)
    (ha : ∀ i ≤ n, v.val (d.a n i) = u.val (d.a n i) +
      move (u.val (d.a n i)) (u.val (d.b n i)) (x - d.row u n))
    (hb : ∀ i, v.val (d.b n i) = u.val (d.b n i)) :
    d.row v n = x := by
  have h (i : ℕ) (hi : i ≤ n) : |v.val (d.a n i) - v.val (d.b n i)| =
      |u.val (d.a n i) - u.val (d.b n i)| + (x - d.row u n) := by
    rw [ha i hi, hb]
    exact moved (by linarith [d.row_le u n i hi])
  apply le_antisymm
  · obtain ⟨i, hi, he⟩ := Finset.exists_mem_eq_inf'
      (show (Finset.Iic n).Nonempty from ⟨n, Finset.mem_Iic.mpr le_rfl⟩)
      (fun i ↦ |u.val (d.a n i) - u.val (d.b n i)|)
    change d.row u n = _ at he
    refine (d.row_le v n i (Finset.mem_Iic.mp hi)).trans ?_
    rw [h i (Finset.mem_Iic.mp hi), he]
    linarith
  · refine Finset.le_inf' _ _ fun i hi ↦ ?_
    rw [h i (Finset.mem_Iic.mp hi)]
    linarith [d.row_le u n i (Finset.mem_Iic.mp hi)]

private theorem tiehead (f : CpSpace X) {F : Set X} (hf : F.Finite) (N : ℕ) :
    ∃ u : CpSpace X, EqOn u.val f.val F ∧ (∀ n < N, d.row u n = d.row f n) ∧
      ∀ᶠ n in atTop, d.row u n = 0 := by
  have hs : (Iio N ×ˢ Iio N).Finite := (finite_Iio N).prod (finite_Iio N)
  obtain ⟨u, he, hu⟩ := d.flat _ (hf.union
    ((hs.image (uncurry d.a)).union (hs.image (uncurry d.b)))) f
  refine ⟨u, he.mono subset_union_left, ?_, ?_⟩
  · refine fun n hn ↦ d.row_congr n fun i hi ↦ ?_
    have h : (n, i) ∈ Iio N ×ˢ Iio N := ⟨hn, hi.trans_lt hn⟩
    exact ⟨he (Or.inr (Or.inl ⟨_, h, rfl⟩)), he (Or.inr (Or.inr ⟨_, h, rfl⟩))⟩
  · filter_upwards [hu] with n hn
    obtain ⟨i, hi, heq⟩ := hn
    apply le_antisymm _ (d.row_nonneg u n)
    simpa only [heq, sub_self, abs_zero] using d.row_le u n i hi

variable [T35Space X]

theorem lift_rows (f : CpSpace X) {F : Set X} (hf : F.Finite)
    (N : ℕ) (hN : ∀ n ≥ N, ∀ i, d.a n i ∉ F)
    (x : ℕ → ℝ) (hx : ∀ n, 0 ≤ x n) (ht : Tendsto x atTop (𝓝 0))
    (ε : ℝ) (hε : 0 < ε) (near : ∀ n < N, |x n - d.row f n| < ε) :
    ∃ v : CpSpace X, d.row v = x ∧ (∀ y ∈ F, |v.val y - f.val y| < ε) ∧
      ∀ y ∈ F, y ∉ range (dispatch d.a d.b) → v.val y = f.val y := by
  obtain ⟨u, hu, hhead, htail⟩ := d.tiehead f hf N
  let δ (p : ℕ × ℕ) := if p.2 ≤ p.1 then
      move (u.val (d.a p.1 p.2)) (u.val (d.b p.1 p.2)) (x p.1 - d.row u p.1)
    else 0
  let Δ := Sum.elim δ (fun _ : ℕ × ℕ ↦ (0 : ℝ))
  have habs (n i : ℕ) (hi : i ≤ n) : |δ (n, i)| = |x n - d.row u n| := by
    change |if i ≤ n then _ else _| = _
    rw [ite_eq_left hi]
    unfold move
    split
    · rfl
    · exact abs_neg _
  have hfin (r : ℝ) (hr : 0 < r) : {p | r ≤ |Δ p|}.Finite := by
    obtain ⟨M, hM⟩ := eventually_atTop.1
      (htail.and (ht.eventually (gt_mem_nhds hr)))
    refine (((finite_Iio M).prod (finite_Iio M)).image Sum.inl).subset ?_
    rintro (⟨n, i⟩ | p) h
    · change r ≤ |δ (n, i)| at h
      by_cases hi : i ≤ n
      · rw [habs n i hi] at h
        have hn : n < M := by
          by_contra! hge
          rw [(hM n hge).1, sub_zero, abs_of_nonneg (hx n)] at h
          exact (hM n hge).2.not_ge h
        exact ⟨(n, i), ⟨hn, hi.trans_lt hn⟩, rfl⟩
      · simp only [δ, ite_eq_right hi, abs_zero] at h
        exact (hr.not_ge h).elim
    · exact (hr.not_ge (by simpa only [Δ, Sum.elim_inr, abs_zero] using
        (show r ≤ |Δ (.inr p)| from h))).elim
  obtain ⟨U, ho, hd⟩ := d.sep
  obtain ⟨g, hg, he⟩ := patch _ d.inj U (fun y hy ↦ ⟨(ho y hy).1, (ho y hy).2.1⟩)
    hd Δ hfin hf
  let v : CpSpace X := ⟨fun y ↦ u.val y + g.val y, u.property.add g.property⟩
  have ha (n i : ℕ) : g.val (d.a n i) = δ (n, i) := hg (.inl (n, i))
  have hb (n i : ℕ) : g.val (d.b n i) = 0 := hg (.inr (n, i))
  refine ⟨v, ?_, ?_, ?_⟩
  · funext n
    refine d.moved_row (u := u) (hx n) n (fun i hi ↦ ?_) (fun i ↦ ?_)
    · change u.val _ + g.val (d.a n i) = _
      rw [ha]
      exact congrArg (u.val (d.a n i) + ·) (ite_eq_left hi)
    · change u.val _ + g.val (d.b n i) = _
      rw [hb, add_zero]
  · intro y hy
    change |u.val y + g.val y - f.val y| < ε
    rw [hu hy, add_sub_cancel_left]
    by_cases hr : y ∈ range (dispatch d.a d.b)
    · obtain ⟨⟨n, i⟩ | ⟨n, i⟩, rfl⟩ := hr
      · change |g.val (d.a n i)| < ε
        rw [ha]
        by_cases hi : i ≤ n
        · have hn : n < N := lt_of_not_ge fun h ↦ hN _ h i hy
          rw [habs n i hi, hhead n hn]
          exact near n hn
        · simpa [δ, hi] using hε
      · change |g.val (d.b n i)| < ε
        rwa [hb, abs_zero]
    · rwa [he _ hy hr, abs_zero]
  · intro y hy hr
    change u.val y + g.val y = _
    rw [he _ hy hr, add_zero, hu hy]

end TopologyByExample.OpenProblems.Resolved.CpSignals.Sites
