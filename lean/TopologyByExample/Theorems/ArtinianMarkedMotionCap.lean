/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionExtension
public import TopologyByExample.Theorems.ArtinianMarkedCaps

/-!
# Retaining motion while making closed points into cuts

Add one predecessor under every closed point, and give each new
point the same marking as its projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open ChainAttachment

/-- One new predecessor below every closed point. -/
abbrev Cap (X : Type u) [TopologicalSpace X] :=
  ChainAttachment (Subtype.val : closedPoints X → X) (0 : Fin 1)

/-- Mark the predecessors of marked closed points. -/
abbrev capMarks (P : X → Prop) := P ∘ (project : Cap X → X)

variable [ArtinianSpace X] [T0Space X] [Infinite X] [PreconnectedSpace X]

/-- Lifting marks when placing a predecessor below each closed point. -/
theorem cap (f : Marks P A B H D C) (hn : ¬ HasCutPoint X)
    (hi : PreservesOld (Subtype.val : closedPoints X → X) (0 : Fin 1)) :
    Agreement (Cap X) X ∧ Marks (capMarks P) (A ∨ B) B H D B ∧
      Extension P (capMarks P) ∧ (Escapes P → Escapes (capMarks P)) ∧
      (Conflict P → Conflict (capMarks P)) := by
  have : Finite (closedPoints X) := finite_closed
  let a := (Subtype.val : closedPoints X → X)
  have ha (i j : closedPoints X) (hs : a i ⤳ a j) : i = j := Subtype.ext
    (show a j = a i from hs.mem_closed i.property (mem_singleton _)).symm
  have hp (e : X ≃ₜ X) : ∃ s : Equiv.Perm (closedPoints X), ∀ i, e (a i) = a (s i) :=
    ⟨closedPerm e, fun _ ↦ rfl⟩
  obtain ⟨he, hm⟩ := attached hi ha hp f
  have hc (z : Cap X) (hz : IsClosed ({z} : Set (Cap X))) :
      IsClosed ({project z} : Set X) ∧ old (project z) = z := by
    cases z with
    | old x => exact ⟨old_isClosed.mp hz, rfl⟩
    | arm i j => exact ((arm_isClosed.mp hz).2.ne rfl).elim
  have hcl : (∃ z : Cap X, IsClosed ({z} : Set (Cap X)) ∧ capMarks P z) ↔ B :=
    by
      rw [← f.closed]
      constructor
      · rintro ⟨z, hz, h⟩
        exact ⟨project z, (hc z hz).1, h⟩
      rintro ⟨x, hx, h⟩
      exact ⟨old x, old_isClosed.mpr hx, h⟩
  obtain ⟨u, hu⟩ := f.omitted
  refine ⟨agreement hi ha hp, ⟨⟨old u, hu⟩, hm, ?_, ?_, hcl, ?_, ?_, ?_⟩, he, ?_, ?_⟩
  · by_cases h : B
    · obtain ⟨x, hx, hm⟩ := f.closed.mpr h
      let i : closedPoints X := ⟨x, hx⟩
      refine ⟨arm i 0, ?_, fun h' ↦ (arm_isClosed.mp h').2.ne rfl, fun _ ↦ hm⟩
      refine ⟨?_, ?_, by simp⟩
      · rw [show old ⁻¹' ({arm i 0} : Set (Cap X)) = ∅ by ext; simp]
        exact isOpen_empty
      intro i j k h₁ h₂
      exact (show k = j by omega) ▸ h₂
    obtain ⟨x, hx, hnc, hm⟩ := f.high
    refine ⟨old x, ?_, fun h' ↦ hnc (old_isClosed.mp h'), fun h' ↦ hm (h'.resolve_right h)⟩
    refine ⟨?_, by simp, ?_⟩
    · rw [show old ⁻¹' ({old x} : Set (Cap X)) = {x} by ext; simp]
      exact hx
    intro i hi
    exact (hnc ((old.inj (show old (a i) = (old x : Cap X) from hi)) ▸
      (show IsClosed ({a i} : Set X) from i.property))).elim
  · rintro (x | ⟨i, j⟩) hx hy
    · have ho := hx.preimage old_closed.continuous
      rw [show old ⁻¹' ({old x} : Set (Cap X)) = {x} by ext; simp] at ho
      exact Or.inl (f.opens x ho hy)
    exact Or.inr (f.closed.mp ⟨i.val, i.property, hy⟩)
  · rw [← f.cwh]
    constructor
    · intro h x y z hxy hxz h₁ h₂ h₃ h₄
      exact old.inj (h (old x) (old y) (old z) (old_spec.mpr hxy) (old_spec.mpr hxz)
        (old_isClosed.mpr h₁) h₂ (old_isClosed.mpr h₃) h₄)
    intro h x y z hxy hxz h₁ h₂ h₃ h₄
    have eq := h (project x) (project y) (project z) (hxy.map continuous_project)
      (hxz.map continuous_project) (hc y h₁).1 h₂ (hc z h₃).1 h₄
    exact (hc y h₁).2.symm.trans ((congrArg old eq).trans (hc z h₃).2)
  · rw [← f.kernel]
    exact ⟨fun h x hx ↦ h (old x) (old_isClosed.mpr hx), fun h y hy ↦ h _ (hc y hy).1⟩
  · have ht : ClosedCuts (Cap X) :=
      closed_cuts hn (fun i ↦ i.property) (fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩)
    rw [and_iff_right (show PreconnectedSpace (Cap X) from preconnected)]
    exact (exists_congr fun x ↦ and_congr_left' (ht x)).trans hcl
  · intro h z
    obtain ⟨x, hx, h'⟩ := h (project z)
    exact ⟨old x, (spec_project rfl z).trans (old_spec.mpr hx), h'⟩
  rintro ⟨x, y, z, hxy, hxz, hy, hw, hne⟩
  refine ⟨old x, old y, old z, old_spec.mpr hxy, old_spec.mpr hxz, ?_, ?_, ?_⟩
  · exact (hy.image old).mono (closure_minimal
      (singleton_subset_iff.mpr (mem_image_of_mem old (subset_closure (mem_singleton _))))
      (old_closed.isClosedMap _ isClosed_closure))
  · exact fun w h ↦ hw _ (h.map continuous_project)
  rintro ⟨w, h₁, h₂⟩
  exact hne ⟨project w, h₁.map continuous_project, h₂.map continuous_project⟩

end TopologyByExample.MarkedFibres.Moving
