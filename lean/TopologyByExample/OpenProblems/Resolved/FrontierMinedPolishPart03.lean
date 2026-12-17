/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree
public import TopologyByExample.Theorems.Consolidated.Sweep30Part04
public import TopologyByExample.Theorems.Consolidated.Sweep30Part05
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesOrderDim

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedPolishPart03`

Consolidated from 47 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5390.lean
section _Consolidated_001

/-!
# TBE-OP-5390: the irrational coordinate plane

We prove `PolishSpacesRowMUA3x037NotHasCountableDispersionSetAndCountableDenseHomogH0E7278` (in
`FrontierMined`). The witness is `IrrationalCoordinatePlane`, the plane with `ℚ × ℚ` removed. It
is Polish, has covering dimension at most one (union of two zero-dimensional subspaces), has no
countable dispersion set, and is countable dense homogeneous (proved by a two-color back-and-forth
homeomorphism of `ℝ²` preserving `ℚ × ℚ`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5390

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5390 holds: the irrational coordinate plane realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x037NotHasCountableDispersionSetAndCountableDenseHomogH0E7278 :=
  ⟨IrrationalCoordinatePlane,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.irrPlane_cdh,
    Sweep30F1Witnesses.irrPlane_dimAtMostOne,
    PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5390

end
end _Consolidated_001

-- Source: TbeOp5391.lean
section _Consolidated_002

/-!
# TBE-OP-5391: a Polish dispersion-point space containing RSWSpace

We prove `PolishSpacesRowMUA2x038BiconnectedAndNotCountableDimensional` (in `FrontierMined`). The
witness is `HighDimDispersion`, obtained by collapsing `T × RSWSpace` to a point in
`ClopenTransversalSeed.Space × RSWSpace` with the shortcut metric. It is Polish, has a dispersion
point (hence is biconnected, has a countable dispersion set, and has no isolated points), and
contains `RSWSpace` as a closed slice (hence is neither finite-dimensional nor
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5391

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5391 holds: a Polish dispersion-point space containing RSWSpace realizes the row. -/
theorem proved :
    PolishSpacesRowMUA2x038BiconnectedAndNotCountableDimensional :=
  ⟨Sweep30F1Witnesses.HighDimDispersion,
    inferInstance,
    Sweep30F1Witnesses.hdd_biconnected,
    Sweep30F1Witnesses.hdd_completelyMetrizable,
    Sweep30F1Witnesses.hdd_not_countableDimensional,
    Sweep30F1Witnesses.hdd_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5391

end
end _Consolidated_002

-- Source: TbeOp5396.lean
section _Consolidated_003

/-!
# TBE-OP-5396: the disjoint union of Euclidean spaces R^(n+1)

We prove `PolishSpacesRowMUA3x043CountableDenseHomogeneousAndNotFiniteDimensionalAnH6742F3` (in
`FrontierMined`). The witness is `SigmaEuclid`, the countable disjoint union of the Euclidean
spaces `ℝ^(n + 1)` (`n ∈ ℕ`). It is Polish, countable dense homogeneous (each summand is countable
dense homogeneous and open), countable-dimensional (hence weakly infinite-dimensional), and not
finite-dimensional (the `n`-th summand has covering dimension `n + 1`). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5396

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5396 holds: the disjoint union of Euclidean spaces R^(n+1) realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x043CountableDenseHomogeneousAndNotFiniteDimensionalAnH6742F3 :=
  ⟨Sweep30F1Witnesses.SigmaEuclid,
    inferInstance,
    Sweep30F1Witnesses.sigmaEuclid_completelyMetrizable,
    Sweep30F1Witnesses.sigmaEuclid_cdh,
    Sweep30F1Witnesses.sigmaEuclid_countableDimensional,
    Sweep30F1Witnesses.sigmaEuclid_not_finiteDimensional,
    Sweep30F1Witnesses.sigmaEuclid_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5396

end
end _Consolidated_003

-- Source: TbeOp5400.lean
section _Consolidated_004

/-!
# TBE-OP-5400: the wedge of two pseudo-arcs

We prove `PolishSpacesRowMUA3x048TotallyPathDisconnectedAndFixedPointPropertyAndNotHF7DC85` (in
`FrontierMined`). The witness is `ClosedPointWedge PA PA`, the one-point union of two copies of
the pseudo-arc. It is compact metrizable (hence Polish), connected, totally path-disconnected, has
the fixed-point property (wedge of two spaces with the fixed-point property), is not biconnected
(it contains two disjoint nondegenerate continua), and is not homogeneous (hence not
bihomogeneous), because the wedge point is a cut point whereas no other point disconnects the
space. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5400

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5400 holds: the wedge of two pseudo-arcs realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x048TotallyPathDisconnectedAndFixedPointPropertyAndNotHF7DC85 :=
  ⟨ClosedPointWedge Sweep30F1Witnesses.PA Sweep30F1Witnesses.PA,
    inferInstance,
    Sweep30F1Witnesses.paWedge_completelyMetrizable,
    Sweep30F1Witnesses.paWedge_fpp,
    Sweep30F1Witnesses.paWedge_not_homogeneous,
    Sweep30F1Witnesses.paWedge_separable,
    Sweep30F1Witnesses.paWedge_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5400

end
end _Consolidated_004

-- Source: TbeOp5401.lean
section _Consolidated_005

/-!
# TBE-OP-5401: the wedge of two pseudo-arcs

We prove `PolishSpacesRowMUA4x049ConnectedAndNotBiconnectedAndTotallyPathDisconnectH7E5E79` (in
`FrontierMined`). The witness is `ClosedPointWedge PA PA`, the one-point union of two copies of
the pseudo-arc. It is compact metrizable (hence Polish), connected, totally path-disconnected, has
the fixed-point property (wedge of two spaces with the fixed-point property), is not biconnected
(it contains two disjoint nondegenerate continua), and is not homogeneous (hence not
bihomogeneous), because the wedge point is a cut point whereas no other point disconnects the
space. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5401

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5401 holds: the wedge of two pseudo-arcs realizes the row. -/
theorem proved :
    PolishSpacesRowMUA4x049ConnectedAndNotBiconnectedAndTotallyPathDisconnectH7E5E79 :=
  ⟨ClosedPointWedge Sweep30F1Witnesses.PA Sweep30F1Witnesses.PA,
    inferInstance,
    Sweep30F1Witnesses.paWedge_not_biconnected,
    Sweep30F1Witnesses.paWedge_completelyMetrizable,
    Sweep30F1Witnesses.paWedge_preconnected,
    Sweep30F1Witnesses.paWedge_not_homogeneous,
    Sweep30F1Witnesses.paWedge_separable,
    Sweep30F1Witnesses.paWedge_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5401

end
end _Consolidated_005

-- Source: TbeOp5402.lean
section _Consolidated_006

/-!
# TBE-OP-5402: a Polish dispersion-point space containing RSWSpace

We prove `PolishSpacesRowMUA3x050HasCountableDispersionSetAndNotHasIsolatedPointAndH619B8F` (in
`FrontierMined`). The witness is `HighDimDispersion`, obtained by collapsing `T × RSWSpace` to a
point in `ClopenTransversalSeed.Space × RSWSpace` with the shortcut metric. It is Polish, has a
dispersion point (hence is biconnected, has a countable dispersion set, and has no isolated
points), and contains `RSWSpace` as a closed slice (hence is neither finite-dimensional nor
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5402

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5402 holds: a Polish dispersion-point space containing RSWSpace realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x050HasCountableDispersionSetAndNotHasIsolatedPointAndH619B8F :=
  ⟨Sweep30F1Witnesses.HighDimDispersion,
    inferInstance,
    Sweep30F1Witnesses.hdd_completelyMetrizable,
    Sweep30F1Witnesses.hdd_not_countableDimensional,
    Sweep30F1Witnesses.hdd_hasCountableDispersionSet,
    Sweep30F1Witnesses.hdd_not_hasIsolatedPoint,
    Sweep30F1Witnesses.hdd_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5402

end
end _Consolidated_006

-- Source: TbeOp5403.lean
section _Consolidated_007

/-!
# TBE-OP-5403: a rigid attachment over the countable metric hedgehog times the unit interval

We prove `PolishSpacesRowMUA3x051NotLocallyCompactAndSigmaCompactAndRigid` (in `FrontierMined`).
The witness is `RigidHedgehogI`, the rigid dendrite-attachment space over `Hedgehog × I`. It is
Polish, rigid, σ-compact (as a countable union of compact base subsets and attached dendrite
subtrees), and not locally compact (it contains the non-locally-compact closed subspace
`Hedgehog × I`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5403

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5403 holds: a rigid attachment over the countable metric hedgehog times the unit
interval realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x051NotLocallyCompactAndSigmaCompactAndRigid :=
  ⟨Sweep30F1Witnesses.RigidHedgehogI,
    inferInstance,
    Sweep30F1Witnesses.rigidHedgehogI_completelyMetrizable,
    Sweep30F1Witnesses.rigidHedgehogI_not_locallyCompact,
    Sweep30F1Witnesses.rigidHedgehogI_rigid,
    Sweep30F1Witnesses.rigidHedgehogI_separable,
    Sweep30F1Witnesses.rigidHedgehogI_sigmaCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5403

end
end _Consolidated_007

-- Source: TbeOp5404.lean
section _Consolidated_008

/-!
# TBE-OP-5404: the wedge of the comb space and the closed square

We prove `PolishSpacesRowMUA4x052ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAHBEDAF2` (in
`FrontierMined`). The witness is `ClosedPointWedge CombSpace (I × I)`, the one-point union of the
compact planar comb space with the closed unit square. It is compact metrizable (hence Polish),
connected, not locally connected (the comb space is not), has the fixed-point property (wedge of
two spaces with the fixed-point property), is finite-dimensional (hence countable-dimensional),
and has covering dimension greater than one (it contains `I × I`). A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5404

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5404 holds: the wedge of the comb space and the closed square realizes the row. -/
theorem proved :
    PolishSpacesRowMUA4x052ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAHBEDAF2 :=
  ⟨ClosedPointWedge CombSpace (unitInterval × unitInterval),
    inferInstance,
    Sweep30F1Witnesses.combSq_completelyMetrizable,
    Sweep30F1Witnesses.combSq_preconnected,
    Sweep30F1Witnesses.combSq_not_dimAtMostOne,
    Sweep30F1Witnesses.combSq_finiteDimensional,
    Sweep30F1Witnesses.combSq_not_locallyConnected,
    Sweep30F1Witnesses.combSq_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5404

end
end _Consolidated_008

-- Source: TbeOp5407.lean
section _Consolidated_009

/-!
# TBE-OP-5407: arcless hereditarily decomposable continuum plus two points

We prove `PolishSpacesRowMUA4x055NotConnectedAndTotallyPathDisconnectedAndNotPunctiH0513E4` (in
`FrontierMined`). The witness is `SineInsertionConstruction.Space ⊕ Bool`, the disjoint sum of the
arcless hereditarily decomposable continuum with a two-point discrete space. It is compact
metrizable (hence Polish), disconnected (hence lacking the fixed-point property), totally
path-disconnected, not punctiform (the left summand is a nondegenerate continuum), and has a
countable dispersion set. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5407

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5407 holds: arcless hereditarily decomposable continuum plus two points realizes
the row. -/
theorem proved :
    PolishSpacesRowMUA4x055NotConnectedAndTotallyPathDisconnectedAndNotPunctiH0513E4 :=
  ⟨SineInsertionConstruction.Space ⊕ Bool,
    inferInstance,
    Sweep30F1Witnesses.arclessBool_completelyMetrizable,
    Sweep30F1Witnesses.arclessBool_not_preconnected,
    Sweep30F1Witnesses.arclessBool_hasCountableDispersionSet,
    Sweep30F1Witnesses.arclessBool_not_punctiform,
    Sweep30F1Witnesses.arclessBool_separable,
    Sweep30F1Witnesses.arclessBool_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5407

end
end _Consolidated_009

-- Source: TbeOp5408.lean
section _Consolidated_010

/-!
# TBE-OP-5408: arcless hereditarily decomposable continuum plus two points

We prove `PolishSpacesRowMUA4x056TotallyPathDisconnectedAndNotPunctiformAndHasCountH3B791E` (in
`FrontierMined`). The witness is `SineInsertionConstruction.Space ⊕ Bool`, the disjoint sum of the
arcless hereditarily decomposable continuum with a two-point discrete space. It is compact
metrizable (hence Polish), disconnected (hence lacking the fixed-point property), totally
path-disconnected, not punctiform (the left summand is a nondegenerate continuum), and has a
countable dispersion set. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5408

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5408 holds: arcless hereditarily decomposable continuum plus two points realizes
the row. -/
theorem proved :
    PolishSpacesRowMUA4x056TotallyPathDisconnectedAndNotPunctiformAndHasCountH3B791E :=
  ⟨SineInsertionConstruction.Space ⊕ Bool,
    inferInstance,
    Sweep30F1Witnesses.arclessBool_completelyMetrizable,
    Sweep30F1Witnesses.arclessBool_not_fpp,
    Sweep30F1Witnesses.arclessBool_hasCountableDispersionSet,
    Sweep30F1Witnesses.arclessBool_not_punctiform,
    Sweep30F1Witnesses.arclessBool_separable,
    Sweep30F1Witnesses.arclessBool_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5408

end
end _Consolidated_010

-- Source: TbeOp5410.lean
section _Consolidated_011

/-!
# TBE-OP-5410: the real line plus a convergent sequence

We prove `PolishSpacesRowMUA3x058NotLocallyConnectedAndNotLinearlyOrderableAndEmbedHA6A0DB` (in
`FrontierMined`). The witness is `ℝ ⊕ OnePoint ℕ`, the disjoint sum of the real line with the
one-point compactification of `ℕ`. It is Polish and embeds in `ℝ`, is not locally connected (at
the limit point `∞`), is not countable dense homogeneous (its set of isolated points is not
closed), and is not linearly orderable (a nonempty compact summand in an order topology on `ℝ ⊕ Y`
would have an extreme point in the closure of the `ℝ` summand). A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5410

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5410 holds: the real line plus a convergent sequence realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x058NotLocallyConnectedAndNotLinearlyOrderableAndEmbedHA6A0DB :=
  ⟨ℝ ⊕ OnePoint ℕ,
    inferInstance,
    Sweep30F1Witnesses.realSumOnePointNat_completelyMetrizable,
    Sweep30F1Witnesses.realSumOnePointNat_embeddableInRealLine,
    Sweep30F1Witnesses.realSumOnePointNat_not_linearlyOrderable,
    Sweep30F1Witnesses.realSumOnePointNat_not_locallyConnected,
    Sweep30F1Witnesses.realSumOnePointNat_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5410

end
end _Consolidated_011

-- Source: TbeOp5411.lean
section _Consolidated_012

/-!
# TBE-OP-5411: the wedge of two copies of ℝ^ℕ

We prove `PolishSpacesRowMUA3x059LocallyConnectedAndNowhereLocallyCompactAndNotHomogeneous` (in
`FrontierMined`). The witness is `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)`, two copies of the countable
product of real lines joined at a point. It is Polish, locally connected, path connected, nowhere
locally compact (both summands are), and not homogeneous (hence not bihomogeneous), because the
wedge point is a cut point whereas no other point disconnects the space. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5411

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5411 holds: the wedge of two copies of ℝ^ℕ realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x059LocallyConnectedAndNowhereLocallyCompactAndNotHomogeneous :=
  ⟨ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ),
    inferInstance,
    Sweep30F1Witnesses.realPowerWedge_completelyMetrizable,
    Sweep30F1Witnesses.realPowerWedge_not_homogeneous,
    Sweep30F1Witnesses.realPowerWedge_locallyConnected,
    Sweep30F1Witnesses.realPowerWedge_nowhereLocallyCompact,
    Sweep30F1Witnesses.realPowerWedge_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5411

end
end _Consolidated_012

-- Source: TbeOp5412.lean
section _Consolidated_013

/-!
# TBE-OP-5412: a rigid nowhere locally compact Polish space

We prove `PolishSpacesRowMUA3x060NotLocallyConnectedAndRigidAndWeaklyInfiniteDimensional` (in
`FrontierMined`). The witness is `Spaces.RigidNowhereLocallyCompactPolish.Space`, the punctured
product of Baire space with the rigid dendrite. It is Polish, rigid, nowhere locally compact
(hence not locally compact), disconnected (hence neither contractible nor having the fixed-point
property), not locally connected (each connected component lies inside a vertical fiber with empty
interior), and weakly infinite-dimensional (it embeds in `(ℕ → ℕ) × RigidDendrite`, which is
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5412

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5412 holds: a rigid nowhere locally compact Polish space realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x060NotLocallyConnectedAndRigidAndWeaklyInfiniteDimensional :=
  ⟨Spaces.RigidNowhereLocallyCompactPolish.Space,
    inferInstance,
    Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace,
    Sweep30F1Witnesses.rnlcp_not_locallyConnected,
    Spaces.RigidNowhereLocallyCompactPolish.rigidSpace,
    Spaces.RigidNowhereLocallyCompactPolish.separableSpace,
    Sweep30F1Witnesses.rnlcp_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5412

end
end _Consolidated_013

-- Source: TbeOp5414.lean
section _Consolidated_014

/-!
# TBE-OP-5414: the real line plus a convergent sequence

We prove `PolishSpacesRowMUA3x062NotCountableDenseHomogeneousAndNotLinearlyOrderablHD28C62` (in
`FrontierMined`). The witness is `ℝ ⊕ OnePoint ℕ`, the disjoint sum of the real line with the
one-point compactification of `ℕ`. It is Polish and embeds in `ℝ`, is not locally connected (at
the limit point `∞`), is not countable dense homogeneous (its set of isolated points is not
closed), and is not linearly orderable (a nonempty compact summand in an order topology on `ℝ ⊕ Y`
would have an extreme point in the closure of the `ℝ` summand). A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5414

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5414 holds: the real line plus a convergent sequence realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x062NotCountableDenseHomogeneousAndNotLinearlyOrderablHD28C62 :=
  ⟨ℝ ⊕ OnePoint ℕ,
    inferInstance,
    Sweep30F1Witnesses.realSumOnePointNat_completelyMetrizable,
    Sweep30F1Witnesses.realSumOnePointNat_not_cdh,
    Sweep30F1Witnesses.realSumOnePointNat_embeddableInRealLine,
    Sweep30F1Witnesses.realSumOnePointNat_not_linearlyOrderable,
    Sweep30F1Witnesses.realSumOnePointNat_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5414

end
end _Consolidated_014

-- Source: TbeOp5416.lean
section _Consolidated_015

/-!
# TBE-OP-5416: the wedge of two pseudo-arcs

We prove `PolishSpacesRowMUA3x064TotallyPathDisconnectedAndFixedPointPropertyAndNotHA0F084` (in
`FrontierMined`). The witness is `ClosedPointWedge PA PA`, the one-point union of two copies of
the pseudo-arc. It is compact metrizable (hence Polish), connected, totally path-disconnected, has
the fixed-point property (wedge of two spaces with the fixed-point property), is not biconnected
(it contains two disjoint nondegenerate continua), and is not homogeneous (hence not
bihomogeneous), because the wedge point is a cut point whereas no other point disconnects the
space. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5416

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5416 holds: the wedge of two pseudo-arcs realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x064TotallyPathDisconnectedAndFixedPointPropertyAndNotHA0F084 :=
  ⟨ClosedPointWedge Sweep30F1Witnesses.PA Sweep30F1Witnesses.PA,
    inferInstance,
    Sweep30F1Witnesses.paWedge_not_bihomogeneous,
    Sweep30F1Witnesses.paWedge_completelyMetrizable,
    Sweep30F1Witnesses.paWedge_fpp,
    Sweep30F1Witnesses.paWedge_separable,
    Sweep30F1Witnesses.paWedge_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5416

end
end _Consolidated_015

-- Source: TbeOp5417.lean
section _Consolidated_016

/-!
# TBE-OP-5417: the wedge of two copies of ℝ^ℕ

We prove `PolishSpacesRowMUA3x065PathConnectedAndNowhereLocallyCompactAndNotBihomogeneous` (in
`FrontierMined`). The witness is `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)`, two copies of the countable
product of real lines joined at a point. It is Polish, locally connected, path connected, nowhere
locally compact (both summands are), and not homogeneous (hence not bihomogeneous), because the
wedge point is a cut point whereas no other point disconnects the space. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5417

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5417 holds: the wedge of two copies of ℝ^ℕ realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x065PathConnectedAndNowhereLocallyCompactAndNotBihomogeneous :=
  ⟨ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ),
    inferInstance,
    Sweep30F1Witnesses.realPowerWedge_not_bihomogeneous,
    Sweep30F1Witnesses.realPowerWedge_completelyMetrizable,
    Sweep30F1Witnesses.realPowerWedge_nowhereLocallyCompact,
    Sweep30F1Witnesses.realPowerWedge_pathPreconnected,
    Sweep30F1Witnesses.realPowerWedge_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5417

end
end _Consolidated_016

-- Source: TbeOp5418.lean
section _Consolidated_017

/-!
# TBE-OP-5418: the disjoint union of finite powers of the pseudo-arc

We prove `PolishSpacesRowMUA3x066TotallyPathDisconnectedAndNotFiniteDimensionalAndWH7F8D1A` (in
`FrontierMined`). The witness is `SigmaPA`, the countable disjoint union of the finite powers
`PA^(n + 1)` (`n ∈ ℕ`). It is Polish, totally path-disconnected, weakly infinite-dimensional (it
is countable-dimensional), and not finite-dimensional (the `n`-th summand does not have covering
dimension `≤ n`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5418

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5418 holds: the disjoint union of finite powers of the pseudo-arc realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA3x066TotallyPathDisconnectedAndNotFiniteDimensionalAndWH7F8D1A :=
  ⟨Sweep30F1Witnesses.SigmaPA,
    inferInstance,
    Sweep30F1Witnesses.sigmaPA_completelyMetrizable,
    Sweep30F1Witnesses.sigmaPA_not_finiteDimensional,
    Sweep30F1Witnesses.sigmaPA_separable,
    Sweep30F1Witnesses.sigmaPA_totallyPathDisconnected,
    Sweep30F1Witnesses.sigmaPA_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5418

end
end _Consolidated_017

-- Source: TbeOp5419.lean
section _Consolidated_018

/-!
# TBE-OP-5419: the wedge of the comb space and the closed square

We prove `PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE` (in
`FrontierMined`). The witness is `ClosedPointWedge CombSpace (I × I)`, the one-point union of the
compact planar comb space with the closed unit square. It is compact metrizable (hence Polish),
connected, not locally connected (the comb space is not), has the fixed-point property (wedge of
two spaces with the fixed-point property), is finite-dimensional (hence countable-dimensional),
and has covering dimension greater than one (it contains `I × I`). A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5419

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5419 holds: the wedge of the comb space and the closed square realizes the row. -/
theorem proved :
    PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE :=
  ⟨ClosedPointWedge CombSpace (unitInterval × unitInterval),
    inferInstance,
    Sweep30F1Witnesses.combSq_completelyMetrizable,
    Sweep30F1Witnesses.combSq_preconnected,
    Sweep30F1Witnesses.combSq_countableDimensional,
    Sweep30F1Witnesses.combSq_not_dimAtMostOne,
    Sweep30F1Witnesses.combSq_not_locallyConnected,
    Sweep30F1Witnesses.combSq_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5419

end
end _Consolidated_018

-- Source: TbeOp5420.lean
section _Consolidated_019

/-!
# TBE-OP-5420: the disjoint sum of the real line and the Euclidean plane

We prove `PolishSpacesRowMUA5x068LocallyConnectedAndLocallyCompactAndNotHasIsolatedH3C675B` (in
`FrontierMined`). The witness is `ℝ ⊕ (ℝ × ℝ)`. It is Polish, locally compact, σ-compact, locally
connected, has no isolated points, and is countable dense homogeneous (both summands are). It is
not homogeneous (hence not bihomogeneous), because removing a point disconnects the `ℝ` component
but leaves the `ℝ × ℝ` component connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5420

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5420 holds: the disjoint sum of the real line and the Euclidean plane realizes
the row. -/
theorem proved :
    PolishSpacesRowMUA5x068LocallyConnectedAndLocallyCompactAndNotHasIsolatedH3C675B :=
  ⟨ℝ ⊕ (ℝ × ℝ),
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.realSumPlane_cdh,
    Sweep30F1Witnesses.realSumPlane_not_hasIsolatedPoint,
    Sweep30F1Witnesses.realSumPlane_not_homogeneous,
    Sweep30F1Witnesses.realSumPlane_locallyCompact,
    Sweep30F1Witnesses.realSumPlane_locallyConnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5420

end
end _Consolidated_019

-- Source: TbeOp5424.lean
section _Consolidated_020

/-!
# TBE-OP-5424: the disjoint sum of the real line and the Euclidean plane

We prove `PolishSpacesRowMUA5x072LocallyConnectedAndSigmaCompactAndNotHasIsolatedPoHD1954A` (in
`FrontierMined`). The witness is `ℝ ⊕ (ℝ × ℝ)`. It is Polish, locally compact, σ-compact, locally
connected, has no isolated points, and is countable dense homogeneous (both summands are). It is
not homogeneous (hence not bihomogeneous), because removing a point disconnects the `ℝ` component
but leaves the `ℝ × ℝ` component connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5424

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5424 holds: the disjoint sum of the real line and the Euclidean plane realizes
the row. -/
theorem proved :
    PolishSpacesRowMUA5x072LocallyConnectedAndSigmaCompactAndNotHasIsolatedPoHD1954A :=
  ⟨ℝ ⊕ (ℝ × ℝ),
    inferInstance,
    Sweep30F1Witnesses.realSumPlane_not_bihomogeneous,
    inferInstance,
    Sweep30F1Witnesses.realSumPlane_cdh,
    Sweep30F1Witnesses.realSumPlane_not_hasIsolatedPoint,
    Sweep30F1Witnesses.realSumPlane_locallyConnected,
    inferInstance,
    Sweep30F1Witnesses.realSumPlane_sigmaCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5424

end
end _Consolidated_020

-- Source: TbeOp5426.lean
section _Consolidated_021

/-!
# TBE-OP-5426: the uniform cone over the compactified disjoint cubes

We prove `PolishSpacesRowMUA3x074ConnectedAndNotFiniteDimensionalAndCountableDimensional` (in
`FrontierMined`). The witness is `UniformCone CompactCubes`, the uniform-height cone over the
one-point compactification of the disjoint union of the cubes `[0, 1]^n` (`n ≥ 1`). It is compact
metrizable (hence Polish), contractible (hence path connected and connected),
countable-dimensional (hence weakly infinite-dimensional), and not finite-dimensional (it contains
`CompactCubes` as a closed subspace). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5426

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5426 holds: the uniform cone over the compactified disjoint cubes realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA3x074ConnectedAndNotFiniteDimensionalAndCountableDimensional :=
  ⟨UniformCone CompactCubes,
    inferInstance,
    Sweep30F1Witnesses.coneCubes_completelyMetrizable,
    Sweep30F1Witnesses.coneCubes_preconnected,
    Sweep30F1Witnesses.coneCubes_countableDimensional,
    Sweep30F1Witnesses.coneCubes_not_finiteDimensional,
    Sweep30F1Witnesses.coneCubes_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5426

end
end _Consolidated_021

-- Source: TbeOp5428.lean
section _Consolidated_022

/-!
# TBE-OP-5428: a rigid attachment over the two-torus

We prove `PolishSpacesRowMUA4x076PathConnectedAndNotBiconnectedAndNotContractibleAndRigid` (in
`FrontierMined`). The witness is `RigidTorus`, the rigid dendrite-attachment space over the
two-torus `S¹ × S¹`. It is compact metrizable (hence Polish), rigid, path connected, not
contractible (the torus is a retract of `RigidTorus` and `S¹` is not contractible), and not
biconnected (it contains the nondegenerate continuum `S¹ × S¹` without a dispersion point). A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5428

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5428 holds: a rigid attachment over the two-torus realizes the row. -/
theorem proved :
    PolishSpacesRowMUA4x076PathConnectedAndNotBiconnectedAndNotContractibleAndRigid :=
  ⟨Sweep30F1Witnesses.RigidTorus,
    inferInstance,
    Sweep30F1Witnesses.rigidTorus_not_biconnected,
    Sweep30F1Witnesses.rigidTorus_completelyMetrizable,
    Sweep30F1Witnesses.rigidTorus_not_contractible,
    Sweep30F1Witnesses.rigidTorus_pathPreconnected,
    Sweep30F1Witnesses.rigidTorus_rigid,
    Sweep30F1Witnesses.rigidTorus_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5428

end
end _Consolidated_022

-- Source: TbeOp5429.lean
section _Consolidated_023

/-!
# TBE-OP-5429: a rigid attachment over the uniform cone of disjoint cubes times the unit interval

We prove `PolishSpacesRowMUA3x077RigidAndNotFiniteDimensionalAndWeaklyInfiniteDimensional` (in
`FrontierMined`). The witness is `RigidConeCubesI`, the rigid dendrite-attachment space over
`UniformCone CompactCubes × I`. It is compact metrizable (hence Polish), rigid, weakly
infinite-dimensional (as a countable-dimensional compactum), and not finite-dimensional (it
contains `CompactCubes` as a closed subspace). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5429

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5429 holds: a rigid attachment over the uniform cone of disjoint cubes times the
unit interval realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x077RigidAndNotFiniteDimensionalAndWeaklyInfiniteDimensional :=
  ⟨Sweep30F1Witnesses.RigidConeCubesI,
    inferInstance,
    Sweep30F1Witnesses.rigidConeCubesI_completelyMetrizable,
    Sweep30F1Witnesses.rigidConeCubesI_not_finiteDimensional,
    Sweep30F1Witnesses.rigidConeCubesI_rigid,
    Sweep30F1Witnesses.rigidConeCubesI_separable,
    Sweep30F1Witnesses.rigidConeCubesI_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5429

end
end _Consolidated_023

-- Source: TbeOp5432.lean
section _Consolidated_024

/-!
# TBE-OP-5432: two disjoint copies of the dyadic solenoid times the real line

We prove `PolishSpacesRowMUA4x080NotConnectedAndNotLocallyConnectedAndNotTotallyPatHBB0DB5` (in
`FrontierMined`). The witness is `(S × ℝ) × Bool`, two disjoint copies of the product of the
dyadic solenoid `S` with the real line `ℝ`. It is Polish, disconnected, homogeneous (product of
bihomogeneous spaces), not locally connected (its open continuous image `S` is not), and neither
totally path-disconnected nor totally disconnected (it contains copies of `ℝ`). All facts are
proved in `Sweep30F1Witnesses` and `SolenoidProducts`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5432

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5432 holds: two disjoint copies of the dyadic solenoid times the real line
realizes the row. -/
theorem proved :
    PolishSpacesRowMUA4x080NotConnectedAndNotLocallyConnectedAndNotTotallyPatHBB0DB5 :=
  ⟨(SolenoidProducts.S × ℝ) × Bool,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.solenoidRealBool_not_preconnected,
    Sweep30F1Witnesses.solenoidRealBool_homogeneous,
    Sweep30F1Witnesses.solenoidRealBool_not_locallyConnected,
    inferInstance,
    Sweep30F1Witnesses.solenoidRealBool_not_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5432

end
end _Consolidated_024

-- Source: TbeOp5433.lean
section _Consolidated_025

/-!
# TBE-OP-5433: the union of [0, 1] and the irrationals in [√2 + 1, 3)

We prove `PolishSpacesRowMUA4x081NotTotallyPathDisconnectedAndNotLocallyCompactAndNH8DCF00` (in
`FrontierMined`). The witness is `IntervalPlusIrrationals`, the `G_δ` subspace `[0, 1] ∪ ([√2 + 1,
3) \ ℚ)` of `ℝ`. It is Polish, embeds in `ℝ`, and is linearly orderable by the subspace order from
`ℝ` (since `1` and `√2 + 1` are adjacent). It is neither totally path-disconnected nor totally
disconnected (it contains `[0, 1]`), is not locally compact (its clopen irrational piece is
nowhere locally compact), and is not countable dense homogeneous (its compact summand `[0, 1]` is
not). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5433

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5433 holds: the union of [0, 1] and the irrationals in [√2 + 1, 3) realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA4x081NotTotallyPathDisconnectedAndNotLocallyCompactAndNH8DCF00 :=
  ⟨Sweep30F1Witnesses.IntervalPlusIrrationals,
    inferInstance,
    Sweep30F1Witnesses.intervalPlusIrr_completelyMetrizable,
    Sweep30F1Witnesses.intervalPlusIrr_not_cdh,
    Sweep30F1Witnesses.intervalPlusIrr_linearlyOrderable,
    Sweep30F1Witnesses.intervalPlusIrr_not_locallyCompact,
    Sweep30F1Witnesses.intervalPlusIrr_separable,
    Sweep30F1Witnesses.intervalPlusIrr_not_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5433

end
end _Consolidated_025

-- Source: TbeOp5434.lean
section _Consolidated_026

/-!
# TBE-OP-5434: the square of the pseudo-arc plus two isolated points

We prove `PolishSpacesRowMUA4x082NotConnectedAndTotallyPathDisconnectedAndLocallyCoHA4A5E0` (in
`FrontierMined`). The witness is `(PA × PA) ⊕ Bool`, the disjoint sum of the Cartesian square of
the pseudo-arc with a two-point discrete space. It is compact metrizable (hence Polish and locally
compact), disconnected, totally path-disconnected, and does not have covering dimension at most
one (it contains `PA × PA` as a closed subspace). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5434

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5434 holds: the square of the pseudo-arc plus two isolated points realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA4x082NotConnectedAndTotallyPathDisconnectedAndLocallyCoHA4A5E0 :=
  ⟨(Sweep30F1Witnesses.PA × Sweep30F1Witnesses.PA) ⊕ Bool,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.paSqBool_not_preconnected,
    Sweep30F1Witnesses.paSqBool_not_dimAtMostOne,
    Sweep30F1Witnesses.paSqBool_locallyCompact,
    inferInstance,
    Sweep30F1Witnesses.paSqBool_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5434

end
end _Consolidated_026

-- Source: TbeOp5437.lean
section _Consolidated_027

/-!
# TBE-OP-5437: the countable metric hedgehog

We prove `PolishSpacesRowMUA3x085ContractibleAndFixedPointPropertyAndNotCompact` (in
`FrontierMined`). The witness is `Spaces.CountableMetricHedgehog.Hedgehog`, the countable metric
hedgehog in `ℓ¹`. It is Polish, locally connected, non-compact, not locally compact (every ball
around the origin contains a discrete sequence on distinct spines), contractible (by radial
scaling to the origin) and hence path connected, has the fixed-point property, and has a countable
dispersion set (the origin together with all rational points on the spines). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5437

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5437 holds: the countable metric hedgehog realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x085ContractibleAndFixedPointPropertyAndNotCompact :=
  ⟨Spaces.CountableMetricHedgehog.Hedgehog,
    inferInstance,
    Spaces.CountableMetricHedgehog.not_compact,
    Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace,
    Sweep30F1Witnesses.hedgehog_contractible,
    Spaces.CountableMetricHedgehog.fpp,
    Spaces.CountableMetricHedgehog.separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5437

end
end _Consolidated_027

-- Source: TbeOp5438.lean
section _Consolidated_028

/-!
# TBE-OP-5438: the union of [0, 1] and the irrationals in [√2 + 1, 3)

We prove `PolishSpacesRowMUA4x086NotTotallyDisconnectedAndNotLocallyCompactAndNotCoH4FED55` (in
`FrontierMined`). The witness is `IntervalPlusIrrationals`, the `G_δ` subspace `[0, 1] ∪ ([√2 + 1,
3) \ ℚ)` of `ℝ`. It is Polish, embeds in `ℝ`, and is linearly orderable by the subspace order from
`ℝ` (since `1` and `√2 + 1` are adjacent). It is neither totally path-disconnected nor totally
disconnected (it contains `[0, 1]`), is not locally compact (its clopen irrational piece is
nowhere locally compact), and is not countable dense homogeneous (its compact summand `[0, 1]` is
not). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5438

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5438 holds: the union of [0, 1] and the irrationals in [√2 + 1, 3) realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA4x086NotTotallyDisconnectedAndNotLocallyCompactAndNotCoH4FED55 :=
  ⟨Sweep30F1Witnesses.IntervalPlusIrrationals,
    inferInstance,
    Sweep30F1Witnesses.intervalPlusIrr_completelyMetrizable,
    Sweep30F1Witnesses.intervalPlusIrr_not_cdh,
    Sweep30F1Witnesses.intervalPlusIrr_embeddableInRealLine,
    Sweep30F1Witnesses.intervalPlusIrr_not_locallyCompact,
    Sweep30F1Witnesses.intervalPlusIrr_separable,
    Sweep30F1Witnesses.intervalPlusIrr_not_totallyDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5438

end
end _Consolidated_028

-- Source: TbeOp5443.lean
section _Consolidated_029

/-!
# TBE-OP-5443: two disjoint copies of the dyadic solenoid times the real line

We prove `PolishSpacesRowMUA4x092NotConnectedAndNotLocallyConnectedAndNotTotallyDisH8938C2` (in
`FrontierMined`). The witness is `(S × ℝ) × Bool`, two disjoint copies of the product of the
dyadic solenoid `S` with the real line `ℝ`. It is Polish, disconnected, homogeneous (product of
bihomogeneous spaces), not locally connected (its open continuous image `S` is not), and neither
totally path-disconnected nor totally disconnected (it contains copies of `ℝ`). All facts are
proved in `Sweep30F1Witnesses` and `SolenoidProducts`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5443

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5443 holds: two disjoint copies of the dyadic solenoid times the real line
realizes the row. -/
theorem proved :
    PolishSpacesRowMUA4x092NotConnectedAndNotLocallyConnectedAndNotTotallyDisH8938C2 :=
  ⟨(SolenoidProducts.S × ℝ) × Bool,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.solenoidRealBool_not_preconnected,
    Sweep30F1Witnesses.solenoidRealBool_homogeneous,
    Sweep30F1Witnesses.solenoidRealBool_not_locallyConnected,
    inferInstance,
    Sweep30F1Witnesses.solenoidRealBool_not_totallyDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5443

end
end _Consolidated_029

-- Source: TbeOp5450.lean
section _Consolidated_030

/-!
# TBE-OP-5450: Polish space that is not contractible, has the fixed-point property, and is rigid

We prove
`FrontierMined.PolishSpacesRowMUA3x099NotContractibleAndFixedPointPropertyAndRigid` using
`Sweep30F2Witnesses.RigidRP2`, the rigid dendrite attachment over `RealProjectivePlane` along a
dense injective sequence. It is compact Polish and inherits the fixed-point property from `ℝP²`,
is rigid because punctured `ℝP²` is connected, and retracts onto the non-contractible space `ℝP²`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5450

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5450: `RigidRP2` is a non-contractible rigid Polish space with the fixed-point
property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x099NotContractibleAndFixedPointPropertyAndRigid :=
  ⟨RigidRP2, inferInstance, RigidRP2.isCompletelyMetrizableSpace, RigidRP2.not_contractibleSpace,
    RigidRP2.fixedPointProperty, RigidRP2.rigidSpace, RigidRP2.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5450

end
end _Consolidated_030

-- Source: TbeOp5452.lean
section _Consolidated_031

/-!
# TBE-OP-5452: connected, not totally path-disconnected, not contractible, rigid Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x101ConnectedAndNotTotallyPathDisconnectedAndNotContraH544DD8`
using `Sweep30F2Witnesses.RigidRP2`, the rigid dendrite attachment over `RealProjectivePlane` along
a dense injective sequence. It is Polish, connected (via the fixed-point property), rigid, not
contractible (retracting onto `ℝP²`), and not totally path-disconnected (containing `ℝP²`).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5452

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5452: `RigidRP2` is a connected, non-contractible, rigid, not totally path-disconnected
Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x101ConnectedAndNotTotallyPathDisconnectedAndNotContraH544DD8 :=
  ⟨RigidRP2, inferInstance, RigidRP2.isCompletelyMetrizableSpace, RigidRP2.preconnectedSpace,
    RigidRP2.not_contractibleSpace, RigidRP2.rigidSpace, RigidRP2.separableSpace,
    RigidRP2.not_totallyPathDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5452

