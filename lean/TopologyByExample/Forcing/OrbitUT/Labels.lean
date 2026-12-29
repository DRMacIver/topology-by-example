/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Forcing.OrbitUT.Basic
public import TopologyByExample.Forcing.Principles.CantorTrees
public import TopologyByExample.Theorems.LabelledTowers.Basic
import all TopologyByExample.Forcing.SequentialModels.QSetSentence

/-!
# The two codings of the labels of a tower

A list of distinct Cantor reals indexed by the first uncountable ordinal is
a Q-set exactly when the range of the coded graph is a Q-set in the universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.OrbitUT

open Set TransitiveModel UniverseCode CantorTree

local notation "V" => Set.univ
local notation "W" => aleph1In V

/-- Code a tower index by the corresponding von Neumann ordinal. -/
abbrev indexCode (i : OmegaOne) : ZFSet.{0} := spaceOmegaOneIso i

/-- The function graph has the prescribed labels on every ordinal code. -/
@[expose] def Labels (X : ZFSet.{0}) (x : OmegaOne ↪ (ℕ → Bool)) : Prop :=
  ∀ i, apply X (indexCode i) = cantor.enc (x i)

variable {X : ZFSet.{0}} {x : OmegaOne ↪ (ℕ → Bool)}

theorem Labels.bit (h : Labels X x) (i : OmegaOne) (n : ℕ) :
    ZFSet.pair (zfNat n) (zfNat 1) ∈ apply X (indexCode i) ↔ x i n = true := by
  rw [h i, CantorTree.pair_mem_iff]
  exact alphabet.inj.eq_iff (b := true)

theorem Labels.qset (h : Labels X x) (hi : IsInjection W (cantorRealsIn V) X) :
    IsQSetIn V (ran X) ↔ IsQSubset (range x) := by
  have he : ran X = cantor.subsetCode (range x) := by
    ext y
    rw [cantor.mem_subsetCode]
    constructor
    · intro hy
      obtain ⟨z, hz⟩ := mem_ran.mp hy
      obtain ⟨i, rfl⟩ := exists_spaceOmegaOneIso_eq (ZFSet.pair_mem_prod.mp (hi.1.1 hz)).1
      exact ⟨_, mem_range_self i, (h i).symm.trans (apply_eq_of_mem (isFunction_of_isFunc hi.1) hz)⟩
    · rintro ⟨_, ⟨i, rfl⟩, rfl⟩
      rw [← h i]
      exact apply_mem_ran_of_isFunc hi.1 (spaceOmegaOneIso i).property
  rw [he]
  exact isQSetIn_iff

theorem decode_labels (hi : IsInjection W (cantorRealsIn V) X) :
    ∃ x : OmegaOne ↪ (ℕ → Bool), Labels X x := by
  choose x hx using fun i ↦ (cantor.mem_iff _).mp
    (apply_mem_codomain hi.1 (spaceOmegaOneIso i).property)
  have hinj : Function.Injective x := fun i j e ↦ spaceOmegaOneIso.injective
    (Subtype.ext (hi.apply_inj (spaceOmegaOneIso i).property (spaceOmegaOneIso j).property
      ((hx i).symm.trans ((congrArg cantor.enc e).trans (hx j)))))
  exact ⟨⟨x, hinj⟩, fun i ↦ (hx i).symm⟩

theorem encode_labels (x : OmegaOne ↪ (ℕ → Bool)) :
    ∃ X, IsInjection W (cantorRealsIn V) X ∧ Labels X x := by
  let X := funGraph W (fun a ↦ cantor.enc (x (spaceOmegaOneIso.symm a)))
  have hf : ZFSet.IsFunc W (cantorRealsIn V) X := isFunc_funGraph (fun _ ↦ cantor.mem _)
  have h (i) : apply X (indexCode i) = cantor.enc (x i) := by
    unfold X
    rw [apply_funGraph _ (spaceOmegaOneIso i).property,
      OrderIso.symm_apply_apply]
  refine ⟨X, isInjection_of_apply_inj hf ?_, h⟩
  intro i hi j hj e
  obtain ⟨i, rfl⟩ := exists_spaceOmegaOneIso_eq hi
  obtain ⟨j, rfl⟩ := exists_spaceOmegaOneIso_eq hj
  rw [h i, h j] at e
  exact congrArg indexCode (x.injective (cantor.inj e))

end TopologyByExample.Forcing.OrbitUT
