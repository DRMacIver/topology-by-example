/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Theorems.IdealForcing.Preservation

/-!
# Ramsey ultrafilters and P-points under CH

Question 7.2.2 in Zapletal's *Forcing Idealized*, p. 304, asks about
preservation in the forcing extension. By Borel reading of names for
proper idealized forcing (Proposition 2.3.1), one tests arbitrary Borel
families of subsets, and for Ramsey ultrafilters arbitrary Borel colourings
of pairs. TBE-OP-1320 tests only maps with values already in the ultrafilter.

The definability requirement here is coanalytic on analytic, as in
Definition 2.1.21 of the book. See also Zapletal, *Preserving P-points in
definable forcing* (2009), Proposition 5.2 and the example on p. 153.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.IdealPreservation

open PorterWoodsMonkSetTheory

/-- Under CH, can a proper quotient by a coanalytic-on-analytic ideal
preserve all Ramsey ultrafilters while destroying a P-point? -/
@[expose] def definableRamseyNotPPoint : Prop :=
  let C := ℕ → Bool
  CHProp →
    ∃ I : Set (Set C), IsBorelSigmaIdeal I ∧ (∀ x, {x} ∈ I) ∧
      (∀ A : Set (C × C), IsAnalyticSet A →
        IsCoanalyticSet {y | {x | (y, x) ∈ A} ∈ I}) ∧
      IsProperIdealForcing C I ∧
      (∀ U : Ultrafilter ℕ, IsSelectiveUltrafilter U → IdealForcing.PreservesRamsey I U) ∧
      ∃ U : Ultrafilter ℕ, SetTheory.IsPPointUltrafilter U ∧ ¬IdealForcing.PreservesUltrafilter I U

end TopologyByExample.OpenProblems.IdealPreservation
