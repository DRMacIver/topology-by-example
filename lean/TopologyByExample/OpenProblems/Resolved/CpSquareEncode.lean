/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSquareChange
public import TopologyByExample.OpenProblems.Resolved.CpSquareStage

/-!
# Encoding one precision step

At a good cell choose the Peano parameter giving its prescribed local
approximation. At every other active cell we keep or force an absolute
reading of at least three, so that the cell gets no weight. At each point
the first good plateau ensures a stop. Every cell that could contribute
through this stop was active and has the required reading, even after any
subsequent changes that preserve the new closed set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpSquare.Grid

variable {X : Type} [MetricSpace X] {F : Set X} {I : ℕ → Type}
    (d : Grid X F I) (L : ℝ → E)
    (hL : ∀ z : E, ‖z‖ ≤ 1 → ∃ t ∈ Icc (0 : ℝ) 1, L t = z)

include hL in
private theorem choose_value (n : ℕ) (g : CpSpace X) (r : F → E) (k : ℕ) (i : I k) :
    ∃ t : ℝ, |t - d.diff n k i g| ≤ 6 ∧
      (d.Good n g r k i → |t| ≤ 2) ∧
      ∀ x : F, x.val ∈ d.B k i → |t| < 3 → ‖r x - scale n k • L t‖ ≤ δ (n+1) := by
  by_cases hg : d.Good n g r k i
  · obtain ⟨hd, z, hz, he⟩ := hg
    have hs := scale_pos n k
    have hnorm : ‖(scale n k)⁻¹ • z‖ ≤ 1 := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hs), inv_mul_le_iff₀ hs, mul_one]
      exact hz
    obtain ⟨t, ⟨ht, ht'⟩, hte⟩ := hL _ hnorm
    refine ⟨t, ?_, ?_, ?_⟩
    · rw [abs_le] at hd ⊢
      constructor <;> linarith
    · intro _
      rw [abs_of_nonneg ht]
      exact ht'.trans one_le_two
    · intro x hx _
      rw [hte, smul_inv_smul₀ hs.ne']
      exact he x hx
  · by_cases hd : |d.diff n k i g| < 3
    · refine ⟨3, ?_, fun h ↦ (hg h).elim, fun _ _ h ↦ ?_⟩
      · rw [abs_lt] at hd
        rw [abs_le]
        constructor <;> linarith
      · norm_num at h
    · exact ⟨d.diff n k i g, by norm_num, fun h ↦ (hg h).elim, fun _ _ h ↦ (hd h).elim⟩

include hL in
/-- Improve the approximation by one precision step. The improvement is
stable under arbitrary further changes off the enlarged closed set. -/
public theorem encode (hf : IsClosed F) (n : ℕ) (g : CpSpace X)
    (P : Set X) (hp : d.Lock n P) (r : F → E) (hr : Continuous r)
    (hb : n ≠ 0 → ∀ x, ‖r x‖ ≤ δ n) :
    ∃ (g' : CpSpace X) (Q : Set X), d.Lock (n+1) Q ∧ P ⊆ Q ∧
      EqOn g'.val g.val P ∧ (∀ x, |g'.val x - g.val x| ≤ 6 * δ n) ∧
      ∀ f : CpSpace X, EqOn f.val g'.val Q → ∀ x,
        ‖r x - d.stage L n f x‖ ≤ δ (n+1) ∧ d.stage L n f x = d.stage L n g' x := by
  classical
  choose t ht hs hv using fun a : d.Live n g r ↦ d.choose_value L hL n g r a.val.1 a.val.2
  obtain ⟨g', Q, hQ, hPQ, hg', hδ, he⟩ :=
    d.alter n g r t ht (d.live_lf n g r hf hr hb) P hp
  refine ⟨g', Q, hQ, hPQ, hg', hδ, ?_⟩
  intro f hfx x
  have ex := d.stops n g r hr hb x
  let k := Nat.find ex
  have hk : d.Stops n g r x.val k := Nat.find_spec ex
  have hprefix (j : ℕ) (hj : j ≤ k) (i : I j) (hi : x.val ∈ d.B j i) :
      (d.Good n g r j i → |d.diff n j i f| ≤ 2) ∧
      (|d.diff n j i f| < 3 → ‖r x - scale n j • L (d.diff n j i f)‖ ≤ δ (n+1)) := by
    let a : d.Live n g r := ⟨⟨j, i⟩, x.val, x.property, hi,
      fun l hl ↦ Nat.find_min ex (hl.trans_le hj)⟩
    have e : d.diff n j i f = t a := he f hfx a
    rw [e]
    exact ⟨hs a, hv a x hi⟩
  have stop : ∃ i, d.ρ k i x.val = 1 ∧ |d.diff n k i f| ≤ 2 := by
    obtain ⟨i, hg, hi⟩ := hk
    have hx : x.val ∈ d.B k i := d.support k i (hi.self_of_nhds.trans_ne one_ne_zero)
    exact ⟨i, hi.self_of_nhds, (hprefix k le_rfl i hx).1 hg⟩
  refine ⟨d.stage_approx L n f x k (r x) stop (fun j hj i hi ↦ (hprefix j hj i hi).2),
    d.stage_congr L n f g' x k stop ?_⟩
  intro j hj i hi
  let a : d.Live n g r := ⟨⟨j, i⟩, x.val, x.property, hi,
    fun l hl ↦ Nat.find_min ex (hl.trans_le hj)⟩
  exact (he f hfx a).trans (he g' (fun _ _ ↦ rfl) a).symm

end TopologyByExample.OpenProblems.Resolved.CpSquare.Grid
