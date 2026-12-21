/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanAsphericalRealization
import Mathlib.SetTheory.Cardinal.Free
import Mathlib.Algebra.Group.Torsion

/-!
# An infinite cyclic subgroup of the Higman fundamental group

At any point of the acyclic aspherical complex, the fundamental group is a
quotient of a free group on four generators. It is infinite and torsion free,
so any nonidentity element generates an infinite cyclic subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.HigmanActing

/-- The geometric realisation of the finite order for Higman's group. -/
abbrev X : Type := HigmanAsphericalRealization.Space

theorem pathConnected : PathConnectedSpace X := HigmanAsphericalRealization.pathConnected

theorem acyclic : AcyclicSpace X := HigmanAsphericalRealization.acyclic

theorem aspherical : AsphericalSpace X := HigmanAsphericalRealization.asph

/-- Choose a point in the complex. -/
def x : X := Classical.choice pathConnected.nonempty

private def e := HigmanAsphericalRealization.fundamentalGroup x

private def words : FreeGroup (Fin 4) →* FundamentalGroup X x :=
  e.symm.toMonoidHom.comp (PresentedGroup.mk GroupCert.higmanPres.relSet)

private theorem words_surjective : Function.Surjective words :=
  e.symm.surjective.comp (PresentedGroup.mk_surjective _)

/-- The four letters of the presentation generate the fundamental group. -/
theorem fg : Group.FG (FundamentalGroup X x) := Group.fg_of_surjective words_surjective

/-- Finite words on the four generators and their inverses form a countable set. -/
theorem countable : Countable (FundamentalGroup X x) := words_surjective.countable

private theorem exists_nonidentity : ∃ g : FundamentalGroup X x, g ≠ 1 := by
  have : Nontrivial (FundamentalGroup X x) := e.symm.injective.nontrivial
  exact exists_ne 1

/-- A nonidentity element of the fundamental group. -/
def t : FundamentalGroup X x := exists_nonidentity.choose

/-- The chosen element has infinite order. -/
theorem ht (n : ℤ) (h : t ^ n = 1) : n = 0 := by
  have hne : e t ≠ 1 := fun h ↦ exists_nonidentity.choose_spec
    (e.injective (h.trans (map_one e).symm))
  exact (IsMulTorsionFree.zpow_eq_one_iff_right hne).mp
    (by rw [← map_zpow, h, map_one])

end TopologyByExample.HigmanActing
