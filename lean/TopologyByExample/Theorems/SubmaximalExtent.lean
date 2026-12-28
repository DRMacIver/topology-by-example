/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparableSubmaximalDiscrete
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.SparseTwin013
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Countable extent in submaximal spaces

Partition an uncountable set of nonisolated points into
uncountably many uncountable subsets. Each has nonempty interior,
so one point from each interior forms a discrete set of
nonisolated points. This contradicts countable extent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem large_interior (h : SubmaximalSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    {A : Set X} (ha : ¬ A.Countable) : (interior A).Nonempty := by
  by_contra! ht
  have hd : Dense Aᶜ := by
    rw [dense_iff_closure_eq, closure_compl, ht, compl_empty]
  exact ha (countableExtent_iff.mp he _ (isOpen_compl_iff.mp (h _ hd))
    (by simpa using h.discrete_compl hd))

/-- In a submaximal space of countable extent only countably many
points can be nonisolated. -/
theorem countable_nonisolated (h : SubmaximalSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    {x : X | ¬ IsOpen ({x} : Set X)}.Countable := by
  let D := {x : X | ¬ IsOpen ({x} : Set X)}
  by_contra hn
  have hu : ¬ Countable D := hn
  have : Infinite D := not_finite_iff_infinite.mp fun _ ↦ hu inferInstance
  obtain ⟨e⟩ : Nonempty (D × D ≃ D) := Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.lift_id]
    exact Cardinal.mul_eq_self (Cardinal.aleph0_le_mk D))
  let a (i j : D) : X := e (i, j)
  have key {i j k l : D} (h : a i j = a k l) : (i, j) = (k, l) :=
    e.injective (Subtype.ext h)
  have hi (i : D) : ¬ (range (a i)).Countable := by
    intro hc
    have := hc.to_subtype
    exact hu (Function.Injective.countable (f := fun j ↦
      (⟨a i j, mem_range_self j⟩ : range (a i))) fun j k h ↦
        congrArg Prod.snd (key (i := i) (k := i) (j := j) (l := k)
          (congrArg (fun z : range (a i) ↦ z.val) h)))
  choose x hx using fun i ↦ h.large_interior he (hi i)
  have unique {i j : D} (h : x j ∈ range (a i)) : j = i := by
    obtain ⟨k, hk⟩ := h
    obtain ⟨l, hl⟩ := interior_subset (hx j)
    exact congrArg Prod.fst (key (hl.trans hk.symm))
  have inj : Function.Injective x := fun i j he ↦ unique (i := j) (he ▸ interior_subset (hx j))
  have hn' : ¬ (range x).Countable := by
    intro hc
    have := hc.to_subtype
    exact hu (Function.Injective.countable (f := fun j ↦
      (⟨x j, mem_range_self j⟩ : range x)) fun _ _ h ↦ inj (congrArg Subtype.val h))
  obtain ⟨z, hz⟩ := h.large_interior he hn'
  obtain ⟨i, rfl⟩ := interior_subset hz
  obtain ⟨j, hj⟩ := interior_subset (hx i)
  have hd : x i ∈ D := hj ▸ (e (i, j)).property
  apply hd
  have heq : interior (range x) ∩ interior (range (a i)) = {x i} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hz, hx i⟩)
    rintro y ⟨hy, ha⟩
    obtain ⟨k, rfl⟩ := interior_subset hy
    exact congrArg x (unique (interior_subset ha))
  exact heq ▸ isOpen_interior.inter isOpen_interior

private theorem discrete_isolated (X : Type*) [TopologicalSpace X] :
    IsDiscrete {x : X | ¬ IsOpen ({x} : Set X)}ᶜ :=
  isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, by_contra hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

/-- The nonisolated singletons and the isolated points give a discrete cover. -/
theorem sigmaDiscrete_of_extent (h : SubmaximalSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : SigmaDiscreteSpace X :=
  SigmaDiscreteSpace.of_countable_discrete (h.countable_nonisolated he) (discrete_isolated X)

/-- The nonisolated part is a countable dispersion set. -/
theorem dispersion_of_extent (h : SubmaximalSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : HasCountableDispersionSet X := by
  have := isDiscrete_iff_discreteTopology.mp (discrete_isolated X)
  exact ⟨_, h.countable_nonisolated he, totallyDisconnectedSpace_subtype_iff.mp inferInstance⟩

end TopologyByExample.SubmaximalSpace
