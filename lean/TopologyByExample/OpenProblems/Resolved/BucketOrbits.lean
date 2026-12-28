/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import Mathlib.Tactic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import TopologyByExample.Theorems.MillerPlaneContinuum
import TopologyByExample.OpenProblems.Resolved.BucketRay

/-!
# The bucket-handle continuum has infinitely many homeomorphism orbits

A homeomorphism `h` of the bucket-handle continuum which changes the first coordinate by at most
`1 / 16` moves every point of the ray at the end point by at most `2` along the ray. By compactness
and density every point `x` and its image `h x` have angles which differ by a shift of at most `2`.
For a fixed point `x` there are only countably many points with the first coordinate `1 / 2` which
have this relation to `x`.

There are countably many homeomorphisms such that every homeomorphism agrees with one of them up to
`1 / 16` in the first coordinate. So an orbit contains only countably many points with the first
coordinate `1 / 2`. But there are uncountably many such points in the continuum. So there are
infinitely (even uncountably) many orbits.

It is known that every homeomorphism of this continuum is isotopic to a power of the shift, which
gives the same conclusion. The proof here does not use this result.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BucketOrbits

open TopologyByExample.BucketHandle

/-! ### Reparametrizations which respect the first coordinate -/

theorem w_int_add (m : ℤ) {s : ℝ} (hs : |s| ≤ 1) : |w (m + s) - w m| = |s| := by
  have h0 : 0 ≤ |s| := abs_nonneg s
  rcases Int.even_or_odd' m with ⟨k, rfl | rfl⟩
  · have h1 : w ((2 * k : ℤ) + s) = |s| := by
      have h2 : w s = w |s| := by
        rcases abs_cases s with h | h
        · rw [h.1]
        · rw [h.1, w_neg]
      rw [Int.cast_mul, Int.cast_ofNat, add_comm, w_add_two_mul, h2, w_of_mem h0 hs]
    have h3 : w (2 * k : ℤ) = 0 := by
      rw [Int.cast_mul, Int.cast_ofNat, ← zero_add (2 * (k : ℝ)), w_add_two_mul,
        w_of_mem le_rfl zero_le_one]
    rw [h1, h3, sub_zero, abs_abs]
  · have h1 : w ((2 * k + 1 : ℤ) + s) = 1 - |s| := by
      have h2 : w (1 + s) = w (1 - |s|) := by
        rcases abs_cases s with h | h
        · rw [h.1, ← w_neg, ← w_add_two_mul _ 1]
          congr 1
          push_cast
          ring
        · rw [h.1, sub_neg_eq_add]
      rw [show ((2 * k + 1 : ℤ) : ℝ) + s = 1 + s + 2 * k by push_cast; ring, w_add_two_mul, h2,
        w_of_mem (by linarith) (by linarith)]
    have h3 : w (2 * k + 1 : ℤ) = 1 := by
      rw [show ((2 * k + 1 : ℤ) : ℝ) = 1 + 2 * k by push_cast; ring, w_add_two_mul,
        w_of_mem zero_le_one le_rfl]
    rw [h1, h3, sub_sub_cancel_left, abs_neg, abs_abs]

