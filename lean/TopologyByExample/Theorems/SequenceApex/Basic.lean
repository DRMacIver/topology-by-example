/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Refining a subspace by sequences in its complement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

variable {I X Z : Type*} [TopologicalSpace Z]

/-- The set contains a tail of each of the given sequences. -/
def Tails (s : I → ℕ → Z) (O : Set Z) : Prop :=
  ∀ i, ∀ᶠ n in atTop, s i n ∈ O

/-- At each point keep the traces of the ambient open sets containing
the assigned tails, adjoining the point itself. -/
@[instance_reducible] def topology (j : X → Z) (s : X → I → ℕ → Z) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ O : Set Z, IsOpen O ∧ Tails (s x) O ∧ j ⁻¹' O ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, fun _ ↦ Eventually.of_forall
    fun _ ↦ mem_univ _, subset_univ _⟩
  isOpen_inter U V hu hv := by
    intro x hx
    obtain ⟨O, ho, ht, hs⟩ := hu x hx.1
    obtain ⟨P, hp, ht', hs'⟩ := hv x hx.2
    exact ⟨O ∩ P, ho.inter hp, fun i ↦ (ht i).and (ht' i),
      fun _ h ↦ ⟨hs h.1, hs' h.2⟩⟩
  isOpen_sUnion S hs := by
    intro x hx
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨O, ho, ht, h⟩ := hs U hu x hx
    exact ⟨O, ho, ht, h.trans (subset_sUnion_of_mem hu)⟩

variable [TopologicalSpace X] {j : X → Z} {s : X → I → ℕ → Z}

/-- A subspace refined using external sequences converging to its points. -/
structure Trace (j : X → Z) (s : X → I → ℕ → Z) : Prop where
  /-- Distinct points of the refined space have distinct images. -/
  injective : Injective j
  /-- The sequences lie outside the image. -/
  away : ∀ x i n, s x i n ∉ range j
  /-- Each sequence converges to the point to which it is assigned. -/
  tend : ∀ x i, Tendsto (s x i) atTop (𝓝 (j x))
  /-- The open sets are those of the refined topology. -/
  opens : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ O, IsOpen O ∧ Tails (s x) O ∧ j ⁻¹' O ⊆ U

namespace Trace

variable (h : Trace j s)
include h

theorem continuous : Continuous j := continuous_def.mpr fun O ho ↦
  (h.opens _).mpr fun x hx ↦
    ⟨O, ho, fun i ↦ (h.tend x i).eventually (ho.mem_nhds hx), Subset.rfl⟩

theorem basic {x : X} {O : Set Z} (ho : IsOpen O) (ht : Tails (s x) O) :
    IsOpen (insert x (j ⁻¹' O)) := by
  refine (h.opens _).mpr ?_
  rintro y (rfl | hy)
  · exact ⟨O, ho, ht, subset_insert _ _⟩
  exact ⟨O, ho, fun i ↦ (h.tend y i).eventually (ho.mem_nhds hy), subset_insert _ _⟩

theorem ambient {U : Set X} (hu : IsOpen U) :
    ∃ O, IsOpen O ∧ j ⁻¹' O ⊆ U ∧ ∀ x ∈ U, Tails (s x) O := by
  let F := {O : Set Z | IsOpen O ∧ j ⁻¹' O ⊆ U}
  refine ⟨⋃₀ F, isOpen_sUnion fun _ h ↦ h.1, ?_, ?_⟩
  · intro y hy
    obtain ⟨O, ho, h⟩ := mem_sUnion.mp hy
    exact ho.2 h
  intro x hx
  obtain ⟨O, ho, ht, hs⟩ := (h.opens _).mp hu x hx
  exact fun i ↦ (ht i).mono fun n hn ↦ mem_sUnion.mpr ⟨O, ⟨ho, hs⟩, hn⟩

/-- A failure of closure is witnessed by the complement of the
ordinary closure. -/
theorem closure_iff {A : Set X} {x : X} :
    x ∈ closure A ↔ x ∈ A ∨ ∃ i, ∃ᶠ n in atTop, s x i n ∈ closure (j '' A) := by
  constructor
  · intro hx
    by_cases ha : x ∈ A
    · exact Or.inl ha
    right
    by_contra hh
    have ht : Tails (s x) (closure (j '' A))ᶜ := fun i ↦
      not_frequently.mp fun h' ↦ hh ⟨i, h'⟩
    obtain ⟨y, hy, hA⟩ := mem_closure_iff.mp hx _ (h.basic isClosed_closure.isOpen_compl ht)
      (mem_insert _ _)
    exact (hy.resolve_left fun he ↦ ha (he ▸ hA)) (subset_closure (mem_image_of_mem j hA))
  rintro (ha | ⟨i, hi⟩)
  · exact subset_closure ha
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨O, ho, ht, hs⟩ := (h.opens _).mp hu x hx
  obtain ⟨n, hn, hm⟩ := (hi.and_eventually (ht i)).exists
  obtain ⟨_, hz, y, hy, rfl⟩ := mem_closure_iff.mp hn _ ho hm
  exact ⟨y, hs hz, hy⟩

/-- A set whose ambient closure avoids all the marks becomes closed discrete. -/
theorem closed_discrete {A : Set X}
    (ha : ∀ x i n, s x i n ∉ closure (j '' A)) : IsClosed A ∧ IsDiscrete A := by
  have ht (x) : Tails (s x) (closure (j '' A))ᶜ :=
    fun i ↦ Eventually.of_forall (ha x i)
  constructor
  · apply isClosed_of_closure_subset
    intro x hx
    exact (h.closure_iff.mp hx).resolve_right fun ⟨i, hi⟩ ↦ hi (ht x i)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨_, h.basic isClosed_closure.isOpen_compl (ht x), Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  exact fun _ hy ↦ hy.1.resolve_right fun hn ↦ hn (subset_closure (mem_image_of_mem _ hy.2))

theorem external {A : Set X} (ha : IsClosed (j '' A)) : IsClosed A ∧ IsDiscrete A :=
  h.closed_discrete fun x i n hm ↦ h.away x i n (image_subset_range _ _ (ha.closure_eq ▸ hm))

end Trace

end TopologyByExample.SequenceApex
