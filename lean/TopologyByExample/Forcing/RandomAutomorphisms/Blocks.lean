/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Averages
public import TopologyByExample.Forcing.RandomAutomorphisms.Reading
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomAutomorphisms.Homogeneity

/-!
# Changes of a generic sequence on a block of coordinates

Let `y` be a sequence of coin tosses which is generic for random forcing over `M`, and let the
block `a` be a sequence of coordinates in `M`. If a set `C` of natural numbers is read from
coordinates outside the block, then the sequence `addAt a C y`, in which the tosses `a m` for
`m ∈ C` are changed, is generic and gives the same extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.RandomColumns

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega.{u} ⊆ κ)
  {a b e : ℕ → ZFSet.{u}} {y : ZFSet.{u} → Bool} {C : Set ℕ}

/-- The sequence `y` of coin tosses is generic for the random reals with coordinates in `κ`. -/
@[expose] def Gen (y : ZFSet.{u} → Bool) : Prop :=
  IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω y)

/-- The image of a sequence of coordinates under an injection. -/
theorem Coord.map (hκ : κ ∈ M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier)
    (hji : IsInjection κ κ j) (he : Coord M.carrier κ e) :
    Coord M.carrier κ fun i ↦ apply j (e i) := by
  obtain ⟨f, hf, hfi, hfe⟩ := he
  have hc : ZFSet.IsFunc ZFSet.omega κ (compFunc ZFSet.omega κ κ f j) :=
    isFunc_compFunc hfi.1 hji.1
  refine ⟨compFunc ZFSet.omega κ κ f j, compFunc_mem omega_mem hκ hκ hf hj, ⟨hc, ?_⟩, fun i ↦ ?_⟩
  · intro x₁ hx₁ x₂ hx₂ z hzc h₁ h₂
    obtain ⟨_, _, y₁, hy₁, hxy₁, hyz₁⟩ := pair_mem_compFunc.mp h₁
    obtain ⟨_, _, y₂, hy₂, hxy₂, hyz₂⟩ := pair_mem_compFunc.mp h₂
    obtain rfl := hji.2 y₁ hy₁ y₂ hy₂ z hzc hyz₁ hyz₂
    exact hfi.2 x₁ hx₁ x₂ hx₂ y₁ hy₁ hxy₁ hxy₂
  · have hm := apply_mem_codomain hfi.1 (zfNat_mem_omega i)
    refine (apply_eq_of_mem (isFunction_of_isFunc hc) (pair_mem_compFunc.mpr
      ⟨zfNat_mem_omega i, apply_mem_codomain hji.1 (hfe i ▸ hm), e i, hfe i ▸ hm,
        hfe i ▸ pair_place hfi i, ?_⟩)).symm
    exact pair_apply_mem (isFunction_of_isFunc hji.1)
      ((dom_eq_of_isFunc hji.1).symm ▸ hfe i ▸ hm)

theorem subset_model (hy : Gen hκ hω y) : M.carrier ⊆ (model M hκ hω hy).carrier :=
  subset_genericExtension _ hy.one_mem

/-- The tosses along a sequence of coordinates belong to the extension. -/
theorem real_tosses (hy : Gen hκ hω y) (he : Coord M.carrier κ e) :
    Real (model M hκ hω hy).carrier {i | y (e i) = true} := by
  have h1 := (isBijection_idFunc κ).1
  have h (ξ) (hξ : ξ ∈ κ) : apply (idFunc κ) ξ = ξ :=
    apply_eq_of_mem (isFunction_of_isFunc h1.1) (pair_mem_idFunc.mpr ⟨hξ, rfl⟩)
  convert he.real_pull (subset_model hκ hω hy) hκ (graph_mem M hκ hω hy)
    (subset_model hκ hω hy (idFunc_mem hκ)) h1 using 1
  ext i
  constructor
  · exact fun hi ↦ ⟨e i, he.mem i, h _ (he.mem i), hi⟩
  · rintro ⟨η, hη, h2, h3⟩
    rw [h η hη] at h2
    rwa [h2] at h3

/-- Each set of natural numbers in the extension is read from a sequence of coordinates. -/
theorem exists_eq_value (hy : Gen hκ hω y) (hC : Real (model M hκ hω hy).carrier C) :
    ∃ e, Coord M.carrier κ e ∧ ∃ c ∈ M.carrier, IsLevelCode c ∧
      C = value c fun i ↦ y (e i) := by
  obtain ⟨f, hf, hfi, c, hc, hcl, h⟩ := exists_value M hκ hω hy hC
  refine ⟨_, ⟨f, hf, hfi, fun _ ↦ rfl⟩, c, hc, hcl, Set.ext fun n ↦ ?_⟩
  exact (en_mem_st (T := C) (a := n)).symm.trans (h n)

