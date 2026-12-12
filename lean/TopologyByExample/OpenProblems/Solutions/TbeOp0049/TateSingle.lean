/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.TateProjection

/-!
# A square representative on one patch

Split a symmetric pairing into a square and an alternating pairing. A triangular
half of the latter can be projected onto the ordinary cocycles in both variables
without increasing filtration.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {s : Set I}

namespace Lift

variable (H : C.Lift s)

private theorem triangular (A : I → I → F)
    (hsymm : ∀ i ∈ s, ∀ j ∈ s, A i j = A j i) :
    ∃ K : I → I → F,
      (∀ i j, A i j = 0 → A i i * A j j = 0 → K i j = 0) ∧
      ∀ i ∈ s, ∀ j ∈ s, A i j = A i i * A j j + (K i j + K j i) := by
  classical
  let K (i j : I) : F := if WellOrderingRel i j then A i j + A i i * A j j else 0
  refine ⟨K, fun i j hij hd ↦ by simp [K, hij, hd], fun i hi j hj ↦ ?_⟩
  rcases trichotomous_of WellOrderingRel i j with h|rfl|h
  · have hn := asymm h
    simp only [K, ite_eq_left h, ite_eq_right hn, add_zero, CharTwo.add_cancel_left,
      add_comm (A i j)]
  · have hid : ∀ x : F, x * x = x := by decide
    simp only [hid, CharTwo.add_self_eq_zero, add_zero]
  · have hn := asymm h
    simp only [K, ite_eq_left h, ite_eq_right hn, zero_add]
    rw [hsymm j hj i hi, mul_comm (A j j), add_comm (A i j), CharTwo.add_cancel_left]

theorem rr_congr (hs : C.Closed s) {K L : I → I → F} {i j : I} (hi : i ∈ s)
    (hj : j ∈ s) (hk : ∀ x ∈ s, ∀ y ∈ s, K x y = L x y) : H.rr K i j = H.rr L i j := by
  rw [← CharTwo.add_eq_zero, ← H.rr_add]
  exact H.rr_zero hs hi hj fun x hx y hy _ _ ↦ CharTwo.add_eq_zero.mpr (hk x hx y hy)

theorem rr_swap (K : I → I → F) (i j : I) :
    H.rr (fun x y ↦ K y x) i j = H.rr K j i :=
  (H.r_comm K j i).symm

/-- A cocycle on a single square becomes a square up to a coboundary after
projection onto the ordinary homology representatives. -/
theorem split_pp (hs : C.Closed s) (Φ : I → I → F) (q : ℕ)
    (hq : ∀ i j, q < C.deg i + C.deg j → Φ i j = 0)
    (hΦ : ∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0) :
    ∃ (f : I → F) (K : I → I → F),
      (∀ i, q < 2 * C.deg i → f i = 0) ∧
      (∀ i j, q < C.deg i + C.deg j → K i j = 0) ∧
      (∀ i ∈ s, C.d f i = 0) ∧
      (∀ i ∈ s, ∀ j ∈ s, H.pp Φ i j = f i * f j + C.delta K i j) := by
  classical
  have hp (i : I) (hi : i ∈ s) (j : I) (hj : j ∈ s)
      (h : q < C.deg i + C.deg j) : H.pp Φ i j = 0 := by
    refine H.p_zero hs hi fun x _ hx ↦ H.p_zero hs hj fun y _ hy ↦ hq x y ?_
    rwa [hx, hy]
  obtain ⟨K, hK, ht⟩ := triangular (s := s) (H.pp Φ)
    (fun _ hi _ hj ↦ H.pp_symm hs hΦ hi hj)
  let f (x : I) := H.pp Φ x x
  let g := s.indicator (H.r f)
  let L (i j : I) := if i ∈ s ∧ j ∈ s then H.rr K i j else 0
  have he (i : I) (hi : i ∈ s) : g i = H.r f i := Set.indicator_of_mem hi _
  have hl (i : I) (hi : i ∈ s) (j : I) (hj : j ∈ s) : L i j = H.rr K i j :=
    ite_eq_left ⟨hi, hj⟩
  refine ⟨g, L, ?_, ?_, ?_, ?_⟩
  · intro i h
    by_cases hi : i ∈ s
    · rw [he i hi]
      exact H.r_zero hs hi fun j hj hd ↦ hp j hj j hj (by omega)
    exact Set.indicator_of_notMem hi _
  · intro i j h
    by_cases hmem : i ∈ s ∧ j ∈ s
    · rw [hl i hmem.1 j hmem.2]
      refine H.rr_zero hs hmem.1 hmem.2 fun x hx y hy hxd hyd ↦
        hK x y (hp x hx y hy (by omega)) ?_
      by_cases hxx : q < C.deg x + C.deg x
      · rw [hp x hx x hx hxx, zero_mul]
      · rw [hp y hy y hy (by omega), mul_zero]
    exact ite_eq_right hmem
  · intro i hi
    exact (C.d_congr (f := g) (g := H.r f) fun j hj ↦ he j (hs i hi j hj)).trans (H.d_r f hi)
  · intro i hi j hj
    rw [he i hi, he j hj, C.delta_congr hs hl hi hj, H.delta_rr K hi hj,
      ← H.rr_pp Φ i j, H.rr_congr (L := fun x y ↦ f x * f y + (K x y + K y x)) hs hi hj ht,
      H.rr_add, H.rr_mul, H.rr_add, H.rr_swap K i j]

end Lift

end TopologyByExample.OpenProblems.Schauder.Tate.Complex
