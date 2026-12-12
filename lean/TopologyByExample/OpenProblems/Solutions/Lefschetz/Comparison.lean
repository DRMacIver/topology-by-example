/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Control
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Retract

/-!
# Comparing a labelled approximation with the induced singular map

On a small simplex, subtract the homotopy already constructed on its
boundary from the difference of the two images. The resulting cycle
lies in the ball used for the next filling and so bounds there. This
constructs a comparison on cycles degree by degree.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Metric Convexity

namespace TopologyByExample.Lefschetz

private theorem supported_sub {X : Type*} [TopologicalSpace X] {U : Set X} {n : ℕ}
    {a b : Ch X n} (ha : Supported U a) (hb : Supported U b) : Supported U (a - b) := by
  intro s hs
  by_cases h : s ∈ a.support
  · exact ha s h
  apply hb
  rw [Finsupp.mem_support_iff, Finsupp.sub_apply, Finsupp.notMem_support_iff.mp h] at hs
  simpa using hs

namespace Control

variable {X : Type*} [MetricSpace X] {m D : ℕ} {P : Scheme X m}
  {f : C(X, X)} {r : ℕ → ℝ} {δ : ℝ} (h : Control P f D r δ)

private def difference (P : Scheme X m) (f : C(X, X)) (n : ℕ) : Ch X n →ₗ[ℚ] Ch X n :=
  P.approx n - concreteMapChain ℚ f n

include h

private theorem difference_supported
    (hf : ∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0)
    {n : ℕ} (hn : n ≤ D) (s : Simplex X n) (x : X) (hs : range s ⊆ ball x δ) :
    Supported (ball (f x) (r n)) (difference P f n (vec s)) := by
  refine supported_sub (h.supported n hn s x hs) ?_
  intro t ht z hz
  have he : t = f.comp s := by simpa [vec] using ht
  subst t
  obtain ⟨u, rfl⟩ := hz
  exact lt_of_lt_of_le (hf x _ (hs ⟨u, rfl⟩)) (h.mono (Nat.zero_le n))

private theorem fill_columns {n : ℕ} (hn : n < D) (L : Ch X n →ₗ[ℚ] Ch X n)
    (hl : ∀ (s : Simplex X n) (x : X), range s ⊆ ball x δ →
      Supported (ball (f x) (r n)) (L (vec s)) ∧ Cycle (L (vec s))) :
    ∃ J : Ch X n →ₗ[ℚ] Ch X (n + 1),
      (∀ (s : Simplex X n) (x : X), range s ⊆ ball x δ →
        Supported (ball (f x) (r (n + 1))) (J (vec s))) ∧
      ∀ c : Ch X n, (∀ s ∈ c.support, ∃ x, range s ⊆ ball x δ) → bd X n (J c) = L c := by
  let J : Ch X n →ₗ[ℚ] Ch X (n + 1) :=
    Finsupp.linearCombination ℚ fun s ↦ P.fill n (labels P.label s) (L (vec s))
  have hJ (s : Simplex X n) (x : X) (hs : range s ⊆ ball x δ) :
      Supported (ball (f x) (r (n + 1))) (J (vec s)) ∧ bd X n (J (vec s)) = L (vec s) := by
    let A := labels P.label s
    have hA : ↑A ⊆ P.label '' ball x δ := by
      intro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      exact ⟨s (.single j), hs ⟨_, rfl⟩, rfl⟩
    have hc := h.close x A (labels_nonempty _ _) hA
    obtain ⟨hu, hv⟩ := hl s x hs
    have hb : ball (f x) (r n) ⊆ ball (P.center A) (2 * r n) := by
      intro y hy
      rw [mem_ball] at hy ⊢
      linarith [dist_triangle_right y (P.center A) (f x), h.mono (Nat.zero_le n), h.pos 0]
    obtain ⟨he, ht⟩ := h.fills n hn A _ (hu.mono hb) hv
    have hvec : J (vec s) = P.fill n A (L (vec s)) := by
      rw [show J = _ from rfl, vec, Finsupp.linearCombination_single, one_smul]
      rfl
    rw [hvec]
    refine ⟨ht.mono ?_, he⟩
    intro y hy
    rw [mem_ball] at hy ⊢
    linarith [dist_triangle y (P.center A) (f x), h.mono (Nat.zero_le (n + 1))]
  refine ⟨J, fun s x hs ↦ (hJ s x hs).1, fun c hs ↦ ?_⟩
  apply eq_on_support ((bd X n).comp J) L
  intro s hmem
  obtain ⟨x, hx⟩ := hs s hmem
  exact (hJ s x hx).2

