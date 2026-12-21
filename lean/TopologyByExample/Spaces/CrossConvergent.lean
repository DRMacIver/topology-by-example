/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossPower
import all TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Spaces.UpperVietorisFinite

/-!
# Convergent sequences in the cross power

If each coordinate of a sequence takes only finitely many values, its range
meets each line in a finite set. Over a T₁ space this makes every subset of
the range closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CrossPower

variable {B : Type} [TopologicalSpace B] [T1Space B]

/-- In the absence of injective convergent sequences in the factor, every
convergent sequence in the cross power is eventually equal to its limit. -/
theorem eventually_eq (h : ¬ HasNontrivialConvergentSequence B)
    {u : ℕ → Space B} {x : Space B} (hu : Tendsto u atTop (𝓝 x)) :
    ∀ᶠ n in atTop, u n = x := by
  have ho : IsOpen (range u \ {x})ᶜ := by
    apply isOpen_iff.mpr
    intro f i
    rw [preimage_compl]
    have hi := finite_range_of_tendsto h ((continuous_eval i).continuousAt.tendsto.comp hu)
    refine (hi.subset ?_).isClosed.isOpen_compl
    rintro b ⟨⟨n, hn⟩, _⟩
    exact ⟨n, by simp [Function.comp_apply, hn]⟩
  filter_upwards [hu.eventually (ho.eventually_mem (by simp))] with n hn
  by_contra hne
  exact hn ⟨mem_range_self n, hne⟩

/-- The cross power over a T₁ space without nontrivial convergent sequences
has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence (h : ¬ HasNontrivialConvergentSequence B) :
    ¬ HasNontrivialConvergentSequence (Space B) := by
  rintro ⟨u, x, hi, hu⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp (eventually_eq h hu)
  exact Nat.succ_ne_self n (hi ((hn _ (Nat.le_succ n)).trans (hn n le_rfl).symm))

/-- The cross power over βℕ has no injective convergent sequence. -/
theorem betaNat_not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence (Space (Ultrafilter ℕ)) :=
  not_hasNontrivialConvergentSequence
    UpperVietorisFinite.not_hasNontrivialConvergentSequence_betaNat

end TopologyByExample.CrossPower
