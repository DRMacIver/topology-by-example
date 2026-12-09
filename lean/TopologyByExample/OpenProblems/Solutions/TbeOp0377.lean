/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Theorems.Metacompactness

/-!
# TBE-OP-0377: a hereditarily normal Dowker space in ZFC

Problem 45 of Watson's chapter of *Open Problems in Topology* (van Mill and Reed, eds., 1990)
asks whether ZFC proves the existence of a hereditarily normal Dowker space, that is, a
hereditarily normal `T₁` space that is not countably paracompact. Z. Balogh answered yes
(*A small Dowker space in ZFC*, Proc. Amer. Math. Soc. 124 (1996), 2555–2560): he constructed
in ZFC a hereditarily normal, σ-relatively discrete space of cardinality continuum whose product
with the unit interval is not normal.

**This file contains no new mathematics.** All of the work is in the library's existing
formalization of Balogh's construction (`TopologyByExample.Spaces.BaloghLayers` and
`TopologyByExample.Spaces.BaloghSpaces`), which defines the space `TopologyByExample.Balogh.Space`
and proves that it is `T₁`, that it is completely normal (separated sets have disjoint
neighbourhoods, which is equivalent to hereditary normality), and that it is not countably
metacompact. Since a countably paracompact space is countably metacompact and a completely normal
space is normal, this file only assembles those facts into the catalogue statement.

Watson's problem was read directly. Balogh's paper itself was not read: its abstract was seen
only through a search summary. That his space was built to be hereditarily normal is also
stated in the introduction of P. Nyikos, *A screenable, σ-relatively discrete Dowker space*
(manuscript on the author's web page, read). Hereditary normality is not taken on trust from
these sources: it is proved in the library's formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0377

open TopologyByExample.OpenProblems.SetTheoreticFlagship

/-- **TBE-OP-0377** holds: Balogh's space is a hereditarily (completely) normal Dowker space,
constructed in ZFC. -/
theorem proved : HereditarilyNormalDowkerSpaceZfc :=
  ⟨Balogh.Space, inferInstance,
    ⟨inferInstance, inferInstance, fun _ ↦ Balogh.not_countablyMetacompactSpace inferInstance⟩,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0377