end
end _Consolidated_031

-- Source: TbeOp5461.lean
section _Consolidated_032

/-!
# TBE-OP-5461: compact, locally connected, countable-dim, not finite-dim Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x110LocallyConnectedAndCompactAndNotFiniteDimensionalAH18F385`
using `Sweep30F2Witnesses.BouquetOfCubes`, the shrinking bouquet of finite-dimensional cubes
`[0, 1]^(n + 1)` inside the Hilbert cube. It is compact Polish, locally connected,
countable-dimensional (a countable union of finite-dimensional cubes), and not finite-dimensional
(containing closed copies of `[0, 1]^(n + 1)` for every `n`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5461

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5461: `BouquetOfCubes` is a compact, locally connected, countable-dimensional,
infinite-dimensional Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x110LocallyConnectedAndCompactAndNotFiniteDimensionalAH18F385 :=
  ⟨BouquetOfCubes, inferInstance, BouquetOfCubes.compactSpace,
    BouquetOfCubes.isCompletelyMetrizableSpace, BouquetOfCubes.countableDimensionalSpace,
    BouquetOfCubes.not_finiteDimensionalSpace, BouquetOfCubes.locallyConnectedSpace,
    BouquetOfCubes.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5461

end
end _Consolidated_032

-- Source: TbeOp5463.lean
section _Consolidated_033

/-!
# TBE-OP-5463: connected, not contractible, not finite-dim, nowhere locally compact Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x112ConnectedAndNotContractibleAndNowhereLocallyCompacH330CBF`
using `Circle × (ℕ → ℝ)`. Both factors are connected Polish spaces; `Circle` is non-contractible,
while `ℕ → ℝ` is nowhere locally compact and infinite-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5463

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

private theorem not_compact_real : ¬CompactSpace ℝ := fun _ ↦ by
  have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
  obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
  have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self C]

