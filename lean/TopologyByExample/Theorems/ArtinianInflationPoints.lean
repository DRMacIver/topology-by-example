/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationSize
public import TopologyByExample.Theorems.ArtinianInjective
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.CutPoints

/-!
# Points in spaces with indiscrete fibres

Singleton fibres account for all isolated, closed and cut points.
The local injective path condition depends on the sizes of the fibres
over isolated points of the base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable (h : IndiscreteFibres m p)

include h

/-- The base is preconnected exactly when the whole space is. -/
theorem preconnected_iff : PreconnectedSpace Y ↔ PreconnectedSpace X := by
  rw [preconnectedSpace_iff_univ, preconnectedSpace_iff_univ, ← h.inducing.isPreconnected_image,
    image_univ, h.surjective.range_eq]

/-- Closed sets project to closed sets. -/
theorem closedMap : IsClosedMap p :=
  h.inducing.isClosedMap (h.surjective.range_eq.symm ▸ isClosed_univ)

/-- Generic and focal points can be detected in the base. -/
theorem extremal_points :
    (HasGenericPoint Y ↔ HasGenericPoint X) ∧ (HasFocalPoint Y ↔ HasFocalPoint X) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨y, hy⟩
    refine ⟨p y, fun x ↦ ?_⟩
    obtain ⟨z, rfl⟩ := h.surjective x
    exact (hy z).map h.inducing.continuous
  · rintro ⟨x, hx⟩
    obtain ⟨y, rfl⟩ := h.surjective x
    exact ⟨y, fun z ↦ h.inducing.specializes_iff.mp (hx (p z))⟩
  · rintro ⟨y, hy⟩
    refine ⟨p y, fun x ↦ ?_⟩
    obtain ⟨z, rfl⟩ := h.surjective x
    exact (hy z).map h.inducing.continuous
  · rintro ⟨x, hx⟩
    obtain ⟨y, rfl⟩ := h.surjective x
    exact ⟨y, fun z ↦ h.inducing.specializes_iff.mp (hx (p z))⟩

