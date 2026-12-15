/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Spaces.ScaleDcpo
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
import all TopologyByExample.Spaces.ScaleDcpo
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cardinalities of two second-countable scale spaces

The Scott space has countable stages indexed by a set of size 𝔡.
The metric example consists of the finite modifications of an
eventually increasing scale of length ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics ScaleDcpo in
theorem scaleDcpo_size : #ScaleDcpo = dominatingNumber := by
  have hi : #DominatingIndex = dominatingNumber := cardinal_dominatingIndex
  refine le_antisymm ?_ ?_
  · let f (p : DominatingIndex × ℕ) := point p.1 p.2
    have hs : Function.Surjective f := by
      intro x
      obtain ⟨a, n, he⟩ := x.mem
      exact ⟨(a, n), eq_of_val he.symm⟩
    refine (mk_le_of_surjective hs).trans_eq ?_
    rw [mk_prod, lift_id, lift_id, hi, mk_nat, mul_aleph0_eq aleph0_lt_dominatingNumber.le]
  have h : Function.Injective (fun a ↦ point a 0) := by
    intro a b hab
    have he : pt a 0 = pt b 0 := congrArg ScaleDcpo.val hab
    exact (ScaleDcpo.rank he.le).antisymm (ScaleDcpo.rank he.ge)
  exact hi.symm.trans_le (mk_le_of_injective h)

open OpenProblems.Solutions.TbeOp1778 in
theorem fitzpatrickZhou_size :
    #OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = ℵ₁ := by
  change #Carrier = ℵ₁
  refine le_antisymm ?_ ?_
  · have he : Carrier = ⋃ a, tailClass (scale a) := by
      ext x
      simp [Carrier, tailClass]
    rw [he]
    have hk := aleph0_lt_aleph_one.le
    exact (mk_iUnion_le _).trans ((mul_le_mul' mk_omegaOne.le
      (ciSup_le' fun a ↦ le_aleph0_iff_set_countable.mpr (countable_tailClass (scale a)))).trans_eq
        (mul_aleph0_eq hk))
  have := uncountable_carrier
  exact aleph_one_le_iff.mpr (lt_of_not_ge fun h ↦
    not_countable (le_aleph0_iff_set_countable.mp h).to_subtype)

assert_standard_axioms scaleDcpo_size
assert_standard_axioms fitzpatrickZhou_size

end TopologyByExample.Cardinals.Standard