/-- TBE-OP-5463: `Circle × (ℕ → ℝ)` is a connected, non-contractible, infinite-dimensional,
nowhere locally compact Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x112ConnectedAndNotContractibleAndNowhereLocallyCompacH330CBF :=
  by
  have _ : NowhereLocallyCompactSpace (ℕ → ℝ) := piNat_nowhereLocallyCompact not_compact_real
  have hnc : ¬ContractibleSpace (Circle × (ℕ → ℝ)) := fun h ↦
    circle_not_contractible (prod_contractible_iff.1 h).1
  have hnf : ¬FiniteDimensionalSpace (Circle × (ℕ → ℝ)) :=
    prod_not_finiteDimensional_of_right
      (piNat_not_finiteDimensional_of_not_totallyPathDisconnected real_not_totallyPathDisconnected)
  exact ⟨Circle × (ℕ → ℝ), inferInstance, inferInstance, inferInstance, hnc, hnf,
    prod_nowhereLocallyCompact_of_right, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5463

end
end _Consolidated_033

-- Source: TbeOp5464.lean
section _Consolidated_034

/-!
# TBE-OP-5464: locally connected, not contractible, FPP, not homogeneous Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x113LocallyConnectedAndNotContractibleAndFixedPointProH52C819`
using `ClosedPointWedge RealProjectivePlane RealProjectivePlane`. `ℝP²` is compact, locally
connected, Polish, non-contractible, and has the fixed-point property and no cut points, so the
wedge of two copies is locally connected, non-contractible, has the fixed-point property, and is
not homogeneous (the wedge point is a cut point while other points are not).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5464

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses
open TopologicalSpace

