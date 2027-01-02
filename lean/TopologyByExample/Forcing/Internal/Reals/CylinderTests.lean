/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Reals
public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.FormulaMeta.Derive

/-!
# Cylinder tests for Menger productivity

A sequence of covers of a subspace of Cantor space is tested by a subset of
`ω × 2^{<ω}`. In row `n`, a string `s` stands for the cylinder of points extending
`s`. For two factors we use pairs of strings and the corresponding rectangles.
Refining to these bases lets us quantify over real codes for the cover sequences.
Choosing all the available strings of length at most `f n` in row `n` represents
a finite choice. Every finite selection is contained in one of this form.

All the sets of points and all the codes quantified over belong to the model.
We keep the tests on the codes independent of the model for use in preservation proofs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

namespace Cylinders

/-- `U` is a sequence of covers of `X` by cylinders. -/
@[expose] def Covers (X U : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ x ∈ X, ∃ s ∈ rndBinSeqs, ZFSet.pair n s ∈ U ∧ s ⊆ x

/-- The cylinders selected by the bounds `f` cover `X`. -/
@[expose] def Selects (X U f : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∃ n ∈ ZFSet.omega, ∃ s ∈ rndBinSeqs, ZFSet.pair n s ∈ U ∧ s ⊆ x ∧
    dom s ⊆ apply f n

/-- `U` is a sequence of covers of `X × Y` by basic open rectangles. -/
@[expose] def CoversProduct (X Y U : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ x ∈ X, ∀ y ∈ Y, ∃ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs,
    ZFSet.pair n (ZFSet.pair s t) ∈ U ∧ s ⊆ x ∧ t ⊆ y

/-- The rectangles selected by the bounds `f` cover `X × Y`. -/
@[expose] def SelectsProduct (X Y U f : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ y ∈ Y, ∃ n ∈ ZFSet.omega, ∃ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs,
    ZFSet.pair n (ZFSet.pair s t) ∈ U ∧ (s ⊆ x ∧ t ⊆ y) ∧
      dom s ⊆ apply f n ∧ dom t ⊆ apply f n

derive_zf Covers
derive_zf Selects
derive_zf CoversProduct
derive_zf SelectsProduct

end Cylinders

open Cylinders

/-- The Menger test with covers by cylinders and bounds in `M`. -/
@[expose] def Menger (M : Set ZFSet.{u}) [TransitiveZF M] (X : ZFSet.{u}) : Prop :=
  ∀ U ∈ powersetIn M (ZFSet.prod ZFSet.omega rndBinSeqs), Covers X U →
    ∃ f ∈ omegaFunsIn M, Selects X U f

/-- The Menger test with basic rectangles and bounds in `M`. -/
@[expose] def MengerProduct (M : Set ZFSet.{u}) [TransitiveZF M] (X Y : ZFSet.{u}) : Prop :=
  ∀ U ∈ powersetIn M (ZFSet.prod ZFSet.omega (ZFSet.prod rndBinSeqs rndBinSeqs)),
    CoversProduct X Y U → ∃ f ∈ omegaFunsIn M, SelectsProduct X Y U f

/-- Productivity for cylinder tests. See `Mp.iff_cylinders_of_choice` for open covers. -/
@[expose] def MpCylinders (M : Set ZFSet.{u}) [TransitiveZF M] : Prop :=
  ∀ X ∈ powersetIn M (cantorRealsIn M), ∀ Y ∈ powersetIn M (cantorRealsIn M),
    Menger M X → Menger M Y → MengerProduct M X Y

derive_zf Menger
derive_zf MengerProduct
derive_zf MpCylinders unfolding cantorRealsIn

end TopologyByExample.Forcing.Internal
