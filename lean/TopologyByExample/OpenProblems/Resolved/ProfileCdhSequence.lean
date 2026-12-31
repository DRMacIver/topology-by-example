/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1Part02
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Sequences in countably dense homogeneous compacta

The cardinal bound of Arhangel'skiĭ and van Mill for Hausdorff CDH spaces
puts compact examples within the sequential compactness bound under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileCdhSequence

open CompactHausdorff

/-- Under CH every infinite countably dense homogeneous compact Hausdorff space
contains a nontrivial convergent sequence. -/
public theorem op597 (ch : continuum.{0} = aleph 1) :
    PearlTopologyProceedings1.PearlH31CdhCompactHasConvSeq := by
  intro X _ hX _ _ hd
  have hc := Solutions.TbeOp4305.mk_le_continuum_of_isCountablyDenseHomogeneous hd
  have h : (2 : Cardinal.{0}) ^ aleph 1 ≠ continuum := (ch.trans_lt (cantor _)).ne'
  have : SeqCompactSpace X :=
    not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact h
      (X := X) hc
  exact seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr hX)

assert_standard_axioms op597

end TopologyByExample.OpenProblems.Resolved.ProfileCdhSequence