/-- TBE-OP-5464: `ClosedPointWedge RealProjectivePlane RealProjectivePlane` is a locally connected,
non-contractible, non-homogeneous Polish space with the fixed-point property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x113LocallyConnectedAndNotContractibleAndFixedPointProH52C819 :=
  by
  have _ : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have _ : MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  have _ : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have _ : Nontrivial RealProjectivePlane := RealProjectivePlane.nontrivial
  have _ : PathConnectedSpace RealProjectivePlane :=
    ⟨inferInstance, RealProjectivePlane.pathPreconnectedSpace.joined⟩
  have _ : PreconnectedSpace RealProjectivePlane := inferInstance
  have _ : LocallyPathConnectedSpace RealProjectivePlane :=
    RealProjectivePlane.locallyPathConnectedSpace
  let _ := metrizableSpaceMetric RealProjectivePlane
  have hX : HasClosedPoint RealProjectivePlane := ⟨⟨Classical.arbitrary _, isClosed_singleton⟩⟩
  obtain ⟨x, hx⟩ := exists_ne (ClosedPointWedge.canonicalBasepoint hX)
  exact ⟨ClosedPointWedge RealProjectivePlane RealProjectivePlane, inferInstance,
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ realProjectivePlane_not_contractible
      (wedge_contractible_left (X := RealProjectivePlane) (Y := RealProjectivePlane)),
    wedge_fixedPointProperty_iff.2
      ⟨realProjectivePlane_fixedPointProperty, realProjectivePlane_fixedPointProperty⟩,
    wedge_not_homogeneous_of_nonCutPoint_left ⟨x, hx, realProjectivePlane_isPreconnected_compl x⟩,
    ClosedPointWedge.locallyConnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5464

