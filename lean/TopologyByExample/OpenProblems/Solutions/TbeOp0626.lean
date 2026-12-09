/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.TbeOp0626.Closed

/-!
# A countable complete lattice whose Scott topology is not sober

Problem TBE-OP-0626 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 3.3, a question of Jung) asks whether some countable complete lattice has a non-sober
Scott topology. Miao, Xi, Li and Zhao (*Not every countable complete distributive lattice is
sober*, Math. Structures Comput. Sci. 2023) answered yes. This file formalizes a variant of their
construction.

* `TbeOp0626.Poset` builds a countable poset `Pt` made of rows, each a chain and a tree of
  finite words below a top, with extra comparisons from nodes to the tops of gadget rows. As in
  Example 4.1 of Miao–Xi–Li–Zhao, a gadget row is attached to every pair of rows and every
  finite word.
* `TbeOp0626.Lattice` takes the Dedekind–MacNeille completion `DedekindCut Pt`, a complete lattice,
  with its Scott topology. The completion is countable: the left set of a cut is everything, the
  principal ideal of a top, or finite. The set `A` of cuts other than the top is irreducible
  (Lemma 4.3 of Miao–Xi–Li–Zhao) and is not the closure of a point.
* `TbeOp0626.Closed` shows that `A` is Scott closed. A directed family of cuts other than the top
  is bounded by a principal cut, the counterpart of Lemma 4.4 of Miao–Xi–Li–Zhao.

The source differs in two ways. Miao–Xi–Li–Zhao index the rows by natural numbers through fixed
injections and use only pairs `n < m`; here the rows form an inductive type and every ordered
pair of rows has a gadget. They also adjoin a top to the meet-closure of the principal ideals;
here the Dedekind–MacNeille completion plays that role.

The arXiv version of the paper of Miao, Xi, Li and Zhao (arXiv:2205.00250) and the statement of
Question 3.3 in the arXiv version of Xu and Zhao's paper were read directly in writing these files;
the published version of Miao–Xi–Li–Zhao was not consulted.

## Main results

* `proved`: the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

/-- **TBE-OP-0626** holds: the Dedekind–MacNeille completion of `Pt` is a countable complete
lattice whose Scott topology is not sober, since the cuts other than the top form an irreducible
closed set that is not the closure of a point. -/
theorem proved : SpmAndArxivSurveys.XuZhaoCountableCompleteLatticeNonSoberScott := by
  refine ⟨DedekindCut Pt, inferInstance, inferInstance, countable, fun U ↦ ?_, fun hsober ↦ ?_⟩
  · rw [isOpen_iff']
    exact ⟨fun h ↦ ⟨fun x hx y hxy ↦ h.1 hxy hx, fun D hD hdir s hs hsU ↦ h.2 hD hdir hs hsU⟩,
      fun h ↦ ⟨fun x y hxy hx ↦ h.1 x hx y hxy, fun D hD hdir s hs hsU ↦ h.2 D hD hdir s hs hsU⟩⟩
  · obtain ⟨X, hX, -⟩ := hsober A isClosed_A isIrreducible_A
    exact not_closure_singleton_eq_A X hX

end TopologyByExample.OpenProblems.Solutions.TbeOp0626
