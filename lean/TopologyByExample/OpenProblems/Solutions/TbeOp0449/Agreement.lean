/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Matrix
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Blocks

/-!
# Agreement far out on the two branches

For paired inputs, a single pair of output rows can be tested by killing
all other labels in its support. The block argument makes this uniform.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

namespace Sky

variable {d : Bool → R → R} {δ : Bool → ℕ}

open BoundedContinuousFunction

/-- Pad a vector by a zero in each unpaired position. -/
def pad (b : Bool) : V →L[ℝ] V :=
  rows (fun n => Finsupp.single (n - offset b) (if offset b ≤ n then 1 else 0)) (by
    refine ⟨1, fun n => ?_⟩
    by_cases h : offset b ≤ n <;> simp [h])

theorem pad_apply (b : Bool) (v : V) (n : ℕ) :
    pad b v n = if offset b ≤ n then v (n - offset b) else 0 := by
  unfold pad
  rw [rows_apply]
  by_cases h : offset b ≤ n <;> simp [h]

theorem injective_pad (b) : Injective (pad b) := by
  intro v w h
  ext n
  simpa [pad_apply] using congrArg (fun f : V => f (n + offset b)) h

theorem missed : ¬ Surjective (pad false) := by
  intro h
  obtain ⟨v,hv⟩ := h (BoundedContinuousFunction.const ℕ (1 : ℝ))
  have he := congrArg (fun f : V => f 0) hv
  simp [pad_apply, offset] at he

theorem onto : Surjective (pad true) := by
  intro v
  exact ⟨v, by ext n; simp [pad_apply, offset]⟩

variable (T : Rep d δ flat) (r : R)

private theorem single_label (s : Finset R) (r : R) :
    ∃ g : R → ℝ, Continuous g ∧ (∀ t, |g t| ≤ 1) ∧ g r = 1 ∧
      ∀ t ∈ s, t ≠ r → g t = 0 := by
  classical
  obtain ⟨g,hg,h0,h1⟩ := CompletelyRegularSpace.completely_regular r
    (↑(s.erase r) : Set R) (s.erase r).finite_toSet.isClosed (by simp)
  refine ⟨fun t => 1 - (g t : ℝ), continuous_const.sub hg.subtypeVal, fun t => ?_,
    by simp [h0], fun t ht hn => ?_⟩
  · rw [abs_of_nonneg (sub_nonneg.mpr (g t).property.2)]
    exact sub_le_self _ (g t).property.1
  · have he := h1 (show t ∈ (↑(s.erase r) : Set R) by simp [ht, hn])
    simp [he]

private theorem relevant_bound (m : ℕ) :
    ∃ k > m, ∀ n ≤ m, ∀ x ∈ relevant T r n, pos x < k := by
  classical
  let s := (Finset.range (m + 1)).biUnion (relevant T r)
  refine ⟨max m (s.sup pos) + 1, by omega, fun n hn x hx => ?_⟩
  have hm : x ∈ s := Finset.mem_biUnion.mpr ⟨n,Finset.mem_range.mpr (by omega),hx⟩
  exact Nat.lt_succ_of_le ((Finset.le_sup (f := pos) hm).trans (le_max_right ..))

variable (U : Rep d offset flat)

/-- One branch of the paired test on its corresponding output rows. -/
def value (U : Rep d offset flat) (r : R) (b : Bool) (v : V) (n : ℕ) :=
  ∑ x ∈ (U.a (node b n r)).support, U.a (node b n r) x * spanLine offset b r (pad b v) x

private theorem value_zero (b : Bool) (v : V) (n k : ℕ) (hv : ∀ j < k, v j = 0)
    (hk : ∀ x ∈ relevant U r n, pos x < k) : value U r b v n = 0 := by
  refine Finset.sum_eq_zero fun x hx => ?_
  have hp := hk x (mem_relevant U r b n x hx)
  by_cases hm : x ∈ range (line offset b r)
  · obtain ⟨m,rfl⟩ := hm
    unfold line
    rw [spanLine_apply, pad_apply, hv (m - offset b) hp]
    simp
  rw [spanLine_other _ _ _ _ hm, mul_zero]

