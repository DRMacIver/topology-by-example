/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointedThreeSphere
public import TopologyByExample.Spaces.OddThreeSphere
public import TopologyByExample.Cardinals.TwoPole
public import TopologyByExample.Theorems.PrivateProfile
import all TopologyByExample.Spaces.SheetProfile
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Finite cardinal profiles of the three-sphere models

The two-pole extension of the 26 sign triples has 28 points, and adding two leaves
over each gives 84 points with 56 isolated ones. The sum of the first 84 odd numbers
is the square of 84, and two more copies per point add 168. Only the two poles are
minimal, and at most one of them keeps a singleton fibre.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Cardinal Set

namespace TopologyByExample

open ThreeSphere (Model)

namespace Cardinals.Unfloored.Examples

/-- The two poles are the minimal points and the eight corners the maximal ones. -/
public theorem threeSphere : Profile Model 28 28 8 2 12 2 := by
  have := SignTriples.sheet_nonempty
  exact SignRanks.sheet.twoPole

private theorem leaves : Profile (PrivateExtension Model) 84 84 56 2 56 2 :=
  private_profile threeSphere

end Cardinals.Unfloored.Examples

/-- The two poles join the 26 sign triples. -/
public theorem ThreeSphere.size : #Model = 28 := by
  simpa using Cardinals.Unfloored.Examples.threeSphere.size

namespace PaintedLeaves

attribute [local instance] finiteBase
local instance : Fintype (PrivateExtension Model) := Fintype.ofFinite _

private theorem card (p : Model) (t : ℕ) :
    #(Space p t) = ((84 * (84 + 2 * t) : ℕ) : Cardinal) := by
  have hc : Fintype.card (PrivateExtension Model) = 84 := by
    exact_mod_cast (mk_fintype _).symm.trans Cardinals.Unfloored.Examples.leaves.size
  rw [Space, PaintedCopies.Space, mk_fintype, Fintype.card_sigma]
  simp only [Fintype.card_fin]
  simp only [extra]
  rw [(number p).sum_comp (fun i ↦ 2 * (i.val + t) + 1), hc,
    Fin.sum_univ_eq_sum_range (fun i ↦ 2 * (i + t) + 1)]
  have hs : ∑ i ∈ Finset.range 84, 2 * i = 6972 := by decide
  simp only [mul_add, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range,
    smul_eq_mul, hs]
  congr 1
  omega

end PaintedLeaves

/-- Odd multiplicities from 1 to 167. -/
public theorem PointedThreeSphere.size : #PointedThreeSphere.Space = 7056 := by
  simpa using PaintedLeaves.card PointedThreeSphere.origin 0

/-- Odd multiplicities from 3 to 169. -/
public theorem OddThreeSphere.size : #OddThreeSphere.Space = 7224 := by
  simpa using PaintedLeaves.card OddThreeSphere.origin 1

namespace Cardinals.Unfloored.Examples

/-- The only closed singleton gives extent one. -/
public theorem pointedThreeSphere : Profile PointedThreeSphere.Space 7056 84 56 2 56 1 := by
  have := PointedThreeSphere.finite
  have := PaintedLeaves.finiteBase (P := Model)
  refine profile_of_inducing PaintedCopies.inducing PaintedCopies.surjective
    leaves (by simpa using PointedThreeSphere.size) ?_
  obtain ⟨p, hp⟩ := PointedThreeSphere.hasClosedPoint.exists_isClosed
  have he : {x : PointedThreeSphere.Space | IsClosed ({x} : Set PointedThreeSphere.Space)} =
      {p} := Set.ext fun x ↦ ⟨fun h ↦ PointedThreeSphere.uniqueClosed x p h hp, fun h ↦ h.symm ▸ hp⟩
  rw [extent_eq_mk_closed, he, mk_singleton, Nat.cast_one]

/-- When every fibre has size at least three the extent is zero. -/
public theorem oddThreeSphere : Profile OddThreeSphere.Space 7224 84 56 2 56 0 := by
  have := OddThreeSphere.finite
  have := PaintedLeaves.finiteBase (P := Model)
  refine profile_of_inducing PaintedCopies.inducing PaintedCopies.surjective
    leaves (by simpa using OddThreeSphere.size) ?_
  rw [extent_eq_mk_closed, Nat.cast_zero, mk_eq_zero_iff]
  exact ⟨fun x ↦ OddThreeSphere.not_hasClosedPoint ⟨x.val, x.property⟩⟩

end Cardinals.Unfloored.Examples

end TopologyByExample