end
end _Consolidated_034

-- Source: TbeOp5466.lean
section _Consolidated_035

/-!
# TBE-OP-5466: locally connected, contractible, countable dispersion set, not rigid, not orderable

We prove
`FrontierMined.PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C`
using `Sweep30F2Witnesses.Triod`, the compact T-shaped subspace of `ℝ × ℝ`. It is Polish,
contractible, locally connected, has the rational points as a countable dispersion set, is not
rigid (via vertical reflection), and is not linearly orderable (it does not embed in `ℝ`).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5466

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5466: `Triod` is a contractible, locally connected, non-rigid, non-linearly-orderable
Polish space with a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C :=
  ⟨Triod, inferInstance, Triod.isCompletelyMetrizableSpace, Triod.contractibleSpace,
    Triod.hasCountableDispersionSet, Triod.not_linearlyOrderable, Triod.locallyConnectedSpace,
    Triod.not_rigidSpace, Triod.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5466

end
end _Consolidated_035

-- Source: TbeOp5469.lean
section _Consolidated_036

/-!
# TBE-OP-5469: CDH, not homogeneous, linearly orderable, locally compact, not totally disconnected

We prove
`FrontierMined.PolishSpacesRowMUA5x118NotTotallyDisconnectedAndLocallyCompactAndNotHomogHE785A3`
using `ℤ ⊕ ℝ`. The lexicographic sum order `Sum.Lex ℤ ℝ` induces the disjoint-sum topology, so it
is linearly orderable; it is locally compact Polish, not totally disconnected (containing `ℝ`),
not homogeneous (having both isolated and non-isolated points), and countable dense homogeneous.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5469

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5469: `ℤ ⊕ ℝ` is a locally compact, linearly orderable, countable dense homogeneous,
non-homogeneous, non-totally-disconnected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x118NotTotallyDisconnectedAndLocallyCompactAndNotHomogHE785A3 :=
  ⟨ℤ ⊕ ℝ, inferInstance, inferInstance, lexIntReal_cdh, lexIntReal_not_homogeneous,
    lexIntReal_linearlyOrderable, locallyCompact_sum, inferInstance,
    not_totallyDisconnected_sum_right real_not_totallyDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5469

