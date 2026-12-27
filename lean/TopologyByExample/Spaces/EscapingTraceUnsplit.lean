/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceSample
public import TopologyByExample.Spaces.EscapingTraceMaximal
public import TopologyByExample.Theorems.CantorCubeSequences
public import Mathlib.Data.Nat.Nth

/-!
# Homogeneous subsequences below the splitting number

On any infinite set of indices thin the repeated sequence until
all basic membership tests stabilize. A free ultrafilter then has
the prescribed decisions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter TopologicalSpace Cardinal CardinalCharacteristics

variable {X : Type} [TopologicalSpace X] {B : Set (Set X)} {u : ℕ → X}

theorem eligible_range (hb : IsTopologicalBasis B) (hu : DenseRange u) {r : ℕ → ℕ}
    (hr : StrictMono r)
    (hs : ∀ i : B, (∀ᶠ k in atTop, repeated u (r k) ∈ i.val) ∨
      (∀ᶠ k in atTop, repeated u (r k) ∉ i.val)) :
    Eligible (sampled hb hu) (range r) := by
  obtain ⟨q, hq⟩ := exists_ultrafilter_iff.mpr (show NeBot (atTop : Filter ℕ) from inferInstance)
  let p := q.map (repeated u ∘ r)
  refine ⟨infinite_range_of_injective hr.injective, p, fun i ↦ ?_⟩
  have hd : ∀ᶠ k in atTop, repeated u (r k) ∈ i.val ↔ i.val ∈ p := by
    rcases hs i with h | h
    · have hp : i.val ∈ p := hq h
      exact h.mono fun _ hk ↦ iff_of_true hk hp
    have hp : i.val ∉ p := Ultrafilter.compl_mem_iff_notMem.mp (hq h)
    exact h.mono fun _ hk ↦ iff_of_false hk hp
  obtain ⟨K, hK⟩ := eventually_atTop.mp hd
  filter_upwards [eventually_ge_atTop (r K)] with n hn
  rintro ⟨k, rfl⟩
  exact hK _ (hr.le_iff_le.mp hn)

theorem eligible_small (hb : IsTopologicalBasis B) (hu : DenseRange u)
    (hs : #B < splittingNumber) (S : Set ℕ) (hi : S.Infinite) :
    ∃ E ⊆ S, Eligible (sampled hb hu) E := by
  let f := Nat.nth (· ∈ S)
  have hf : StrictMono f := Nat.nth_strictMono hi
  obtain ⟨r, hr, hd⟩ := exists_subsequence_of_lt_splittingNumber
    (fun i : B ↦ (repeated u ∘ f) ⁻¹' i.val) hs
  refine ⟨range (f ∘ r), ?_, eligible_range hb hu (hf.comp hr) hd⟩
  rintro _ ⟨k, rfl⟩
  exact Nat.nth_mem_of_infinite hi _

theorem code_small [SeparableSpace X] [Nonempty X]
    (hb : IsTopologicalBasis B) (hs : #B < splittingNumber) :
    ∃ M : Data X, M.core.base = B := by
  obtain ⟨u, hu⟩ := exists_dense_seq X
  obtain ⟨M, hm⟩ := of_eligible _ (eligible_small hb hu hs)
  exact ⟨M, by rw [hm]; rfl⟩

end TopologyByExample.EscapingTraces
