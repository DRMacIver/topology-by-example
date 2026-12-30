/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Closure
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Tactic.TypeStar

/-!
# Localising the common closure condition

For a continuous injection into a second-countable perfectly
normal space, the common closure condition gives a common
limit over every uncountable closed set of candidate limits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Coordinates

open UltrafilterRows

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology Y] [PerfectlyNormalSpace Y] {e : X → Y}

theorem near (h : CommonClosure e) (hi : Injective e) (he : Continuous e)
    (A : ℕ → Set X) {K : Set Y} (hk : IsClosed K) (hu : ¬ K.Countable)
    (hs : ∀ n, K ⊆ closure (e '' A n)) :
    ∃ x, e x ∈ K ∧ ∀ n, x ∈ closure (A n) := by
  obtain ⟨U, ho, hU⟩ := hk.isGδ.eq_iInter_nat
  choose V hv ha hb using fun n ↦ normal_exists_closure_subset hk (ho n)
    (hU.subset.trans (iInter_subset U n))
  let F (k : ℕ) := closure (A k ∩ e ⁻¹' V k)
  have hf (k : ℕ) : K ⊆ closure (e '' F k) := by
    intro y hy
    refine mem_closure_iff.mpr fun W hw hwy ↦ ?_
    obtain ⟨_, ⟨hz, hz'⟩, z, ha, rfl⟩ := mem_closure_iff.mp (hs k hy) _
      (hw.inter (hv k)) ⟨hwy, ha _ hy⟩
    exact ⟨e z, hz, z, subset_closure ⟨ha, hz'⟩, rfl⟩
  have hx : (⋂ k, F k).Nonempty := ne_empty_iff_nonempty.mp fun hn ↦
    hu ((h.residual hi F (fun _ ↦ isClosed_closure) hn).mono (subset_iInter hf))
  obtain ⟨x, hx⟩ := hx
  have hm (n : ℕ) : x ∈ closure (A n ∩ e ⁻¹' V n) := mem_iInter.mp hx n
  refine ⟨x, ?_, fun n ↦ closure_mono inter_subset_left (hm n)⟩
  rw [hU]
  refine mem_iInter.mpr fun n ↦ hb n ?_
  have hx : x ∈ closure (e ⁻¹' V n) := closure_mono inter_subset_right (hm n)
  exact closure_minimal (preimage_mono subset_closure)
    (isClosed_closure.preimage he) hx

end Coordinates

end TopologyByExample.BoundaryGerms
