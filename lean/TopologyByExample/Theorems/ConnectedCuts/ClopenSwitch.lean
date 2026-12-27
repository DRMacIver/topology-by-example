/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Matching
public import TopologyByExample.Theorems.ConnectedCuts.PseudoOpen
public import TopologyByExample.Theorems.ConnectedCuts.Unions

/-!
# Switching finitely many cuts away from a closed set

Mark one new endpoint on every edge to be switched. A single clopen
set can contain these marked points and miss both the protected set
and every other endpoint in the finite list.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X] [T1Space X]
  {p q : Coordinate → X}

theorem match_finite_set {D A K : Set X} (hd : D.Finite) (ha : A ⊆ D)
    (hk : IsClosed K) (hp : Disjoint A K) :
    ∃ C : Set X, IsClopen C ∧ Disjoint C K ∧ ∀ x ∈ D, x ∈ C ↔ x ∈ A := by
  have ho := hk.isOpen_compl.inter (hd.sdiff (t := A)).isClosed.isOpen_compl
  have hs : A ⊆ Kᶜ ∩ (D \ A)ᶜ :=
    fun _ h ↦ ⟨disjoint_left.mp hp h, fun h' ↦ h'.2 h⟩
  obtain ⟨C, hc, h₁, h₂⟩ := SmallFibers.compact_clopen (hd.subset ha).isCompact ho hs
  exact ⟨C, hc, disjoint_left.mpr (fun _ h ↦ (h₂ h).1), fun x hx ↦
    ⟨fun h ↦ Classical.byContradiction (fun hn ↦ (h₂ h).2 ⟨hx, hn⟩), fun h ↦ h₁ h⟩⟩

theorem Matching.switch (h : Matching p q) {K : Set X} {D J : Set Coordinate}
    (hk : IsClosed K) (hd : D.Finite) (hj : J ⊆ D) (hs : ∀ i ∈ J, p i ∈ K → q i ∉ K) :
    ∃ C : Set X, IsClopen C ∧ Disjoint C K ∧ ∀ i ∈ D, delta p q (label C) i = mark J i := by
  classical
  have ht : selected p q K J ⊆ p '' D ∪ q '' D := by
    rintro _ (⟨i, ⟨hi, _⟩, rfl⟩ | ⟨i, ⟨hi, _⟩, rfl⟩)
    · exact .inl (mem_image_of_mem _ (hj hi))
    · exact .inr (mem_image_of_mem _ (hj hi))
  obtain ⟨C, hc, hp, he⟩ := match_finite_set ((hd.image p).union (hd.image q))
    ht hk (selected_avoids hs)
  refine ⟨C, hc, hp, fun i hi ↦ ?_⟩
  have hl := he (p i) (.inl (mem_image_of_mem p hi))
  have hr := he (q i) (.inr (mem_image_of_mem q hi))
  rw [h.left_selected] at hl
  rw [h.right_selected] at hr
  simp only [delta, label_apply, hl, hr, mark_apply]
  by_cases hm : i ∈ J <;> by_cases hn : p i ∈ K <;> simp [hm, hn]

omit [TopologicalSpace X] [ZeroDimensionalSpace X] [T1Space X] in
theorem delta_add (p q : Coordinate → X) (f g : X → Scalar) :
    delta p q (f + g) = delta p q f + delta p q g :=
  funext fun _ ↦ add_add_add_comm _ _ _ _

/-- A coloring with the prescribed cuts on the edges internal to K. -/
def Correct (p q : Coordinate → X) (b : Bits) (K : Set X) (f : X → Scalar) : Prop :=
  ∀ i ∈ inside p q K, delta p q f i = b i

end TopologyByExample.ConnectedCuts.Boolean
