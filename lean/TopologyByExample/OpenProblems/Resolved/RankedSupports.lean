/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.GeneralAndOrdered
import TopologyByExample.OpenProblems.Resolved.Opit2Ch01To17
import TopologyByExample.Spaces.RankedSupports
import TopologyByExample.Spaces.OscillatingSupports
import TopologyByExample.Theorems.TinyBundle004

/-!
# D-space questions answered by the space of ranked supports

The same Lindelöf subspace of a Cantor cube witnesses the failures for
several weaker covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RankedSupports

open TopologyByExample.RankedSupports SetTheoreticFlagship GeneralAndOrdered Opit2Ch01To17

attribute [local instance] TopologyByExample.RankedSupports.lindelof

/-- TBE-OP-0012. A regular Lindelöf Hausdorff space need not be a D-space. -/
theorem op0012 : ¬ VanDouwenLindelofDSpace :=
  fun h ↦ not_vanDouwenDSpace (h Space inferInstance inferInstance lindelof)

/-- TBE-OP-0152. The oscillating variant is hereditarily Lindelöf. -/
theorem op0152 : ¬ EisworthHereditarilyLindelofIsDSpace := by
  have : ZeroDimensionalSpace OscillatingSupports.Space := OscillatingSupports.zeroDimensional
  exact fun h ↦ OscillatingSupports.not_vanDouwenDSpace
    (h OscillatingSupports.Space inferInstance inferInstance
      OscillatingSupports.hereditarilyLindelof)

/-- TBE-OP-0269. Even paracompact Hausdorff spaces can fail the D-space property. -/
theorem op0269 : ¬ GruenhageParacompactDSpace :=
  fun h ↦ not_vanDouwenDSpace
    (h Space inferInstance ParacompactSpace.of_regularSpace_of_lindelofSpace)

/-- TBE-OP-0297. A regular subparacompact non-D-space. -/
theorem op0297 : EisworthSubparacompactNonDSpace :=
  ⟨Space, inferInstance, inferInstance, inferInstance,
    SigmaDiscreteClosedRefinable.of_regularSpace_of_lindelofSpace Space, not_vanDouwenDSpace⟩

/-- TBE-OP-0798. A regular metacompact non-D-space. -/
theorem op0798 : EisworthMetacompactNonDSpace :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, not_vanDouwenDSpace⟩

/-- TBE-OP-0978. Subparacompactness does not suffice either. -/
theorem op0978 : ¬ GruenhageSubparacompactDSpace := by
  obtain ⟨X, t, hr, ht, hs, hn⟩ := op0297
  exact fun h ↦ hn (h X hr ht hs)

/-- TBE-OP-1816. The space is countably metacompact and weakly θ-refinable. -/
theorem op1816 : ¬ ArhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace :=
  fun h ↦ not_vanDouwenDSpace (h Space inferInstance inferInstance
    (TbeOp1816.isWeaklyThetaRefinable_of_lindelofSpace Space))

/-- TBE-OP-3053. The space is screenable and Tychonoff. -/
theorem op3053 : ¬ EisworthScreenableTychonoffIsDSpace :=
  fun h ↦ not_vanDouwenDSpace
    (h Space inferInstance (TbeOp3053.isScreenable_of_lindelofSpace Space))

end TopologyByExample.OpenProblems.Solutions.RankedSupports
