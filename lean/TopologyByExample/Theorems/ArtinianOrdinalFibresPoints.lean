/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalFibres
public import TopologyByExample.Theorems.ArtinianInjective
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.IsolatedInjectivePaths
import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# Endpoints and injective paths in ordinals with indiscrete fibres

The first level determines isolated points and injective paths. A final level,
when present, determines closed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OrdinalFibres

universe u

variable {a : Ordinal.{u}} {F : LowerOrdinal a → Type u}

/-- A level containing a given point is a singleton precisely when every
point at that level agrees with the given point. -/
theorem subsingleton_level_iff (x : OrdinalFibres F) :
    Subsingleton (F (index x)) ↔ ∀ y : OrdinalFibres F, index y = index x → y = x := by
  constructor
  · rcases x with ⟨i, v⟩
    rintro h ⟨j, w⟩ he
    change Subsingleton (F i) at h
    change j = i at he
    subst j
    exact congrArg (point i) (Subsingleton.elim w v)
  intro h
  exact ⟨fun v w ↦ point_injective _
    ((h (point (index x) v) rfl).trans (h (point (index x) w) rfl).symm)⟩

variable [∀ i, Nonempty (F i)]

/-- The topology is indiscrete exactly when there is at most one level. -/
theorem indiscrete_iff :
    IndiscreteTopology (OrdinalFibres F) ↔ Subsingleton (LowerOrdinal a) := by
  rw [indiscrete_iff_forall_inseparable]
  exact ⟨fun h ↦ ⟨fun i j ↦ inseparable_iff.mp (h (representative F i) (representative F j))⟩,
    fun _ x y ↦ inseparable_iff.mpr (Subsingleton.elim _ _)⟩

/-- A singleton is open precisely at a singleton bottom level. -/
theorem isOpen_singleton_iff (x : OrdinalFibres F) :
    IsOpen ({x} : Set (OrdinalFibres F)) ↔ IsBot (index x) ∧ Subsingleton (F (index x)) := by
  rw [subsingleton_level_iff]
  constructor
  · intro h
    have he (y : OrdinalFibres F) (hy : index y ≤ index x) : y = x :=
      (specializes_iff.mpr hy).mem_open h (mem_singleton x)
    refine ⟨fun i ↦ ?_, fun y hy ↦ he y hy.le⟩
    by_contra! hlt
    exact hlt.ne (congrArg index (he (representative F i) hlt.le))
  rintro ⟨hb, he⟩
  have h : ({x} : Set (OrdinalFibres F)) ∈ 𝓝 x :=
    mem_nhds_iff.mpr fun y hy ↦ he y (le_antisymm hy (hb _))
  exact isOpen_iff_mem_nhds.mpr fun y hy ↦ (mem_singleton_iff.mp hy).symm ▸ h

/-- A singleton is closed precisely at a singleton top level. -/
theorem isClosed_singleton_iff (x : OrdinalFibres F) :
    IsClosed ({x} : Set (OrdinalFibres F)) ↔ IsTop (index x) ∧ Subsingleton (F (index x)) := by
  rw [subsingleton_level_iff]
  constructor
  · intro h
    have he (y : OrdinalFibres F) (hy : index x ≤ index y) : y = x :=
      (specializes_iff.mpr hy).mem_closed h (mem_singleton x)
    refine ⟨fun i ↦ ?_, fun y hy ↦ he y hy.ge⟩
    by_contra! hlt
    exact hlt.ne' (congrArg index (he (representative F i) hlt.le))
  rintro ⟨ht, he⟩
  apply isClosed_of_closure_subset
  exact fun y hy ↦ he y (le_antisymm (ht _) (specializes_iff.mp
    (specializes_iff_mem_closure.mpr hy)))

