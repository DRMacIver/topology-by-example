/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.UniformAnnihilation
import Mathlib.Order.Filter.Finite

/-!
# A weakly stable sequence tending pointwise to zero is null

On each infinite subspace, the Baire lemma gives a finite subspace for
which all but finitely many coset sums stabilize uniformly. Every such
sum tends to zero. On the finitely many exceptions pointwise convergence
is uniform, so the total parity on the original subspace must vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {W : Flat} {T : Window} {f : ℕ → Packet}

theorem zero_pairing_of_norm {u : Packet} (ht : T.val ≤ W)
    (hz : ∀ x ∈ W, T.norm u x = 0) : pairing (fullCode W) u = 0 := by
  classical
  let g : Full := fun x ↦ u x * fullCode W x
  have hg : T.norm g = 0 := by
    funext x
    rw [Window.norm_apply]
    by_cases hx : x ∈ W
    · refine (Finset.sum_congr rfl ?_).trans (hz x hx)
      intro y hy
      have hm := W.add_mem hx (ht (T.property.mem_toFinset.mp hy))
      simp [g, (fullCode_iff _ _).mpr hm]
    · apply Finset.sum_eq_zero
      intro y hy
      have hn : x + y ∉ W := fun h ↦
        hx ((W.add_mem_iff_left (ht (T.property.mem_toFinset.mp hy))).mp h)
      simp [g, fullCode, Conj5PolishCutSubgroup.indicator, hn]
  let U : Window := ⟨Submodule.span Scalar ((T.val : Set V) ∪ u.support),
    finite_span (T.property.union u.support.finite_toSet)⟩
  have htu : T.val ≤ U.val := fun _ h ↦ Submodule.subset_span (.inl h)
  have hus : u.support ⊆ U.property.toFinset :=
    fun _ h ↦ U.property.mem_toFinset.mpr (Submodule.subset_span (.inr h))
  change ∑ x ∈ u.support, g x = 0
  refine (Finset.sum_subset hus ?_).trans ?_
  · exact fun x _ hn ↦ by simp [g, Finsupp.notMem_support_iff.mp hn]
  · simpa [Window.norm_apply] using congrFun (Window.norm_mono htu hg) 0

theorem StablePackets.eventually_zero (h : StablePackets f) (hp : PointLimit f 0)
    (hw : (W : Set V).Infinite) : ∀ᶠ n in atTop, pairing (fullCode W) (f n) = 0 := by
  obtain ⟨T, S, N, ht, hs, he⟩ := h.off_finite hw
  have hz : ∀ᶠ n in atTop, ∀ x ∈ S, T.norm (f n) x = T.norm 0 x :=
    hs.eventually_all.mpr fun x _ ↦ hp.norm T x
  filter_upwards [eventually_ge_atTop N, hz] with n hn hx
  refine zero_pairing_of_norm ht fun x hw' ↦ ?_
  by_cases hm : x ∈ S
  · simpa using hx x hm
  obtain ⟨j, hj, hj'⟩ := ((eventually_ge_atTop N).and (hp.norm T x)).exists
  rw [he x hw' hm n hn j hj, hj', map_zero, Pi.zero_apply]

theorem StablePackets.null (h : StablePackets f) (hp : PointLimit f 0) : NullPackets f := by
  intro g hg
  induction hg using Submodule.span_induction with
  | mem _ hg =>
    obtain ⟨L, rfl⟩ := hg
    exact h.eventually_zero hp L.property
  | zero => exact Eventually.of_forall fun n ↦ Finsupp.linearCombination_zero_apply _ _
  | add _ _ _ _ h₁ h₂ =>
    filter_upwards [h₁, h₂] with n h₁ h₂
    rw [pairing_add, h₁, h₂, add_zero]
  | smul c g _ h =>
    rcases bit_cases c with rfl | rfl
    · rw [zero_smul]
      exact Eventually.of_forall fun n ↦ Finsupp.linearCombination_zero_apply _ _
    · rwa [one_smul]

end TopologyByExample.ConnectedCuts.Boolean
