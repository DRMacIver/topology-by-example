/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckSparse
import TopologyByExample.Generated.StudyTheory
public import TopologyByExample.StudyCertificates.CompactExtraProfiles
public import TopologyByExample.StudyCertificates.LargeSequentialProfiles
public import TopologyByExample.StudyCertificates.SmallEfimov
public import TopologyByExample.StudyCertificates.SmallTightProfiles

/-!
# Sparse study certificates and their monograph corollaries

Build this target explicitly to check the signed recipes and the implications used by SAT.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

assert_standard_axioms TopologyByExample.Generated.StudyTheory.topology_satisfies
