/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CrownStrata
import TopologyByExample.Theorems.SeparationVariants
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Two sheets of the Cantor set and of the Hilbert cube stratified by a crown

These second countable spaces are obtained from two sheets of the Cantor set or the Hilbert cube
and a crown of order four or six. Corresponding points of the two sheets are not separated by a
continuous real function. For order six they have disjoint closed neighbourhoods, and for order
four they only have disjoint neighbourhoods.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

namespace CrownCantor

/-- The stratification. -/
noncomputable def data : DenseStrata (Sheets (ℕ → Bool) Bool) (Crown 6) :=
  CrownStrata.data 3 (a := true) (b := false) (by simp)

/-- Two sheets of the Cantor set stratified by the crown of order six. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm (fun _ ↦ false, false)⟩

instance : T25Space Space := CrownStrata.t25Space _ (by decide)

theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space :=
  CrownStrata.not_functionallyHausdorffSpace _

instance : MetacompactSpace Space := inferInstanceAs (MetacompactSpace (CrownStrata.Space _ _))

instance : SemiregularSpace Space :=
  have : SemiregularSpace (Sheets (ℕ → Bool) Bool) := semiregularSpace_of_regularSpace
  data.semiregularSpace (by decide)

theorem pseudocompactSpace : PseudocompactSpace Space := CrownStrata.pseudocompactSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) :=
  CrownStrata.isMeagre_univ _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space :=
  CrownStrata.not_sigmaCompactSpace _ (by decide)

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  change Cardinal.mk ((ℕ → Bool) × Bool) = _
  simp

instance : TotallyDisconnectedSpace Space := SheetStrata.totallyDisconnectedSpace _

end CrownCantor

namespace SmallCrownCantor

/-- The stratification. -/
noncomputable def data : DenseStrata (Sheets (ℕ → Bool) Bool) (Crown 4) :=
  CrownStrata.data 2 (a := true) (b := false) (by simp)

/-- Two sheets of the Cantor set stratified by the crown of order four. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm (fun _ ↦ false, false)⟩

instance : T2Space Space := CrownStrata.t2Space _ (by decide)

theorem not_t25Space : ¬T25Space Space :=
  CrownStrata.not_t25Space _ (s := .elt 1 false) (q := .elt 1 true) (q' := .elt 2 true)
    (by decide) (by decide) (by decide) (by decide)

instance : MetacompactSpace Space := inferInstanceAs (MetacompactSpace (CrownStrata.Space _ _))

instance : SemiregularSpace Space :=
  have : SemiregularSpace (Sheets (ℕ → Bool) Bool) := semiregularSpace_of_regularSpace
  data.semiregularSpace (by decide)

theorem pseudocompactSpace : PseudocompactSpace Space := CrownStrata.pseudocompactSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) :=
  CrownStrata.isMeagre_univ _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space :=
  CrownStrata.not_sigmaCompactSpace _ (by decide)

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  change Cardinal.mk ((ℕ → Bool) × Bool) = _
  simp

instance : TotallyDisconnectedSpace Space := SheetStrata.totallyDisconnectedSpace _

end SmallCrownCantor

section Cube

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

local instance : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace

namespace CrownCube

/-- The stratification. -/
noncomputable def data : DenseStrata (Sheets (ℕ → I) Bool) (Crown 6) :=
  CrownStrata.data 3 (a := 1) (b := 0) (by simp)

/-- Two sheets of the Hilbert cube stratified by the crown of order six. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm (fun _ ↦ 0, false)⟩

instance : T25Space Space := CrownStrata.t25Space _ (by decide)

theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space :=
  CrownStrata.not_functionallyHausdorffSpace _

instance : MetacompactSpace Space := inferInstanceAs (MetacompactSpace (CrownStrata.Space _ _))

instance : SemiregularSpace Space :=
  have : SemiregularSpace (Sheets (ℕ → I) Bool) := semiregularSpace_of_regularSpace
  data.semiregularSpace (by decide)

theorem pseudocompactSpace : PseudocompactSpace Space := CrownStrata.pseudocompactSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) :=
  CrownStrata.isMeagre_univ _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space :=
  CrownStrata.not_sigmaCompactSpace _ (by decide)

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  change Cardinal.mk ((ℕ → I) × Bool) = _
  simp [Cardinal.mk_unitInterval]

theorem rank_eq (j : Bool) (p : Crown 6) :
    ∀ x ∈ powerTail (CrownStrata.target 3 1 0 j p), data.rank (x, j) = p :=
  CrownStrata.rank_eq _ (by decide) j p

instance : InjectivelyPathConnectedSpace Space :=
  have := SheetStrata.pathConnectedSpace rank_eq Crown.orderConnected
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

instance : LocallyInjectivelyPathConnectedSpace Space :=
  have := SheetStrata.locPathConnectedSpace rank_eq
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space :=
  SheetStrata.not_hasCountableDispersionSet rank_eq

end CrownCube

namespace SmallCrownCube

/-- The stratification. -/
noncomputable def data : DenseStrata (Sheets (ℕ → I) Bool) (Crown 4) :=
  CrownStrata.data 2 (a := 1) (b := 0) (by simp)

/-- Two sheets of the Hilbert cube stratified by the crown of order four. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm (fun _ ↦ 0, false)⟩

instance : T2Space Space := CrownStrata.t2Space _ (by decide)

theorem not_t25Space : ¬T25Space Space :=
  CrownStrata.not_t25Space _ (s := .elt 1 false) (q := .elt 1 true) (q' := .elt 2 true)
    (by decide) (by decide) (by decide) (by decide)

instance : MetacompactSpace Space := inferInstanceAs (MetacompactSpace (CrownStrata.Space _ _))

instance : SemiregularSpace Space :=
  have : SemiregularSpace (Sheets (ℕ → I) Bool) := semiregularSpace_of_regularSpace
  data.semiregularSpace (by decide)

theorem pseudocompactSpace : PseudocompactSpace Space := CrownStrata.pseudocompactSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) :=
  CrownStrata.isMeagre_univ _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space :=
  CrownStrata.not_sigmaCompactSpace _ (by decide)

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  change Cardinal.mk ((ℕ → I) × Bool) = _
  simp [Cardinal.mk_unitInterval]

theorem rank_eq (j : Bool) (p : Crown 4) :
    ∀ x ∈ powerTail (CrownStrata.target 2 1 0 j p), data.rank (x, j) = p :=
  CrownStrata.rank_eq _ (by decide) j p

instance : InjectivelyPathConnectedSpace Space :=
  have := SheetStrata.pathConnectedSpace rank_eq Crown.orderConnected
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

instance : LocallyInjectivelyPathConnectedSpace Space :=
  have := SheetStrata.locPathConnectedSpace rank_eq
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space :=
  SheetStrata.not_hasCountableDispersionSet rank_eq

end SmallCrownCube

end Cube

end TopologyByExample
