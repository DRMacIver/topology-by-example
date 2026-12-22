/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecializationContractions
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Metrizable.Basic

/-!
# A non-Hausdorff mapping cone

Join the base to one more point by an open copy of the domain of a map.
Each point of the domain specialises both to its image and to the apex.
Removing the apex leaves a space retracting onto the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PatchCone

variable {X E : Type} [TopologicalSpace X] [TopologicalSpace E] (f : C(E, X))

/-- The cone on a map with a single intermediate copy of its domain. -/
def Space (_f : C(E, X)) := Option (X ⊕ E)

/-- The added apex. -/
def apex : Space f := none

/-- The target copy. -/
def base (x : X) : Space f := some (.inl x)

/-- The open intermediate copy. -/
def bridge (e : E) : Space f := some (.inr e)

instance : TopologicalSpace (Space f) where
  IsOpen U := IsOpen (base f ⁻¹' U) ∧ IsOpen (bridge f ⁻¹' U) ∧
    (apex f ∈ U → ∀ e, bridge f e ∈ U) ∧ ∀ e, base f (f e) ∈ U → bridge f e ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, hu.2.1.inter hv.2.1,
      fun h e ↦ ⟨hu.2.2.1 h.1 e, hv.2.2.1 h.2 e⟩,
      fun e h ↦ ⟨hu.2.2.2 e h.1, hv.2.2.2 e h.2⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).2.1
    · rintro ⟨U, hu, ha⟩ e
      exact ⟨U, hu, (hs U hu).2.2.1 ha e⟩
    · rintro e ⟨U, hu, he⟩
      exact ⟨U, hu, (hs U hu).2.2.2 e he⟩

theorem isOpen_iff {U : Set (Space f)} : IsOpen U ↔
    IsOpen (base f ⁻¹' U) ∧ IsOpen (bridge f ⁻¹' U) ∧
    (apex f ∈ U → ∀ e, bridge f e ∈ U) ∧ ∀ e, base f (f e) ∈ U → bridge f e ∈ U :=
  Iff.rfl

theorem continuous_base : Continuous (base f) := continuous_def.mpr fun _ h ↦ h.1

theorem bridge_embedding : IsOpenEmbedding (bridge f) := by
  have hi : Function.Injective (bridge f) := fun _ _ h ↦ Sum.inr_injective (Option.some.inj h)
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.2.1)
    hi fun U hu ↦ ?_
  have hb : base f ⁻¹' (bridge f '' U) = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro x ⟨e, _, h⟩; cases h
  rw [isOpen_iff, hb, preimage_image_eq _ hi]
  refine ⟨isOpen_empty, hu, ?_, ?_⟩
  · rintro ⟨e, _, h⟩; cases h
  · rintro _ ⟨e, _, h⟩; cases h

theorem bridge_apex (e : E) : bridge f e ⤳ apex f :=
  specializes_iff_forall_open.mpr fun _ h ha ↦ h.2.2.1 ha e

theorem bridge_base (e : E) : bridge f e ⤳ base f (f e) :=
  specializes_iff_forall_open.mpr fun _ h he ↦ h.2.2.2 e he

/-- The open complement of the apex. -/
def side := ({apex f} : Set (Space f))ᶜ

theorem open_side : IsOpen (side f) := by
  have hd (e : E) : bridge f e ∈ side f := by intro h; cases h
  have hb : base f ⁻¹' side f = univ := eq_univ_of_forall (by intro x h; cases h)
  have he : bridge f ⁻¹' side f = univ := eq_univ_of_forall hd
  rw [isOpen_iff, hb, he]
  exact ⟨isOpen_univ, isOpen_univ, fun _ ↦ hd, fun e _ ↦ hd e⟩

theorem closed_base : IsClosed (range (base f)) := by
  have hb : base f ⁻¹' (range (base f))ᶜ = ∅ := by ext; simp
  have hd (e : E) : bridge f e ∉ range (base f) := by rintro ⟨x, hx⟩; cases hx
  have he : bridge f ⁻¹' (range (base f))ᶜ = univ := eq_univ_of_forall hd
  rw [← isOpen_compl_iff, isOpen_iff, hb, he]
  exact ⟨isOpen_empty, isOpen_univ, fun _ ↦ hd, fun e _ ↦ hd e⟩

