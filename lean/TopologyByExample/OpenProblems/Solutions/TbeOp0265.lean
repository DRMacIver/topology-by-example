/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.OpenProblems.Solutions.TbeOp0265.Main

/-!
# An extremally disconnected Dowker space

Problem TBE-OP-0265 (Rudin's lecture notes, problem B2) asks whether there is an extremally
disconnected Dowker space, that is, a normal `T₁` space that is not countably paracompact and in
which the closure of every open set is open. Dow and van Mill answered yes in ZFC
(*An extremally disconnected Dowker space*, Proc. Amer. Math. Soc. 86 (1982), 669–672).

Their idea, formalized in the helper files:

* Rudin's Dowker space `R` is a normal Hausdorff P-space. Index a Cantor cube by the clopen subsets
  of `R`; the Stone space `K` of its regular open algebra is an extremally disconnected compactum
  (`TbeOp0265/RegularOpenStone.lean`).
* Regular open subsets of a Cantor cube depend on countably many coordinates
  (`TbeOp0265/CantorCube.lean`). Using translations and the P-space property, `R` maps
  continuously into `K` so that every clopen subset of `R` is the trace of a clopen subset of `K`
  (`TbeOp0265/PSpaceLift.lean`).
* By Gleason's theorem `K` embeds in the remainder of the space of ultrafilters on a set `D`;
  the subspace `D ∪ R` is extremally disconnected, normal, and not countably paracompact
  (`TbeOp0265/Main.lean`).

Where Dow and van Mill invoke Efimov's theorem that an extremally disconnected compactum embeds in
some `βκ`, this formalization uses Gleason's projectivity theorem from Mathlib instead. Normality
and the failure of countable paracompactness are checked directly rather than through
`X × [0, 1]`.

## Main results

* `exists_extremallyDisconnected_dowker`: if some normal Hausdorff P-space is not countably
  paracompact, then there is an extremally disconnected Dowker space.
* `proved`: there is an extremally disconnected Dowker space.

The paper of Dow and van Mill and the statement of the problem in Pearl's *Problems from
Topology Proceedings* (p. 106) were read directly in writing these files.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

open TopologyByExample.OpenProblems.PearlTopologyProceedings2

universe u

/-- If a normal Hausdorff P-space is not countably paracompact, then there is an extremally
disconnected Dowker space (in the same universe). -/
theorem exists_extremallyDisconnected_dowker {R : Type u} [TopologicalSpace R] [T2Space R]
    [NormalSpace R] [PSpace R] (hR : ¬ CountablyParacompactSpace R) :
    ∃ (X : Type u) (_ : TopologicalSpace X), IsDowkerSpace X ∧ ExtremallyDisconnected X :=
  ⟨EDSpace R, inferInstance, ⟨inferInstance, inferInstance, not_countablyParacompactSpace R hR⟩,
    inferInstance⟩

/-- **Dow–van Mill.** There is an extremally disconnected Dowker space. -/
theorem proved : RudinB2ExtremallyDisconnectedDowkerSpace :=
  exists_extremallyDisconnected_dowker RudinDowker.not_countablyParacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0265
