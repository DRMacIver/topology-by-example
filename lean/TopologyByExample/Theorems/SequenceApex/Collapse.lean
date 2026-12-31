/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequenceApex.Small
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Partial collapses towards a dispersion point

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

variable {X : Type} [TopologicalSpace X] {p : X} {U : Set X}

/-- A clopen subset of the punctured space, viewed as an open set of the
whole space with no possible boundary point except the puncture. -/
def Sector (p : X) (U : Set X) : Prop :=
  p ∉ U ∧ IsOpen U ∧ IsClosed (insert p U : Set X)

open scoped Classical in
/-- Keep the given set and send all other points to the centre. -/
def collapse (p : X) (U : Set X) (x : X) := if x ∈ U then x else p

theorem Sector.continuous (h : Sector p U) : Continuous (collapse p U) := by
  classical
  refine continuous_def.mpr fun V hv ↦ ?_
  by_cases hp : p ∈ V
  · rw [show collapse p U ⁻¹' V = V ∪ (insert p U)ᶜ by
      ext x
      by_cases he : x = p
      · subst x
        simp [collapse, hp]
      by_cases hu : x ∈ U <;> simp [collapse, he, hu, hp]]
    exact hv.union h.2.2.isOpen_compl
  rw [show collapse p U ⁻¹' V = V ∩ U by
    ext x
    by_cases hu : x ∈ U <;> simp [collapse, hu, hp]]
  exact hv.inter h.2.1

theorem Sector.connected [PreconnectedSpace X] (h : Sector p U) :
    IsPreconnected (insert p U) := by
  classical
  have he : range (collapse p U) = insert p U := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      by_cases he : y ∈ U <;> simp [collapse, he]
    intro hx
    rcases hx with rfl | hx
    · exact ⟨_, show collapse x U x = _ by simp [collapse]⟩
    exact ⟨x, by simp [collapse, hx]⟩
  rw [← he]
  exact isPreconnected_range h.continuous

theorem sector_between [T1Space X] (hp : IsTotallySeparated ({p}ᶜ : Set X))
    {x y : X} (hx : x ≠ p) (hy : y ≠ p) (hne : x ≠ y) :
    ∃ U, Sector p U ∧ x ∈ U ∧ y ∉ U := by
  obtain ⟨U, V, hu, hv, hxu, hyv, hs, hd⟩ := hp hx hy hne
  refine ⟨U \ {p}, ⟨fun h ↦ h.2 rfl, hu.sdiff isClosed_singleton, ?_⟩,
    ⟨hxu, hx⟩, fun h ↦ disjoint_left.mp hd h.1 hyv⟩
  have he : (insert p (U \ {p}))ᶜ = V \ {p} := by
    ext z
    constructor
    · intro hz
      have hn : z ≠ p := fun h ↦ hz (Or.inl h)
      exact ⟨(hs hn).resolve_left fun h ↦ hz (Or.inr ⟨h, hn⟩), hn⟩
    rintro hz (h | h)
    · exact hz.2 h
    exact disjoint_left.mp hd h.1 hz.1
  exact isOpen_compl_iff.mp (he.symm ▸ hv.sdiff isClosed_singleton)

namespace Small

variable [CompletelyRegularSpace X] [T2Space X] [PreconnectedSpace X]
  {f : X → X} (h : Small f)
include h

/-- On a connected Tychonoff space with a totally separated puncture,
a map with small moved image fixing the puncture can move points only there. -/
theorem pointwise (hc : Continuous f) (hp : IsTotallySeparated ({p}ᶜ : Set X))
    (he : f p = p) (x : X) : f x = x ∨ f x = p := by
  by_cases hx : x = p
  · subst x
    exact Or.inr he
  by_cases hy : f x = p
  · exact Or.inr hy
  left
  by_contra hn
  obtain ⟨U, hu, hxu, hfu⟩ := sector_between hp hx hy (Ne.symm hn)
  have hs : f '' insert p U ⊆ insert p U :=
    h.preserves hc hu.connected hu.2.2 ⟨p, ⟨p, Or.inl rfl, he⟩, Or.inl rfl⟩ Subset.rfl
  exact hfu ((hs (mem_image_of_mem f (Or.inr hxu))).resolve_left hy)

/-- All such continuous maps are constants or partial collapses. -/
theorem classification (hp : IsTotallySeparated ({p}ᶜ : Set X)) :
    Continuous f ↔ (∀ x y, f x = f y) ∨ ∃ U, Sector p U ∧ f = collapse p U := by
  classical
  constructor
  · intro hc
    by_cases hm : p ∈ range f
    · right
      obtain ⟨x, hx⟩ := hm
      have he : f p = p := by rw [← hx, h.idempotent hc x]
      let U := {y | f y ≠ p}
      have hu : IsOpen U := isOpen_compl_singleton.preimage hc
      have hf : insert p U = {y | f y = y} := by
        ext y
        constructor
        · rintro (rfl | hy)
          · exact he
          exact (h.pointwise hc hp he y).resolve_right hy
        intro hy
        by_cases e : y = p
        · exact Or.inl e
        exact Or.inr fun hn ↦ e ((show f y = y from hy).symm.trans hn)
      refine ⟨U, ⟨fun hn ↦ hn he, hu, hf.symm ▸ isClosed_eq hc continuous_id⟩, ?_⟩
      funext y
      by_cases hy : f y = p
      · simp [collapse, U, hy]
      simpa [collapse, U, hy] using (h.pointwise hc hp he y).resolve_right hy
    have hs : range f ⊆ {p}ᶜ := fun _ hy he ↦ hm ((show _ = p from he) ▸ hy)
    exact Or.inl fun x y ↦ hp.isTotallyDisconnected _ hs (isPreconnected_range hc)
      (mem_range_self x) (mem_range_self y)
  rintro (hf | ⟨U, hu, he⟩)
  · exact continuous_const.congr fun y ↦ hf p y
  exact he.symm ▸ hu.continuous

end Small

end TopologyByExample.SequenceApex
