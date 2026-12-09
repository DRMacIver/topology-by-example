/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable
public import TopologyByExample.OpenProblems.Solutions.TbeOp2007.SubmetrizableDieudonne

/-!
# TBE-OP-2007: first-countable Tychonoff paratopological groups are Dieudonné complete

Problem 8.8 of Tkachenko's chapter of *Recent Progress in General Topology III* (Problem 6.9.1 of
Arhangel'skiĭ and Tkachenko, *Topological Groups and Related Structures*) asks whether every
first-countable Tychonoff paratopological group is Dieudonné complete. M. Tkachenko's report on
solutions to the book's open problems (Questions Answers Gen. Topology 37 (2019), items 40 and
41, read) records the answer yes, crediting T. Banakh and A. Ravsky (*Each regular
paratopological group is completely regular*, Proc. Amer. Math. Soc. 145 (2017); arXiv:1410.1504,
read). Their Corollary 8 says that every Hausdorff first-countable paratopological group is
submetrizable, and a Tychonoff submetrizable space is Dieudonné complete. The latter is a
standard fact, stated without proof by F. Lin and C. Liu (*On paratopological groups*,
arXiv:1302.4190, after Corollary 3.9, read), who note that it bears on this question; the proof
of it formalized here is our own write-up of a standard argument.

Both ingredients are formalized: the first in
`TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable` (already in the library),
the second in `TopologyByExample.OpenProblems.Solutions.SubmetrizableDieudonne`.

Here Dieudonné completeness (`RecentProgress3Part2.IsDieudonneComplete`) means being `T₃.₅`
and having a complete uniformity inducing the topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2007

open TopologyByExample.OpenProblems

/-- **TBE-OP-2007** holds: every first-countable Tychonoff paratopological group is Dieudonné
complete. -/
theorem proved :
    RecentProgress3Part2.ArhangelskiiTkachenkoFirstCountableTychonoffParatopDieudonneComplete := by
  intro G _ _ hG _ _
  have := ParatopologicalSubmetrizable.submetrizableSpace hG
  exact ⟨inferInstance, SubmetrizableDieudonne.exists_completeSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2007
