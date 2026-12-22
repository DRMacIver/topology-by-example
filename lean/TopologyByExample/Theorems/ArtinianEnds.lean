/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianConstructions
public import TopologyByExample.Theorems.ArtinianStem
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.HasClosedPoint
import Mathlib.Tactic.TypeStar

/-!
# Joining spaces in specialisation order

Every point of the lower summand specialises to every point of the upper
summand. This forms a topological analogue of the ordinal sum of posets.
The first summand supplies a generic point and a prescribed initial chain.
The second controls closed points and ultraconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ArtinianEnds

/-- Place all points of the second space above all points of the first,
with the convention that open sets are lower sets. -/
inductive End (Z T : Type*) where
  /-- A point of the open lower summand. -/
  | low (z : Z)
  /-- A point of the closed upper summand. -/
  | high (t : T)

namespace End

variable {Z T : Type*}

/-- Forget the order between the two summands. -/
def equivSum : End Z T ≃ Z ⊕ T where
  toFun
    | low z => Sum.inl z
    | high t => Sum.inr t
  invFun := Sum.elim low high
  left_inv := by rintro (z | t) <;> rfl
  right_inv := by rintro (z | t) <;> rfl

instance [Nonempty Z] : Nonempty (End Z T) := Nonempty.map low inferInstance
instance [Infinite Z] : Infinite (End Z T) := Infinite.of_injective low (fun _ _ h ↦ low.inj h)
instance [Countable Z] [Countable T] : Countable (End Z T) :=
  equivSum.injective.countable

variable [TopologicalSpace Z] [TopologicalSpace T]

instance : TopologicalSpace (End Z T) where
  IsOpen U := IsOpen (low ⁻¹' U) ∧ IsOpen (high ⁻¹' U) ∧ ∀ t, high t ∈ U → ∀ z, low z ∈ U
  isOpen_univ := by simp
  isOpen_inter U V h k := ⟨h.1.inter k.1, h.2.1.inter k.2.1,
    fun t ht z ↦ ⟨h.2.2 t ht.1 z, k.2.2 t ht.2 z⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h _ hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h _ hu).2.1
    rintro t ⟨U, hu, ht⟩ z
    exact ⟨U, hu, (h _ hu).2.2 t ht z⟩

