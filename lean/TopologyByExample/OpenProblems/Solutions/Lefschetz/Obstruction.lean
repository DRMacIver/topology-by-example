/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Finite
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Number
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Trace
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.UniformRep

/-!
# The chain trace obstruction on small simplices

Compose the approximation with the homotopy to homology representatives.
Subdivide the resulting chains and the representatives to one common
depth so that they are small. On small simplices the homotopy identity
recovers the subdivided approximation, which misses its input. On large
simplices every term is small. In both cases the diagonal is zero, so
the alternating trace of the induced maps vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {X : Type*} [MetricSpace X]

private theorem bd_sd (n k : ℕ) (c : Ch X (n + 1)) :
    bd X n (((sdSingular ℚ X (n + 1)) ^ k) c) =
      ((sdSingular ℚ X n) ^ k) (bd X n c) :=
  LinearMap.congr_fun (concreteBoundary_comp_sdSingular_pow ℚ X n k) c

private theorem separated_diagonal {n : ℕ} (k : ℕ) (s : Simplex X n) (c : Ch X n)
    (h : ∀ t ∈ c.support, Disjoint (range s) (range t)) :
    ((sdSingular ℚ X n) ^ k) c s = 0 := by
  by_contra hne
  obtain ⟨t, ht, hs⟩ := mem_image_support ((sdSingular ℚ X n) ^ k)
    (Finsupp.mem_support_iff.mpr hne)
  have hx : s (.single 0) ∈ range s := mem_range_self _
  exact disjoint_left.mp (h t ht) hx (sd_range t k s hs hx)

/-- An approximation missing all its small input simplices forces zero Lefschetz number. -/
theorem obstruction [CompactSpace X] {d m : ℕ} {δ : ℝ} {r : ℕ → ℝ}
    {P : Scheme X m} {f : C(X, X)} (hd : 0 < δ)
    (h : Control P f (d + 1) r δ)
    (hf : ∀ x z, z ∈ Metric.ball x δ → dist (f z) (f x) < r 0)
    (hm : ∀ x, r (d + 1) + δ ≤ dist (f x) x)
    (hfin : ∀ n, Module.Finite ℚ (SingularHomology ℚ X n))
    (hv : ∀ n, d < n → Subsingleton (SingularHomology ℚ X n)) :
    number f = 0 := by
  obtain ⟨A⟩ := exists_retraction X
  let T := Control.truncate P (d + 1)
  let L (n : ℕ) := (A.hom n).comp (T n)
  have hl (n : ℕ) : FiniteOutput (L n) := by
    apply FiniteOutput.post
    dsimp only [T, Control.truncate]
    split
    · exact P.finite_approx n
    · exact ⟨∅, fun _ ↦ by simp⟩
  have hL (n : ℕ) (hn : d + 2 ≤ n) : L n = 0 := by
    simp [L, T, Control.truncate, show ¬ n ≤ d + 1 by omega]
  obtain ⟨k, hk, hj⟩ := ((uniform_small hd L hl ⟨d + 2, hL⟩).and
    (uniform_rep A hd hfin hv)).exists
  let R (n : ℕ) := ((sdSingular ℚ X (n + 1)) ^ k).comp (L n)
  let p (n : ℕ) := (A.proj n).comp (T n)
  let j (n : ℕ) := ((sdSingular ℚ X n) ^ k).comp (A.rep n)
  have hp (n : ℕ) : (singularHomologyMap ℚ f n).hom = (p n).comp (j n) := by
    apply LinearMap.ext
    intro z
    by_cases hn : d < n
    · have := hv n hn
      exact Subsingleton.elim _ _
    · dsimp only [p, j, T, LinearMap.comp_apply, Control.truncate]
      rw [ite_eq_left (show n ≤ d + 1 by omega)]
      exact (A.approx_class h hf n (by omega) k z (hj n z)).symm
  rw [number_eq_sum f (d + 2) (fun n hn ↦ hv n (by omega))]
  simp only [hp]
  refine supertrace (Simplex X) (bd X) R (fun n ↦ (hl n).post _)
    (fun n ↦ ↥(SingularHomology ℚ X n)) p j ?_ ?_ (d + 3)
    (fun n hn ↦ by simp [R, hL n (by omega)])
  · intro s
    have hs : ∃ x, range s ⊆ Metric.ball x δ := by
      refine ⟨s (.single 0), ?_⟩
      rintro _ ⟨t, rfl⟩
      rw [Subsingleton.elim t (.single 0)]
      exact Metric.mem_ball_self hd
    change (bd X 0 (((sdSingular ℚ X 1) ^ k) (A.hom 0 (T 0 (vec s)))) +
      ((sdSingular ℚ X 0) ^ k) (A.rep 0 (A.proj 0 (T 0 (vec s))))) s = 0
    rw [bd_sd, ← map_add, A.zero]
    exact separated_diagonal k s _ (h.separate hm 0 s hs)
  · intro n s
    by_cases hs : ∃ x, range s ⊆ Metric.ball x δ
    · change (bd X (n + 1) (((sdSingular ℚ X (n + 2)) ^ k)
          (A.hom (n + 1) (T (n + 1) (vec s)))) +
        ((sdSingular ℚ X (n + 1)) ^ k) (A.hom n (T n (bd X n (vec s)))) +
        ((sdSingular ℚ X (n + 1)) ^ k)
          (A.rep (n + 1) (A.proj (n + 1) (T (n + 1) (vec s))))) s = 0
      have hb : bd X n (T (n + 1) (vec s)) = T n (bd X n (vec s)) := h.chain n s hs
      rw [bd_sd, ← hb, ← map_add, ← map_add, A.succ]
      exact separated_diagonal k s _ (h.separate hm _ _ hs)
    · have hsum {a b c : ℚ} (ha : a = 0) (hb : b = 0) (hc : c = 0) : a + b + c = 0 := by
        simp [ha, hb, hc]
      rw [Finsupp.add_apply, Finsupp.add_apply]
      refine hsum ?_ ?_ ?_
      · apply Finsupp.notMem_support_iff.mp
        intro ht
        obtain ⟨t, ht', i, he⟩ := mem_boundary ht
        obtain ⟨x, hx⟩ := hk _ _ t ht'
        apply hs
        rw [← he]
        refine ⟨x, ?_⟩
        rintro _ ⟨v, rfl⟩
        exact hx ⟨stdFaceMap i v, rfl⟩
      · exact Finsupp.notMem_support_iff.mp (fun ht ↦ hs (hk _ _ s ht))
      · exact Finsupp.notMem_support_iff.mp (fun ht ↦ hs (hj _ _ s ht))

end TopologyByExample.Lefschetz
