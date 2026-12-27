/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Transversal
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Sequences

/-!
# Convergent samples on a transversal

Flip one bit of the assigned code and then take a convergent subsequence
of heights. The resulting sequence of codes, together with its limit,
is a closed copy of the one-point compactification of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open scoped OnePoint

/-- A transversal sampled along a convergent sequence of distinct codes. -/
structure Samples (j : Transversal) where
  /-- The branch codes, with their limit. -/
  code : C(OnePoint ℕ, Codes)
  /-- The heights, with their limit. -/
  height : C(OnePoint ℕ, I)
  center : code ∞ = label j
  distinct : Injective code
  bound : ∀ n, height n ∈ Icc low high
  mem : ∀ n : ℕ, (code n, height n) ∈ j.val

variable {j : Transversal}

theorem Samples.ne_label (s : Samples j) (n : ℕ) : s.code n ≠ label j := by
  rw [← s.center]
  exact fun h ↦ OnePoint.coe_ne_infty n (s.distinct h)

private theorem flip_bit (c : Codes) :
    ∃ f : ℕ → Codes, Tendsto f atTop (𝓝 c) ∧ Injective f ∧ ∀ n, f n ≠ c := by
  let f : ℕ → Codes := fun n i ↦ if i = n then !c i else c i
  have hne (n : ℕ) : f n n ≠ c n := by simp [f]
  refine ⟨f, tendsto_pi_nhds.mpr ?_, ?_, fun n h ↦ hne n (congrFun h n)⟩
  · intro i
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [f, hn.ne]
  · intro n m e
    by_contra hn
    exact hne n ((congrFun e n).trans (by simp [f, hn]))

/-- Every proposed transversal supplies an embedded convergent sequence
over its assigned code. -/
theorem samples (j : Transversal) : Nonempty (Samples j) := by
  obtain ⟨f, hf, hi, hn⟩ := flip_bit (label j)
  choose t ht hm using fun n ↦ j.property.2 (f n)
  obtain ⟨x, φ, hφ, hx⟩ := CompactSpace.tendsto_subseq t
  let c := OnePoint.continuousMapMkNat (f ∘ φ) (label j) (hf.comp hφ.tendsto_atTop)
  let u := OnePoint.continuousMapMkNat (t ∘ φ) x hx
  refine ⟨c, u, rfl, ?_, ?_, fun n ↦ hm (φ n)⟩
  · intro p q
    induction p using OnePoint.rec with
    | infty =>
      induction q using OnePoint.rec with
      | infty => exact fun _ ↦ rfl
      | coe n => exact fun h ↦ (hn (φ n) h.symm).elim
    | coe m =>
      induction q using OnePoint.rec with
      | infty => exact fun h ↦ (hn (φ m) h).elim
      | coe n => exact fun h ↦ congrArg (fun i : ℕ ↦ (i : OnePoint ℕ)) (hφ.injective (hi h))
  · exact OnePoint.rec (isClosed_Icc.mem_of_tendsto hx (.of_forall fun n ↦ ht (φ n)))
      (fun n ↦ ht (φ n))

end TopologyByExample.SnakeDg
