/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.AlexandrovDiscrete
public import Mathlib.Topology.Separation.PerfectlyNormal
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SeparationVariants
import Mathlib.Basic.Finite.Sum
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.Separation
import Mathlib.Tactic.TypeStar

/-!
# The Sierpiński join of two spaces

Given topological spaces `X` and `Y`, their *Sierpiński join* `SierpinskiJoin X Y` (notation
`X ◁ Y`) has underlying set `X ⊕ Y`. A subset `W` is open if and only if its traces on `X`
and `Y` are open and, whenever `W` meets `X`, it contains all of `Y`.

Equivalently, `Y` sits inside `X ◁ Y` as an open subspace and `X` as a complementary closed
subspace, with every point of `Y` specialising to every point of `X` and no point of `X`
specialising to any point of `Y`. Replacing the open point of the Sierpiński space by `Y` and
the closed point by `X` yields `X ◁ Y`. When `X` is a singleton, `X ◁ Y` is the open
extension of `Y`; when `Y` is a singleton, `X ◁ Y` is the closed extension of `X`.

## Main definitions

* `TopologyByExample.SierpinskiJoin X Y`: the Sierpiński join of `X` and `Y`.
* `TopologyByExample.SierpinskiJoin.inl`, `TopologyByExample.SierpinskiJoin.inr`: the
  closed and open inclusions of `X` and `Y`.

## Transfer theorems

* `inl` is a closed embedding and `inr` is an open embedding; when `Y` is nonempty, `range inr`
  is dense.
* `X ◁ Y` is T₀, first countable, second countable, Alexandrov, hereditarily connected,
  finite, or countable if and only if both `X` and `Y` are.
* When both `X` and `Y` are nonempty:
  * `X ◁ Y` fails R₀ and therefore fails T₁, T₂, T₂½, functional Hausdorffness, regularity,
    complete regularity, perfect normality, metrizability, complete metrizability, discreteness,
    total disconnectedness, total separatedness, zero-dimensionality and total path
    disconnectedness.
  * `X ◁ Y` is path connected, connected, strongly connected, and pseudocompact.
  * `X ◁ Y` is normal (and ultraconnected) if and only if `X` is ultraconnected.
  * `X ◁ Y` is completely normal if and only if `X` is hereditarily connected and `Y` is
    completely normal.
  * `X ◁ Y` is locally connected (locally path connected, separable, hyperconnected, Baire)
    if and only if `Y` is.
  * `X ◁ Y` is compact (Lindelöf, σ-compact, countably compact, sequentially compact, weakly
    locally compact, limit point compact) if and only if `X` is.
  * `X ◁ Y` is paracompact (resp. locally relatively compact) if and only if `X` is compact;
    `X ◁ Y` is countably paracompact if and only if `X` is countably compact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

universe u v

/-- The Sierpiński join of `X` and `Y`: `X ⊕ Y` with `X` closed and `Y` open such that every
open set meeting `X` contains all of `Y`. -/
def SierpinskiJoin (X : Type u) (Y : Type v) : Type max u v :=
  X ⊕ Y

@[inherit_doc]
scoped infixl:65 " ◁ " => SierpinskiJoin

namespace SierpinskiJoin

section Structure

variable {X : Type u} {Y : Type v}

/-- The closed inclusion of the upper (closed) summand `X` into `X ◁ Y`. -/
def inl (x : X) : X ◁ Y :=
  Sum.inl x

/-- The open inclusion of the lower (open) summand `Y` into `X ◁ Y`. -/
def inr (y : Y) : X ◁ Y :=
  Sum.inr y

/-- Eliminator matching `inl` and `inr`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {motive : X ◁ Y → Sort*} (hl : ∀ x, motive (inl x))
    (hr : ∀ y, motive (inr y)) : ∀ z, motive z
  | .inl x => hl x
  | .inr y => hr y

/-- Underlying set equivalence `X ◁ Y ≃ X ⊕ Y`. -/
def equivSum (X : Type u) (Y : Type v) : X ◁ Y ≃ X ⊕ Y :=
  Equiv.refl _

theorem inl_injective : Injective (inl : X → X ◁ Y) :=
  Sum.inl_injective

theorem inr_injective : Injective (inr : Y → X ◁ Y) :=
  Sum.inr_injective

@[simp]
theorem inl_inj {x₁ x₂ : X} : (inl x₁ : X ◁ Y) = inl x₂ ↔ x₁ = x₂ :=
  inl_injective.eq_iff

@[simp]
theorem inr_inj {y₁ y₂ : Y} : (inr y₁ : X ◁ Y) = inr y₂ ↔ y₁ = y₂ :=
  inr_injective.eq_iff

@[simp]
theorem inl_ne_inr (x : X) (y : Y) : (inl x : X ◁ Y) ≠ inr y := by
  intro h; cases h

@[simp]
theorem inr_ne_inl (y : Y) (x : X) : (inr y : X ◁ Y) ≠ inl x := by
  intro h; cases h

@[simp]
theorem preimage_inl_image_inl (s : Set X) :
    inl ⁻¹' (inl '' s : Set (X ◁ Y)) = s :=
  inl_injective.preimage_image s

@[simp]
theorem preimage_inr_image_inr (s : Set Y) :
    inr ⁻¹' (inr '' s : Set (X ◁ Y)) = s :=
  inr_injective.preimage_image s

@[simp]
theorem preimage_inl_image_inr (s : Set Y) :
    inl ⁻¹' (inr '' s : Set (X ◁ Y)) = ∅ := by
  ext x; simp

@[simp]
theorem preimage_inr_image_inl (s : Set X) :
    inr ⁻¹' (inl '' s : Set (X ◁ Y)) = ∅ := by
  ext y; simp

@[simp]
theorem preimage_inl_range_inr :
    inl ⁻¹' range (inr : Y → X ◁ Y) = ∅ := by
  rw [← image_univ, preimage_inl_image_inr]

theorem preimage_inr_range_inr :
    inr ⁻¹' range (inr : Y → X ◁ Y) = univ := by
  rw [← image_univ, preimage_inr_image_inr]

theorem preimage_inl_range_inl :
    inl ⁻¹' range (inl : X → X ◁ Y) = univ := by
  rw [← image_univ, preimage_inl_image_inl]

@[simp]
theorem preimage_inr_range_inl :
    inr ⁻¹' range (inl : X → X ◁ Y) = ∅ := by
  rw [← image_univ, preimage_inr_image_inl]

@[simp]
theorem range_inl_union_range_inr :
    range (inl : X → X ◁ Y) ∪ range (inr : Y → X ◁ Y) = univ := by
  ext z; cases z with | hl x => simp | hr y => simp

@[simp]
theorem compl_range_inl :
    (range (inl : X → X ◁ Y))ᶜ = range (inr : Y → X ◁ Y) := by
  ext z; cases z with | hl x => simp | hr y => simp

@[simp]
theorem compl_range_inr :
    (range (inr : Y → X ◁ Y))ᶜ = range (inl : X → X ◁ Y) := by
  ext z; cases z with | hl x => simp | hr y => simp

theorem disjoint_range_inl_range_inr :
    Disjoint (range (inl : X → X ◁ Y)) (range (inr : Y → X ◁ Y)) := by
  rw [disjoint_left]
  rintro _ ⟨x, rfl⟩ ⟨y, h⟩
  exact inr_ne_inl y x h

theorem nonempty_of_left [Nonempty X] : Nonempty (X ◁ Y) :=
  Nonempty.map inl ‹_›

theorem nonempty_of_right [Nonempty Y] : Nonempty (X ◁ Y) :=
  Nonempty.map inr ‹_›

instance (priority := 100) [Nonempty X] : Nonempty (X ◁ Y) :=
  nonempty_of_left

instance (priority := 90) [Nonempty Y] : Nonempty (X ◁ Y) :=
  nonempty_of_right

instance [Finite X] [Finite Y] : Finite (X ◁ Y) :=
  Finite.of_equiv (X ⊕ Y) (equivSum X Y).symm

instance [Countable X] [Countable Y] : Countable (X ◁ Y) :=
  Countable.of_equiv (X ⊕ Y) (equivSum X Y).symm

theorem finite_iff : Finite (X ◁ Y) ↔ Finite X ∧ Finite Y :=
  ⟨fun _ ↦ ⟨Finite.of_injective (inl : X → X ◁ Y) inl_injective,
      Finite.of_injective (inr : Y → X ◁ Y) inr_injective⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

theorem countable_iff : Countable (X ◁ Y) ↔ Countable X ∧ Countable Y :=
  ⟨fun _ ↦ ⟨(inl_injective (X := X) (Y := Y)).countable,
      (inr_injective (X := X) (Y := Y)).countable⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

end Structure

