/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Kernel
public import TopologyByExample.Theorems.HalfLineBridges.Tent
public import TopologyByExample.Theorems.HalfLineBridges.Outside
import TopologyByExample.Theorems.HalfLineBridges.Density
import Mathlib.Tactic.NormNum

/-!
# Counting the centres in regular open neighbourhood kernels

The first circle away from its pole meets only finitely many cells
locally. The closure of the second circle contains no neighbourhood
of a centre. These give two different bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Invariance

open Circles Bands

open SmallArcs

variable {X : Type} [TopologicalSpace X] (T : Layout X) [Countable T.leaf]

theorem on_centres (h : Realizes T) {x : X} {U : Set X} (hu : U ∈ 𝓝 x)
    (hc : (closure U).Countable) : (embed T ⁻¹' kernel (embed T x)).Countable := by
  apply hc.mono
  intro z hz
  have hm := mem_of_mem_nhds (hz _ (region_nhds T h hu))
  exact closure_region T h U hm

theorem on_strip [T1Space X] (h : Realizes T) (t : ℝ) :
    (embed T ⁻¹' kernel (first T t)).Countable := by
  obtain ⟨N, hn⟩ := nearby (D := T.leaf × Bool) t
  let E := (fun e : T.leaf × Bool ↦ e.1.val) '' {e | number e < N}
  have he : E.Finite := (few N).image _
  let U := {u | ∀ i : T.leaf × Bool, ∀ s : ℝ,
    -2 ≤ s → offset i s = u → number i < N}
  have hm : first T '' U ∈ 𝓝 (first T t) := (open_first T).image_mem_nhds.mpr hn
  refine he.countable.mono (Subset.trans ?_ (touches T h he (U := first T '' U) ?_))
  · intro z hz
    exact show embed T z ∈ closure (first T '' U) from mem_of_mem_nhds (hz _ hm)
  rintro _ ⟨u, hu, rfl⟩ z hz
  rcases hz with heq | ⟨i, rfl, b, ⟨s, hs, heq⟩ | ⟨-, j, heq⟩⟩
  · cases heq
  · exact ⟨(i, b), hu (i, b) s ((by norm_num : (-2 : ℝ) ≤ 0).trans hs.1.le)
      ((open_first T).injective heq), rfl⟩
  exact (zero_not_entry (i, j) ((shared T _).mp ⟨strip u, heq⟩)).elim

theorem on_second_circle (h : Realizes T) (v : Loop) :
    embed T ⁻¹' kernel (bridges T v) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  have hm : closure (range (bridges T)) ∈ 𝓝 (embed T x) :=
    hx _ ((open_bridges T).isOpen_range.mem_nhds (mem_range_self v))
  have ho := (embedding T h).continuous.continuousAt.preimage_mem_nhds
    (interior_mem_nhds.mpr hm)
  obtain ⟨k, -, hk⟩ := (h x).mem_iff.mp ho
  obtain ⟨y, hy, hy'⟩ := exists_leaf T x k
  let i : T.leaf := ⟨y, hy'⟩
  have hl : closure (range (bridges T)) ∈ 𝓝 (embed T i.val) :=
    mem_interior_iff_mem_nhds.mp (hk hy)
  obtain ⟨a, ha, hh⟩ := ((leaf_mem T i _).mp hl).2 false
  obtain ⟨t, ht, ht'⟩ := exists_between (lt_min ha (show (0 : ℝ) < 2 by norm_num))
  have ht₀ : t ∈ Ioo (0 : ℝ) 2 := ⟨ht, (lt_min_iff.mp ht').2⟩
  have hlim : axis T i t ∈ closure (range (bridges T)) := hh t ⟨ht, (lt_min_iff.mp ht').1⟩
  obtain ⟨_, ⟨s, hs, rfl⟩, hb⟩ := mem_closure_iff_nhds.mp hlim _
    ((axis_open T i).image_mem_nhds.mpr (isOpen_Ioo.mem_nhds ht₀))
  exact avoids T i s hs hb

end Invariance

end TopologyByExample.HalfLineBridges
