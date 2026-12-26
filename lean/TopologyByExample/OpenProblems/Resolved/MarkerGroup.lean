/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.ZMod.Basic

/-!
# A group built from a family of sets

Given proper subsets Uᵢ of X, consider the Boolean group of finite subsets
of the index set. A basic neighborhood of the identity, indexed by a finite
F in X, allows exactly the indices i with F ⊆ Uᵢ. Thus closure at the
identity is a covering condition. Each coordinate is continuous because
we can test at a point outside Uᵢ.

The filter basis presentation follows Deklan Webster's TBE-OP-0473.
This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Marker

variable {X I : Type}

/-- The group of finite sets of indices for a given family. -/
def G (_U : I → Set X) := Multiplicative (I →₀ ZMod 2)

variable {U : I → Set X}

instance : CommGroup (G U) := inferInstanceAs (CommGroup (Multiplicative (I →₀ ZMod 2)))

instance [Countable I] : Countable (G U) := inferInstanceAs (Countable (I →₀ ZMod 2))

/-- The finite set of indices used by an element. -/
def supp (g : G U) : Finset I := (Multiplicative.toAdd g : I →₀ ZMod 2).support

/-- The neighborhood which tests containment of a finite set of points. -/
def N (U : I → Set X) (F : Finset X) : Set (G U) :=
  {g | ∀ i ∈ supp g, (↑F : Set X) ⊆ U i}

/-- A product uses only indices occurring in a factor. -/
theorem supp_mul (g h : G U) {i : I} (hi : i ∈ supp (g * h)) :
    i ∈ supp g ∨ i ∈ supp h := by
  classical
  exact Finset.mem_union.mp (Finsupp.support_add hi)

/-- Taking the inverse preserves the support. -/
theorem supp_inv (g : G U) : supp g⁻¹ = supp g :=
  Finsupp.support_neg (Multiplicative.toAdd g : I →₀ ZMod 2)

/-- The tests on finite sets form a filter basis of subgroups. -/
@[instance_reducible] def basis (U : I → Set X) : GroupFilterBasis (G U) := by
  classical
  refine groupFilterBasisOfComm (range (N U)) ⟨_, mem_range_self ∅⟩ ?_ ?_ ?_ ?_
  · rintro _ _ ⟨F, rfl⟩ ⟨D, rfl⟩
    refine ⟨_, mem_range_self (F ∪ D), fun g hg ↦ ⟨?_, ?_⟩⟩
    · exact fun i hi x hx ↦ hg i hi (Finset.mem_union_left _ hx)
    · exact fun i hi x hx ↦ hg i hi (Finset.mem_union_right _ hx)
  · rintro _ ⟨F, rfl⟩ i hi
    exact absurd hi (Finset.notMem_empty _)
  · rintro _ ⟨F, rfl⟩
    refine ⟨_, mem_range_self F, ?_⟩
    rintro _ ⟨g, hg, h, hh, rfl⟩ i hi
    exact (supp_mul g h hi).elim (hg i) (hh i)
  · rintro _ ⟨F, rfl⟩
    refine ⟨_, mem_range_self F, fun g hg i hi ↦ hg i ?_⟩
    rwa [supp_inv] at hi

instance : TopologicalSpace (G U) := (basis U).topology
instance : IsTopologicalGroup (G U) := (basis U).isTopologicalGroup

/-- Finite tests suffice to meet a set at the identity. -/
theorem closure_one (A : Set (G U)) :
    (1 : G U) ∈ closure A ↔ ∀ F : Finset X, ∃ g ∈ A, ∀ i ∈ supp g, (↑F : Set X) ⊆ U i := by
  rw [mem_closure_iff_frequently, (basis U).nhds_one_hasBasis.frequently_iff]
  constructor
  · intro h F
    obtain ⟨g, hg, ha⟩ := h _ ⟨F, rfl⟩
    exact ⟨g, ha, hg⟩
  · rintro h _ ⟨F, rfl⟩
    obtain ⟨g, ha, hg⟩ := h F
    exact ⟨g, hg, ha⟩

/-- The tests distinguish every pair of group elements. -/
theorem hausdorff (hp : ∀ i, U i ≠ univ) : T2Space (G U) := by
  refine ((basis U).t2Space_iff_sInter_subset rfl).mpr ?_
  intro g hg
  change (Multiplicative.toAdd g : I →₀ ZMod 2) = 0
  apply Finsupp.ext
  intro i
  apply Finsupp.notMem_support_iff.mp
  intro hi
  apply hp i
  refine eq_univ_of_forall fun x ↦ ?_
  have h : g ∈ N U {x} := mem_sInter.mp hg _ ⟨{x}, rfl⟩
  exact h i hi (Finset.mem_singleton_self x)

/-- An open marker for a specified index. -/
def mark (U : I → Set X) (i : I) : Set (G U) := {g | i ∈ supp g}

/-- Each marker is open, since its complement contains the test at any
point outside the corresponding member of the family. -/
theorem open_mark (hp : ∀ i, U i ≠ univ) (i : I) : IsOpen (mark U i) := by
  obtain ⟨x, hx⟩ := not_forall.mp (fun h ↦ hp i (eq_univ_of_forall h))
  apply isOpen_iff_mem_nhds.mpr
  intro g hg
  rw [(basis U).nhds_hasBasis g |>.mem_iff]
  refine ⟨_, ⟨{x}, rfl⟩, ?_⟩
  rintro _ ⟨h, hh, rfl⟩
  have hi : i ∉ supp h := fun he ↦ hx (hh i he (Finset.mem_singleton_self x))
  have h' : i ∈ supp (g * h * h⁻¹) := by rw [mul_inv_cancel_right]; exact hg
  exact (supp_mul _ _ h').resolve_right (by rwa [supp_inv])

/-- The singleton marker meets every test contained in its label. -/
theorem hit {F : Finset X} {i : I} (h : (↑F : Set X) ⊆ U i) :
    ∃ g ∈ mark U i, g ∈ N U F := by
  classical
  let g : G U := Multiplicative.ofAdd (Finsupp.single i (1 : ZMod 2))
  have hs : supp g = {i} := Finsupp.support_single _ one_ne_zero
  refine ⟨g, show i ∈ supp g from hs.symm ▸ Finset.mem_singleton_self i, ?_⟩
  intro j hj
  rwa [Finset.mem_singleton.mp (hs ▸ hj : j ∈ ({i} : Finset I))]

end TopologyByExample.OpenProblems.Resolved.Marker