theorem abs_sub_le_two {σ : ℝ → ℝ} (hσ : StrictMonoOn σ (Ici 0)) (h0 : σ 0 = 0)
    (hs : ∀ s, 0 ≤ s → ∃ t, 0 ≤ t ∧ σ t = s) (hw : ∀ t, 0 ≤ t → |w (σ t) - w t| ≤ 1 / 16) {t : ℝ}
    (ht : 0 ≤ t) : |σ t - t| ≤ 2 := by
  have key (m : ℕ) : |σ m - m| ≤ 1 / 16 := by
    induction m with
    | zero => norm_num [h0]
    | succ m ih =>
      have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      have e1 : |w (m + 1) - w m| = 1 := by simpa using w_int_add m (s := 1) (by norm_num)
      have e2 : w ((m : ℝ) + 2) = w m := by simpa using w_add_two_mul m 1
      have e3 (s : ℝ) (hs : |s - m| ≤ 1) : |w s - w m| = |s - m| := by
        simpa using w_int_add m hs
      have e4 (s : ℝ) (hs : |s - (m + 1)| ≤ 1) : |w s - w (m + 1)| = |s - (m + 1)| := by
        simpa using w_int_add (m + 1) hs
      have i1 := abs_le.1 ih
      have h1 : σ m < σ (m + 1) := hσ hm (by simp only [mem_Ici]; linarith) (by linarith)
      have h2 : σ (m + 1) < m + 2 := by
        by_contra! h3
        obtain ⟨s₁, hs₁, h4⟩ := hs (m + 1) (by linarith)
        obtain ⟨s₂, hs₂, h5⟩ := hs (m + 2) (by linarith)
        have h6 : (m : ℝ) < s₁ := (hσ.lt_iff_lt hm hs₁).1 (by linarith)
        have h7 : s₁ < s₂ := (hσ.lt_iff_lt hs₁ hs₂).1 (by linarith)
        have h8 : s₂ ≤ m + 1 := (hσ.le_iff_le hs₂ (by simp only [mem_Ici]; linarith)).1
          (by linarith)
        have h9 := e3 s₁ (abs_le.2 ⟨by linarith, by linarith⟩)
        have h10 := e3 s₂ (abs_le.2 ⟨by linarith, by linarith⟩)
        rw [abs_of_pos (by linarith : (0 : ℝ) < s₁ - m)] at h9
        rw [abs_of_pos (by linarith : (0 : ℝ) < s₂ - m)] at h10
        have h11 := hw s₁ hs₁
        have h12 := hw s₂ hs₂
        rw [h4] at h11
        rw [h5, e2, abs_sub_comm] at h12
        have h13 := abs_sub_le (w (m + 1)) (w s₁) (w m)
        linarith
      push_cast
      have h3 := hw (m + 1) (by linarith)
      rcases le_or_gt (-1) (σ (m + 1) - (m + 1)) with h4 | h4
      · rw [← e4 _ (abs_le.2 ⟨h4, by linarith⟩)]
        exact h3
      · have h5 := e3 (σ (m + 1)) (abs_le.2 ⟨by linarith, by linarith⟩)
        rw [abs_of_neg (by linarith : σ (m + 1) - (m : ℝ) < 0)] at h5
        have h6 := abs_sub_le (w (m + 1)) (w (σ (m + 1))) (w m)
        rw [abs_sub_comm (w (m + 1)) (w (σ (m + 1)))] at h6
        linarith
  have h1 := Nat.floor_le ht
  have h2 := (Nat.lt_floor_add_one t).le
  have h3 : (0 : ℝ) ≤ ⌊t⌋₊ := Nat.cast_nonneg _
  have h4 := abs_le.1 (key ⌊t⌋₊)
  have h5 := abs_le.1 (key (⌊t⌋₊ + 1))
  push_cast at h5
  have h6 := hσ.monotoneOn h3 ht h1
  have h7 := hσ.monotoneOn ht (by simp only [mem_Ici]; linarith) h2
  exact abs_le.2 ⟨by linarith, by linarith⟩

/-- A homeomorphism which changes the first coordinate only little moves every point only by a
small shift of its angles. -/
theorem near_of_close (h : Space ≃ₜ Space) (hh : ∀ x, |co (h x) 0 - co x 0| ≤ 1 / 16) (x : Space) :
    Near x (h x) := by
  obtain ⟨σ, h1, h2, h3, h4⟩ := exists_reparametrization h
  refine mem_of_ray (S := {x | Near x (h x)})
    (isClosed_near.preimage (continuous_id.prodMk h.continuous)) (fun t ht ↦ ?_) x
  have h5 : |σ t - t| ≤ 2 := by
    refine abs_sub_le_two h2 h3 h4 (fun s hs ↦ ?_) ht
    have h6 := hh (ray s)
    rwa [(h1 s hs).2, co_ray, co_ray, pow_zero, div_one, div_one] at h6
  have h6 := near_ray (t := t) h5
  rw [add_sub_cancel, ← (h1 t ht).2] at h6
  exact h6

