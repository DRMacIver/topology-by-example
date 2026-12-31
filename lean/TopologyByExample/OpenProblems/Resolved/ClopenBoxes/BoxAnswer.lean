/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClopenBoxes.BoxPartition

/-!
# The countable box power of the rationals under CH

Each initial segment in an enumeration of the points in order type
ω₁ is countable. This is enough to obtain a disjoint open refinement
of every open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClopenBoxes

open Opit1SetTheoretic

theorem paracompact (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    VaughanBoxRatOmegaParacompact := by
  let I := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hI (a : I) : (Iio a).Countable := by
    have ha := Cardinal.mk_Iio_lt a (by rw [mk_ord_toType, Ordinal.type_toType])
    exact le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp (ha.trans_eq (mk_ord_toType _)))
  have he : #I = #(Space ℚ) := by
    change #((ℵ₁ : Cardinal.{0}).ord.ToType) = #(ℕ → ℚ)
    rw [mk_ord_toType, mk_arrow, lift_id, lift_id, mk_eq_aleph0 ℚ, mk_nat, aleph0_power_aleph0]
    exact h.symm
  obtain ⟨t⟩ := Cardinal.eq.mp he
  exact paracompact_of_enumeration t t.surjective hI

theorem normal (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    VaughanBoxRatOmegaNormal := by
  let : ParacompactSpace (Space ℚ) := paracompact h
  exact (inferInstance : NormalSpace (Space ℚ))

end TopologyByExample.OpenProblems.Resolved.ClopenBoxes