/-- Isolated and closed points are the singleton levels at the two ends. -/
theorem endpoints :
    (HasIsolatedPoint (OrdinalFibres F) ↔ ∃ i, IsBot i ∧ Subsingleton (F i)) ∧
      (HasClosedPoint (OrdinalFibres F) ↔ ∃ i, IsTop i ∧ Subsingleton (F i)) ∧
      (HasGenericPoint (OrdinalFibres F) ↔ ∃ i : LowerOrdinal a, IsBot i) ∧
      (HasFocalPoint (OrdinalFibres F) ↔ ∃ i : LowerOrdinal a, IsTop i) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨x, hx⟩
    exact ⟨_, (isOpen_singleton_iff x).mp hx⟩
  · rintro ⟨i, hi⟩
    exact ⟨representative F i, (isOpen_singleton_iff _).mpr hi⟩
  · rintro ⟨x, hx⟩
    exact ⟨_, (isClosed_singleton_iff x).mp hx⟩
  · rintro ⟨i, hi⟩
    exact ⟨representative F i, (isClosed_singleton_iff _).mpr hi⟩
  · rintro ⟨x, hx⟩
    exact ⟨index x, fun i ↦ specializes_iff.mp (hx (representative F i))⟩
  · rintro ⟨i, hi⟩
    exact ⟨representative F i, fun y ↦ specializes_iff.mpr (hi (index y))⟩
  · rintro ⟨x, hx⟩
    exact ⟨index x, fun i ↦ specializes_iff.mp (hx (representative F i))⟩
  · rintro ⟨i, hi⟩
    exact ⟨representative F i, fun y ↦ specializes_iff.mpr (hi (index y))⟩

/-- For a space with at least two points the size of the first level
determines both forms of injective path connectedness. -/
theorem injective_paths [Nontrivial (OrdinalFibres F)] {i : LowerOrdinal a} (hi : IsBot i) :
    (LocallyInjectivelyPathConnectedSpace (OrdinalFibres F) ↔ 𝔠 ≤ #(F i)) ∧
      (InjectivelyPathConnectedSpace (OrdinalFibres F) ↔ 𝔠 ≤ #(F i)) := by
  have : AlexandrovDiscrete (OrdinalFibres F) := ArtinianSpace.alexandrov
  have : PSpace (OrdinalFibres F) := alexandrov_pSpace
  let V := {x : OrdinalFibres F | index x = i}
  have he : #(F i) = #V := Cardinal.mk_congr (fibreEquiv i)
  have hV : IsOpen V := by
    have hv : V = segment F i := Set.ext fun x ↦
      ⟨fun hx ↦ (show index x = i from hx).le, fun hx ↦ le_antisymm hx (hi (index x))⟩
    rw [hv]
    exact isOpen_segment i
  have hloc : LocallyInjectivelyPathConnectedSpace (OrdinalFibres F) ↔ 𝔠 ≤ #(F i) := by
    rw [he]
    constructor
    · intro h
      apply le_of_not_gt
      intro hs
      have hx := h.isClopen_singleton_of_small_open hV hs
        (show representative F i ∈ V from rfl)
      have : HasIsolatedPoint (OrdinalFibres F) := ⟨_, hx.2⟩
      have : Subsingleton (OrdinalFibres F) :=
        subsingleton_of_connected_locallyInjectivelyPathConnected_isolated
      exact not_nontrivial (OrdinalFibres F) inferInstance
    intro h
    apply locallyInjectivelyPathConnected_of_indiscrete_generizations
    intro x _
    refine ⟨V, fun y hy ↦ ?_, indiscrete_level i, h⟩
    exact mem_nhdsKer_singleton.mpr (specializes_iff.mpr
      ((show index y = i from hy).trans_le (hi (index x))))
  refine ⟨hloc, fun _ ↦ hloc.mp locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete,
    fun h ↦ ?_⟩
  have := hloc.mpr h
  exact injectivelyPathConnectedSpace_of_pSpace_preconnected_locally

end TopologyByExample.OrdinalFibres
