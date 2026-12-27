/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.Sequences

/-!
# Coarsenings given by ideals of closed sets

Let `I` be a family of closed subsets of a space `E` that is closed under finite unions and under
passing to closed subsets, and contains all points. The proper closed sets of the space `Coarse I`
are the members of `I`. If `E` is not a union of two members of `I` then `Coarse I` is irreducible,
and hence not sober.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Coarsening

variable {E : Type} [TopologicalSpace E]

/-- An ideal of closed sets which contains all points and not the whole space. -/
structure ClosedIdeal (E : Type) [TopologicalSpace E] where
  /-- The members of the ideal. -/
  Mem : Set E → Prop
  /-- All members are closed. -/
  isClosed : ∀ {F}, Mem F → IsClosed F
  /-- The empty set is a member. -/
  empty : Mem ∅
  /-- Unions of two members are members. -/
  union : ∀ {F G}, Mem F → Mem G → Mem (F ∪ G)
  /-- Closed subsets of members are members. -/
  mono : ∀ {F G}, Mem F → IsClosed G → G ⊆ F → Mem G
  /-- Points are members. -/
  singleton : ∀ x, Mem {x}
  /-- The whole space is not a member. -/
  not_univ : ¬ Mem univ

/-- The points of `E`. -/
structure Coarse (I : ClosedIdeal E) where
  /-- The point of `E`. -/
  val : E

variable {I : ClosedIdeal E}

instance : TopologicalSpace (Coarse I) where
  IsOpen U := U = ∅ ∨ I.Mem (Coarse.mk ⁻¹' Uᶜ)
  isOpen_univ := by
    exact .inr (by simpa using I.empty)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · simp
    rcases hV with rfl | hV
    · simp
    refine .inr ?_
    rw [compl_inter, preimage_union]
    exact I.union hU hV
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, U.Nonempty
    · obtain ⟨U, hU, hne⟩ := h
      have h1 : ∀ V ∈ S, IsClosed (Coarse.mk ⁻¹' Vᶜ : Set E) := by
        intro V hV
        rcases hS V hV with rfl | h
        · simp
        · exact I.isClosed h
      refine .inr (I.mono ((hS U hU).resolve_left hne.ne_empty) ?_ ?_)
      · rw [compl_sUnion, sInter_image, preimage_iInter₂]
        exact isClosed_biInter h1
      · exact preimage_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hU))
    · push Not at h
      exact .inl (sUnion_eq_empty.mpr h)

theorem isOpen_iff {U : Set (Coarse I)} : IsOpen U ↔ U = ∅ ∨ I.Mem (Coarse.mk ⁻¹' Uᶜ) := Iff.rfl

theorem isClosed_of_mem {F : Set (Coarse I)} (hF : I.Mem (Coarse.mk ⁻¹' F)) : IsClosed F :=
  isOpen_compl_iff.mp (.inr (by rwa [compl_compl]))

theorem mem_of_isClosed {F : Set (Coarse I)} (hF : IsClosed F) (h : F ≠ univ) :
    I.Mem (Coarse.mk ⁻¹' F) := by
  rcases hF.isOpen_compl with h1 | h1
  · exact absurd (compl_empty_iff.mp h1) h
  · rwa [compl_compl] at h1

theorem continuous_mk : Continuous (Coarse.mk : E → Coarse I) := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rcases hU with rfl | h
  · simp
  · exact isClosed_compl_iff.mp (I.isClosed h)

theorem mk_injective : Function.Injective (Coarse.mk : E → Coarse I) :=
  fun _ _ h ↦ congrArg Coarse.val h

instance : T1Space (Coarse I) where
  t1 x := isClosed_of_mem (I.mono (I.singleton x.val)
    (by
      have : (Coarse.mk ⁻¹' {x} : Set E) = {x.val} := by
        ext y
        exact ⟨fun h ↦ congrArg Coarse.val h, fun h ↦ congrArg Coarse.mk h⟩
      exact this ▸ I.isClosed (I.singleton _)) fun _ h ↦ congrArg Coarse.val h)

/-- The coarse space is irreducible and has no dense point. -/
theorem not_soberSpace : ¬ TopologyByExample.SoberSpace (Coarse I) := by
  intro h
  have h1 : IsIrreducible (univ : Set (Coarse I)) := by
    refine ⟨?_, fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
    · by_contra hn
      have : (univ : Set E) = ∅ := eq_empty_of_forall_notMem fun x _ ↦ hn ⟨⟨x⟩, mem_univ _⟩
      exact I.not_univ (this ▸ I.empty)
    · by_contra hn
      have h2 := I.union (hU.resolve_left (nonempty_of_mem hx).ne_empty)
        (hV.resolve_left (nonempty_of_mem hy).ne_empty)
      rw [← preimage_union, ← compl_inter] at h2
      refine I.not_univ ?_
      convert h2
      rw [univ_inter, not_nonempty_iff_eq_empty] at hn
      simp [hn]
  obtain ⟨x, hx⟩ := h.toQuasiSober.sober h1 isClosed_univ
  have h2 : ({x} : Set (Coarse I)) = univ := by
    rw [← hx.def, isClosed_singleton.closure_eq]
  refine I.not_univ (I.mono (I.singleton x.val) isClosed_univ fun y _ ↦ ?_)
  exact congrArg Coarse.val (h2.symm.subset (mem_univ (⟨y⟩ : Coarse I)))

/-- If complements of members of the ideal are path connected then so are all open sets. -/
theorem locallyPathConnectedSpace (h : ∀ F, I.Mem F → ∀ x ∉ F, ∀ y ∉ F, JoinedIn Fᶜ x y) :
    LocallyPathConnectedSpace (Coarse I) := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x U hU ↦ ?_
  by_cases hx : x ∈ U
  · have h1 : pathComponentIn U x = U := by
      refine pathComponentIn_subset.antisymm fun y hy ↦ ?_
      have h2 := (h _ (hU.resolve_left (nonempty_of_mem hx).ne_empty) x.val (not_not.mpr hx)
        y.val (not_not.mpr hy)).map (continuous_mk (I := I)).continuousOn
      refine h2.mono ?_
      rintro _ ⟨z, hz, rfl⟩
      exact not_not.mp hz
    rwa [h1]
  · have h1 : pathComponentIn U x = ∅ :=
      eq_empty_of_forall_notMem fun y hy ↦ hx (JoinedIn.source_mem hy)
    rw [h1]
    exact isOpen_empty

end TopologyByExample.OpenProblems.Resolved.Coarsening
