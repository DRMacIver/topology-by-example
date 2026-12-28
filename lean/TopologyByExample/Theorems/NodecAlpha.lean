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
import all TopologyByExample.Theorems.AlphaProperties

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

/-- A common open neighbourhood modulo finite sets suffices for α₁. -/
private theorem alpha_one_of_minimal (h : ∀ x : X,
    ∃ W ∈ 𝓝 x, ∀ V ∈ 𝓝 x, (W \ V).Finite) : Alpha.Space .one X := by
  constructor
  intro x s hs _
  obtain ⟨W, hw, hm⟩ := h x
  let A := (⋃ n, s n) ∩ W
  have ha (n : ℕ) : (s n \ A).Finite :=
    ((hs n).2.2 _ hw).subset fun _ hy ↦ ⟨hy.1, fun h ↦ hy.2 ⟨mem_iUnion.mpr ⟨n, hy.1⟩, h⟩⟩
  refine ⟨A, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    ?_, fun V hv ↦ (hm V hv).subset (sdiff_subset_sdiff_left inter_subset_right), ha⟩
  refine ((hs 0).2.1.sdiff (ha 0)).mono ?_
  intro y hy
  by_contra hn
  exact hy.2 ⟨hy.1, hn⟩

/-- In a nodec space with finite discrete subsets only, the common regular open
neighbourhood of a point is contained modulo a finite set in every neighbourhood. -/
theorem NodecSpace.alpha_one [hf : NoInfiniteDiscreteSubspace X] (h : NodecSpace X) :
    Alpha.Space .one X := by
  have : CountablyManyRegularOpenSets X := NoInfiniteDiscreteSubspace.regularOpens
  apply alpha_one_of_minimal
  intro x
  let R := {U : Set X | IsRegularOpen U ∧ x ∈ U}
  have hr : R.Finite := CountablyManyRegularOpenSets.finite.subset fun _ h ↦ h.1
  have ho : IsOpen (⋂₀ R) := hr.isOpen_sInter fun _ h ↦ h.1.isOpen
  refine ⟨_, ho.mem_nhds (mem_sInter.mpr fun _ h ↦ h.2), fun V hv ↦ ?_⟩
  obtain ⟨U, hs, hu, hx⟩ := mem_nhds_iff.mp hv
  have hn : IsNowhereDense (frontier U) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hu.isClosed_compl)
  have hm : interior (closure U) ∈ R :=
    ⟨isRegularOpen_interior_closure _, interior_maximal subset_closure hu hx⟩
  refine (hf.out _ (NodecSpace.iff_discrete.mp h _ hn)).subset fun y hy ↦ ?_
  rw [hu.frontier_eq]
  exact ⟨interior_subset (mem_sInter.mp hy.1 _ hm), fun h ↦ hy.2 (hs h)⟩

end TopologyByExample