/-- The underlying function of the retraction. -/
def fold : side f → X
  | ⟨none, h⟩ => False.elim (h rfl)
  | ⟨some (.inl x), _⟩ => x
  | ⟨some (.inr e), _⟩ => f e

theorem open_fold {T : Set X} (h : IsOpen T) :
    IsOpen {z | ∃ hz : z ∈ side f, fold f ⟨z, hz⟩ ∈ T} := by
  let U := {z | ∃ hz : z ∈ side f, fold f ⟨z, hz⟩ ∈ T}
  have hb : base f ⁻¹' U = T := by
    ext x
    exact ⟨fun ⟨_, hx⟩ ↦ hx, fun hx ↦ ⟨(by intro h; cases h), hx⟩⟩
  have he : bridge f ⁻¹' U = f ⁻¹' T := by
    ext e
    exact ⟨fun ⟨_, hx⟩ ↦ hx, fun hx ↦ ⟨(by intro h; cases h), hx⟩⟩
  change IsOpen U
  rw [isOpen_iff, hb, he]
  refine ⟨h, h.preimage f.continuous, fun ⟨hn, _⟩ ↦ (hn rfl).elim, ?_⟩
  exact fun e ⟨_, hx⟩ ↦ ⟨(by intro h; cases h), hx⟩

/-- Retraction of the complement of the apex. -/
def proj : C(↥(side f), X) := by
  refine ⟨fold f, continuous_def.mpr fun T h ↦ ?_⟩
  have he : fold f ⁻¹' T =
      (Subtype.val : side f → Space f) ⁻¹' {z | ∃ hz : z ∈ side f, fold f ⟨z, hz⟩ ∈ T} := by
    ext z
    exact ⟨fun hz ↦ ⟨z.property, hz⟩, fun ⟨_, hz⟩ ↦ hz⟩
  exact he.symm ▸ (open_fold f h).preimage continuous_subtypeVal

@[simp] theorem proj_base (x : X) (h : base f x ∈ side f) : proj f ⟨base f x, h⟩ = x := rfl

@[simp] theorem proj_bridge (e : E) (h : bridge f e ∈ side f) :
    proj f ⟨bridge f e, h⟩ = f e := rfl

theorem proj_specializes (z : side f) : z.val ⤳ base f (proj f z) := by
  rcases z with ⟨_ | (x | e), h⟩
  · exact (h rfl).elim
  · exact specializes_iff_nhds.mpr le_rfl
  · exact bridge_base f e

/-- Enlarge a set in the base by all the intermediate points lying over it. -/
def thick (T : Set X) := {z | ∃ h : z ∈ side f, proj f ⟨z, h⟩ ∈ T}

theorem open_thick {T : Set X} (h : IsOpen T) : IsOpen (thick f T) := open_fold f h

@[simp] theorem base_mem_thick {x : X} {T : Set X} : base f x ∈ thick f T ↔ x ∈ T :=
  ⟨fun ⟨_, hx⟩ ↦ hx, fun hx ↦ ⟨(by intro h; cases h), hx⟩⟩

theorem thick_subset {U : Set (Space f)} (hu : IsOpen U)
    {T : Set X} (ht : T ⊆ base f ⁻¹' U) : thick f T ⊆ U := by
  rintro z ⟨hz, ht'⟩
  exact (proj_specializes f ⟨z, hz⟩).mem_open hu (ht ht')

/-- Existence of continuous local sections. -/
def Sections : Prop :=
  ∀ x : X, ∃ T : Set X, IsOpen T ∧ x ∈ T ∧ ∃ s : C(T, E), ∀ t, f (s t) = t.val

/-- Maps of metrizable spaces can be homotoped into the base while fixing
a prescribed closed subset already mapped there. -/
def Compress : Prop :=
  ∀ {M : Type} [TopologicalSpace M] [MetrizableSpace M] (p : C(M, Space f)) (S : Set M),
    IsClosed S → MapsTo p S (range (base f)) →
    ∃ g : C(M, X), p.HomotopicRel ((⟨base f, continuous_base f⟩ : C(X, Space f)).comp g) S

end TopologyByExample.PatchCone
