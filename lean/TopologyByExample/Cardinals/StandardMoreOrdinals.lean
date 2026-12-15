/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Cardinals.StandardLoopCube
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ordinal sums, extensions and pairs of chains

The doubled endpoint of the closed ordinal has two open charts.
The Scott space of two ordinal chains with a common top has two
dense chains, neither of which contains a countable subset with
the top in its closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace OnePoint

namespace TopologyByExample.Cardinals.Standard

theorem mk_twoLeftRays : #(LeftRay ⊕ LeftRay) = ℵ₁ := by
  change #(OmegaOne ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, mk_omegaOne, add_eq_self aleph0_lt_aleph_one.le]

theorem mk_reverseNatOrdinal : #ReverseNatExtensionOmegaOne = ℵ₁ := by
  change #(OmegaOne ⊕ ℕ) = _
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, mk_nat, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left aleph0_lt_aleph_one.le]

open WithOrigins

theorem weight_doubledEndpoint : weight OmegaOnePlusOneDoubledEndpoint ≤ ℵ₁ := by
  refine weight_le_of_open_cover aleph0_lt_aleph_one.le
    (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
    (fun i : Bool ↦ range (chart i : OnePoint OmegaOne → OmegaOnePlusOneDoubledEndpoint))
    isOpen_range_chart (iUnion_eq_univ_iff.mp iUnion_range_chart) fun i ↦ ?_
  rw [← weight_homeomorph (isOpenEmbedding_chart i).isEmbedding.toHomeomorph]
  exact weight_omegaOnePlusOne

theorem piCharacter_doubledEndpoint : ℵ₁ ≤ piCharacter OmegaOnePlusOneDoubledEndpoint :=
  piCharacter_omegaOnePlusOne.trans (piCharacter_le_openEmbedding (isOpenEmbedding_chart false))

open TwoOmegaOneTopScottSpace

theorem mk_twoScott : #TwoOmegaOneTopScottSpace = ℵ₁ := by
  let e : TwoOmegaOneTopScottSpace ≃ (OmegaOne × Bool) ⊕ Unit :=
    ⟨fun p ↦ p.val, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have h : #(OmegaOne × Bool) = ℵ₁ := by
    rw [mk_prod, lift_id, lift_id, mk_omegaOne]
    exact mul_eq_left aleph0_lt_aleph_one.le (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
      (mk_ne_zero_iff.mpr inferInstance)
  rw [mk_congr e, mk_sum, lift_id, lift_id, h, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left (mk_le_aleph0.trans aleph0_lt_aleph_one.le)]

theorem weight_twoScott : weight TwoOmegaOneTopScottSpace ≤ ℵ₁ := by
  let A := {U : Set TwoOmegaOneTopScottSpace | IsOpen U ∧ U.Nonempty}
  have hs : A ⊆ range (fun p : OmegaOne × OmegaOne ↦ basicOpen p.1 p.2) := by
    rintro U ⟨hu, hn⟩
    obtain h | ⟨a, b, _, _, rfl⟩ := TwoOmegaOneTopScottSpace.isOpen_iff.mp hu
    · exact (hn.ne_empty h).elim
    exact ⟨(a, b), rfl⟩
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨A, isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1)
    (fun x U hx hu ↦ ⟨U, ⟨hu, x, hx⟩, hx, Subset.rfl⟩),
    (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)⟩
  rw [mk_prod, lift_id, mk_omegaOne, mul_eq_self aleph0_lt_aleph_one.le]

theorem piCharacter_twoScott : ℵ₁ ≤ piCharacter TwoOmegaOneTopScottSpace := by
  let f (a : OmegaOne) : TwoOmegaOneTopScottSpace := ⟨.inl (a, false)⟩
  have hd : DenseRange f := by
    intro x
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain h | ⟨a, b, _, _, rfl⟩ := TwoOmegaOneTopScottSpace.isOpen_iff.mp hu
    · exact (Set.notMem_empty x (h ▸ hx)).elim
    exact ⟨f a, show a ≤ a from le_rfl, mem_range_self a⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd ⟨.inr ()⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (le_aleph0_iff_set_countable.mp (hs.trans hc))
  have ho : IsOpen (basicOpen (Order.succ a) ⊥) :=
    TwoOmegaOneTopScottSpace.isOpen_iff.mpr (Or.inr
      ⟨_, _, Or.inr ⟨a, rfl⟩, Or.inl rfl, rfl⟩)
  obtain ⟨_, hv, b, hb, rfl⟩ := mem_closure_iff.mp hx _ ho trivial
  exact (Order.lt_succ a).not_ge ((show Order.succ a ≤ b from hv).trans (ha hb))

assert_standard_axioms mk_twoLeftRays
assert_standard_axioms mk_reverseNatOrdinal
assert_standard_axioms weight_doubledEndpoint
assert_standard_axioms piCharacter_doubledEndpoint
assert_standard_axioms weight_twoScott
assert_standard_axioms piCharacter_twoScott

end TopologyByExample.Cardinals.Standard
