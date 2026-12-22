/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Order
public import TopologyByExample.Theorems.TinyBundle001
import Mathlib.Data.Nat.Nth

/-!
# Sequential compactness of Cantor cubes

Below the splitting number one subsequence decides membership in every set of a given
family. Applied to coordinate traces this is the exact threshold for sequential compactness
of a product of two-point discrete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Filter Set Topology

namespace TopologyByExample

open CardinalCharacteristics

/-- Below the splitting number there is a single increasing sequence along which
membership in each of the given sets stabilizes. -/
theorem exists_subsequence_of_lt_splittingNumber {I : Type} (S : I → Set ℕ)
    (h : #I < splittingNumber) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ i, (∀ᶠ n in atTop, φ n ∈ S i) ∨
      (∀ᶠ n in atTop, φ n ∉ S i) := by
  obtain ⟨A, ha, hs⟩ := exists_unsplit_of_cardinal_lt (mk_range_le.trans_lt h : #(range S) < _)
  let φ := Nat.nth (· ∈ A)
  have hφ : StrictMono φ := Nat.nth_strictMono ha
  have hev {U : Set ℕ} (hu : A ⊆* U) : ∀ᶠ n in atTop, φ n ∈ U := by
    have he := almostSubset_iff_eventuallyLE.mp hu
    rw [Nat.cofinite_eq_atTop] at he
    exact (hφ.tendsto_atTop.eventually he).mono fun n hn ↦ hn (Nat.nth_mem_of_infinite ha n)
  exact ⟨φ, hφ, fun i ↦ (hs (S i) (mem_range_self i)).imp hev hev⟩

/-- A Cantor cube is sequentially compact exactly when it has fewer than 𝔰 coordinates. -/
theorem seqCompactSpace_cantorCube_iff (I : Type) :
    SeqCompactSpace (I → Bool) ↔ #I < splittingNumber := by
  classical
  constructor
  · intro h
    by_contra! hle
    obtain ⟨S, hs, hc⟩ := exists_splitting_cardinal_eq
    obtain ⟨e⟩ := (Cardinal.le_def S I).mp (hc.trans_le hle)
    let x (n : ℕ) := Function.extend e (fun s : S ↦ decide (n ∈ s.val)) (fun _ ↦ false)
    obtain ⟨y, -, φ, hφ, hlim⟩ := h.isSeqCompact_univ (x := x) fun _ ↦ mem_univ _
    obtain ⟨s, hmem, h₁, h₂⟩ := hs (range φ) (infinite_range_of_injective hφ.injective)
    let i := e ⟨s, hmem⟩
    have hi : Tendsto (fun n ↦ x (φ n) i) atTop (𝓝 (y i)) :=
      ((continuous_apply i).tendsto y).comp hlim
    obtain ⟨N, hn⟩ := eventually_atTop.mp
      (hi.eventually ((isOpen_discrete ({y i} : Set Bool)).mem_nhds rfl))
    obtain ⟨_, ⟨⟨j, rfl⟩, hj⟩, hj'⟩ := h₁.exists_gt (φ N)
    obtain ⟨_, ⟨⟨k, rfl⟩, hk⟩, hk'⟩ := h₂.exists_gt (φ N)
    have heq := (hn j (hφ.lt_iff_lt.mp hj').le).trans (hn k (hφ.lt_iff_lt.mp hk').le).symm
    simp [x, i, e.injective.extend_apply, hj, hk] at heq
  · intro h
    refine ⟨fun x _ ↦ ?_⟩
    obtain ⟨φ, hφ, hs⟩ := exists_subsequence_of_lt_splittingNumber
      (fun i ↦ {n | x n i = true}) h
    have hc (i : I) : ∃ b, ∀ᶠ n in atTop, x (φ n) i = b := by
      rcases hs i with hi | hi
      · exact ⟨true, hi⟩
      · exact ⟨false, hi.mono fun _ hn ↦ Bool.eq_false_iff.mpr hn⟩
    choose y hy using hc
    exact ⟨y, mem_univ _, φ, hφ, tendsto_pi_nhds.mpr fun i ↦
      tendsto_nhds_of_eventually_eq (hy i)⟩

end TopologyByExample