section Topology

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Topology on the Sierpiński join `X ◁ Y`: a set is open iff its traces on `X` and `Y` are
open and, whenever its trace on `X` is nonempty, it contains all of `Y`. -/
instance instTopologicalSpace : TopologicalSpace (X ◁ Y) where
  IsOpen W := IsOpen (inl ⁻¹' W) ∧ IsOpen (inr ⁻¹' W) ∧ ((inl ⁻¹' W).Nonempty → inr ⁻¹' W = univ)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ ↦ preimage_univ⟩
  isOpen_inter W₁ W₂ h₁ h₂ :=
    ⟨h₁.1.inter h₂.1, h₁.2.1.inter h₂.2.1, fun ⟨x, hx₁, hx₂⟩ ↦ by
      rw [preimage_inter, h₁.2.2 ⟨x, hx₁⟩, h₂.2.2 ⟨x, hx₂⟩, univ_inter]⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, fun ⟨x, W, hW, hxW⟩ ↦ eq_univ_iff_forall.2 fun y ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (hS W hW).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (hS W hW).2.1
    · rw [mem_preimage, mem_sUnion]
      refine ⟨W, hW, ?_⟩
      have hu : inr ⁻¹' W = univ := (hS W hW).2.2 ⟨x, hxW⟩
      rw [← mem_preimage, hu]
      exact mem_univ y

theorem isOpen_iff {W : Set (X ◁ Y)} :
    IsOpen W ↔ IsOpen (inl ⁻¹' W) ∧ IsOpen (inr ⁻¹' W) ∧
      ((inl ⁻¹' W).Nonempty → inr ⁻¹' W = univ) :=
  Iff.rfl

theorem range_inr_subset_of_isOpen {W : Set (X ◁ Y)} (hW : IsOpen W)
    (hne : (inl ⁻¹' W).Nonempty) : range (inr : Y → X ◁ Y) ⊆ W := by
  rintro _ ⟨y, rfl⟩
  have hu : inr ⁻¹' W = univ := hW.2.2 hne
  rw [← mem_preimage, hu]
  exact mem_univ y

theorem isOpen_union_range_inr {U : Set X} (hU : IsOpen U) :
    IsOpen (inl '' U ∪ range (inr : Y → X ◁ Y)) := by
  refine ⟨?_, ?_, fun _ ↦ ?_⟩
  · simpa [preimage_union] using hU
  · simp [preimage_union, isOpen_univ]
  · simp [preimage_union]

theorem isOpen_image_inr {V : Set Y} (hV : IsOpen V) :
    IsOpen (inr '' V : Set (X ◁ Y)) :=
  ⟨by simp [isOpen_empty], by simpa using hV, fun ⟨_, hx⟩ ↦ by simp at hx⟩

theorem isOpen_range_inr : IsOpen (range (inr : Y → X ◁ Y)) := by
  simpa only [image_univ] using isOpen_image_inr (X := X) (Y := Y) isOpen_univ

theorem isClosed_range_inl : IsClosed (range (inl : X → X ◁ Y)) := by
  rw [← isOpen_compl_iff, compl_range_inl]
  exact isOpen_range_inr

theorem isClosed_iff {K : Set (X ◁ Y)} :
    IsClosed K ↔ IsClosed (inl ⁻¹' K) ∧ IsClosed (inr ⁻¹' K) ∧
      ((inr ⁻¹' K).Nonempty → inl ⁻¹' K = univ) := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, preimage_compl, isOpen_compl_iff,
    isOpen_compl_iff]
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨h1, h2, fun ⟨y, hy⟩ ↦ eq_univ_iff_forall.2 fun x ↦ ?_⟩
    by_contra hnx
    have h4 : (inr ⁻¹' K)ᶜ = univ := h3 ⟨x, hnx⟩
    have h5 : y ∈ (inr ⁻¹' K)ᶜ := h4.symm ▸ mem_univ y
    exact h5 hy
  · rintro ⟨h1, h2, h3⟩
    refine ⟨h1, h2, fun ⟨x, hx⟩ ↦ eq_univ_iff_forall.2 fun y ↦ ?_⟩
    by_contra hny
    have h4 : inl ⁻¹' K = univ := h3 ⟨y, not_not.1 hny⟩
    exact hx (h4.symm ▸ mem_univ x)

theorem isClosed_image_inl {F : Set X} (hF : IsClosed F) :
    IsClosed (inl '' F : Set (X ◁ Y)) :=
  isClosed_iff.2 ⟨by simpa using hF, by simp [isClosed_empty], fun ⟨_, hy⟩ ↦ by simp at hy⟩

theorem continuous_inl : Continuous (inl : X → X ◁ Y) :=
  ⟨fun _ hW ↦ hW.1⟩

theorem continuous_inr : Continuous (inr : Y → X ◁ Y) :=
  ⟨fun _ hW ↦ hW.2.1⟩

theorem isEmbedding_inl : IsEmbedding (inl : X → X ◁ Y) := by
  refine ⟨⟨?_⟩, inl_injective⟩
  ext U
  refine ⟨fun hU ↦ ⟨_, isOpen_union_range_inr hU, by simp⟩, ?_⟩
  rintro ⟨W, hW, rfl⟩
  exact hW.1

theorem isClosedEmbedding_inl : IsClosedEmbedding (inl : X → X ◁ Y) :=
  ⟨isEmbedding_inl, isClosed_range_inl⟩

theorem isOpenEmbedding_inr : IsOpenEmbedding (inr : Y → X ◁ Y) :=
  .of_continuous_injective_isOpenMap continuous_inr inr_injective fun _ hV ↦ isOpen_image_inr hV

theorem isEmbedding_inr : IsEmbedding (inr : Y → X ◁ Y) :=
  isOpenEmbedding_inr.isEmbedding

/-- A Sierpiński join with empty `Y` is homeomorphic to `X`. -/
def homeoLeft [IsEmpty Y] : X ◁ Y ≃ₜ X where
  toFun z := match z with | .inl x => x | .inr y => isEmptyElim y
  invFun := inl
  left_inv z := by cases z with | hl _ => rfl | hr y => exact isEmptyElim y
  right_inv _ := rfl
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ⟨?_, ?_, fun _ ↦ eq_univ_of_forall isEmptyElim⟩
    · have heq : inl ⁻¹' ((fun z : X ◁ Y ↦
          match z with | .inl x => x | .inr y => isEmptyElim y) ⁻¹' U) = U := by
        ext x; rfl
      rwa [heq]
    · exact (show inr ⁻¹' ((fun z : X ◁ Y ↦
          match z with | .inl x => x | .inr y => isEmptyElim y) ⁻¹' U) = ∅ from
        eq_empty_of_forall_notMem isEmptyElim) ▸ isOpen_empty
  continuous_invFun := continuous_inl

/-- A Sierpiński join with empty `X` is homeomorphic to `Y`. -/
def homeoRight [IsEmpty X] : X ◁ Y ≃ₜ Y where
  toFun z := match z with | .inl x => isEmptyElim x | .inr y => y
  invFun := inr
  left_inv z := by cases z with | hl x => exact isEmptyElim x | hr _ => rfl
  right_inv _ := rfl
  continuous_toFun := by
    refine continuous_def.2 fun V hV ↦ ⟨?_, ?_, fun ⟨x, _⟩ ↦ isEmptyElim x⟩
    · exact (show inl ⁻¹' ((fun z : X ◁ Y ↦
          match z with | .inl x => isEmptyElim x | .inr y => y) ⁻¹' V) = ∅ from
        eq_empty_of_forall_notMem isEmptyElim) ▸ isOpen_empty
    · have heq : inr ⁻¹' ((fun z : X ◁ Y ↦
          match z with | .inl x => isEmptyElim x | .inr y => y) ⁻¹' V) = V := by
        ext y; rfl
      rwa [heq]
  continuous_invFun := continuous_inr

theorem nhds_inr (y : Y) : 𝓝 (inr y : X ◁ Y) = map inr (𝓝 y) :=
  (isOpenEmbedding_inr.map_nhds_eq y).symm

theorem mem_nhds_inl {x : X} {s : Set (X ◁ Y)} :
    s ∈ 𝓝 (inl x : X ◁ Y) ↔ inl ⁻¹' s ∈ 𝓝 x ∧ range (inr : Y → X ◁ Y) ⊆ s := by
  refine ⟨fun hs ↦ ⟨continuous_inl.continuousAt hs, ?_⟩, fun ⟨hs, hr⟩ ↦ ?_⟩
  · obtain ⟨W, hWs, hW, hxW⟩ := mem_nhds_iff.1 hs
    exact (range_inr_subset_of_isOpen hW ⟨x, hxW⟩).trans hWs
  · obtain ⟨U, hUs, hU, hxU⟩ := mem_nhds_iff.1 hs
    refine mem_nhds_iff.2 ⟨inl '' U ∪ range inr, ?_, isOpen_union_range_inr hU,
      Or.inl ⟨x, hxU, rfl⟩⟩
    exact union_subset (image_subset_iff.2 hUs) hr

theorem nhds_inl (x : X) :
    𝓝 (inl x : X ◁ Y) = map inl (𝓝 x) ⊔ 𝓟 (range (inr : Y → X ◁ Y)) := by
  ext s
  rw [mem_nhds_inl, mem_sup, mem_map, mem_principal]

theorem inr_specializes_inl (x : X) (y : Y) : (inr y : X ◁ Y) ⤳ inl x :=
  specializes_iff_forall_open.2 fun _ hW hxW ↦
    range_inr_subset_of_isOpen hW ⟨x, hxW⟩ (mem_range_self y)

theorem not_inl_specializes_inr (x : X) (y : Y) : ¬(inl x : X ◁ Y) ⤳ inr y := fun h ↦ by
  obtain ⟨y', hy'⟩ := h.mem_open isOpen_range_inr (mem_range_self y)
  exact inr_ne_inl y' x hy'

theorem inl_specializes_inl_iff {x₁ x₂ : X} :
    (inl x₁ : X ◁ Y) ⤳ inl x₂ ↔ x₁ ⤳ x₂ :=
  (isEmbedding_inl (Y := Y)).isInducing.specializes_iff

theorem inr_specializes_inr_iff {y₁ y₂ : Y} :
    (inr y₁ : X ◁ Y) ⤳ inr y₂ ↔ y₁ ⤳ y₂ :=
  (isEmbedding_inr (X := X)).isInducing.specializes_iff

theorem inl_mem_closure_of_inr_mem {s : Set (X ◁ Y)} {y : Y} (hy : inr y ∈ s) (x : X) :
    inl x ∈ closure s :=
  (inr_specializes_inl x y).mem_closed isClosed_closure (subset_closure hy)

theorem denseRange_inr [Nonempty Y] : DenseRange (inr : Y → X ◁ Y) := by
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun z ↦ ?_)
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  cases z with
  | hl x => exact inl_mem_closure_of_inr_mem (mem_range_self y₀) x
  | hr y => exact subset_closure (mem_range_self y)

theorem isCompact_insert_range_inr (x₀ : X) :
    IsCompact (insert (inl x₀) (range (inr : Y → X ◁ Y))) := by
  refine isCompact_iff_ultrafilter_le_nhds.2 fun f hf ↦ ⟨inl x₀, mem_insert _ _, ?_⟩
  intro s hs
  exact hf (insert_subset (mem_of_mem_nhds hs) (mem_nhds_inl.1 hs).2)

theorem isSeqCompact_insert_range_inr (x₀ : X) :
    IsSeqCompact (insert (inl x₀) (range (inr : Y → X ◁ Y))) := by
  refine fun u hu ↦ ⟨inl x₀, mem_insert _ _, id, strictMono_id, ?_⟩
  refine tendsto_nhds.2 fun s hs hx₀s ↦ Filter.Eventually.of_forall fun n ↦ ?_
  have hsub : insert (inl x₀) (range (inr : Y → X ◁ Y)) ⊆ s :=
    insert_subset hx₀s (range_inr_subset_of_isOpen hs ⟨x₀, hx₀s⟩)
  exact hsub (hu n)

end Topology

section Separation

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- `X ◁ Y` is T₀ iff both `X` and `Y` are T₀. -/
instance [T0Space X] [T0Space Y] : T0Space (X ◁ Y) := by
  refine (t0Space_iff_inseparable _).2 fun a b h ↦ ?_
  cases a with
  | hl x =>
    cases b with
    | hl x' => exact congrArg inl ((isEmbedding_inl (Y := Y)).isInducing.inseparable_iff.1 h).eq
    | hr y => exact absurd h.specializes (not_inl_specializes_inr x y)
  | hr y =>
    cases b with
    | hl x => exact absurd h.specializes' (not_inl_specializes_inr x y)
    | hr y' => exact congrArg inr ((isEmbedding_inr (X := X)).isInducing.inseparable_iff.1 h).eq

theorem t0Space_iff : T0Space (X ◁ Y) ↔ T0Space X ∧ T0Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_inl (X := X) (Y := Y)).t0Space,
      (isEmbedding_inr (X := X) (Y := Y)).t0Space⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

