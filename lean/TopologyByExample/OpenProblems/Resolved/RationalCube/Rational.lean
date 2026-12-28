/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RationalCube.Circle
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Choosing a character on the rational direct sum

The compact group of all characters hits prescribed open arcs on each
member of a countable family of infinite sets. For sets of words supported
on an initial segment, the remaining generator values can be prescribed
independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RationalCube

/-- The rational direct sum on the countable ordinals. -/
abbrev Word := OmegaOne →₀ ℚ

/-- One member of a fixed countable basis of the circle. -/
abbrev Arc := ↥(countableBasis UnitAddCircle)

private def dual : AddSubgroup (Word → UnitAddCircle) where
  carrier := {f | ∀ x y, f (x + y) = f x + f y}
  zero_mem' := by simp
  add_mem' := by
    intro f g hf hg x y
    simp only [Pi.add_apply, hf x y, hg x y]
    abel
  neg_mem' := by
    intro f hf x y
    simp only [Pi.neg_apply, hf x y, neg_add]

private instance : CompactSpace dual := by
  have hc : IsClosed (dual : Set (Word → UnitAddCircle)) := by
    change IsClosed {f : Word → UnitAddCircle | ∀ x y, f (x + y) = f x + f y}
    simp only [ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
      isClosed_eq (continuous_apply _) ((continuous_apply x).add (continuous_apply y))
  exact isCompact_iff_compactSpace.mp hc.isCompact

private def eval (x : Word) : dual →+ UnitAddCircle :=
  AddMonoidHom.mk' (fun χ ↦ χ.val x) (fun _ _ ↦ rfl)

private theorem onto {x : Word} (hx : x ≠ 0) (z : UnitAddCircle) : ∃ χ, eval x χ = z := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (show (⇑x) ≠ (⇑(0 : Word)) from
    fun h ↦ hx (DFunLike.coe_injective h))
  have h : (x i : ℝ) ≠ 0 := by exact_mod_cast hi
  obtain ⟨b⟩ := z
  let f (w : Word) : UnitAddCircle := ((w i : ℝ) * (b / x i) : ℝ)
  have hf : f ∈ dual := by
    intro v w
    simp only [f, Finsupp.add_apply, Rat.cast_add, add_mul, AddCircle.coe_add]
  refine ⟨⟨f, hf⟩, ?_⟩
  change (((x i : ℝ) * (b / x i) : ℝ) : UnitAddCircle) = (b : UnitAddCircle)
  rw [mul_div_cancel₀ _ h]

private theorem dense_choices {S : Set Word} (hs : S.Infinite) (W : Arc) :
    Dense {χ : dual | ∃ x ∈ S, eval x χ ∈ W.val} := by
  apply dense_iff_inter_open.mpr
  intro U ho hu
  let e := hs.natEmbedding S
  let f : ℕ → Word := fun i ↦ (e i).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have h (i j : ℕ) (hij : i < j) (L : ℕ) (hL : 0 < L) :
      ∃ χ, 1 / 2 ≤ ‖L • (eval (f i) χ - eval (f j) χ)‖ := by
    have hn : L • (f i - f j) ≠ 0 := by
      exact (smul_ne_zero hL.ne' (sub_ne_zero.mpr (hf.ne hij.ne)))
    obtain ⟨χ, hχ⟩ := onto hn ((1 / 2 : ℝ) : UnitAddCircle)
    let g : Word →+ UnitAddCircle := AddMonoidHom.mk' χ.val χ.property
    change g (L • (f i - f j)) = _ at hχ
    refine ⟨χ, ?_⟩
    change 1 / 2 ≤ ‖L • (g (f i) - g (f j))‖
    rw [← map_sub, ← map_nsmul, hχ, AddCircle.norm_half_period_eq, abs_one]
  obtain ⟨χ, hχ, i, hi⟩ := hit_arc (fun i ↦ eval (f i)) h ho hu
    (isOpen_of_mem_countableBasis W.property) (nonempty_of_mem_countableBasis W.property)
  exact ⟨χ, hχ, f i, (e i).property, hi⟩

private theorem simultaneous {ι : Type} [Countable ι] (S : ι → Set Word)
    (hs : ∀ i, (S i).Infinite) :
    ∃ χ : Word →+ UnitAddCircle, ∀ i, ∀ W : Arc, ∃ x ∈ S i, χ x ∈ W.val := by
  let V (p : ι × Arc) := {χ : dual | ∃ x ∈ S p.1, eval x χ ∈ p.2.val}
  have ho (p) : IsOpen (V p) := by
    simp only [V, ofPred_exists, ofPred_and]
    apply isOpen_iUnion
    intro x
    exact isOpen_const.inter ((isOpen_of_mem_countableBasis p.2.property).preimage
      ((continuous_apply x).comp continuous_subtypeVal))
  obtain ⟨χ, hχ⟩ := (dense_iInter_of_isOpen ho fun p ↦ dense_choices (hs p.1) p.2).nonempty
  exact ⟨AddMonoidHom.mk' χ.val χ.property, fun i W ↦ mem_iInter.mp hχ (i, W)⟩

private theorem one_onto (z : UnitAddCircle) : ∃ f : ℚ →+ UnitAddCircle, f 1 = z := by
  obtain ⟨a⟩ := z
  let g (q : ℚ) : UnitAddCircle := ((q : ℝ) * a : ℝ)
  have hg (q r : ℚ) : g (q + r) = g q + g r := by
    simp only [g, Rat.cast_add, add_mul, AddCircle.coe_add]
  refine ⟨AddMonoidHom.mk' g hg, ?_⟩
  change (((((1 : ℚ) : ℝ) * a) : ℝ) : UnitAddCircle) = (a : UnitAddCircle)
  rw [Rat.cast_one, one_mul]

/-- Meet all countably many density requirements and prescribe every generator value
outside the part of the basis used by the requirements. -/
theorem choose_character {ι : Type} [Countable ι] (S : ι → Set Word)
    (hs : ∀ i, (S i).Infinite) (ν : OmegaOne)
    (hb : ∀ i, ∀ x ∈ S i, ∀ ξ ∈ x.support, ξ < ν) (y : OmegaOne → UnitAddCircle) :
    ∃ χ : Word →+ UnitAddCircle, (∀ ξ, ν ≤ ξ → χ (Finsupp.single ξ 1) = y ξ) ∧
      ∀ i, ∀ W : Arc, ∃ x ∈ S i, χ x ∈ W.val := by
  obtain ⟨f, hf⟩ := simultaneous S hs
  choose g hg using fun ξ ↦ one_onto (y ξ)
  let a := Finsupp.liftAddHom.symm f
  let b (ξ) := if ξ < ν then a ξ else g ξ
  refine ⟨Finsupp.liftAddHom b, fun ξ hξ ↦ ?_, fun i W ↦ ?_⟩
  · rw [Finsupp.liftAddHom_apply_single, show b ξ = g ξ from ite_eq_right (not_lt.mpr hξ), hg]
  obtain ⟨x, hx, hw⟩ := hf i W
  have he : Finsupp.liftAddHom b x = Finsupp.liftAddHom a x := by
    rw [Finsupp.liftAddHom_apply, Finsupp.liftAddHom_apply]
    exact Finset.sum_congr rfl fun ξ hξ ↦ by simp only [b, ite_eq_left (hb i x hx ξ hξ)]
  refine ⟨x, hx, ?_⟩
  rwa [he, show Finsupp.liftAddHom a = f from Finsupp.liftAddHom.apply_symm_apply _]

/-- Requiring the same choice after deleting finite initial segments gives
infinitely many hits on each test. -/
theorem choose_repeated {ι : Type} [Countable ι] (S : ι → Set Word)
    (hs : ∀ i, (S i).Infinite) (ν : OmegaOne)
    (hb : ∀ i, ∀ x ∈ S i, ∀ ξ ∈ x.support, ξ < ν) (y : OmegaOne → UnitAddCircle) :
    ∃ χ : Word →+ UnitAddCircle, (∀ ξ, ν ≤ ξ → χ (Finsupp.single ξ 1) = y ξ) ∧
      ∀ i, ∀ W : Arc, {x ∈ S i | χ x ∈ W.val}.Infinite := by
  let f (i : ι) (n : ℕ) : Word := ((hs i).natEmbedding _ n).val
  have hi (i) : Function.Injective (f i) :=
    Subtype.val_injective.comp ((hs i).natEmbedding _).injective
  let T (p : ι × ℕ) := f p.1 '' Ioi p.2
  have ht (p) : (T p).Infinite := (Ioi_infinite _).image (hi p.1).injOn
  obtain ⟨χ, he, hm⟩ := choose_character T ht ν
    (by rintro ⟨i, k⟩ _ ⟨n, -, rfl⟩; exact hb i _ (((hs i).natEmbedding _ n).property)) y
  refine ⟨χ, he, fun i W h ↦ ?_⟩
  obtain ⟨k, hk⟩ := (h.preimage (hi i).injOn).bddAbove
  obtain ⟨_, ⟨n, hn, rfl⟩, hw⟩ := hm (i,k) W
  exact (not_le.mpr hn) (hk (show f i n ∈ {x ∈ S i | χ x ∈ W.val} from
    ⟨((hs i).natEmbedding _ n).property, hw⟩))

end TopologyByExample.OpenProblems.Resolved.RationalCube
