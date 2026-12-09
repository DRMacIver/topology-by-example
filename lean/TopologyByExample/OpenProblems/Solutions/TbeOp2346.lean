/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.HomogeneousED.Theorem

/-!
# TBE-OP-2346: compact subsets of extremally disconnected regular `T₁` quasitopological groups are
finite

Arhangel'skii and Tkachenko (*Topological Groups and Related Structures*, 2008, Open Problem 4.5.3
(regular case), p. 264) ask whether every compact subspace of an extremally disconnected regular
`T₁` quasitopological group is finite. The answer is yes: Reznichenko (*Homogeneous subspaces of
products of extremally disconnected spaces*, Topology Appl. 284 (2020), arXiv:1807.01549, Corollary
4, read directly) proved that every compact subset of a homogeneous extremally disconnected space is
finite, and his introduction states that this answers the question. Left translations of such a
group are homeomorphisms, so the group is homogeneous; `finite_of_isCompact_of_continuous_mul_left`
gives the result for regular `T₁` spaces directly (Reznichenko works with Tychonoff spaces, but a
regular extremally disconnected space has a base of clopen sets and so is Tychonoff). The proof uses
our own reconstructions of Frolík's comparability lemma and of the existence of two Rudin–Keisler
incomparable ultrafilters, where Reznichenko uses Simon's weak P-points; see `Theorem.lean` in
`Solutions/HomogeneousED`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2346

open TopologyByExample.OpenProblems.Solutions.HomogeneousED

/-- **TBE-OP-2346** holds: every compact subspace of an extremally disconnected regular `T₁`
quasitopological group is finite. -/
theorem proved :
    ArhangelskiiTkachenkoGroups1.At453CompactSubspaceExtremallyDisconnectedRegularQuasiFinite :=
  fun _ _ _ _ hG _ _ _ hK ↦
    finite_of_isCompact_of_continuous_mul_left hG.1.1 hK

end TopologyByExample.OpenProblems.Solutions.TbeOp2346