/-- The lower summand is open and has its given topology. -/
theorem low_open : IsOpenEmbedding (low : Z → End Z T) := by
  have hi : Function.Injective (low : Z → End Z T) := fun _ _ h ↦ low.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  refine ⟨by rwa [preimage_image_eq _ hi], ?_, by simp⟩
  rw [show high ⁻¹' (low '' U : Set (End Z T)) = ∅ by ext; simp]
  exact isOpen_empty

/-- The upper summand is closed and has its given topology. -/
theorem high_closed : IsClosedEmbedding (high : T → End Z T) := by
  have hi : Function.Injective (high : T → End Z T) := fun _ _ h ↦ high.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.2.1) hi ?_
  intro U hu
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_, by simp⟩
  · rw [preimage_compl, show low ⁻¹' (high '' U : Set (End Z T)) = ∅ by ext; simp]
    simp
  rw [preimage_compl, preimage_image_eq _ hi]
  exact hu.isOpen_compl

/-- Comparison in the lower summand is unchanged. -/
@[simp] theorem low_spec {x y : Z} : (low x : End Z T) ⤳ low y ↔ x ⤳ y :=
  low_open.isEmbedding.isInducing.specializes_iff

/-- Comparison in the upper summand is unchanged. -/
@[simp] theorem high_spec {x y : T} : (high x : End Z T) ⤳ high y ↔ x ⤳ y :=
  high_closed.isEmbedding.isInducing.specializes_iff

/-- Any point of the lower summand specialises to any point of the upper one. -/
theorem across (z : Z) (t : T) : low z ⤳ high t :=
  specializes_iff_forall_open.mpr fun _ h ht ↦ h.2.2 _ ht z

/-- No point of the upper summand specialises to a point of the lower one. -/
theorem no_reverse (z : Z) (t : T) : ¬ high t ⤳ low z := by
  intro h
  have := h.mem_open low_open.isOpen_range (mem_range_self z)
  obtain ⟨_, he⟩ := this
  contradiction

instance [T0Space Z] [T0Space T] : T0Space (End Z T) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro (x | x) (y | y) h
  · exact congrArg low (((low_spec.mp h.specializes).antisymm
      (low_spec.mp h.specializes')).eq)
  · exact (no_reverse x y h.specializes').elim
  · exact (no_reverse y x h.specializes).elim
  exact congrArg high (((high_spec.mp h.specializes).antisymm
    (high_spec.mp h.specializes')).eq)

/-- The ordinal sum is Artinian exactly when both summands are. -/
theorem artinian_iff : ArtinianSpace (End Z T) ↔ ArtinianSpace Z ∧ ArtinianSpace T := by
  refine ⟨fun _ ↦ ⟨ArtinianSpace.of_isInducing (low_open (T := T)).isEmbedding.isInducing,
    ArtinianSpace.of_isInducing (high_closed (Z := Z)).isEmbedding.isInducing⟩, ?_⟩
  rintro ⟨_, _⟩
  exact ArtinianSpace.of_cover low_open.continuous high_closed.continuous (by
    rintro (z | t)
    · exact Or.inl (mem_range_self z)
    exact Or.inr (mem_range_self t))

instance [ArtinianSpace Z] [ArtinianSpace T] : ArtinianSpace (End Z T) :=
  artinian_iff.mpr ⟨inferInstance, inferInstance⟩

/-- Appending a summand preserves an initial chain. -/
theorem initial {k : ℕ} (h : InitialChain Z k) : InitialChain (End Z T) k := by
  obtain ⟨f, hf, hall⟩ := h
  refine ⟨low ∘ f, fun i j ↦ low_spec.trans (hf i j), ?_⟩
  rintro (z | t)
  · rcases hall z with ⟨i, rfl⟩ | h
    · exact Or.inl ⟨i, rfl⟩
    exact Or.inr fun i ↦ low_spec.mpr (h i)
  exact Or.inr fun i ↦ across _ _

/-- An initial chain supplies a generic point. -/
theorem generic_of_initial {k : ℕ} (h : InitialChain Z k) : HasGenericPoint Z := by
  obtain ⟨f, hf, hall⟩ := h
  refine ⟨f 0, fun x ↦ ?_⟩
  rcases hall x with ⟨i, rfl⟩ | hx
  · exact (hf _ _).mpr (Fin.zero_le _)
  exact hx 0

/-- The upper summand determines ultraconnectedness. -/
theorem ultra_iff [Nonempty T] : UltraconnectedSpace (End Z T) ↔ UltraconnectedSpace T := by
  rw [ultraconnectedSpace_iff_exists_specializes, ultraconnectedSpace_iff_exists_specializes]
  constructor
  · intro h x y
    obtain ⟨z, hx, hy⟩ := h (high x) (high y)
    cases z with
    | low z => exact (no_reverse z x hx).elim
    | high z => exact ⟨z, high_spec.mp hx, high_spec.mp hy⟩
  intro h
  rintro (x | x) (y | y)
  · exact ⟨high (Classical.arbitrary T), across _ _, across _ _⟩
  · exact ⟨high y, across _ _, specializes_rfl⟩
  · exact ⟨high x, specializes_rfl, across _ _⟩
  obtain ⟨z, hx, hy⟩ := h x y
  exact ⟨high z, high_spec.mpr hx, high_spec.mpr hy⟩

/-- The upper summand determines existence of closed points. -/
theorem closedPoint_iff [Nonempty T] : HasClosedPoint (End Z T) ↔ HasClosedPoint T := by
  constructor
  · intro h
    obtain ⟨z, hz⟩ := HasClosedPoint.exists_isClosed (X := End Z T)
    cases z with
    | low z =>
      have := (across z (Classical.arbitrary T)).mem_closed hz (mem_singleton _)
      contradiction
    | high t =>
      have hp := hz.preimage high_closed.continuous
      rw [show high ⁻¹' ({high t} : Set (End Z T)) = {t} by ext; simp] at hp
      exact ⟨t, hp⟩
  intro h
  obtain ⟨t, ht⟩ := HasClosedPoint.exists_isClosed (X := T)
  have := (high_closed (Z := Z)).isClosedMap _ ht
  rw [image_singleton] at this
  exact ⟨high t, this⟩

end End

end TopologyByExample.ArtinianEnds
