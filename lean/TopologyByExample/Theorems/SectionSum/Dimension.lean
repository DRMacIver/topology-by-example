/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Compact
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.SparseTwin042

/-!
# Dimension of a marked sum of compact zero-dimensional spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} [TopologicalSpace K] [CompactSpace K] {p : Ultrafilter ℕ} {a : ℕ → K}

/-- The original topology on a single compact row survives the coarsening. -/
def rowHomeomorph (hp : (p : Filter ℕ) ≤ cofinite) (i : ℕ) :
    K ≃ₜ {x : Space p a | row x = i} where
  toFun y := ⟨put p a (i, y), rfl⟩
  invFun x := (val x.val).2
  left_inv _ := rfl
  right_inv x := by
    apply Subtype.ext
    exact congrArg (fun j ↦ put p a (j, (val x.val).2)) x.property.symm
  continuous_toFun := (continuous_put.comp
    (continuous_const.prodMk continuous_id)).subtype_mk _
  continuous_invFun := by
    have hk : IsCompact {x : Space p a | row x = i} := by
      have he : {x : Space p a | row x = i} = range (fun y : K ↦ put p a (i, y)) := by
        refine Subset.antisymm (fun x hx ↦ ⟨(val x).2, ?_⟩) ?_
        · exact congrArg (fun j ↦ put p a (j, (val x).2)) (show row x = i from hx).symm
        · rintro _ ⟨y, rfl⟩
          exact rfl
      rw [he]
      exact isCompact_range (continuous_put.comp (continuous_const.prodMk continuous_id))
    exact (continuousOn_iff_continuous_domRestrict.mp
      (continuousOn_val hp hk.isCountablyCompact)).snd

theorem countable_dimension (hp : (p : Filter ℕ) ≤ cofinite) [ZeroDimensionalSpace K] :
    CountableDimensionalSpace (Space p a) := by
  refine ⟨fun i ↦ {x | row x = i}, eq_univ_of_forall (fun x ↦ mem_iUnion.mpr ⟨row x, rfl⟩),
    fun i ↦ ?_⟩
  exact (Homeomorph.zeroDimensionalSpace_iff (rowHomeomorph hp i)).mp inferInstance

end

end TopologyByExample.SectionSum
