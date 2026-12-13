/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rep

/-!
# Invertibility on a single branch

The two-step condition identifies the intermediate support of a composite.
Interpolation at the finitely many input points involved in one row then
computes the composite on arbitrary bounded vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

namespace Sky

variable {d : Bool → R → R} {δ : Bool → ℕ}

variable {η : Bool → ℕ}

open BoundedContinuousFunction

/-- Coordinate space of the restricted operators. -/
abbrev V := ℕ →ᵇ ℝ

/-- Extend a vector by zero outside one branch at one label. -/
def spanLine (δ : Bool → ℕ) (b : Bool) (r : R) (v : V) : Sky d δ → ℝ :=
  extend (line δ b r) v (fun _ => 0)

theorem spanLine_apply (b : Bool) (r : R) (v : V) (m : ℕ) :
    spanLine (d := d) δ b r v (node b m r) = v m :=
  (injective_line b r).extend_apply v _ m

theorem spanLine_other (b : Bool) (r : R) (v : V) (x : Sky d δ)
    (h : x ∉ range (line δ b r)) : spanLine δ b r v x = 0 :=
  extend_apply' v _ x h

private theorem submatrix {X : Type} (a : ℕ → X →₀ ℝ) (u : ℕ → X)
    (hu : Injective u) (h : ∃ C, ∀ n, ∑ x ∈ (a n).support, |a n x| ≤ C) :
    ∃ M : V →L[ℝ] V, ∀ (v : V) n,
      M v n = ∑ x ∈ (a n).support, a n x * extend u v (fun _ => 0) x := by
  classical
  let b (n : ℕ) := Finsupp.comapDomain u (a n) hu.injOn
  have hs (n : ℕ) : (b n).support.image u ⊆ (a n).support := by
    intro x hx
    obtain ⟨m,hm,rfl⟩ := Finset.mem_image.mp hx
    simpa [Finsupp.mem_support_iff, b] using hm
  have hb : ∃ C, ∀ n, ∑ m ∈ (b n).support, |b n m| ≤ C := by
    obtain ⟨C,hc⟩ := h
    refine ⟨C, fun n => ?_⟩
    have he := Finset.sum_le_sum_of_subset_of_nonneg (f := fun x => |a n x|)
      (hs n) (fun _ _ _ => abs_nonneg _)
    rw [Finset.sum_image hu.injOn] at he
    exact he.trans (hc n)
  refine ⟨rows b hb, fun v n => ?_⟩
  rw [rows_apply, ← Finset.sum_subset (hs n) ?_, Finset.sum_image hu.injOn]
  · simp only [b, Finsupp.comapDomain_apply, hu.extend_apply]
  · intro x hx hnx
    rw [extend_apply' _ _ x ?_, mul_zero]
    rintro ⟨m, rfl⟩
    apply hnx
    exact Finset.mem_image.mpr ⟨m, by simpa [Finsupp.mem_support_iff, b] using hx, rfl⟩

theorem matrix (T : Rep d δ η) (b : Bool) (r : R) :
    ∃ M : V →L[ℝ] V, ∀ (v : V) n, M v n =
      ∑ x ∈ (T.a (node b n r)).support, T.a (node b n r) x * spanLine δ b r v x :=
  submatrix (T.a ∘ line η b r) (line δ b r) (injective_line ..)
    (rows_bound T.T T.a T.ha (line η b r) (nodes_bound b r))

private theorem finite_test {X : Type} [TopologicalSpace X] [T35Space X]
    (s : Finset X) (g : X → ℝ) : ∃ f : CpSpace X, ∀ x ∈ s, f.val x = g x := by
  classical
  choose u hu hu0 hu1 using fun i => CompletelyRegularSpace.completely_regular i
    (↑(s.erase i) : Set X) (s.erase i).finite_toSet.isClosed (by simp)
  let f : C(X, ℝ) := ∑ i ∈ s, (⟨fun x => g i * (1 - (u i x : ℝ)),
    continuous_const.mul (continuous_const.sub (hu i).subtypeVal)⟩ : C(X, ℝ))
  refine ⟨⟨f, f.continuous⟩, fun x hx => ?_⟩
  change f x = _
  unfold f
  rw [ContinuousMap.sum_apply, Finset.sum_eq_single_of_mem x hx]
  · simp [hu0]
  intro i _ hi
  have he := hu1 i (show x ∈ (↑(s.erase i) : Set X) by simp [Ne.symm hi, hx])
  simp [he]

theorem matrix_inverse (T : Rep d δ η) (S : Rep d η δ)
    (ht : ∀ f, T.T (S.T f) = f) (b : Bool) (r : R) (h : Feedback T S r)
    (P Q : V →L[ℝ] V)
    (hp : ∀ (v : V) n, P v n =
      ∑ x ∈ (T.a (node b n r)).support, T.a (node b n r) x * spanLine δ b r v x)
    (hq : ∀ (v : V) n, Q v n =
      ∑ x ∈ (S.a (node b n r)).support, S.a (node b n r) x * spanLine η b r v x) :
    LeftInverse P Q := by
  classical
  intro v
  ext n
  let y := node (d := d) (δ := η) b n r
  let s := (T.a y).support.biUnion fun x => (S.a x).support
  obtain ⟨f, hf⟩ := finite_test (insert y s) (spanLine η b r v)
  have hy : (T.T (S.T f)).val y = v n := by
    rw [ht, hf _ (Finset.mem_insert_self ..)]
    exact spanLine_apply ..
  rw [T.ha] at hy
  rw [hp]
  refine Eq.trans ?_ hy
  refine Finset.sum_congr rfl fun x hx => congrArg (_ * ·) ?_
  rw [S.ha]
  have he (z) (hz : z ∈ (S.a x).support) : f.val z = spanLine η b r v z :=
    hf _ (Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr ⟨x,hx,hz⟩))
  by_cases hm : x ∈ range (line δ b r)
  · obtain ⟨m,rfl⟩ := hm
    unfold line
    rw [spanLine_apply, hq]
    exact Finset.sum_congr rfl fun z hz => congrArg (_ * ·) (he z hz).symm
  rw [spanLine_other _ _ _ _ hm]
  symm
  refine Finset.sum_eq_zero fun z hz => ?_
  rw [he z hz, spanLine_other _ _ _ _ ?_, mul_zero]
  rintro ⟨m,rfl⟩
  exact hm (h b n x hx m hz)

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