theorem r0Space_left [R0Space (X ◁ Y)] : R0Space X :=
  (isEmbedding_inl (X := X) (Y := Y)).isInducing.r0Space

theorem r0Space_right [R0Space (X ◁ Y)] : R0Space Y :=
  (isEmbedding_inr (X := X) (Y := Y)).isInducing.r0Space

theorem not_r0Space [Nonempty X] [Nonempty Y] : ¬R0Space (X ◁ Y) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact not_inl_specializes_inr x y (inr_specializes_inl x y).symm

theorem r0Space_iff :
    R0Space (X ◁ Y) ↔ R0Space X ∧ R0Space Y ∧ (IsEmpty X ∨ IsEmpty Y) := by
  refine ⟨fun h ↦ ⟨r0Space_left (X := X) (Y := Y), r0Space_right (X := X) (Y := Y), ?_⟩,
    fun ⟨_, _, hE⟩ ↦ ?_⟩
  · by_contra hne
    simp only [not_or, not_isEmpty_iff] at hne
    obtain ⟨_, _⟩ := hne
    exact not_r0Space (X := X) (Y := Y) ‹_›
  · rcases hE with _ | _
    · exact (homeoRight (X := X) (Y := Y)).isEmbedding.isInducing.r0Space
    · exact (homeoLeft (X := X) (Y := Y)).isEmbedding.isInducing.r0Space

theorem not_t1Space [Nonempty X] [Nonempty Y] : ¬T1Space (X ◁ Y) := fun _ ↦
  not_r0Space (X := X) (Y := Y) r0Space_of_t1Space

theorem not_t2Space [Nonempty X] [Nonempty Y] : ¬T2Space (X ◁ Y) := fun _ ↦
  not_t1Space (X := X) (Y := Y) inferInstance

theorem not_t25Space [Nonempty X] [Nonempty Y] : ¬T25Space (X ◁ Y) := fun _ ↦
  not_t1Space (X := X) (Y := Y) inferInstance

theorem not_functionallyHausdorffSpace [Nonempty X] [Nonempty Y] :
    ¬FunctionallyHausdorffSpace (X ◁ Y) := fun _ ↦
  not_t1Space (X := X) (Y := Y) inferInstance

theorem not_regularSpace [Nonempty X] [Nonempty Y] : ¬RegularSpace (X ◁ Y) := fun _ ↦
  not_r0Space (X := X) (Y := Y) inferInstance

theorem not_completelyRegularSpace [Nonempty X] [Nonempty Y] :
    ¬CompletelyRegularSpace (X ◁ Y) := fun _ ↦
  not_r0Space (X := X) (Y := Y) inferInstance

theorem not_perfectlyNormalSpace [Nonempty X] [Nonempty Y] :
    ¬PerfectlyNormalSpace (X ◁ Y) := fun _ ↦
  not_r0Space (X := X) (Y := Y) r0Space_of_perfectlyNormalSpace

theorem not_metrizableSpace [Nonempty X] [Nonempty Y] : ¬MetrizableSpace (X ◁ Y) := fun _ ↦
  not_t1Space (X := X) (Y := Y) inferInstance

theorem not_isCompletelyMetrizableSpace [Nonempty X] [Nonempty Y] :
    ¬IsCompletelyMetrizableSpace (X ◁ Y) := fun _ ↦
  not_metrizableSpace (X := X) (Y := Y) metrizableSpace_of_isCompletelyMetrizableSpace

theorem not_discreteTopology [Nonempty X] [Nonempty Y] : ¬DiscreteTopology (X ◁ Y) := fun _ ↦
  not_t1Space (X := X) (Y := Y) inferInstance

theorem ultraconnectedSpace_left [UltraconnectedSpace (X ◁ Y)] : UltraconnectedSpace X :=
  ⟨fun x₁ x₂ ↦ by
    obtain ⟨z, hz⟩ := UltraconnectedSpace.exists_specializes (inl x₁ : X ◁ Y) (inl x₂)
    cases z with
    | hl x => exact ⟨x, specializes_iff_mem_closure.1 (inl_specializes_inl_iff.1 hz.1),
        specializes_iff_mem_closure.1 (inl_specializes_inl_iff.1 hz.2)⟩
    | hr y => exact (not_inl_specializes_inr x₁ y hz.1).elim⟩

theorem ultraconnectedSpace_of_left [Nonempty X] [UltraconnectedSpace X] :
    UltraconnectedSpace (X ◁ Y) := by
  refine ultraconnectedSpace_iff_exists_specializes.2 fun a b ↦ ?_
  obtain ⟨x₀⟩ := ‹Nonempty X›
  cases a with
  | hl x₁ =>
    cases b with
    | hl x₂ =>
      obtain ⟨x, hx₁, hx₂⟩ := UltraconnectedSpace.exists_specializes x₁ x₂
      exact ⟨inl x, hx₁.map continuous_inl, hx₂.map continuous_inl⟩
    | hr y₂ => exact ⟨inl x₁, specializes_rfl, inr_specializes_inl x₁ y₂⟩
  | hr y₁ =>
    cases b with
    | hl x₂ => exact ⟨inl x₂, inr_specializes_inl x₂ y₁, specializes_rfl⟩
    | hr y₂ => exact ⟨inl x₀, inr_specializes_inl x₀ y₁, inr_specializes_inl x₀ y₂⟩

