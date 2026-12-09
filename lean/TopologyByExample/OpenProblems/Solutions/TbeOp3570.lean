/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.Moscow.CompactSubgroup
public import TopologyByExample.OpenProblems.Solutions.Moscow.Selection
public import TopologyByExample.OpenProblems.Solutions.Moscow.Otightness

/-!
# TBE-OP-3570: feathered Tychonoff paratopological groups are Moscow

We prove `ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharMoscow`, the
second part of Open Problem 6.4.8 of Arhangel'skii and Tkachenko, *Topological Groups and
Related Structures* (2008): a Tychonoff paratopological group containing a nonempty compact set
with a countable neighbourhood base is a Moscow space.

The answer was known. M. Tkachenko, *Report on solutions to open problems from the book
"Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019), item 37,
records an affirmative answer, credited to L.-H. Xie and H.-C. Zhang, *o-Tightness in
paratopological groups*, Topology Appl. 231 (2017), Corollary 4.9. That paper was not obtained
(its abstract was seen only through a summary written by OpenAI Codex). The proof here is the
agents' own: it simplifies an unverified outline written by Codex (no semiregularization, no
quotient groups) and was not compared with the published proof. It is not claimed as new.

## Proof

* `exists_compact_subgroup_nhds_basis`: the compact set yields a compact subgroup `H` with a
  countable neighbourhood base, which is a topological group as a subspace (Ellis–Numakura
  idempotents and a closed-graph argument).
* `exists_countable_subset_closure_iUnion`: in a compact topological group, a family of sets
  each stable under right multiplication by a `Gδ` set containing `1` has a countable subfamily
  with the same closure of the union (closely related to the compact case of a theorem of
  V. V. Uspenskii on families of `G_δ` sets).
* `isMoscowSpace_of_compactSubgroup`: these give countable `o`-tightness at `1`, and hence the
  Moscow property, along the lines of A. V. Arhangel'skii's argument that countable
  `o`-tightness implies the Moscow property for paratopological groups.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3570

open TopologyByExample.OpenProblems.Solutions.Moscow

/-- **TBE-OP-3570** holds: a Tychonoff paratopological group with a nonempty compact subset of
countable character is Moscow. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharMoscow := by
  intro G _ _ hG _ ⟨C, O, hC, hne, hO, hbase⟩
  obtain ⟨H, B, hHc, hHtop, hB, hHbase⟩ := exists_compact_subgroup_nhds_basis hG hC hne hO hbase
  have : CompactSpace H := isCompact_iff_compactSpace.mp hHc
  exact isMoscowSpace_of_compactSubgroup hG H B hB hHbase
    (fun _ X hX => exists_countable_subset_closure_iUnion X hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp3570
