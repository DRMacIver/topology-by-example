/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.Spaces.SetTheoretic.Bundle05
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.Separation

/-!
# Perfectly normal scattered spaces without a clopen basis

If a point and a closed set have no clopen separator, collapse the closed set to a second
point. This reduces the two existence questions to one. The scattered plane under CH gives
the positive consistency direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.ScatteredSeparation

open FrontierMined Conj3ScatteredNormalZD

/-- The two existence questions coincide, although the same example need not work both ways. -/
public theorem op4505_iff_op4504 :
    Vol1ZfcFrontier02T6AndNotTsAndScattered ↔ Vol1ZfcFrontier01T6AndNotZdAndScattered := by
  constructor
  · rintro ⟨X, t, hn, hs, hsc⟩
    exact ⟨X, t, hn, fun h ↦ hs inferInstance, hsc⟩
  rintro ⟨X, t, hn, hz, hsc⟩
  by_contra h
  apply hz
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hU ↦ IsClopen.isOpen hU) fun x U hx hU ↦ ?_
  by_cases he : U = univ
  · exact ⟨univ, isClopen_univ, mem_univ x, he.symm.subset⟩
  have hB : Uᶜ.Nonempty := ssubset_univ_iff_nonempty_compl.mp (lt_of_le_of_ne (subset_univ U) he)
  have hd : Disjoint {x} Uᶜ := Set.disjoint_singleton_left.mpr (not_not.mpr hx)
  by_contra hno
  apply h
  refine ⟨CollapseTwo X {x} Uᶜ, inferInstance,
    perfectlyNormalSpace_collapseTwo isClosed_singleton hU.isClosed_compl hd
      (singleton_nonempty x) hB,
    not_totallySeparatedSpace_collapseTwo hd ?_,
    scatteredSpace_collapseTwo isClosed_singleton hU.isClosed_compl hd (singleton_nonempty x) hB⟩
  rintro ⟨C, hC, hxC, hCU⟩
  exact hno ⟨C, hC, hxC (mem_singleton _), Set.disjoint_compl_right_iff_subset.mp hCU⟩

/-- Under CH the two-line quotient of the scattered plane witnesses the common question. -/
public theorem op4504_of_ch (h : Cardinal.continuum.{0} = ℵ₁) :
    Vol1ZfcFrontier01T6AndNotZdAndScattered :=
  op4505_iff_op4504.mp ⟨CHScattered.Double h, inferInstance, inferInstance,
    CHScattered.Double.not_totallySeparatedSpace h, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.ScatteredSeparation
