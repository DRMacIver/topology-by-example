/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Main

/-!
# A metric continuum with no continuous surjection onto its hyperspace of subcontinua

We prove `PearlTopologyProceedings2.PrajsContinuumNoSurjectionOntoSubcontinuaHyperspace`: there is
a metric continuum `X` admitting no continuous surjection onto its hyperspace `C(X)` of
subcontinua with the Vietoris topology. This answers Question 2 of I. Krzemińska and J. R. Prajs,
*On continua whose hyperspace of subcontinua is σ-locally connected*, Topology Appl. 96 (1999)
53–61, as recorded in the Topology Proceedings problem collection.

The result is due to A. Illanes, *A continuum whose hyperspace of subcontinua is not its
continuous image*, Proc. Amer. Math. Soc. 135 (2007), no. 12, 4019–4022, read in the author's
preprint of the same title (dated 7 April 2005); the published version was not read, and the
numbering of properties and claims is that of the preprint. The preprint allows any sequence of
packman continua with a path-lifting property; we use the explicit model of `Defs` and prove the
properties (e)–(h) it needs for that model (the path lifting in the restricted form used), and in
place of the facts the preprint cites from Nadler's *Hyperspaces of Sets* and of its retraction
onto the circle we use direct arguments (see `Hyper`, `Claims` and `Main`). Not claimed as new.

The continuum is the space `X` of `Defs`; `Main.no_surjection` shows that no continuous,
connected-valued map from `X` to `NonemptyCompacts X` takes every connected value, and a
continuous surjection onto `C(X)` would give one, since the passage from the Vietoris hyperspace
of subcontinua to `NonemptyCompacts X` is continuous (`Hyper.continuous_toNC`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.IllanesContinuum

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2083

/-- There is a metric continuum admitting no continuous surjection onto its hyperspace of
subcontinua. -/
theorem proved : PearlTopologyProceedings2.PrajsContinuumNoSurjectionOntoSubcontinuaHyperspace := by
  refine ⟨X, inferInstance, isMetricContinuum, ?_⟩
  rintro ⟨f, hf, hfs⟩
  refine no_surjection ⟨toNC ∘ f, ⟨continuous_toNC.comp hf, fun x => (f x).property, ?_⟩⟩
  intro L hL
  obtain ⟨K, rfl⟩ := exists_toNC_eq L hL
  obtain ⟨x, hx⟩ := hfs K
  exact ⟨x, by simp [hx]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2083
