/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Density
public import TopologyByExample.Forcing.Boolean.Quotient.Witness

/-!
# Generic filters of a quotient

A generic filter for the large poset meets every dense set in the
intermediate extension. To see this, read the dense set by a relation.
Below each member of the large generic one can find a ground witness
for a label. A witness belonging to the generic gives the desired hit.

Thus the generic filters of the quotient are exactly the large generic
filters with the prescribed pullback. Every surviving condition occurs
in at least one such filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G H : Set ZFSet.{u}}

theorem subset_quotient (hH : IsGeneric Q H) :
    H ⊆ (i.quotient (i.preimage_isGeneric hH)).P :=
  fun _ hq ↦ (i.mem_quotient _).mpr
    ⟨hH.subset hq, fun _ hp ↦ hH.toIsFilter.compat hp.2 hq⟩

theorem quotient_isGeneric (hH : IsGeneric Q H) :
    IsGeneric (i.quotient (i.preimage_isGeneric hH)) H where
  subset := i.subset_quotient hH
  one_mem := hH.one_mem
  upward := fun _ _ hp hq hpq ↦ hH.upward hp ((i.mem_quotient _).mp hq).1
    ((i.quotient_le_iff _).mp hpq).2
  directed := by
    intro p q hp hq
    obtain ⟨r, hr, hrp, hrq⟩ := hH.directed hp hq
    exact ⟨r, hr, (i.quotient_le_iff _).mpr ⟨i.subset_quotient hH hr, hrp⟩,
      (i.quotient_le_iff _).mpr ⟨i.subset_quotient hH hr, hrq⟩⟩
  meets_dense := by
    intro D hD hd
    have hG := i.preimage_isGeneric hH
    obtain ⟨R, hR, he⟩ := ForcingPoset.exists_readRelation hG Q.P_mem hD
    have hF : Definable1 M.carrier (fun r ↦ ∃ x ∈ Q.P, i.Witnesses R x r) :=
      (Delta0Pred.bex_const trans Q.P_mem (i.delta0_witnesses hR 0 1)).toDefinable
    obtain ⟨r, hr, x, -, hw⟩ := hH.meets_of_refinements hF fun q hq ↦ by
      obtain ⟨x, hx, hxq⟩ := hd q (i.subset_quotient hH hq)
      have hxQ := ((i.mem_quotient hG).mp hxq.mem_left).1
      have ht : x ∈ P.readRelation (i.preimage H) Q.P R := he.symm ▸ ZFSet.mem_inter.mpr ⟨hxQ, hx⟩
      obtain ⟨r, hr, -, hw⟩ := i.exists_witness_below hG hG.one_mem hxq.mem_left ht
      exact ⟨r, hr, hw.1.trans ((i.quotient_le_iff hG).mp hxq).2, x, hxQ, hw⟩
    have hx := hw.read hG (i.subset_quotient hH hr)
    rw [he] at hx
    exact ⟨x, hH.upward hr hw.1.mem_right hw.1, (ZFSet.mem_inter.mp hx).2⟩

variable (hG : IsGeneric P G)

/-- The actual filter of the second step is also the filter of the full forcing. -/
theorem quotient_generic_iff :
    IsGeneric (i.quotient hG) H ↔ IsGeneric Q H ∧ i.preimage H = G := by
  refine ⟨fun h ↦ ⟨i.generic_of_quotient hG h, i.preimage_of_quotient hG h⟩, ?_⟩
  rintro ⟨hH, rfl⟩
  exact i.quotient_isGeneric hH

/-- An equivalence with the fibre of pullback, leaving the filter unchanged. -/
def quotientEquiv :
    {H : Set ZFSet.{u} // IsGeneric (i.quotient hG) H} ≃
      {H : Set ZFSet.{u} // IsGeneric Q H ∧ i.preimage H = G} where
  toFun H := ⟨H.val, (i.quotient_generic_iff hG).mp H.property⟩
  invFun H := ⟨H.val, (i.quotient_generic_iff hG).mpr H.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem mem_quotient_iff_exists {q : ZFSet.{u}} :
    q ∈ (i.quotient hG).P ↔ ∃ H : Set ZFSet.{u}, IsGeneric Q H ∧ i.preimage H = G ∧ q ∈ H := by
  constructor
  · intro hq
    obtain ⟨H, hH, hqH⟩ := exists_generic (M.extend P hG) (i.quotient hG) hq
    exact ⟨H, i.generic_of_quotient hG hH, i.preimage_of_quotient hG hH, hqH⟩
  · rintro ⟨H, hH, he, hqH⟩
    exact ((i.quotient_generic_iff hG).mpr ⟨hH, he⟩).subset hqH

include hG in
theorem exists_generic_over : ∃ H : Set ZFSet.{u}, IsGeneric Q H ∧ i.preimage H = G := by
  obtain ⟨H, hH, he, -⟩ := (i.mem_quotient_iff_exists hG).mp (i.quotient hG).one_mem_P
  exact ⟨H, hH, he⟩

end TopologyByExample.Forcing.CompleteEmbedding
