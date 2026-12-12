/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

/-!
# Strong two-homogeneity in compact connected spaces

Order points by separation from a fixed point. Compactness bounds each chain, and a
maximal point has preconnected complement. In a strongly locally homogeneous Hausdorff
space this lets us move the second point of a pair while keeping the first fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]

/-- In a nontrivial compact preconnected space there is a point other than any prescribed
point whose removal leaves a preconnected space. -/
theorem exists_ne_preconnected_compl [CompactSpace X] [Nontrivial X] (a : X) :
    ∃ x : X, x ≠ a ∧ IsPreconnected ({x}ᶜ : Set X) := by
  let C (x : X) := connectedComponentIn ({x}ᶜ : Set X) a
  let R (x y : X) := y ∉ C x
  have refl (x : X) : R x x := fun h ↦ connectedComponentIn_subset _ _ h rfl
  have bot (x : X) : R a x := by
    simp [R, C, connectedComponentIn_eq_empty (show a ∉ ({a}ᶜ : Set X) by simp)]
  -- Beyond y, even the closure of the upper cone avoids the component of a at x.
  have step {x y : X} (hxy : R x y) (hne : x ≠ y) :
      closure (C y)ᶜ ⊆ (C x)ᶜ ∧ ¬ R y x := by
    let D := connectedComponentIn ({x}ᶜ : Set X) y
    have hy : y ∈ D := mem_connectedComponentIn hne.symm
    have ha : a ∈ Dᶜ := by
      intro h
      have he : D = C x := connectedComponentIn_eq h
      exact hxy (he ▸ hy)
    have hD : Dᶜ ⊆ C y :=
      (isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton
        (show y ∉ ({x} : Set X) from hne.symm)).subset_connectedComponentIn ha
          (fun z hz h ↦ hz ((show z = y from h).symm ▸ hy))
    refine ⟨?_, fun h ↦ h (hD (fun hx ↦ connectedComponentIn_subset _ _ hx rfl))⟩
    have hs : (C y)ᶜ ⊆ D := compl_subset_comm.mp hD
    intro z hz hza
    have hzx := connectedComponentIn_subset _ _ hza
    have hconn : IsPreconnected (insert z D) :=
      isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
        (insert_subset (closure_mono hs hz) subset_closure)
    have hzD : z ∈ D :=
      hconn.subset_connectedComponentIn (mem_insert_of_mem _ hy)
        (insert_subset hzx (connectedComponentIn_subset _ _)) (mem_insert _ _)
    have he : D = C x := (connectedComponentIn_eq hzD).trans (connectedComponentIn_eq hza).symm
    exact hxy (he ▸ hy)
  have trans : ∀ {x y z : X}, R x y → R y z → R x z := by
    intro x y z hxy hyz
    by_cases he : x = y
    · exact he.symm ▸ hyz
    exact (step hxy he).1 (subset_closure hyz)
  have bound (c : Set X) (hc : IsChain R c) (hne : c.Nonempty) :
      ∃ b, ∀ x ∈ c, R x b := by
    by_cases h : ∃ b ∈ c, ∀ x ∈ c, R x b
    · obtain ⟨b, _, hb⟩ := h
      exact ⟨b, hb⟩
    push Not at h
    let F (x : c) := closure (C x.val)ᶜ
    have hd : Directed (· ⊇ ·) F := by
      intro x y
      by_cases he : x.val = y.val
      · exact ⟨x, subset_rfl, (Subtype.ext he : x = y) ▸ subset_rfl⟩
      rcases hc x.property y.property he with hxy | hyx
      · exact ⟨y, (step hxy he).1.trans subset_closure, subset_rfl⟩
      · exact ⟨x, subset_rfl, (step hyx (Ne.symm he)).1.trans subset_closure⟩
    have : Nonempty c := hne.to_subtype
    obtain ⟨b, hb⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F hd
      (fun x ↦ ⟨x.val, subset_closure (refl x.val)⟩)
      (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
    refine ⟨b, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hn⟩ := h x hx
    have hne' : x ≠ y := fun he ↦ hn (he ▸ refl x)
    exact (step ((hc hx hy hne').resolve_right hn) hne').1 (mem_iInter.mp hb ⟨y, hy⟩)
  obtain ⟨m, hm⟩ := exists_maximal_of_nonempty_chains_bounded bound trans
  have hma : m ≠ a := by
    rintro rfl
    obtain ⟨x, hx⟩ := exists_ne m
    exact (step (bot x) hx.symm).2 (hm x (bot x))
  have he : C m = ({m}ᶜ : Set X) := by
    refine (connectedComponentIn_subset _ _).antisymm fun x hx ↦ ?_
    by_contra hn
    exact (step hn (show x ≠ m from hx).symm).2 (hm x hn)
  exact ⟨m, hma, he ▸ (show IsPreconnected (C m) from isPreconnected_connectedComponentIn)⟩

/-- A compact connected Hausdorff strongly locally homogeneous space is strongly
two-homogeneous. -/
theorem stronglyTwoHomogeneous_of_compact [CompactSpace X] [T2Space X]
    [StronglyLocallyHomogeneousSpace X] : StronglyTwoHomogeneousSpace X := by
  cases subsingleton_or_nontrivial X with
  | inl h => exact ⟨fun _ _ _ _ hn _ ↦ (hn (h.elim _ _)).elim⟩
  | inr h =>
    obtain ⟨x, _, hx⟩ := exists_ne_preconnected_compl (Classical.arbitrary X)
    exact stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous hx

end TopologyByExample.HomeoGroups
