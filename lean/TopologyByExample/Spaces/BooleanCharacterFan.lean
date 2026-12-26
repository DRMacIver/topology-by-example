/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanCharacterGroup
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CpFanSelection
import TopologyByExample.Theorems.TargetSpaceClosures
import Mathlib.Data.Nat.Pairing

/-!
# Fan tightness of the Boolean character group

The characters form a subspace of a pointwise function space with compact
domain and metrizable target. Disjoint infinite blocks of coordinates give
a sequence of sets witnessing failure of countable strong fan tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.BooleanCharacterGroup

/-- The Boolean character group has countable fan tightness. -/
theorem fanTightness : FanTightness .fin Space := by
  let i : Space → PointwiseFunctionSpace Test (ZMod 2) :=
    fun x ↦ ⟨⟨x.val, continuous_character x⟩⟩
  have hi : IsEmbedding i := PointwiseFunctionSpace.isEmbedding_toFun.of_comp_iff.mp
    ⟨inducing, Subtype.val_injective⟩
  exact FanTightness.of_isEmbedding hi (PointwiseFunctionSpace.fanTightness_of_omega
    TargetSpaceClosures.omegaMenger_of_sigmaCompact inferInstance)

/-- A single test detects every difference chosen from disjoint blocks of coordinates. -/
theorem not_strongFanTightness : ¬FanTightness .one Space := by
  let d (n i j : ℕ) := projection (Nat.pair n i) - projection (Nat.pair n j)
  let S (n : ℕ) := {x : Space | ∃ i j, i ≠ j ∧ x = d n i j}
  have hs (n) : (0 : Space) ∈ closure (S n) := by
    refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    obtain ⟨i, j, hij, h⟩ := exists_difference hU (Nat.pair n)
    exact ⟨d n i j, h, i, j, hij, rfl⟩
  intro h
  obtain ⟨B, hb, hr, hB⟩ := h.out 0 S hs
  have diff (n) : ∃ i j, i ≠ j ∧ B n = {d n i j} := by
    obtain ⟨a, ha⟩ := hr n
    obtain ⟨i, j, hij, rfl⟩ := hb n (show a ∈ B n by rw [ha]; exact mem_singleton _)
    exact ⟨i, j, hij, ha⟩
  choose i j hij he using diff
  let z : Test := fun k ↦ if k.unpair.2 = i k.unpair.1 then 1 else 0
  have ho : IsOpen {x : Space | x.val z = 0} :=
    (isOpen_discrete {0}).preimage ((continuous_apply z).comp inducing.continuous)
  obtain ⟨x, hx, hxB⟩ := mem_closure_iff.mp hB _ ho rfl
  obtain ⟨n, hn⟩ := mem_iUnion.mp hxB
  rw [he n] at hn
  have hxz : x.val z = 0 := hx
  rw [mem_singleton_iff.mp hn] at hxz
  change z (Nat.pair n (i n)) - z (Nat.pair n (j n)) = 0 at hxz
  simp only [z, Nat.unpair_pair, (hij n).symm, ↓reduceIte, sub_zero, one_ne_zero] at hxz

end TopologyByExample.BooleanCharacterGroup
