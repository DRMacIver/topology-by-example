/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakSelections.Order
public import TopologyByExample.OpenProblems.Solutions.WeakSelections.SeqCompact
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Countably compact Hausdorff spaces with a continuous weak selection are weakly orderable

Problem TBE-OP-2616 (Gutev, *Selections and hyperspaces*, in *Recent Progress in General
Topology III*, Problem 3.10, Hausdorff case, credited there to Artico, Marconi, Pelant, Rotter
and Tkachenko) asks whether every countably compact Hausdorff space with a continuous weak
selection is weakly orderable. Motooka proved that it is (K. Motooka, *Weak selections and
countable compactness*, Topology Proc. 53 (2019), Thm 1.5; read in full), answering the question
in the form posed by Buhagiar and Gutev (Math. Slovaca 63 (2013), Question 1). Motooka notes
that the variant for separately continuous weak selections remains open; the problem formalized
here asks for a continuous one.

A space is weakly orderable when some linear order has all its open rays open, that is, when
its order topology is coarser than the given topology; this is the definition used by Artico et
al. and by Motooka. The hypothesis `HasWeakSelection` asks for a continuous symmetric selection
on `X × X`; the source asks for continuity on the hyperspace of at most two-point sets with the
Vietoris topology. Since `(x, y) ↦ {x, y}` is continuous, the source's hypothesis implies ours,
and the proof uses only continuity on `X × X`.

The proof follows Motooka's, with these departures:

* `WeakSelections/SeqCompact.lean`: the space is sequentially compact (van Douwen's theorem, as
  quoted by Motooka; van Douwen's paper was not read, and the proof there is a reconstruction
  made for this file, by the infinite Ramsey theorem for pairs);
* `WeakSelections/RayUniform.lean`: Motooka's Lemma 3.1, proved only for neighbourhoods that are
  open rays, without the regularity of the selection topology (Gutev and Nogura) that Motooka
  uses;
* `WeakSelections/Order.lean`: Motooka and Yamauchi's construction of a coarser linear order
  from (ray-)local uniformity, read only in the authors' RIMS Kôkyûroku announcement, where one
  step (Fact 3.4) is only sketched; its proof there is a reconstruction from the sketch.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2616

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.WeakSelections

/-- **Motooka.** A countably compact Hausdorff space with a continuous weak selection is weakly
orderable. -/
theorem isWeaklyOrderable_of_countablyCompact {X : Type*} [TopologicalSpace X] [T2Space X]
    [CountablyCompactSpace X] (h : HasWeakSelection X) : IsWeaklyOrderable X := by
  obtain ⟨R, hR, hS⟩ := exists_tourn_sep h
  have := seqCompactSpace_of_tourn hR hS
  exact isWeaklyOrderable_of_rayLU hR (hS.isClosed_ge hR) (hS.isClosed_le hR) (rayLU hR hS)
    (rayLU_flip hR hS)

/-- TBE-OP-2616 has a positive answer. -/
theorem proved : RecentProgress3Part2.ArticoCountablyCompactHausdorffWeakSelectionWeaklyOrderable :=
  by
  intro X _ _ _ h
  exact isWeaklyOrderable_of_countablyCompact h

end TopologyByExample.OpenProblems.Solutions.TbeOp2616
