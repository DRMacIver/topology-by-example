/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CpFanIndexed

/-!
# The Menger test on a coded basis

Suppose basic open sets have codes in a fixed set and their labels are exhausted by finite
levels. The Menger property is equivalent to a test on subsets of the product of ω with the
set of codes. A single function on ω gives a level in each row. The same test works for the
product basis with pairs of labels, using a common bound in both coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open CoverGames Set TopologicalSpace TransitiveModel

/-- A basis whose labels are encoded in `I` and eventually belong to every level.
The labels can name the same open set more than once. -/
structure CodedBasis (X : Type*) [TopologicalSpace X] (ι : Type*) (I : ZFSet.{0}) where
  /-- The code of a label. -/
  code : ι → ZFSet.{0}
  /-- Every code belongs to the index set. -/
  mem : ∀ i, code i ∈ I
  /-- Distinct labels have distinct codes. -/
  inj : Function.Injective code
  /-- The basic open set associated to a label. -/
  basic : ι → Set X
  /-- These open sets form a basis. -/
  basis : IsTopologicalBasis (range basic)
  /-- Which labels can be selected with a given bound. -/
  level : ℕ → Set ι
  /-- Each level consists of finitely many labels. -/
  finite : ∀ k, (level k).Finite
  /-- Increasing the bound sufficiently includes any given label. -/
  exhaust : ∀ i, ∃ m, ∀ k ≥ m, i ∈ level k

namespace CodedBasis

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {ι κ : Type*}
variable {I J : ZFSet.{0}} (B : CodedBasis X ι I)

/-- The rectangular basis, using the same level in each coordinate. -/
@[expose] noncomputable def prod (C : CodedBasis Y κ J) :
    CodedBasis (X × Y) (ι × κ) (ZFSet.prod I J) where
  code p := ZFSet.pair (B.code p.1) (C.code p.2)
  mem p := ZFSet.pair_mem_prod.mpr ⟨B.mem p.1, C.mem p.2⟩
  inj _ _ he := Prod.ext (B.inj (ZFSet.pair_inj.mp he).1) (C.inj (ZFSet.pair_inj.mp he).2)
  basic p := B.basic p.1 ×ˢ C.basic p.2
  basis := by
    convert B.basis.prod C.basis using 1
    ext W
    constructor
    · rintro ⟨⟨i, j⟩, rfl⟩
      exact ⟨_, mem_range_self i, _, mem_range_self j, rfl⟩
    · rintro ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, rfl⟩
      exact ⟨(i, j), rfl⟩
  level k := B.level k ×ˢ C.level k
  finite k := (B.finite k).prod (C.finite k)
  exhaust p := by
    obtain ⟨m, hm⟩ := B.exhaust p.1
    obtain ⟨n, hn⟩ := C.exhaust p.2
    exact ⟨max m n, fun k hk ↦ ⟨hm k (le_of_max_le_left hk), hn k (le_of_max_le_right hk)⟩⟩

/-- Each row of the code covers `X`. Choosing all available sets up to the indicated
level in each row should still cover `X`. -/
@[expose] def Test : Prop :=
  ∀ U ∈ powersetIn Set.univ (ZFSet.prod ZFSet.omega I),
    (∀ n : ℕ, ∀ x : X, ∃ i, ZFSet.pair (zfNat n) (B.code i) ∈ U ∧ x ∈ B.basic i) →
    ∃ f : ℕ → ℕ, ∀ x : X, ∃ n i, ZFSet.pair (zfNat n) (B.code i) ∈ U ∧
      x ∈ B.basic i ∧ i ∈ B.level (f n)

/-- Encode the sequence of refinements by all basic open sets lying in a cover member. -/
private theorem exists_refinement (V : ℕ → Set (Set X)) (hv : ∀ n, Legal .point (V n)) :
    ∃ U ∈ powersetIn Set.univ (ZFSet.prod ZFSet.omega I),
      (∀ n : ℕ, ∀ x : X, ∃ i, ZFSet.pair (zfNat n) (B.code i) ∈ U ∧ x ∈ B.basic i) ∧
      ∀ n : ℕ, ∀ i, ZFSet.pair (zfNat n) (B.code i) ∈ U → ∃ W ∈ V n, B.basic i ⊆ W := by
  let P (p : ZFSet.{0}) := ∃ n : ℕ, ∃ i, p = ZFSet.pair (zfNat n) (B.code i) ∧
    ∃ W ∈ V n, B.basic i ⊆ W
  refine ⟨ZFSet.sep P (ZFSet.prod ZFSet.omega I), mem_powersetIn_univ.mpr ZFSet.sep_subset,
    fun n x ↦ ?_, fun n i hi ↦ ?_⟩
  · obtain ⟨W, hw, hx⟩ := (hv n).2.2.2 {x} ⟨x, rfl⟩
    obtain ⟨_, ⟨i, rfl⟩, hxi, hs⟩ :=
      B.basis.exists_subset_of_mem_open (hx (mem_singleton _)) ((hv n).2.1 W hw)
    exact ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, B.mem i⟩,
      n, i, rfl, W, hw, hs⟩, hxi⟩
  · obtain ⟨-, m, j, he, h⟩ := ZFSet.mem_sep.mp hi
    obtain rfl := zfNat_injective (ZFSet.pair_inj.mp he).1
    obtain rfl := B.inj (ZFSet.pair_inj.mp he).2
    exact h

