/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Wip.ConnectednessCells
public import TopologyByExample.Wip.ConnectednessOperators
public import TopologyByExample.Wip.FranklinRajagopalanPlank
public import TopologyByExample.Wip.FranklinRajagopalanPoint
public import TopologyByExample.Wip.Sierpinski

/-!
# Check: the seven connectedness values of every space in the library

For each pattern of values of the seven connectedness properties (connected, path connected,
locally connected, locally path connected, totally disconnected, totally separated,
zero-dimensional) that occurs among the spaces of the library, a theorem derives the whole
pattern from the few facts that are proved about each space directly, using only the
implications between the properties. The examples at the end apply these theorems to each space,
confirming that the directly proved facts, the transfers along the operators and the existing
values of the spaces settle all seven properties everywhere.

Each pattern is named by its values in the order above, `1` for true and `0` for false.

## Main statements

* `TopologyByExample.ConnectednessCells.row_1111111` and the other `row_*` theorems.

## Tags

connected, path connected, locally connected, totally disconnected, zero-dimensional

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace ConnectednessCells

variable (X : Type*) [TopologicalSpace X]

/-- The seven connectedness values of a space, as a conjunction in the order connected, path
connected, locally connected, locally path connected, totally disconnected, totally separated,
zero-dimensional, each property or its negation according to `b`. -/
def Values (b : Fin 7 → Bool) : Prop :=
  (PreconnectedSpace X ↔ b 0) ∧ (PathPreconnectedSpace X ↔ b 1) ∧
    (LocallyConnectedSpace X ↔ b 2) ∧ (LocallyPathConnectedSpace X ↔ b 3) ∧
    (TotallyDisconnectedSpace X ↔ b 4) ∧ (TotallySeparatedSpace X ↔ b 5) ∧
    (ZeroDimensionalSpace X ↔ b 6)

variable {X}

/-- A space that is discrete and indiscrete (at most one point) has all seven properties. -/
theorem row_1111111 [Subsingleton X] : Values X ![true, true, true, true, true, true, true] := by
  unfold Values
  exact ⟨iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true inferInstance rfl⟩

/-- A nontrivial discrete space has all the properties except connectedness and path
connectedness. -/
theorem row_0011111 [DiscreteTopology X] (hC : ¬PreconnectedSpace X) :
    Values X ![false, false, true, true, true, true, true] := by
  unfold Values
  exact ⟨iff_of_false hC (by decide), iff_of_false (fun _ ↦ hC inferInstance) (by decide),
    iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true inferInstance rfl⟩

/-- A zero-dimensional T₀ space that is not locally connected is totally separated and totally
disconnected, and is neither connected, path connected nor locally path connected. -/
theorem row_0000111 [ZeroDimensionalSpace X] [T0Space X] (hLC : ¬LocallyConnectedSpace X) :
    Values X ![false, false, false, false, true, true, true] := by
  unfold Values
  have hC : ¬PreconnectedSpace X := fun _ ↦
    have := discreteTopology_of_preconnectedSpace (X := X)
    hLC inferInstance
  exact ⟨iff_of_false hC (by decide), iff_of_false (fun _ ↦ hC inferInstance) (by decide),
    iff_of_false hLC (by decide), iff_of_false (fun _ ↦ hLC inferInstance) (by decide),
    iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true inferInstance rfl⟩

/-- A totally separated space that is not zero-dimensional and not locally connected has only
total separatedness and total disconnectedness among the seven properties. -/
theorem row_0000110 [TotallySeparatedSpace X] (hLC : ¬LocallyConnectedSpace X)
    (hZD : ¬ZeroDimensionalSpace X) :
    Values X ![false, false, false, false, true, true, false] := by
  unfold Values
  have hC : ¬PreconnectedSpace X := fun _ ↦
    have := discreteTopology_of_preconnectedSpace (X := X)
    hLC inferInstance
  exact ⟨iff_of_false hC (by decide), iff_of_false (fun _ ↦ hC inferInstance) (by decide),
    iff_of_false hLC (by decide), iff_of_false (fun _ ↦ hLC inferInstance) (by decide),
    iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_false hZD (by decide)⟩

