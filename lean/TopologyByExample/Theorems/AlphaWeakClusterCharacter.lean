/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCsNetwork
public import TopologyByExample.Theorems.WeakSaturation
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable cs*-character from weak bases

It suffices to use the weak basic sets at the nonisolated points that
cannot be separated from the chosen point by disjoint neighbourhoods.
Saturations take care of constant sequences without separation axioms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.CountableCsStar

variable {X : Type*} [TopologicalSpace X]

/-- In a weakly first countable space the only weak basic sets needed
at x come from nonisolated points without disjoint neighbourhoods from x. -/
theorem of_clusterPt [RadialMore.Weak X]
    (h : ∀ x : X, {y | ClusterPt y (𝓝 x) ∧ ¬IsOpen ({y} : Set X)}.Countable) :
    CountableCsStar X := by
  obtain ⟨B, -, hm, ho⟩ := RadialMore.Weak.out (X := X)
  intro x
  let C := {y | ClusterPt y (𝓝 x) ∧ ¬IsOpen ({y} : Set X)}
  let L := ⋃ y ∈ C, range fun n ↦ saturation (B y n)
  have hl : L.Countable := (h x).biUnion fun y _ ↦ countable_range _
  refine ⟨insert (saturation {x}) L, hl.insert _, fun U hu hx S hi hc ↦ ?_⟩
  by_contra! hn
  have hfin : (saturation {x} ∩ S).Finite :=
    hn _ (mem_insert _ _) (sInter_subset_of_mem ⟨hu, singleton_subset_iff.mpr hx⟩)
  let T := S \ saturation {x}
  have ht : T.Infinite := by
    apply (hi.sdiff hfin).mono
    exact fun z hz ↦ ⟨hz.1, fun h ↦ hz.2 ⟨h, hz.1⟩⟩
  have small (y : X) (hy : y ∈ U) : ∃ n, (saturation (B y n) ∩ S).Finite := by
    by_cases he : IsOpen ({y} : Set X)
    · obtain ⟨n, hsub⟩ := (ho _).mp he y rfl
      exact ⟨n, (finite_singleton y).subset
        (inter_subset_left.trans (sInter_subset_of_mem ⟨he, hsub⟩))⟩
    by_cases hp : ClusterPt y (𝓝 x)
    · obtain ⟨n, hsub⟩ := (ho _).mp hu y hy
      have hs : saturation (B y n) ∈ L :=
        mem_iUnion₂.mpr ⟨y, ⟨hp, he⟩, mem_range_self n⟩
      exact ⟨n, hn _ (.inr hs) (sInter_subset_of_mem ⟨hu, hsub⟩)⟩
    rw [clusterPt_iff_forall_mem_closure] at hp
    push Not at hp
    obtain ⟨V, hv, hyv⟩ := hp
    obtain ⟨n, hsub⟩ := (ho _).mp isClosed_closure.isOpen_compl y hyv
    have hs : saturation (B y n) ⊆ (closure V)ᶜ :=
      sInter_subset_of_mem ⟨isClosed_closure.isOpen_compl, hsub⟩
    exact ⟨n, (hc V hv).subset fun z hz ↦ ⟨hz.2, fun h ↦ hs hz.1 (subset_closure h)⟩⟩
  let D := ⋃ z ∈ T, closure ({z} : Set X)
  have hxd : x ∉ D := by
    rintro h
    obtain ⟨z, hz, hzx⟩ := mem_iUnion₂.mp h
    exact hz.2 (mem_saturation_iff.mpr ⟨x, rfl, hzx⟩)
  have hopen : IsOpen (U \ D) := by
    apply (ho _).mpr
    intro y hy
    obtain ⟨n, hf⟩ := small y hy.1
    let F := saturation (B y n) ∩ T
    have hF : F.Finite := hf.subset (inter_subset_inter_right _ sdiff_subset)
    have hU := hu.sdiff (hF.isClosed_biUnion (f := fun z ↦ closure ({z} : Set X))
      fun _ _ ↦ isClosed_closure)
    obtain ⟨m, hsub⟩ := (ho _).mp hU y ⟨hy.1, fun h ↦ hy.2
      (iUnion₂_subset (fun z hz _ h' ↦ mem_iUnion₂.mpr ⟨z, hz.2, h'⟩) h)⟩
    refine ⟨max m n, fun p hp ↦ ⟨(hsub (hm y (le_max_left ..) hp)).1, fun he ↦ ?_⟩⟩
    obtain ⟨z, hz, hpz⟩ := mem_iUnion₂.mp he
    exact (hsub (hm y (le_max_left ..) hp)).2 (mem_iUnion₂.mpr
      ⟨z, ⟨mem_saturation_iff.mpr ⟨p, hm y (le_max_right ..) hp, hpz⟩, hz⟩, hpz⟩)
  exact ht ((hc _ (hopen.mem_nhds ⟨hx, hxd⟩)).subset fun z hz ↦
    ⟨hz.1, fun h ↦ h.2 (mem_iUnion₂.mpr ⟨z, hz, subset_closure rfl⟩)⟩)

end TopologyByExample.Alpha.CountableCsStar
