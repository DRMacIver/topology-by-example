/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeDualBase

/-!
# Carriers in augmented simplicial chains

To each simplex assign a face of the original complex. The subcomplex
lying over a nonempty face must be a cone. A carried map only sends a
simplex to chains over its assigned face. This condition is preserved
under composition and subtraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTube.Dual.Carrier

variable {V I J L : Type} {K : Complex V}

/-- A simplicial complex whose simplices are assigned to faces of K. -/
structure Model (K : Complex V) (I : Type) [LinearOrder I] where
  /-- Allowed simplices. -/
  valid : Finset I → Prop
  /-- Closed under taking subsets. -/
  lower : Lower valid
  /-- The augmentation is included. -/
  empty : valid ∅
  /-- The face assigned to a simplex. -/
  shape : Finset I → Set V
  /-- The augmentation lies over the empty face. -/
  shape_empty : shape ∅ = ∅
  /-- Face assignments are monotone. -/
  mono : ∀ {s t}, s ⊆ t → shape s ⊆ shape t
  /-- Allowed simplices are assigned to faces of K. -/
  face : ∀ s, valid s → K.face (shape s)
  /-- The assigned face of a nonempty simplex is nonempty. -/
  nonempty : ∀ s : Finset I, s.Nonempty → (shape s).Nonempty
  /-- The subcomplex over each nonempty face has a cone vertex. -/
  apex : ∀ A : Set V, K.face A → A.Nonempty →
    ∃ i : I, ∀ s, valid s → shape s ⊆ A → valid (insert i s) ∧ shape (insert i s) ⊆ A

variable [LinearOrder I] [LinearOrder J] [LinearOrder L]
  (M : Model K I) (N : Model K J) (P : Model K L)

/-- The simplices over A. -/
def over (A : Set V) (s : Finset I) : Prop := M.valid s ∧ M.shape s ⊆ A

theorem over_mono {A B : Set V} (h : A ⊆ B) :
    supported (over M A) ≤ supported (over M B) :=
  supported_mono fun _ hs ↦ ⟨hs.1, hs.2.trans h⟩

theorem over_valid (A : Set V) : supported (over M A) ≤ supported M.valid :=
  supported_mono fun _ hs ↦ hs.1

/-- The cone vertex gives a primitive of every cycle in the carrier. -/
theorem fill (A : Set V) (ha : K.face A) (hne : A.Nonempty) :
    Exact (over M A) := by
  obtain ⟨i, hi⟩ := M.apex A ha hne
  intro z hz hd
  refine ⟨cone i z, cone_mem i (fun s hs ↦ hi s hs.1 hs.2) hz, ?_⟩
  have h := cone_id i z
  rwa [hd, map_zero, add_zero] at h

/-- A linear map carried by the given face assignments. -/
def Carried (F : C I →ₗ[ℤ] C J) : Prop :=
  ∀ s, M.valid s → F (e s) ∈ supported (over N (M.shape s))

variable {M N P}

theorem Carried.maps {F : C I →ₗ[ℤ] C J} (hF : Carried M N F)
    {x : C I} (hx : x ∈ supported M.valid) : F x ∈ supported N.valid :=
  supported_map F (fun s hs ↦ over_valid N _ (hF s hs)) hx

theorem Carried.maps_over {F : C I →ₗ[ℤ] C J} (hF : Carried M N F)
    {A : Set V} {x : C I} (hx : x ∈ supported (over M A)) :
    F x ∈ supported (over N A) :=
  supported_map F (fun s hs ↦ over_mono N hs.2 (hF s hs.1)) hx

theorem Carried.comp {F : C I →ₗ[ℤ] C J} {G : C J →ₗ[ℤ] C L}
    (hG : Carried N P G) (hF : Carried M N F) : Carried M P (G.comp F) :=
  fun s hs ↦ hG.maps_over (hF s hs)

theorem Carried.sub {F G : C I →ₗ[ℤ] C J}
    (hF : Carried M N F) (hG : Carried M N G) : Carried M N (F - G) :=
  fun s hs ↦ (supported _).sub_mem (hF s hs) (hG s hs)

theorem carried_id : Carried M M LinearMap.id :=
  fun _ hs ↦ e_mem ⟨hs, Set.Subset.rfl⟩

theorem carried_zero : Carried M N 0 := fun _ _ ↦ (supported _).zero_mem

end TopologyByExample.CWTube.Dual.Carrier