private theorem witness (hs : Separate U r) (n : ℕ) (v : V) (hv : ‖v‖ ≤ 1)
    (m : ℕ) (hm : ∀ j < m, v j = 0) (hn : m ≤ n)
    {ε : ℝ} (hd : ε < |value U r false v n - value U r true v n|) :
    ∃ k > m, Nonempty (Block U r ε m k) := by
  classical
  obtain ⟨k,hk,hk'⟩ := relevant_bound U r n
  obtain ⟨g,hg,hb,hr,hz⟩ := single_label ((relevant U r n).image label) r
  let F (j : ℕ) (t : R) := if j < k then v j * g t else 0
  have eq (b : Bool) : value U r b v n =
      ∑ x ∈ (U.a (node b n r)).support, U.a (node b n r) x * sample F x := by
    refine Finset.sum_congr rfl fun x hx => congrArg (_ * ·) ?_
    have hy := mem_relevant U r b n x hx
    have ht := hk' _ le_rfl x hy
    cases x with
    | roof u t =>
      exact spanLine_other _ _ _ _ (by rintro ⟨j,hj⟩; cases hj)
    | node c a t =>
      by_cases h : t = r
      · subst t
        have he : c = b := by
          by_contra hne
          have hcb : c = !b := by cases b <;> cases c <;> simp_all only [Bool.not_false,
            Bool.not_true, not_true_eq_false]
          subst c
          exact hs b n a hx
        subst c
        change a - offset b < k at ht
        simp [spanLine_apply, pad_apply, sample, F, ht, hr]
      · have h0 := hz t (Finset.mem_image_of_mem label hy) h
        have hx' : node (d := d) (δ := offset) c a t ∉ range (line offset b r) := by
          rintro ⟨j,hj⟩
          exact h (node.inj hj).2.2.symm
        simp [spanLine_other _ _ _ _ hx', sample, F, h0]
  refine ⟨k,hn.trans_lt hk,⟨n, hn, hk' n le_rfl, F, fun j => ?_, fun j t => ?_,
    fun j t hj => ?_, ?_⟩⟩
  · by_cases h : j < k
    · simpa [F, h, Pi.mul_def] using (continuous_const (y := v j)).mul hg
    · simpa [F, h] using (continuous_const : Continuous fun _ : R => (0 : ℝ))
  · by_cases h : j < k
    · have hv' := (v.norm_coe_le_norm j).trans hv
      rw [Real.norm_eq_abs] at hv'
      simpa [F, h, abs_mul] using mul_le_mul hv' (hb t) (abs_nonneg _) zero_le_one
    · simp [F, h]
  · constructor
    · exact le_of_not_gt fun h => hj (by simp [F, hm j h])
    · exact lt_of_not_ge fun h => hj (by simp [F, not_lt.mpr h])
  · rw [eq false, eq true] at hd
    exact hd

theorem agreement (hs : Separate U r) (ε : ℝ) (he : 0 < ε) :
    ∃ m : ℕ, ∀ (v : V), ‖v‖ ≤ 1 → (∀ j < m, v j = 0) →
      ∀ n, |value U r false v n - value U r true v n| ≤ ε := by
  by_contra! h
  apply no_blocks U r he
  intro m
  obtain ⟨k,hk,hk'⟩ := relevant_bound U r m
  obtain ⟨v,hv,hv',n,hn⟩ := h k
  have hmn : m ≤ n := by
    by_contra! hnm
    rw [value_zero r U false v n k hv' (hk' n hnm.le),
      value_zero r U true v n k hv' (hk' n hnm.le), sub_self, abs_zero] at hn
    exact absurd hn (not_lt_of_ge he.le)
  exact witness r U hs n v hv m (fun j hj => hv' j (hj.trans hk)) hmn hn

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
