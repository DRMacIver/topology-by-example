/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace

/-!
# Sequentially discrete radial and linearly ordered spaces

A sequentially discrete space that is radial or linearly ordered is a P-space. In the linearly
ordered case it is therefore zero-dimensional, totally separated and totally disconnected. This
answers the following questions of the catalogue negatively, with no set-theoretic hypothesis.

* Not a P-space: TBE-OP-7950 (radial), 8168 (linearly ordered).
* Linearly ordered spaces: TBE-OP-8444 (not zero-dimensional), 8469 (not totally separated),
  8231 (not totally disconnected).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace

open FrontierMined

/-! ### P-spaces -/

/-- TBE-OP-7950. A radial sequentially discrete space is a P-space. -/
theorem disproved7950 : ¬ Curated100Frontier7950 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.pSpace_of_radialSpace

/-- TBE-OP-8168. A sequentially discrete linearly ordered space is a P-space. -/
theorem disproved8168 : ¬ Curated100Frontier8168 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-! ### Disconnectedness of linearly ordered spaces -/

/-- TBE-OP-8444. A sequentially discrete linearly ordered space is zero-dimensional. -/
theorem disproved8444 : ¬ Curated100Frontier8444 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.zeroDimensionalSpace_of_orderTopology

/-- TBE-OP-8469. A sequentially discrete linearly ordered space is totally separated. -/
theorem disproved8469 : ¬ Curated100Frontier8469 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology

/-- TBE-OP-8231. A sequentially discrete linearly ordered space is totally disconnected. -/
theorem disproved8231 : ¬ Curated100Frontier8231 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace
