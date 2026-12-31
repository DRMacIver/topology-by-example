/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CondensedTopology.Baire
public import TopologyByExample.OpenProblems.CondensedTopology.Cardinals
public import TopologyByExample.OpenProblems.CondensedTopology.CompactCovering
public import TopologyByExample.OpenProblems.CondensedTopology.Gluing
public import TopologyByExample.OpenProblems.CondensedTopology.Remainders

/-!
# General topology questions related to condensed mathematics

The questions TBE-OP-11786 through TBE-OP-11806 use the namespace
`TopologyByExample.OpenProblems.CondensedTopology`. They concern compact test spaces,
Stone–Čech remainders and related questions from the study of higher derived limits.
The related Hausdorff quotient question of Lin and Zhang (TBE-OP-11779) is already
available as `SpmAndArxivSurveys.LinZhangHausdorffQuotientCompactImageCompactCovering`.

* `Remainders` treats regular open families and double covers of open parts of remainders.
* `Gluing` treats clopens on deleted Fort cubes and binary coherence on ordinal segments.
* `Baire` compares five classes of domains for the Baire property of preimages.
* `Cardinals` treats the open splitting number, the minimum weight of compacta without
  nontrivial convergent sequences and cofinal Kurepa families.
* `CompactCovering` states the Hausdorff versions of the network and image questions.

For consistency questions the definitions give the propositions to realise in a model.
The clopen and double-cover statements use point-set language. This module does not
assert comparison theorems with cohomology or higher derived limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/
