/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CountableClosed
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# Compactness and closure when countable sets are closed

No countable set has an accumulation point. In particular any infinite
open set contains a countably infinite closed discrete subset D. The
open sets meeting D in at most one point cover the space, yet no finite
subfamily covers D. Thus no infinite open set is way below the whole space.

If no point is isolated, the complement of a singleton is a nonclosed
set whose countable subsets are all closed. This rules out countable
tightness and sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosed

variable {X : Type*} [TopologicalSpace X] (hc : ∀ A : Set X, A.Countable → IsClosed A)

include hc

section Infinite

variable [Infinite X]

/-- A countably infinite set has no accumulation point. -/
theorem notLimitPointCompact : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨D, _, hd, hi⟩ := (infinite_univ (α := X)).exists_subset_countable_infinite
  obtain ⟨x, hx⟩ := h D hi
  have ho := (hc (D \ {x}) (hd.mono sdiff_subset)).isOpen_compl
  obtain ⟨y, ⟨hy, hyD⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds (fun hh ↦ hh.2 rfl))
  exact hy ⟨hyD, hne⟩

/-- Countable compactness would give an accumulation point to every infinite set. -/
theorem notCountablyCompact : ¬CountablyCompactSpace X := by
  intro h
  refine notLimitPointCompact hc fun s hs ↦ ?_
  obtain ⟨x, _, hx⟩ := h.isCountablyCompact_univ.exists_accPt_of_infinite (subset_univ s) hs
  exact ⟨x, hx⟩

/-- Sequential compactness implies countable compactness. -/
theorem notSeqCompact : ¬SeqCompactSpace X :=
  fun _ ↦ notCountablyCompact hc inferInstance

end Infinite

variable [Nonempty X] (hd : ∀ x : X, ¬IsOpen ({x} : Set X))

include hd

/-- A compact neighbourhood would be finite and isolate its centre. -/
theorem notWeaklyLocallyCompact : ¬WeaklyLocallyCompactSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  have : T1Space X := ⟨fun x ↦ hc _ (countable_singleton x)⟩
  exact hd x (isOpen_singleton_of_finite_mem_nhds x hx ((anticompact hc).finite_of_isCompact _ hk))

/-- In particular no basis of relatively compact neighbourhoods exists. -/
theorem notLocallyRelativelyCompact : ¬LocallyRelativelyCompactSpace X := by
  intro h
  apply notWeaklyLocallyCompact hc hd
  constructor
  intro x
  obtain ⟨K, hx, _, hk⟩ := locallyRelativelyCompactSpace_iff_closed.mp h x
  exact ⟨K, hk, hx⟩

/-- No nonempty open set can be way below the whole space. -/
theorem notCoreCompact : ¬CoreCompactSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨V, ho, hx, hw⟩ := h.exists_wayBelowOpen univ isOpen_univ x trivial
  have : T1Space X := ⟨fun x ↦ hc _ (countable_singleton x)⟩
  have hi : V.Infinite :=
    fun hv ↦ hd x (isOpen_singleton_of_finite_mem_nhds x (ho.mem_nhds hx) hv)
  obtain ⟨D, hs, hd, hinf⟩ := hi.exists_subset_countable_infinite
  let C := {U : Set X | IsOpen U ∧ (U ∩ D).Subsingleton}
  have hcov : univ ⊆ ⋃₀ C := by
    intro y _
    refine mem_sUnion.mpr ⟨(D \ {y})ᶜ, ⟨(hc _ (hd.mono sdiff_subset)).isOpen_compl, ?_⟩,
      fun hy ↦ hy.2 rfl⟩
    exact subsingleton_of_forall_eq y fun z hz ↦
      by_contra fun hn ↦ hz.1 ⟨hz.2, hn⟩
  obtain ⟨F, hf, hfin, hsub⟩ := hw.2 C (fun _ hu ↦ hu.1) hcov
  apply hinf
  apply (hfin.biUnion (t := fun U ↦ U ∩ D) fun U hu ↦ (hf hu).2.finite).subset
  intro z hz
  obtain ⟨U, hu, hzU⟩ := mem_sUnion.mp (hsub (hs hz))
  exact mem_iUnion₂.mpr ⟨U, hu, hzU, hz⟩

/-- Countable tightness would make every set closed. -/
theorem notCountablyTight : ¬CountablyTightSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply hd x
  apply isClosed_compl_iff.mp
  apply isClosed_of_closure_subset
  intro y hy
  obtain ⟨C, hs, hC, hyC⟩ := h.out _ y hy
  rw [(hc C hC).closure_eq] at hyC
  exact hs hyC

/-- The complement of a singleton is sequentially closed but not closed. -/
theorem notSequential : ¬SequentialSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply hd x
  apply isClosed_compl_iff.mp
  apply IsSeqClosed.isClosed
  intro u y hu hy
  obtain ⟨n, hn⟩ := ((sequentiallyDiscrete hc).eventually_eq_of_tendsto u y hy).exists
  exact hn ▸ hu n

/-- The Fréchet–Urysohn property implies sequentiality. -/
theorem notFrechet : ¬FrechetUrysohnSpace X :=
  fun _ ↦ notSequential hc hd inferInstance

end TopologyByExample.CountableClosed
