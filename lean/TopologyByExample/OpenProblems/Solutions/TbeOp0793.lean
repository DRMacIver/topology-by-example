/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Solutions.TbeOp0793.MonotoneMaps
public import TopologyByExample.OpenProblems.Solutions.TbeOp0793.ProjectiveCover
public import TopologyByExample.OpenProblems.Solutions.TbeOp0793.Evaluation

/-!
# A separately continuous function on Baire × compact with no point of joint continuity

Problem TBE-OP-0793 (G. Godefroy, Problem 3.4 in M. Hušek and J. van Mill (eds.), *Recent
Progress in General Topology II*, 2002; originally M. Talagrand, 1985, Problème 3) asks whether
there are a nonempty Baire space `B`, a nonempty compact Hausdorff space `K` and a separately
continuous `f : B × K → ℝ` with no point of joint continuity. Talagrand asked whether every
separately continuous real function on the product of a Baire space and a compact space has a
point of joint continuity; an example as above is a negative answer to his question.

V. Mykhaylyuk and R. Pol (*On a problem of Talagrand concerning separately continuous
functions*, arXiv:1809.05799, v2 2019; published in J. Inst. Math. Jussieu 20 (2021)
1719–1728) construct such an example in ZFC (Theorem 1.2 and the remark after it), and this file
assembles a formalization of their example:

* the Kunen–van Mill–Mills space of nondecreasing maps `ω₂ → ω₁ + 1` is compact Hausdorff and
  covered by closed nowhere dense P-sets (`exists_compact_pSet_cover`);
* a Gleason cover of it, inside the Stone–Čech compactification of the underlying discrete set,
  is compact, Hausdorff, extremally disconnected (so totally disconnected, with the clopen
  separation property `HasFSep`), and is again covered by closed nowhere dense P-sets
  (`exists_fsep_cover`);
* on such a space `K`, the evaluation map on `C(K, {0, 1})`, topologized by agreement on closed
  nowhere dense P-sets, is separately continuous and has no point of joint continuity, and the
  function space is a Baire space (`godefroy_of_fsep`).

The Baire space of the example is moreover Hausdorff and zero-dimensional, hence completely
regular (`EvalSpace.t35Space`), so the example meets the standing convention of the source that
all spaces are completely regular, which the statement here does not impose on `B`.

The arXiv version (v2) of Mykhaylyuk–Pol was read in full. It proves more (no restriction of the
evaluation map to a non-meagre Borel set is continuous), which is not formalized; the absence of
points of joint continuity is proved here directly. The papers of Kunen, van Mill and Mills and
of Gleason were not read: the facts Mykhaylyuk and Pol cite from them are proved here by the
agents' own arguments, using Mathlib's projectivity of Stone–Čech compactifications and its
version of Gleason's minimal-subset lemma (see the imported files). Not claimed as new; not
checked by a human.

## Main results

* `godefroy_of_fsep`: a space `K` as above gives an example.
* `proved`: the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

open TopologyByExample.SpecialPoints TopologyByExample.OpenProblems.RecentProgress2 EvalSpace

/-- A nonempty compact Hausdorff totally disconnected space with `HasFSep` in which every point
lies in a closed nowhere dense P-set gives a nonempty Baire space, a nonempty compact Hausdorff
space and a separately continuous real function on their product with no point of joint
continuity. -/
theorem godefroy_of_fsep (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [TotallyDisconnectedSpace K] [Nonempty K] (hsep : HasFSep K)
    (hK : ∀ x : K, ∃ A : Set K, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A) :
    GodefroyBaireTimesCompactSeparatelyContinuousNoJointContinuity := by
  have hK' : ∀ x : K, ∃ A ∈ NDPSets K, x ∈ A := fun x => by
    obtain ⟨A, h1, h2, h3, h4⟩ := hK x
    exact ⟨A, ⟨h1, h2, h3⟩, h4⟩
  exact ⟨EvalSpace K, K, inferInstance, inferInstance, evalFun,
    ⟨ofMap (ContinuousMap.const K false)⟩, inferInstance, baireSpace hsep, inferInstance,
    inferInstance, continuous_evalFun_left, continuous_evalFun_right hK',
    not_continuousAt_evalFun⟩

/-- **TBE-OP-0793** holds: there are a nonempty Baire space, a nonempty compact Hausdorff space
and a separately continuous real function on their product with no point of joint continuity
(Mykhaylyuk–Pol), a negative answer to Talagrand's question. -/
theorem proved : GodefroyBaireTimesCompactSeparatelyContinuousNoJointContinuity := by
  obtain ⟨X, _, _, _, _, hX⟩ := exists_compact_pSet_cover
  obtain ⟨K, _, _, _, _, _, hsep, hK⟩ := exists_fsep_cover hX
  exact godefroy_of_fsep K hsep hK

end TopologyByExample.OpenProblems.Solutions.TbeOp0793
