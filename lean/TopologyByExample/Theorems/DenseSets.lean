/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.DiscreteSubset
import Mathlib.Tactic.TypeStar

/-!
# Dense sets and isolated points

Submaximality means that every dense set is open. Equivalently, every subset is
locally closed. The nodec condition asks only that nowhere dense sets be closed.
For comparison, the half separation axiom tests singletons, and resolvability
asks for disjoint dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

/-- The isolated points form a dense set. -/
def DenseIsolatedPoints (X : Type*) [TopologicalSpace X] : Prop :=
  Dense {x : X | IsOpen ({x} : Set X)}

/-- The space has two disjoint dense subsets. -/
def ResolvableSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ A B : Set X, Dense A ∧ Dense B ∧ Disjoint A B

/-- Every dense subset is open. -/
def SubmaximalSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, Dense A → IsOpen A

/-- Every nowhere dense subset is closed. -/
def NodecSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, IsNowhereDense A → IsClosed A

/-- The separation axiom T₁⁄₂ says each singleton is open or closed. -/
def THalfSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, IsOpen ({x} : Set X) ∨ IsClosed ({x} : Set X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace DenseIsolatedPoints

/-- The density test by nonempty open subsets. -/
theorem iff : DenseIsolatedPoints X ↔
    ∀ U : Set X, IsOpen U → U.Nonempty → ∃ x ∈ U, IsOpen ({x} : Set X) :=
  dense_iff_inter_open

/-- Density of isolated points passes to open subspaces. -/
theorem of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f) (h : DenseIsolatedPoints Y) :
    DenseIsolatedPoints X := by
  refine (Dense.preimage h hf.isOpenMap).mono fun x hx ↦ ?_
  have ho : IsOpen ({f x} : Set Y) := hx
  change IsOpen ({x} : Set X)
  rw [← preimage_image_eq {x} hf.injective, image_singleton]
  exact ho.preimage hf.continuous

/-- A continuous open map with dense range takes a space with dense isolated points to another. -/
theorem map {f : X → Y} (hc : Continuous f) (ho : IsOpenMap f) (hd : DenseRange f)
    (h : DenseIsolatedPoints X) : DenseIsolatedPoints Y := by
  refine hd.dense_of_mapsTo hc h fun x hx ↦ ?_
  change IsOpen ({f x} : Set Y)
  rw [← image_singleton]
  exact ho _ hx

/-- Homeomorphisms preserve density of the isolated points. -/
theorem invariant (e : X ≃ₜ Y) : DenseIsolatedPoints X ↔ DenseIsolatedPoints Y :=
  ⟨of_isOpenEmbedding e.symm.isOpenEmbedding, of_isOpenEmbedding e.isOpenEmbedding⟩

/-- A nonempty space with dense isolated points has an isolated point. -/
theorem hasIsolatedPoint [Nonempty X] (h : DenseIsolatedPoints X) : HasIsolatedPoint X :=
  ⟨Dense.nonempty h⟩

/-- Every intersection of dense sets contains the isolated points. -/
theorem baire (h : DenseIsolatedPoints X) : BaireSpace X :=
  ⟨fun _ _ hd ↦ Dense.mono (fun _ hx ↦ mem_iInter.mpr fun n ↦
    (hd n).mem_of_isOpen_singleton hx) h⟩

/-- In a space with dense isolated points, the complement of each dense set is nowhere dense. -/
theorem nowhereDense_compl (h : DenseIsolatedPoints X) {A : Set X} (ha : Dense A) :
    IsNowhereDense Aᶜ := by
  have ho : IsOpen {x : X | IsOpen ({x} : Set X)} :=
    isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset
      ((show IsOpen ({x} : Set X) from hx).mem_nhds (mem_singleton x))
      (singleton_subset_iff.mpr hx)
  exact (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, h⟩).2.mono
    (compl_subset_compl.mpr fun _ hx ↦ ha.mem_of_isOpen_singleton hx)

end DenseIsolatedPoints

namespace ResolvableSpace

/-- Resolvability pulls back along an open map. -/
theorem of_isOpenMap {f : X → Y} (hf : IsOpenMap f) (h : ResolvableSpace Y) :
    ResolvableSpace X := by
  obtain ⟨A, B, ha, hb, hab⟩ := h
  exact ⟨_, _, ha.preimage hf, hb.preimage hf, hab.preimage f⟩

/-- Homeomorphism invariance of resolvability. -/
theorem invariant (e : X ≃ₜ Y) : ResolvableSpace X ↔ ResolvableSpace Y :=
  ⟨of_isOpenMap e.symm.isOpenMap, of_isOpenMap e.isOpenMap⟩

/-- In the empty space the two dense sets can both be empty. -/
theorem of_empty [IsEmpty X] : ResolvableSpace X :=
  ⟨univ, univ, dense_univ, dense_univ, disjoint_left.mpr fun x _ _ ↦ isEmptyElim x⟩

/-- Every dense subset contains every isolated point. -/
theorem no_isolated (h : ResolvableSpace X) : ¬ HasIsolatedPoint X := by
  obtain ⟨A, B, ha, hb, hab⟩ := h
  rintro ⟨x, hx⟩
  exact disjoint_left.mp hab (ha.mem_of_isOpen_singleton hx) (hb.mem_of_isOpen_singleton hx)

/-- A nonempty submaximal space is irresolvable. -/
theorem not_submaximal [Nonempty X] (h : ResolvableSpace X) : ¬ SubmaximalSpace X := by
  obtain ⟨A, B, ha, hb, hab⟩ := h
  intro hs
  obtain ⟨x, hxa, hxb⟩ := hb.inter_open_nonempty A (hs A ha) ha.nonempty
  exact disjoint_left.mp hab hxa hxb

