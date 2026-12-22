/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitAnchor
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameFinish
import TopologyByExample.Theorems.ArtinianSumCore

/-!
# A contractible component with a distinguished closed point

Use one copy of the finite quotient for its six marked positions
and split a contractible component off a second copy. The new
component has either a clopen singleton or a nonisolated root.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Anchor

open Set Sum FastCap FiniteT0 MarkedFibres

variable {X S P U : Type} [TopologicalSpace X] [TopologicalSpace S]
  [TopologicalSpace P] [TopologicalSpace U] {A : Prop}

/-- A rooted semiregular space that can be made a singleton. -/
def Component (A : Prop) : Prop :=
  ∃ (U : Type) (_ : PartialOrder U) (_ : OrderBot U) (_ : TopologicalSpace U)
    (_ : Topology.IsUpperSet U) (_ : Finite U) (_ : SemiregularSpace U),
    IsMax (⊥ : U) ↔ A

theorem component (A : Prop) : Component A := by
  by_cases h : A
  · have : Topology.IsUpperSet (Fin 1) := ⟨Subsingleton.elim _ _⟩
    exact ⟨Fin 1, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, iff_of_true (fun _ _ ↦ le_of_eq (Subsingleton.elim _ _)) h⟩
  obtain ⟨Y, _, _, _, _, _, _, _, -⟩ := Marker.trivial
  exact ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, iff_of_false not_isMax_bot h⟩

private theorem separate (f : Frame X False) (e : X ≃ₜ (S ⊕ P)) (s : S)
    (hc : IsClosed ({s} : Set S)) (ho : IsOpen ({s} : Set S)) : False := by
  have h := isOpenMap_inl (Y := P) _ ho
  have k := isClosedMap_inl (Y := P) _ hc
  have h' := e.symm.isOpenMap _ h
  have k' := e.symm.isClosedMap _ k
  simp only [image_singleton] at h' k'
  exact f.separate _ h' k'

variable [PartialOrder X] [Topology.IsUpperSet X] [PartialOrder S] [Topology.IsUpperSet S]
  [PartialOrder U] [OrderBot U] [Topology.IsUpperSet U]

/-- The original frame remains intact and the new component supplies a root. -/
theorem positions (f : Frame X False) (e : X ≃ₜ (S ⊕ P)) (ha : IsMax (⊥ : U) ↔ A) :
    Nonempty (UnitSites (X ⊕ (S ⊕ U)) A) := by
  have closed {x : X} (h : IsClosed ({x} : Set X)) :
      IsClosed ({inl x} : Set (X ⊕ (S ⊕ U))) :=
    (isClosed_singleton_iff_isMin _).mpr (isMin_inl_iff.mpr
      ((isClosed_singleton_iff_isMin _).mp h))
  have opened {x : X} (h : IsOpen ({x} : Set X)) :
      IsOpen ({inl x} : Set (X ⊕ (S ⊕ U))) :=
    (isOpen_singleton_iff_isMax _).mpr (isMax_inl_iff.mpr
      ((isOpen_singleton_iff_isMax _).mp h))
  have nc {x : X} (h : IsOpen ({x} : Set X)) :
      ¬ IsClosed ({inl x} : Set (X ⊕ (S ⊕ U))) :=
    fun k ↦ f.separate _ h ((isClosed_singleton_iff_isMin _).mpr (isMin_inl_iff.mp
      ((isClosed_singleton_iff_isMin _).mp k)))
  refine ⟨⟨inr (inr ⊥), inl f.b, inl f.c, inl f.t, inl f.a, inl f.u,
    (isClosed_singleton_iff_isMin _).mpr (isMin_inr_iff.mpr (isMin_inr_iff.mpr isMin_bot)),
    (isOpen_singleton_iff_isMax _).trans (isMax_inr_iff.trans (isMax_inr_iff.trans ha)),
    ?_, ?_, ⟨closed f.closed.1, closed f.closed.2.1, closed f.closed.2.2⟩,
    ⟨fun k ↦ f.distinct_closed.1 (inl_injective k),
      inl f.r, f.above.1.map continuous_inl, f.above.2.map continuous_inl⟩,
    ⟨fun k ↦ f.distinct_closed.2.1 (inl_injective k),
      fun k ↦ f.distinct_closed.2.2 (inl_injective k), by simp⟩,
    opened f.opened.1, nc f.opened.1, opened f.opened.2.1, nc f.opened.2.1,
    fun k ↦ f.distinct_open.1 (inl_injective k)⟩⟩
  · simp only [Topology.IsUpperSet.specializes_iff_le]
    rintro (x | x | x) y hx hy
    · exact (not_inr_le_inl hx).elim
    · exact (not_inr_le_inl (inr_le_inr_iff.mp hx)).elim
    rcases y with y | y | y
    · exact (not_inl_le_inr hy).elim
    · exact (not_inl_le_inr (inr_le_inr_iff.mp hy)).elim
    exact inr_le_inr_iff.mpr (inr_le_inr_iff.mpr bot_le)
  simp only [isClosed_singleton_iff_isMin, isOpen_singleton_iff_isMax]
  rintro (x | s | u) hc ho
  · exact (f.separate _ ((isOpen_singleton_iff_isMax _).mpr (isMax_inl_iff.mp ho))
      ((isClosed_singleton_iff_isMin _).mpr (isMin_inl_iff.mp hc))).elim
  · exact (separate f e s
      ((isClosed_singleton_iff_isMin _).mpr (isMin_inl_iff.mp (isMin_inr_iff.mp hc)))
      ((isOpen_singleton_iff_isMax _).mpr (isMax_inl_iff.mp (isMax_inr_iff.mp ho)))).elim
  exact congrArg inr (congrArg inr
    (le_bot_iff.mp ((isMin_inr_iff.mp (isMin_inr_iff.mp hc)) bot_le)))

end TopologyByExample.FinitePoset.Extended.Anchor
