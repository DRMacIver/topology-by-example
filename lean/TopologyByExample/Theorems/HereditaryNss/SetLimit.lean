/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Limits of families of subsets along an ultrafilter

A point of the limit is approached by the sets on every member of the
ultrafilter. Compact containment gives the converse upper bound on the
whole family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {I X : Type*} [TopologicalSpace X]

/-- The closed limit of a family of sets along an ultrafilter. -/
def setLimit (F : Ultrafilter I) (D : I → Set X) : Set X :=
  {x | ClusterPt x (Filter.bind F.toFilter fun i ↦ 𝓟 (D i))}

variable {F : Ultrafilter I} {D : I → Set X} {K U : Set X} {x : X}

/-- Every neighbourhood of a limit point is met
at almost every index of the ultrafilter. -/
theorem hits (hx : x ∈ setLimit F D) (hu : U ∈ 𝓝 x) :
    ∀ᶠ i in F, ∃ y ∈ D i, y ∈ U := by
  apply Ultrafilter.frequently_iff_eventually.mp
  intro hn
  apply clusterPt_iff_frequently.mp hx U hu
  change ∀ᶠ i in F, D i ⊆ {y | y ∉ U}
  exact hn.mono fun i hi y hy hu ↦ hi ⟨y, hy, hu⟩

/-- A fixed point present throughout the family is in the limit. -/
theorem fixed_mem (h : ∀ᶠ i in F, x ∈ D i) : x ∈ setLimit F D := by
  refine clusterPt_iff_frequently.mpr fun U hu hn ↦ ?_
  change ∀ᶠ i in F, D i ⊆ {y | y ∉ U} at hn
  obtain ⟨i, hi, hni⟩ := (h.and hn).exists
  exact hni hi (mem_of_mem_nhds hu)

/-- A common compact bound also contains the limit. -/
theorem compact_limit [T2Space X] (hk : IsCompact K) (h : ∀ᶠ i in F, D i ⊆ K) :
    IsCompact (setLimit F D) ∧ setLimit F D ⊆ K := by
  have hs : setLimit F D ⊆ K := fun _ hx ↦
    hk.isClosed.closure_eq ▸ clusterPt_iff_forall_mem_closure.mp hx _ h
  exact ⟨hk.of_isClosed_subset isClosed_setOfPred_clusterPt hs, hs⟩

/-- Every open set containing the limit eventually contains all the sets. -/
theorem eventually_inside (hk : IsCompact K) (h : ∀ᶠ i in F, D i ⊆ K)
    (ho : IsOpen U) (hs : setLimit F D ⊆ U) : ∀ᶠ i in F, D i ⊆ U := by
  let L := Filter.bind F.toFilter fun i ↦ 𝓟 (D i)
  have hc : (K ∩ Uᶜ)ᶜ ∈ L := by
    apply (hk.inter_right ho.isClosed_compl).compl_mem_sets
    rintro y ⟨-, hy⟩
    have hn : ¬ ClusterPt y L := fun h ↦ hy (hs h)
    rw [ClusterPt, not_neBot] at hn
    rw [hn]
    exact mem_bot
  change ∀ᶠ i in F, D i ⊆ (K ∩ Uᶜ)ᶜ at hc
  filter_upwards [h, hc] with i hi hni
  exact fun y hy ↦ by_contra fun hn ↦ hni hy ⟨hi hy, hn⟩

end TopologyByExample.HereditaryNss