end
end _Consolidated_036

-- Source: TbeOp5470.lean
section _Consolidated_037

/-!
# TBE-OP-5470: not compact, embeddable in `ℝ`, not locally connected, `σ`-compact, not TD

We prove
`FrontierMined.PolishSpacesRowMUA5x119NotLocallyConnectedAndNotTotallyDisconnectedAndNotH9EBDC3`
using `ℝ ⊕ (ℕ → Bool)`. Both summands are `σ`-compact Polish and embed in `ℝ`; `ℝ` is neither
compact nor totally disconnected, and the Cantor set `ℕ → Bool` is not locally connected.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5470

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5470: `ℝ ⊕ (ℕ → Bool)` is a non-compact, `σ`-compact, not locally connected, not totally
disconnected Polish space embeddable in `ℝ`. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x119NotLocallyConnectedAndNotTotallyDisconnectedAndNotH9EBDC3 :=
  ⟨ℝ ⊕ (ℕ → Bool), inferInstance, not_compact_sum_left not_compactSpace_of_infinite_real,
    inferInstance, sum_embeddableInRealLine_iff.2
      ⟨realLine_embeddableInRealLine, cantorSet_embeddableInRealLine⟩,
    not_locallyConnected_sum_right cantor_not_locallyConnected, inferInstance, sigmaCompact_sum,
    not_totallyDisconnected_sum_left real_not_totallyDisconnected⟩
where
  not_compactSpace_of_infinite_real : ¬CompactSpace ℝ := fun h ↦ by
    have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
    obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
    have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
    rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
    linarith [le_abs_self C]

end TopologyByExample.OpenProblems.Solutions.TbeOp5470

end
end _Consolidated_037

-- Source: TbeOp5474.lean
section _Consolidated_038

/-!
# TBE-OP-5474: locally connected, contractible, dim ≤ 1, not rigid, not embeddable in `ℝ`

We prove
`FrontierMined.PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F`
using `Sweep30F2Witnesses.Triod`, the compact T-shaped subspace of `ℝ × ℝ`. It is Polish,
contractible, locally connected, has covering dimension at most one, is not rigid (via vertical
reflection), and does not embed in `ℝ` by the intermediate value theorem on its three arms.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5474

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5474: `Triod` is a contractible, locally connected, one-dimensional, non-rigid Polish
space that does not embed in `ℝ`. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F :=
  ⟨Triod, inferInstance, Triod.isCompletelyMetrizableSpace, Triod.contractibleSpace,
    Triod.dimAtMostOneSpace, Triod.not_embeddableInRealLine, Triod.locallyConnectedSpace,
    Triod.not_rigidSpace, Triod.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5474

end
end _Consolidated_038

-- Source: TbeOp5475.lean
section _Consolidated_039

/-!
# TBE-OP-5475: rigid, countable-dimensional, not finite-dimensional Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x124RigidAndNotFiniteDimensionalAndCountableDimensional`
using `RigidAttachment (BouquetOfCubes × unitInterval) d`, where `d` is a dense injection into
`BouquetOfCubes × I`. The base `BouquetOfCubes × I` is a compact connected countable-dimensional
Polish space that is not finite-dimensional and has no cut points; attaching a countable dense
family of dendrites yields a rigid, countable-dimensional, infinite-dimensional Polish space.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5475

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses
open TopologyByExample.Spaces.RigidCompactCombAttachment
open TopologicalSpace

