/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerControl

/-!
# Partial matches with prescribed stable coordinates

Record finitely many source points and their current images.
An extension preserves those matches and the protected coordinates
of the map in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

variable {X J : Type} [TopologicalSpace X] {T : Tests X J} {c : Control T}
  {W D E : Set X} {P : X → X → Prop}

/-- Each source point has densely many possible images inside the open set. -/
def Flexible (W D E : Set X) (P : X → X → Prop) : Prop :=
  ∀ x ∈ D, W ⊆ closure {y | y ∈ E ∧ P x y}

/-- The current matching map and the source points whose images must be retained. -/
structure Match (c : Control T) (W D E : Set X) (P : X → X → Prop) where
  /-- Current map. -/
  h : X ≃ₜ X
  /-- Previously matched source points. -/
  K : Set X
  finite : K.Finite
  source : K ⊆ D
  target : MapsTo h K E
  core : ∀ z, h z ∈ c.H ↔ z ∈ c.H
  outside : EqOn h id Wᶜ
  allowed : ∀ x ∈ K, P x (h x)

namespace Match

/-- The empty match. -/
def start (c : Control T) (W D E : Set X) (P : X → X → Prop) : Match c W D E P :=
  ⟨Homeomorph.refl _, ∅, finite_empty, empty_subset _, mapsTo_empty _ _,
    fun _ ↦ Iff.rfl, fun _ _ ↦ rfl, fun _ h ↦ h.elim⟩

/-- Exchange the roles of source and target. -/
def flip (s : Match c W D E P) : Match c W E D (fun x y ↦ P y x) where
  h := s.h.symm
  K := s.h '' s.K
  finite := s.finite.image _
  source := s.target.image_subset
  target := by
    rintro _ ⟨x, hx, rfl⟩
    rw [Homeomorph.symm_apply_apply]
    exact s.source hx
  core y := by simpa using (s.core (s.h.symm y)).symm
  outside _ hz := s.h.symm_apply_eq.mpr (s.outside hz).symm
  allowed := by
    rintro _ ⟨x, hx, rfl⟩
    simpa using s.allowed x hx

/-- A single step in the schedule. -/
structure Next (n : ℕ) (s t : Match c W D E P) : Prop where
  keep : s.K ⊆ t.K
  agrees : EqOn t.h s.h s.K
  forwards : ∀ j, c.time j ≤ n → ∀ x, T.read (t.h x) j = T.read (s.h x) j
  backwards : ∀ j, c.time j ≤ n → ∀ x, T.read (t.h.symm x) j = T.read (s.h.symm x) j

theorem Next.refl (n : ℕ) (s : Match c W D E P) : Next n s s :=
  ⟨Subset.refl _, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

theorem Next.of_flip {n : ℕ} {s : Match c W D E P} {t : Match c W E D (fun x y ↦ P y x)}
    (h : Next n s.flip t) : Next n s t.flip := by
  have he (x) (hx : x ∈ s.K) : t.h (s.h x) = x :=
    (h.agrees (mem_image_of_mem _ hx)).trans (s.h.symm_apply_apply _)
  exact ⟨fun x hx ↦ ⟨s.h x, h.keep (mem_image_of_mem _ hx), he _ hx⟩,
    fun _ hx ↦ t.h.symm_apply_eq.mpr (he _ hx).symm, h.backwards, h.forwards⟩

end Match

end TopologyByExample.SplitPower
