/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Spaces.TodorcevicStrongS
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.Separation
import TopologyByExample.OpenProblems.Resolved.PowerHomogeneous
import TopologyByExample.OpenProblems.Resolved.GraphCompactum

/-!
# A hereditarily separable homogeneous compactum which is not perfectly normal

If the bounding number is `ℵ₁`, then Todorčević's locally compact, locally countable refinement
of a scale has hereditarily separable finite powers and is not Lindelöf. It has a first countable
zero-dimensional compactification with a dense set of isolated points, and the countable power of
that compactification is homogeneous, hereditarily separable and not hereditarily Lindelöf. A
perfectly normal compactum is hereditarily Lindelöf.

Under the continuum hypothesis such a compactum was constructed by R. de la Vega and K. Kunen,
*A compact homogeneous S-space*, Topology Appl. 136 (2004), arXiv:math/0303239. The strong S-space
used here is from S. Todorčević, *Partition problems in topology* (1989).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PowerHomogeneous

private abbrev T := TodorcevicStrongSSpace

/-- The scale, coded in the Cantor set. -/
private noncomputable def code (x : T) : GraphCompactum.Cantor :=
  fun p ↦ decide (TodorcevicStrongS.chosenScale x p.1 = p.2)

private theorem continuous_code : Continuous code :=
  continuous_pi fun p ↦ (continuous_of_discreteTopology (f := fun m : ℕ ↦ decide (m = p.2))).comp
    ((continuous_apply p.1).comp (TodorcevicStrongS.Space.continuous_code _ _))

private theorem injective_code (hb : CardinalCharacteristics.boundingNumber = ℵ₁) :
    Function.Injective code := fun x y h ↦
  TodorcevicStrongS.injective_of_eventually_increasing _
    (TodorcevicStrongS.chosenScale_spec hb).2.1 (funext fun n ↦ by
      have := congrFun h (n, TodorcevicStrongS.chosenScale y n)
      simpa [code] using this)

/-- If the bounding number is `ℵ₁`, then there is a compact homogeneous hereditarily separable
space which is not perfectly normal. -/
theorem op1795_of_bounding (hb : CardinalCharacteristics.boundingNumber = ℵ₁) :
    ¬ RecentProgress3Part1.HomogeneousCompactHereditarilySeparablePerfectlyNormal := by
  intro hP
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  have := TodorcevicStrongSSpace.zeroDimensionalSpace hb
  have := TodorcevicStrongSSpace.scatteredSpace
  have : Uncountable T := not_countable_iff.1 TodorcevicStrongSSpace.not_countable
  let S := GraphCompactum.Compactum code
  have := GraphCompactum.firstCountable continuous_code (injective_code hb)
  have hincl : IsEmbedding (GraphCompactum.incl code) :=
    GraphCompactum.isEmbedding_incl continuous_code
  have : Nontrivial S := hincl.injective.nontrivial
  have := hP (ℕ → S) inferInstance inferInstance
    (homogeneous_power (GraphCompactum.denseIsolated continuous_code))
    (GraphCompactum.countable_power fun n ↦
      ⟨TodorcevicStrongSSpace.separableSpace_finite_power_subtype hb n⟩)
  have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace (X := ℕ → S)
  let f (x : T) (_ : ℕ) : S := GraphCompactum.incl code x
  have hf : IsEmbedding f := .of_comp (continuous_pi fun _ ↦ hincl.continuous)
    (continuous_apply 0) hincl
  refine TodorcevicStrongSSpace.not_lindelofSpace ⟨?_⟩
  rw [hf.isInducing.isLindelof_iff]
  exact HereditarilyLindelofSpace.isLindelof _

end TopologyByExample.OpenProblems.Resolved.PowerHomogeneous