private theorem compare_columns (hf : ∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0)
    (n : ℕ) (hn : n < D) :
    ∃ J : Ch X n →ₗ[ℚ] Ch X (n + 1),
      (∀ (s : Simplex X n) (x : X), range s ⊆ ball x δ →
        Supported (ball (f x) (r (n + 1))) (J (vec s))) ∧
      ∀ c : Ch X n, ClosedChain c → (∀ s ∈ c.support, ∃ x, range s ⊆ ball x δ) →
        bd X n (J c) = difference P f n c := by
  induction n with
  | zero =>
    have hc (s : Simplex X 0) (x : X) (hs : range s ⊆ ball x δ) :
        Supported (ball (f x) (r 0)) (difference P f 0 (vec s)) ∧
        Cycle (difference P f 0 (vec s)) := by
      refine ⟨h.difference_supported hf hn.le s x hs, ?_⟩
      rw [Cycle, difference, LinearMap.sub_apply, map_sub, P.approx_aug, vec,
        concreteMapChain_single, aug_single, aug_single, sub_self]
    obtain ⟨J, hu, hv⟩ := h.fill_columns hn _ hc
    exact ⟨J, hu, fun c _ ↦ hv c⟩
  | succ n ih =>
    obtain ⟨J, hu, hv⟩ := ih (Nat.lt_of_succ_lt hn)
    let L := difference P f (n + 1) - J.comp (bd X n)
    have hl (s : Simplex X (n + 1)) (x : X) (hs : range s ⊆ ball x δ) :
        Supported (ball (f x) (r (n + 1))) (L (vec s)) ∧ Cycle (L (vec s)) := by
      have hfaces (t) (ht : t ∈ (bd X n (vec s)).support) : range t ⊆ ball x δ := by
        obtain ⟨i, rfl⟩ := face_support ht
        exact fun _ ⟨u, hz⟩ ↦ hs ⟨stdFaceMap i u, hz⟩
      constructor
      · refine supported_sub (h.difference_supported hf hn.le s x hs) ?_
        intro u hmem
        obtain ⟨t, ht, htu⟩ := mem_image_support J (c := bd X n (vec s)) hmem
        exact hu t x (hfaces t ht) u htu
      · have hc : ClosedChain (bd X n (vec s)) := by
          cases n with
          | zero => trivial
          | succ n => exact bd_bd _
        have hbd := hv _ hc (fun t ht ↦ ⟨x, hfaces t ht⟩)
        have he := h.chain n s ⟨x, hs⟩
        rw [truncate, ite_eq_left hn.le, truncate, ite_eq_left (Nat.le_of_succ_le hn.le)] at he
        have hm := LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ f n) (vec s)
        rw [Cycle, show L = difference P f (n + 1) - J.comp (bd X n) from rfl,
          LinearMap.sub_apply, LinearMap.comp_apply, map_sub, hbd]
        change bd X n (P.approx (n + 1) (vec s) - concreteMapChain ℚ f (n + 1) (vec s)) -
          (P.approx n (bd X n (vec s)) - concreteMapChain ℚ f n (bd X n (vec s))) = 0
        rw [map_sub, he]
        exact sub_eq_zero.mpr (congrArg (P.approx n (bd X n (vec s)) - ·) hm)
    obtain ⟨K, hk, he⟩ := h.fill_columns hn L hl
    refine ⟨K, hk, fun c hc hs ↦ ?_⟩
    rw [he c hs, show L = difference P f (n + 1) - J.comp (bd X n) from rfl,
      LinearMap.sub_apply, LinearMap.comp_apply, show bd X n c = 0 from hc, map_zero, sub_zero]

/-- On small cycles the approximation and pushforward by the original map
differ by a boundary. -/
theorem comparison (hf : ∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0)
    (n : ℕ) (hn : n < D) (c : Ch X n) (hc : ClosedChain c)
    (hs : ∀ s ∈ c.support, ∃ x, range s ⊆ ball x δ) :
    ∃ w : Ch X (n + 1), bd X n w = P.approx n c - concreteMapChain ℚ f n c := by
  obtain ⟨J, _, he⟩ := h.compare_columns hf n hn
  exact ⟨J c, he c hc hs⟩

end Control

end TopologyByExample.Lefschetz
