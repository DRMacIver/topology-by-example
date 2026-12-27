/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# Open neighbourhoods determining a subset

Both pseudocharacter and closed pseudocharacter arise by intersecting a
small family of open neighbourhoods, either directly or after taking
closures. We treat the two forms together for inverse images and
intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ μ : Cardinal.{u}}

/-- The set `s` is the intersection of at most `κ` open neighbourhoods after applying
`F` to each. The two operations of interest are the identity and closure. -/
def HasOpenIntersection (s : Set X) (F : Set X → Set X) (κ : Cardinal.{u}) : Prop :=
  ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u ∧ s ⊆ u) ∧ (⋂ u ∈ U, F u) = s ∧ #U ≤ κ

/-- The least infinite bound on the size of such a family when one exists. -/
def openIntersectionDegree (s : Set X) (F : Set X → Set X) : Cardinal.{u} :=
  max ℵ₀ (sInf {κ : Cardinal.{u} | HasOpenIntersection s F κ})

variable {s t : Set X} {F : Set X → Set X} {G : Set Y → Set Y}

/-- If each exterior point can be excluded, the least cardinal is attained. -/
theorem openIntersectionDegree_le_iff (hκ : ℵ₀ ≤ κ) (hf : ∀ u, u ⊆ F u)
    (h : ∀ x ∉ s, ∃ u, IsOpen u ∧ s ⊆ u ∧ x ∉ F u) :
    openIntersectionDegree s F ≤ κ ↔ HasOpenIntersection s F κ := by
  refine ⟨fun hd ↦ ?_, fun hu ↦ max_le hκ (csInf_le (OrderBot.bddBelow _) hu)⟩
  let S := {u : Set X | IsOpen u ∧ s ⊆ u}
  have hm : {μ : Cardinal.{u} | HasOpenIntersection s F μ}.Nonempty := by
    refine ⟨#S, S, fun _ hu ↦ hu, Subset.antisymm ?_ ?_, le_rfl⟩
    · intro x hx
      by_contra hn
      obtain ⟨u, ho, hs, ht⟩ := h x hn
      exact ht (mem_iInter₂.mp hx u ⟨ho, hs⟩)
    exact fun x hx ↦ mem_iInter₂.mpr fun u hu ↦ hf u (hu.2 hx)
  obtain ⟨U, ho, he, hn⟩ := csInf_mem hm
  exact ⟨U, ho, he, hn.trans ((le_max_right ..).trans hd)⟩

namespace HasOpenIntersection

/-- Increase the allowed size of a family. -/
theorem mono (h : HasOpenIntersection s F κ) (hle : κ ≤ μ) : HasOpenIntersection s F μ := by
  obtain ⟨U, ho, he, hm⟩ := h
  exact ⟨U, ho, he, hm.trans hle⟩

/-- Pull an intersection back when the operations respect inverse images. -/
theorem preimage {a : Set Y} (h : HasOpenIntersection a G κ)
    {f : X → Y} (hf : Continuous f) (he : ∀ u, u ⊆ F u)
    (hp : ∀ u, F (f ⁻¹' u) ⊆ f ⁻¹' G u) : HasOpenIntersection (f ⁻¹' a) F κ := by
  obtain ⟨U, ho, hu, hm⟩ := h
  refine ⟨Set.preimage f '' U, forall_mem_image.mpr (fun u hv ↦
    ⟨(ho _ hv).1.preimage hf, preimage_mono (ho _ hv).2⟩),
    Subset.antisymm ?_ ?_, mk_image_le.trans hm⟩
  · exact fun _ hx ↦ hu.subset (mem_iInter₂.mpr fun u hv ↦
      hp u (mem_iInter₂.mp hx _ (mem_image_of_mem _ hv)))
  intro x hx
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨u, hv, rfl⟩
  exact he _ ((ho _ hv).2 hx)

/-- Ordinary intersections pull back under continuous maps. -/
theorem preimage_id {a : Set Y} (h : HasOpenIntersection a id κ) {f : X → Y}
    (hf : Continuous f) : HasOpenIntersection (f ⁻¹' a) id κ :=
  h.preimage hf (fun _ ↦ Subset.rfl) (fun _ ↦ Subset.rfl)

/-- The closure of an inverse image lies in the inverse image of the closure. -/
theorem preimage_closure {a : Set Y} (h : HasOpenIntersection a closure κ) {f : X → Y}
    (hf : Continuous f) : HasOpenIntersection (f ⁻¹' a) closure κ :=
  h.preimage hf (fun _ ↦ subset_closure) (fun _ ↦
    closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf))

/-- Intersecting two families preserves every infinite bound. -/
theorem inter (hs : HasOpenIntersection s F κ) (ht : HasOpenIntersection t F κ)
    (hκ : ℵ₀ ≤ κ) : HasOpenIntersection (s ∩ t) F κ := by
  obtain ⟨U, hu, he, hm⟩ := hs
  obtain ⟨V, hv, hd, hn⟩ := ht
  refine ⟨U ∪ V, ?_, ?_, mk_union_le_of_bounds hκ hm hn⟩
  · rintro u (h | h)
    · exact ⟨(hu _ h).1, inter_subset_left.trans (hu _ h).2⟩
    exact ⟨(hv _ h).1, inter_subset_right.trans (hv _ h).2⟩
  rw [biInter_union, he, hd]

/-- Reduce from closures to the open neighbourhoods themselves. -/
theorem of_closure (h : HasOpenIntersection s closure κ) : HasOpenIntersection s id κ := by
  obtain ⟨U, ho, he, hm⟩ := h
  refine ⟨U, ho, Subset.antisymm ?_ ?_, hm⟩
  · exact fun _ hx ↦ he.subset (mem_iInter₂.mpr fun u hu ↦
      subset_closure (mem_iInter₂.mp hx u hu))
  exact fun _ hx ↦ mem_iInter₂.mpr fun _ hu ↦ (ho _ hu).2 hx

end HasOpenIntersection

end TopologyByExample.Cardinals
