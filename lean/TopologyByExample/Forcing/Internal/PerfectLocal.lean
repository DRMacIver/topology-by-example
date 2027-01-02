/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Regularity
public import TopologyByExample.Forcing.Internal.PerfectSequential
public import TopologyByExample.Forcing.Internal.Frechet

/-!
# Countable local bases from perfect normality

Only countable choice is needed. Shrink the countably many neighbourhoods
defining the closure of a singleton. A sequence missing a proposed
neighbourhood while meeting longer and longer finite intersections would
have a cluster point in that closure. This also treats spaces which are
not T₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [ModelOf CountableChoiceIn M] {S : Space M}

/-- A countable family whose closures cut out the point closure suffices
in a countably compact space. -/
theorem CountablyCompact.local_base (hc : CountablyCompact M S.carrier S.opens)
    {x B : ZFSet.{u}} (hx : x ∈ S.carrier)
    (hb : B ∈ powersetIn M S.opens) (hbc : IsCountableIn M B) (hxB : ∀ V ∈ B, x ∈ V)
    (cut : ∀ y ∈ S.carrier, (∀ V ∈ B, Adherent S.opens V y) →
      ∀ U ∈ S.opens, x ∈ U → y ∈ U) :
    ∃ F ∈ powersetIn M S.opens, IsCountableIn M F ∧ (∀ W ∈ F, x ∈ W) ∧
      ∀ U ∈ S.opens, x ∈ U → ∃ W ∈ F, W ⊆ U := by
  obtain ⟨e, he, hi⟩ := hbc
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hb
  have hw : ZFSet.omega ∈ M := omega_mem
  have pick : ∀ n ∈ ZFSet.omega, ∃ W ∈ S.opens, x ∈ W ∧
      ∀ y ∈ W, ∀ V ∈ B, apply e V ∈ n → y ∈ V := by
    intro n hn
    have hf := finite_of_mem_finSubsetsIn hm (finite_initial hm he hi hn)
    obtain ⟨W, hv, hxw, h⟩ := S.topology.finite_refine hx hf (P := fun V y ↦ y ∈ V)
      fun _ hv ↦ ⟨_, hs (ZFSet.mem_sep.mp hv).1, hxB _ (ZFSet.mem_sep.mp hv).1, fun _ h ↦ h⟩
    exact ⟨W, hv, hxw, fun _ hy V hv hV ↦ h _ hy _ (ZFSet.mem_sep.mpr ⟨hv, hV⟩)⟩
  obtain ⟨b, he'⟩ := Map.selectCountable hw isCountableIn_omega S.opens_mem pick
  refine ⟨_, (mem_powersetIn S.opens_mem).mpr ⟨b.ran_mem, b.ran_subset⟩,
    b.countable_ran hw isCountableIn_omega, fun W hW ↦ ?_, fun U hu hxu ↦ ?_⟩
  · obtain ⟨n, hn, rfl⟩ := b.mem_ran.mp hW
    exact (he' n hn).1
  by_contra hn
  have bad : ∀ n ∈ ZFSet.omega, ∃ y ∈ S.carrier, y ∈ apply b.graph n ∧ y ∉ U := by
    intro n hn'
    by_contra! h
    exact hn ⟨_, b.mem_ran.mpr ⟨n, hn', rfl⟩, fun y hy ↦ h y (S.topology.subset (b.maps hn') hy) hy⟩
  obtain ⟨f, hf⟩ := Map.selectCountable hw isCountableIn_omega S.carrier_mem bad
  obtain ⟨y, hy, had⟩ := hc.hasClusters ⟨f.graph, f.mem, f.func⟩
  have hyu : y ∈ U := by
    refine cut _ hy (fun V hv W hW hyW ↦ ?_) _ hu hxu
    obtain ⟨n, hn, hk, hw⟩ := had W hW hyW _ (apply_mem_codomain hi.1 hv)
    exact ⟨_, (he' n hn).2 _ (hf n hn).1 V hv hk, hw⟩
  obtain ⟨n, hn, _, hu'⟩ := had U hu hyu _ ZFSet.omega_zero
  exact (hf n hn).2 hu'

/-- This conclusion needs no point separation hypothesis. -/
theorem PerfectlyNormal.firstCountable (h : PerfectlyNormal M S.carrier S.opens)
    (hc : CountablyCompact M S.carrier S.opens) : FirstCountable M S.carrier S.opens := by
  intro x hx
  let A := (S.one hx).closure
  have hxa : x ∈ A.val := (S.one hx).subset_closure (Space.mem_one hx)
  obtain ⟨B, hb, hbc, he⟩ := h.2 A.val A.mem_power (S.one hx).isClosed_closure
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hb
  have pick : ∀ U ∈ B, ∃ V ∈ S.opens, x ∈ V ∧
      ∀ y ∈ S.carrier, Adherent S.opens V y → y ∈ U := by
    intro U hu
    obtain ⟨V, hv, hv', k⟩ := h.1.shrink_closed (S.one hx).isClosed_closure (hs hu)
      fun _ hy ↦ (he _ (A.subset hy)).mp hy _ hu
    exact ⟨V, hv, hv' hxa, k⟩
  obtain ⟨g, hg⟩ := Map.selectCountable hm hbc S.opens_mem pick
  refine hc.local_base hx ((mem_powersetIn S.opens_mem).mpr ⟨g.ran_mem, g.ran_subset⟩)
    (g.countable_ran hm hbc) ?_ ?_
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := g.mem_ran.mp hv
    exact (hg U hu).1
  · intro y hy had U hu hxu
    exact h.closure_singleton hx hu hxu ((he _ hy).mpr fun W hw ↦
      (hg W hw).2 _ hy (had _ (g.mem_ran.mpr ⟨W, hw, rfl⟩)))

end TopologyByExample.Forcing.Internal
