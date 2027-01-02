/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Readings
public import TopologyByExample.Theorems.BorelGaps.Enumeration
import all TopologyByExample.Theorems.AlphaOpenCodes
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# Reconstructing the topology from convergence

For a positive bit, every point with a negative bit must stay out
of one neighbourhood. This tests openness and consistency along
fibres of an enumeration at the same time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open Control Function

variable {X : Type*} {f : ℕ → X}

private def excluded (f : ℕ → X) (n : ℕ) (u : ℕ → Bool) : Set X :=
  {z | u n = true ∧ ∃ k, u k = false ∧ f k = z}

private theorem excluded_open (f : ℕ → X) (n : ℕ) (z : X) :
    IsOpen {u | z ∈ excluded f n u} := by
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro u ⟨hu, k, hk, rfl⟩
  have h (i : ℕ) (b : Bool) : IsOpen {v : ℕ → Bool | v i = b} :=
    (isOpen_discrete {b}).preimage
      (show Continuous fun v : ℕ → Bool ↦ v i from continuous_apply i)
  exact ⟨{v : ℕ → Bool | v n = true} ∩ {v | v k = false},
    (fun v hv ↦ ⟨hv.1, k, hv.2, rfl⟩), (h n true).inter (h k false), hu, hk⟩

variable [TopologicalSpace X]

private theorem openCodes_iff_excluded (hf : Surjective f) (u : ℕ → Bool) :
    u ∈ openCodes f ↔ ∀ n, excluded f n u ∈ avoidance (f n) := by
  constructor
  · rintro ⟨U, ho, he⟩ n
    rw [mem_avoidance]
    have hh (i : ℕ) : u i = true ↔ f i ∈ U := Set.ext_iff.mp he i
    by_cases h : u n = true
    · refine mem_of_superset (ho.mem_nhds ((hh n).mp h)) ?_
      rintro _ hz ⟨_, k, hk, rfl⟩
      exact Bool.false_ne_true (hk.symm.trans ((hh k).mpr hz))
    exact mem_of_superset univ_mem fun _ _ hz ↦ h hz.1
  intro ha
  let U := {z | ∀ k, f k = z → u k = true}
  have hn (n : ℕ) (hn : u n = true) : U ∈ 𝓝 (f n) := by
    refine mem_of_superset (mem_avoidance.mp (ha n)) ?_
    intro z hz k hk
    exact Bool.eq_true_of_not_eq_false fun h ↦ hz ⟨hn, k, h, hk⟩
  refine ⟨U, isOpen_iff_mem_nhds.mpr ?_, ?_⟩
  · intro z hz
    obtain ⟨n, rfl⟩ := hf z
    exact hn n (hz n rfl)
  ext n
  exact ⟨fun h ↦ show f n ∈ U from mem_of_mem_nhds (hn n h), fun h ↦ h n rfl⟩

/-- If every convergence ideal is generated, the open codes are Fσδ. -/
theorem openCodes_bound [FrechetUrysohnSpace X] (hf : Surjective f)
    (h : ∀ x : X, Generated (limitIdeal x)) :
    FSigmaDelta (openCodes f) := by
  have he : openCodes f = ⋂ n, {u | excluded f n u ∈ avoidance (f n)} := by
    ext u
    rw [openCodes_iff_excluded hf, mem_iInter]
    rfl
  rw [he]
  exact fSigmaDelta_iInter fun n ↦ (h (f n)).avoidance_of_open (excluded_open f n)

/-- The upper bound for the negative codes allows any enumeration. -/
theorem Generated.negative [FrechetUrysohnSpace X] {x : X} (h : Generated (limitIdeal x))
    (f : ℕ → X) : FSigmaDelta (TallIdeal.codes (avoidingFamily x f)) := by
  have he : TallIdeal.codes (avoidingFamily x f) =
      {u | f '' TallIdeal.decode u ∈ avoidance x} := by
    ext u
    exact avoidingFamily_iff
  rw [he]
  exact h.avoidance_of_open (A := fun u ↦ f '' TallIdeal.decode u) (image_open_bits f)

end TopologyByExample.Alpha.Transversal.Separation
