/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Deletion
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Sharp extent bounds after deleting the empty support

The singleton faces attain the bound given by the cover by compact
coordinate neighbourhoods. For a ccc complex, enumeration of each
support gives a second bound on the size of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} {C : Set (Finset E)}

/-- A cover by infinitely many compact sets bounds the size of every
closed discrete subspace by the size of the index set. -/
theorem extent_bound {X : Type} [TopologicalSpace X] [Infinite E]
    (K : E → Set X) (hk : ∀ i, IsCompact (K i)) (hc : ∀ x, ∃ i, x ∈ K i)
    {D : Set X} (hd : IsClosed D) (hi : IsDiscrete D) : #D ≤ #E := by
  have hs : D ⊆ ⋃ i, K i ∩ D := by
    intro x hx
    obtain ⟨i, hxk⟩ := hc x
    exact mem_iUnion.mpr ⟨i, hxk, hx⟩
  refine (mk_le_mk_of_subset hs).trans ((mk_iUnion_le _).trans ?_)
  calc
    _ ≤ #E * ℵ₀ := mul_le_mul' le_rfl (ciSup_le' fun i ↦ ?_)
    _ = #E := mk_mul_aleph0_eq
  exact le_aleph0_iff_set_countable.mpr
    (((hk i).inter_right hd).finite (hi.mono inter_subset_right)).countable

/-- The extent is the size of the vertex set and is attained. -/
theorem extent [Infinite E] (h : IsCccComplex C) :
    IsGreatest {κ | ∃ D : Set (Space C), IsClosed D ∧ IsDiscrete D ∧ #D = κ} (#E) := by
  refine ⟨⟨range (vertex h), closed_vertices h subset_rfl, ?_,
    mk_range_eq _ (injective_vertex h)⟩, ?_⟩
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨hit i, (clopen_hit i).isOpen, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨(bits_vertex h i i).mpr rfl, mem_range_self i⟩)⟩
    rintro _ ⟨hx, j, rfl⟩
    exact congrArg (vertex h) ((bits_vertex h j i).mp hx).symm
  rintro κ ⟨D, hd, hi, rfl⟩
  exact extent_bound hit compact_hit (fun x ↦ x.property) hd hi

/-- Every point has countably many nonzero bits. -/
theorem countable_support (h : IsCccComplex C) (x : Space C) :
    {i | bits x i = true}.Countable :=
  h.countable_of_homogeneous _ fun F hf ↦ x.val.property F fun _ hi ↦ hf hi

/-- Countable supports can be encoded by sequences of vertices. -/
theorem size_bound (h : IsCccComplex C) : #(Space C) ≤ #E ^ ℵ₀ := by
  have hc (x : Space C) : ∃ f : ℕ → E, {i | bits x i = true} = range f :=
    (countable_support h x).exists_eq_range x.property
  choose f hf using hc
  have hi : Injective f := by
    intro x y he
    have hs := (hf x).trans ((congrArg Set.range he).trans (hf y).symm)
    refine Subtype.ext (Subtype.ext (funext fun i ↦ ?_))
    exact Bool.eq_iff_iff.mpr (Set.ext_iff.mp hs i)
  simpa only [mk_arrow, lift_id, mk_nat] using mk_le_of_injective hi

end Punctured

end TopologyByExample.Independence
