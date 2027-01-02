/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Escape
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.TinyBundle051

/-!
# Relabelling by delays

A binary sequence and a prescribed sequence of delays give another
binary sequence. The increasing enumeration of its support majorizes
the delays. Its parity recovers the original binary sequence. Both
operations are continuous on their natural domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

open ScaleSets

private def positions (p : Bits × (ℕ → ℕ)) (n : ℕ) : ℕ :=
  2 * (n + ∑ i ∈ Finset.range (n + 1), p.2 i) + (p.1 n).toNat

private theorem strict_positions (p : Bits × (ℕ → ℕ)) : StrictMono (positions p) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  simp only [positions, Finset.sum_range_succ _ (n + 1)]
  cases p.1 n <;> simp only [Bool.toNat_false, Bool.toNat_true] <;> omega

private theorem continuous_positions (n : ℕ) :
    Continuous fun p : Bits × (ℕ → ℕ) ↦ positions p n := by
  have hb : Continuous fun p : Bits × (ℕ → ℕ) ↦ (p.1 n).toNat :=
    (continuous_of_discreteTopology (f := Bool.toNat)).comp
      ((continuous_apply n).comp continuous_fst)
  unfold positions
  exact (continuous_const.mul (continuous_const.add
    (continuous_finsetSum _ fun i _ ↦ (continuous_apply i).comp continuous_snd))).add hb

/-- Encode a branch by the parity of the increasing enumeration of a
set whose enumeration is at least as large as the prescribed delays. -/
def delay (p : Bits × (ℕ → ℕ)) := rangeCode (positions p)

/-- Each bit of the delayed sequence reads only finitely many bits
and delays. -/
theorem continuous_delay : Continuous delay := by
  refine continuous_pi fun n ↦ (continuous_bool_rng true).mpr ?_
  have he : {p | delay p n = true} = ⋃ i ∈ Iic n, {p | positions p i = n} := by
    ext p
    change n ∈ support (rangeCode (positions p)) ↔ _
    rw [support_rangeCode]
    constructor
    · rintro ⟨i, hi⟩
      exact mem_iUnion₂.mpr ⟨i, (strict_positions p).id_le i |>.trans_eq hi, hi⟩
    intro h
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
    exact ⟨i, hi⟩
  change IsClopen {p | delay p n = true}
  rw [he]
  exact (finite_Iic n).isClopen_biUnion fun i _ ↦
    (isClopen_discrete {n}).preimage (continuous_positions i)

/-- Every delayed sequence has infinite support. -/
theorem delay_mem (p : Bits × (ℕ → ℕ)) : delay p ∈ infiniteSupport :=
  rangeCode_notMem_finiteSupport (strict_positions p)

/-- The parity of the increasing enumeration of an infinite support. -/
def recover (x : infiniteSupport) : Bits := fun n ↦ decide (supportEnum x n % 2 = 1)

/-- Recovery is continuous on the entire set of infinite supports. -/
theorem continuous_recover : Continuous recover :=
  continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := fun k : ℕ ↦ decide (k % 2 = 1))).comp
      ((continuous_apply n).comp continuous_supportEnum)

/-- Delaying a branch keeps its label recoverable. -/
theorem recover_delay (p : Bits × (ℕ → ℕ)) :
    recover ⟨_, delay_mem p⟩ = p.1 := by
  funext n
  change decide (supportEnum ⟨rangeCode (positions p), _⟩ n % 2 = 1) = p.1 n
  rw [supportEnum_rangeCode (strict_positions p)]
  simp only [positions, Nat.add_mod, Nat.mul_mod_right, zero_add]
  cases p.1 n <;> decide

/-- If α₂ still holds after delaying each label, the delays have a
common eventual bound. -/
theorem bounded_of_two_delay {I : Type} {x : I → Bits} {f : I → ℕ → ℕ}
    (h : Space .two (branches (range fun i ↦ delay (x i, f i))).compactum) :
    IsEventuallyBounded (range f) := by
  obtain ⟨g, hg⟩ := bounded_of_two_rangeCode
    (fun i ↦ strict_positions (x i, f i)) h
  refine ⟨g, ?_⟩
  rintro _ ⟨i, rfl⟩
  refine (hg _ (mem_range_self i)).mono fun n hn ↦ le_trans ?_ hn
  have : f i n ≤ ∑ j ∈ Finset.range (n + 1), f i j :=
    Finset.single_le_sum (f := f i) (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_range.mpr (Nat.lt_succ_self n))
  simp only [positions]
  omega

end TopologyByExample.Alpha.Branch
