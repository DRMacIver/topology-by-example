/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphPattern
public import TopologyByExample.Spaces.JonesGraphSimultaneous

/-!
# Moving the exits of a horizontal cycle

The incoming connectors determine the two endpoints of each
traversal continuously from the exit vector. Fit all the adjusted
endpoints simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

namespace Pattern

variable {G : Set Skew} {n : ℕ} (p : Pattern G n)

/-- First coordinate just after passing through the connector into an edge. -/
def incoming (z : Coords n) (i : Edge n) : ℝ := (p.g i).val.base (z (prev n i))

/-- Input of the new transformation on a traversal. -/
def arg (z : Coords n) (i : Edge n) : ℝ := entry (p.sign i) (p.incoming z i) (z i)

/-- Required output of the new transformation on a traversal. -/
def target (z : Coords n) (i : Edge n) : ℝ := exit (p.sign i) (p.incoming z i) (z i)

theorem continuous_arg (i) : Continuous fun z ↦ p.arg z i := by
  unfold arg
  cases p.sign i
  · exact continuous_apply _
  exact (p.g i).val.base.continuous.comp (continuous_apply _)

theorem continuous_target (i) : Continuous fun z ↦ p.target z i := by
  unfold target
  cases p.sign i
  · exact (p.g i).val.base.continuous.comp (continuous_apply _)
  exact continuous_apply _

variable {p} {z : Coords n} {d : Draft}

theorem injective_near (h : Injective (p.arg z)) :
    ∀ᶠ w in 𝓝 z, Injective (p.arg w) := by
  simp only [Injective]
  refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ ?_
  by_cases he : i = j
  · exact Eventually.of_forall fun _ _ ↦ he
  have ho := isOpen_ne_fun (p.continuous_arg i) (p.continuous_arg j)
  filter_upwards [ho.mem_nhds (h.ne he)] with w hn hw
  exact (hn hw).elim

theorem fit_exits {P : Set ℝ} (hp : P.Finite) (hi : Injective (p.arg z))
    (hn : ∀ i, p.arg z i ∉ P) (hf : (p.horiz d).Fits z)
    {U : Set Draft} (hu : U ∈ 𝓝 d) :
    ∀ᶠ w in 𝓝 z, ∃ e ∈ U, Draft.Frozen P d e ∧ (p.horiz e).Fits w := by
  have h : ∀ i, d.axis (p.arg z i) = p.target z i := hf
  filter_upwards [Draft.fit_many p.continuous_arg p.continuous_target h hi hp hn
    finite_univ U hu] with w hw
  obtain ⟨e, he, ht, hs⟩ := hw
  exact ⟨e, he, ht, fun i ↦ hs i (mem_univ _)⟩

end Pattern

end

end TopologyByExample.JonesGraph
