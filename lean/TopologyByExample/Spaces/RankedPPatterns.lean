/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPLeaves
public import TopologyByExample.Spaces.RankedPSparseCovers

/-!
# A closed discrete set of the size of the continuum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open OpenProblems

variable {I : Type} {F : Set (Set I)}

/-- The points using only coordinates in a given set. -/
def supported (F : Set (Set I)) (K : Set I) : Set (Row F) := {x | x.val ⊆ K}

theorem supported_closed (K : Set I) : IsClosed (supported F K) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x hx
  obtain ⟨i, hi, hn⟩ := Set.not_subset.mp hx
  exact ⟨{i}, countable_singleton _, fun y h hsub ↦ hn (hsub ((h i rfl).mpr hi))⟩

theorem supported_discrete {K : Set I} (hk : K.Countable) : IsDiscrete (supported F K) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨box x K, (box_clopen x hk).isOpen, ?_⟩
  refine Set.Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_box, hx⟩)
  rintro y ⟨hy, hs⟩
  exact Row.ext (Set.ext fun i ↦ ⟨fun h ↦ (hy i (hs h)).mp h, fun h ↦ (hy i (hx h)).mpr h⟩)

variable (A : Type) [Nonempty A] (q : Mode)

theorem closed_discrete_continuum :
    ∃ D : Set (Space A q), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨K, hk, he⟩ := independent A
  refine ⟨supported (family A q) K, supported_closed _, supported_discrete hk.1, ?_⟩
  rw [← two_power_aleph0, ← he, ← mk_powerset]
  let f (S : 𝒫 K) : supported (family A q) K :=
    ⟨includeSet A q ⟨S.val, hk.1.mono S.property, S.property.trans hk.2⟩, S.property⟩
  exact mk_le_of_injective (f := f) (fun _ _ h ↦
    Subtype.ext (congrArg Row.val (congrArg Subtype.val h)))

theorem degree_lb : 𝔠 ≤ topLindelofDegree (Space A q) := by
  obtain ⟨D, hc, hd, hD⟩ := closed_discrete_continuum A q
  exact hD.trans ((coverBound_iff.mpr le_rfl).discrete hc hd)

theorem sparse_degree : topLindelofDegree (Space A .sparse) = 𝔠 :=
  le_antisymm (sparse_degree_le A) (degree_lb A .sparse)

theorem sparse_degree_iff_ch :
    topLindelofDegree (Space A .sparse) ≤ ℵ₁ ↔ (𝔠 : Cardinal.{0}) = ℵ₁ := by
  rw [sparse_degree]
  exact ⟨fun h ↦ le_antisymm h aleph_one_le_continuum, le_of_eq⟩

end TopologyByExample.RankedP
