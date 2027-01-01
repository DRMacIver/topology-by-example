/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Parameters
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Repeating all membership tests

In an orthogonal topology use countably many copies of each
integer. In copy n put the union of the first n + 1 input rows.
Cofinite capture on infinitely many copies gives cofinite capture
in every input row after projection. This rules out the first gap
for any class defined by allowing arbitrary membership tests of
a specified kind, with no closure assumptions on the class.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Orthogonal

variable {X : Type*} {P : Set X → Prop}

/-- Repetition converts a test of α₁ into a test of α₁.₅. -/
theorem one_of_repeated_half (A : X → Set ℕ)
    (h : @Space .half ℕ (topology (range fun x ↦ {p : ℕ | p.unpair.2 ∈ A x}))) :
    @Space .one ℕ (topology (range A)) := by
  let C (x : X) := {p : ℕ | p.unpair.2 ∈ A x}
  let := topology (range C)
  have he := space_iff_zero.mp h
  apply space_iff_zero.mpr
  intro s hs _
  let U (i) := ⋃ j ∈ Iic i, s j
  let t (i : ℕ) := Nat.pair i '' U i
  have hi (i : ℕ) : (t i).Infinite := by
    have hu : (U i).Infinite := (hs i).2.1.mono
      (subset_biUnion_of_mem (mem_Iic.mpr le_rfl))
    exact hu.image (fun _ _ _ _ hj ↦ (Nat.pair_eq_pair.mp hj).2)
  have ha (i) : Avoids (range C) (t i) := by
    rintro _ ⟨x, rfl⟩
    have hf (j) : (s j ∩ A x).Finite :=
      (converges_iff _ _).mp (hs j).2.2 _ (mem_range_self x)
    refine (((finite_Iic i).biUnion fun j _ ↦ hf j).image (Nat.pair i)).subset ?_
    rintro _ ⟨⟨m, hm, rfl⟩, hx⟩
    obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp hm
    exact ⟨m, mem_iUnion₂.mpr ⟨j, hj, h', by simpa only [C, mem_ofPred, Nat.unpair_pair]
      using hx⟩, rfl⟩
  have hd : Pairwise (Disjoint on t) := by
    refine fun i j hij ↦ disjoint_left.mpr ?_
    rintro _ ⟨m, -, rfl⟩ ⟨n, -, hn⟩
    exact hij (Nat.pair_eq_pair.mp hn).1.symm
  obtain ⟨B, hsub, -, -, hb, hI⟩ := he t
    (fun i ↦ ⟨to_countable _, hi i, (converges_iff _ _).mpr (ha i)⟩) (fun _ ↦ hd)
  change {i | (t i \ B).Finite}.Infinite at hI
  let p (z : ℕ) := z.unpair.2
  have hp (i m) : p (Nat.pair i m) = m := by simp only [p, Nat.unpair_pair]
  have hc (i) : (s i \ p '' B).Finite := by
    obtain ⟨j, hj, hle⟩ := hI.exists_notMem_finite (finite_Iio i)
    refine (Set.Finite.image p (show (t j \ B).Finite from hj)).subset ?_
    rintro m ⟨hm, hn⟩
    exact ⟨Nat.pair j m, ⟨⟨m, mem_iUnion₂.mpr ⟨i, mem_Iic.mpr (le_of_not_gt hle), hm⟩, rfl⟩,
      fun h' ↦ hn ⟨_, h', hp _ _⟩⟩, hp _ _⟩
  refine ⟨p '' B, ?_, to_countable _, fun hf ↦ (hs 0).2.1 (.of_sdiff (hc 0) hf),
    (converges_iff _ _).mpr ?_, hc⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨i, m, hm, rfl⟩ := mem_iUnion.mp (hsub hz)
    obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp hm
    rw [hp]
    exact mem_iUnion.mpr ⟨j, hj⟩
  rintro _ ⟨x, rfl⟩
  refine (((converges_iff _ _).mp hb _ (mem_range_self x)).image p).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, hx⟩
  exact ⟨z, ⟨hz, hx⟩, rfl⟩

/-- Uniform testing does not distinguish the first two α-properties,
even if the admissible membership sets have no closure properties. -/
theorem one_iff_half : OnFamilies .one P ↔ OnFamilies .half P := by
  refine ⟨fun h A ha ↦ ?_, fun h A ha ↦ one_of_repeated_half A (h _ fun _ ↦ ha _)⟩
  let := topology (range A)
  exact one_half (h A ha)

end TopologyByExample.Alpha.Orthogonal
