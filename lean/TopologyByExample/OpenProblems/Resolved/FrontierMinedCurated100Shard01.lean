/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import TopologyByExample.Spaces.CountableDeletionApex
public import TopologyByExample.Spaces.DiagonalSequenceLine
public import TopologyByExample.Spaces.DiscreteErdosStars
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.LargeRigidTree
public import TopologyByExample.Spaces.ListDispersion
public import TopologyByExample.Spaces.NonseparableRigidCW
public import TopologyByExample.Spaces.PuncturedRigidSquareSum
public import TopologyByExample.Spaces.RigidRationalSequence
public import TopologyByExample.Spaces.RigidTreeExtensions
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.RigidTreeRefinement
public import TopologyByExample.Spaces.RigidTreeWithApex
import TopologyByExample.Theorems.FullNormality

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01`

Consolidated from 13 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp6651.lean
section _Consolidated_001

/-!
# Rigidity and separation in a tree layer

The clopen sets of the rigid layer separate any two distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6651

open FrontierMined RigidTreeLayer

/-- TBE-OP-6651. A nontrivial rigid totally disconnected space exists. -/
theorem op6651 : Curated100Frontier6651 :=
  ⟨X, inferInstance, nontrivialX, rigid, inferInstance⟩

/-- TBE-OP-6652. The same example is totally separated. -/
theorem op6652 : Curated100Frontier6652 :=
  ⟨X, inferInstance, nontrivialX, rigid, totallySeparated⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6651

end
end _Consolidated_001

-- Source: TbeOp6653.lean
section _Consolidated_002

/-!
# A sequentially discrete space with a dispersion point

The countable-deletion space with an apex, `TopologyByExample.CountableDeletionApex`,
is nontrivial, has a dispersion point and is sequentially discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologyByExample.CountableDeletionApex

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6653

/-- The example answers TBE-OP-6653 affirmatively. -/
theorem op6653 : FrontierMined.Curated100Frontier6653 :=
  ⟨CountableDeletionApex, inferInstance, nontrivial, hasDispersionPoint, sequentiallyDiscreteSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6653

end
end _Consolidated_002

-- Source: TbeOp6655.lean
section _Consolidated_003

/-!
# An ultraconnected space with two inequivalent paths

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655

open FrontierMined FiniteSupportExtension

/-- TBE-OP-6655. The finite support extension of the real line contains a compact interval
and admits two paths with common endpoints that are not homotopic relative to the endpoints. -/
theorem op6655 : Curated100Frontier6655 :=
  ⟨FiniteSupportExtension ℝ, inferInstance, inferInstance, not_anticompact_real,
    not_simplyConnected_real⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655

end
end _Consolidated_003

-- Source: TbeOp6664.lean
section _Consolidated_004

/-!
# A biconnected topological group of cardinality continuum

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6664

open FrontierMined BiconnectedGroups

/-- TBE-OP-6664. A rational subgroup of a product of planes is biconnected and
has cardinality continuum. -/
theorem op6664 : Curated100Frontier6664 :=
  ⟨Example, inferInstance, inferInstance, inferInstance, cardinal_example.not_lt⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6664

end
end _Consolidated_004

-- Source: TbeOp6671.lean
section _Consolidated_005

/-!
# A rigid zero-dimensional space failing full normality

The rational sequence space embeds as a closed subspace, so normality already fails.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6671

open FrontierMined RigidRationalSequence

/-- TBE-OP-6671. A rigid zero-dimensional space need not be fully normal. -/
theorem op6671 : Curated100Frontier6671 :=
  ⟨Space, inferInstance, rigid, zeroDimensional,
    fun h ↦ not_normal (normalSpace_of_fullyNormalSpace h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6671

end
end _Consolidated_005

-- Source: TbeOp6672.lean
section _Consolidated_006

/-!
# A rigid totally separated space failing full normality

The refined tree has a closed first level that cannot be separated from the root.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672

open FrontierMined RigidTreeRefinement

/-- TBE-OP-6672. Full normality can fail in a rigid totally separated space. -/
theorem op6672 : Curated100Frontier6672 :=
  ⟨X, inferInstance, rigid, totallySeparated, fun h ↦ not_fullyT4 h.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672

end
end _Consolidated_006

-- Source: TbeOp6674.lean
section _Consolidated_007

/-!
# A metrizable rigid space without a countable base

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6674

open PuncturedRigidSquareSum

/-- The sum of the boundary punctures of the rigid square answers TBE-OP-6674. -/
theorem op6674 : FrontierMined.Curated100Frontier6674 :=
  ⟨Space, inferInstance, metrizableSpace, rigidSpace, not_secondCountableTopology⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6674

end
end _Consolidated_007

-- Source: TbeOp6691.lean
section _Consolidated_008

/-!
# A rigid space with a dispersion point and an infinite compact subset

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6691

open FrontierMined RigidTreeExtensions

/-- The open extension of the rigid tree layer is itself infinite and compact. -/
theorem op6691 : Curated100Frontier6691 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_anticompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6691

end
end _Consolidated_008

-- Source: TbeOp6697.lean
section _Consolidated_009

/-!
# A rigid totally separated space that fails to be Lindelöf

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6697

open FrontierMined LargeRigidTree

/-- TBE-OP-6697. The rigid tree indexed by the reals has an uncountable closed discrete set. -/
theorem op6697 : Curated100Frontier6697 :=
  ⟨Space ℝ, inferInstance, rigid, inferInstance, not_lindelof ℝ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6697

end
end _Consolidated_009

-- Source: TbeOp6698.lean
section _Consolidated_010

/-!
# A nonseparable rigid CW-complex

Attach a different infinite number of cells at each point. The number can be recovered
from the topology, so every self-homeomorphism is the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6698

open NonseparableRigidCW

/-- A rigid CW-complex need not be separable. -/
theorem op6698 : FrontierMined.Curated100Frontier6698 :=
  ⟨cellData.X, inferInstance, inferInstance, inferInstance, cellData.not_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6698

end
end _Consolidated_010

-- Source: TbeOp6700.lean
section _Consolidated_011

/-!
# A dispersion point and failure of the fixed-point property

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700

/-- TBE-OP-6700. Deletion of the first word gives a fixed-point-free continuous self-map
of a countable T₁ space with a dispersion point. -/
theorem op6700 : FrontierMined.Curated100Frontier6700 :=
  ⟨ListDispersion.Space, inferInstance, inferInstance, inferInstance,
    ListDispersion.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700

end
end _Consolidated_011

-- Source: TbeOp6720.lean
section _Consolidated_012

/-!
# Large completely metrizable spaces with a dispersion point

The Erdős star over the discrete double power set of the reals is a biconnected,
completely metrizable space with a σ-locally finite base and no countable base; the
witnesses are `DoublePowerSetErdosStar` and `PowerSetErdosStar` from the library.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6720

open FrontierMined

/-- TBE-OP-6720. A biconnected space with a σ-locally finite base failing ccc. -/
theorem op6720 : Curated100Frontier6720 := by
  let := DoublePowerSetErdosStar.hasDispersionPoint
  exact ⟨DoublePowerSetErdosStar, inferInstance, inferInstance,
    sigmaLocallyFiniteBase_of_pseudoMetricSpace, DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-6723. A biconnected metrizable space with no countable base. -/
theorem op6723 : Curated100Frontier6723 := by
  let := DoublePowerSetErdosStar.hasDispersionPoint
  refine ⟨DoublePowerSetErdosStar, inferInstance, inferInstance, inferInstance, ?_⟩
  intro h
  exact DoublePowerSetErdosStar.not_weightAtMostContinuum
    CompactHausdorff.secondCountable_weightAtMostContinuum

end TopologyByExample.OpenProblems.Solutions.TbeOp6720

end
end _Consolidated_012

-- Source: TbeOp6724.lean
section _Consolidated_013

/-!
# A locally compact submetrizable space failing countable metacompactness

The diagonal sequence line `TopologyByExample.DiagonalSequenceLine` is functionally
Hausdorff and locally compact but not countably metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologyByExample.DiagonalSequenceLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6724

/-- A functionally Hausdorff locally compact space failing countable metacompactness. -/
theorem op6724 : FrontierMined.Curated100Frontier6724 :=
  ⟨DiagonalSequenceLine, inferInstance, functionallyHausdorffSpace, locallyCompactSpace,
    not_countablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6724

end
end _Consolidated_013
