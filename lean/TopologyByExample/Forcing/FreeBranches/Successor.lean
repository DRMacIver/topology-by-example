/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Embeds
public import TopologyByExample.Forcing.FreeBranches.Requirement
import TopologyByExample.Forcing.FreeBranches.RowTests
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreeBranches.Filter
import TopologyByExample.Forcing.Proper.Closed

/-!
# Free sets from a single thin relation

Forcing with finite free sets of the common relation adds an unbounded free set for each
embedded relation. Pull back the generic union along the partial map. To show that this preimage
is unbounded, choose a new graph entry above the bound on all current promises.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FreePoset ProperIteration ProperPreservation

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U : ZFSet.{u}}
variable {R c : ZFSet.{u}}

private noncomputable def order (hr : R ∈ V)
    (hs : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V))
    (h : IsCopy (freeParts V U) (promises V U) R (aleph1In V) c) : ForcingPoset V where
  P := aleph1In V
  le := R
  one := ∅
  P_mem := aleph1In_mem
  le_mem := hr
  one_mem := empty_mem _
  one_mem_P := omega_subset_aleph1In ZFSet.omega_zero
  le_subset := hs
  le_refl _ := h.refl
  le_one _ := h.le_zero
  le_trans _ _ _ h1 h2 := by
    obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (hs h1)
    exact h.trans ha hb (ZFSet.pair_mem_prod.mp (hs h2)).2 h1 h2

private theorem pic (hu : Thin V U) (hr : R ∈ V)
    (hs : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) (hc : c ∈ V)
    (h : IsCopy (freeParts V U) (promises V U) R (aleph1In V) c) :
    IsPicIn V (order hr hs h) := by
  have hccc : HasCCC V (order hr hs h) := fun _ ha hanti ↦
    h.countable_antichain hu hc ha hanti.1 hanti.2
  exact isPicIn_of_countable (isProperIn_of_hasCCC _ hccc) fun _ hp ↦
    ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hp

/-- Under CH one poset satisfying the proper isomorphism condition adds an unbounded free set
for each of the relations embedded in `U`. -/
theorem successor (N : CTM.{u}) (hc : CHIn N.carrier) {I U rows r : ZFSet.{u}}
    (hrows : rows ∈ N.carrier) (hr' : r ∈ N.carrier) (ha : Admissible N.carrier rows r)
    (hu : Thin N.carrier U) (h : ∀ S ∈ I, ∃ e ∈ N.carrier, Embeds N.carrier S e U) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ IsPicIn N.carrier Q ∧ HasTests N.carrier Q rows r ∧
      ∀ S ∈ I, ∀ G (hg : IsGeneric Q G), ∃ A ∈ (N.extend Q hg).carrier,
        A ⊆ aleph1In N.carrier ∧ (∀ γ ∈ aleph1In N.carrier, ∃ α ∈ A, γ ∈ α) ∧
          ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S := by
  obtain ⟨R, hr, hs, c, hcm, hcopy⟩ := hu.exists_isCopy hc
  refine ⟨order hr hs hcopy, rfl, pic hu hr hs hcm hcopy, ?_, ?_⟩
  · rcases ha with hdir | ⟨p, hpV, hp, rfl, rfl⟩
    · exact directedTests rfl hcopy hu hcm hrows hr' hdir
    exact intervalTests rfl hcopy hu hcm hpV hp
  intro S hS G hg
  obtain ⟨e, he, hemb⟩ := h S hS
  let H := genericSet (order hr hs hcopy) G
  have hH : H ∈ (N.extend _ hg).carrier := genericSet_mem_genericExtension _ hg.toIsFilter
  have hsub : N.carrier ⊆ (N.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine hemb.free_of_filter hsub he hu hcm hcopy hH ?_ ?_ ?_
  · exact fun _ hp ↦ hg.subset ((mem_genericSet hg.subset).mp hp)
  · intro p hp q hq
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed ((mem_genericSet hg.subset).mp hp)
      ((mem_genericSet hg.subset).mp hq)
    exact ⟨r, (mem_genericSet hg.subset).mpr hr, hrp, hrq⟩
  · intro D hD hd
    obtain ⟨p, hp, hpD⟩ := hg.meets_dense D hD fun q hq ↦ by
      obtain ⟨p, hpd, -, hpq⟩ := hd q hq
      exact ⟨p, hpd, hpq⟩
    exact ⟨p, (mem_genericSet hg.subset).mpr hp, hpD⟩

assert_standard_axioms successor

end TopologyByExample.Forcing.FreeBranches