/-! ### Counting -/

theorem eq_of_forall_co {x y : Space} (h : ∀ n, co x n = co y n) : x = y :=
  Subtype.ext (funext fun n ↦ Subtype.ext (h n))

theorem countable_half (a : ℝ) : {u : ℝ | w (a + u) = 1 / 2}.Countable := by
  refine ((countable_range fun k : ℤ ↦ 2 * (k : ℝ) + 1 / 2 - a).union
    (countable_range fun k : ℤ ↦ 2 * (k : ℝ) - 1 / 2 - a)).mono fun u hu ↦ ?_
  obtain ⟨k, hk | hk⟩ := w_eq_cases ((w_of_mem (by norm_num) (by norm_num) :
    w (1 / 2) = 1 / 2).trans (Eq.symm hu))
  · exact .inl ⟨k, by simp only; linarith⟩
  · exact .inr ⟨k, by simp only; linarith⟩

/-- Two sequences of angles for the same point agree up to the sign. -/
theorem lift_unique {θ θ' : ℕ → ℝ} (h : IsLift θ) (h' : IsLift θ') (he : ∀ n, w (θ n) = w (θ' n)) :
    (∀ n, ∃ k : ℤ, θ' n = θ n + 2 * k) ∨ ∀ n, ∃ k : ℤ, θ' n = -θ n + 2 * k := by
  by_contra! h1
  obtain ⟨⟨a, ha⟩, b, hb⟩ := h1
  have h2 (e : ℝ) (n k : ℕ) (hn : ∃ m : ℤ, θ' (n + k) = e * θ (n + k) + 2 * m)
      (he : ∃ i : ℤ, e = i) : ∃ m : ℤ, θ' n = e * θ n + 2 * m := by
    obtain ⟨i, rfl⟩ := he
    induction k with
    | zero => exact hn
    | succ k ih =>
      refine ih ?_
      obtain ⟨m, hm⟩ := hn
      obtain ⟨p, hp⟩ := h (n + k)
      obtain ⟨q, hq⟩ := h' (n + k)
      refine ⟨2 * m + q - i * p, ?_⟩
      rw [hp, hq, add_assoc n k 1, hm]
      push_cast
      ring
  obtain ⟨k, hk | hk⟩ := w_eq_cases (he (a + b))
  · obtain ⟨m, hm⟩ := h2 1 a b ⟨k, by rw [hk]; ring⟩ ⟨1, by simp⟩
    exact ha m (by rw [hm, one_mul])
  · obtain ⟨m, hm⟩ := h2 (-1) b a ⟨k, by rw [add_comm b a, hk]; ring⟩ ⟨-1, by simp⟩
    exact hb m (by rw [hm, neg_one_mul])

theorem countable_near (x : Space) : {y | Near x y ∧ co y 0 = 1 / 2}.Countable := by
  rcases {y | Near x y ∧ co y 0 = 1 / 2}.eq_empty_or_nonempty with h | ⟨-, ⟨θ, -, hθ, -, hx, -⟩, -⟩
  · rw [h]
    exact countable_empty
  refine ((countable_half (θ 0)).image fun u ↦ pt _ (hθ.shift u)).mono ?_
  rintro y ⟨⟨θ', u, hθ', -, hx', hy⟩, h0⟩
  have h1 (v : ℝ) (hv : ∀ n, w (θ' n + u / 2 ^ n) = w (θ n + v / 2 ^ n)) :
      y ∈ (fun u ↦ pt _ (hθ.shift u)) '' {u : ℝ | w (θ 0 + u) = 1 / 2} := by
    refine ⟨v, ?_, eq_of_forall_co fun n ↦ ?_⟩
    · have h2 := (hy 0).symm.trans h0
      rw [hv 0, pow_zero, div_one] at h2
      exact h2
    · rw [co_pt, hy, hv]
  rcases lift_unique hθ hθ' fun n ↦ (hx n).symm.trans (hx' n) with h | h
  · refine h1 u fun n ↦ ?_
    obtain ⟨k, hk⟩ := h n
    rw [hk, add_right_comm, w_add_two_mul]
  · refine h1 (-u) fun n ↦ ?_
    obtain ⟨k, hk⟩ := h n
    rw [hk, add_right_comm, w_add_two_mul, ← w_neg]
    congr 1
    ring

/-- Countably many homeomorphisms approximate all homeomorphisms in the first coordinate. -/
theorem exists_countable_homeomorphs : ∃ D : Set (Space ≃ₜ Space), D.Countable ∧
    ∀ h : Space ≃ₜ Space, ∃ g ∈ D, ∀ x, |co (h x) 0 - co (g x) 0| ≤ 1 / 16 := by
  let Φ (h : Space ≃ₜ Space) : C(Space, ℝ) :=
    ⟨fun x ↦ co (h x) 0, (continuous_co 0).comp h.continuous⟩
  obtain ⟨s, hs, hs'⟩ := TopologicalSpace.exists_countable_dense (range Φ)
  refine ⟨(fun f : range Φ ↦ f.property.choose) '' s, hs.image _, fun h ↦ ?_⟩
  obtain ⟨f, hf, hd⟩ := hs'.exists_dist_lt ⟨Φ h, h, rfl⟩ (by norm_num : (0 : ℝ) < 1 / 16)
  refine ⟨_, mem_image_of_mem _ hf, fun x ↦ ?_⟩
  have h1 := (ContinuousMap.dist_apply_le_dist (f := Φ h) (g := f.val) x).trans hd.le
  rw [← f.property.choose_spec] at h1
  exact h1

/-- The homeomorphism group of the bucket-handle continuum has infinitely many orbits. -/
public theorem op5548 : ¬FrontierMined.PartialMatchBucketHandleHasFinitelyManyOrbits := by
  intro h
  have : Finite (Quotient (homeoOrbitSetoid Space)) := h.out
  obtain ⟨D, hD, hD'⟩ := exists_countable_homeomorphs
  have h1 : {y : Space | co y 0 = 1 / 2}.Countable := by
    refine (countable_iUnion fun q : Quotient (homeoOrbitSetoid Space) ↦ hD.biUnion fun g _ ↦
      countable_near (g q.out)).mono fun y hy ↦ ?_
    obtain ⟨f, hf⟩ : ∃ f : Space ≃ₜ Space, f (⟦y⟧ : Quotient (homeoOrbitSetoid Space)).out = y :=
      Quotient.mk_out (s := homeoOrbitSetoid Space) y
    obtain ⟨g, hg, hgf⟩ := hD' f
    refine mem_iUnion.2 ⟨⟦y⟧, mem_biUnion hg ⟨?_, hy⟩⟩
    have h2 := near_of_close (g.symm.trans f) (fun x ↦ by
      have h3 := hgf (g.symm x)
      rwa [g.apply_symm_apply] at h3) (g (⟦y⟧ : Quotient (homeoOrbitSetoid Space)).out)
    rw [Homeomorph.trans_apply, g.symm_apply_apply, hf] at h2
    exact h2
  have h2 : Countable (ℕ → Bool) := by
    have := h1.to_subtype
    refine Function.Injective.countable (β := {y : Space | co y 0 = 1 / 2})
      (f := fun s ↦ ⟨binaryCoding (s, BucketHandle.midpoint), rfl⟩) fun s s' hs ↦ ?_
    exact binaryCoding_injective_interior (t := BucketHandle.midpoint)
      ⟨(by norm_num : (0 : ℝ) < 1 / 2), (by norm_num : (1 / 2 : ℝ) < 1)⟩ (congrArg Subtype.val hs)
  have h3 := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
  have h4 : Cardinal.mk (ℕ → Bool) = 2 ^ Cardinal.aleph0 := by
    rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat, Cardinal.mk_bool]
  exact (h4 ▸ h3).not_gt (Cardinal.cantor _)

end TopologyByExample.OpenProblems.Resolved.BucketOrbits
