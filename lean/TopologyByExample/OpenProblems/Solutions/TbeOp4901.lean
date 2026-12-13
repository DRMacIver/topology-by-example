/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.SmythRat.Basic
public import TopologyByExample.OpenProblems.Solutions.SmythRat.Countable
public import TopologyByExample.OpenProblems.Solutions.SmythRat.Rat
public import TopologyByExample.OpenProblems.Solutions.SmythRat.Scott

/-!
# TBE-OP-4901: a second-countable $T_0$ Scott space that is not locally compact

We prove `FrontierMined.NonHausdorffFrontierSecondCountableScottNotLocallyCompact`: there is a
second-countable $T_0$ Scott space that is not locally compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4901

open TopologyByExample.OpenProblems

/-- TBE-OP-4901 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
second-countable $T_0$ Scott space that is not locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierSecondCountableScottNotLocallyCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_locallyCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.secondCountableTopology (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4901