/-- The coded test implies Menger selection for arbitrary open covers. -/
theorem wins_of_test (h : B.Test) : Wins .point .fin .sequence X := by
  classical
  apply Wins.of_selections
  intro V hv
  obtain ⟨U, hu, hc, hr⟩ := B.exists_refinement V hv
  obtain ⟨f, hf⟩ := h U hu hc
  choose! W hw hs using hr
  let T (n : ℕ) := {i ∈ B.level (f n) | ZFSet.pair (zfNat n) (B.code i) ∈ U}
  refine ⟨fun n ↦ W n '' T n, fun n ↦ ⟨?_, ((B.finite (f n)).subset
    (show T n ⊆ B.level (f n) from fun _ hi ↦ hi.1)).image _⟩, ?_⟩
  · rintro _ ⟨i, hi, rfl⟩
    exact hw n i hi.2
  · rintro _ ⟨x, rfl⟩
    obtain ⟨n, i, hi, hx, hb⟩ := hf x
    exact ⟨_, mem_iUnion.mpr ⟨n, ⟨i, ⟨hb, hi⟩, rfl⟩⟩, singleton_subset_iff.mpr (hs n i hi hx)⟩

/-- Every finite choice in a row can be covered by some level of the basis. -/
theorem test_of_wins (h : Wins .point .fin .sequence X) : B.Test := by
  classical
  intro U _ hc
  rcases isEmpty_or_nonempty X with he | hX
  · exact ⟨fun _ ↦ 0, isEmptyElim⟩
  obtain ⟨a⟩ := hX
  let V (n : ℕ) := {W | ∃ i, ZFSet.pair (zfNat n) (B.code i) ∈ U ∧ B.basic i = W}
  have hv (n) : Legal .point (V n) := by
    obtain ⟨i, hi, -⟩ := hc n a
    refine ⟨⟨_, i, hi, rfl⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨j, -, rfl⟩
      exact B.basis.isOpen (mem_range_self j)
    · rintro _ ⟨x, rfl⟩
      obtain ⟨j, hj, hx⟩ := hc n x
      exact ⟨_, ⟨j, hj, rfl⟩, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hs, hh⟩ := hF V hv
  have bound (n : ℕ) : ∃ m : ℕ, ∀ W ∈ F V n, ∃ i,
      ZFSet.pair (zfNat n) (B.code i) ∈ U ∧ B.basic i = W ∧ i ∈ B.level m := by
    have hex (W) (hw : W ∈ F V n) : ∃ b, ∀ k ≥ b, ∃ i,
        ZFSet.pair (zfNat n) (B.code i) ∈ U ∧ B.basic i = W ∧ i ∈ B.level k := by
      obtain ⟨i, hi, rfl⟩ := (hs n).1 hw
      obtain ⟨b, hb⟩ := B.exhaust i
      exact ⟨b, fun k hk ↦ ⟨i, hi, rfl, hb k hk⟩⟩
    choose! b hb using hex
    have hfin : (F V n).Finite := (hs n).2
    obtain ⟨m, hm⟩ := (hfin.image b).bddAbove
    exact ⟨m, fun W hw ↦ hb W hw m (hm (mem_image_of_mem _ hw))⟩
  choose f hf using bound
  refine ⟨f, fun x ↦ ?_⟩
  obtain ⟨W, hw, hx⟩ := hh {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  obtain ⟨i, hi, rfl, hb⟩ := hf n W hn
  exact ⟨n, i, hi, hx (mem_singleton _), hb⟩

/-- It suffices to test sequences of covers by members of the coded basis. -/
theorem test_iff : B.Test ↔ Wins .point .fin .sequence X := ⟨B.wins_of_test, B.test_of_wins⟩

end CodedBasis

end TopologyByExample.Forcing.Internal
