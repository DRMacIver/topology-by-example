/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.NormalMooreConsequences
import Mathlib.Topology.TietzeExtension

/-!
# Paranormal Moore spaces in Model 7a

On the closed union of a discrete sequence of closed sets, assign the index to
each point. Extend the resulting function by Tietze and pull back a locally finite
family of intervals. Thus the normal Moore space of TBE-OP-0953 is paranormal.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.ParanormalMooreModel

/-- The positive consistency direction of TBE-OP-4331. -/
public theorem op4331 (h : NormalMooreConsequences.Hypothesis) :
    PearlTopologyProceedings1.PearlB25NonmetrizableParanormalMooreSpaceZfc := by
  by_contra hn
  apply NormalMooreConsequences.not_op0953 h
  intro X t hr hm _
  by_contra hnm
  apply hn
  refine ⟨X, t, hm, hnm, ?_⟩
  intro F hc hd
  have hl : LocallyFinite F := by
    intro x
    obtain ⟨U, ho, hx, hu⟩ := hd x
    refine ⟨U, ho.mem_nhds hx, Set.Subsingleton.finite ?_⟩
    rintro i ⟨y, hy, hy'⟩ j ⟨z, hz, hz'⟩
    exact hu i j ⟨y, hy', hy⟩ ⟨z, hz', hz⟩
  let S := ⋃ n, F n
  have mem (x : S) : ∃ n, x.val ∈ F n := mem_iUnion.mp x.property
  choose k hk using mem
  have hcont : Continuous (fun x : S ↦ (k x : ℝ)) := by
    apply continuous_iff_continuousAt.mpr
    intro x
    obtain ⟨U, ho, hx, hu⟩ := hd x
    refine continuousAt_const.congr (f := fun _ ↦ (k x : ℝ)) ?_
    filter_upwards [(ho.preimage continuous_subtypeVal).mem_nhds (x := x) hx] with y hy
    exact congrArg Nat.cast (hu _ _ ⟨_, hx, hk x⟩ ⟨_, hy, hk y⟩)
  obtain ⟨f, hf⟩ := ContinuousMap.exists_restrict_eq (hl.isClosed_iUnion hc) ⟨_, hcont⟩
  have val (n : ℕ) (x : X) (hx : x ∈ F n) : f x = n := by
    let z : S := ⟨x, mem_iUnion.mpr ⟨n, hx⟩⟩
    obtain ⟨U, _, hu, hs⟩ := hd x
    have he : f x = k z := DFunLike.congr_fun hf z
    rw [he, hs _ _ ⟨x, hu, hk z⟩ ⟨x, hu, hx⟩]
  let G (n : ℕ) := {x : X | (n : ℝ) < f x + 1 ∧ f x < (n : ℝ) + 1}
  refine ⟨G, fun n ↦ ⟨(isOpen_lt continuous_const (f.continuous.add continuous_const)).inter
    (isOpen_lt f.continuous continuous_const), ?_⟩, ?_, ?_⟩
  · intro x hx
    simp [G, val n x hx]
  · intro x
    obtain ⟨m, hm⟩ := exists_nat_gt (f x + 1)
    refine ⟨{y | f y + 1 < (m : ℝ)},
      (isOpen_lt (f.continuous.add continuous_const) continuous_const).mem_nhds hm,
      (finite_Iio m).subset ?_⟩
    rintro n ⟨y, hy, hy'⟩
    exact Nat.cast_lt.mp (lt_trans hy.1 hy')
  · rintro n m ⟨x, ⟨ha, hb⟩, hx⟩
    rw [val m x hx] at ha hb
    have h₁ : n < m + 1 := by exact_mod_cast ha
    have h₂ : m < n + 1 := by exact_mod_cast hb
    omega

end TopologyByExample.OpenProblems.Resolved.ParanormalMooreModel
