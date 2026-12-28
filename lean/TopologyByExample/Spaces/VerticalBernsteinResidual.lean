/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinProjection
public import TopologyByExample.Spaces.CDHBernsteinBaire

/-!
# Dense traces on generic fibres

A countable base tests the simultaneous density of open sets inside each fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

variable {X : Set V} {S : Set ℂ}

theorem residual_test (h : Bernstein X) {O T : Set (sectionSet X S)}
    (ho : IsOpen O) (hd : Dense O) (ht : IsOpen T) :
    ∀ᶠ z in residual S, z ∈ project '' T → z ∈ project '' (T ∩ O) := by
  have he : Dense ((closure (project '' T))ᶜ ∪ project '' (T ∩ O)) := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    by_cases hx : (U ∩ project '' T).Nonempty
    · obtain ⟨_, hz, x, hx, rfl⟩ := hx
      obtain ⟨y, ⟨hy, hh⟩, hm⟩ := hd.inter_open_nonempty _
        (ht.inter (hu.preimage continuous_project)) ⟨x, hx, hz⟩
      exact ⟨_, hh, .inr ⟨y, ⟨hy, hm⟩, rfl⟩⟩
    · obtain ⟨z, hz⟩ := hn
      exact ⟨z, hz, .inl fun h ↦ hx ((mem_closure_iff.mp h) U hu hz)⟩
  have hf := residual_of_dense_open
    (isClosed_closure.isOpen_compl.union (open_project h _ (ht.inter ho))) he
  exact (eventually_mem_set.mpr hf).mono fun _ hz ha ↦
    hz.resolve_left (fun hc ↦ hc (subset_closure ha))

theorem residual_dense (h : Bernstein X) {O : Set (sectionSet X S)}
    (ho : IsOpen O) (hd : Dense O) :
    ∀ᶠ z in residual S, Dense (into z ⁻¹' O) := by
  have hb := isBasis_countableBasis (sectionSet X S)
  have := (countable_countableBasis (sectionSet X S)).to_subtype
  have hf : ∀ᶠ z in residual S, ∀ T : countableBasis (sectionSet X S),
      z ∈ project '' T.val → z ∈ project '' (T.val ∩ O) :=
    eventually_countable_forall.mpr fun T ↦ residual_test h ho hd (hb.isOpen T.property)
  refine hf.mono fun z hz ↦ dense_iff_inter_open.mpr ?_
  rintro U hu ⟨v, hv⟩
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  have hw' : IsOpen {y : sectionSet X S | y.val.2 ∈ W} :=
    hw.preimage continuous_subtypeVal.snd
  obtain ⟨T, ht, hm, hs⟩ := hb.exists_subset_of_mem_open (a := into z v) hv hw'
  obtain ⟨x, ⟨hx, ho'⟩, hx'⟩ := hz ⟨T, ht⟩ ⟨into z v, hm, rfl⟩
  obtain ⟨u, rfl⟩ := in_fibre x hx'
  exact ⟨u, hs hx, ho'⟩

end TopologyByExample.VerticalBernstein