/-- **Changes of a block.** The new sequence is generic and gives the same extension. -/
theorem exists_addAt (ha : Coord M.carrier κ a) {j : ZFSet.{u}} (hj : j ∈ M.carrier)
    (hji : IsInjection κ κ j) (hja : ∀ η ∈ κ, apply j η ∉ Set.range a) (hy : Gen hκ hω y)
    (hC : Real (model M hκ hω (isGeneric_permute hκ hω hj hji hy)).carrier C) :
    ∃ h : Gen hκ hω (addAt a C y),
      (model M hκ hω h).carrier = (model M hκ hω hy).carrier := by
  classical
  obtain ⟨e, he, c, hc, hcl, rfl⟩ := exists_eq_value hκ hω _ hC
  have hem := he.mem
  obtain ⟨f, hf, hfi, hfe⟩ := he.map hκ hj hji
  have hfe (i : ℕ) : apply j (e i) = apply f (zfNat i) := hfe i
  obtain ⟨g, hg, hgi, hga⟩ := ha
  have h1 : (fun i ↦ permute κ j y (e i)) = along y f := funext fun i ↦ by
    rw [permute_apply (hem i), hfe, along]
  have h2 : ∀ ξ ∈ ran f, ξ ∉ ran g := by
    intro ξ hξ hξ'
    obtain ⟨i, hi⟩ := mem_ran.mp hξ
    obtain ⟨k, hk⟩ := mem_ran.mp hξ'
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfi.1.1 hi)).1
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgi.1.1 hk)).1
    refine hja _ (hem i) ⟨k, ?_⟩
    rw [hfe, hga, apply_eq_of_mem (isFunction_of_isFunc hfi.1) hi,
      apply_eq_of_mem (isFunction_of_isFunc hgi.1) hk]
  have h3 : addAt a (value c fun i ↦ permute κ j y (e i)) y = translate g f c y := by
    funext ξ
    rw [h1]
    unfold addAt translate
    congr 2
    refine propext (exists_congr fun n ↦ and_congr_right fun _ ↦ ?_)
    rw [hga]
    exact ⟨fun h ↦ h ▸ pair_place hgi n, apply_eq_of_mem (isFunction_of_isFunc hgi.1)⟩
  have h4 := isGeneric_translate hκ hω hg hf hc hfi h2 hy
  have h5 := model_translate hκ hω hg hf hc hfi h2 hy
  rw [h3]
  exact ⟨h4, h5⟩

/-- The set coded by `c` at the tosses along `e` can be added to a block which is disjoint
from `e`. -/
theorem exists_addAt_value (ha : Coord M.carrier κ a) (hb : Coord M.carrier κ b)
    (hab : ∀ i j, a i ≠ b j) (he : Coord M.carrier κ e) (hae : ∀ i, e i ∉ Set.range a)
    {c : ZFSet.{u}} (hc : c ∈ M.carrier) (hcl : IsLevelCode c) (hy : Gen hκ hω y) :
    ∃ h : Gen hκ hω (addAt a (value c fun i ↦ y (e i)) y),
      (model M hκ hω h).carrier = (model M hκ hω hy).carrier := by
  obtain ⟨j, hj, hji, hjr⟩ := exists_omit hκ ha hb hab
  refine exists_addAt hκ hω ha hj hji (fun η hη ↦ (hjr _ (apply_mem_codomain hji.1 hη)).mp
    ⟨η, hη, rfl⟩) hy ?_
  have hy' := isGeneric_permute hκ hω hj hji hy
  refine real_value (subset_model hκ hω hy') hc hcl ?_
  convert he.real_pull (subset_model hκ hω hy') hκ (graph_mem M hκ hω hy')
    (subset_model hκ hω hy' hj) hji using 1
  ext i
  constructor
  · intro hi
    obtain ⟨η, hη, h⟩ := (hjr _ (he.mem i)).mpr (hae i)
    exact ⟨η, hη, h, by rwa [permute_apply hη, h]⟩
  · rintro ⟨η, hη, h, h'⟩
    rwa [permute_apply hη, h] at h'

/-- The tosses in another block can be added to a block. -/
theorem exists_addAt_tosses (ha : Coord M.carrier κ a) (hb : Coord M.carrier κ b)
    (hab : ∀ i j, a i ≠ b j) (hy : Gen hκ hω y) :
    ∃ h : Gen hκ hω (addAt a {m | y (b m) = true} y),
      (model M hκ hω h).carrier = (model M hκ hω hy).carrier := by
  obtain ⟨j, hj, hji, hjr⟩ := exists_omit hκ ha hb hab
  refine exists_addAt hκ hω ha hj hji (fun η hη ↦ (hjr _ (apply_mem_codomain hji.1 hη)).mp
    ⟨η, hη, rfl⟩) hy ?_
  have hy' := isGeneric_permute hκ hω hj hji hy
  convert hb.real_pull (subset_model hκ hω hy') hκ (graph_mem M hκ hω hy')
    (subset_model hκ hω hy' hj) hji using 1
  ext i
  constructor
  · intro hi
    obtain ⟨η, hη, h⟩ := (hjr _ (hb.mem i)).mpr fun ⟨k, hk⟩ ↦ hab k i hk
    exact ⟨η, hη, h, by rwa [permute_apply hη, h]⟩
  · rintro ⟨η, hη, h, h'⟩
    rwa [permute_apply hη, h] at h'

/-- A finite set can be added to a block. -/
theorem exists_addAt_finset (ha : Coord M.carrier κ a) (hb : Coord M.carrier κ b)
    (hab : ∀ i j, a i ≠ b j) (F : Finset ℕ) (hy : Gen hκ hω y) :
    ∃ h : Gen hκ hω (addAt a F y),
      (model M hκ hω h).carrier = (model M hκ hω hy).carrier := by
  obtain ⟨j, hj, hji, hjr⟩ := exists_omit hκ ha hb hab
  exact exists_addAt hκ hω ha hj hji (fun η hη ↦ (hjr _ (apply_mem_codomain hji.1 hη)).mp
    ⟨η, hη, rfl⟩) hy (STerm.real (.setOf (P := fun i _ ↦ i ∈ F) (by rdef)))

end TopologyByExample.RandomAutomorphisms