/-- A totally disconnected space that is not totally separated and not locally connected has
only total disconnectedness among the seven properties. -/
theorem row_0000100 [TotallyDisconnectedSpace X] (hLC : ¬LocallyConnectedSpace X)
    (hTS : ¬TotallySeparatedSpace X) :
    Values X ![false, false, false, false, true, false, false] := by
  unfold Values
  have hC : ¬PreconnectedSpace X := fun _ ↦
    have := discreteTopology_of_preconnectedSpace (X := X)
    hLC inferInstance
  exact ⟨iff_of_false hC (by decide), iff_of_false (fun _ ↦ hC inferInstance) (by decide),
    iff_of_false hLC (by decide), iff_of_false (fun _ ↦ hLC inferInstance) (by decide),
    iff_of_true inferInstance rfl, iff_of_false hTS (by decide),
    iff_of_false (fun _ ↦ hTS inferInstance) (by decide)⟩

/-- A connected, locally connected space that is not path connected and not discrete is
neither locally path connected, totally disconnected, totally separated nor zero-dimensional. -/
theorem row_1010000 [PreconnectedSpace X] [LocallyConnectedSpace X]
    (hPC : ¬PathPreconnectedSpace X) (hD : ¬DiscreteTopology X) :
    Values X ![true, false, true, false, false, false, false] := by
  unfold Values
  have hLPC : ¬LocallyPathConnectedSpace X := fun _ ↦
    hPC pathPreconnectedSpace_of_locallyPathConnectedSpace
  have hTD : ¬TotallyDisconnectedSpace X := fun _ ↦ hD discreteTopology_of_preconnectedSpace
  exact ⟨iff_of_true inferInstance rfl, iff_of_false hPC (by decide),
    iff_of_true inferInstance rfl, iff_of_false hLPC (by decide),
    iff_of_false hTD (by decide), iff_of_false (fun _ ↦ hTD inferInstance) (by decide),
    iff_of_false (fun _ ↦ hLPC
      locallyPathConnectedSpace_of_preconnectedSpace_of_zeroDimensionalSpace) (by decide)⟩

/-- A connected space that is not path connected, not locally connected and not discrete has
only connectedness among the seven properties. -/
theorem row_1000000 [PreconnectedSpace X] (hPC : ¬PathPreconnectedSpace X)
    (hLC : ¬LocallyConnectedSpace X) (hD : ¬DiscreteTopology X) :
    Values X ![true, false, false, false, false, false, false] := by
  unfold Values
  have hTD : ¬TotallyDisconnectedSpace X := fun _ ↦ hD discreteTopology_of_preconnectedSpace
  exact ⟨iff_of_true inferInstance rfl, iff_of_false hPC (by decide),
    iff_of_false hLC (by decide), iff_of_false (fun _ ↦ hLC inferInstance) (by decide),
    iff_of_false hTD (by decide), iff_of_false (fun _ ↦ hTD inferInstance) (by decide),
    iff_of_false (fun _ ↦ hLC
      (have := locallyPathConnectedSpace_of_preconnectedSpace_of_zeroDimensionalSpace (X := X)
      inferInstance)) (by decide)⟩

/-- A path connected, locally path connected T₀ space that is not T₁ is connected and locally
connected, but neither totally disconnected, totally separated nor zero-dimensional. -/
theorem row_1111000 [PathPreconnectedSpace X] [LocallyPathConnectedSpace X] [T0Space X]
    (hT1 : ¬T1Space X) : Values X ![true, true, true, true, false, false, false] := by
  unfold Values
  exact ⟨iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_false (fun _ ↦ hT1 inferInstance) (by decide),
    iff_of_false (fun _ ↦ hT1 inferInstance) (by decide),
    iff_of_false (fun _ ↦ hT1 inferInstance) (by decide)⟩

/-- An indiscrete space that is not T₁ has all the properties except total disconnectedness and
total separatedness. -/
theorem row_1111001 [IndiscreteTopology X] (hT1 : ¬T1Space X) :
    Values X ![true, true, true, true, false, false, true] := by
  unfold Values
  exact ⟨iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_false (fun _ ↦ hT1 inferInstance) (by decide),
    iff_of_false (fun _ ↦ hT1 inferInstance) (by decide), iff_of_true inferInstance rfl⟩

/-! ### The spaces -/

open scoped SorgenfreyLine

/-- A totally disconnected space failing a statement `P` that every discrete space satisfies is
not locally connected (it is not discrete, and a locally connected totally disconnected space is
discrete). -/
theorem not_locallyConnectedSpace [TotallyDisconnectedSpace X] {P : Prop} (hP : ¬P)
    (h : DiscreteTopology X → P) : ¬LocallyConnectedSpace X :=
  not_locallyConnectedSpace_of_not_discreteTopology fun hD ↦ hP (h hD)

