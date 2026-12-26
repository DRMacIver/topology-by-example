/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UniformSpace.Pi
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# Uniform control of the tail of a countable product

Every entourage of the product uniformity contains all pairs of points
agreeing on a sufficiently long finite initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.Banach.Shrinking

open scoped Uniformity

/-- Agreement on a sufficiently long initial segment controls a
prescribed entourage of the product uniformity. -/
theorem exists_tail_bound {Y : ℕ → Type*} [∀ n, UniformSpace (Y n)]
    {V : Set ((∀ i, Y i) × ∀ i, Y i)} (h : V ∈ 𝓤 (∀ i, Y i)) :
    ∃ n, ∀ a b : (∀ i, Y i), (∀ i < n, a i = b i) → (a, b) ∈ V := by
  let S (n : ℕ) := {p : (∀ i, Y i) × (∀ i, Y i) | ∀ i < n, p.1 i = p.2 i}
  have hm : Antitone (fun n ↦ principal (S n)) :=
    fun _ _ h ↦ principal_mono.mpr fun _ ht i hi ↦ ht _ (hi.trans_le h)
  have hu : (⨅ n, principal (S n)) ≤ 𝓤 (∀ i, Y i) := by
    rw [Pi.uniformity]
    refine le_iInf fun i ↦ iInf_le_of_le (i + 1) (principal_le_iff.mpr ?_)
    rintro V ⟨U, hu, hs⟩ p hp
    apply hs
    change (p.1 i, p.2 i) ∈ U
    rw [hp i (Nat.lt_succ_self _)]
    exact refl_mem_uniformity hu
  obtain ⟨n, hn⟩ := (mem_iInf_of_directed hm.directed_ge V).mp (hu h)
  exact ⟨n, fun a b h ↦ hn (show (a, b) ∈ S n from h)⟩

end TopologyByExample.Banach.Shrinking
