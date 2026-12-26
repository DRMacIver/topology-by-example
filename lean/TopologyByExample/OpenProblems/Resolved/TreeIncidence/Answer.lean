/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Topology
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.ChainTest
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff

/-!
# Hereditary paracompactness in a Souslin tree extension

The model is of the type used by Larson and Todorčević in *Katětov's problem*.
For the iteration and splitting argument see also Larson and Tall,
*Locally compact perfectly normal spaces may all be paracompact*.

Two combinatorial principles on ω₁ suffice alongside the cardinal arithmetic.
Splitting turns separation across partitions into simultaneous separation on
a club. Finite incidence gives a colouring of rows that meets each admissible
column only finitely often in each colour. Both hold in the same extension.

The topological proof partitions each open subspace into relatively clopen
Lindelöf pieces. At ω₁ it uses the two principles above. At ω₂ it uses the
diamond argument from Shelah's *Diamonds*, proved from the cardinal arithmetic
in this model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TreeIncidence

open Set Topology Order Cardinal

open Forcing.TreeSplit CompactHausdorff

/-- The cardinal arithmetic, splitting and finite-incidence principles. -/
@[expose] def H : Prop := Forcing.Incidence.Principle

/-- Under these principles a first countable completely normal compact
Hausdorff space must be hereditarily paracompact. -/
theorem op4818 : H → ¬ FrontierMined.ChFrontier29C1AndNotHparAndT5 := by
  rintro ⟨⟨hc, hp, hs⟩, hf⟩ ⟨X, _, _, _, _, hn, _⟩
  exact hn (hpar_of_incidence (Forcing.Incidence.finiteIncidence hf)
    (clubSeparation_of_split hs) (hp.trans hc)
    ((arhangelskii_firstCountable_compact_t2 (X := X)).trans_eq hc))

/-- The joint principle holds in the extension by a merging Souslin tree
constructed over a model of the restricted Martin axiom. -/
noncomputable def op4818Certificate : Forcing.ConsistentWithZFC H := Forcing.Incidence.consistent

end TopologyByExample.OpenProblems.Resolved.TreeIncidence