/-- A fibre is a singleton exactly when it equals the singleton of any
chosen point in it. -/
theorem preimage_singleton_iff (y : Y) :
    p ⁻¹' {p y} = {y} ↔ m (p y) = 1 := by
  rw [h.singleton_iff]
  constructor
  · intro he
    have aux (z : {z // p z = p y}) : z.val = y :=
      mem_singleton_iff.mp (he ▸ (show z.val ∈ p ⁻¹' {p y} from z.property))
    exact ⟨fun z w ↦ Subtype.ext ((aux z).trans (aux w).symm)⟩
  intro _
  refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr rfl)
  exact congrArg Subtype.val (Subsingleton.elim (⟨z, hz⟩ : {z // p z = p y}) ⟨y, rfl⟩)

/-- Isolated points are precisely singleton fibres above isolated points. -/
theorem isOpen_singleton_iff (y : Y) :
    IsOpen ({y} : Set Y) ↔ IsOpen ({p y} : Set X) ∧ m (p y) = 1 := by
  constructor
  · intro hy
    refine ⟨by simpa using h.openMap _ hy, (h.preimage_singleton_iff y).mp ?_⟩
    exact (h.fibre_subset (hy.mem_nhds (mem_singleton y))).antisymm
      (singleton_subset_iff.mpr rfl)
  rintro ⟨hx, hm⟩
  rw [← (h.preimage_singleton_iff y).mpr hm]
  exact hx.preimage h.inducing.continuous

/-- Closed points are precisely singleton fibres above closed points. -/
theorem isClosed_singleton_iff (y : Y) :
    IsClosed ({y} : Set Y) ↔ IsClosed ({p y} : Set X) ∧ m (p y) = 1 := by
  constructor
  · intro hy
    refine ⟨by simpa using h.closedMap _ hy, (h.preimage_singleton_iff y).mp ?_⟩
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr rfl)
    exact (h.inducing.inseparable_iff.mp
      (Inseparable.of_eq (show p z = p y from hz))).mem_closed_iff hy |>.mpr rfl
  rintro ⟨hx, hm⟩
  rw [← (h.preimage_singleton_iff y).mpr hm]
  exact hx.preimage h.inducing.continuous

/-- Tests for existence of isolated and closed points. -/
theorem endpoints :
    (HasIsolatedPoint Y ↔ ∃ x : X, IsOpen ({x} : Set X) ∧ m x = 1) ∧
      (HasClosedPoint Y ↔ ∃ x : X, IsClosed ({x} : Set X) ∧ m x = 1) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨y, hy⟩
    exact ⟨_, (h.isOpen_singleton_iff y).mp hy⟩
  · rintro ⟨x, hx⟩
    obtain ⟨y, rfl⟩ := h.surjective x
    exact ⟨y, (h.isOpen_singleton_iff y).mpr hx⟩
  · rintro ⟨y, hy⟩
    exact ⟨_, (h.isClosed_singleton_iff y).mp hy⟩
  · rintro ⟨x, hx⟩
    obtain ⟨y, rfl⟩ := h.surjective x
    exact ⟨y, (h.isClosed_singleton_iff y).mpr hx⟩

private theorem punctured_image {y : Y} (hm : m (p y) = 1) :
    p '' ({y}ᶜ : Set Y) = {p y}ᶜ := by
  rw [← (h.preimage_singleton_iff y).mpr hm, ← preimage_compl,
    image_preimage_eq _ h.surjective]

/-- Deleting a point disconnects a connected space precisely at a
singleton fibre over a cut point in the base. -/
theorem cut_iff :
    HasCutPoint Y ↔ PreconnectedSpace X ∧
      ∃ x : X, ¬IsPreconnected ({x}ᶜ : Set X) ∧ m x = 1 := by
  constructor
  · intro hy
    obtain ⟨y, hn⟩ := hy.exists_point
    have hp := h.preconnected_iff.mp hy.toPreconnectedSpace
    rw [← h.inducing.isPreconnected_image] at hn
    have hm : m (p y) = 1 := by
      by_contra hne
      apply hn
      have he : p '' ({y}ᶜ : Set Y) = univ := by
        apply eq_univ_of_forall
        intro x
        by_contra hmiss
        obtain ⟨z, rfl⟩ := h.surjective x
        have aux (w : Y) (hw : p w = p z) : w = y := by
          by_contra hw'
          exact hmiss ⟨w, hw', hw⟩
        apply hne
        apply (h.preimage_singleton_iff y).mp
        exact Subset.antisymm (fun w hw ↦ aux w
          ((show p w = p y from hw).trans (congrArg p (aux z rfl).symm)))
          (singleton_subset_iff.mpr rfl)
      rw [he]
      exact hp.isPreconnected_univ
    rw [h.punctured_image hm] at hn
    exact ⟨hp, _, hn, hm⟩
  rintro ⟨hp, x, hn, hm⟩
  obtain ⟨y, rfl⟩ := h.surjective x
  have := h.preconnected_iff.mpr hp
  refine ⟨y, ?_⟩
  rwa [← h.inducing.isPreconnected_image, h.punctured_image hm]

/-- Local injective path connectedness depends only on the fibres above
isolated points of the base. An exceptional small fibre must be a clopen
singleton. -/
theorem local_paths_iff [T0Space X] [ArtinianSpace X] :
    LocallyInjectivelyPathConnectedSpace Y ↔
      ∀ x, IsOpen ({x} : Set X) → m x < 𝔠 → IsClosed ({x} : Set X) ∧ m x = 1 := by
  have : ArtinianSpace Y := h.artinian_iff.mpr inferInstance
  constructor
  · intro hh x ho hs
    obtain ⟨y, rfl⟩ := h.surjective x
    rw [← h.size] at hs
    have hc := hh.isClopen_singleton_of_small_open
      (ho.preimage h.inducing.continuous) hs (show y ∈ p ⁻¹' {p y} from rfl)
    exact (h.isClosed_singleton_iff _).mp hc.1
  intro hm
  apply ArtinianSpace.locallyInjectivelyPathConnected_iff.mpr
  rintro V ho ⟨y, hy⟩ hi hs
  have hv : V = p ⁻¹' {p y} := by
    apply Subset.antisymm _ (h.fibre_subset (ho.mem_nhds hy))
    intro z hz
    exact h.inseparable_iff.mp ((subtype_inseparable_iff (⟨z, hz⟩ : V) ⟨y, hy⟩).mp
      (Inseparable.all _ _))
  have h₁ : IsOpen ({p y} : Set X) := by
    rw [← image_preimage_eq {p y} h.surjective, ← hv]
    exact h.openMap _ ho
  have h₂ : m (p y) < 𝔠 := by rw [← h.size]; rwa [hv] at hs
  have he := hm _ h₁ h₂
  exact ⟨y, hv.trans ((h.preimage_singleton_iff _).mpr he.2),
    (h.isClosed_singleton_iff _).mpr he⟩

end TopologyByExample.IndiscreteFibres
