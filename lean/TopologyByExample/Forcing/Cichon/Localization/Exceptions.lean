/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Misses
public import TopologyByExample.Forcing.Cichon.Localization.Kernel

/-!
# Exceptional columns

At stage n we take the union of the sets of misses for the first n + 1
clopens intersected with the kernel. A sequence escaping these finite sets
infinitely often will therefore hit every clopen of positive remaining
mass at arbitrarily late stages, retaining positive mass each time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open MeasureTheory Set TopologicalSpace

namespace TopologyByExample.Forcing.Cichon.Localization

open Preparation Preparation.Random Point

theorem cells_countable : Countable (Clopens Bits) :=
  Clopens.countable_iff_secondCountable.mpr inferInstance

attribute [local instance] cells_countable

/-- A fixed enumeration of the clopens. -/
def cell : ℕ → Clopens Bits := Classical.choose (exists_surjective_nat (Clopens Bits))

theorem cell_onto : Function.Surjective cell :=
  Classical.choose_spec (exists_surjective_nat (Clopens Bits))

/-- All exceptions at stage n, considering just n + 1 tests at that stage. -/
def exceptions (z : ℕ → ℕ) (n : ℕ) : Finset ℕ :=
  Finset.univ.biUnion fun i : Fin (n + 1) ↦ misses n (kernel z ∩ cell i)

/-- Width sufficient for storing all the exceptions at stage n. -/
def width (n : ℕ) : ℕ := (n + 1) * 4 ^ n

theorem card_exceptions (z : ℕ → ℕ) (n : ℕ) : (exceptions z n).card ≤ width n := by
  unfold exceptions width
  apply (Finset.card_biUnion_le_card_mul _ _ (4 ^ n) (fun _ _ ↦ card_misses _ _)).trans
  simp

theorem late_hit {z f : ℕ → ℕ} (h : ∀ k, ∃ n ≥ k, f n ∉ exceptions z n)
    (C : Clopens Bits) (hc : 0 < μ.real (kernel z ∩ C)) (m : ℕ) :
    ∃ n ≥ m, 0 < μ.real (kernel z ∩ C ∩ event n (f n)) := by
  obtain ⟨i, rfl⟩ := cell_onto C
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hc (by norm_num : (2⁻¹ : ℝ) < 1)
  obtain ⟨n, hn, hf⟩ := h (max m (max i N))
  refine ⟨n, by omega, lt_of_le_of_ne measureReal_nonneg fun he ↦ hf ?_⟩
  refine Finset.mem_biUnion.mpr ⟨⟨i, by omega⟩, Finset.mem_univ _, mem_misses.mpr ⟨?_, he.symm⟩⟩
  exact (pow_le_pow_of_le_one (by norm_num) (by norm_num) (show N ≤ n by omega)).trans hN.le

variable {B : Type u} [CompleteBooleanAlgebra B]

private theorem readable_misses (z : RealName B) (n : ℕ) (C : Clopens Bits) :
    Readable fun w ↦ misses n (kernel (real w z) ∩ C) := by
  intro s
  simp_rw [Finset.ext_iff]
  apply Represented.all
  intro j
  refine Represented.iff ?_ (Represented.const _)
  simp_rw [mem_misses, inter_assoc]
  refine (represented_kernel_bound z C.isClopen _).conj ?_
  have hp := represented_kernel_pos z (C.isClopen.inter (event_clopen n j))
  exact hp.neg.congr fun w ↦ not_lt.trans ⟨fun h ↦ le_antisymm h measureReal_nonneg,
    fun h ↦ h.le⟩

theorem readable_exceptions (z : RealName B) (n : ℕ) :
    Readable fun w ↦ exceptions (real w z) n := by
  let f (w : Point B) (i : Fin (n + 1)) := misses n (kernel (real w z) ∩ cell i)
  have h : Readable f := Readable.function fun _ ↦ readable_misses _ _ _
  exact h.map (fun s ↦ Finset.univ.biUnion s)

end TopologyByExample.Forcing.Cichon.Localization