theorem ultraconnectedSpace_of_normalSpace [Nonempty Y] [NormalSpace (X ◁ Y)] :
    UltraconnectedSpace X := by
  refine ⟨fun x₁ x₂ ↦ ?_⟩
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  have hd : Disjoint (inl '' closure ({x₁} : Set X) : Set (X ◁ Y))
      (inl '' closure ({x₂} : Set X)) := by
    rw [disjoint_image_iff inl_injective]
    exact disjoint_iff_inter_eq_empty.2 h
  obtain ⟨U, V, hU, hV, hx₁U, hx₂V, hUV⟩ :=
    normal_separation (isClosed_image_inl isClosed_closure)
      (isClosed_image_inl isClosed_closure) hd
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have hyU : inr y₀ ∈ U :=
    range_inr_subset_of_isOpen hU ⟨x₁, hx₁U ⟨x₁, subset_closure rfl, rfl⟩⟩ (mem_range_self y₀)
  have hyV : inr y₀ ∈ V :=
    range_inr_subset_of_isOpen hV ⟨x₂, hx₂V ⟨x₂, subset_closure rfl, rfl⟩⟩ (mem_range_self y₀)
  exact hUV.ne_of_mem hyU hyV rfl

theorem normalSpace_of_ultraconnectedSpace [Nonempty X] [UltraconnectedSpace X] :
    NormalSpace (X ◁ Y) := by
  have : UltraconnectedSpace (X ◁ Y) := ultraconnectedSpace_of_left
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · simp
  rcases t.eq_empty_or_nonempty with rfl | ⟨b, hb⟩
  · simp
  exfalso
  obtain ⟨z, hza, hzb⟩ := UltraconnectedSpace.closure_inter_closure_nonempty a b
  exact disjoint_left.1 hst
    (hs.closure_subset_iff.2 (singleton_subset_iff.2 ha) hza)
    (ht.closure_subset_iff.2 (singleton_subset_iff.2 hb) hzb)

theorem normalSpace_iff_of_nonempty [Nonempty X] [Nonempty Y] :
    NormalSpace (X ◁ Y) ↔ UltraconnectedSpace X :=
  ⟨fun _ ↦ ultraconnectedSpace_of_normalSpace (Y := Y),
    fun _ ↦ normalSpace_of_ultraconnectedSpace⟩

theorem normalSpace_left [NormalSpace (X ◁ Y)] : NormalSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).normalSpace

