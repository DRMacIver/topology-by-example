/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Internal.Axioms

import TopologyByExample.Forcing.Internal.Combinatorics

/-!
# Intervals avoiding countable sets of Souslin tree nodes

A countable family of nodes has bounded heights in the model. Every nonempty
interval contains an extension cone, and normality lets us extend its node
above that bound. An interval in the higher cone avoids the family.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {L E : ZFSet.{0}}

/-- The height of a node belongs to the model's first uncountable ordinal. -/
private theorem dom_mem_aleph1 (hs : IsBinarySouslinTreeIn M L) {u : ZFSet.{0}} (hu : u ∈ L) :
    dom u ∈ aleph1In M := by
  obtain ⟨α, hα, hf⟩ := hs.1 u hu
  rwa [dom_eq_of_isFunc hf]

/-- The heights of an internally countable family of tree nodes are strictly bounded. -/
private theorem bound_heights (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L) (he : E ∈ M)
    (hes : E ⊆ L) (hec : IsCountableIn M E) :
    ∃ β ∈ aleph1In M, ∀ u ∈ E, dom u ∈ β := by
  obtain ⟨f, hfM, hf, hfdom, hfval⟩ :=
    mkFuncIn_mem he (fun u hu => dom_mem (trans hl (hes hu)))
      (Delta0Pred.isDom trans nonempty 0 1).toDefinable
  have hsub : ran f ⊆ aleph1In M := by
    intro γ hγ
    obtain ⟨u, hu⟩ := mem_ran.mp hγ
    have hue : u ∈ E := hfdom ▸ mem_dom.mpr ⟨γ, hu⟩
    rw [← apply_eq_of_mem hf hu, hfval u hue]
    exact dom_mem_aleph1 hs (hes hue)
  have hsurj : HasSurjectionIn M E (ran f) := by
    refine ⟨f, hfM, hfdom ▸ hf.isFunc_dom_ran, ?_⟩
    intro γ hγ
    obtain ⟨u, hu⟩ := mem_ran.mp hγ
    exact ⟨u, hfdom ▸ mem_dom.mpr ⟨γ, hu⟩, hu⟩
  obtain ⟨β, hβ, hbnd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfM) hsub
    (isCountableIn_of_hasSurjectionIn (ran_mem hfM) he hsurj hec)
  refine ⟨β, hβ, fun u hu => hbnd (dom u) (mem_ran.mpr ⟨u, ?_⟩)⟩
  rw [← hfval u hu]
  exact pair_apply_mem hf (hfdom.symm ▸ hu)

/-- Every nonempty interval in the tree order contains a nonempty subinterval disjoint from any
internally countable set of nodes. -/
theorem tree_gap {a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}
    (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L) (ha : a ∈ L) (hb : b ∈ L) (hab : r a b)
    (tr : ∀ i ∈ L, ∀ j ∈ L, ∀ k ∈ L, r i j → r j k → r i k)
    (inside : ∀ a ∈ L, ∀ b ∈ L, r a b → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r a u ∧ r u b)
    (around : ∀ t ∈ L, ∃ a ∈ L, ∃ b ∈ L, r a b ∧ ∀ u ∈ L, r a u → r u b → t ⊆ u)
    (he : E ∈ M) (hes : E ⊆ L) (hec : IsCountableIn M E) :
    ∃ i ∈ L, ∃ j ∈ L, r a i ∧ r i j ∧ r j b ∧ ∀ u ∈ E, r i u → ¬ r u j := by
  obtain ⟨t, ht, htCone⟩ := inside a ha b hb hab
  obtain ⟨β, hβ, hβE⟩ := bound_heights hl hs he hes hec
  have htDom := dom_mem_aleph1 hs ht
  have hmax : ∃ γ ∈ aleph1In M, dom t ⊆ γ ∧ β ⊆ γ := by
    rcases (isOrdinal_aleph1In.mem htDom).subset_total (isOrdinal_aleph1In.mem hβ) with h | h
    · exact ⟨β, hβ, h, fun _ hx => hx⟩
    · exact ⟨dom t, htDom, fun _ hx => hx, h⟩
  obtain ⟨γ, hγ, htγ, hβγ⟩ := hmax
  obtain ⟨s, hsL, hsDom, hts⟩ := hs.2.2.2.2.1 t ht γ hγ htγ
  have hmiss u (hu : u ∈ E) (hsu : s ⊆ u) : False := by
    have hmem : dom u ∈ dom s := hsDom.symm ▸ hβγ (hβE u hu)
    obtain ⟨v, hv⟩ := mem_dom.mp hmem
    exact ZFSet.mem_irrefl _ (mem_dom.mpr ⟨v, hsu hv⟩)
  obtain ⟨p, hp, q, hq, hpq, hsCone⟩ := around s hsL
  obtain ⟨i, hi, hiCone⟩ := inside p hp q hq hpq
  obtain ⟨hpi, hiq⟩ := hiCone i hi (fun _ h => h)
  obtain ⟨j, hj, hjCone⟩ := inside i hi q hq hiq
  obtain ⟨hij, hjq⟩ := hjCone j hj (fun _ h => h)
  have hsi := hsCone i hi hpi hiq
  have hsj := hsCone j hj (tr p hp i hi j hj hpi hij) hjq
  refine ⟨i, hi, j, hj, (htCone i hi (hts.trans hsi)).1, hij, (htCone j hj (hts.trans hsj)).2, ?_⟩
  intro u hu hiu huj
  exact hmiss u hu (hsCone u (hes hu)
    (tr p hp i hi u (hes hu) hpi hiu) (tr u (hes hu) j hj q hq huj hjq))

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