/-- TBE-OP-5475: a rigid attachment over `BouquetOfCubes × I` is a rigid, countable-dimensional,
infinite-dimensional Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x124RigidAndNotFiniteDimensionalAndCountableDimensional := by
  have _ : CompactSpace BouquetOfCubes := BouquetOfCubes.compactSpace
  have _ : PolishSpace BouquetOfCubes := BouquetOfCubes.polishSpace
  have _ : PreconnectedSpace BouquetOfCubes := BouquetOfCubes.preconnectedSpace
  have _ : CountableDimensionalSpace BouquetOfCubes := BouquetOfCubes.countableDimensionalSpace
  have _ : Nontrivial BouquetOfCubes := by
    let e := BouquetOfCubes.isClosedEmbedding_blockEmbed 0
    exact ⟨⟨BouquetOfCubes.blockEmbed 0 (fun _ ↦ 0), BouquetOfCubes.blockEmbed 0 (fun _ ↦ 1),
      fun h ↦ by
        have := congrFun (e.injective h) 0
        exact zero_ne_one this⟩⟩
  have _ : CountableDimensionalSpace unitInterval :=
    have _ := unitInterval_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (BouquetOfCubes × unitInterval) := prod_countableDimensional
  have _ : Infinite (BouquetOfCubes × unitInterval) := by
    have _ : Infinite unitInterval := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
    exact Infinite.of_injective
      (fun t : unitInterval ↦ (BouquetOfCubes.blockEmbed 0 (fun _ ↦ 0), t))
      (fun _ _ h ↦ congrArg Prod.snd h)
  obtain ⟨d, hd_inj, hd_dense⟩ := exists_dense_injection (X := BouquetOfCubes × unitInterval)
  have _ : PolishSpace (RigidAttachment (BouquetOfCubes × unitInterval) d) :=
    RigidAttachment.polishSpace
  exact ⟨RigidAttachment (BouquetOfCubes × unitInterval) d, inferInstance, inferInstance,
    rigidAttachment_countableDimensional,
    rigidAttachment_not_finiteDimensional
      (prod_not_finiteDimensional_of_left BouquetOfCubes.not_finiteDimensionalSpace),
    RigidAttachment.rigidSpace preconnected_punctured_product hd_inj hd_dense,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5475

end
end _Consolidated_039

-- Source: TbeOp5477.lean
section _Consolidated_040

/-!
# TBE-OP-5477: embeddable in `ℝ`, no isolated point, not linearly orderable Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x126NotHasIsolatedPointAndNotLinearlyOrderableAndEmbedH3BEF3F`
using `ℝ ⊕ (ℕ → Bool)`. Both summands are Polish, have no isolated points, and embed in `ℝ`,
while `ℝ ⊕ (ℕ → Bool)` admits no compatible linear order. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5477

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5477: `ℝ ⊕ (ℕ → Bool)` is a Polish space without isolated points that embeds in `ℝ`
but is not linearly orderable. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x126NotHasIsolatedPointAndNotLinearlyOrderableAndEmbedH3BEF3F :=
  ⟨ℝ ⊕ (ℕ → Bool), inferInstance, inferInstance,
    sum_embeddableInRealLine_iff.2 ⟨realLine_embeddableInRealLine, cantorSet_embeddableInRealLine⟩,
    fun h ↦ (sum_hasIsolatedPoint_iff.1 h).elim real_not_hasIsolatedPoint
      cantor_not_hasIsolatedPoint,
    realSumCantor_not_linearlyOrderable, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5477

end
end _Consolidated_040

-- Source: TbeOp5484.lean
section _Consolidated_041

/-!
# TBE-OP-5484: compact, locally connected, weakly infinite-dim, not finite-dim Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x133LocallyConnectedAndCompactAndNotFiniteDimensionalAH0DE195`
using `Sweep30F2Witnesses.BouquetOfCubes`, the shrinking bouquet of finite-dimensional cubes
`[0, 1]^(n + 1)` inside the Hilbert cube. It is compact Polish, locally connected,
countable-dimensional (hence weakly infinite-dimensional), and not finite-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5484

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5484: `BouquetOfCubes` is a compact, locally connected, weakly infinite-dimensional,
not finite-dimensional Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x133LocallyConnectedAndCompactAndNotFiniteDimensionalAH0DE195 :=
  ⟨BouquetOfCubes, inferInstance, BouquetOfCubes.compactSpace,
    BouquetOfCubes.isCompletelyMetrizableSpace, BouquetOfCubes.not_finiteDimensionalSpace,
    BouquetOfCubes.locallyConnectedSpace, BouquetOfCubes.separableSpace,
    BouquetOfCubes.weaklyInfiniteDimensionalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5484

end
end _Consolidated_041

-- Source: TbeOp5485.lean
section _Consolidated_042

/-!
# TBE-OP-5485: connected, not contractible, not countable-dim, nowhere locally compact Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540`
using `Circle × (ℕ → ℝ)`. Both factors are connected Polish spaces; `Circle` is non-contractible,
while `ℕ → ℝ` is nowhere locally compact and not weakly infinite-dimensional (hence not
countable-dimensional).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5485

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

private theorem not_compact_real : ¬CompactSpace ℝ := fun _ ↦ by
  have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
  obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
  have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self C]

private theorem piNat_real_not_countableDimensional : ¬CountableDimensionalSpace (ℕ → ℝ) :=
  fun _ ↦ piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected
    real_not_totallyPathDisconnected
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-5485: `Circle × (ℕ → ℝ)` is a connected, non-contractible, not countable-dimensional,
nowhere locally compact Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540 :=
  by
  have _ : NowhereLocallyCompactSpace (ℕ → ℝ) := piNat_nowhereLocallyCompact not_compact_real
  have hnc : ¬ContractibleSpace (Circle × (ℕ → ℝ)) := fun h ↦
    circle_not_contractible (prod_contractible_iff.1 h).1
  exact ⟨Circle × (ℕ → ℝ), inferInstance, inferInstance, inferInstance, hnc,
    prod_not_countableDimensional_of_right piNat_real_not_countableDimensional,
    prod_nowhereLocallyCompact_of_right, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5485

end
end _Consolidated_042

-- Source: TbeOp5489.lean
section _Consolidated_043

/-!
# TBE-OP-5489: totally disconnected, no isolated point, not NLC, not zero-dim Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x138TotallyDisconnectedAndNotZeroDimensionalAndNotNowhHEB808C`
using `(ℕ → Bool) ⊕ CompleteErdos`. Both summands are totally separated (hence totally disconnected)
Polish spaces with no isolated points; `ℕ → Bool` is compact (so the sum is not nowhere locally
compact), while `CompleteErdos` is not zero-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5489

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

private theorem cantor_not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace (ℕ → Bool) := by
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  push Not
  exact ⟨fun _ ↦ false, Set.univ, Filter.univ_mem, isCompact_univ⟩

/-- TBE-OP-5489: `(ℕ → Bool) ⊕ CompleteErdos` is a totally disconnected Polish space with no
isolated points that is neither zero-dimensional nor nowhere locally compact. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x138TotallyDisconnectedAndNotZeroDimensionalAndNotNowhHEB808C :=
  by
  have _ : TotallySeparatedSpace ((ℕ → Bool) ⊕ CompleteErdos) := totallySeparated_sum
  refine ⟨(ℕ → Bool) ⊕ CompleteErdos, inferInstance, inferInstance, ?_, ?_, inferInstance,
    inferInstance, not_zeroDimensional_sum_right CompleteErdos.not_zeroDimensionalSpace⟩
  · rw [sum_hasIsolatedPoint_iff]
    rintro (h | h)
    · exact cantor_not_hasIsolatedPoint h
    · exact completeErdos_not_hasIsolatedPoint h
  · rw [sum_nowhereLocallyCompact_iff]
    exact fun h ↦ cantor_not_nowhereLocallyCompact h.1

end TopologyByExample.OpenProblems.Solutions.TbeOp5489

end
end _Consolidated_043

-- Source: TbeOp5490.lean
section _Consolidated_044

/-!
# TBE-OP-5490: locally connected, not homogeneous, CDH, linearly orderable Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x139LocallyConnectedAndNotHomogeneousAndCountableDenseH6C4CC2`
using `ℤ ⊕ ℝ`. The lexicographic sum order `Sum.Lex ℤ ℝ` induces the disjoint-sum topology, so it
is linearly orderable; it is locally connected Polish, not homogeneous (having both isolated and
non-isolated points), and countable dense homogeneous. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5490

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5490: `ℤ ⊕ ℝ` is a locally connected, linearly orderable, countable dense homogeneous,
non-homogeneous Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x139LocallyConnectedAndNotHomogeneousAndCountableDenseH6C4CC2 :=
  ⟨ℤ ⊕ ℝ, inferInstance, inferInstance, lexIntReal_cdh, lexIntReal_not_homogeneous,
    lexIntReal_linearlyOrderable, locallyConnected_sum, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5490

