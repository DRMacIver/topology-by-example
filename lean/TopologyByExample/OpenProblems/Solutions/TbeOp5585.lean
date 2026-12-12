/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC

/-!
# TBE-OP-5585: the countable power of the cofinite naturals lacks the homeomorphism fixed-point
property

We disprove
`FrontierMined.PartialMatchCountablePowerCofiniteNaturalsHasHomeomorphismFixedPointProperty`.
Every bijection of `ℕ` is a homeomorphism of the cofinite topology on `ℕ`. Take a bijection
without fixed points (exchange `2k` and `2k + 1`, through `Bool × ℕ ≃ ℕ`) and apply it in every
coordinate: the result is a homeomorphism of the countable power with no fixed point. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5585

open TopologyByExample TopologyByExample.OpenProblems

/-- A bijection of `ℕ` without fixed points. -/
private def perm : ℕ ≃ ℕ :=
  Equiv.boolProdNatEquivNat.symm.trans
    ((Equiv.prodCongr (Equiv.swap true false) (Equiv.refl ℕ)).trans Equiv.boolProdNatEquivNat)

private theorem perm_ne (n : ℕ) : perm n ≠ n := by
  intro h
  have h' : (Equiv.prodCongr (Equiv.swap true false) (Equiv.refl ℕ))
      (Equiv.boolProdNatEquivNat.symm n) = Equiv.boolProdNatEquivNat.symm n := by
    apply Equiv.boolProdNatEquivNat.injective
    simpa [perm] using h
  rcases hb : (Equiv.boolProdNatEquivNat.symm n) with ⟨b, m⟩
  rw [hb] at h'
  cases b <;> simp at h'

/-- TBE-OP-5585 fails: applying a fixed-point-free bijection of `ℕ` in every coordinate gives a
homeomorphism of `ℕ → CofiniteTopology ℕ` without fixed points. -/
theorem disproved :
    ¬FrontierMined.PartialMatchCountablePowerCofiniteNaturalsHasHomeomorphismFixedPointProperty :=
    by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.piCongrRight fun _ : ℕ ↦ HomeoGroups.cofiniteHomeo perm)
  have h0 := congrFun hx 0
  simp only [Homeomorph.piCongrRight_apply, HomeoGroups.cofiniteHomeo_apply] at h0
  exact perm_ne _ (CofiniteTopology.of.injective (h0.trans (Equiv.apply_symm_apply _ _).symm))

end TopologyByExample.OpenProblems.Solutions.TbeOp5585
