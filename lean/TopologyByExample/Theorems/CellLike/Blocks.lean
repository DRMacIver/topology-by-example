/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IndependentSum
public import TopologyByExample.Theorems.CellLike.SimpleValues

/-!
# Homogeneous families in a free system

Choose a vector-space basis for each part of a graded subspace.
Realizing it gives a homogeneous family with the prescribed
image, independent under an injective realization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Generators

/-- A graded subspace, without an action requirement. -/
structure Block (P : Generators) where
  /-- A subspace in each degree. -/
  part : ∀ p, Submodule F (P.V p)

namespace Block

variable {P : Generators} {p : ℕ} {X : SSet.{0}} (U : P.Block)

/-- The chosen basis in each degree. -/
def basis (p : ℕ) : Module.Basis (Module.Free.ChooseBasisIndex F (U.part p)) F (U.part p) :=
  Module.Free.chooseBasis _ _

/-- Indices for the degree-p basis. -/
abbrev Ind (p : ℕ) := Module.Free.ChooseBasisIndex F (U.part p)

/-- All the indices, including their degrees. -/
abbrev Index := Σ p, U.Ind p

theorem finite_ind (p : ℕ) : Finite (U.Ind p) :=
  Finite.of_injective _ (U.basis p).injective

/-- The index embedding of one degree. -/
def embed (p : ℕ) : U.Ind p ↪ U.Index := ⟨Sigma.mk p, sigma_mk_injective⟩

/-- The operation vector attached to each index. -/
def vec (i : U.Index) : P.V i.1 := (U.basis i.1 i.2).val

theorem vec_mem (i : U.Index) : U.vec i ∈ U.part i.1 := (U.basis _ _).property

theorem vec_ne_zero (i : U.Index) : U.vec i ≠ 0 :=
  fun e ↦ (U.basis _).ne_zero i.2 (Subtype.ext e)

theorem vec_starts {n : ℕ} (h : P.Starts n) (i : U.Index) : n ≤ i.1 :=
  le_of_not_gt fun he ↦ U.vec_ne_zero i (h.zero he _)

/-- The basis realized as classes. -/
def family (A : P.Values X) : Family X U.Index :=
  ⟨Sigma.fst, fun i ↦ A.val _ (U.vec i), fun _ ↦ A.pure _ _⟩

theorem family_finite (A : P.Values X) : (U.family A).LocallyFinite := by
  intro n
  let _ := U.finite_ind n
  apply Finite.of_surjective (fun i : U.Ind n ↦
    (⟨U.embed n i, rfl⟩ : (U.family A).Index n))
  rintro ⟨⟨p, i⟩, h⟩
  change p = n at h
  subst n
  exact ⟨i, rfl⟩

theorem indexed {s : Finset U.Index} (hs : ∀ i ∈ s, i.1 = p) :
    ∃ t : Finset (U.Ind p), t.map (U.embed p) = s := by
  apply finite_preimage
  rintro ⟨n, i⟩ hi
  have h : n = p := hs _ hi
  subst p
  exact ⟨i, rfl⟩

theorem vec_sum {s : Finset U.Index} (hs : ∀ i ∈ s, i.1 = p)
    (A : P.Values X) : ∃ x ∈ U.part p, A.val p x = (U.family A).total s := by
  obtain ⟨t, rfl⟩ := U.indexed hs
  refine ⟨(∑ i ∈ t, U.basis p i).val, Subtype.property _, ?_⟩
  rw [Submodule.coe_sum, map_sum, Family.total, sum_map]
  rfl

theorem independent (A : P.Values X) (ha : Injective (A.val p)) :
    (U.family A).Independent p := by
  intro s hs he
  obtain ⟨t, rfl⟩ := U.indexed (p := p) hs
  have hz : ∑ i ∈ t, U.basis p i = 0 := by
    apply Subtype.ext
    apply ha
    rw [Submodule.coe_sum, map_sum, Submodule.coe_zero, map_zero]
    rw [Family.total, sum_map] at he
    exact he
  rw [basis_sum_zero (U.basis p) hz, map_empty]

theorem span (A : P.Values X) (n : ℕ) :
    (U.family A).span n = (U.part n).map (A.val n) := by
  classical
  apply le_antisymm
  · rintro _ ⟨s, hs, rfl⟩
    exact U.vec_sum hs A
  · rintro _ ⟨x, hx, rfl⟩
    let _ := U.finite_ind n
    let _ := Fintype.ofFinite (U.Ind n)
    have he := congrArg (fun y : U.part n ↦ y.val) ((U.basis n).sum_repr ⟨x, hx⟩)
    change (∑ i, _ • U.basis n i).val = x at he
    rw [← he, Submodule.coe_sum, map_sum]
    apply Submodule.sum_mem
    intro i _
    rw [Submodule.coe_smul_of_tower, map_smul]
    exact Submodule.smul_mem _ _ ((U.family A).val_mem (U.embed n i))

end Block

end Generators

end TopologyByExample.CellLike
