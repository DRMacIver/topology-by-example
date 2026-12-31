/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.SpecializingRetractions

/-!
# An extension by two isolated points over each original point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Each original point has two private isolated leaves. -/
inductive PrivateExtension (X : Type*)
  /-- A point of the original space. -/
  | base (x : X)
  /-- One of its two leaves. -/
  | leaf (x : X) (i : Bool)

namespace PrivateExtension

variable {X : Type*}

/-- Forget the distinction between a point and its leaves. -/
def proj : PrivateExtension X → X
  | base x | leaf x _ => x

/-- The original copy is a section of the projection. -/
theorem proj_base : Function.LeftInverse (proj : PrivateExtension X → X) base :=
  fun _ ↦ rfl

/-- Adjoin both leaves over each point of a set. -/
def expand (S : Set X) : Set (PrivateExtension X) := proj ⁻¹' S

instance [Countable X] : Countable (PrivateExtension X) := by
  let f : PrivateExtension X → X × Option Bool
    | base x => (x, none)
    | leaf x i => (x, some i)
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

instance [Nonempty X] : Nontrivial (PrivateExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨base x, leaf x true, by simp⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (PrivateExtension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ x, base x ∈ U → ∀ i, leaf x i ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun x hx i ↦ ⟨h.2 x hx.1 i, k.2 x hx.2 i⟩⟩
  isOpen_sUnion F h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro x ⟨U, hu, hx⟩ i
    exact ⟨U, hu, (h U hu).2 x hx i⟩

/-- Expansion preserves openness. -/
theorem open_expand {S : Set X} (h : IsOpen S) : IsOpen (expand S) :=
  ⟨h, fun _ hx _ ↦ hx⟩

/-- Projection onto the original space is continuous. -/
theorem continuous_proj : Continuous (proj : PrivateExtension X → X) :=
  continuous_def.mpr fun _ h ↦ open_expand h

/-- Leaves are isolated. -/
theorem open_leaf (x : X) (i : Bool) : IsOpen ({leaf x i} : Set (PrivateExtension X)) := by
  constructor
  · convert isOpen_empty (X := X) using 1
    ext
    simp
  simp

/-- The original copy is a closed subspace. -/
theorem embedding : IsClosedEmbedding (base : X → PrivateExtension X) := by
  refine ⟨⟨⟨?_⟩, fun _ _ h ↦ base.inj h⟩, isOpen_compl_iff.mp ?_⟩
  · refine TopologicalSpace.ext (funext fun S ↦ propext ?_)
    rw [isOpen_induced_iff]
    exact ⟨fun h ↦ ⟨expand S, open_expand h, rfl⟩, by rintro ⟨U, h, rfl⟩; exact h.1⟩
  constructor
  · convert isOpen_empty (X := X) using 1
    ext
    simp
  simp

/-- An open neighbourhood of an original point contains the expansion of its trace. -/
theorem expand_subset {U : Set (PrivateExtension X)} (ho : IsOpen U) :
    expand (base ⁻¹' U) ⊆ U := by
  rintro (y | ⟨y, i⟩) h
  · exact h
  exact ho.2 y h i

/-- Each point specializes to the original point in its fibre. -/
theorem specializes_base (y : PrivateExtension X) : y ⤳ base (proj y) :=
  specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h

/-- Continuous maps to a T₁ space factor through the projection. -/
theorem factor_map {Y : Type*} [TopologicalSpace Y] [T1Space Y] {f : PrivateExtension X → Y}
    (hf : Continuous f) : f ∘ base ∘ proj = f :=
  funext fun z ↦ ((specializes_base z).map hf).eq.symm

/-- The map forgetting the leaves is proper. -/
theorem isProperMap_proj : IsProperMap (proj : PrivateExtension X → X) :=
  isProperMap_of_specializes embedding.continuous continuous_proj proj_base specializes_base

instance [T0Space X] : T0Space (PrivateExtension X) where
  t0 a b h := by
    cases a with
    | leaf x i => exact ((h.mem_open_iff (open_leaf x i)).mp rfl : b = leaf x i).symm
    | base x =>
      cases b with
      | leaf y i => exact (h.mem_open_iff (open_leaf y i)).mpr rfl
      | base y => exact congrArg base (inseparable_iff_eq.mp
          (embedding.isInducing.inseparable_iff.mp h))

instance [Nonempty X] : HasIsolatedPoint (PrivateExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨_, open_leaf x true⟩

/-- The two leaves above a point have disjoint open singletons. -/
theorem not_hyperconnected [Nonempty X] : ¬ PreirreducibleSpace (PrivateExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨_, rfl, hy⟩ := nonempty_preirreducible_inter (open_leaf x true)
    (open_leaf x false) (singleton_nonempty _) (singleton_nonempty _)
  simp at hy

/-- Every neighbourhood of an original point contains its two leaves. -/
theorem not_t1 [Nonempty X] : ¬ T1Space (PrivateExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  exact nomatch (specializes_base (leaf x true)).eq

/-- Ultraconnectedness passes to the projection. -/
theorem not_ultraconnected (h : ¬ UltraconnectedSpace X) :
    ¬ UltraconnectedSpace (PrivateExtension X) :=
  fun _ ↦ h (ultraconnectedSpace_of_surjective (fun x ↦ ⟨base x, rfl⟩) continuous_proj)

private theorem isolated {a : PrivateExtension X} {U : Set (PrivateExtension X)}
    (ha : IsOpen {a}) (h : a ∈ closure U) : a ∈ U := by
  obtain ⟨_, rfl, hu⟩ := mem_closure_iff.mp h _ ha rfl
  exact hu

private theorem isolated_regular {a : PrivateExtension X} (ha : IsOpen {a}) :
    IsRegularOpen {a} := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure ha)
  rintro (x | ⟨y, i⟩) h
  · have ho := (show IsOpen (interior (closure {a})) from isOpen_interior).2 x h
    have h0 : leaf x true = a := isolated (open_leaf x true) (interior_subset (ho true))
    have h1 : leaf x false = a := isolated (open_leaf x false) (interior_subset (ho false))
    cases h0.trans h1.symm
  exact isolated (open_leaf y i) (interior_subset h)

private theorem expand_regular {S : Set X} (hs : IsOpen S) : IsRegularOpen (expand S) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_expand hs))
  rintro (x | ⟨y, i⟩) h
  · have ho := (show IsOpen (interior (closure (expand S))) from isOpen_interior).2 x h
    exact isolated (a := leaf x true) (U := expand S) (open_leaf x true) (interior_subset (ho true))
  exact isolated (open_leaf y i) (interior_subset h)

instance : SemiregularSpace (PrivateExtension X) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (x | ⟨y, i⟩) U hx hu
  · exact ⟨_, expand_regular hu.1, hx, expand_subset hu⟩
  exact ⟨_, isolated_regular (open_leaf y i), rfl, singleton_subset_iff.mpr hx⟩

end PrivateExtension
end TopologyByExample
