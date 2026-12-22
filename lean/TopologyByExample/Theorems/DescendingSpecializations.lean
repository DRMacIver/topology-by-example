/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.MetaLindelofPoints
import Mathlib.Tactic.TypeStar

/-!
# Closed specialisations from countably compact point closures

Without a closed point, a nonempty closed subset of a T₀ space contains
a sequence of points whose singleton closures decrease strictly. Any cluster
point belongs to every one of those closures, so the sequence converges to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T0Space X]

/-- If there are no injective convergent sequences, each nonempty closed
countably compact set contains a closed point. -/
theorem closedPoint_of_countablyCompact_noSequence (h : ¬ HasNontrivialConvergentSequence X)
    {K : Set X} (hc : IsClosed K) (hk : IsCountablyCompact K) (hne : K.Nonempty) :
    ∃ p, IsClosed ({p} : Set X) ∧ p ∈ K := by
  by_contra hn
  have step (p : K) : ∃ q : K, closure ({q.val} : Set X) ⊂ closure {p.val} := by
    have hp : ¬ closure ({p.val} : Set X) ⊆ {p.val} :=
      fun hs ↦ hn ⟨p.val, isClosed_of_closure_subset hs, p.property⟩
    obtain ⟨q, hq, hne⟩ := not_subset.mp hp
    have hpq := specializes_iff_mem_closure.mpr hq
    refine ⟨⟨q, hpq.mem_closed hc p.property⟩, hpq.closure_subset, fun hs ↦ ?_⟩
    exact hne ((specializes_iff_closure_subset.mpr hs).antisymm hpq).eq
  choose f hf using step
  obtain ⟨x, hx⟩ := hne
  let u : ℕ → K := Nat.rec ⟨x, hx⟩ fun _ p ↦ f p
  let v (n : ℕ) : X := (u n).val
  have hanti : StrictAnti fun n ↦ closure ({v n} : Set X) :=
    strictAnti_nat_of_succ_lt fun n ↦ hf (u n)
  have hi : Function.Injective v := fun _ _ he ↦
    hanti.injective (congrArg (fun y : X ↦ closure ({y} : Set X)) he)
  obtain ⟨p, _, hp⟩ := hk.seq_clusterPt v (.of_forall fun n ↦ (u n).property)
  refine h ⟨v, p, hi, tendsto_nhds.mpr fun U ho hu ↦ Eventually.of_forall fun n ↦ ?_⟩
  apply Specializes.mem_open _ ho hu
  apply specializes_iff_mem_closure.mpr
  exact isClosed_closure.mem_of_mapClusterPt hp ((eventually_ge_atTop n).mono fun m hm ↦
    hanti.antitone hm (subset_closure (mem_singleton (v m))))

/-- Countable metacompactness supplies countably compact point closures. -/
theorem closedPoint_of_countablyMetacompact_noSequence [CountablyMetacompactSpace X]
    (h : ¬ HasNontrivialConvergentSequence X) (x : X) :
    ∃ p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X) :=
  closedPoint_of_countablyCompact_noSequence h isClosed_closure
    (isCountablyCompact_closure_singleton_of_countablyMetacompact x)
    ⟨x, subset_closure (mem_singleton x)⟩

/-- Nonempty countably metacompact T₀ spaces without injective convergent
sequences have a closed point. -/
theorem hasClosedPoint_of_countablyMetacompact_noSequence [CountablyMetacompactSpace X]
    (h : ¬ HasNontrivialConvergentSequence X) (hne : ¬ IsEmpty X) : HasClosedPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨p, hp, -⟩ := closedPoint_of_countablyMetacompact_noSequence h x
  exact ⟨p, hp⟩

/-- A countable cover without a finite subcover would yield an infinite
closed discrete set of closed points. -/
theorem countablyCompact_of_countablyMetacompact_noSequence [CountablyMetacompactSpace X]
    (h : ¬ HasNontrivialConvergentSequence X)
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints finite_empty (fun x ↦ by
    obtain ⟨p, hp, hx⟩ := closedPoint_of_countablyMetacompact_noSequence h x
    exact ⟨p, hx, Or.inl hp⟩) hl

end TopologyByExample
