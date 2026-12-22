/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianConstructions
public import Mathlib.Topology.JacobsonSpace

/-!
# A product with singleton fibres over the closed points

Replace each nonclosed point of a space by a copy of another
space. The copies have their usual product topology together.
Each closed point has a single representative above precisely
the same fibres as before.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u


/-- The nonclosed points. -/
abbrev TipProduct.Base (Y : Type u) [TopologicalSpace Y] :=
  ↥(closedPoints Y)ᶜ

/-- The product with the fibres over closed points collapsed. -/
inductive TipProduct (F Y : Type u) [TopologicalSpace Y] where
  /-- Points in ordinary fibres. -/
  | old (a : F × TipProduct.Base Y)
  /-- Closed points. -/
  | tip (t : closedPoints Y)

namespace TipProduct

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

instance : TopologicalSpace (TipProduct F Y) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ t, tip t ∈ U → ∀ a : F × Base Y,
    a.2.val ⤳ t.val → old a ∈ U
  isOpen_univ := by simp
  isOpen_inter U V h k :=
    ⟨h.1.inter k.1, fun t ht a ha ↦ ⟨h.2 t ht.1 a ha, k.2 t ht.2 a ha⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun t ht a ha ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    obtain ⟨U, hu, ht⟩ := ht
    exact ⟨U, hu, (h U hu).2 t ht a ha⟩

/-- The ordinary fibres form an open product. -/
theorem old_open : IsOpenEmbedding (old : F × Base Y → TipProduct F Y) := by
  have hi : Function.Injective (old : F × Base Y → TipProduct F Y) := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  exact ⟨by rwa [preimage_image_eq U hi], by simp⟩

/-- The remaining points are closed. -/
theorem closed_tip (t : closedPoints Y) : IsClosed ({tip t} : Set (TipProduct F Y)) := by
  rw [← isOpen_compl_iff]
  refine ⟨?_, by simp⟩
  rw [show old ⁻¹' ({tip t} : Set (TipProduct F Y))ᶜ = univ by ext; simp]
  exact isOpen_univ

/-- Continuity can be checked on the open product and the incidences with tips. -/
theorem continuous_of_parts {B : Type u} [TopologicalSpace B] {f : TipProduct F Y → B}
    (hc : Continuous (f ∘ old)) (ha : ∀ a : F × Base Y, ∀ t : closedPoints Y,
      a.2.val ⤳ t.val → f (old a) ⤳ f (tip t)) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ ⟨hu.preimage hc, fun t ht a h ↦ (ha a t h).mem_open hu ht⟩

/-- Projection onto the second factor. -/
def proj : TipProduct F Y → Y
  | old a => a.2.val
  | tip t => t.val

/-- Projection is continuous. -/
theorem continuous_proj : Continuous (proj : TipProduct F Y → Y) :=
  continuous_of_parts (continuous_subtypeVal.comp continuous_snd) fun _ _ h ↦ h

/-- A whole fibre lies below a tip exactly when its base lies below the tip. -/
theorem across {a : F × Base Y} {t : closedPoints Y} :
    old a ⤳ tip t ↔ a.2.val ⤳ t.val :=
  ⟨fun h ↦ h.map continuous_proj,
    fun h ↦ specializes_iff_forall_open.mpr fun _ hu ht ↦ hu.2 t ht a h⟩

instance [T0Space F] [T0Space Y] : T0Space (TipProduct F Y) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  intro x y h
  cases x with
  | old a =>
    obtain ⟨b, rfl⟩ := h.specializes'.mem_open old_open.isOpen_range (mem_range_self a)
    exact congrArg old (old_open.isEmbedding.isInducing.inseparable_iff.mp h).eq
  | tip t =>
    exact (show y = tip t from h.specializes.mem_closed (closed_tip t) (mem_singleton _)).symm

open scoped Classical in
/-- The quotient map collapsing the closed fibres. -/
noncomputable def pack (p : F × Y) : TipProduct F Y :=
  if h : IsClosed ({p.2} : Set Y) then tip ⟨p.2, h⟩ else old (p.1, ⟨p.2, h⟩)

omit [TopologicalSpace F] in
@[simp] theorem pack_old (f : F) (y : Base Y) : pack (f, y.val) = old (f, y) := by
  simp [pack, show ¬IsClosed ({y.val} : Set Y) from y.property]

omit [TopologicalSpace F] in
@[simp] theorem pack_tip (f : F) (t : closedPoints Y) : pack (f, t.val) = tip t := by
  simp [pack, show IsClosed ({t.val} : Set Y) from t.property]

omit [TopologicalSpace F] in
@[simp] theorem proj_pack (p : F × Y) : proj (pack p) = p.2 := by
  unfold pack
  split <;> rfl

omit [TopologicalSpace F] in
/-- The map collapsing the closed fibres is surjective. -/
theorem surjective [Nonempty F] : Function.Surjective (pack : F × Y → TipProduct F Y) := by
  rintro (⟨f, y⟩ | t)
  · exact ⟨_, pack_old f y⟩
  exact ⟨_, pack_tip (Classical.arbitrary F) t⟩

/-- The map collapsing the closed fibres is continuous. -/
theorem continuous_pack [AlexandrovDiscrete F] [AlexandrovDiscrete Y] :
    Continuous (pack : F × Y → TipProduct F Y) := by
  apply continuous_def.mpr
  intro U hu
  refine isOpen_iff_forall_specializes.mpr ?_
  rintro ⟨f, y⟩ ⟨g, z⟩ h hm
  obtain ⟨hf, hy⟩ := specializes_prod.mp h
  apply Specializes.mem_open _ hu hm
  by_cases hc : IsClosed ({y} : Set Y)
  · have he : z = y := hy.mem_closed hc (mem_singleton _)
    subst z
    rw [pack_tip f (⟨y, hc⟩ : closedPoints Y), pack_tip g (⟨y, hc⟩ : closedPoints Y)]
  rw [pack_old f (⟨y, hc⟩ : Base Y)]
  by_cases hd : IsClosed ({z} : Set Y)
  · rw [pack_tip g (⟨z, hd⟩ : closedPoints Y)]
    exact across.mpr hy
  rw [pack_old g (⟨z, hd⟩ : Base Y)]
  apply old_open.isEmbedding.isInducing.specializes_iff.mpr
  refine specializes_prod.mpr ⟨hf, ?_⟩
  have hi : IsInducing (Subtype.val : Base Y → Y) := IsInducing.subtypeVal
  exact hi.specializes_iff.mp hy

instance [Nonempty F] [ArtinianSpace F] [ArtinianSpace Y] : ArtinianSpace (TipProduct F Y) := by
  have : AlexandrovDiscrete F := ArtinianSpace.alexandrov
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  exact ArtinianSpace.of_surjective continuous_pack surjective

end TipProduct

end TopologyByExample
