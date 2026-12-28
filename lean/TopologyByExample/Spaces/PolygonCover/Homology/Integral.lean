/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Loops.Deck
public import TopologyByExample.Spaces.PolygonCover.Homology.Spectrum
public import TopologyByExample.Spaces.PolygonCover.Manifold
import TopologyByExample.Theorems.HomologyRank

/-!
# Torsion in integral degree one

The deck group is a nontrivial abelian quotient of the fundamental
group. A torsion-free first homology group would be free of rank zero,
contradicting this quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

open CWComplexes

attribute [local instance] connected cw

/-- The sign group, written in the opposite order of multiplication
to match the convention for fundamental groups. -/
theorem first_quotient : ∃ f : Multiplicative (SingularHomology ℤ Space 1) →* (↥group)ᵐᵒᵖ,
    Function.Surjective f := by
  have : PathConnectedSpace Full := CubeManifold.pathConnected
  exact quotient_firstHomology (covering.fundamentalGroupToMulOpposite_surjective start)

/-- There is nonzero torsion in degree one. -/
theorem torsion : ∃ a : SingularHomology ℤ Space 1,
    a ≠ 0 ∧ ∃ n : ℕ, n ≠ 0 ∧ n • a = 0 := by
  by_contra! h
  have := (cw_compact_finitelyGeneratedHomology (X := Space)).fg 1
  have b := integralHomology_basis_of_torsionFree (X := Space) 0
    (fun x k hk he ↦ by_contra fun hx ↦ h x hx k hk he)
  have := rational_one
  rw [Module.finrank_zero_of_subsingleton] at b
  have hs : Subsingleton (SingularHomology ℤ Space 1) := b.some.equivFun.injective.subsingleton
  obtain ⟨f, hf⟩ := first_quotient
  let g : group := ⟨flips (word 2), flips_mem _ (colour_word 2)⟩
  have h₁ : MulOpposite.op g = 1 := hf.subsingleton.elim _ _
  have hg : bits g.val = 0 := congrArg (fun u : (↥group)ᵐᵒᵖ ↦ bits u.unop.val) h₁
  change bits (flips (word 2)) = _ at hg
  rw [bits_flips] at hg
  exact (show word 2 2 ≠ 0 by decide) (congrFun hg 2)

theorem not_trivialFirst : ¬TrivialFirstHomologySpace Space := by
  obtain ⟨a, ha, -⟩ := torsion
  exact fun h ↦ ha (h.out.elim a 0)

theorem not_torsionFree : ¬TorsionFreeHomologySpace Space := by
  obtain ⟨a, ha, n, hn, hna⟩ := torsion
  exact fun h ↦ ha (h.out 1 a n hn hna)

end TopologyByExample.PolygonCover
