/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Model
public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.Convex.Segment
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# Compact pieces of parallel lines

Cutting all rational levels out of a finite family of lines gives a
totally disconnected remainder. A compact part of a single line fits
in a closed nondegenerate segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample.FixedPointIndex.Stations
open Sweep

/-- A subset of finitely many parallel lines in the horizontal plane. -/
structure Lines (K : Set P) : Prop where
  /-- Every point is in the horizontal plane. -/
  plane : ∀ x ∈ K, x.2 = 0
  /-- The first coordinate takes finitely many values. -/
  finite : ((fun x : P ↦ x.1 0) '' K).Finite

variable {K C : Set P}

/-- On a finite family of station lines, the rational levels form
a countable set. -/
theorem Lines.countable (h : Lines K) :
    {x ∈ K | ∃ q : ℚ, x.1 1 = q}.Countable := by
  have ht := h.finite.countable.prod (countable_range fun q : ℚ ↦ (q : ℝ))
  refine (ht.image (fun p ↦ ((![p.1, p.2], 0) : P))).mono ?_
  rintro x ⟨hx, q, hq⟩
  refine ⟨(x.1 0, x.1 1), ⟨mem_image_of_mem _ hx, q, hq.symm⟩, Prod.ext ?_ (h.plane x hx).symm⟩
  funext i
  fin_cases i <;> rfl

/-- The remainder after excluding rational levels is totally disconnected. -/
theorem Lines.disconnected (h : Lines K) (hs : C ⊆ K)
    (hr : ∀ x ∈ C, ∀ q : ℚ, x.1 1 ≠ q) : IsTotallyDisconnected C := by
  intro T ht hc
  let f (x : P) := x.1 0
  let g (x : P) := x.1 1
  have hf : Continuous f := by unfold f; fun_prop
  have hg : Continuous g := by unfold g; fun_prop
  have h₀ : (f '' T).Subsingleton :=
    (hc.image f hf.continuousOn).isDiscrete_iff_subsingleton.mp
      (h.finite.subset (image_mono (ht.trans hs))).isDiscrete
  have h₁ (x) (hx : x ∈ T) (y) (hy : y ∈ T) : g y ≤ g x := by
    by_contra! hn
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hn
    obtain ⟨v, hv, hv'⟩ := hc.intermediate_value hx hy hg.continuousOn ⟨hq.le, hq'.le⟩
    exact hr _ (ht hv) q hv'
  intro x hx y hy
  refine Prod.ext ?_ ((h.plane _ (hs (ht hx))).trans (h.plane _ (hs (ht hy))).symm)
  funext i
  fin_cases i
  · exact h₀ (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  exact le_antisymm (h₁ y hy x hx) (h₁ x hx y hy)

/-- Each point of the line family has a neighbourhood in which the
station coordinate is constant on the family. -/
theorem Lines.neighbourhood (h : Lines K) (x : P) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ z ∈ U, z ∈ K → z.1 0 = x.1 0 := by
  let f (z : P) := z.1 0
  have hf : Continuous f := by unfold f; fun_prop
  have hm : (f '' K \ {f x}).Finite := h.finite.sdiff
  refine ⟨_, hm.isClosed.isOpen_compl.preimage hf,
    fun h' ↦ h'.2 rfl, fun z hz hz' ↦ ?_⟩
  exact by_contra fun hn ↦ hz ⟨mem_image_of_mem _ hz', hn⟩

/-- A compact subset of one horizontal station line lies in a
nondegenerate horizontal segment. -/
theorem line_segment (hk : IsCompact K) (hp : ∀ x ∈ K, x.2 = 0)
    {s : ℝ} (hs : ∀ x ∈ K, x.1 0 = s) :
    ∃ a b, a ≠ b ∧ K ⊆ base 2 '' segment ℝ a b := by
  have hg : Continuous fun x : P ↦ x.1 1 := by fun_prop
  obtain ⟨r, hr, h⟩ := (hk.image hg).isBounded.subset_ball_lt 0 0
  refine ⟨![s,-r], ![s,r], fun he ↦ ?_, fun x hx ↦ ?_⟩
  · have ht : -r = r := congrFun he 1
    linarith
  refine ⟨x.1, ?_, Prod.ext rfl (hp _ hx).symm⟩
  have hx' : x.1 1 ∈ segment ℝ (-r) r := by
    rw [segment_eq_Icc (by linarith : -r ≤ r)]
    exact (abs_le.mp (mem_ball_zero_iff.mp (h (mem_image_of_mem _ hx))).le)
  obtain ⟨a, b, ha, hb, hab, he⟩ := hx'
  refine ⟨a, b, ha, hb, hab, ?_⟩
  funext i
  fin_cases i
  · change a * s + b * s = x.1 0
    rw [← add_mul, hab, one_mul, hs _ hx]
  exact he

end TopologyByExample.FixedPointIndex.Stations