end
end _Consolidated_044

-- Source: TbeOp5496.lean
section _Consolidated_045

/-!
# TBE-OP-5496: totally separated, no isolated point, not homogeneous, not linearly orderable Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x145TotallySeparatedAndNotHasIsolatedPointAndNotHomogeH471DCD`
using `(ℕ → Bool) ⊕ CompleteErdos`. Both summands are totally separated Polish spaces with no
isolated points; `ℕ → Bool` is zero-dimensional while `CompleteErdos` is not, breaking homogeneity,
and `CompleteErdos` does not embed in `ℝ`, so the second-countable sum is not linearly orderable.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5496

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5496: `(ℕ → Bool) ⊕ CompleteErdos` is a totally separated, non-homogeneous,
non-linearly-orderable Polish space with no isolated points. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x145TotallySeparatedAndNotHasIsolatedPointAndNotHomogeH471DCD :=
  by
  have _ : Nonempty CompleteErdos := ⟨⟨0, fun _ ↦ by simp [CompleteErdos.coordinates]⟩⟩
  refine ⟨(ℕ → Bool) ⊕ CompleteErdos, inferInstance, inferInstance, ?_,
    not_homogeneous_sum_zeroDim_notZeroDim CompleteErdos.not_zeroDimensionalSpace, ?_,
    inferInstance, totallySeparated_sum⟩
  · rw [sum_hasIsolatedPoint_iff]
    rintro (h | h)
    · exact cantor_not_hasIsolatedPoint h
    · exact completeErdos_not_hasIsolatedPoint h
  · rintro ⟨o, ho⟩
    have hemb : EmbeddableInRealLine ((ℕ → Bool) ⊕ CompleteErdos) :=
      secondCountable_linearlyOrderable_embeddableInRealLine ⟨o, ho⟩
    exact completeErdos_not_embeddableInRealLine (sum_embeddableInRealLine_iff.1 hemb).2

end TopologyByExample.OpenProblems.Solutions.TbeOp5496

end
end _Consolidated_045

-- Source: TbeOp5503.lean
section _Consolidated_046

/-!
# TBE-OP-5503: CDH, embeddable in `ℝ`, locally compact, not locally connected, not TPD Polish space

We prove
`FrontierMined.PolishSpacesRowMUA5x152NotLocallyConnectedAndNotTotallyPathDisconnectedAnH7EB9B5`
using `ℝ ⊕ (ℕ → Bool)`. Both summands are locally compact, countable dense homogeneous, and
embeddable in `ℝ`; their sum is CDH since `ℝ` is connected nontrivial and `ℕ → Bool` is totally
disconnected, not locally connected (from the Cantor set), and not totally path-disconnected (from
`ℝ`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5503

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5503: `ℝ ⊕ (ℕ → Bool)` is a locally compact, countable dense homogeneous, not locally
connected, not totally path-disconnected Polish space embeddable in `ℝ`. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x152NotLocallyConnectedAndNotTotallyPathDisconnectedAnH7EB9B5 :=
  ⟨ℝ ⊕ (ℕ → Bool), inferInstance, inferInstance,
    (sum_cdh_iff_of_connected_nontrivial_totallyDisconnected (X := ℝ) (Y := ℕ → Bool)).2
      ⟨realLine_countableDenseHomogeneous, cantorSet_countableDenseHomogeneous⟩,
    sum_embeddableInRealLine_iff.2 ⟨realLine_embeddableInRealLine, cantorSet_embeddableInRealLine⟩,
    locallyCompact_sum, not_locallyConnected_sum_right cantor_not_locallyConnected, inferInstance,
    not_totallyPathDisconnected_sum_left real_not_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5503

end
end _Consolidated_046

-- Source: RigidPseudoArcTree/Problem.lean
section _Consolidated_047

/-!
# A rigid Polish continuum with only constant paths

Each marked point of the tree of pseudo-arcs has a different finite number of
components in its complement. Every unmarked point has a connected complement.
Consequently every homeomorphism fixes the dense set of marks pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RigidPseudoArcTree.Schedule

open RigidPseudoArcTree

/-- A marked point is distinguished by the number of components in its complement. -/
theorem mark_component_count (i k : ℕ) :
    punctureComponentCount (markPoint i k) = 1 + (Nat.pair i k + 1) := by
  classical
  obtain ⟨N, hN, hc, hlate, hcount⟩ := exists_stage_mark_count i k
  have hf := fibre_of_no_late_attachment parent_lt (fun n _ ↦ attachment_ne_base n) hlate
  rw [punctureComponentCount_eq_of_finite_equiv parent_lt hc hf
    (treeStages.puncturePartition hN hc).componentsEquiv]
  simp only [PunctureStages.punctureCount, treeStages]
  apply congrArg (1 + ·)
  refine Eq.trans (congrArg Finset.card ?_) hcount
  exact Finset.filter_congr_decidable _ _ _

/-- Every point outside the set of marks has exactly one puncture component. -/
theorem unmarked_component_count {c : Space} (h : ∀ i k, markPoint i k ≠ c) :
    punctureComponentCount c = 1 := by
  classical
  by_cases hex : ∃ N, c ∈ finiteStage N
  · obtain ⟨N, hc⟩ := hex
    have ha {n : ℕ} (hn : n ≠ 0) : stagePiece parent_lt base attachment n base ≠ c := by
      rw [stagePiece_base parent_lt hn]
      exact h (parent n) (markIndex n)
    have hlate (n : ℕ) (hn : N + 1 ≤ n) := ha (n := n) (by omega)
    have hf := fibre_of_no_late_attachment parent_lt (fun n _ ↦ attachment_ne_base n) hlate
    have hc' := mem_later_stage (Nat.le_succ _) hc
    rw [punctureComponentCount_eq_of_finite_equiv parent_lt hc' hf
      (treeStages.puncturePartition (Nat.succ_pos _) hc').componentsEquiv]
    simp only [PunctureStages.punctureCount, treeStages]
    simp only [Nat.add_eq_left, Finset.card_eq_zero]
    refine (Finset.filter_congr_decidable _ (fun n ↦
      stagePiece parent_lt base attachment n base = c) _).trans ?_
    exact Finset.filter_eq_empty_iff.mpr fun n hn ↦ ha (Finset.mem_Ioo.mp hn).1.ne'
  · exact punctureComponentCount_of_infinite parent_lt (fun N hN ↦ hex ⟨N, hN⟩)

/-- Every homeomorphism fixes the dense set of marks pointwise. -/
theorem rigid : RigidSpace Space := by
  classical
  apply rigidSpace_of_dense_unique_punctureComponentCount denseRange_markPoint
  rintro _ ⟨⟨i, k⟩, rfl⟩ y hy
  change punctureComponentCount y = punctureComponentCount (markPoint i k) at hy
  rw [mark_component_count] at hy
  by_cases hm : ∃ j l, markPoint j l = y
  · obtain ⟨j, l, rfl⟩ := hm
    rw [mark_component_count] at hy
    have hij : (j, l) = (i, k) := multiplicity_injective (Nat.add_left_cancel hy)
    exact congrArg (fun p : ℕ × ℕ ↦ markPoint p.1 p.2) hij
  · rw [unmarked_component_count (fun j l h ↦ hm ⟨j, l, h⟩)] at hy
    omega

end TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5371

open FrontierMined RigidPseudoArcTree RigidPseudoArcTree.Schedule

/-- A tree of pseudo-arcs has the required combination of rigidity and path properties. -/
theorem proved : PolishSpacesRowMUA3x016NotPathConnectedAndTotallyPathDisconnectedAndRigid := by
  let : IsCompletelyMetrizableSpace PseudoArcConstruction.Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  let : PolishSpace Space := polishSpace_attached base parent attachment
  let : TotallyPathDisconnectedSpace PseudoArcConstruction.Space :=
    PseudoArcConstruction.totallyPathDisconnectedSpace
  let : TotallyPathDisconnectedSpace Space := totallyPathDisconnectedSpace_attached _ _ _
  let : Nontrivial Space := (stagePiece_injective (o := base) (attachment := attachment)
    parent_lt 0).nontrivial
  exact ⟨Space, inferInstance, inferInstance,
    fun _ ↦ not_subsingleton Space TotallyPathDisconnectedSpace.subsingleton,
    rigid, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5371

end
end _Consolidated_047
