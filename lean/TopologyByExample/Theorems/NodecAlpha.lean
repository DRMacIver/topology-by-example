/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.FiniteCellularity
import TopologyByExample.Theorems.NodecW

/-!
# Convergence under finite cellularity

In a submaximal space the range of an injective convergent sequence
splits into infinitely many disjoint sets with nonempty interior.
If the space is nodec and every discrete subset is finite, each
point has an open neighbourhood almost contained in every other
neighbourhood, yielding the strongest α-property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A submaximal space of finite cellularity admits no injective convergent sequence. -/
theorem SubmaximalSpace.no_sequence [CountablyManyRegularOpenSets X]
    (h : SubmaximalSpace X) : ¬ HasNontrivialConvergentSequence X := by
  intro hs
  obtain ⟨f, x, hi, ht⟩ := hs.out
  let g (n : ℕ) := f ∘ Nat.pair n
  let S (n : ℕ) := range (g n) \ {x}
  refine CountablyManyRegularOpenSets.noCellularSequence (fun n ↦ interior (S n))
    (fun _ ↦ isOpen_interior) ?_ ?_
  · intro n
    apply ne_empty_iff_nonempty.mp
    intro he
    have hc := SubmaximalSpace.iff_empty_interior.mp h _ he
    have hx : x ∈ (S n)ᶜ := fun h ↦ h.2 rfl
    have hin : Function.Injective (Nat.pair n) := fun _ _ e ↦ (Nat.pair_eq_pair.mp e).2
    have hp : Tendsto (Nat.pair n) atTop atTop := by
      simpa only [Nat.cofinite_eq_atTop] using hin.tendsto_cofinite
    have hg : Tendsto (g n) atTop (𝓝 x) := ht.comp hp
    have hne : ∀ᶠ k in atTop, g n k ≠ x := by
      rw [← Nat.cofinite_eq_atTop]
      exact (hi.comp hin).tendsto_cofinite.eventually (eventually_cofinite_ne x)
    obtain ⟨k, hm, hn⟩ := ((hg.eventually (hc.isOpen_compl.mem_nhds hx)).and hne).exists
    exact hm ⟨mem_range_self k, hn⟩
  · intro i j hij
    refine disjoint_left.mpr fun y hy hy' ↦ ?_
    obtain ⟨k, hk⟩ := (interior_subset hy).1
    obtain ⟨l, hl⟩ := (interior_subset hy').1
    exact hij (Nat.pair_eq_pair.mp (hi (hk.trans hl.symm))).1

/-- The W-space game implies the strongest α-property. -/
theorem NodecSpace.alpha_one [NoInfiniteDiscreteSubspace X] (h : NodecSpace X) :
    Alpha.Space .one X :=
  @WSpace.alpha X _ h.wSpace

end TopologyByExample
