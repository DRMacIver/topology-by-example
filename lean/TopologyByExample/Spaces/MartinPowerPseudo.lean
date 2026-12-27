/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerCharacter
public import TopologyByExample.Spaces.SplitPowerStudy
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence

/-!
# The splitting number and pseudoradiality at the first uncountable power

In the Cantor and Tychonoff cubes use the small weight bound.
For split factors the weight can be larger, but the local
character is still small enough.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal CardinalCharacteristics RadialMore SplitPower

variable (A : SplitSet) (I : Type) [Nonempty I]

theorem split_pseudo_iff (hi : #I ≤ ℵ₁) :
    Pseudo (I → A.Point) ↔ #I < splittingNumber :=
  (pseudo_iff ((A.char_bound I).trans (max_le aleph0_lt_aleph_one.le hi))).trans
    (A.seq_iff I)

theorem split_pseudo (hi : #I = ℵ₁) (hs : splittingNumber ≠ ℵ₁) :
    Pseudo (I → A.Point) :=
  (split_pseudo_iff A I hi.le).mpr (hi.trans_lt (lt_of_le_of_ne
    aleph_one_le_splittingNumber hs.symm))

theorem split_no_pseudo (hi : #I = ℵ₁) (hs : splittingNumber = ℵ₁) :
    ¬Pseudo (I → A.Point) :=
  fun h ↦ ((split_pseudo_iff A I hi.le).mp h).ne (hi.trans hs.symm)

theorem cantor_pseudo_iff : Pseudo CantorCubeOmegaOne.Space ↔ ℵ₁ < splittingNumber :=
  (pseudo_iff_basis CantorCubeOmegaOne.exists_basis_card_le_aleph_one).trans
    CantorCubeOmegaOne.seqCompactSpace_iff_aleph_one_lt_splittingNumber

theorem tych_pseudo_iff : Pseudo TychonoffCubeOmegaOne.Space ↔ ℵ₁ < splittingNumber :=
  (pseudo_iff_basis TychonoffCubeOmegaOne.exists_basis_card_le_aleph_one).trans
    TychonoffCubeOmegaOne.seqCompactSpace_iff_aleph_one_lt_splittingNumber

theorem cantor_pseudo (hs : splittingNumber ≠ ℵ₁) : Pseudo CantorCubeOmegaOne.Space :=
  cantor_pseudo_iff.mpr (lt_of_le_of_ne aleph_one_le_splittingNumber hs.symm)

theorem cantor_no_pseudo (hs : splittingNumber = ℵ₁) : ¬Pseudo CantorCubeOmegaOne.Space :=
  fun h ↦ (cantor_pseudo_iff.mp h).ne hs.symm

theorem tych_pseudo (hs : splittingNumber ≠ ℵ₁) : Pseudo TychonoffCubeOmegaOne.Space :=
  tych_pseudo_iff.mpr (lt_of_le_of_ne aleph_one_le_splittingNumber hs.symm)

theorem tych_no_pseudo (hs : splittingNumber = ℵ₁) : ¬Pseudo TychonoffCubeOmegaOne.Space :=
  fun h ↦ (tych_pseudo_iff.mp h).ne hs.symm

end TopologyByExample.MartinPower
