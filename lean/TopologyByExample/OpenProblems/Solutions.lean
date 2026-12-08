/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Defs
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Metrizable
public import TopologyByExample.OpenProblems.Solutions.Kulesza.NotClopenSeparated
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Orderable
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.ClosingOff
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.HereditarilyLindelof
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Interface
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Kronecker
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.KroneckerUniform
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Oscillation
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Space
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Walks
public import TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular
public import TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube
public import TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact
public import TopologyByExample.OpenProblems.Solutions.TbeOp4824
public import TopologyByExample.OpenProblems.Solutions.TbeOp4831
public import TopologyByExample.OpenProblems.Solutions.TbeOp4833
public import TopologyByExample.OpenProblems.Solutions.TbeOp4834
public import TopologyByExample.OpenProblems.Solutions.TbeOp4851
public import TopologyByExample.OpenProblems.Solutions.TbeOp4852
public import TopologyByExample.OpenProblems.Solutions.TbeOp4854
public import TopologyByExample.OpenProblems.Solutions.TbeOp4855
public import TopologyByExample.OpenProblems.Solutions.TbeOp4856
public import TopologyByExample.OpenProblems.Solutions.TbeOp4857
public import TopologyByExample.OpenProblems.Solutions.TbeOp4859
public import TopologyByExample.OpenProblems.Solutions.TbeOp4860
public import TopologyByExample.OpenProblems.Solutions.TbeOp4861
public import TopologyByExample.OpenProblems.Solutions.TbeOp4868
public import TopologyByExample.OpenProblems.Solutions.TbeOp4869
public import TopologyByExample.OpenProblems.Solutions.TbeOp4873
public import TopologyByExample.OpenProblems.Solutions.TbeOp4874

/-!
# Solutions to catalogued open problems

Root import module for the Lean resolutions of problems from the open-problems catalogue
(`TopologyByExample.OpenProblems`). Each module `TbeOpNNNN` proves the catalogue statement of
problem TBE-OP-NNNN, as a theorem `proved`, or its negation, as a theorem `disproved`; the
verified resolutions are recorded in `data/open-problems/solutions.yaml`. The remaining modules
hold constructions shared by several resolutions.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/
