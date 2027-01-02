/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Interpretation
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Internal.Reflection
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Internal.MpReflection
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Internal.TrReflection
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Internal.AlphaFormula
import TopologyByExample.Forcing.Internal.AlternativesFormula
import TopologyByExample.Forcing.Internal.BasicFormula
import TopologyByExample.Forcing.Internal.CompactSequential
import TopologyByExample.Forcing.Internal.ParacompactFormula
import TopologyByExample.Forcing.Internal.SeparationFormula

/-!
# Model interpretations of the fourteen topological properties

Each declaration fixes the sentence of a model-relative statement independently
of any sufficient hypothesis used to prove it in a particular extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.Internal

/-- The model interpretation of `UniverseProperty.T`. -/
def T.interpretation : Interpretation T UniverseProperty.T :=
  .of_sentence T.exists_sentence_zf T.univ_iff

/-- The model interpretation of `UniverseProperty.A`. -/
def A.interpretation : Interpretation A UniverseProperty.A :=
  .of_sentence A.exists_sentence_zf A.univ_iff

/-- The model interpretation of `UniverseProperty.V`. -/
def V.interpretation : Interpretation V UniverseProperty.V :=
  .of_sentence V.exists_sentence_zf V.univ_iff

/-- The model interpretation of `UniverseProperty.K`. -/
def K.interpretation : Interpretation K UniverseProperty.K :=
  .of_sentence K.exists_sentence_zf K.univ_iff

/-- The model interpretation of `UniverseProperty.L`. -/
def L.interpretation : Interpretation L UniverseProperty.L :=
  .of_sentence L.exists_sentence_zf L.univ_iff

/-- The model interpretation of `UniverseProperty.N`. -/
def N.interpretation : Interpretation N UniverseProperty.N :=
  .of_sentence N.exists_sentence_zf N.univ_iff

/-- The model interpretation of `UniverseProperty.B`. -/
def B.interpretation : Interpretation B UniverseProperty.B :=
  .of_sentence B.exists_sentence_zf B.univ_iff

/-- The model interpretation of `UniverseProperty.J`. -/
def J.interpretation : Interpretation J UniverseProperty.J :=
  .of_sentence J.exists_sentence_zf J.univ_iff

/-- The model interpretation of `UniverseProperty.F`. -/
def F.interpretation : Interpretation F UniverseProperty.F :=
  .of_sentence F.exists_sentence_zf F.univ_iff

/-- The model interpretation of `UniverseProperty.Al`. -/
def Al.interpretation : Interpretation Al UniverseProperty.Al :=
  .of_sentence Al.exists_sentence_zf Al.univ_iff

/-- The model interpretation of `UniverseProperty.I`. -/
def I.interpretation : Interpretation I UniverseProperty.I :=
  .of_sentence I.exists_sentence_zf I.univ_iff

/-- The model interpretation of `UniverseProperty.Hp`. -/
def Hp.interpretation : Interpretation Hp UniverseProperty.Hp :=
  .of_sentence Hp.exists_sentence_zf Hp.univ_iff

/-- The model interpretation of `UniverseProperty.Mp`. -/
def Mp.interpretation : Interpretation Mp UniverseProperty.Mp :=
  .of_sentence Mp.exists_sentence_zf Mp.univ_iff

/-- The model interpretation of `UniverseProperty.Tr`. -/
def Tr.interpretation : Interpretation Tr UniverseProperty.Tr :=
  .of_sentence Tr.exists_sentence_zf Tr.univ_iff

assert_standard_axioms T.interpretation
assert_standard_axioms A.interpretation
assert_standard_axioms V.interpretation
assert_standard_axioms K.interpretation
assert_standard_axioms L.interpretation
assert_standard_axioms N.interpretation
assert_standard_axioms B.interpretation
assert_standard_axioms J.interpretation
assert_standard_axioms F.interpretation
assert_standard_axioms Al.interpretation
assert_standard_axioms I.interpretation
assert_standard_axioms Hp.interpretation
assert_standard_axioms Mp.interpretation
assert_standard_axioms Tr.interpretation
assert_standard_axioms A_and_J_imp_B

end TopologyByExample.Forcing.Internal
