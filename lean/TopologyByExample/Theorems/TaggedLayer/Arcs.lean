/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TaggedLayer.Basic
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ProductPathSections
import TopologyByExample.Theorems.PathToArc
import Mathlib.Tactic.TypeStar

/-!
# Injective paths across an open tagged layer

From a tagged point, take a short injective path in its layer and
specialise only the final value to the ordinary copy. The path now
meets that copy only at the endpoint and can continue to any ordinary
target. Two points in distinct tagged path components can use such
paths at both ends, since their tagged portions are disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.TaggedLayer

variable {J : Type*} [TopologicalSpace J] (D : Set J)
  [T2Space J] [LocallyPathConnectedSpace D] [PerfectSpace D]

private theorem to_ordinary (x : D) :
    ∃ y : J, ∃ p : Path (tagged D x) (ordinary D y), Injective p ∧
      ∀ t : I, t ≠ 1 → ∃ z : D, Joined x z ∧ p t = tagged D z := by
  obtain ⟨V, ⟨hv, hx, hp⟩, _⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp Filter.univ_mem
  obtain ⟨y, hne, hy⟩ := (accPt_iff_frequently.mp (hv.preperfect x hx)).exists
  obtain ⟨q, hq, _⟩ := PathLoopErasure.path_contains_injective
    (hp.joinedIn x hx y hy).joined.somePath (show y ≠ x from hne).symm
  obtain ⟨p, h⟩ := ProductPaths.specialize_endpoints ((continuous_tagged D).comp q.continuous)
    (show tagged D (q 0) ⤳ tagged D x by rw [q.source])
    (show tagged D (q 1) ⤳ ordinary D y.val by rw [q.target]; exact tagged_specializes D y)
  have he (t : I) (ht : t ≠ 1) : p t = tagged D (q t) := by
    by_cases hz : t = 0
    · rw [hz, p.source, q.source]
    exact h t hz ht
  have hproj (t : I) : proj (p t) = (q t).val := by
    by_cases ht : t = 1
    · rw [ht, p.target, q.target]; rfl
    rw [he t ht]
    rfl
  refine ⟨y.val, p, fun s t hst ↦ hq (Subtype.ext
    ((hproj s).symm.trans ((congrArg proj hst).trans (hproj t)))), ?_⟩
  exact fun t ht ↦ ⟨q t, ⟨(q.subpath 0 t).cast q.source.symm rfl⟩, he t ht⟩

section

variable [InjectivelyPathConnectedSpace J]

private theorem mixed (x : D) (y : J) :
    ∃ p : Path (tagged D x) (ordinary D y), Injective p ∧
      ∀ z : D, tagged D z ∈ range p → Joined x z := by
  obtain ⟨b, p, hp, htag⟩ := to_ordinary D x
  have hr : ∀ z : D, tagged D z ∈ range p → Joined x z := by
    rintro z ⟨t, ht⟩
    have h1 : t ≠ 1 := by
      intro h
      rw [h, p.target] at ht
      exact tagged_ne_ordinary D z b ht.symm
    obtain ⟨w, hw, he⟩ := htag t h1
    exact ((isOpenEmbedding_tagged D).injective (he.symm.trans ht)) ▸ hw
  by_cases h : b = y
  · subst y
    exact ⟨p, hp, hr⟩
  obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path b y h
  let r := q.map (continuous_ordinary D)
  have hri : Injective r := (leftInverse D).injective.comp hq
  refine ⟨p.trans r, injective_trans hp hri ?_, ?_⟩
  · intro s t he
    by_cases hs : s = 1
    · rw [hs, p.target]
    obtain ⟨z, _, hz⟩ := htag s hs
    exact (tagged_ne_ordinary D z (q t) (hz.symm.trans he)).elim
  · intro z hz
    rw [Path.trans_range] at hz
    rcases hz with hz | ⟨t, ht⟩
    · exact hr z hz
    · exact (tagged_ne_ordinary D z (q t) ht.symm).elim

private theorem between_tagged (x y : D) (hne : x ≠ y) :
    ∃ p : Path (tagged D x) (tagged D y), Injective p := by
  by_cases hc : Joined x y
  · obtain ⟨p, hp, _⟩ := PathLoopErasure.path_contains_injective hc.somePath hne
    exact ⟨p.map (continuous_tagged D), (isOpenEmbedding_tagged D).injective.comp hp⟩
  obtain ⟨b, q, hq, htag⟩ := to_ordinary D y
  obtain ⟨p, hp, hr⟩ := mixed D x b
  refine ⟨p.trans q.symm, injective_trans hp (hq.comp unitInterval.symm_bijective.injective) ?_⟩
  intro s t he
  change p s = q (unitInterval.symm t) at he
  by_cases ht : unitInterval.symm t = 1
  · exact he.trans ((congrArg q ht).trans q.target)
  obtain ⟨z, hyz, hz⟩ := htag _ ht
  exact (hc ((hr z ⟨s, he.trans hz⟩).trans hyz.symm)).elim

end

/-- A path connected Hausdorff space remains injectively path connected
when an open tagged copy of a perfect locally path connected subspace is added.
The subspace may have arbitrarily many path components. -/
theorem injectivelyPathConnectedSpace [PathPreconnectedSpace J] :
    InjectivelyPathConnectedSpace (Space D) := by
  have : InjectivelyPathConnectedSpace J := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases ordinary_or_tagged D x with ⟨x, rfl⟩ | ⟨x, rfl⟩ <;>
    rcases ordinary_or_tagged D y with ⟨y, rfl⟩ | ⟨y, rfl⟩
  · obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y
      (fun e ↦ hxy (congrArg (ordinary D) e))
    exact ⟨q.map (continuous_ordinary D), (leftInverse D).injective.comp hq⟩
  · obtain ⟨p, hp, _⟩ := mixed D y x
    exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
  · obtain ⟨p, hp, _⟩ := mixed D x y
    exact ⟨p, hp⟩
  · exact between_tagged D x y (fun e ↦ hxy (congrArg (tagged D) e))

end TopologyByExample.TaggedLayer
