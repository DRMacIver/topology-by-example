/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Mix
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
import TopologyByExample.Spaces.LeafBundle001
import TopologyByExample.Slices.Dispersion.FaceDiscFinite
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A finite acyclic model with torsion in the fundamental group

The homology and fundamental group certificates for the binary icosahedral
model use the same 77-point order. Rational acyclicity gives the fixed-point
property by the finite Lefschetz theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.PilotFiniteTorsion

open CWComplexes FinitePoset.Pi1Cert.Examples

/-- The finite model of the binary icosahedral presentation. -/
abbrev Space := icosahedralCode.Space

/-- Transfer acyclicity from the homology certificate by relabelling the order. -/
theorem acyclic : AcyclicSpace Space := PoincareMinusBall.icosahedralCode_acyclic

/-- Acyclicity also holds with rational coefficients. -/
theorem rational : RationallyAcyclicSpace Space :=
  have := acyclic
  acyclic_rationallyAcyclic

/-- The first integral homology vanishes. -/
theorem first : TrivialFirstHomologySpace Space :=
  have := acyclic
  acyclic_trivialFirstHomology

/-- The group certificate supplies torsion in the fundamental group. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun h ↦ Bool.false_ne_true (icosahedral_pi1Values.torsionFreeFundamentalGroup.mp h)

/-- The Lefschetz theorem for rationally acyclic finite spaces applies. -/
theorem fixed : FixedPointProperty Space := by
  have := rational
  exact FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace Space

/-- The finite model fails just subparacompactness and torsion-freeness
among the thirteen signs retained by the bridge. -/
theorem part : Pilot.Part Space True True True True True True True True False False
    True True True :=
  Pilot.finitePart (iff_false_intro torsion) (iff_true_intro first) (Or.inl id) fixed

/-- A countable-dispersion building block with torsion and trivial first homology. -/
theorem mix : Pilot.Mix True True True True True True True True False False True True True :=
  ⟨Space, inferInstance, part⟩

assert_standard_axioms mix

end TopologyByExample.PilotFiniteTorsion