example : Values Unit ![true, true, true, true, true, true, true] := row_1111111
example : Values ℕ ![false, false, true, true, true, true, true] :=
  row_0011111 DiscreteNat.not_preconnectedSpace
example : Values (WithDiscreteTopology ℝ) ![false, false, true, true, true, true, true] :=
  row_0011111 DiscreteReals.not_preconnectedSpace

example : Values ℚ ![false, false, false, false, true, true, true] :=
  row_0000111 (not_locallyConnectedSpace Rationals.not_weaklyLocallyCompactSpace
    fun _ ↦ inferInstance)
example : Values ArensFort ![false, false, false, false, true, true, true] :=
  row_0000111 (not_locallyConnectedSpace ArensFort.not_firstCountableTopology
    fun _ ↦ inferInstance)
example : Values (ℕ → ℕ) ![false, false, false, false, true, true, true] :=
  row_0000111 fun h ↦ DiscreteNat.not_preconnectedSpace (locallyConnectedSpace_pi_nat_iff.1 h).2
example : Values DoubleArrow ![false, false, false, false, true, true, true] :=
  row_0000111 (not_locallyConnectedSpace DoubleArrow.not_metrizableSpace
    fun _ ↦ inferInstance)
/-- `ω₁` is not locally connected. -/
theorem omegaOne_not_locallyConnectedSpace : ¬LocallyConnectedSpace OmegaOne :=
  not_locallyConnectedSpace OmegaOne.not_perfectlyNormalSpace
    fun _ ↦ inferInstance
example : Values OmegaOne ![false, false, false, false, true, true, true] :=
  row_0000111 omegaOne_not_locallyConnectedSpace
example : Values (ℕ → OmegaOne) ![false, false, false, false, true, true, true] :=
  row_0000111 fun h ↦ omegaOne_not_locallyConnectedSpace (locallyConnectedSpace_pi_nat_iff.1 h).1
/-- The Sorgenfrey line is not locally connected. -/
theorem sorgenfreyLine_not_locallyConnectedSpace : ¬LocallyConnectedSpace ℝₗ :=
  not_locallyConnectedSpace SorgenfreyLine.not_metrizableSpace
    fun _ ↦ inferInstance
example : Values ℝₗ ![false, false, false, false, true, true, true] :=
  row_0000111 sorgenfreyLine_not_locallyConnectedSpace
example : Values (ℝₗ × ℝₗ) ![false, false, false, false, true, true, true] :=
  row_0000111 fun h ↦
    sorgenfreyLine_not_locallyConnectedSpace (locallyConnectedSpace_prod_iff.1 h).1
/-- The rational sequence topology is not locally connected. -/
theorem rationalSequence_not_locallyConnectedSpace : ¬LocallyConnectedSpace RationalSequence :=
  not_locallyConnectedSpace RationalSequence.not_normalSpace
    fun _ ↦ inferInstance
example : Values RationalSequence ![false, false, false, false, true, true, true] :=
  row_0000111 rationalSequence_not_locallyConnectedSpace
/-- The one-point compactification of the rational sequence topology is not locally connected. -/
theorem onePoint_rationalSequence_not_locallyConnectedSpace :
    ¬LocallyConnectedSpace (OnePoint RationalSequence) := fun _ ↦
  rationalSequence_not_locallyConnectedSpace locallyConnectedSpace_of_onePoint
example : Values (OnePoint RationalSequence) ![false, false, false, false, true, true, true] :=
  row_0000111 onePoint_rationalSequence_not_locallyConnectedSpace
example : Values (Ultrafilter ℕ) ![false, false, false, false, true, true, true] :=
  row_0000111 (not_locallyConnectedSpace StoneCechNaturals.not_completelyNormalSpace
    fun _ ↦ inferInstance)
/-- The Franklin–Rajagopalan space is not locally connected. -/
theorem franklinRajagopalan_not_locallyConnectedSpace :
    ¬LocallyConnectedSpace FranklinRajagopalan :=
  not_locallyConnectedSpace FranklinRajagopalan.not_perfectlyNormalSpace
    fun _ ↦ inferInstance
example : Values FranklinRajagopalan ![false, false, false, false, true, true, true] :=
  row_0000111 franklinRajagopalan_not_locallyConnectedSpace