end ResolvableSpace

namespace SubmaximalSpace

/-- Submaximality in terms of sets with empty interior. -/
theorem iff_empty_interior : SubmaximalSpace X ↔
    ∀ A : Set X, interior A = ∅ → IsClosed A :=
  ⟨fun h _ ha ↦ isOpen_compl_iff.mp (h _ (interior_eq_empty_iff_dense_compl.mp ha)),
    fun h _ ha ↦ isClosed_compl_iff.mp (h _ ha.interior_compl)⟩

/-- Submaximality is equivalent to local closedness of every subset. -/
theorem iff_locallyClosed : SubmaximalSpace X ↔ ∀ A : Set X, IsLocallyClosed A := by
  constructor
  · exact fun h A ↦ isLocallyClosed_iff_isOpen_coborder.mpr (h _ dense_coborder)
  · intro h A ha
    obtain ⟨U, F, hu, hf, he⟩ := h A
    have hF : F = univ := hf.dense_iff.mp (ha.mono (he ▸ inter_subset_right))
    rwa [he, hF, inter_univ]

/-- Submaximality passes to every subspace. -/
theorem of_isEmbedding {f : X → Y} (hf : IsEmbedding f) (h : SubmaximalSpace Y) :
    SubmaximalSpace X := by
  refine iff_locallyClosed.mpr fun A ↦ ?_
  simpa only [preimage_image_eq _ hf.injective] using
    (iff_locallyClosed.mp h (f '' A)).preimage hf.continuous

/-- Homeomorphism invariance of submaximality. -/
theorem invariant (e : X ≃ₜ Y) : SubmaximalSpace X ↔ SubmaximalSpace Y :=
  ⟨of_isEmbedding e.symm.isEmbedding, of_isEmbedding e.isEmbedding⟩

/-- A nowhere dense set has empty interior, so it is closed in a submaximal space. -/
theorem nodec (h : SubmaximalSpace X) : NodecSpace X := fun A ha ↦
  iff_empty_interior.mp h A (eq_empty_of_subset_empty
    ((interior_mono subset_closure).trans ha.le))

/-- A singleton of empty interior is closed in a submaximal space. -/
theorem tHalf (h : SubmaximalSpace X) : THalfSpace X := by
  intro x
  by_cases ho : IsOpen ({x} : Set X)
  · exact Or.inl ho
  refine Or.inr (iff_empty_interior.mp h _ (eq_empty_iff_forall_notMem.mpr ?_))
  rintro y hy
  obtain rfl : y = x := interior_subset hy
  exact ho (subset_interior_iff_isOpen.mp (singleton_subset_iff.mpr hy))

end SubmaximalSpace

namespace NodecSpace

/-- Equivalently, every nowhere dense set is discrete. -/
theorem iff_discrete : NodecSpace X ↔ ∀ A : Set X, IsNowhereDense A → IsDiscrete A := by
  constructor
  · intro h A ha
    exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun B hb ↦
      ⟨B, h B (ha.mono hb), inter_eq_self_of_subset_left hb⟩
  · exact fun h _ ha ↦ isClosed_of_subset_discrete_closed subset_closure
      (h _ ha.closure) isClosed_closure

/-- The nodec property passes to arbitrary subspaces. -/
theorem of_isEmbedding {f : X → Y} (hf : IsEmbedding f) (h : NodecSpace Y) : NodecSpace X := by
  intro A ha
  simpa only [preimage_image_eq _ hf.injective] using
    (h _ (hf.isInducing.isNowhereDense_image ha)).preimage hf.continuous

/-- Homeomorphism invariance of the nodec condition. -/
theorem invariant (e : X ≃ₜ Y) : NodecSpace X ↔ NodecSpace Y :=
  ⟨of_isEmbedding e.symm.isEmbedding, of_isEmbedding e.isEmbedding⟩

/-- A nodec space with dense isolated points is submaximal. -/
theorem submaximal (h : NodecSpace X) (hd : DenseIsolatedPoints X) : SubmaximalSpace X :=
  fun _ ha ↦ isClosed_compl_iff.mp (h _ (hd.nowhereDense_compl ha))

end NodecSpace

namespace THalfSpace

/-- The T₁ axiom implies T₁⁄₂. -/
theorem of_t1 [T1Space X] : THalfSpace X := fun _ ↦ Or.inr isClosed_singleton

/-- The T₁⁄₂ axiom implies the T_D axiom. -/
theorem td (h : THalfSpace X) : TDSpace X :=
  ⟨fun x ↦ (h x).elim (fun ho ↦ ⟨_, univ, ho, isClosed_univ, (inter_univ _).symm⟩)
    fun hc ↦ ⟨univ, _, isOpen_univ, hc, (univ_inter _).symm⟩⟩

/-- An injective continuous map into a T₁⁄₂ space has T₁⁄₂ domain. -/
theorem of_injective {f : X → Y} (hf : Function.Injective f) (hc : Continuous f)
    (h : THalfSpace Y) : THalfSpace X := by
  intro x
  rw [← preimage_image_eq {x} hf, image_singleton]
  exact (h (f x)).imp (fun ho ↦ ho.preimage hc) (fun hcl ↦ hcl.preimage hc)

/-- Homeomorphism invariance of T₁⁄₂. -/
theorem invariant (e : X ≃ₜ Y) : THalfSpace X ↔ THalfSpace Y :=
  ⟨of_injective e.symm.injective e.symm.continuous,
    of_injective e.injective e.continuous⟩

end THalfSpace

end TopologyByExample