/-- Hereditary connectedness passes to `X ◁ Y` unconditionally iff it holds on both factors. -/
instance [HereditarilyConnectedSpace X] [HereditarilyConnectedSpace Y] :
    HereditarilyConnectedSpace (X ◁ Y) := by
  rw [hereditarilyConnectedSpace_iff_isChain_isOpen]
  have hX := (hereditarilyConnectedSpace_iff_isChain_isOpen (X := X)).1 inferInstance
  have hY := (hereditarilyConnectedSpace_iff_isChain_isOpen (X := Y)).1 inferInstance
  intro U hU V hV _
  by_cases hUn : (inl ⁻¹' U).Nonempty <;> by_cases hVn : (inl ⁻¹' V).Nonempty
  · have hrU := range_inr_subset_of_isOpen hU hUn
    have hrV := range_inr_subset_of_isOpen hV hVn
    rcases hX.total hU.1 hV.1 with hsub | hsub
    · left
      intro z hz
      cases z with
      | hl x => exact hsub hz
      | hr y => exact hrV (mem_range_self y)
    · right
      intro z hz
      cases z with
      | hl x => exact hsub hz
      | hr y => exact hrU (mem_range_self y)
  · right
    have hVe : inl ⁻¹' V = ∅ := not_nonempty_iff_eq_empty.1 hVn
    have hrU := range_inr_subset_of_isOpen hU hUn
    intro z hz
    cases z with
    | hl x => exact absurd (show x ∈ inl ⁻¹' V from hz) (by simp [hVe])
    | hr y => exact hrU (mem_range_self y)
  · left
    have hUe : inl ⁻¹' U = ∅ := not_nonempty_iff_eq_empty.1 hUn
    have hrV := range_inr_subset_of_isOpen hV hVn
    intro z hz
    cases z with
    | hl x => exact absurd (show x ∈ inl ⁻¹' U from hz) (by simp [hUe])
    | hr y => exact hrV (mem_range_self y)
  · have hUe : inl ⁻¹' U = ∅ := not_nonempty_iff_eq_empty.1 hUn
    have hVe : inl ⁻¹' V = ∅ := not_nonempty_iff_eq_empty.1 hVn
    rcases hY.total hU.2.1 hV.2.1 with hsub | hsub
    · left
      intro z hz
      cases z with
      | hl x => exact absurd (show x ∈ inl ⁻¹' U from hz) (by simp [hUe])
      | hr y => exact hsub hz
    · right
      intro z hz
      cases z with
      | hl x => exact absurd (show x ∈ inl ⁻¹' V from hz) (by simp [hVe])
      | hr y => exact hsub hz

theorem hereditarilyConnectedSpace_iff :
    HereditarilyConnectedSpace (X ◁ Y) ↔
      HereditarilyConnectedSpace X ∧ HereditarilyConnectedSpace Y :=
  ⟨fun _ ↦ ⟨⟨fun s ↦ (isEmbedding_inl (X := X) (Y := Y)).isInducing.isPreconnected_image.1
      (HereditarilyConnectedSpace.isPreconnected (inl '' s))⟩,
    ⟨fun s ↦ (isEmbedding_inr (X := X) (Y := Y)).isInducing.isPreconnected_image.1
      (HereditarilyConnectedSpace.isPreconnected (inr '' s))⟩⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

instance [HereditarilyConnectedSpace X] [CompletelyNormalSpace Y] :
    CompletelyNormalSpace (X ◁ Y) := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  by_cases hsr : (inr ⁻¹' s).Nonempty
  · by_cases htr : (inr ⁻¹' t).Nonempty
    · have hse : inl ⁻¹' s = ∅ := eq_empty_iff_forall_notMem.2 fun x hx ↦
        disjoint_left.1 hts hx (inl_mem_closure_of_inr_mem htr.choose_spec x)
      have hte : inl ⁻¹' t = ∅ := eq_empty_iff_forall_notMem.2 fun x hx ↦
        disjoint_left.1 hst (inl_mem_closure_of_inr_mem hsr.choose_spec x) hx
      have hcl (u : Set (X ◁ Y)) : closure (inr ⁻¹' u) = inr ⁻¹' closure u :=
        (isOpenEmbedding_inr.isOpenMap.preimage_closure_eq_closure_preimage continuous_inr u).symm
      have h1 : Disjoint (closure (inr ⁻¹' s)) (inr ⁻¹' t) := by
        rw [hcl]; exact hst.preimage inr
      have h2 : Disjoint (inr ⁻¹' s) (closure (inr ⁻¹' t)) := by
        rw [hcl]; exact hts.preimage inr
      obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
        separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal h1 h2)
      have hs' : s = inr '' (inr ⁻¹' s) := by
        ext z
        cases z with
        | hl x =>
          refine iff_of_false ?_ (by simp)
          intro hx
          exact eq_empty_iff_forall_notMem.1 hse x hx
        | hr y => simp [inr_inj]
      have ht' : t = inr '' (inr ⁻¹' t) := by
        ext z
        cases z with
        | hl x =>
          refine iff_of_false ?_ (by simp)
          intro hx
          exact eq_empty_iff_forall_notMem.1 hte x hx
        | hr y => simp [inr_inj]
      rw [hs', ht']
      exact separatedNhds_iff_disjoint.1 ⟨inr '' U, inr '' V, isOpen_image_inr hU,
        isOpen_image_inr hV, image_mono hsU, image_mono htV,
        (disjoint_image_iff inr_injective).2 hUV⟩
    · have hte : t = ∅ := eq_empty_iff_forall_notMem.2 fun z hz ↦ by
        cases z with
        | hl x => exact disjoint_left.1 hst (inl_mem_closure_of_inr_mem hsr.choose_spec x) hz
        | hr y => exact htr ⟨y, hz⟩
      rw [hte]
      simp
  · by_cases htr : (inr ⁻¹' t).Nonempty
    · have hse : s = ∅ := eq_empty_iff_forall_notMem.2 fun z hz ↦ by
        cases z with
        | hl x => exact disjoint_left.1 hts hz (inl_mem_closure_of_inr_mem htr.choose_spec x)
        | hr y => exact hsr ⟨y, hz⟩
      rw [hse]
      simp
    · have hs' : s = inl '' (inl ⁻¹' s) := by
        ext z
        cases z with
        | hl x => simp [inl_inj]
        | hr y =>
          refine iff_of_false ?_ (by simp)
          exact fun hy ↦ hsr ⟨y, hy⟩
      have ht' : t = inl '' (inl ⁻¹' t) := by
        ext z
        cases z with
        | hl x => simp [inl_inj]
        | hr y =>
          refine iff_of_false ?_ (by simp)
          exact fun hy ↦ htr ⟨y, hy⟩
      have h1 : Disjoint (closure (inl ⁻¹' s)) (inl ⁻¹' t) := by
        rw [← preimage_inl_image_inl (closure (inl ⁻¹' s)),
          ← (isClosedEmbedding_inl (X := X) (Y := Y)).closure_image_eq, ← hs']
        exact hst.preimage inl
      have h2 : Disjoint (inl ⁻¹' s) (closure (inl ⁻¹' t)) := by
        rw [← preimage_inl_image_inl (closure (inl ⁻¹' t)),
          ← (isClosedEmbedding_inl (X := X) (Y := Y)).closure_image_eq, ← ht']
        exact hts.preimage inl
      rcases (by
        by_contra! hne
        rcases HereditarilyConnectedSpace.subset_or_subset
          (isClosed_closure (s := inl ⁻¹' t)).isOpen_compl
          (isClosed_closure (s := inl ⁻¹' s)).isOpen_compl with h | h
        · exact h (disjoint_left.1 h2 hne.1.choose_spec) (subset_closure hne.1.choose_spec)
        · exact h (disjoint_right.1 h1 hne.2.choose_spec)
            (subset_closure hne.2.choose_spec) :
          inl ⁻¹' s = ∅ ∨ inl ⁻¹' t = ∅) with h | h
      · rw [hs', h, image_empty]; simp
      · rw [ht', h, image_empty]; simp

theorem completelyNormalSpace_left [CompletelyNormalSpace (X ◁ Y)] : CompletelyNormalSpace X :=
  (isEmbedding_inl (X := X) (Y := Y)).isInducing.completelyNormalSpace

theorem completelyNormalSpace_right [CompletelyNormalSpace (X ◁ Y)] : CompletelyNormalSpace Y :=
  (isEmbedding_inr (X := X) (Y := Y)).isInducing.completelyNormalSpace

theorem hereditarilyConnectedSpace_of_completelyNormalSpace [Nonempty Y]
    [CompletelyNormalSpace (X ◁ Y)] : HereditarilyConnectedSpace X := by
  rw [hereditarilyConnectedSpace_iff_isChain_isOpen]
  intro U hU V hV _
  by_contra h
  simp only [not_or, not_subset] at h
  obtain ⟨⟨x₁, hx₁U, hx₁V⟩, ⟨x₂, hx₂V, hx₂U⟩⟩ := h
  have hdis1 : Disjoint (closure (inl '' (U \ V) : Set (X ◁ Y))) (inl '' (V \ U)) := by
    rw [isClosedEmbedding_inl.closure_image_eq, disjoint_image_iff inl_injective, disjoint_left]
    exact fun x (hx : x ∈ closure (U \ V)) hxVU ↦
      closure_minimal (fun _ (hz : _ ∈ U \ V) ↦ hz.2) hV.isClosed_compl hx hxVU.1
  have hdis2 : Disjoint (inl '' (U \ V) : Set (X ◁ Y)) (closure (inl '' (V \ U))) := by
    rw [isClosedEmbedding_inl.closure_image_eq, disjoint_image_iff inl_injective, disjoint_left]
    exact fun x hxUV (hx : x ∈ closure (V \ U)) ↦
      closure_minimal (fun _ (hz : _ ∈ V \ U) ↦ hz.2) hU.isClosed_compl hx hxUV.1
  obtain ⟨W₁, W₂, hW₁, hW₂, hsub1, hsub2, hW⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hdis1 hdis2)
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have hy1 : inr y₀ ∈ W₁ :=
    range_inr_subset_of_isOpen hW₁ ⟨x₁, hsub1 ⟨x₁, ⟨hx₁U, hx₁V⟩, rfl⟩⟩ (mem_range_self y₀)
  have hy2 : inr y₀ ∈ W₂ :=
    range_inr_subset_of_isOpen hW₂ ⟨x₂, hsub2 ⟨x₂, ⟨hx₂V, hx₂U⟩, rfl⟩⟩ (mem_range_self y₀)
  exact hW.ne_of_mem hy1 hy2 rfl

end Separation

section Connectedness

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

theorem pathPreconnectedSpace [Nonempty X] [Nonempty Y] :
    PathPreconnectedSpace (X ◁ Y) := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have hj (x : X) (y : Y) : Joined (inr y : X ◁ Y) (inl x) :=
    ((inr_specializes_inl x y).joinedIn (mem_univ _) (mem_univ _)).joined
  cases a with
  | hl x =>
    cases b with
    | hl x' => exact (hj x y₀).symm.trans (hj x' y₀)
    | hr y => exact (hj x y).symm
  | hr y =>
    cases b with
    | hl x => exact hj x y
    | hr y' => exact (hj x₀ y).trans (hj x₀ y').symm

theorem preconnectedSpace [Nonempty X] [Nonempty Y] :
    PreconnectedSpace (X ◁ Y) :=
  have : PathPreconnectedSpace (X ◁ Y) := pathPreconnectedSpace
  inferInstance

theorem not_totallyDisconnectedSpace [Nonempty X] [Nonempty Y] :
    ¬TotallyDisconnectedSpace (X ◁ Y) := fun _ ↦
  not_t1Space (X := X) (Y := Y) inferInstance

theorem not_totallySeparatedSpace [Nonempty X] [Nonempty Y] :
    ¬TotallySeparatedSpace (X ◁ Y) := fun _ ↦
  not_totallyDisconnectedSpace (X := X) (Y := Y) inferInstance

theorem not_zeroDimensionalSpace [Nonempty X] [Nonempty Y] :
    ¬ZeroDimensionalSpace (X ◁ Y) := by
  intro _
  have : PreconnectedSpace (X ◁ Y) := preconnectedSpace
  have : IndiscreteTopology (X ◁ Y) := indiscreteTopology_of_preconnectedSpace
  rcases (IndiscreteTopology.isOpen_iff _).1 (isOpen_range_inr (X := X) (Y := Y)) with h | h
  · obtain ⟨y⟩ := ‹Nonempty Y›
    exact (range_nonempty _).ne_empty h
  · obtain ⟨x⟩ := ‹Nonempty X›
    have : (inl x : X ◁ Y) ∈ range (inr : Y → X ◁ Y) := h ▸ mem_univ _
    simp only [mem_range, inr_ne_inl, exists_false] at this

theorem stronglyConnectedSpace [Nonempty X] [Nonempty Y] :
    StronglyConnectedSpace (X ◁ Y) := by
  refine ⟨fun f a b ↦ ?_⟩
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have hconst (z : X ◁ Y) : f z = f (inr y₀) := by
    obtain ⟨x₀⟩ := ‹Nonempty X›
    cases z with
    | hl x => exact ((inr_specializes_inl x y₀).map f.continuous).eq.symm
    | hr y =>
      exact (((inr_specializes_inl x₀ y).map f.continuous).eq).trans
        (((inr_specializes_inl x₀ y₀).map f.continuous).eq.symm)
  exact (hconst a).trans (hconst b).symm

theorem pseudocompactSpace [Nonempty X] [Nonempty Y] :
    PseudocompactSpace (X ◁ Y) :=
  have : StronglyConnectedSpace (X ◁ Y) := stronglyConnectedSpace
  inferInstance

theorem locallyConnectedSpace_right [LocallyConnectedSpace (X ◁ Y)] :
    LocallyConnectedSpace Y :=
  (isOpenEmbedding_inr (X := X) (Y := Y)).locallyConnectedSpace

theorem locallyConnectedSpace_of_right [Nonempty Y] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X ◁ Y) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun z u hu ↦ ?_
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  cases z with
  | hr y =>
    obtain ⟨V, hVu, hVo, hyV, hVc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_› y
        (inr ⁻¹' u) (continuous_inr.continuousAt hu)
    exact ⟨inr '' V, image_subset_iff.2 hVu, isOpen_image_inr hVo, ⟨y, hyV, rfl⟩,
      hVc.image _ continuous_inr.continuousOn⟩
  | hl x =>
    obtain ⟨U, hUu, hUo, hxU⟩ := mem_nhds_iff.1 hu
    have hrU : range (inr : Y → X ◁ Y) ⊆ U := range_inr_subset_of_isOpen hUo ⟨x, hxU⟩
    refine ⟨U, hUu, hUo, hxU, ⟨inl x, hxU⟩,
      fun S T hS hT hUST ⟨a, haU, haS⟩ ⟨b, hbU, hbT⟩ ↦ ?_⟩
    have hinr_mem_S : ∀ x', inl x' ∈ S → range (inr : Y → X ◁ Y) ⊆ S :=
      fun x' hx' ↦ range_inr_subset_of_isOpen hS ⟨x', hx'⟩
    have hinr_mem_T : ∀ x', inl x' ∈ T → range (inr : Y → X ◁ Y) ⊆ T :=
      fun x' hx' ↦ range_inr_subset_of_isOpen hT ⟨x', hx'⟩
    cases a with
    | hl x₁ =>
      cases b with
      | hl x₂ => exact ⟨inr y₀, hrU (mem_range_self y₀),
          hinr_mem_S x₁ haS (mem_range_self y₀), hinr_mem_T x₂ hbT (mem_range_self y₀)⟩
      | hr y₂ => exact ⟨inr y₂, hbU, hinr_mem_S x₁ haS (mem_range_self y₂), hbT⟩
    | hr y₁ =>
      cases b with
      | hl x₂ => exact ⟨inr y₁, haU, haS, hinr_mem_T x₂ hbT (mem_range_self y₁)⟩
      | hr y₂ =>
        rcases hUST hxU with hxS | hxT
        · exact ⟨inr y₂, hbU, hinr_mem_S x hxS (mem_range_self y₂), hbT⟩
        · exact ⟨inr y₁, haU, haS, hinr_mem_T x hxT (mem_range_self y₁)⟩

theorem locallyPathConnectedSpace_right [LocallyPathConnectedSpace (X ◁ Y)] :
    LocallyPathConnectedSpace Y :=
  (isOpenEmbedding_inr (X := X) (Y := Y)).locallyPathConnectedSpace

theorem locallyPathConnectedSpace_of_right [Nonempty Y] [LocallyPathConnectedSpace Y] :
    LocallyPathConnectedSpace (X ◁ Y) := by
  refine ⟨fun z ↦ hasBasis_self.2 fun U hU ↦ ?_⟩
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  cases z with
  | hr y =>
    rw [nhds_inr, mem_map] at hU
    obtain ⟨V, ⟨hVy, hVc⟩, hVU⟩ := (path_connected_basis y).mem_iff.1 hU
    exact ⟨inr '' V, by rw [nhds_inr]; exact image_mem_map hVy, hVc.image continuous_inr,
      image_subset_iff.2 hVU⟩
  | hl x =>
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
    have hrV : range (inr : Y → X ◁ Y) ⊆ V := range_inr_subset_of_isOpen hVo ⟨x, hxV⟩
    have hy₀V : inr y₀ ∈ V := hrV (mem_range_self y₀)
    refine ⟨V, hVo.mem_nhds hxV, ⟨inl x, hxV, fun {a} ha ↦ ?_⟩, hVU⟩
    cases a with
    | hl x' =>
      exact ((inr_specializes_inl x y₀).joinedIn hy₀V hxV).symm.trans
        ((inr_specializes_inl x' y₀).joinedIn hy₀V ha)
    | hr y => exact ((inr_specializes_inl x y).joinedIn ha hxV).symm

theorem preirreducibleSpace_right [PreirreducibleSpace (X ◁ Y)] : PreirreducibleSpace Y := by
  refine .of_forall_nonempty_inter fun U V hU hV hUne hVne ↦ ?_
  obtain ⟨z, ⟨y₁, hy₁, rfl⟩, ⟨y₂, hy₂, hyeq⟩⟩ := nonempty_preirreducible_inter
    (isOpen_image_inr (X := X) hU) (isOpen_image_inr (X := X) hV)
    (hUne.image inr) (hVne.image inr)
  exact ⟨y₁, hy₁, inr_injective hyeq ▸ hy₂⟩

theorem preirreducibleSpace_of_right [Nonempty Y] [PreirreducibleSpace Y] :
    PreirreducibleSpace (X ◁ Y) := by
  refine .of_forall_nonempty_inter fun U V hU hV ⟨a, haU⟩ ⟨b, hbV⟩ ↦ ?_
  have hrU : (inr ⁻¹' U).Nonempty := by
    cases a with
    | hl x => obtain ⟨y⟩ := ‹Nonempty Y›; exact ⟨y, range_inr_subset_of_isOpen hU ⟨x, haU⟩ ⟨y, rfl⟩⟩
    | hr y => exact ⟨y, haU⟩
  have hrV : (inr ⁻¹' V).Nonempty := by
    cases b with
    | hl x => obtain ⟨y⟩ := ‹Nonempty Y›; exact ⟨y, range_inr_subset_of_isOpen hV ⟨x, hbV⟩ ⟨y, rfl⟩⟩
    | hr y => exact ⟨y, hbV⟩
  obtain ⟨y, hyU, hyV⟩ := nonempty_preirreducible_inter hU.2.1 hV.2.1 hrU hrV
  exact ⟨inr y, hyU, hyV⟩

end Connectedness

section CountabilityAndBaire

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

instance [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (X ◁ Y) where
  nhds_generated_countable
    | .inl x => by rw [nhds_inl]; infer_instance
    | .inr y => by rw [nhds_inr]; infer_instance

theorem firstCountableTopology_iff :
    FirstCountableTopology (X ◁ Y) ↔ FirstCountableTopology X ∧ FirstCountableTopology Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_inl (X := X) (Y := Y)).firstCountableTopology,
      (isEmbedding_inr (X := X) (Y := Y)).firstCountableTopology⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

instance [SecondCountableTopology X] [SecondCountableTopology Y] :
    SecondCountableTopology (X ◁ Y) := by
  let B : Set (Set (X ◁ Y)) :=
    ((fun U ↦ inl '' U ∪ range (inr : Y → X ◁ Y)) '' countableBasis X) ∪
      ((fun V ↦ inr '' V) '' countableBasis Y)
  refine IsTopologicalBasis.secondCountableTopology (b := B) ?_
    (((countable_countableBasis X).image _).union ((countable_countableBasis Y).image _))
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun z W hzW hW ↦ ?_
  · rintro _ (⟨U, hU, rfl⟩ | ⟨V, hV, rfl⟩)
    · exact isOpen_union_range_inr (isOpen_of_mem_countableBasis hU)
    · exact isOpen_image_inr (isOpen_of_mem_countableBasis hV)
  · cases z with
    | hl x =>
      obtain ⟨U, hU, hxU, hUW⟩ :=
        (isBasis_countableBasis X).exists_subset_of_mem_open (mem_preimage.2 hzW) hW.1
      refine ⟨_, Or.inl ⟨U, hU, rfl⟩, Or.inl ⟨x, hxU, rfl⟩, ?_⟩
      exact union_subset (image_subset_iff.2 hUW) (range_inr_subset_of_isOpen hW ⟨x, hzW⟩)
    | hr y =>
      obtain ⟨V, hV, hyV, hVW⟩ :=
        (isBasis_countableBasis Y).exists_subset_of_mem_open (mem_preimage.2 hzW) hW.2.1
      exact ⟨_, Or.inr ⟨V, hV, rfl⟩, ⟨y, hyV, rfl⟩, image_subset_iff.2 hVW⟩

theorem secondCountableTopology_iff :
    SecondCountableTopology (X ◁ Y) ↔ SecondCountableTopology X ∧ SecondCountableTopology Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_inl (X := X) (Y := Y)).isInducing.secondCountableTopology,
      (isEmbedding_inr (X := X) (Y := Y)).isInducing.secondCountableTopology⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

instance [AlexandrovDiscrete X] [AlexandrovDiscrete Y] : AlexandrovDiscrete (X ◁ Y) where
  isOpen_sInter S hS := by
    refine ⟨?_, ?_, fun ⟨x, hx⟩ ↦ eq_univ_iff_forall.2 fun y ↦ mem_sInter.2 fun W hW ↦ ?_⟩
    · rw [preimage_sInter]
      exact isOpen_iInter₂ fun W hW ↦ (hS W hW).1
    · rw [preimage_sInter]
      exact isOpen_iInter₂ fun W hW ↦ (hS W hW).2.1
    · exact range_inr_subset_of_isOpen (hS W hW) ⟨x, hx W hW⟩ ⟨y, rfl⟩

theorem alexandrovDiscrete_iff :
    AlexandrovDiscrete (X ◁ Y) ↔ AlexandrovDiscrete X ∧ AlexandrovDiscrete Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_inl (X := X) (Y := Y)).isInducing.alexandrovDiscrete,
      (isEmbedding_inr (X := X) (Y := Y)).isInducing.alexandrovDiscrete⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

theorem separableSpace_right [SeparableSpace (X ◁ Y)] : SeparableSpace Y := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (X ◁ Y)
  refine ⟨⟨inr ⁻¹' D, hDc.preimage inr_injective, dense_iff_inter_open.2 fun V hV hVne ↦ ?_⟩⟩
  obtain ⟨_, ⟨y', hy'V, rfl⟩, hy'D⟩ :=
    hDd.inter_open_nonempty (inr '' V) (isOpen_image_inr (X := X) hV) (hVne.image inr)
  exact ⟨y', hy'V, hy'D⟩

theorem separableSpace_of_right [Nonempty Y] [SeparableSpace Y] : SeparableSpace (X ◁ Y) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Y
  have hDne : D.Nonempty := by
    obtain ⟨y⟩ := ‹Nonempty Y›
    obtain ⟨y', -, hy'D⟩ := hDd.inter_open_nonempty univ isOpen_univ ⟨y, mem_univ _⟩
    exact ⟨y', hy'D⟩
  refine ⟨⟨inr '' D, hDc.image inr, dense_iff_inter_open.2 fun W hW hWne ↦ ?_⟩⟩
  obtain ⟨z, hzW⟩ := hWne
  cases z with
  | hl x =>
    obtain ⟨y, hyD⟩ := hDne
    exact ⟨inr y, range_inr_subset_of_isOpen hW ⟨x, hzW⟩ ⟨y, rfl⟩, ⟨y, hyD, rfl⟩⟩
  | hr y =>
    obtain ⟨y', hy'W, hy'D⟩ := hDd.inter_open_nonempty (inr ⁻¹' W) hW.2.1 ⟨y, hzW⟩
    exact ⟨inr y', hy'W, ⟨y', hy'D, rfl⟩⟩

theorem baireSpace_right [BaireSpace (X ◁ Y)] : BaireSpace Y :=
  (isOpenEmbedding_inr (X := X) (Y := Y)).baireSpace

theorem baireSpace_of_right [Nonempty Y] [BaireSpace Y] : BaireSpace (X ◁ Y) := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  have hUo' (n : ℕ) : IsOpen (inr ⁻¹' U n) := (hUo n).2.1
  have hUd' (n : ℕ) : Dense (inr ⁻¹' U n) := by
    refine dense_iff_inter_open.2 fun V hV hVne ↦ ?_
    obtain ⟨_, ⟨y, hyV, rfl⟩, hyU⟩ := (hUd n).inter_open_nonempty (inr '' V)
      (isOpen_image_inr hV) (hVne.image inr)
    exact ⟨y, hyV, hyU⟩
  have hD := dense_iInter_of_isOpen_nat hUo' hUd'
  have hDne : (⋂ n, inr ⁻¹' U n).Nonempty := by
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    obtain ⟨y, -, hyD⟩ := hD.inter_open_nonempty univ isOpen_univ ⟨y₀, mem_univ _⟩
    exact ⟨y, hyD⟩
  refine dense_iff_inter_open.2 fun W hW ⟨a, ha⟩ ↦ ?_
  cases a with
  | hl x =>
    obtain ⟨y, hy⟩ := hDne
    refine ⟨inr y, range_inr_subset_of_isOpen hW ⟨x, ha⟩ ⟨y, rfl⟩, mem_iInter.2 fun n ↦ ?_⟩
    exact mem_iInter.1 hy n
  | hr y =>
    obtain ⟨y', hy'W, hy'⟩ := hD.inter_open_nonempty (inr ⁻¹' W) hW.2.1 ⟨y, ha⟩
    exact ⟨inr y', hy'W, mem_iInter.2 fun n ↦ mem_iInter.1 hy' n⟩

end CountabilityAndBaire

section CompactnessAndCovering

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

theorem compactSpace_left [CompactSpace (X ◁ Y)] : CompactSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).compactSpace

theorem compactSpace_of_left [Nonempty X] [CompactSpace X] : CompactSpace (X ◁ Y) := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  rw [← isCompact_univ_iff]
  have hsub : (univ : Set (X ◁ Y)) = range inl ∪ insert (inl x₀) (range inr) := by
    ext z; cases z with | hl x => simp | hr y => simp
  rw [hsub, ← image_univ]
  exact (isCompact_univ.image continuous_inl).union (isCompact_insert_range_inr x₀)

theorem lindelofSpace_left [LindelofSpace (X ◁ Y)] : LindelofSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).LindelofSpace

theorem lindelofSpace_of_left [Nonempty X] [LindelofSpace X] : LindelofSpace (X ◁ Y) := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  rw [← isLindelof_univ_iff]
  have hsub : (univ : Set (X ◁ Y)) = range inl ∪ insert (inl x₀) (range inr) := by
    ext z; cases z with | hl x => simp | hr y => simp
  rw [hsub, ← image_univ]
  exact ((isLindelof_univ_iff.2 ‹_›).image continuous_inl).union
    (isCompact_insert_range_inr x₀).isLindelof

theorem sigmaCompactSpace_left [SigmaCompactSpace (X ◁ Y)] : SigmaCompactSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).sigmaCompactSpace

theorem sigmaCompactSpace_of_left [Nonempty X] [SigmaCompactSpace X] :
    SigmaCompactSpace (X ◁ Y) := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  let K : ℕ → Set (X ◁ Y)
    | 0 => insert (inl x₀) (range inr)
    | n + 1 => inl '' compactCovering X n
  refine ⟨⟨K, ?_, ?_⟩⟩
  · rintro (_ | n)
    · exact isCompact_insert_range_inr x₀
    · exact (isCompact_compactCovering X n).image continuous_inl
  · refine eq_univ_iff_forall.2 fun z ↦ mem_iUnion.2 ?_
    cases z with
    | hl x =>
      obtain ⟨n, hn⟩ := mem_iUnion.1 (iUnion_compactCovering X ▸ mem_univ x)
      exact ⟨n + 1, ⟨x, hn, rfl⟩⟩
    | hr y => exact ⟨0, Or.inr ⟨y, rfl⟩⟩

theorem countablyCompactSpace_left [CountablyCompactSpace (X ◁ Y)] : CountablyCompactSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).countablyCompactSpace

theorem countablyCompactSpace_of_left [Nonempty X] [CountablyCompactSpace X] :
    CountablyCompactSpace (X ◁ Y) := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  rw [← isCountablyCompact_univ_iff]
  have hsub : (univ : Set (X ◁ Y)) = range inl ∪ insert (inl x₀) (range inr) := by
    ext z; cases z with | hl x => simp | hr y => simp
  rw [hsub, ← image_univ]
  exact ((isCountablyCompact_univ_iff.2 ‹_›).image continuous_inl).union
    (isCompact_insert_range_inr x₀).isCountablyCompact

theorem seqCompactSpace_left [SeqCompactSpace (X ◁ Y)] : SeqCompactSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).seqCompactSpace

theorem seqCompactSpace_of_left [Nonempty X] [SeqCompactSpace X] :
    SeqCompactSpace (X ◁ Y) := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hsub : (univ : Set (X ◁ Y)) = range inl ∪ insert (inl x₀) (range inr) := by
    ext z; cases z with | hl x => simp | hr y => simp
  rw [← isSeqCompact_univ_iff, hsub, ← image_univ]
  exact ((isSeqCompact_univ_iff.2 ‹_›).image continuous_inl.seqContinuous).union
    (isSeqCompact_insert_range_inr x₀)

theorem weaklyLocallyCompactSpace_left [WeaklyLocallyCompactSpace (X ◁ Y)] :
    WeaklyLocallyCompactSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).weaklyLocallyCompactSpace

theorem weaklyLocallyCompactSpace_of_left [Nonempty X] [WeaklyLocallyCompactSpace X] :
    WeaklyLocallyCompactSpace (X ◁ Y) := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | hl x =>
    obtain ⟨K, hKc, hKx⟩ := exists_compact_mem_nhds x
    refine ⟨inl '' K ∪ insert (inl x) (range inr),
      (hKc.image continuous_inl).union (isCompact_insert_range_inr x), ?_⟩
    obtain ⟨U, hUK, hU, hxU⟩ := mem_nhds_iff.1 hKx
    exact mem_nhds_iff.2 ⟨inl '' U ∪ range inr,
      union_subset ((image_mono hUK).trans subset_union_left)
        ((subset_insert _ _).trans subset_union_right),
      isOpen_union_range_inr hU, Or.inl ⟨x, hxU, rfl⟩⟩
  | hr y =>
    exact ⟨insert (inl x₀) (range inr), isCompact_insert_range_inr x₀,
      mem_nhds_iff.2 ⟨range inr, subset_insert _ _, isOpen_range_inr, mem_range_self y⟩⟩

theorem locallyRelativelyCompactSpace_left [LocallyRelativelyCompactSpace (X ◁ Y)] :
    LocallyRelativelyCompactSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).locallyRelativelyCompactSpace

theorem compactSpace_of_locallyRelativelyCompactSpace [Nonempty Y]
    [LocallyRelativelyCompactSpace (X ◁ Y)] : CompactSpace X := by
  rcases isEmpty_or_nonempty X with _ | ⟨⟨x₀⟩⟩
  · infer_instance
  · obtain ⟨K, hK, hKc, hKk⟩ :=
      locallyRelativelyCompactSpace_iff_closed.1 ‹_› (inl x₀ : X ◁ Y)
    have hsub : range (inl : X → X ◁ Y) ⊆ K := by
      obtain ⟨y₀⟩ := ‹Nonempty Y›
      have hyK : inr y₀ ∈ K := (mem_nhds_inl.1 hK).2 (mem_range_self y₀)
      rintro _ ⟨x, rfl⟩
      exact hKc.closure_subset (inl_mem_closure_of_inr_mem hyK x)
    have hcomp : IsCompact (range (inl : X → X ◁ Y)) :=
      hKk.of_isClosed_subset isClosed_range_inl hsub
    exact isCompact_univ_iff.1
      ((isClosedEmbedding_inl (X := X) (Y := Y)).isEmbedding.isCompact_iff.2 (by rwa [image_univ]))

theorem paracompactSpace_left [ParacompactSpace (X ◁ Y)] : ParacompactSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).paracompactSpace

theorem paracompactSpace_of_compactSpace [Nonempty X] [CompactSpace X] :
    ParacompactSpace (X ◁ Y) :=
  have : CompactSpace (X ◁ Y) := compactSpace_of_left
  inferInstance

theorem compactSpace_of_paracompactSpace [Nonempty Y] [ParacompactSpace (X ◁ Y)] :
    CompactSpace X := by
  classical
  refine isCompact_univ_iff.1 (isCompact_iff_finite_subcover.2 fun U hUo hU ↦ ?_)
  rcases isEmpty_or_nonempty X with _ | ⟨⟨x₀⟩⟩
  · exact ⟨∅, fun x _ ↦ isEmptyElim x⟩
  · let W : _ → Set (X ◁ Y) := fun i ↦ inl '' U i ∪ range inr
    have hWo i : IsOpen (W i) := isOpen_union_range_inr (hUo i)
    have hWcov : ⋃₀ range W = univ := by
      rw [sUnion_range]
      refine eq_univ_iff_forall.2 fun z ↦ mem_iUnion.2 ?_
      cases z with
      | hl x =>
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hU (mem_univ x))
        exact ⟨i, Or.inl ⟨x, hi, rfl⟩⟩
      | hr y =>
        obtain ⟨i, _⟩ := mem_iUnion.1 (hU (mem_univ x₀))
        exact ⟨i, Or.inr ⟨y, rfl⟩⟩
    obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ :=
      paracompactSpace_iff_sets.1 ‹_› (range W) (forall_mem_range.2 hWo) hWcov
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    obtain ⟨t, ht, hfin⟩ := locallyFinite_subtype_iff.1 hVlf (inr y₀)
    have hmeet_inl : {v ∈ V | (inl ⁻¹' v).Nonempty}.Finite := by
      refine hfin.subset fun v ⟨hvV, hv⟩ ↦ ⟨hvV, inr y₀, ?_, mem_of_mem_nhds ht⟩
      exact range_inr_subset_of_isOpen (hVo v hvV) hv ⟨y₀, rfl⟩
    have hpick : ∀ v : V, ∃ i, v.val ⊆ W i := fun v ↦ by
      obtain ⟨_, ⟨i, rfl⟩, hsub⟩ := hVref v.val v.property
      exact ⟨i, hsub⟩
    choose idx hidx using hpick
    let M : Set V := {v : V | (inl ⁻¹' v.val).Nonempty}
    have hMfin : M.Finite :=
      (hmeet_inl.preimage Subtype.val_injective.injOn).subset fun v hv ↦ ⟨v.property, hv⟩
    refine ⟨hMfin.toFinset.image idx, fun x _ ↦ ?_⟩
    obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (inl x))
    refine mem_iUnion₂.2 ⟨idx ⟨v, hvV⟩,
      Finset.mem_image_of_mem idx (hMfin.mem_toFinset.2 (show (⟨v, hvV⟩ : V) ∈ M from ⟨x, hxv⟩)),
      ?_⟩
    rcases hidx ⟨v, hvV⟩ hxv with ⟨x', hx', heq⟩ | ⟨y', heq⟩
    · exact inl_injective heq ▸ hx'
    · exact absurd heq (inl_ne_inr x y').symm

theorem countablyParacompactSpace_left [CountablyParacompactSpace (X ◁ Y)] :
    CountablyParacompactSpace X :=
  (isClosedEmbedding_inl (X := X) (Y := Y)).countablyParacompactSpace

theorem countablyParacompactSpace_of_countablyCompactSpace [Nonempty X] [CountablyCompactSpace X] :
    CountablyParacompactSpace (X ◁ Y) :=
  have : CountablyCompactSpace (X ◁ Y) := countablyCompactSpace_of_left
  inferInstance

theorem countablyCompactSpace_of_countablyParacompactSpace [Nonempty Y]
    [CountablyParacompactSpace (X ◁ Y)] : CountablyCompactSpace X := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hU ↦ ?_⟩
  rcases isEmpty_or_nonempty X with _ | ⟨⟨x₀⟩⟩
  · refine ⟨∅, finite_empty, fun x _ ↦ isEmptyElim x⟩
  · let W : ℕ → Set (X ◁ Y) := fun n ↦ inl '' U n ∪ range inr
    have hWo n : IsOpen (W n) := isOpen_union_range_inr (hUo n)
    have hWcov : ⋃₀ range W = univ := by
      rw [sUnion_range]
      refine eq_univ_iff_forall.2 fun z ↦ mem_iUnion.2 ?_
      cases z with
      | hl x =>
        obtain ⟨n, hn⟩ := mem_iUnion.1 (hU (mem_univ x))
        exact ⟨n, Or.inl ⟨x, hn, rfl⟩⟩
      | hr y =>
        obtain ⟨n, _⟩ := mem_iUnion.1 (hU (mem_univ x₀))
        exact ⟨n, Or.inr ⟨y, rfl⟩⟩
    obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := CountablyParacompactSpace.locallyFinite_refinement
      (range W) (countable_range W) (forall_mem_range.2 hWo) hWcov
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    obtain ⟨t, ht, hfin⟩ := locallyFinite_subtype_iff.1 hVlf (inr y₀)
    have hmeet_inl : {v ∈ V | (inl ⁻¹' v).Nonempty}.Finite := by
      refine hfin.subset fun v ⟨hvV, hv⟩ ↦ ⟨hvV, inr y₀, ?_, mem_of_mem_nhds ht⟩
      exact range_inr_subset_of_isOpen (hVo v hvV) hv ⟨y₀, rfl⟩
    have hpick : ∀ v : V, ∃ n, v.val ⊆ W n := fun v ↦ by
      obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hVref v.val v.property
      exact ⟨n, hsub⟩
    choose idx hidx using hpick
    let M : Set V := {v : V | (inl ⁻¹' v.val).Nonempty}
    have hMfin : M.Finite :=
      (hmeet_inl.preimage Subtype.val_injective.injOn).subset fun v hv ↦ ⟨v.property, hv⟩
    refine ⟨idx '' M, hMfin.image idx, fun x _ ↦ ?_⟩
    obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (inl x))
    refine mem_iUnion₂.2 ⟨idx ⟨v, hvV⟩,
      mem_image_of_mem idx (show (⟨v, hvV⟩ : V) ∈ M from ⟨x, hxv⟩), ?_⟩
    rcases hidx ⟨v, hvV⟩ hxv with ⟨x', hx', heq⟩ | ⟨y', heq⟩
    · exact inl_injective heq ▸ hx'
    · exact absurd heq (inl_ne_inr x y').symm

theorem limitPointCompact_left (h : ∀ s : Set (X ◁ Y), s.Infinite → ∃ z, AccPt z (𝓟 s)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨z, hz⟩ := h (inl '' s) (hs.image inl_injective.injOn)
  have hzmem : z ∈ range (inl : X → X ◁ Y) :=
    isClosed_range_inl.closure_subset_iff.2 (image_subset_range _ _)
      (mem_closure_iff_clusterPt.2 hz.clusterPt)
  obtain ⟨x, rfl⟩ := hzmem
  refine ⟨x, ?_⟩
  rw [accPt_iff_frequently, Filter.frequently_iff]
  intro U hU
  have hU' : (inl '' U ∪ range (inr : Y → X ◁ Y)) ∈ 𝓝 (inl x) :=
    mem_nhds_inl.2 ⟨by simpa using hU, subset_union_right⟩
  obtain ⟨w, hwU, hne, x', hx', rfl⟩ :=
    Filter.frequently_iff.1 (accPt_iff_frequently.1 hz) hU'
  rcases hwU with ⟨x'', hx'', heq⟩ | ⟨y', heq⟩
  · exact ⟨x', inl_injective heq ▸ hx'', fun hxx' ↦ hne (hxx' ▸ rfl), hx'⟩
  · exact absurd heq (inr_ne_inl y' x')

theorem limitPointCompact_of_left [Nonempty X]
    (hX : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set (X ◁ Y), s.Infinite → ∃ z, AccPt z (𝓟 s) := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  intro s hs
  by_cases hr : (inr ⁻¹' s).Infinite
  · refine ⟨inl x₀, ?_⟩
    rw [accPt_iff_frequently, Filter.frequently_iff]
    intro U hU
    obtain ⟨y, hy⟩ := hr.nonempty
    exact ⟨inr y, (mem_nhds_inl.1 hU).2 (mem_range_self y), inr_ne_inl y x₀, hy⟩
  · have hl : (inl ⁻¹' s).Infinite := by
      by_contra hnl
      have hsub : s ⊆ inl '' (inl ⁻¹' s) ∪ inr '' (inr ⁻¹' s) := by
        intro z h
        cases z with
        | hl x => exact Or.inl ⟨x, h, rfl⟩
        | hr y => exact Or.inr ⟨y, h, rfl⟩
      exact hs (((not_infinite.1 hnl).image _).union ((not_infinite.1 hr).image _) |>.subset hsub)
    obtain ⟨x, hx⟩ := hX _ hl
    refine ⟨inl x, ?_⟩
    rw [accPt_iff_frequently, Filter.frequently_iff]
    intro U hU
    obtain ⟨x', hx'U, hne, hx's⟩ :=
      Filter.frequently_iff.1 (accPt_iff_frequently.1 hx) (continuous_inl.continuousAt hU)
    exact ⟨inl x', hx'U, fun heq ↦ hne (inl_injective heq), hx's⟩

end CompactnessAndCovering

end SierpinskiJoin

end TopologyByExample