example : Values (ℕ → FranklinRajagopalan) ![false, false, false, false, true, true, true] :=
  row_0000111 fun h ↦
    franklinRajagopalan_not_locallyConnectedSpace (locallyConnectedSpace_pi_nat_iff.1 h).1
example : Values (FranklinRajagopalan ⊕ OnePoint RationalSequence)
    ![false, false, false, false, true, true, true] :=
  row_0000111 fun h ↦
    franklinRajagopalan_not_locallyConnectedSpace (locallyConnectedSpace_sum_iff.1 h).1
example : Values ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence)
    ![false, false, false, false, true, true, true] :=
  row_0000111 fun h ↦
    onePoint_rationalSequence_not_locallyConnectedSpace (locallyConnectedSpace_sum_iff.1 h).2
/-- The initial part of the Franklin–Rajagopalan space is not locally connected. -/
theorem franklinRajagopalanInitial_not_locallyConnectedSpace :
    ¬LocallyConnectedSpace FranklinRajagopalanInitial :=
  not_locallyConnectedSpace FranklinRajagopalanInitial.not_perfectlyNormalSpace
    fun _ ↦ inferInstance
example : Values FranklinRajagopalanInitial ![false, false, false, false, true, true, true] :=
  row_0000111 franklinRajagopalanInitial_not_locallyConnectedSpace
example : Values (FranklinRajagopalanInitial ⊕ ℕ)
    ![false, false, false, false, true, true, true] :=
  row_0000111 fun h ↦
    franklinRajagopalanInitial_not_locallyConnectedSpace (locallyConnectedSpace_sum_iff.1 h).1
example : Values (FranklinRajagopalan × OnePoint FranklinRajagopalan)
    ![false, false, false, false, true, true, true] :=
  row_0000111 (not_locallyConnectedSpace
    FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
    fun _ ↦ inferInstance)

example : Values Mysior ![false, false, false, false, true, true, false] :=
  row_0000110 (not_locallyConnectedSpace Mysior.not_firstCountableTopology
    fun _ ↦ inferInstance) Mysior.not_zeroDimensionalSpace
example : Values FranklinRajagopalanPoint ![false, false, false, false, true, true, false] :=
  row_0000110 (not_locallyConnectedSpace FranklinRajagopalanPoint.not_firstCountableTopology
    fun _ ↦ inferInstance)
    fun _ ↦ FranklinRajagopalanPoint.not_completelyRegularSpace inferInstance

example : Values NonUrysohn ![false, false, false, false, true, false, false] :=
  row_0000100 (not_locallyConnectedSpace NonUrysohn.not_t25Space
    fun _ ↦ inferInstance)
    fun _ ↦ NonUrysohn.not_t25Space inferInstance

example : Values (CofiniteTopology ℕ) ![true, false, true, false, false, false, false] :=
  have := CofiniteNat.locallyConnectedSpace
  row_1010000 (fun h ↦ CofiniteNat.not_forall_joined h.joined)
    fun _ ↦ CofiniteNat.not_t2Space inferInstance
example : Values LexicographicSquare ![true, false, true, false, false, false, false] :=
  row_1010000 LexicographicSquare.not_pathPreconnectedSpace
    fun _ ↦ LexicographicSquare.not_metrizableSpace inferInstance

example : Values KTopology ![true, false, false, false, false, false, false] :=
  have := KTopology.preconnectedSpace
  row_1000000 KTopology.not_pathPreconnectedSpace KTopology.not_locallyConnectedSpace
    fun _ ↦ KTopology.not_metrizableSpace inferInstance

example : Values Prop ![true, true, true, true, false, false, false] :=
  have := Sierpinski.pathPreconnectedSpace
  have := Sierpinski.locallyPathConnectedSpace
  row_1111000 Sierpinski.not_t1Space
example : Values (OpenExtension OmegaOne) ![true, true, true, true, false, false, false] :=
  row_1111000 OpenExtension.not_t1Space
example : Values (OpenExtension (ℕ → OmegaOne))
    ![true, true, true, true, false, false, false] :=
  row_1111000 OpenExtension.not_t1Space
example : Values LeftRay ![true, true, true, true, false, false, false] :=
  row_1111000 LeftRay.not_t1Space

example : Values (WithTopology Bool ⊤) ![true, true, true, true, false, false, true] :=
  row_1111001 fun _ ↦ IndiscretePair.not_t0Space inferInstance

end ConnectednessCells

end TopologyByExample
