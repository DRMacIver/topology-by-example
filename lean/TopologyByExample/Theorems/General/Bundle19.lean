/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle11
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.CompactHausdorff.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.DomainTheory.Bundle03
import all TopologyByExample.Spaces.DomainTheory.Bundle03
public import TopologyByExample.Spaces.DomainTheory.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.SetTheoretic.Bundle07
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle11
public import TopologyByExample.Theorems.Polish.Bundle12
public import TopologyByExample.Theorems.Separation.Bundle04
import all TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle11
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.General.Bundle19`

Consolidated from 15 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.HewittTPDCondensation
section _Consolidated_001

/-!
# Hewitt TPD base condensation over an arbitrary space

Given any topological space `B`, we attach a family of copies of the Bernstein TPD corkscrew
`TopologyByExample.BernsteinTPDCorkscrew.Space`, indexed by `B ⊕ ℝ`, so that every ordered pair of
points in the resulting space `TopologyByExample.HewittTPDCondensation B` is joined by the two
ideal ends of some corkscrew copy. The space carries the final topology for the inclusion
`base : B → HewittTPDCondensation B` together with the corkscrew maps `copy i`.

This construction preserves T₁, regularity (hence Hausdorffness), local connectedness, countable
metacompactness, and total path disconnectedness, while always producing a nontrivial, strongly
connected space. Moreover, `B` embeds as a closed subspace, and every open subset `U ⊆ B` expands
to an open set `W` in `HewittTPDCondensation B` that retracts continuously onto `U`. Consequently,
failures of local connectedness and countable metacompactness pass from `B` to
`HewittTPDCondensation B`.

This file was written by Gemini (Google's AI model), adapting the base condensation machinery of
`HewittBaseCondensation` and `HewittBernsteinTPD`, working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

namespace HewittTPDCondensation

open DoubleJones
open BernsteinTPDCorkscrew (Level axis gluing)

/-- Underlying points of the TPD base condensation over `B`: either a point of `B` or an ordinary
point of one of the `(B ⊕ ℝ)`-indexed Bernstein TPD corkscrews. -/
inductive RawPoint (B : Type) where
  /-- A point of the base space `B`. -/
  | base (b : B)
  /-- An ordinary point at level `level` and coordinate `coord` in copy `index`. -/
  | cork (index : B ⊕ ℝ) (level : ℤ) (coord : Level)

/-- The index type `B ⊕ ℝ` has cardinality at least the continuum. -/
private theorem continuum_le_cardinal_index (B : Type) : 𝔠 ≤ #(B ⊕ ℝ) := by
  calc 𝔠 = #ℝ := Cardinal.mk_real.symm
    _ ≤ #(B ⊕ ℝ) := Cardinal.mk_le_of_injective Sum.inr_injective

/-- The underlying set `RawPoint B` has the same cardinality as `B ⊕ ℝ`. -/
theorem cardinal_rawPoint (B : Type) : #(RawPoint B) = #(B ⊕ ℝ) := by
  let e : RawPoint B ≃ B ⊕ ((B ⊕ ℝ) × ℤ × Level) :=
    { toFun := fun
        | .base b => .inl b
        | .cork i k y => .inr (i, k, y)
      invFun := fun
        | .inl b => .base b
        | .inr (i, k, y) => .cork i k y
      left_inv := fun
        | .base _ => rfl
        | .cork _ _ _ => rfl
      right_inv := fun
        | .inl _ => rfl
        | .inr (_, _, _) => rfl }
  have hc : 𝔠 ≤ #(B ⊕ ℝ) := continuum_le_cardinal_index B
  have hinf : ℵ₀ ≤ #(B ⊕ ℝ) := Cardinal.aleph0_le_continuum.trans hc
  have hB : #B ≤ #(B ⊕ ℝ) := Cardinal.mk_le_of_injective Sum.inl_injective
  have hzl : #(ℤ × Level) = 𝔠 := by
    rw [Cardinal.mk_prod, Cardinal.mk_int, BernsteinTPDCorkscrew.cardinal_level]
    simp only [Cardinal.lift_uzero]
    rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      Cardinal.aleph0_ne_zero]
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_prod, hzl]
  simp only [Cardinal.lift_uzero]
  rw [Cardinal.mul_eq_left hinf hc Cardinal.continuum_ne_zero,
    Cardinal.add_eq_right hinf hB]

/-- A fixed bijection enumerating all ordered pairs of `RawPoint B` by `B ⊕ ℝ`. -/
def pairs (B : Type) : (B ⊕ ℝ) ≃ RawPoint B × RawPoint B :=
  Classical.choice (Cardinal.eq.mp (by
    have hinf : ℵ₀ ≤ #(B ⊕ ℝ) :=
      Cardinal.aleph0_le_continuum.trans (continuum_le_cardinal_index B)
    rw [Cardinal.mk_prod, Cardinal.lift_uzero, cardinal_rawPoint,
      Cardinal.mul_eq_self hinf]))

/-- Points of `RawPoint B` equipped with the Hewitt TPD base-condensation topology for an
attachment map `attach : (B ⊕ ℝ) → RawPoint B × RawPoint B`. -/
@[ext]
structure Condensed (B : Type) (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) where
  /-- The underlying raw point. -/
  toRaw : RawPoint B

section Generic

variable {B : Type} {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B}

/-- The inclusion of the base space `B` into `Condensed B attach`. -/
def base (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (b : B) : Condensed B attach :=
  ⟨.base b⟩

/-- The inclusion of `B` is injective. -/
theorem base_injective : Function.Injective (base attach) := by
  intro a b h
  cases h
  rfl

/-- The map from the `i`-th Bernstein TPD corkscrew into `Condensed B attach`, attaching its upper
end `.pos` to `(attach i).1` and its lower end `.neg` to `(attach i).2`. -/
def copy (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (i : B ⊕ ℝ) :
    BernsteinTPDCorkscrew.Space → Condensed B attach
  | .neg => ⟨(attach i).2⟩
  | .pos => ⟨(attach i).1⟩
  | .point k y => ⟨.cork i k y⟩

/-- The sector of a point: `none` for base points and `some i` for ordinary points of copy `i`. -/
def sector (x : Condensed B attach) : Option (B ⊕ ℝ) :=
  match x.toRaw with
  | .base _ => none
  | .cork i _ _ => some i

/-- One of the two ideal ends of the Bernstein TPD corkscrew before attachment. -/
def tip : Bool → BernsteinTPDCorkscrew.Space
  | false => .neg
  | true => .pos

private theorem tip_injective : Function.Injective tip := by
  rintro (_ | _) (_ | _) h <;> first | rfl | cases h

/-- The point to which the indicated end of the `i`-th corkscrew is attached. -/
def anchor (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (i : B ⊕ ℝ) (b : Bool) :
    Condensed B attach :=
  copy attach i (tip b)

instance : Nonempty (Condensed B attach) :=
  ⟨⟨.cork (.inr 0) 0 (axis 0)⟩⟩

instance : Nontrivial (Condensed B attach) :=
  ⟨⟨⟨.cork (.inr 0) 0 (axis 0)⟩, ⟨.cork (.inr 0) 1 (axis 0)⟩, fun h ↦ by cases h⟩⟩

variable [TopologicalSpace B]

instance : TopologicalSpace (Condensed B attach) where
  IsOpen s := IsOpen (base attach ⁻¹' s) ∧ ∀ i, IsOpen (copy attach i ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun i ↦ (h.2 i).inter (k.2 i)⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun i ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).2 i

/-- Open sets in `Condensed B attach` are determined by their preimages in `B` and in each
corkscrew copy. -/
theorem isOpen_iff {s : Set (Condensed B attach)} :
    IsOpen s ↔ IsOpen (base attach ⁻¹' s) ∧ ∀ i, IsOpen (copy attach i ⁻¹' s) :=
  Iff.rfl

/-- Closed sets in `Condensed B attach` are determined by their preimages in `B` and in each
corkscrew copy. -/
theorem isClosed_iff {s : Set (Condensed B attach)} :
    IsClosed s ↔ IsClosed (base attach ⁻¹' s) ∧ ∀ i, IsClosed (copy attach i ⁻¹' s) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- The base inclusion is continuous. -/
theorem continuous_base : Continuous (base attach) :=
  continuous_def.mpr fun _ hs ↦ (isOpen_iff.mp hs).1

/-- Each corkscrew maps continuously into `Condensed B attach`. -/
theorem continuous_copy (i : B ⊕ ℝ) : Continuous (copy attach i) :=
  continuous_def.mpr fun _ hs ↦ (isOpen_iff.mp hs).2 i

/-- The base inclusion is a closed map. -/
theorem isClosedMap_base : IsClosedMap (base attach) := by
  intro F hF
  refine isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · simpa only [base_injective.preimage_image] using hF
  · apply Set.Finite.isClosed
    apply (show ({DoubleJones.Space.neg, .pos} :
        Set BernsteinTPDCorkscrew.Space).Finite by simp).subset
    rintro (_ | _ | ⟨k, y⟩) hx
    · simp
    · simp
    · obtain ⟨b, -, hb⟩ := hx
      cases hb

/-- The base space `B` embeds as a closed subspace of `Condensed B attach`. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base attach) :=
  IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_base base_injective
    isClosedMap_base

/-- If `B` is T₁, then `Condensed B attach` is T₁. -/
instance [T1Space B] : T1Space (Condensed B attach) := by
  constructor
  intro x
  refine isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · cases hx : x.toRaw with
    | base b =>
      have hpre : base attach ⁻¹' {x} = {b} := by
        ext a
        simp [base, Condensed.ext_iff, hx]
      rw [hpre]
      exact isClosed_singleton
    | cork j k y =>
      have hpre : base attach ⁻¹' {x} = ∅ := by
        ext a
        simp [base, Condensed.ext_iff, hx]
      rw [hpre]
      exact isClosed_empty
  · apply Set.Finite.isClosed
    cases hx : x.toRaw with
    | base b =>
      apply (show ({DoubleJones.Space.neg, .pos} :
          Set BernsteinTPDCorkscrew.Space).Finite by simp).subset
      rintro (_ | _ | ⟨k, y⟩) h
      · simp
      · simp
      · change Condensed.mk (.cork i k y) = x at h
        have := congrArg Condensed.toRaw h
        rw [hx] at this
        cases this
    | cork j k₀ y₀ =>
      apply (show ({DoubleJones.Space.point k₀ y₀, DoubleJones.Space.neg, .pos} :
          Set BernsteinTPDCorkscrew.Space).Finite by simp).subset
      rintro (_ | _ | ⟨k, y⟩) h
      · simp
      · simp
      · change Condensed.mk (.cork i k y) = x at h
        have heq := congrArg Condensed.toRaw h
        rw [hx] at heq
        cases heq
        exact Or.inl rfl

/-- When `B` is T₁, each corkscrew map `copy attach i` is a closed map. -/
theorem isClosedMap_copy [T1Space B] (i : B ⊕ ℝ) : IsClosedMap (copy attach i) := by
  intro C hC
  let F_fin : Set (Condensed B attach) :=
    copy attach i '' (C ∩ ({DoubleJones.Space.neg, .pos} : Set BernsteinTPDCorkscrew.Space))
  have hF_fin_cl : IsClosed F_fin :=
    (((show ({DoubleJones.Space.neg, .pos} : Set BernsteinTPDCorkscrew.Space).Finite by simp)
      |>.subset inter_subset_right).image (copy attach i)).isClosed
  refine isClosed_iff.mpr ⟨?_, fun j ↦ ?_⟩
  · have hfin : (base attach ⁻¹' (copy attach i '' C)).Finite := by
      let S : Set (Condensed B attach) := {copy attach i .neg, copy attach i .pos}
      have hSfin : S.Finite := by simp [S]
      refine (hSfin.preimage (base_injective.injOn)).subset ?_
      rintro b ⟨z, -, hz⟩
      cases z with
      | neg => exact Or.inl hz.symm
      | pos => exact Or.inr hz.symm
      | point k y => cases hz
    exact hfin.isClosed
  · let F := copy attach j ⁻¹' (copy attach i '' C)
    let E_j : Set BernsteinTPDCorkscrew.Space :=
      F ∩ ({DoubleJones.Space.neg, .pos} : Set BernsteinTPDCorkscrew.Space)
    have hEj_cl : IsClosed E_j :=
      ((show ({DoubleJones.Space.neg, .pos} : Set BernsteinTPDCorkscrew.Space).Finite by simp)
        |>.subset inter_subset_right).isClosed
    have hFfin_pre : IsClosed (copy attach j ⁻¹' F_fin) :=
      hF_fin_cl.preimage (continuous_copy j)
    by_cases hij : j = i
    · subst hij
      have hEq : F = C ∪ copy attach j ⁻¹' F_fin ∪ E_j := by
        ext t
        constructor
        · intro ht
          cases t with
          | neg => exact Or.inr ⟨ht, Or.inl rfl⟩
          | pos => exact Or.inr ⟨ht, Or.inr rfl⟩
          | point k y =>
            obtain ⟨z, hzC, hze⟩ := ht
            cases z with
            | neg => exact Or.inl (Or.inr ⟨.neg, ⟨hzC, Or.inl rfl⟩, hze⟩)
            | pos => exact Or.inl (Or.inr ⟨.pos, ⟨hzC, Or.inr rfl⟩, hze⟩)
            | point k' y' =>
              cases hze
              exact Or.inl (Or.inl hzC)
        · rintro ((htC | ⟨z, ⟨hzC, -⟩, hze⟩) | ⟨htF, -⟩)
          · exact ⟨t, htC, rfl⟩
          · exact ⟨z, hzC, hze⟩
          · exact htF
      change IsClosed F
      rw [hEq]
      exact (hC.union hFfin_pre).union hEj_cl
    · have hEq : F = copy attach j ⁻¹' F_fin ∪ E_j := by
        ext t
        constructor
        · intro ht
          cases t with
          | neg => exact Or.inr ⟨ht, Or.inl rfl⟩
          | pos => exact Or.inr ⟨ht, Or.inr rfl⟩
          | point k y =>
            obtain ⟨z, hzC, hze⟩ := ht
            cases z with
            | neg => exact Or.inl ⟨.neg, ⟨hzC, Or.inl rfl⟩, hze⟩
            | pos => exact Or.inl ⟨.pos, ⟨hzC, Or.inr rfl⟩, hze⟩
            | point k' y' =>
              cases hze
              exact (hij rfl).elim
        · rintro (⟨z, ⟨hzC, -⟩, hze⟩ | ⟨htF, -⟩)
          · exact ⟨z, hzC, hze⟩
          · exact htF
      change IsClosed F
      rw [hEq]
      exact hFfin_pre.union hEj_cl

/-! ### Inductive neighbourhood growth and regularity -/

/-- Points reached from a base seed `S₀ ⊆ B` and corkscrew seeds `S i` by repeatedly adding the
specified end neighbourhoods `T i b` of attached corkscrews. -/
inductive Reached (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B)
    (S₀ : Set B)
    (S : (B ⊕ ℝ) → Set BernsteinTPDCorkscrew.Space)
    (T : (B ⊕ ℝ) → Bool → Set BernsteinTPDCorkscrew.Space) :
    Condensed B attach → Prop
  | baseSeed (b : B) (hb : b ∈ S₀) :
      Reached attach S₀ S T (base attach b)
  | corkSeed (i : B ⊕ ℝ) (k : ℤ) (y : Level)
      (hx : DoubleJones.Space.point k y ∈ S i) :
      Reached attach S₀ S T ⟨.cork i k y⟩
  | child (i : B ⊕ ℝ) (k : ℤ) (y : Level) (b : Bool)
      (hp : Reached attach S₀ S T (anchor attach i b))
      (ht : DoubleJones.Space.point k y ∈ T i b) :
      Reached attach S₀ S T ⟨.cork i k y⟩

/-- The set of points reached after finitely many attachment steps. -/
def grow (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B)
    (S₀ : Set B)
    (S : (B ⊕ ℝ) → Set BernsteinTPDCorkscrew.Space)
    (T : (B ⊕ ℝ) → Bool → Set BernsteinTPDCorkscrew.Space) :
    Set (Condensed B attach) :=
  {x | Reached attach S₀ S T x}

variable {S₀ S₀' : Set B}
variable {S S' : (B ⊕ ℝ) → Set BernsteinTPDCorkscrew.Space}
variable {T T' : (B ⊕ ℝ) → Bool → Set BernsteinTPDCorkscrew.Space}

omit [TopologicalSpace B] in
/-- A set containing the base and corkscrew seeds and closed under the attachment steps contains
all reached points. -/
theorem grow_subset {U : Set (Condensed B attach)}
    (hb : ∀ b ∈ S₀, base attach b ∈ U)
    (hs : ∀ (i : B ⊕ ℝ) (k : ℤ) (y : Level),
      DoubleJones.Space.point k y ∈ S i → (⟨.cork i k y⟩ : Condensed B attach) ∈ U)
    (ht : ∀ (i : B ⊕ ℝ) (k : ℤ) (y : Level) (c : Bool),
      anchor attach i c ∈ U → DoubleJones.Space.point k y ∈ T i c →
      (⟨.cork i k y⟩ : Condensed B attach) ∈ U) :
    grow attach S₀ S T ⊆ U := by
  intro x hx
  change Reached attach S₀ S T x at hx
  induction hx with
  | baseSeed b h => exact hb b h
  | corkSeed i k y h => exact hs i k y h
  | child i k y c _ h ih => exact ht i k y c ih h

omit [TopologicalSpace B] in
/-- Enlarging the base seed, corkscrew seeds, or end neighbourhoods enlarges `grow`. -/
theorem grow_mono (hb : S₀ ⊆ S₀') (hs : ∀ i, S i ⊆ S' i) (ht : ∀ i c, T i c ⊆ T' i c) :
    grow attach S₀ S T ⊆ grow attach S₀' S' T' :=
  grow_subset (fun b h ↦ .baseSeed b (hb h))
    (fun i k y h ↦ .corkSeed i k y (hs i h))
    (fun i k y c h h' ↦ .child i k y c h (ht i c h'))

omit [TopologicalSpace B] in
/-- The trace of `grow` on the base space `B` is always exactly the base seed `S₀`. -/
theorem preimage_base_grow : base attach ⁻¹' grow attach S₀ S T = S₀ := by
  ext b
  constructor
  · intro h
    cases (show Reached attach S₀ S T (base attach b) from h) with
    | baseSeed _ hb => exact hb
  · exact Reached.baseSeed b

omit [TopologicalSpace B] in
/-- On each corkscrew copy, the preimage of `grow` consists of its seed together with the end
neighbourhoods of those ends whose attached points are reached. -/
theorem preimage_copy_grow (hs : ∀ i c, tip c ∉ S i)
    (ht : ∀ i b c, tip c ∈ T i b ↔ c = b) (i : B ⊕ ℝ) :
    copy attach i ⁻¹' grow attach S₀ S T =
      S i ∪ ⋃ b, ⋃ (_ : anchor attach i b ∈ grow attach S₀ S T), T i b := by
  have htip (b : Bool) : tip b ∈ copy attach i ⁻¹' grow attach S₀ S T ↔
      tip b ∈ S i ∪ ⋃ c, ⋃ (_ : anchor attach i c ∈ grow attach S₀ S T), T i c := by
    constructor
    · intro h
      exact Or.inr (mem_iUnion₂.mpr ⟨b, h, (ht i b b).mpr rfl⟩)
    · rintro (h | h)
      · exact (hs i b h).elim
      · obtain ⟨c, hc, hbc⟩ := mem_iUnion₂.mp h
        exact (ht i c b).mp hbc ▸ hc
  ext t
  cases t with
  | neg => exact htip false
  | pos => exact htip true
  | point k y =>
    constructor
    · intro hx
      cases (show Reached attach S₀ S T ⟨.cork i k y⟩ from hx) with
      | corkSeed _ _ _ h => exact Or.inl h
      | child _ _ _ b h htb => exact Or.inr (mem_iUnion₂.mpr ⟨b, h, htb⟩)
    · rintro (h | h)
      · exact Reached.corkSeed i k y h
      · obtain ⟨b, hb, htb⟩ := mem_iUnion₂.mp h
        exact Reached.child i k y b hb htb

/-- Open seeds and open end neighbourhoods produce an open set in `Condensed B attach`. -/
theorem isOpen_grow (hs : ∀ i c, tip c ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (h₀ : IsOpen S₀) (ho : ∀ i, IsOpen (S i)) (hTo : ∀ i b, IsOpen (T i b)) :
    IsOpen (grow attach S₀ S T) := by
  refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · rw [preimage_base_grow]
    exact h₀
  · rw [preimage_copy_grow hs ht]
    exact (ho i).union (isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hTo i b)

/-- Closed seeds and closed end neighbourhoods produce a closed set in `Condensed B attach`. -/
theorem isClosed_grow (hs : ∀ i c, tip c ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (h₀ : IsClosed S₀) (hc : ∀ i, IsClosed (S i)) (hTc : ∀ i b, IsClosed (T i b)) :
    IsClosed (grow attach S₀ S T) := by
  refine isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · rw [preimage_base_grow]
    exact h₀
  · rw [preimage_copy_grow hs ht]
    exact (hc i).union (isClosed_iUnion_of_finite fun b ↦
      isClosed_iUnion_of_finite fun _ ↦ hTc i b)

/-- If `B` is regular, then `Condensed B attach` is regular. -/
instance [RegularSpace B] : RegularSpace (Condensed B attach) := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨U, hUW, hu, hx⟩ := mem_nhds_iff.mp hW
  let bound (i : B ⊕ ℝ) (b : Bool) := {tip (!b)}ᶜ ∩
    (if anchor attach i b ∈ U then copy attach i ⁻¹' U else univ)
  have hbound (i : B ⊕ ℝ) (b : Bool) : bound i b ∈ 𝓝 (tip b) := by
    have hd : tip b ≠ tip (!b) := fun h ↦ by cases b <;> cases tip_injective h
    refine inter_mem (isOpen_compl_singleton.mem_nhds hd) ?_
    by_cases hb : anchor attach i b ∈ U
    · simpa [hb] using ((isOpen_iff.mp hu).2 i).mem_nhds hb
    · simp [hb]
  choose T hT hTb using fun i b ↦ (hasBasis_opens_closure _).mem_iff.mp (hbound i b)
  have htc (i : B ⊕ ℝ) (b c : Bool) : tip c ∈ closure (T i b) ↔ c = b := by
    constructor
    · intro h
      have hne := (hTb i b h).1
      cases b <;> cases c <;> first | rfl | exact (hne rfl).elim
    · rintro rfl
      exact subset_closure (hT i c).1
  have hto (i : B ⊕ ℝ) (b c : Bool) : tip c ∈ T i b ↔ c = b :=
    ⟨fun h ↦ (htc i b c).mp (subset_closure h), fun h ↦ h ▸ (hT i b).1⟩
  cases x with
  | mk raw =>
    cases raw with
    | base b₀ =>
      have hb₀ : b₀ ∈ base attach ⁻¹' U := hx
      obtain ⟨V₀, ⟨hbV₀, hV₀o⟩, hV₀U⟩ :=
        (hasBasis_opens_closure b₀).mem_iff.mp (((isOpen_iff.mp hu).1).mem_nhds hb₀)
      have hcl : IsClosed (grow attach (closure V₀) (fun _ ↦ ∅) (fun i b ↦ closure (T i b))) :=
        isClosed_grow (fun _ _ h ↦ h) htc isClosed_closure (fun _ ↦ isClosed_empty)
          (fun _ _ ↦ isClosed_closure)
      have hop : IsOpen (grow attach V₀ (fun _ ↦ ∅) T) :=
        isOpen_grow (fun _ _ h ↦ h) hto hV₀o (fun _ ↦ isOpen_empty) (fun i b ↦ (hT i b).2)
      have hxin : base attach b₀ ∈ grow attach V₀ (fun _ ↦ ∅) T :=
        Reached.baseSeed b₀ hbV₀
      refine ⟨_, mem_of_superset (hop.mem_nhds hxin)
        (grow_mono subset_closure (fun _ ↦ Subset.rfl) (fun _ _ ↦ subset_closure)), hcl, ?_⟩
      apply Subset.trans _ hUW
      apply grow_subset (fun b h ↦ hV₀U h) (fun _ _ _ h ↦ False.elim h)
      intro i k y c hc hy
      simpa only [hc, ↓reduceIte, mem_preimage, copy] using (hTb i c hy).2
    | cork i₀ k₀ y₀ =>
      let P := copy attach i₀ ⁻¹' U \ {tip false, tip true}
      have hP : IsOpen P := ((isOpen_iff.mp hu).2 i₀).sdiff
        (show ({tip false, tip true} : Set _).Finite by simp).isClosed
      have hxP : DoubleJones.Space.point k₀ y₀ ∈ P := ⟨hx, by simp [tip]⟩
      obtain ⟨V, ⟨hxV, hv⟩, hVP⟩ := (hasBasis_opens_closure _).mem_iff.mp (hP.mem_nhds hxP)
      let S (i : B ⊕ ℝ) := if i = i₀ then V else ∅
      let C (i : B ⊕ ℝ) := closure (S i)
      have hs i : IsOpen (S i) := by dsimp [S]; split <;> simp [hv]
      have hC i : C i ⊆ copy attach i ⁻¹' U \ {tip false, tip true} := by
        by_cases hi : i = i₀
        · subst i; simpa [C, S] using hVP
        · simp [C, S, hi]
      have htip i c : tip c ∉ C i := fun h ↦ (hC i h).2 (by cases c <;> simp)
      have hcl : IsClosed (grow attach ∅ C (fun i b ↦ closure (T i b))) :=
        isClosed_grow htip htc isClosed_empty (fun _ ↦ isClosed_closure)
          (fun _ _ ↦ isClosed_closure)
      have hop : IsOpen (grow attach ∅ S T) :=
        isOpen_grow (fun i c h ↦ htip i c (subset_closure h)) hto isOpen_empty hs
          (fun i b ↦ (hT i b).2)
      have hxin : (⟨.cork i₀ k₀ y₀⟩ : Condensed B attach) ∈ grow attach ∅ S T :=
        Reached.corkSeed i₀ k₀ y₀ (by simpa [S] using hxV)
      refine ⟨_, mem_of_superset (hop.mem_nhds hxin)
        (grow_mono Subset.rfl (fun _ ↦ subset_closure) (fun _ _ ↦ subset_closure)), hcl, ?_⟩
      apply Subset.trans _ hUW
      apply grow_subset (fun _ h ↦ False.elim h) (fun i k y h ↦ (hC i h).1)
      intro i k y c hc hy
      simpa only [hc, ↓reduceIte, mem_preimage, copy] using (hTb i c hy).2

/-! ### Open retraction onto open subsets of `B` -/

/-- A fixed pair of disjoint open neighbourhoods of the two ideal ends `.neg` and `.pos` of
`BernsteinTPDCorkscrew.Space`. -/
def endTail (b : Bool) : Set BernsteinTPDCorkscrew.Space :=
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinTPDCorkscrew.Space) ≠ .pos by intro h; cases h)
  if b then h.choose_spec.choose else h.choose

private theorem isOpen_endTail (b : Bool) : IsOpen (endTail b) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinTPDCorkscrew.Space) ≠ .pos by intro h; cases h)
  cases b
  · exact h.choose_spec.choose_spec.1
  · exact h.choose_spec.choose_spec.2.1

private theorem disjoint_endTail : Disjoint (endTail false) (endTail true) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinTPDCorkscrew.Space) ≠ .pos by intro h; cases h)
  exact h.choose_spec.choose_spec.2.2.2.2

private theorem tip_mem_endTail_iff (b c : Bool) : tip c ∈ endTail b ↔ c = b := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinTPDCorkscrew.Space) ≠ .pos by intro h; cases h)
  have hneg : tip false ∈ endTail false := h.choose_spec.choose_spec.2.2.1
  have hpos : tip true ∈ endTail true := h.choose_spec.choose_spec.2.2.2.1
  have hdisj := disjoint_endTail
  cases b <;> cases c
  · simp [hneg]
  · simp [disjoint_right.mp hdisj hpos]
  · simp [disjoint_left.mp hdisj hneg]
  · simp [hpos]

/-- The expansion of a subset `V ⊆ B` using the fixed disjoint open end tails. -/
def tailGrow (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (V : Set B) :
    Set (Condensed B attach) :=
  grow attach V (fun _ ↦ ∅) (fun _ ↦ endTail)

/-- Open subsets of `B` expand to open subsets of `Condensed B attach` via `tailGrow`. -/
theorem isOpen_tailGrow {V : Set B} (hV : IsOpen V) : IsOpen (tailGrow attach V) :=
  isOpen_grow (fun _ _ h ↦ h) (fun _ b c ↦ tip_mem_endTail_iff b c) hV
    (fun _ ↦ isOpen_empty) (fun _ b ↦ isOpen_endTail b)

omit [TopologicalSpace B] in
private theorem mem_tailGrow_iff {V : Set B} {x : Condensed B attach} :
    x ∈ tailGrow attach V ↔ ∃ b ∈ V, x ∈ tailGrow attach {b} := by
  constructor
  · intro hx
    change Reached attach V (fun _ ↦ ∅) (fun _ ↦ endTail) x at hx
    induction hx with
    | baseSeed b hb => exact ⟨b, hb, Reached.baseSeed b rfl⟩
    | corkSeed _ _ _ h => exact False.elim h
    | child i k y c _ ht ih =>
      obtain ⟨b, hb, hrb⟩ := ih
      exact ⟨b, hb, Reached.child i k y c hrb ht⟩
  · rintro ⟨b, hb, hrb⟩
    exact grow_mono (singleton_subset_iff.mpr hb) (fun _ ↦ Subset.rfl) (fun _ _ ↦ Subset.rfl) hrb

omit [TopologicalSpace B] in
private theorem eq_of_mem_tailGrow_singleton {b₁ b₂ : B} {x : Condensed B attach}
    (h₁ : x ∈ tailGrow attach {b₁}) (h₂ : x ∈ tailGrow attach {b₂}) : b₁ = b₂ := by
  change Reached attach {b₁} (fun _ ↦ ∅) (fun _ ↦ endTail) x at h₁
  induction h₁ with
  | baseSeed b hb =>
    have hb₁ : b = b₁ := hb
    cases (show Reached attach {b₂} (fun _ ↦ ∅) (fun _ ↦ endTail) (base attach b) from h₂) with
    | baseSeed _ hb₂ => exact hb₁.symm.trans hb₂
  | corkSeed _ _ _ h => exact False.elim h
  | child i k y c₁ _ ht₁ ih =>
    cases (show Reached attach {b₂} (fun _ ↦ ∅) (fun _ ↦ endTail) ⟨.cork i k y⟩ from h₂) with
    | corkSeed _ _ _ h => exact False.elim h
    | child _ _ _ c₂ hp₂ ht₂ =>
      have hc : c₁ = c₂ := by
        cases c₁ <;> cases c₂
        · rfl
        · exact False.elim (disjoint_left.mp disjoint_endTail ht₁ ht₂)
        · exact False.elim (disjoint_left.mp disjoint_endTail ht₂ ht₁)
        · rfl
      subst hc
      exact ih hp₂

/-- Every open set `U ⊆ B` expands to an open set `W ⊆ Condensed B attach` with `base ⁻¹' W = U`
that admits a continuous retraction `π : W → U` fixing `base b` for all `b ∈ U`. -/
theorem exists_open_retraction_of_isOpen {U : Set B} (hU : IsOpen U) :
    ∃ (W : Set (Condensed B attach)) (_ : IsOpen W) (hpre : base attach ⁻¹' W = U)
      (π : W → U), Continuous π ∧
        ∀ (b : U), π ⟨base attach b.val, by simpa [← hpre] using b.property⟩ = b := by
  let W := tailGrow attach U
  have hW : IsOpen W := isOpen_tailGrow hU
  have hpre : base attach ⁻¹' W = U := preimage_base_grow
  let π : W → U := fun x ↦
    ⟨(mem_tailGrow_iff.mp x.property).choose, (mem_tailGrow_iff.mp x.property).choose_spec.1⟩
  have hπ_reach : ∀ x : W, x.val ∈ tailGrow attach {(π x).val} := fun x ↦
    (mem_tailGrow_iff.mp x.property).choose_spec.2
  have hπ_base : ∀ (b : U), π ⟨base attach b.val, by simpa [← hpre] using b.property⟩ = b := by
    intro b
    apply Subtype.ext
    have hmem : base attach b.val ∈ W := by simpa [← hpre] using b.property
    exact eq_of_mem_tailGrow_singleton (hπ_reach ⟨base attach b.val, hmem⟩)
      (Reached.baseSeed b.val rfl)
  have hπ_cont : Continuous π := by
    rw [continuous_def]
    intro V hV
    have hV' : IsOpen (Subtype.val '' V) := hU.isOpenMap_subtypeVal V hV
    have hEq : π ⁻¹' V = Subtype.val ⁻¹' tailGrow attach (Subtype.val '' V) := by
      ext x
      constructor
      · intro hx
        exact mem_tailGrow_iff.mpr ⟨(π x).val, mem_image_of_mem Subtype.val hx, hπ_reach x⟩
      · intro hx
        obtain ⟨b, ⟨u, hu, rfl⟩, hrb⟩ := mem_tailGrow_iff.mp hx
        have heq : π x = u := Subtype.ext (eq_of_mem_tailGrow_singleton (hπ_reach x) hrb)
        change π x ∈ V
        rw [heq]
        exact hu
    rw [hEq]
    exact (isOpen_tailGrow hV').preimage continuous_subtypeVal
  exact ⟨W, hW, hpre, π, hπ_cont, hπ_base⟩

/-! ### Local connectedness -/

/-- If `B` is locally connected, then `Condensed B attach` is locally connected. -/
instance [LocallyConnectedSpace B] : LocallyConnectedSpace (Condensed B attach) := by
  let _ : LocallyConnectedSpace BernsteinTPDCorkscrew.Space :=
    BernsteinTPDCorkscrew.locallyConnectedSpace
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  let C := connectedComponentIn O x
  have hC_open : IsOpen C := by
    refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
    · refine isOpen_iff_mem_nhds.mpr fun b hb ↦ ?_
      have hbO : base attach b ∈ O := connectedComponentIn_subset O x hb
      have hpre : base attach ⁻¹' O ∈ 𝓝 b := (hO.preimage continuous_base).mem_nhds hbO
      obtain ⟨V, hVnhds, hVc, hVO⟩ :=
        locallyConnectedSpace_iff_connected_subsets.mp ‹LocallyConnectedSpace B› b _ hpre
      refine mem_of_superset hVnhds fun b' hb' ↦ ?_
      have hcb : C = connectedComponentIn O (base attach b) :=
        connectedComponentIn_eq (show base attach b ∈ connectedComponentIn O x from hb)
      rw [hcb]
      exact (hVc.image _ continuous_base.continuousOn).subset_connectedComponentIn
        (mem_image_of_mem _ (mem_of_mem_nhds hVnhds)) (image_subset_iff.mpr hVO)
        (mem_image_of_mem _ hb')
    · refine isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_
      have hwO : copy attach i w ∈ O := connectedComponentIn_subset O x hw
      have hpre : copy attach i ⁻¹' O ∈ 𝓝 w := (hO.preimage (continuous_copy i)).mem_nhds hwO
      obtain ⟨V, hVnhds, hVc, hVO⟩ :=
        locallyConnectedSpace_iff_connected_subsets.mp
          BernsteinTPDCorkscrew.locallyConnectedSpace w _ hpre
      refine mem_of_superset hVnhds fun z hz ↦ ?_
      have hcw : C = connectedComponentIn O (copy attach i w) :=
        connectedComponentIn_eq (show copy attach i w ∈ connectedComponentIn O x from hw)
      rw [hcw]
      exact (hVc.image _ (continuous_copy i).continuousOn).subset_connectedComponentIn
        (mem_image_of_mem _ (mem_of_mem_nhds hVnhds)) (image_subset_iff.mpr hVO)
        (mem_image_of_mem _ hz)
  exact ⟨C, hC_open.mem_nhds (mem_connectedComponentIn hxO), isPreconnected_connectedComponentIn,
    (connectedComponentIn_subset O x).trans hOU⟩

/-- Failure of local connectedness passes from `B` to `Condensed B attach` via the open
retraction theorem. -/
theorem not_locallyConnectedSpace_of_not (hB : ¬LocallyConnectedSpace B) :
    ¬LocallyConnectedSpace (Condensed B attach) := by
  intro hX
  apply hB
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun b U hU ↦ ?_
  obtain ⟨O, hOU, hO, hbO⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hW, hpre, π, hπ, hπbase⟩ := exists_open_retraction_of_isOpen (attach := attach) hO
  have hbW : base attach b ∈ W := by simpa [← hpre] using hbO
  obtain ⟨C, hCnhds, hCc, hCW⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp hX (base attach b) W (hW.mem_nhds hbW)
  let C' : Set W := Subtype.val ⁻¹' C
  have hC'img : Subtype.val '' C' = C := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩; exact hy
    · intro hx; exact ⟨⟨x, hCW hx⟩, hx, rfl⟩
  have hC'c : IsPreconnected C' :=
    Topology.IsInducing.subtypeVal.isPreconnected_image.mp (hC'img.symm ▸ hCc)
  let D : Set B := Subtype.val '' (π '' C')
  have hDc : IsPreconnected D :=
    (hC'c.image π hπ.continuousOn).image Subtype.val continuous_subtypeVal.continuousOn
  have hDnhds : D ∈ 𝓝 b := by
    have hpreC : base attach ⁻¹' C ∈ 𝓝 b :=
      (continuous_base.tendsto b).eventually hCnhds
    refine mem_of_superset hpreC fun b' hb' ↦ ?_
    have hb'W : base attach b' ∈ W := hCW hb'
    have hb'O : b' ∈ O := hpre ▸ hb'W
    have hpi : (π ⟨base attach b', hb'W⟩).val = b' :=
      congrArg Subtype.val (hπbase ⟨b', hb'O⟩)
    exact ⟨π ⟨base attach b', hb'W⟩, ⟨⟨base attach b', hb'W⟩, hb', rfl⟩, hpi⟩
  have hDU : D ⊆ U := by
    rintro _ ⟨u, -, rfl⟩
    exact hOU u.property
  exact ⟨D, hDnhds, hDc, hDU⟩

/-! ### Closed bands and countable metacompactness -/

/-- The disjoint union of level `n` across all corkscrew copies. -/
def bandMap (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (n : ℤ)
    (x : Σ _ : B ⊕ ℝ, Level) : Condensed B attach :=
  copy attach x.1 (gluing.chart n x.2)

/-- Each band is a closed embedded copy of the topological disjoint sum
`Σ _ : B ⊕ ℝ, Level`. -/
theorem closedEmbedding_bandMap (n : ℤ) : IsClosedEmbedding (bandMap attach n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_sigma fun i ↦ (continuous_copy i).comp (gluing.continuous_chart n))
  · rintro ⟨i, y⟩ ⟨j, z⟩ h
    change Condensed.mk (.cork i (gluing.slot n y) y) =
      Condensed.mk (.cork j (gluing.slot n z) z) at h
    obtain ⟨hi, -, hy⟩ := RawPoint.cork.inj (Condensed.mk.inj h)
    exact Sigma.ext hi (heq_of_eq hy)
  · intro C hC
    refine isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩
    · have hpre : base attach ⁻¹' (bandMap attach n '' C) = ∅ := by
        ext b
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        rintro ⟨j, z⟩ - h
        change Condensed.mk (.cork j (gluing.slot n z) z) = Condensed.mk (.base b) at h
        cases h
      rw [hpre]
      exact isClosed_empty
    · let K := gluing.chart n '' ((@Sigma.mk (B ⊕ ℝ) (fun _ ↦ Level) i) ⁻¹' C)
      let F := copy attach i ⁻¹' (bandMap attach n '' C)
      have hb : IsClosed K := (gluing.closedEmbedding_chart n).isClosedMap _
        (hC.preimage continuous_sigmaMk)
      have hbf : K ⊆ F := by
        rintro _ ⟨y, hy, rfl⟩
        exact ⟨⟨i, y⟩, hy, rfl⟩
      have hf : (F \ K).Finite := by
        apply (show ({DoubleJones.Space.neg, .pos} :
            Set BernsteinTPDCorkscrew.Space).Finite by simp).subset
        rintro (_ | _ | ⟨k, y⟩) hx
        · simp
        · simp
        · obtain ⟨⟨j, z⟩, hz, he⟩ := hx.1
          change Condensed.mk (.cork j (gluing.slot n z) z) = Condensed.mk (.cork i k y) at he
          cases he
          exact (hx.2 ⟨_, hz, rfl⟩).elim
      change IsClosed F
      simpa only [union_sdiff_cancel hbf] using hb.union hf.isClosed

omit [TopologicalSpace B] in
/-- The base copy together with the integer bands cover `Condensed B attach`. -/
theorem range_base_union_iUnion_band :
    range (base attach) ∪ ⋃ n : ℤ, range (bandMap attach n) = univ := by
  apply eq_univ_of_forall
  rintro ⟨raw⟩
  cases raw with
  | base b => exact Or.inl ⟨b, rfl⟩
  | cork i k y =>
    obtain ⟨t, ht⟩ := gluing.surjective_quotient (.point k y)
    cases t with
    | neg => contradiction
    | pos => contradiction
    | layer n z =>
      exact Or.inr (mem_iUnion.mpr ⟨n, ⟨i, z⟩, congrArg (copy attach i) ht⟩)

/-- If `B` is countably metacompact, then `Condensed B attach` is countably metacompact. -/
theorem countablyMetacompactSpace_condensed [CountablyMetacompactSpace B] :
    CountablyMetacompactSpace (Condensed B attach) := by
  let e := Equiv.intEquivNat.symm
  let C : ℕ → Set (Condensed B attach)
    | 0 => range (base attach)
    | k + 1 => range (bandMap attach (e k))
  refine countablyMetacompactSpace_of_countable_closed_cover C ?_ ?_ ?_
  · intro k
    cases k with
    | zero => exact isClosedEmbedding_base.isClosed_range
    | succ k => exact (closedEmbedding_bandMap (e k)).isClosed_range
  · apply eq_univ_of_forall
    intro x
    rcases (range_base_union_iUnion_band (attach := attach) ▸ mem_univ x) with hx | hx
    · exact mem_iUnion.mpr ⟨0, hx⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      obtain ⟨k, rfl⟩ := e.surjective n
      exact mem_iUnion.mpr ⟨k + 1, hn⟩
  · intro k
    cases k with
    | zero =>
      exact (Homeomorph.countablyMetacompactSpace_iff
        isClosedEmbedding_base.isEmbedding.toHomeomorph).mp inferInstance
    | succ k =>
      exact (Homeomorph.countablyMetacompactSpace_iff
        (closedEmbedding_bandMap (e k)).isEmbedding.toHomeomorph).mp
          (countablyMetacompactSpace_sigma fun _ ↦
            BernsteinTPDCorkscrew.countablyMetacompactSpace_level)

/-- Failure of countable metacompactness passes from `B` to `Condensed B attach` via the closed
base embedding. -/
theorem not_countablyMetacompactSpace_of_not (hB : ¬CountablyMetacompactSpace B) :
    ¬CountablyMetacompactSpace (Condensed B attach) := fun _ ↦
  hB (isClosedEmbedding_base (attach := attach)).countablyMetacompactSpace

/-! ### Total path disconnectedness -/

/-- A set of ordinary corkscrew points containing at most one point per corkscrew copy is closed
in `Condensed B attach`. -/
private theorem isClosed_of_injOn_corkIndex {A : Set (Condensed B attach)}
    (hnoBase : ∀ b : B, base attach b ∉ A)
    (hinj : ∀ x ∈ A, ∀ y ∈ A, sector x = sector y → x = y) :
    IsClosed A := by
  refine isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · have hpre : base attach ⁻¹' A = ∅ := by
      ext b
      simp [hnoBase b]
    rw [hpre]
    exact isClosed_empty
  · have hfin : (copy attach i ⁻¹' A).Finite := by
      by_cases hex : ∃ x ∈ A, sector x = some i
      · obtain ⟨x₀, hx₀A, hx₀s⟩ := hex
        cases hx₀raw : x₀.toRaw with
        | base b => exact (hnoBase b (by convert hx₀A; exact Condensed.ext hx₀raw.symm)).elim
        | cork i₀ k₀ y₀ =>
          have hi₀ : i₀ = i := by
            have : some i₀ = some i := by simpa [sector, hx₀raw] using hx₀s
            exact Option.some.inj this
          subst hi₀
          apply (show ({DoubleJones.Space.point k₀ y₀, DoubleJones.Space.neg, .pos} :
              Set BernsteinTPDCorkscrew.Space).Finite by simp).subset
          rintro (_ | _ | ⟨k, y⟩) hmem
          · simp
          · simp
          · have heq : (⟨.cork i₀ k y⟩ : Condensed B attach) = x₀ :=
              hinj _ hmem x₀ hx₀A (by simp [sector, copy, hx₀raw])
            have hraw := congrArg Condensed.toRaw heq
            rw [hx₀raw] at hraw
            cases hraw
            exact Or.inl rfl
      · push Not at hex
        apply (show ({DoubleJones.Space.neg, .pos} :
            Set BernsteinTPDCorkscrew.Space).Finite by simp).subset
        rintro (_ | _ | ⟨k, y⟩) hmem
        · simp
        · simp
        · exact (hex ⟨.cork i k y⟩ hmem rfl).elim
    exact hfin.isClosed

/-- Every compact subset of `Condensed B attach` meets only finitely many corkscrew copies. -/
private theorem finite_corkIndices_of_isCompact {K : Set (Condensed B attach)} (hK : IsCompact K) :
    {i : B ⊕ ℝ | ∃ x ∈ K, sector x = some i}.Finite := by
  by_contra hinf
  have hinf' : {i : B ⊕ ℝ | ∃ x ∈ K, sector x = some i}.Infinite := hinf
  let _ : Infinite {i : B ⊕ ℝ // ∃ x ∈ K, sector x = some i} := hinf'.to_subtype
  let emb : ℕ ↪ {i : B ⊕ ℝ // ∃ x ∈ K, sector x = some i} := Infinite.natEmbedding _
  let idx : ℕ → B ⊕ ℝ := fun n ↦ (emb n).val
  have hidx_inj : Function.Injective idx := Subtype.val_injective.comp emb.injective
  have hidx_mem (n : ℕ) : ∃ x ∈ K, sector x = some (idx n) := (emb n).property
  choose z hzK hzs using hidx_mem
  have hz_noBase (n : ℕ) (b : B) : base attach b ≠ z n := by
    intro h
    have hs := congrArg sector h
    rw [hzs n] at hs
    simp [sector, base] at hs
  have hz_inj : Function.Injective z := by
    intro m n h
    have hs := congrArg sector h
    rw [hzs m, hzs n] at hs
    exact hidx_inj (Option.some.inj hs)
  have hclosed_sub (S : Set (Condensed B attach)) (hS : S ⊆ range z) : IsClosed S := by
    refine isClosed_of_injOn_corkIndex ?_ ?_
    · intro b hb
      obtain ⟨n, hn⟩ := hS hb
      exact hz_noBase n b hn.symm
    · intro x hx y hy hsec
      obtain ⟨m, rfl⟩ := hS hx
      obtain ⟨n, rfl⟩ := hS hy
      rw [hzs m, hzs n] at hsec
      exact congrArg z (hidx_inj (Option.some.inj hsec))
  have hrange_comp : IsCompact (range z) :=
    hK.of_isClosed_subset (hclosed_sub _ Subset.rfl) (range_subset_iff.mpr hzK)
  have hcov : range z ⊆ ⋃ n : ℕ, (range z \ {z n})ᶜ := by
    intro w hw
    obtain ⟨n, rfl⟩ := hw
    exact mem_iUnion.mpr ⟨n, fun h ↦ h.2 rfl⟩
  obtain ⟨t, ht⟩ := hrange_comp.elim_finite_subcover (fun n : ℕ ↦ (range z \ {z n})ᶜ)
    (fun n ↦ (hclosed_sub _ sdiff_subset).isOpen_compl) hcov
  have hfin : (range z).Finite := by
    refine (t.finite_toSet.image z).subset ?_
    intro w hw
    obtain ⟨n, hn, hwn⟩ := mem_iUnion₂.mp (ht hw)
    refine ⟨n, hn, ?_⟩
    by_contra hne
    exact hwn ⟨hw, Ne.symm hne⟩
  exact infinite_range_of_injective hz_inj hfin

/-- A continuous path in `Condensed B attach` avoiding all attachment ends of its finitely many
visited corkscrews is constant whenever `B` is T₁ and totally path disconnected. -/
private theorem eq_of_continuous_avoiding_ends [T1Space B] [TotallyPathDisconnectedSpace B]
    {g : unitInterval → Condensed B attach} (hg : Continuous g)
    {F : Set (B ⊕ ℝ)} (hF : F.Finite)
    (hF_cov : ∀ u : unitInterval, ∀ i : B ⊕ ℝ, sector (g u) = some i → i ∈ F)
    (havoid : ∀ u : unitInterval,
      g u ∉ ⋃ j ∈ F, ({copy attach j .neg, copy attach j .pos} : Set (Condensed B attach))) :
    g 1 = g 0 := by
  classical
  cases h0 : (g 0).toRaw with
  | base b₀ =>
    let V : Set unitInterval := g ⁻¹' range (base attach)
    have hV_cl : IsClosed V := isClosedEmbedding_base.isClosed_range.preimage hg
    have hVc_eq : Vᶜ = g ⁻¹' (⋃ j ∈ F, range (copy attach j)) := by
      ext u
      constructor
      · intro hu
        cases huraw : (g u).toRaw with
        | base b => exact (hu ⟨b, Condensed.ext huraw.symm⟩).elim
        | cork j k y =>
          have hjF : j ∈ F := hF_cov u j (by simp [sector, huraw])
          exact mem_iUnion₂.mpr ⟨j, hjF, .point k y, Condensed.ext huraw.symm⟩
      · intro hu hbase
        obtain ⟨j, hjF, z, hz⟩ := mem_iUnion₂.mp hu
        cases z with
        | neg => exact havoid u (mem_iUnion₂.mpr ⟨j, hjF, Or.inl hz.symm⟩)
        | pos => exact havoid u (mem_iUnion₂.mpr ⟨j, hjF, Or.inr hz.symm⟩)
        | point k y =>
          obtain ⟨b, hb⟩ := hbase
          have := hb.trans hz.symm
          cases this
    have hV_op : IsOpen V := by
      rw [← isClosed_compl_iff, hVc_eq]
      exact (hF.isClosed_biUnion fun j _ ↦ (isClosedMap_copy j).isClosed_range).preimage hg
    have h0V : (0 : unitInterval) ∈ V := ⟨b₀, Condensed.ext h0.symm⟩
    have hV_univ : V = univ := IsClopen.eq_univ ⟨hV_cl, hV_op⟩ ⟨0, h0V⟩
    have hall : ∀ u : unitInterval, ∃ b : B, base attach b = g u := fun u ↦ by
      have : u ∈ V := hV_univ ▸ mem_univ u
      exact this
    choose δ hδ using hall
    have hδ_cont : Continuous δ := by
      rw [(isClosedEmbedding_base (attach := attach)).isInducing.continuous_iff]
      simpa only [Function.comp_def, hδ] using hg
    let p : Path (δ 0) (δ 1) :=
      { toFun := δ
        continuous_toFun := hδ_cont
        source' := rfl
        target' := rfl }
    have heq := TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨p⟩
    rw [← hδ 1, ← hδ 0, heq]
  | cork i₀ k₀ y₀ =>
    have hi₀F : i₀ ∈ F := hF_cov 0 i₀ (by simp [sector, h0])
    let V : Set unitInterval := g ⁻¹' range (copy attach i₀)
    have hV_cl : IsClosed V := (isClosedMap_copy i₀).isClosed_range.preimage hg
    have hVc_eq : Vᶜ = g ⁻¹' (range (base attach) ∪ ⋃ j ∈ F \ {i₀}, range (copy attach j)) := by
      ext u
      constructor
      · intro hu
        cases huraw : (g u).toRaw with
        | base b => exact Or.inl ⟨b, Condensed.ext huraw.symm⟩
        | cork j k y =>
          have hjF : j ∈ F := hF_cov u j (by simp [sector, huraw])
          have hji : j ≠ i₀ := by
            rintro rfl
            exact hu ⟨.point k y, Condensed.ext huraw.symm⟩
          exact Or.inr (mem_iUnion₂.mpr ⟨j, ⟨hjF, hji⟩, .point k y, Condensed.ext huraw.symm⟩)
      · rintro (⟨b, hb⟩ | hu) ⟨z, hz⟩
        · cases z with
          | neg => exact havoid u (mem_iUnion₂.mpr ⟨i₀, hi₀F, Or.inl hz.symm⟩)
          | pos => exact havoid u (mem_iUnion₂.mpr ⟨i₀, hi₀F, Or.inr hz.symm⟩)
          | point k y =>
            have := hb.trans hz.symm
            cases this
        · obtain ⟨j, ⟨hjF, hji⟩, w, hw⟩ := mem_iUnion₂.mp hu
          cases z with
          | neg => exact havoid u (mem_iUnion₂.mpr ⟨i₀, hi₀F, Or.inl hz.symm⟩)
          | pos => exact havoid u (mem_iUnion₂.mpr ⟨i₀, hi₀F, Or.inr hz.symm⟩)
          | point k y =>
            cases w with
            | neg => exact havoid u (mem_iUnion₂.mpr ⟨j, hjF, Or.inl hw.symm⟩)
            | pos => exact havoid u (mem_iUnion₂.mpr ⟨j, hjF, Or.inr hw.symm⟩)
            | point k' y' =>
              have := hw.trans hz.symm
              cases this
              exact hji rfl
    have hV_op : IsOpen V := by
      rw [← isClosed_compl_iff, hVc_eq]
      exact (isClosedEmbedding_base.isClosed_range.union
        (hF.sdiff.isClosed_biUnion fun j _ ↦ (isClosedMap_copy j).isClosed_range)).preimage hg
    have h0V : (0 : unitInterval) ∈ V := ⟨.point k₀ y₀, Condensed.ext h0.symm⟩
    have hV_univ : V = univ := IsClopen.eq_univ ⟨hV_cl, hV_op⟩ ⟨0, h0V⟩
    have hall (u : unitInterval) : ∃ z : BernsteinTPDCorkscrew.Space,
        copy attach i₀ z = g u ∧ z ≠ .neg ∧ z ≠ .pos := by
      have huV : u ∈ V := hV_univ ▸ mem_univ u
      obtain ⟨z, hz⟩ := huV
      refine ⟨z, hz, ?_, ?_⟩
      · rintro rfl; exact havoid u (mem_iUnion₂.mpr ⟨i₀, hi₀F, Or.inl hz.symm⟩)
      · rintro rfl; exact havoid u (mem_iUnion₂.mpr ⟨i₀, hi₀F, Or.inr hz.symm⟩)
    choose δ hδ hδneg hδpos using hall
    have hδ_cont : Continuous δ := by
      refine continuous_iff_isClosed.mpr fun Z hZ ↦ ?_
      have hpre : δ ⁻¹' Z = g ⁻¹' (copy attach i₀ '' Z) := by
        ext u
        constructor
        · intro hu; exact ⟨δ u, hu, hδ u⟩
        · rintro ⟨w, hwZ, hwu⟩
          cases w with
          | neg => exact (havoid u (mem_iUnion₂.mpr ⟨i₀, hi₀F, Or.inl hwu.symm⟩)).elim
          | pos => exact (havoid u (mem_iUnion₂.mpr ⟨i₀, hi₀F, Or.inr hwu.symm⟩)).elim
          | point k y =>
            cases hdu : δ u with
            | neg => exact (hδneg u hdu).elim
            | pos => exact (hδpos u hdu).elim
            | point k' y' =>
              have h1 := hδ u
              rw [hdu] at h1
              have h2 := h1.trans hwu.symm
              cases h2
              change δ u ∈ Z
              rw [hdu]
              exact hwZ
      rw [hpre]
      exact (isClosedMap_copy i₀ Z hZ).preimage hg
    let p : Path (δ 0) (δ 1) :=
      { toFun := δ
        continuous_toFun := hδ_cont
        source' := rfl
        target' := rfl }
    have heq := BernsteinTPDCorkscrew.totallyPathDisconnectedSpace.eq_of_joined _ _ ⟨p⟩
    rw [← hδ 1, ← hδ 0, heq]

/-- If `B` is T₁ and totally path disconnected, then `Condensed B attach` is totally path
disconnected. -/
instance [T1Space B] [TotallyPathDisconnectedSpace B] :
    TotallyPathDisconnectedSpace (Condensed B attach) := by
  classical
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  let F : Set (B ⊕ ℝ) := {i : B ⊕ ℝ | ∃ z ∈ range γ, sector z = some i}
  have hF : F.Finite := finite_corkIndices_of_isCompact (isCompact_range γ.continuous)
  let E : Set (Condensed B attach) :=
    ⋃ j ∈ F, ({copy attach j .neg, copy attach j .pos} : Set (Condensed B attach))
  have hE_fin : E.Finite := hF.biUnion fun _ _ ↦ by simp
  have hE_cl : IsClosed E := hE_fin.isClosed
  by_cases hout : ∃ t₀ : unitInterval, γ t₀ ∉ E
  · obtain ⟨t₀, ht₀⟩ := hout
    let S : Set unitInterval := {t | γ t = γ t₀}
    have hS_cl : IsClosed S := isClosed_singleton.preimage γ.continuous
    have hS_op : IsOpen S := by
      rw [Metric.isOpen_iff]
      intro t ht
      have htn : γ t ∉ E := ht ▸ ht₀
      obtain ⟨ε, hε, hball⟩ :=
        Metric.isOpen_iff.mp (hE_cl.isOpen_compl.preimage γ.continuous) t htn
      refine ⟨ε, hε, fun s hs ↦ ?_⟩
      let seg (u : unitInterval) : unitInterval :=
        ⟨(1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ),
          add_nonneg
            (mul_nonneg (sub_nonneg.mpr (unitInterval.le_one u)) (unitInterval.nonneg t))
            (mul_nonneg (unitInterval.nonneg u) (unitInterval.nonneg s)),
          by nlinarith [unitInterval.nonneg u, unitInterval.le_one u,
            unitInterval.le_one t, unitInterval.le_one s]⟩
      have hseg_in (u : unitInterval) : seg u ∈ Metric.ball t ε := by
        change dist (seg u : ℝ) (t : ℝ) < ε
        have hs' : dist (s : ℝ) (t : ℝ) < ε := hs
        rw [Real.dist_eq] at hs' ⊢
        have hdiff : (seg u : ℝ) - (t : ℝ) = (u : ℝ) * ((s : ℝ) - (t : ℝ)) := by
          dsimp [seg]; ring
        rw [hdiff, abs_mul, abs_of_nonneg (unitInterval.nonneg u)]
        nlinarith [unitInterval.le_one u, abs_nonneg ((s : ℝ) - (t : ℝ))]
      have hseg_cont : Continuous seg :=
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      have heq := eq_of_continuous_avoiding_ends (γ.continuous.comp hseg_cont) hF
        (fun u i hi ↦ ⟨γ (seg u), mem_range_self (seg u), hi⟩)
        (fun u ↦ hball (hseg_in u))
      have h0 : seg 0 = t := Subtype.ext (by simp [seg])
      have h1 : seg 1 = s := Subtype.ext (by simp [seg])
      change γ s = γ t₀
      rw [← h1]
      exact heq.trans (by change γ (seg 0) = γ t₀; rw [h0]; exact ht)
    have huniv : S = univ := IsClopen.eq_univ ⟨hS_cl, hS_op⟩ ⟨t₀, rfl⟩
    have h0 : γ 0 = γ t₀ := show (0 : unitInterval) ∈ S by rw [huniv]; trivial
    have h1 : γ 1 = γ t₀ := show (1 : unitInterval) ∈ S by rw [huniv]; trivial
    rw [γ.source] at h0
    rw [γ.target] at h1
    exact h0.trans h1.symm
  · push Not at hout
    let S : Set unitInterval := {t | γ t = γ 0}
    have hS_cl : IsClosed S := isClosed_singleton.preimage γ.continuous
    have hSc_eq : Sᶜ = ⋃ e ∈ E \ {γ 0}, {t : unitInterval | γ t = e} := by
      ext t
      constructor
      · intro ht
        exact mem_iUnion₂.mpr ⟨γ t, ⟨hout t, ht⟩, rfl⟩
      · intro ht h0
        obtain ⟨e, ⟨-, hne⟩, he⟩ := mem_iUnion₂.mp ht
        exact hne (he.symm.trans h0)
    have hS_op : IsOpen S := by
      rw [← isClosed_compl_iff, hSc_eq]
      exact hE_fin.sdiff.isClosed_biUnion fun _ _ ↦ isClosed_singleton.preimage γ.continuous
    have huniv : S = univ := IsClopen.eq_univ ⟨hS_cl, hS_op⟩ ⟨0, rfl⟩
    have h1 : γ 1 = γ 0 := show (1 : unitInterval) ∈ S by rw [huniv]; trivial
    rw [γ.source, γ.target] at h1
    exact h1.symm

end Generic

end HewittTPDCondensation

/-- The Hewitt TPD base condensation over a topological space `B`, attaching a `(B ⊕ ℝ)`-indexed
family of Bernstein TPD corkscrews so that every ordered pair of points is joined by the two ideal
ends of some corkscrew copy. -/
abbrev HewittTPDCondensation (B : Type) : Type :=
  HewittTPDCondensation.Condensed B (HewittTPDCondensation.pairs B)

namespace HewittTPDCondensation

variable {B : Type} [TopologicalSpace B]

omit [TopologicalSpace B] in
/-- `HewittTPDCondensation B` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton (HewittTPDCondensation B) :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- `HewittTPDCondensation B` is T₁ when `B` is T₁. -/
theorem t1Space [T1Space B] : T1Space (HewittTPDCondensation B) := inferInstance

/-- `HewittTPDCondensation B` is regular when `B` is regular. -/
theorem regularSpace [RegularSpace B] : RegularSpace (HewittTPDCondensation B) := inferInstance

/-- `HewittTPDCondensation B` is Hausdorff when `B` is T₁ and regular. -/
theorem t2Space [T1Space B] [RegularSpace B] : T2Space (HewittTPDCondensation B) := inferInstance

/-- Every continuous real-valued function on `HewittTPDCondensation B` is constant: any two points
are the images of the two ideal ends of some corkscrew copy. -/
instance stronglyConnectedSpace : StronglyConnectedSpace (HewittTPDCondensation B) := by
  refine ⟨fun f x y ↦ ?_⟩
  let i := (pairs B).symm (x.toRaw, y.toRaw)
  have h := BernsteinTPDCorkscrew.ideal_values_eq
    (f.comp ⟨copy (pairs B) i, continuous_copy i⟩)
  change f (copy (pairs B) i .neg) = f (copy (pairs B) i .pos) at h
  simpa [i, copy] using h.symm

/-- `HewittTPDCondensation B` is locally connected when `B` is locally connected. -/
theorem locallyConnectedSpace [LocallyConnectedSpace B] :
    LocallyConnectedSpace (HewittTPDCondensation B) := inferInstance

/-- `HewittTPDCondensation B` is totally path disconnected when `B` is T₁ and totally path
disconnected. -/
theorem totallyPathDisconnectedSpace [T1Space B] [TotallyPathDisconnectedSpace B] :
    TotallyPathDisconnectedSpace (HewittTPDCondensation B) := inferInstance

/-- `HewittTPDCondensation B` is countably metacompact when `B` is countably metacompact. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace B] :
    CountablyMetacompactSpace (HewittTPDCondensation B) :=
  countablyMetacompactSpace_condensed

end HewittTPDCondensation

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.MapConsequences
section _Consolidated_002

/-!
# Interval witnesses and transport of smallness properties

A nonconstant path in a Hausdorff space supplies a closed copy of the interval.
A nontrivial connected subset of a functionally Hausdorff space instead supplies
a continuous surjection onto the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.MapConsequences

universe u v

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A Hausdorff space with a path between distinct points contains a closed arc. -/
theorem closedArc [T2Space X] (h : ¬ TotallyPathDisconnectedSpace X) :
    ∃ f : unitInterval → X, IsClosedEmbedding f := by
  by_contra hn
  apply h
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  by_contra hne
  obtain ⟨r, hr, _⟩ := PathLoopErasure.path_contains_injective p hne
  exact hn ⟨r, r.continuous.isClosedEmbedding hr⟩

/-- Separating two points of a preconnected subset gives a surjection onto the interval. -/
theorem ontoInterval [FunctionallyHausdorffSpace X] (h : ¬ TotallyDisconnectedSpace X) :
    ∃ f : X → unitInterval, Continuous f ∧ Function.Surjective f := by
  by_contra hn
  apply h
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hne
  obtain ⟨f, hzero, hone⟩ := FunctionallyHausdorffSpace.exists_continuousMap x y hne
  apply hn
  refine ⟨f, f.continuous, fun t ↦ ?_⟩
  have ht : t ∈ Icc (f x) (f y) := by
    rw [hzero, hone]
    exact ⟨bot_le, le_top⟩
  obtain ⟨a, _, ha⟩ := (hs.image f f.continuous.continuousOn).Icc_subset
    (mem_image_of_mem f hx) (mem_image_of_mem f hy) ht
  exact ⟨a, ha⟩

/-- Cardinal bounds below the continuum pull back along injections across universes. -/
theorem smallOfInjective {A : Type u} {B : Type v} {f : A → B} (hf : Function.Injective f)
    (h : #B < 𝔠) : #A < 𝔠 := by
  have hle := lift_mk_le_lift_mk_of_injective hf
  have hlt := hle.trans_lt (lift_lt.mpr h)
  rw [← lift_lt.{u, v}, lift_continuum]
  rwa [lift_continuum] at hlt

/-- Cardinal bounds below the continuum descend along surjections across universes. -/
theorem smallOfSurjective {A B : Type*} {f : A → B} (hf : Function.Surjective f)
    (h : #A < 𝔠) : #B < 𝔠 :=
  smallOfInjective (Function.injective_surjInv hf) h

/-- A continuous injection into an anticompact space has anticompact domain. -/
theorem anticompactOfInjection {f : X → Y} (hc : Continuous f) (hi : Function.Injective f)
    (h : AnticompactSpace Y) : AnticompactSpace X :=
  ⟨fun _ hs ↦ (h.finite_of_isCompact _ (hs.image hc)).of_finite_image hi.injOn⟩

/-- The interval has cardinality at least the continuum. -/
theorem intervalNotSmall : ¬ (#unitInterval < 𝔠) := by simp [mk_unitInterval]

/-- The interval itself witnesses failure of anticompactness. -/
theorem intervalNotAnticompact : ¬ AnticompactSpace unitInterval := by
  intro h
  have := UnitInterval.infinite
  exact infinite_univ (h.finite_of_isCompact _ isCompact_univ)

/-- Separable subspaces pull back along embeddings. -/
theorem hereditarySeparable {f : X → Y} (hf : IsEmbedding f)
    (h : HereditarilySeparableSpace Y) : HereditarilySeparableSpace X := by
  refine ⟨fun s ↦ ?_⟩
  have e := hf.comp (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ s))
  have := h.out (range (f ∘ (Subtype.val : s → X)))
  exact e.toHomeomorph.symm.surjective.denseRange.separableSpace e.toHomeomorph.symm.continuous

/-- A discrete space of size at least the continuum cannot be hereditarily separable. -/
theorem largeDiscreteNotHereditarySeparable [DiscreteTopology X] (hsize : 𝔠 ≤ #X) :
    ¬ HereditarilySeparableSpace X := by
  intro h
  have := h.out univ
  have hs := (Homeomorph.Set.univ X).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ X).continuous
  exact aleph0_lt_continuum.not_ge (hsize.trans (mk_le_aleph0_iff.mpr
    (separableSpace_iff_countable.mp hs)))

/-- A discrete space of size at least the continuum is not Lindelöf. -/
theorem largeDiscreteNotLindelof [DiscreteTopology X] (hsize : 𝔠 ≤ #X) :
    ¬ LindelofSpace X := by
  intro h
  exact aleph0_lt_continuum.not_ge (hsize.trans (mk_le_aleph0_iff.mpr
    countable_of_Lindelof_of_discrete))

/-- The branch ultrafilters give an infinite subset of the compact space βℕ. -/
theorem betaNotAnticompact : ¬ AnticompactSpace (Ultrafilter ℕ) := by
  intro h
  have := Infinite.of_injective _ StoneCechNaturals.branchUltrafilter_injective
  exact infinite_univ (h.finite_of_isCompact _ isCompact_univ)

/-- The branch ultrafilters give a nonseparable subspace of βℕ. -/
theorem betaNotHereditarySeparable : ¬ HereditarilySeparableSpace (Ultrafilter ℕ) := by
  intro h
  obtain ⟨s, hd, hs⟩ := StoneCechNaturals.exists_discreteTopology_continuum_le_mk
  have hc : Countable s := separableSpace_iff_countable.mp (h.out s)
  exact aleph0_lt_continuum.not_ge (hs.trans (mk_le_aleph0_iff.mpr hc))

/-- The unit interval is not strongly connected. -/
theorem intervalNotStronglyConnected : ¬ StronglyConnectedSpace unitInterval := by
  intro h
  have he := h.apply_eq_apply ⟨Subtype.val, continuous_subtypeVal⟩ 0 1
  exact zero_ne_one (Subtype.ext he : (0 : unitInterval) = 1)

/-- A surjection cannot increase a cardinality bounded by the continuum. -/
theorem boundedOfSurjective {A : Type u} {B : Type v} {f : A → B}
    (hf : Function.Surjective f) (h : #A ≤ 𝔠) : #B ≤ 𝔠 := by
  have hle := (lift_mk_le_lift_mk_of_surjective hf).trans (lift_le.mpr h)
  rw [← lift_le.{u, v}, lift_continuum]
  rwa [lift_continuum] at hle

end TopologyByExample.MapConsequences

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.MeasurableExamples
section _Consolidated_003

/-!
# Discrete and indiscrete examples at a measurable cardinal

The equivalences keep existence of a measurable cardinal as an explicit hypothesis.
The topology has no bearing on the size condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample.BelowMeasurable

universe u

/-- A measurable cardinal carries a free countably complete ultrafilter. -/
theorem MeasurableSize.not_below {A : Type u} (h : MeasurableSize A) : ¬BelowMeasurable A := by
  obtain ⟨ha, v, hv, hi⟩ := h
  intro hA
  have hc : CountableInterFilter (v : Filter A) := by
    constructor
    intro S hS hmem
    rw [sInter_eq_iInter]
    exact hi S (lt_of_le_of_lt (le_aleph0_iff_set_countable.mpr hS) ha)
      Subtype.val (fun i ↦ hmem i i.property)
  obtain ⟨x, hx⟩ := hA.out v hc
  exact hv x hx

/-- An arbitrary counterexample contains a subset of measurable cardinality. -/
theorem exists_not_below_iff :
    (∃ A : Type u, ¬BelowMeasurable A) ↔ ∃ A : Type u, MeasurableSize A := by
  constructor
  · rintro ⟨A, hA⟩
    rw [iff_no_measurable_subset] at hA
    push Not at hA
    obtain ⟨s, hs⟩ := hA
    exact ⟨s, hs⟩
  · exact fun ⟨A, hA⟩ ↦ ⟨A, hA.not_below⟩

/-- Discrete spaces suffice to witness failure of the cardinal bound. -/
theorem exists_discrete_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), DiscreteTopology X ∧ ¬BelowMeasurable X) ↔
      ∃ A : Type u, MeasurableSize A := by
  constructor
  · exact fun ⟨X, _, _, h⟩ ↦ exists_not_below_iff.mp ⟨X, h⟩
  · rintro ⟨X, h⟩
    let : TopologicalSpace X := ⊥
    exact ⟨X, ⊥, ⟨rfl⟩, h.not_below⟩

/-- Indiscrete spaces also suffice to witness failure of the cardinal bound. -/
theorem exists_indiscrete_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), IndiscreteTopology X ∧ ¬BelowMeasurable X) ↔
      ∃ A : Type u, MeasurableSize A := by
  constructor
  · exact fun ⟨X, _, _, h⟩ ↦ exists_not_below_iff.mp ⟨X, h⟩
  · rintro ⟨X, h⟩
    let : TopologicalSpace X := ⊤
    exact ⟨X, ⊤, ⟨rfl⟩, h.not_below⟩

end TopologyByExample.BelowMeasurable

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.MiscMorePol
section _Consolidated_004

/-!
# Perfect normality of Pol’s space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace Pol

private theorem sigma_clopen {U : Set Space} (ho : IsOpen U) :
    ∃ B : ℕ → Set Space, (∀ n, IsClopen (B n)) ∧ U = ⋃ n, B n := by
  choose G hg hc using countable_cells (fun x _ ↦ x ∈ U)
  let k (n : ℕ) := n.unpair.1
  let j (n : ℕ) := n.unpair.2
  let B (n : ℕ) := {x | x ∈ G (k n) (pre (k n) x) (j n)}
  have hB (n : ℕ) : IsClopen (B n) := by
    have hopen (F : (Fin (k n) → Level) → Set Space) (hF : ∀ p, IsOpen (F p)) :
        IsOpen {x | x ∈ F (pre (k n) x)} := by
      apply isOpen_iff_forall_mem_open.mpr
      intro x hx
      refine ⟨{y | pre (k n) y = pre (k n) x} ∩ F (pre (k n) x),
        fun y hy ↦ ?_, (pre_clopen _ _).isOpen.inter (hF _), rfl, hx⟩
      change y ∈ F (pre (k n) y)
      rw [show pre (k n) y = pre (k n) x from hy.1]
      exact hy.2
    exact ⟨isOpen_compl_iff.mp (hopen (fun p ↦ (G _ p (j n))ᶜ)
      fun p ↦ (hg _ _ _).1.isClosed.isOpen_compl),
      hopen (fun p ↦ G _ p (j n)) fun p ↦ (hg _ _ _).1.isOpen⟩
  refine ⟨B, hB, Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun n x hx ↦ ?_)⟩
  · obtain ⟨l, a, ha, hsub⟩ := local_basis ho hx
    obtain ⟨i, hi⟩ := hc l (pre l x) a (fun _ hy _ _ ↦ hsub hy)
      x ⟨ha, fun _ ↦ rfl⟩
    have he := congrArg (fun a : ℕ × ℕ ↦ x ∈ G a.1 (pre a.1 x) a.2) (Nat.unpair_pair l i)
    exact mem_iUnion.mpr ⟨Nat.pair l i, he.mpr hi⟩
  · exact (hg (k n) (pre (k n) x) (j n)).2 x hx x hx

/-- Every open set is a countable union of clopens. -/
theorem perfectlyNormalT1 : PerfectlyNormalSpace Space ∧ T1Space Space := by
  let _ := strongCollectionwise
  let _ := collectionwise_of_strongCollectionwise (X := Space)
  refine ⟨{ closed_gdelta := ?_ }, ⟨fun x ↦ ?_⟩⟩
  · intro F hF
    obtain ⟨B, hB, he⟩ := sigma_clopen hF.isOpen_compl
    rw [← compl_compl F, he, compl_iUnion]
    exact IsGδ.iInter fun n ↦ (hB n).isClosed.isOpen_compl.isGδ
  · have he : ({x} : Set Space) = ⋂ k : ℕ, {y | pre k y = pre k x} := by
      ext y
      refine ⟨fun h ↦ mem_iInter.mpr fun _ ↦ congrArg _ (show y = x from h), fun h ↦ ?_⟩
      have eq : y.coord = x.coord :=
        funext fun n ↦ congrFun (mem_iInter.mp h (n+1)) ⟨n, Nat.lt_succ_self _⟩
      cases x
      cases y
      cases eq
      rfl
    rw [he]
    exact isClosed_iInter fun k ↦ (pre_clopen _ _).isClosed

end Pol

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MiscMoreSub
section _Consolidated_005

/-!
# Separating functions and countable dense subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

private theorem submetrizable_of_map {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [MetrizableSpace Y] {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) :
    SubmetrizableSpace X := by
  refine ⟨_, continuous_iff_le_induced.mp hf, ?_⟩
  let : TopologicalSpace X := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

namespace KatetovSubspace

/-- The ultrafilter limit of the rational enumeration separates the chosen points. -/
theorem submetrizable : SubmetrizableSpace (KatetovSubspace (hyperfilter ℕ)) := by
  let v := hyperfilter ℕ
  have choice (x : KatetovSubspace v) : ∃ r : ℝ,
      (∃ k, x.val = pure k ∧ r = rat k) ∨ (Irrational r ∧ x.val = point v r) := by
    rcases x.property with ⟨k, hk⟩ | ⟨r, hr, he⟩
    · exact ⟨_, Or.inl ⟨k, hk.symm, rfl⟩⟩
    · exact ⟨r, Or.inr ⟨hr, he.symm⟩⟩
  choose f hf using choice
  have tend (x : KatetovSubspace v) : Tendsto (fun k ↦ (rat k : ℝ)) x.val (𝓝 (f x)) := by
    rcases hf x with ⟨k, hk, he⟩ | ⟨_, he⟩
    · rw [hk, he]
      exact tendsto_pure_nhds _ _
    · rw [he]
      exact fun _ h ↦ setOf_mem_point hyperfilter_le_cofinite h
  apply submetrizable_of_map (f := f)
  · refine continuous_iff_continuousAt.mpr fun x s hs ↦ ?_
    obtain ⟨u, hu, huc, hus⟩ := exists_mem_nhds_isClosed_subset hs
    change f ⁻¹' s ∈ 𝓝 x
    filter_upwards [mem_map.mp (continuous_subtypeVal.continuousAt
      ((ultrafilter_isOpen_basic {k | (rat k : ℝ) ∈ u}).mem_nhds (tend x hu)))] with y hy
    exact hus (huc.mem_of_tendsto (tend y) hy)
  · intro x y h
    apply Subtype.ext
    rcases hf x with ⟨k, hk, ek⟩ | ⟨hx, ex⟩ <;> rcases hf y with ⟨l, hl, el⟩ | ⟨hy, ey⟩
    · have e : k = l := rat.injective (Rat.cast_injective (ek.symm.trans (h.trans el)))
      rw [hk, hl, e]
    · exact (hy.ne_rat _ (h.symm.trans ek)).elim
    · exact (hx.ne_rat _ (h.trans el)).elim
    · rw [ex, ey, h]

end KatetovSubspace

namespace DeletedRadius

/-- In each ordinary basic open set sample points coinitial in horizontal coordinate. -/
theorem hereditarilySeparable : HereditarilySeparableSpace DeletedRadius := by
  refine ⟨fun s ↦ ?_⟩
  let g (p : s) := toPlane p.val
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis (ℝ × ℝ)
  have pick (u : Set (ℝ × ℝ)) : ∃ t : Set s, t.Countable ∧
      ∀ x : s, g x ∈ u → ∃ y ∈ t, g y ∈ u ∧ (g y).1 ≤ (g x).1 := by
    let R := (fun x ↦ (g x).1) '' (g ⁻¹' u)
    obtain ⟨A, ha, hA⟩ := RightOrderTopologies.countableCoinitial_of_embeds
      (X := R) ⟨Subtype.val, fun _ _ h ↦ h⟩
    have rep (r : R) : ∃ y : s, g y ∈ u ∧ (g y).1 = r := r.property
    choose y hy hey using rep
    refine ⟨y '' A, ha.image y, fun x hx ↦ ?_⟩
    obtain ⟨r, hr, hle⟩ := hA ⟨_, x, hx, rfl⟩
    exact ⟨y r, mem_image_of_mem _ hr, hy r, (hey r).le.trans hle⟩
  choose t ht h using pick
  refine ⟨⋃ u ∈ B, t u, hc.biUnion (fun u _ ↦ ht u), fun x ↦ ?_⟩
  rw [mem_closure_iff]
  intro U hU hx
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨r, hr, hsub⟩ := hv x.val hx
  obtain ⟨u, hu, hxu, hud⟩ := hb.exists_subset_of_mem_open
    (DeletedDiscPlane.mem_disc_self (g x) hr) (DeletedDiscPlane.isOpen_disc _ _)
  obtain ⟨y, hy, hyu, hle⟩ := h u x hxu
  refine ⟨y, hsub ⟨g y, ⟨hud hyu, fun hh ↦ ?_⟩, rfl⟩, mem_biUnion hu hy⟩
  exact (sub_nonpos.mpr hle).not_gt hh.2

end DeletedRadius

namespace BingExampleG

private theorem miss_cut {x : Michael} (hx : x.val.support.Finite) :
    ∃ q : ℚ, Iio (q : ℝ) ∉ x.val.support ∧ Ici (q : ℝ) ∉ x.val.support := by
  have h₁ := hx.preimage (f := fun q : ℚ ↦ Iio (q : ℝ))
    (fun _ _ _ _ h ↦ Rat.cast_injective (Iio_injective h))
  have h₂ := hx.preimage (f := fun q : ℚ ↦ Ici (q : ℝ))
    (fun _ _ _ _ h ↦ Rat.cast_injective (Ici_injective h))
  obtain ⟨q, hq⟩ := (h₁.union h₂).exists_notMem
  exact ⟨q, not_or.mp hq⟩

/-- Each rational cut either separates principal points or records an isolated
point that rejects both sides. -/
theorem michael_submetrizable : SubmetrizableSpace Michael := by
  classical
  let code (x : Michael) (q : ℚ) : Bool ⊕ Michael :=
    if Iio (q : ℝ) ∈ x.val.support then Sum.inl true
    else if Ici (q : ℝ) ∈ x.val.support then Sum.inl false else Sum.inr x
  let f (x : Michael) (q : ℚ) := WithTopology.toTopology ⊥ (code x q)
  apply submetrizable_of_map (f := f)
  · refine continuous_pi fun q ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hp : x.val ∈ range point
    · have hm : cyl x.val {Iio (q : ℝ), Ici (q : ℝ)} ∈ 𝓝 x.val :=
        (isClopen_cyl _ _).2.mem_nhds (mem_cyl_self _ _)
      apply (continuousAt_const (y := f x q)).congr_of_eventuallyEq
      filter_upwards [mem_map.mp (continuous_subtypeVal.continuousAt hm)] with y hy
      have h₁ := hy (Iio (q : ℝ)) (by simp)
      have h₂ := hy (Ici (q : ℝ)) (by simp)
      have h₃ : Iio (q : ℝ) ∈ x.val.support ∨ Ici (q : ℝ) ∈ x.val.support := by
        obtain ⟨r, hr⟩ := hp
        rw [← hr]
        exact lt_or_ge r _
      rcases h₃ with h | h
      · simp [f, code, h, h₁.mpr h]
      · simp [f, code, h, h₁, h₂.mpr h]
    · have hm := (isOpen_singleton_of_not_principal hp).mem_nhds (mem_singleton x.val)
      apply (continuousAt_const (y := f x q)).congr_of_eventuallyEq
      filter_upwards [mem_map.mp (continuous_subtypeVal.continuousAt hm)] with y hy
      rw [show y = x from Subtype.ext hy]
  · have separate {x y : Michael} (h : f x = f y) (hx : x.val.support.Finite) : x = y := by
      obtain ⟨q, h₁, h₂⟩ := miss_cut hx
      have he : code x q = code y q := congrArg WithTopology.ofTopology (congrFun h q)
      simp only [code, ite_eq_right h₁, ite_eq_right h₂] at he
      split_ifs at he
      simp_all only [Sum.inr.injEq]
    intro x y h
    rcases x.property with ⟨a, ha⟩ | hx
    · rcases y.property with ⟨b, hb⟩ | hy
      · have cuts (q : ℚ) : a < q ↔ b < q := by
          have he : code x q = code y q := congrArg WithTopology.ofTopology (congrFun h q)
          simp only [code, ← ha, ← hb, point, mem_ofPred_eq, mem_Iio, mem_Ici] at he
          split_ifs at he <;> simp_all only [reduceCtorEq, Sum.inl.injEq]
        have eq : a = b := by
          rcases lt_trichotomy a b with h | h | h
          · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
            exact (hq'.not_gt ((cuts q).mp hq)).elim
          · exact h
          · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
            exact (hq'.not_gt ((cuts q).mpr hq)).elim
        exact Subtype.ext (ha.symm.trans ((congrArg point eq).trans hb))
      · exact (separate h.symm hy).symm
    · exact separate h hx

end BingExampleG

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.MonotoneCover
section _Consolidated_006

/-!
# Countable metacompactness from monotone normality

We adapt the iterated-neighbourhood argument of M. E. Rudin, *Dowker spaces*,
Handbook of Set-Theoretic Topology, chapter 17, Theorem 2.3. The sequences here
need only have rank greater than their index. No mutual incidence requirements
are imposed on their terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MonotonicallyNormalSpace

variable {X : Type*}

private theorem bounded (r : X → ℕ) (V : X → ℕ → Set X) (hv : ∀ x, Antitone (V x))
    [LinearOrder (ℕ → X)] [WellFoundedLT (ℕ → X)]
    (A : X → Set (ℕ → X)) (ha : ∀ x q, q ∈ A x ↔
      (∀ j, j < r (q j)) ∧ ∀ j, r x < r (q j) → x ∈ V (q j) (r (q j) - r x))
    (W : X → Set X) (hw : ∀ x, W x ⊆ V x (r x))
    (avoid : ∀ x q, q ∈ A x → (∀ p ∈ A x, q ≤ p) →
      ∀ j, j < r x → r (q j) < r x → Disjoint (W x) (V (q j) 1))
    (step : ∀ x y z n, r y < r z → x ∈ W y → x ∈ V z (n + 1) → y ∈ V z n)
    (C : Set X) (hc : ∀ x ∈ C, ∀ y ∈ C, r x < r y → x ∈ W y) :
    ∃ n, ∀ x ∈ C, r x ≤ n := by
  by_contra! hn
  choose q hq hr using hn
  let P := {p : ℕ → X | ∃ x ∈ C, p ∈ A x}
  have hp : P.Nonempty := by
    refine ⟨q, q 0, hq 0, (ha _ _).mpr ⟨hr, fun j h ↦ ?_⟩⟩
    exact hv _ (Nat.sub_le _ _) (hw _ (hc _ (hq 0) _ (hq j) h))
  let p := wellFounded_lt.min P hp
  obtain ⟨x, hx, hpx⟩ := (show ∃ x ∈ C, p ∈ A x from wellFounded_lt.min_mem P hp)
  obtain ⟨hp', below⟩ := (ha x p).mp hpx
  let j := r x
  let y := q (r (p j))
  have hy : y ∈ C := hq _
  have hxy : r x < r y := (hp' j).trans (hr _)
  have hpy : p ∈ A y := by
    refine (ha _ _).mpr ⟨hp', fun i hi ↦ ?_⟩
    have e : r (p i) - r x = (r (p i) - r x - 1) + 1 := by omega
    have hx' := below i (hxy.trans hi)
    rw [e] at hx'
    exact hv _ (by omega) (step x y _ _ hi (hc _ hx _ hy hxy) hx')
  have hmin (t) (ht : t ∈ A y) : p ≤ t :=
    le_of_not_gt (wellFounded_lt.not_lt_min P ⟨y, hy, ht⟩)
  have h := avoid y p hpy hmin j hxy (hr _)
  have hj : r x < r (p j) := hp' j
  exact disjoint_left.mp h (hc x hx y hy hxy) (hv _ (by omega) (below j hj))

variable [TopologicalSpace X]

/-- Every increasing sequence of open sets covering a monotonically normal space
admits a closed shrinking. -/
theorem closed_shrinking [MonotonicallyNormalSpace X]
    (G : ℕ → Set X) (hg : Monotone G) (ho : ∀ n, IsOpen (G n)) (hc : ⋃ n, G n = univ) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ := by
  classical
  obtain ⟨H, hH, cross⟩ := operator (X := X)
  have shrink (x U) (hu : IsOpen U) (hx : x ∈ U) : closure (H x U) ⊆ U := by
    intro y hy
    by_contra hn
    have hne : y ∈ ({x} : Set X)ᶜ := fun e ↦ hn (e.symm ▸ hx)
    have hv := hH y _ isClosed_singleton.isOpen_compl hne
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy _ hv.1 hv.2
    exact (cross x _ hu hx y _ isClosed_singleton.isOpen_compl hne
      ⟨z, hz', hz⟩).elim (fun h ↦ h rfl) hn
  have all (x : X) : ∃ n, x ∈ G n := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  let r (x) := Nat.find (all x)
  have hr (x) : x ∈ G (r x) := Nat.find_spec (all x)
  have low (x y) (h : r x < r y) : y ∉ G (r x) := fun he ↦ h.not_ge (Nat.find_min' (all y) he)
  let V (x : X) (n : ℕ) := (H x)^[n] (G (r x))
  have next (x n) : V x (n + 1) = H x (V x n) := Function.iterate_succ_apply' _ _ _
  have hv (x n) : IsOpen (V x n) ∧ x ∈ V x n := by
    induction n with
    | zero => exact ⟨ho _, hr _⟩
    | succ n ih =>
      rw [next]
      exact hH x _ ih.1 ih.2
  have dec (x) : Antitone (V x) := by
    apply antitone_nat_of_succ_le
    intro n
    rw [next]
    exact subset_closure.trans (shrink x _ (hv x n).1 (hv x n).2)
  let : LinearOrder (ℕ → X) := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT (ℕ → X) := IsWellOrder.wf (r := WellOrderingRel)
  let A (x : X) := {p : ℕ → X | (∀ j, j < r (p j)) ∧
    ∀ j, r x < r (p j) → x ∈ V (p j) (r (p j) - r x)}
  have remove (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ V x (r x) ∧
      ∀ q ∈ A x, (∀ p ∈ A x, q ≤ p) →
        ∀ j, j < r x → r (q j) < r x → Disjoint U (V (q j) 1) := by
    by_cases h : (A x).Nonempty
    · let p := wellFounded_lt.min (A x) h
      let J := {j ∈ Iio (r x) | r (p j) < r x}
      let B := ⋃ j ∈ J, closure (V (p j) 1)
      have hb : IsClosed B := ((finite_Iio (r x)).subset
        (show J ⊆ Iio (r x) from fun _ hj ↦ hj.1)).isClosed_biUnion fun _ _ ↦ isClosed_closure
      refine ⟨V x (r x) \ B, (hv _ _).1.sdiff hb, ⟨(hv _ _).2, ?_⟩, sdiff_subset, ?_⟩
      · intro hx
        obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hx
        exact low _ _ hj.2 (shrink (p j) _ (ho _) (hr _) hx)
      intro q hq hm j hj hrj
      have e : q = p := le_antisymm (hm _ (wellFounded_lt.min_mem _ h))
        (le_of_not_gt (wellFounded_lt.not_lt_min _ hq))
      subst q
      exact disjoint_left.mpr fun _ hz hz' ↦
        hz.2 (mem_iUnion₂.mpr ⟨j, ⟨hj, hrj⟩, subset_closure hz'⟩)
    exact ⟨_, (hv x (r x)).1, (hv x (r x)).2, subset_rfl, fun q hq ↦ (h ⟨q, hq⟩).elim⟩
  choose U huo hum hus sep using remove
  let W (x) := H x (U x)
  have hw (x) : IsOpen (W x) ∧ x ∈ W x := hH _ _ (huo _) (hum _)
  have sub (x) : W x ⊆ U x := subset_closure.trans (shrink x _ (huo _) (hum _))
  have below (x) : U x ⊆ G (r x) := (hus x).trans (dec x (Nat.zero_le _))
  let O (x) := H x (W x)
  have hop (x) : IsOpen (O x) ∧ x ∈ O x := hH _ _ (hw _).1 (hw _).2
  have bound (z : X) : ∃ n, ∀ x : X, z ∈ O x → r x ≤ n := by
    refine bounded r V dec A (fun _ _ ↦ Iff.rfl) W (fun x ↦ (sub x).trans (hus x))
      (fun x q hq hm j hj hrj ↦ (sep x q hq hm j hj hrj).mono_left (sub x)) ?_
      {x | z ∈ O x} ?_
    · intro x y w n h hy hw'
      rw [next] at hw'
      exact (cross y _ (huo _) (hum _) w _ (hv w n).1 (hv w n).2 ⟨x, hy, hw'⟩).resolve_right
        fun he ↦ low y w h (below _ he)
    intro x hx y hy h
    exact (cross x _ (hw x).1 (hw x).2 y _ (hw y).1 (hw y).2 ⟨z, hx, hy⟩).resolve_right
      fun he ↦ low x y h (below _ (sub _ he))
  let C (n : ℕ) := (⋃ x, ⋃ (_ : n < r x), O x)ᶜ
  refine ⟨C, fun n ↦ (isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ (hop x).1).isClosed_compl,
    fun n x hx ↦ ?_, eq_univ_of_forall fun z ↦ ?_⟩
  · exact hg (le_of_not_gt fun h ↦ hx (mem_iUnion₂.mpr ⟨x, h, (hop x).2⟩)) (hr x)
  obtain ⟨n, hn⟩ := bound z
  refine mem_iUnion.mpr ⟨n, fun h ↦ ?_⟩
  obtain ⟨x, hx, hz⟩ := mem_iUnion₂.mp h
  exact hx.not_ge (hn x hz)

/-- Every monotonically normal space is countably metacompact. -/
theorem countablyMetacompact [MonotonicallyNormalSpace X] : CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_exists_closed_shrinking closed_shrinking

end TopologyByExample.MonotonicallyNormalSpace

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.NetworkKernels
section _Consolidated_007

/-!
# Networks in CW-complexes and discrete kernels

The weak topology makes a family of compact sets in distinct open cells
locally finite. This lets us combine countable networks on all cells.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A closed point in the presence of a focal point is itself focal. -/
theorem VanDouwenDSpace.of_focal_closed [HasFocalPoint X] [HasClosedPoint X] :
    VanDouwenDSpace X := by
  obtain ⟨p, hp⟩ := HasFocalPoint.out (X := X)
  obtain ⟨q, hq⟩ := HasClosedPoint.exists_isClosed (X := X)
  have he : p = q := by simpa [hq.closure_eq] using specializes_iff_mem_closure.mp (hp q)
  subst p
  intro N hn
  refine ⟨{q}, hq, subsingleton_singleton.isDiscrete, eq_univ_of_forall fun x ↦ ?_⟩
  exact mem_iUnion₂.mpr ⟨q, rfl, specializes_iff_forall_open.mp (hp x) _ (hn q).2 (hn q).1⟩

namespace CWComplexes

private abbrev cellSet [cw : Topology.CWComplex (univ : Set X)] (c : Σ n, cw.cell n) : Set X :=
  Topology.RelCWComplex.openCell (C := (univ : Set X)) (D := ∅) c.1 c.2

private theorem cell_network [cw : Topology.CWComplex (univ : Set X)] (c : Σ n, cw.cell n) :
    ∃ K : ℕ → Set X, (∀ k, K k ⊆ cellSet c ∧ IsCompact (K k)) ∧
      ∀ x ∈ cellSet c, ∀ U : Set X, IsOpen U → x ∈ U → ∃ k, x ∈ K k ∧ K k ⊆ U := by
  classical
  let g := cw.map c.1 c.2
  let D := Metric.ball (0 : Fin c.1 → ℝ) 1
  have hc : ContinuousOn g D := (cw.continuousOn _ _).mono Metric.ball_subset_closedBall
  obtain ⟨B, hb⟩ := exists_seq_basis (Fin c.1 → ℝ)
  let K (k : ℕ) := if closure (B k) ⊆ D ∧ IsCompact (closure (B k)) then
    g '' closure (B k) else ∅
  refine ⟨K, fun k ↦ ?_, ?_⟩
  · unfold K
    split
    · rename_i h
      exact ⟨image_mono h.1, h.2.image_of_continuousOn (hc.mono h.1)⟩
    exact ⟨empty_subset _, isCompact_empty⟩
  rintro _ ⟨x, hx, rfl⟩ U hu hxu
  have ho := hc.isOpen_inter_preimage Metric.isOpen_ball hu
  obtain ⟨V, hv, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds _ _
    (ho.mem_nhds (show x ∈ _ from ⟨hx, hxu⟩))
  obtain ⟨_, ⟨k, rfl⟩, hxb, hbv⟩ := hb.mem_nhds_iff.mp hv
  have ht := closure_minimal hbv hk.isClosed
  have hd := ht.trans (hs.trans inter_subset_left)
  have hcl := hk.of_isClosed_subset isClosed_closure ht
  refine ⟨k, ?_⟩
  simp only [K, hd, hcl, and_self, ↓reduceIte]
  exact ⟨mem_image_of_mem _ (subset_closure hxb), image_subset_iff.mpr
    (ht.trans (hs.trans inter_subset_right))⟩

private theorem cell_family [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    (K : (Σ n, cw.cell n) → Set X) (hs : ∀ c, K c ⊆ cellSet c)
    (hc : ∀ c, IsCompact (K c)) : LocallyFinite K := by
  have hdisj {a b : Σ n, cw.cell n} {x} (ha : x ∈ K a) (hb : x ∈ cellSet b) : a = b := by
    by_contra hne
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ a) (mem_univ b) hne) (hs a ha) hb
  intro x
  let S := ⋃ c : {c // x ∉ K c}, K c
  have hclosed : IsClosed S := by
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun n _ i ↦ Or.inl ?_
    let c : Σ n, cw.cell n := ⟨n, i⟩
    change IsClosed (S ∩ cellSet c)
    by_cases hx : x ∈ K c
    · have he : S ∩ cellSet c = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro y ⟨hy, hy'⟩
        obtain ⟨d, hd⟩ := mem_iUnion.mp hy
        exact d.property ((hdisj hd hy').symm ▸ hx)
      rw [he]
      exact isClosed_empty
    have he : S ∩ cellSet c = K c := by
      ext y
      constructor
      · rintro ⟨hy, hy'⟩
        obtain ⟨d, hd⟩ := mem_iUnion.mp hy
        exact hdisj hd hy' ▸ hd
      exact fun hy ↦ ⟨mem_iUnion.mpr ⟨⟨c, hx⟩, hy⟩, hs _ hy⟩
    rw [he]
    exact (hc c).isClosed
  have hx : x ∉ S := fun h ↦ by
    obtain ⟨d, hd⟩ := mem_iUnion.mp h
    exact d.property hd
  refine ⟨Sᶜ, hclosed.isOpen_compl.mem_nhds hx, Subsingleton.finite ?_⟩
  have hmem (c) (h : (K c ∩ Sᶜ).Nonempty) : x ∈ K c := by
    obtain ⟨y, hy, hy'⟩ := h
    exact by_contra fun he ↦ hy' (mem_iUnion.mpr ⟨⟨c, he⟩, hy⟩)
  exact fun a ha b hb ↦ hdisj (hmem a ha) (hs b (hmem b hb))

/-- Compact networks in the open cells form countably many locally finite families. -/
theorem sigmaLocallyFiniteNetwork [h : CWComplexSpace X] : SigmaLocallyFiniteNetwork X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  choose K hk hn using cell_network (X := X)
  refine ⟨fun k ↦ range (fun c ↦ K c k), ?_, fun k ↦
    (cell_family _ (fun c ↦ (hk c k).1) (fun c ↦ (hk c k).2)).on_range⟩
  intro x U hu hx
  have hcov : (⋃ c : Σ n, cw.cell n, cellSet c) = univ := by
    rw [iUnion_sigma]
    exact Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  obtain ⟨c, hc⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
  obtain ⟨k, hm⟩ := hn c x hc U hu hx
  exact ⟨K c k, mem_iUnion.mpr ⟨k, mem_range_self c⟩, hm⟩

end CWComplexes

namespace NyikosDowker

open OrdinalCombinatorics

variable (h : Diamond)

/-- Countable open stages are neighbourhoods of their points. -/
theorem locallyCountable : LocallyCountableSpace (Space h) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hc, ho, hx⟩ := physical_exists_countable_open_nhds
    (diamondEnumeration h) (diamondLadders h) x
  exact ⟨U, ho.mem_nhds hx, hc⟩

/-- The ladder closure argument supplies separability in every subspace. -/
theorem hereditarilySeparable : HereditarilySeparableSpace (Space h) :=
  ⟨physical_separableSpace_subspace (diamondEnumeration h) (diamondLadders h)⟩

end NyikosDowker

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.OscillatoryGraphTopology
section _Consolidated_008

/-!
# Connected graphs with countably many discontinuities

A function on the real line that is continuous outside a countable set has a
Gδ graph. If every graph point is approached by graph points from both
horizontal directions, its graph over every open interval is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OscillatoryGraph

/-- A function continuous off an enumerated countable set has a Gδ graph. -/
theorem isGδ_graph_of_countable_discontinuities (f : ℝ → ℝ) (q : ℕ → ℝ)
    (hf : ∀ x, (∀ n, x ≠ q n) → ContinuousAt f x) : IsGδ (univ.graphOn f) := by
  let G := univ.graphOn f
  have he : G = closure G ∩ ⋂ n, ({p : ℝ × ℝ | p.1 ≠ q n} ∪
      {p : ℝ × ℝ | p.2 = f (q n)}) := by
    ext p
    constructor
    · intro hp
      refine ⟨subset_closure hp, mem_iInter.mpr fun n ↦ ?_⟩
      by_cases hn : p.1 = q n
      · exact Or.inr (by simpa [hn] using (mem_graphOn.mp hp).2.symm)
      · exact Or.inl hn
    · rintro ⟨hp, hq⟩
      have hval : f p.1 = p.2 := by
        by_cases hx : ∃ n, p.1 = q n
        · obtain ⟨n, hn⟩ := hx
          rcases mem_iInter.mp hq n with hne | heq
          · exact (hne hn).elim
          · simpa [hn] using heq.symm
        · have hc : ContinuousAt (fun z : ℝ × ℝ ↦ f z.1 - z.2) p :=
            ((hf p.1 (not_exists.mp hx)).comp continuous_fst.continuousAt).sub
              continuous_snd.continuousAt
          apply sub_eq_zero.mp
          exact hc.continuousWithinAt.eq_const_of_mem_closure hp (fun z hz ↦ by
            have hz' : f z.1 = z.2 := (mem_graphOn.mp hz).2
            exact sub_eq_zero.mpr hz')
      exact mem_graphOn.mpr ⟨mem_univ _, hval⟩
  change IsGδ G
  rw [he]
  refine isClosed_closure.isGδ.inter (IsGδ.iInter fun n ↦ ?_)
  have ho : IsOpen {p : ℝ × ℝ | p.1 ≠ q n} :=
    (isClosed_eq continuous_fst continuous_const).isOpen_compl
  exact ho.isGδ.union (isClosed_eq continuous_snd continuous_const).isGδ

private theorem not_isolated_mixed_point {f : ℝ → ℝ} {s : Set ℝ}
    {A B : Set (ℝ × ℝ)} (hB : IsClosed B)
    (hcover : s.graphOn f ⊆ A ∪ B)
    {t : ℝ} (htB : (t, f t) ∉ B)
    (htQ : t ∈ closure {x : ℝ | x ∈ s ∧ (x, f x) ∈ B})
    (hl : ∃ u : ℕ → ℝ, (∀ n, u n < t) ∧ Tendsto u atTop (𝓝 t) ∧
      Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f t)))
    (hr : ∃ u : ℕ → ℝ, (∀ n, t < u n) ∧ Tendsto u atTop (𝓝 t) ∧
      Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f t)))
    {O : Set ℝ} (hO : IsOpen O) (htO : t ∈ O) (hOs : O ⊆ s)
    (hinterface : ∀ x ∈ O,
      x ∈ closure {y : ℝ | y ∈ s ∧ (y, f y) ∈ A} ∩
        closure {y : ℝ | y ∈ s ∧ (y, f y) ∈ B} → x = t) : False := by
  let P := {x : ℝ | x ∈ s ∧ (x, f x) ∈ A}
  let Q := {x : ℝ | x ∈ s ∧ (x, f x) ∈ B}
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (hO.mem_nhds htO)
  obtain ⟨u, huLt, hu, hfu⟩ := hl
  obtain ⟨v, hvGt, hv, hfv⟩ := hr
  have hleft : ∀ᶠ n in atTop, u n ∈ Metric.ball t ε ∧ (u n, f (u n)) ∉ B :=
    (hu.eventually (Metric.ball_mem_nhds _ hε)).and
      ((hu.prodMk_nhds hfu).eventually (hB.isOpen_compl.mem_nhds htB))
  have hright : ∀ᶠ n in atTop, v n ∈ Metric.ball t ε ∧ (v n, f (v n)) ∉ B :=
    (hv.eventually (Metric.ball_mem_nhds _ hε)).and
      ((hv.prodMk_nhds hfv).eventually (hB.isOpen_compl.mem_nhds htB))
  obtain ⟨i, hiBall, hiB⟩ := hleft.exists
  obtain ⟨j, hjBall, hjB⟩ := hright.exists
  have hiP : u i ∈ P := ⟨hOs (hball hiBall),
    (hcover (mem_graphOn.mpr ⟨hOs (hball hiBall), rfl⟩)).resolve_right hiB⟩
  have hjP : v j ∈ P := ⟨hOs (hball hjBall),
    (hcover (mem_graphOn.mpr ⟨hOs (hball hjBall), rfl⟩)).resolve_right hjB⟩
  have hIo : Icc (u i) (v j) ⊆ O := by
    intro x hx
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hiBall hjBall ⊢
    constructor <;> linarith [hx.1, hx.2]
  have hcov : Icc (u i) (v j) ⊆ closure P ∪ closure Q := by
    intro x hx
    have hxs := hOs (hIo hx)
    rcases hcover ⟨x, hxs, rfl⟩ with hxA | hxB
    · exact Or.inl (subset_closure ⟨hxs, hxA⟩)
    · exact Or.inr (subset_closure ⟨hxs, hxB⟩)
  have hfill : Icc (u i) (v j) ⊆ closure P :=
    Conj5ThinSeed.interval_subset_of_closed_cover isClosed_closure isClosed_closure
      (huLt i) (hvGt j) hcov (fun x hx ↦ hinterface x (hIo hx))
      (subset_closure hiP) (subset_closure hjP)
  obtain ⟨x, hxI, hxQ⟩ := mem_closure_iff.mp htQ (Ioo (u i) (v j))
    isOpen_Ioo ⟨huLt i, hvGt j⟩
  have hxt : x = t := hinterface x (hIo ⟨hxI.1.le, hxI.2.le⟩)
    ⟨hfill ⟨hxI.1.le, hxI.2.le⟩, subset_closure hxQ⟩
  exact htB (hxt ▸ hxQ.2)

/-- Bilateral graph approach and countably many discontinuities imply connectedness
of the graph over every open connected part of the real line. -/
theorem isPreconnected_graphOn_of_countable_discontinuities
    (f : ℝ → ℝ) (q : ℕ → ℝ)
    (hf : ∀ x, (∀ n, x ≠ q n) → ContinuousAt f x)
    (hl : ∀ x, ∃ u : ℕ → ℝ, (∀ n, u n < x) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f x)))
    (hr : ∀ x, ∃ u : ℕ → ℝ, (∀ n, x < u n) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f x)))
    {s : Set ℝ} (hso : IsOpen s) (hsc : IsPreconnected s) : IsPreconnected (s.graphOn f) := by
  apply isPreconnected_iff_subset_of_disjoint_closed.mpr
  intro A B hA hB hcover hdisj
  let P := {x : ℝ | x ∈ s ∧ (x, f x) ∈ A}
  let Q := {x : ℝ | x ∈ s ∧ (x, f x) ∈ B}
  let M := s ∩ (closure P ∩ closure Q)
  have hcov : s ⊆ closure P ∪ closure Q := by
    intro x hx
    rcases hcover ⟨x, hx, rfl⟩ with h | h
    · exact Or.inl (subset_closure ⟨hx, h⟩)
    · exact Or.inr (subset_closure ⟨hx, h⟩)
  have hMcount : M ⊆ range q := by
    intro x hx
    by_contra hn
    have hfc := hf x (fun n he ↦ hn ⟨n, he.symm⟩)
    have hc : ContinuousAt (fun y ↦ (y, f y)) x := continuousAt_id.prodMk hfc
    have hxA : (x, f x) ∈ A := by
      exact hA.closure_subset (hc.continuousWithinAt.mem_closure hx.2.1
        (fun y hy ↦ hy.2))
    have hxB : (x, f x) ∈ B := by
      exact hB.closure_subset (hc.continuousWithinAt.mem_closure hx.2.2
        (fun y hy ↦ hy.2))
    have : (x, f x) ∈ s.graphOn f ∩ (A ∩ B) :=
      ⟨mem_graphOn.mpr ⟨hx.1, rfl⟩, hxA, hxB⟩
    simp only [hdisj, mem_empty_iff_false] at this
  have hMempty : M = ∅ := by
    by_contra hne
    have hMg : IsGδ M := hso.isGδ.inter
      (show IsClosed (closure P ∩ closure Q) from isClosed_closure.inter isClosed_closure).isGδ
    let : PolishSpace M := hMg.polishSpace
    obtain ⟨n, O, hO, ⟨t, htM, htO⟩, hlocal⟩ :=
      Conj5ThinSeed.exists_open_localization (ne_empty_iff_nonempty.mp hne)
        (fun n ↦ {q n}) (fun _ ↦ isClosed_singleton) (by simpa using hMcount)
    have htn : t = q n := hlocal ⟨htM, htO⟩
    have hint : ∀ x ∈ O ∩ s, x ∈ closure P ∩ closure Q → x = t := by
      intro x hx hxM
      exact (hlocal ⟨⟨hx.2, hxM⟩, hx.1⟩).trans htn.symm
    have hnt : ¬((t, f t) ∈ A ∧ (t, f t) ∈ B) := by
      intro h
      have : (t, f t) ∈ s.graphOn f ∩ (A ∩ B) :=
        ⟨mem_graphOn.mpr ⟨htM.1, rfl⟩, h⟩
      simp only [hdisj, mem_empty_iff_false] at this
    rcases hcover ⟨t, htM.1, rfl⟩ with htA | htB
    · exact not_isolated_mixed_point hB hcover (fun h ↦ hnt ⟨htA, h⟩)
        htM.2.2 (hl t) (hr t) (hO.inter hso) ⟨htO, htM.1⟩ inter_subset_right hint
    · apply not_isolated_mixed_point hA (A := B) (B := A)
        (fun p hp ↦ (hcover hp).symm) (fun h ↦ hnt ⟨h, htB⟩)
        htM.2.1 (hl t) (hr t) (hO.inter hso) ⟨htO, htM.1⟩ inter_subset_right
        (fun x hx h ↦ hint x hx ⟨h.2, h.1⟩)
  rcases (isPreconnected_iff_subset_of_disjoint_closed.mp hsc) (closure P) (closure Q)
    isClosed_closure isClosed_closure hcov hMempty with hsP | hsQ
  · left
    rintro p ⟨x, hx, rfl⟩
    rcases hcover ⟨x, hx, rfl⟩ with hpA | hpB
    · exact hpA
    · exfalso
      have : x ∈ M := ⟨hx, hsP hx, subset_closure ⟨hx, hpB⟩⟩
      simp only [hMempty, mem_empty_iff_false] at this
  · right
    rintro p ⟨x, hx, rfl⟩
    rcases hcover ⟨x, hx, rfl⟩ with hpA | hpB
    · exfalso
      have : x ∈ M := ⟨hx, subset_closure ⟨hx, hpA⟩, hsQ hx⟩
      simp only [hMempty, mem_empty_iff_false] at this
    · exact hpB

/-- A real function is continuous on the horizontal projection of every compact
subset of its graph. -/
theorem continuousOn_projection_of_isCompact_graph {f : ℝ → ℝ} {K : Set (ℝ × ℝ)}
    (hK : IsCompact K) (hKG : K ⊆ univ.graphOn f) : ContinuousOn f (Prod.fst '' K) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let g : K → Prod.fst '' K := fun x ↦ ⟨x.val.1, ⟨x.val, x.property, rfl⟩⟩
  have hgc : Continuous g := (continuous_fst.comp continuous_subtypeVal).subtype_mk _
  have hgs : Function.Surjective g := by
    rintro ⟨y, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩
  have hgq := IsQuotientMap.of_surjective_continuous hgs hgc
  rw [continuousOn_iff_continuous_domRestrict]
  apply hgq.continuous_iff.mpr
  change Continuous (fun z : K ↦ f z.val.1)
  convert continuous_snd.comp (continuous_subtypeVal (p := fun x ↦ x ∈ K)) using 1
  funext z
  exact (mem_graphOn.mp (hKG z.property)).2

end TopologyByExample.OscillatoryGraph

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.PortBouquet
section _Consolidated_009

/-!
# Replacing a port with a closed subspace

One distinguished port is replaced by a space of attachment points. The other
ports are common to all copies, and projection to the model copy is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.PortBouquet

variable {Y : Type*} {P : Set Y}

/-- The shared ports, with the distinguished point omitted. -/
structure Other (p : P) where
  /-- The port in the model copy. -/
  point : P
  /-- This port is shared by all copies. -/
  ne : point ≠ p

instance (p : P) : TopologicalSpace (Other p) := ⊥
instance (p : P) : DiscreteTopology (Other p) := ⟨rfl⟩

variable (B : Type*) (p : P)

/-- The attachment map on the ports of the copy indexed by `b`. -/
def attach (b : B) (q : P) : B ⊕ Other p := by
  classical
  exact if h : q = p then Sum.inl b else Sum.inr ⟨q, h⟩

/-- The bouquet over `B` obtained by replacing `p` with `B`. -/
abbrev Space := PortAdjunction B (B ⊕ Other p) P (attach B p)

/-- The inclusion of the replacement fibre. -/
def base (b : B) : Space B p := .spine (.inl b)

/-- The point at a shared port. -/
def shared (q : Other p) : Space B p := .spine (.inr q)

/-- A copy of the model space at a point of the base. -/
abbrev copy (b : B) : Y → Space B p := PortAdjunction.copy b

theorem copy_base (b : B) : copy B p b p.val = base B p b := by
  simp [copy, attach, base]

theorem copy_shared (b : B) (q : Other p) :
    copy B p b q.point.val = shared B p q := by simp [copy, attach, shared, q.ne]

/-- Collapse all copies coordinatewise to the model space. -/
def project : Space B p → Y
  | .spine (.inl _) => p.val
  | .spine (.inr q) => q.point.val
  | .bulk _ y => y.val

@[simp] theorem project_copy (b : B) (y : Y) : project B p (copy B p b y) = y := by
  classical
  by_cases h : y ∈ P
  · let q : P := ⟨y, h⟩
    by_cases he : q = p
    · rw [show y = p.val from congrArg Subtype.val he, copy_base]
      rfl
    · rw [show y = (Other.mk q he).point.val from rfl, copy_shared]
      rfl
  · rw [show y = (⟨y, h⟩ : ↥Pᶜ).val from rfl, copy, PortAdjunction.copy_nonport]
    rfl

/-- Each model copy is injected into the bouquet. -/
theorem injective_copy (b : B) : Injective (copy B p b) :=
  (show LeftInverse (project B p) (copy B p b) from project_copy B p b).injective

instance [Nonempty B] : Nonempty (Space B p) := ⟨base B p (Classical.arbitrary B)⟩

instance [Nonempty B] [Nontrivial Y] : Nontrivial (Space B p) :=
  (injective_copy B p (Classical.arbitrary B)).nontrivial

/-- The model copies cover the bouquet. -/
theorem exists_copy [Nonempty B] (x : Space B p) : ∃ b y, copy B p b y = x := by
  cases x with
  | spine z =>
    cases z with
    | inl b => exact ⟨b, _, copy_base B p b⟩
    | inr q => exact ⟨Classical.arbitrary B, _, copy_shared B p _ q⟩
  | bulk b y => exact ⟨b, y.val, PortAdjunction.copy_nonport b y⟩

variable [TopologicalSpace B] [TopologicalSpace Y]

/-- Projection to the model copy is continuous. -/
@[fun_prop] theorem continuous_project : Continuous (project B p) := by
  apply PortAdjunction.continuous_iff.mpr
  constructor
  · exact continuous_sum_dom.mpr ⟨continuous_const, continuous_of_discreteTopology⟩
  · intro b
    simpa only [show project B p ∘ copy B p b = id from funext (project_copy B p b)] using
      (continuous_id : Continuous (id : Y → Y))

/-- The replacement fibre embeds as a closed subspace. -/
theorem isClosedEmbedding_base (hP : ∀ s ⊆ P, IsClosed s) : IsClosedEmbedding (base B p) :=
  (PortAdjunction.isClosedEmbedding_spine hP).comp IsClosedEmbedding.inl

omit [TopologicalSpace B] [TopologicalSpace Y] in
/-- A shared port has a singleton fibre. -/
theorem eq_shared_of_project_eq (q : Other p) {x : Space B p}
    (h : project B p x = q.point.val) : x = shared B p q := by
  cases x with
  | spine z =>
    cases z with
    | inl b => exact False.elim (q.ne (Subtype.ext h.symm))
    | inr r =>
      have hr : r.point = q.point := Subtype.ext h
      cases r
      cases q
      cases hr
      rfl
  | bulk b y =>
    change y.val = q.point.val at h
    exact False.elim (y.property (h ▸ q.point.property))

/-- A fibre outside the ports has the discrete topology. -/
theorem discrete_fiber_nonport (hP : IsClosed P) (y : Y) (hy : y ∉ P) :
    DiscreteTopology ↥(project B p ⁻¹' {y}) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  rintro ⟨x, hx⟩
  change project B p x = y at hx
  cases x with
  | spine z =>
    cases z with
    | inl b => exact False.elim (hy (hx ▸ p.property))
    | inr q => exact False.elim (hy (hx ▸ q.point.property))
  | bulk b v =>
    have hopen := (PortAdjunction.isOpen_range_bulk (attach := attach B p) hP b).preimage
      (continuous_subtypeVal (p := fun w : Space B p ↦ w ∈ project B p ⁻¹' {y}))
    convert hopen using 1
    ext w
    constructor
    · rintro rfl
      exact ⟨v, rfl⟩
    · rintro ⟨u, hu⟩
      apply Subtype.ext
      rw [← hu]
      have huv : u = v := Subtype.ext <| calc
        u.val = project B p w.val := congrArg (project B p) hu
        _ = y := w.property
        _ = v.val := hx.symm
      rw [huv]

/-- Replacing a port by a totally disconnected space gives a projection with
totally disconnected fibres. -/
theorem isTotallyDisconnected_fiber [TotallyDisconnectedSpace B] (hP : ∀ s ⊆ P, IsClosed s)
    (y : Y) : IsTotallyDisconnected (project B p ⁻¹' {y}) := by
  by_cases hy : y ∈ P
  · by_cases he : (⟨y, hy⟩ : P) = p
    · have hsub : project B p ⁻¹' {y} ⊆ range (base B p) := by
        rintro x (hx : project B p x = y)
        cases x with
        | spine z =>
          cases z with
          | inl b => exact ⟨b, rfl⟩
          | inr q => exact False.elim (q.ne ((Subtype.ext hx).trans he))
        | bulk b v =>
          change v.val = y at hx
          exact False.elim (v.property (hx ▸ hy))
      exact fun s hs ↦ ((isClosedEmbedding_base B p hP).isEmbedding.isTotallyDisconnected_range.mpr
        inferInstance) s (hs.trans hsub)
    · let q := Other.mk ⟨y, hy⟩ he
      intro s hs _ a ha b hb
      exact (eq_shared_of_project_eq B p q (hs ha)).trans
        (eq_shared_of_project_eq B p q (hs hb)).symm
  · let := discrete_fiber_nonport B p (hP P Subset.rfl) y hy
    exact totallyDisconnectedSpace_subtype_iff.mp inferInstance

/-- Finite punctures are preconnected whenever they are preconnected in the model copy. -/
theorem isPreconnected_compl_finite [Nonempty B] (hinf : P.Infinite)
    (hc : ∀ f : Set Y, f.Finite → IsPreconnected fᶜ)
    (F : Set (Space B p)) (hF : F.Finite) : IsPreconnected Fᶜ := by
  let C (b : B) := copy B p b '' (copy B p b ⁻¹' F)ᶜ
  have hcov : (⋃ b, C b) = Fᶜ := by
    ext x
    constructor
    · rintro ⟨_, ⟨b, rfl⟩, y, hy, rfl⟩
      exact hy
    · intro hx
      obtain ⟨b, y, rfl⟩ := exists_copy B p x
      exact mem_iUnion.mpr ⟨b, y, hx, rfl⟩
  rw [← hcov]
  apply isPreconnected_iUnion
  · obtain ⟨y, hy, hn⟩ := hinf.exists_notMem_finite ((hF.image (project B p)).insert p.val)
    let q : Other p := ⟨⟨y, hy⟩, fun he ↦ hn (Or.inl (congrArg Subtype.val he))⟩
    refine ⟨shared B p q, mem_iInter.mpr fun b ↦ ⟨y, ?_, copy_shared B p b q⟩⟩
    intro hf
    exact hn (Or.inr ⟨_, hf, project_copy B p b y⟩)
  · intro b
    exact (hc _ (hF.preimage (injective_copy B p b).injOn)).image _
      (PortAdjunction.continuous_copy b).continuousOn

/-- An intersecting core away from the distinguished point transfers biconnectedness;
finite punctures of the bouquet rule out dispersion points. -/
theorem biconnected_no_dispersion [Nonempty B] [TotallyDisconnectedSpace B]
    (hP : ∀ s ⊆ P, IsClosed s) (hinf : P.Infinite)
    (hc : ∀ f : Set Y, f.Finite → IsPreconnected fᶜ)
    (hi : ∀ A D : Set Y, IsPreconnected A → IsPreconnected D →
      ¬A.Subsingleton → ¬D.Subsingleton → (A ∩ D ∩ (P \ {p.val})).Nonempty) :
    BiconnectedSpace (Space B p) ∧ ¬HasDispersionPoint (Space B p) := by
  have hconn := isPreconnected_compl_finite B p hinf hc
  let : PreconnectedSpace (Space B p) := ⟨by simpa using hconn ∅ finite_empty⟩
  let : Infinite P := hinf.to_subtype
  let : Infinite Y := Infinite.of_injective ((↑) : P → Y) Subtype.val_injective
  let : Infinite (Space B p) := Infinite.of_injective _ (injective_copy B p (Classical.arbitrary B))
  refine ⟨biconnectedSpace_of_core_intersection (continuous_project B p)
    (isTotallyDisconnected_fiber B p hP) _ ?_ hi,
    not_hasDispersionPoint_of_preconnected_punctures fun x ↦ hconn {x} (finite_singleton x)⟩
  rintro y ⟨hy, hne⟩ a ha b hb
  let q : Other p := ⟨⟨y, hy⟩, fun he ↦ hne (congrArg Subtype.val he)⟩
  exact (eq_shared_of_project_eq B p q ha).trans (eq_shared_of_project_eq B p q hb).symm

/-- A nonconstant continuous real-valued function on the model copy pulls back to the bouquet. -/
theorem not_stronglyConnectedSpace [Nonempty B] (h : ¬StronglyConnectedSpace Y) :
    ¬StronglyConnectedSpace (Space B p) := by
  intro H
  apply h
  constructor
  intro f x y
  let g : C(Space B p, ℝ) := ⟨f ∘ project B p, f.continuous.comp (continuous_project B p)⟩
  let b := Classical.arbitrary B
  simpa [g] using H.apply_eq_apply g (copy B p b x) (copy B p b y)

end TopologyByExample.PortBouquet

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PositiveExtentExamples
section _Consolidated_010

/-!
# Countable extent of four spaces with countably compact parts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology OnePoint
namespace TopologyByExample

/-- The open long ray is a countable union of countably compact closed tails. -/
theorem OpenLongRay.countableExtent :
    ∀ s : Set OpenLongRay, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_of_countable_countablyCompact_cover (fun n ↦ Ici (r n))
    (fun n ↦ isCountablyCompact_Ici (r n))
  apply eq_univ_of_forall
  intro x
  obtain ⟨n, hn⟩ := exists_r_lt x
  exact mem_iUnion.mpr ⟨n, hn.le⟩

/-- The initial Franklin–Rajagopalan space has countable extent in ZFC. -/
theorem FranklinRajagopalanInitial.countableExtent :
    ∀ s : Set FranklinRajagopalanInitial, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_of_countablyCompact_of_lindelof_compl (K := range indexPoint)
  · rw [← image_univ]
    exact (isCountablyCompact_univ_iff.2 inferInstance).image
      isClosedEmbedding_indexPoint.continuous
  · apply Set.Countable.isLindelof
    apply (countable_range natPoint).mono
    intro x hx
    rcases natPoint_or_indexPoint x with ⟨n, rfl⟩ | ⟨a, rfl⟩
    · exact mem_range_self n
    · exact (hx (mem_range_self a)).elim

/-- The Alexandroff plank has a countably compact bottom edge and sigma-compact complement. -/
theorem AlexandroffPlank.countableExtent :
    ∀ s : Set AlexandroffPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_of_countablyCompact_of_lindelof_compl
    (K := bottom) _ isSigmaCompact_compl_bottom.isLindelof
  have he : bottom = (fun x : OmegaOne ↦ col x zero) '' univ := by
    ext z
    constructor
    · rintro ⟨hy, hx⟩
      obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hx
      refine ⟨x, mem_univ _, ?_⟩
      rw [← ofP_toP z]
      exact congrArg ofP (Prod.ext hx hy.symm)
    · rintro ⟨x, _, rfl⟩
      exact ⟨rfl, coe_ne_infty x⟩
  rw [he]
  exact CountablyCompactSpace.isCountablyCompact_univ.image
    isClosedEmbedding_bottom.continuous

/-- The deleted Tychonoff plank has a countably compact top edge and Lindelöf complement. -/
theorem DeletedTychonoffPlank.countableExtent :
    ∀ s : Set DeletedTychonoffPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  let O := range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2)
  apply countableExtent_of_countablyCompact_of_lindelof_compl (K := Oᶜ)
  · rw [show Oᶜ = range (fun x : OmegaOne ↦ mkCoe x ∞) from compl_range_rows,
      ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image (continuous_mkCoe_left ∞)
  · rw [compl_compl]
    change IsLindelof (range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2))
    rw [← image_univ]
    exact isLindelof_univ.image isOpenEmbedding_rows.continuous

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CoverMorePara
section _Consolidated_011

/-!
# Hereditary paracompactness and countable extent

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Cardinal Topology Function

namespace TopologyByExample.CoverMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]


open TychonoffCorkscrew in
/-- Pull a closed discrete set back to each of the countably many planks. -/
theorem corkscrew : ∀ s : Set Space, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.mpr
  intro s hc hd
  have h (n : ℤ) : (gluing.chart n ⁻¹' s).Countable := by
    have he := closedEmbedding_chart n
    exact countableExtent_iff.mp DeletedTychonoffPlank.countableExtent _
      (hc.preimage he.continuous) (hd.preimage he.continuous.continuousOn he.injective)
  refine ((toFinite ({.neg,.pos} : Set Space)).countable.union
    (countable_iUnion fun n ↦ (h n).image (gluing.chart n))).mono ?_
  intro x hx
  obtain ⟨(_ | _ | ⟨n, y⟩), rfl⟩ := gluing.surjective_quotient x
  · exact .inl (.inl rfl)
  · exact .inl (.inr rfl)
  exact .inr (mem_iUnion.mpr ⟨n,y,hx,rfl⟩)

private theorem subpara [h : HereditarilyParacompactSpace X] {f : Y → X}
    (he : IsEmbedding f) : ParacompactSpace Y :=
  he.toHomeomorph.paracompactSpace_iff.mpr (h.out _)

open OmegaOnePlusOneDoubledEndpoint in
/-- Deleting both endpoints leaves the nonparacompact ordinal space. -/
theorem endpoint : ¬HereditarilyParacompactSpace OmegaOnePlusOneDoubledEndpoint := by
  intro h
  have := subpara isOpenEmbedding_embed.isEmbedding
  exact OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- A space in which all points outside a finite set are isolated is hereditarily paracompact. -/
theorem almostDiscrete (E : Set X) (he : E.Finite)
    (ho : ∀ x ∉ E, IsOpen ({x} : Set X)) : HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ⟨fun α U hU hcov ↦ ?_⟩⟩
  let F : Set S := Subtype.val ⁻¹' E
  have hf : F.Finite := he.preimage Subtype.val_injective.injOn
  have : Finite F := hf
  choose i hi using iUnion_eq_univ_iff.mp hcov
  let V := ⋃ x : F, U (i x)
  have hv : IsOpen V := isOpen_iUnion fun x ↦ hU _
  have hF : F ⊆ V := fun x hx ↦ mem_iUnion.mpr ⟨⟨x,hx⟩,hi x⟩
  have hsing (y : ↥Vᶜ) : IsOpen ({y.val} : Set S) := by
    rw [← Subtype.val_injective.preimage_image ({y.val} : Set S), image_singleton]
    exact (ho y.val.val (fun h ↦ y.property (hF h))).preimage
      (continuous_subtypeVal (p := fun x ↦ x ∈ S))
  let W : F ⊕ ↥Vᶜ → Set S := Sum.elim (fun x ↦ U (i x.val)) (fun y ↦ {y.val})
  refine ⟨_, W, ?_, iUnion_eq_univ_iff.mpr ?_, ?_, ?_⟩
  · rintro (x|y)
    · exact hU _
    exact hsing y
  · intro x
    by_cases hx : x ∈ V
    · obtain ⟨y, hy⟩ := mem_iUnion.mp hx
      exact ⟨.inl y,hy⟩
    exact ⟨.inr ⟨x,hx⟩,rfl⟩
  · intro x
    by_cases hx : x ∈ V
    · refine ⟨V,hv.mem_nhds hx,(finite_range Sum.inl).subset ?_⟩
      rintro (y|y) hy
      · exact mem_range_self _
      obtain ⟨z,hz,hz'⟩ := hy
      exact (y.property ((show z = y.val from hz) ▸ hz')).elim
    refine ⟨{x},(hsing ⟨x,hx⟩).mem_nhds rfl,(finite_singleton (.inr ⟨x,hx⟩)).subset ?_⟩
    rintro (y|y) ⟨z,hz,rfl⟩
    · exact (hx (mem_iUnion.mpr ⟨y,hz⟩)).elim
    exact congrArg Sum.inr (Subtype.ext (show z = y.val from hz).symm)
  rintro (x|y)
  · exact ⟨_,subset_rfl⟩
  exact ⟨i y.val,singleton_subset_iff.mpr (hi y.val)⟩

open ModifiedFort in
/-- Only the two added points need not be isolated. -/
theorem fort : HereditarilyParacompactSpace (ModifiedFort ℝ) := by
  apply almostDiscrete (range infty) (finite_range _)
  intro x hx
  cases x using ModifiedFort.rec with
  | coe y => exact isOpen_singleton_some y
  | infty b => exact (hx (mem_range_self b)).elim

open _root_.OnePoint ArensFort in
/-- Only the base point and infinity need not be isolated. -/
theorem arens : HereditarilyParacompactSpace (OnePoint ArensFort) := by
  apply almostDiscrete {OnePoint.infty,↑basePoint} (toFinite _)
  intro x hx
  cases x using OnePoint.rec with
  | infty => exact (hx (.inl rfl)).elim
  | coe y =>
    have hy : y ≠ basePoint := fun h ↦ hx (.inr (by rw [h]; rfl))
    simpa using isOpenEmbedding_coe.isOpenMap _ (isOpen_singleton_of_ne hy)

/-- Refinement inside the finite open fibres of the first projection. -/
theorem sierpinski : HereditarilyParacompactSpace (ℕ × Prop) := by
  classical
  refine ⟨fun S ↦ ⟨fun α U hU hcov ↦ ?_⟩⟩
  choose i hi using iUnion_eq_univ_iff.mp hcov
  let p (x : S) := x.val.1
  have ho (x : S) : IsOpen (p ⁻¹' {p x}) :=
    (isOpen_discrete _).preimage (continuous_fst.comp continuous_subtypeVal)
  refine ⟨S,fun x ↦ U (i x) ∩ p ⁻¹' {p x},fun x ↦ (hU _).inter (ho x),
    iUnion_eq_univ_iff.mpr (fun x ↦ ⟨x,hi x,rfl⟩),?_, fun x ↦ ⟨_,inter_subset_left⟩⟩
  intro x
  refine ⟨_,(ho x).mem_nhds rfl, Finite.of_injOn (f := fun y : S ↦ y.val.2)
    (mapsTo_univ _ _) ?_ (toFinite univ)⟩
  rintro y ⟨a,⟨_,hay⟩,hax⟩ z ⟨b,⟨_,hbz⟩,hbx⟩ hyz
  exact Subtype.ext (Prod.ext ((show p a = p y from hay).symm.trans
    ((show p a = p x from hax).trans ((show p b = p x from hbx).symm.trans hbz))) hyz)

open WithOrigins in
private theorem finiteSheets {A : Type*} [Finite A] [MetrizableSpace X] {p : X} :
    HereditarilyParacompactSpace (WithOrigins X p A) := by
  classical
  refine ⟨fun S ↦ ⟨fun α U hU hcov ↦ ?_⟩⟩
  let T := proj '' S
  let f (x : S) : T := ⟨proj x.val, mem_image_of_mem _ x.property⟩
  have hf : Continuous f := (continuous_proj.comp continuous_subtypeVal).subtype_mk _
  let J := {i : A | ∀ t : T, chart i t.val ∈ S}
  let g (i : J) (t : T) : S := ⟨chart i.val t.val,i.property t⟩
  have hg (i : J) : Continuous (g i) :=
    ((continuous_chart i.val).comp continuous_subtypeVal).subtype_mk _
  have hex (x : S) : ∃ i : J, g i (f x) = x := by
    obtain ⟨x,hx⟩ := x
    obtain ⟨q,k,rfl⟩ := exists_mk x
    by_cases hp : p ∈ T
    · obtain ⟨y, hy, he⟩ := hp
      obtain ⟨b,j,rfl⟩ := exists_mk y
      rw [proj_mk] at he
      subst b
      have hv (i : A) (hi : mk p i ∈ S) : i ∈ J := by
        rintro ⟨_,z,hz,rfl⟩
        obtain ⟨w,l,rfl⟩ := exists_mk z
        change mk w i ∈ S
        by_cases hw : w = p
        · rwa [hw]
        rwa [mk_eq_mk_of_ne hw i l]
      by_cases hq : q = p
      · subst q
        exact ⟨⟨k,hv k hx⟩,rfl⟩
      exact ⟨⟨j,hv j hy⟩,Subtype.ext (mk_eq_mk_of_ne hq j k)⟩
    have hk : k ∈ J := by
      rintro ⟨_,z,hz,rfl⟩
      obtain ⟨w,l,rfl⟩ := exists_mk z
      have hw : w ≠ p := fun h ↦ hp ⟨_,hz,h⟩
      change mk w k ∈ S
      rwa [mk_eq_mk_of_ne hw k l]
    exact ⟨⟨k,hk⟩,rfl⟩
  have hgo (i : J) : IsOpenMap (g i) := by
    intro V hv
    have he : g i '' V = f ⁻¹' V ∩ Subtype.val ⁻¹' range (chart i.val) := by
      ext x
      constructor
      · rintro ⟨t,ht,rfl⟩
        exact ⟨ht,mem_range_self _⟩
      rintro ⟨ht,b,hb⟩
      refine ⟨f x,ht,Subtype.ext ?_⟩
      change chart i.val (proj x.val) = x.val
      rw [← hb]
      rfl
    rw [he]
    exact (hv.preimage hf).inter ((isOpen_range_chart _).preimage continuous_subtypeVal)
  have : ParacompactSpace T := paracompactSpace_of_pseudoMetrizableSpace
  choose V ho hc hl hs using fun i ↦ precise_refinement (fun a ↦ g i ⁻¹' U a)
    (fun a ↦ (hU a).preimage (hg i)) (by rw [← preimage_iUnion,hcov,preimage_univ])
  refine ⟨J × α,fun b ↦ g b.1 '' V b.1 b.2,fun b ↦ hgo _ _ (ho _ _),
    iUnion_eq_univ_iff.mpr ?_,?_,fun b ↦ ⟨b.2,image_subset_iff.mpr (hs _ _)⟩⟩
  · intro x
    obtain ⟨i,hi⟩ := hex x
    obtain ⟨a,ha⟩ := iUnion_eq_univ_iff.mp (hc i) (f x)
    exact ⟨(i,a),_,ha,hi⟩
  intro x
  choose W hw hfin using fun i ↦ hl i (f x)
  refine ⟨f ⁻¹' ⋂ i, W i, hf.continuousAt.preimage_mem_nhds (iInter_mem.mpr hw),
    (finite_iUnion fun i ↦ (finite_singleton i).prod (hfin i)).subset ?_⟩
  rintro ⟨i,a⟩ ⟨_,⟨y,hy,rfl⟩,hz⟩
  exact mem_iUnion.mpr ⟨i,rfl,y,hy,mem_iInter.mp (show f (g i y) ∈ ⋂ i, W i from hz) i⟩

/-- All subspaces of a line with finitely many origins are paracompact. -/
theorem lines {I : Type*} [Finite I] : HereditarilyParacompactSpace (LineWithOrigins I) :=
  finiteSheets

/-- The same argument applies to two copies of the circle. -/
theorem circle : HereditarilyParacompactSpace CircleTwoOrigins := finiteSheets

open LexicographicIntegerOmegaOne in
/-- The shortest prefix construction works on every subspace. -/
theorem lex : HereditarilyParacompactSpace LexicographicIntegerOmegaOne := by
  classical
  refine ⟨fun S ↦ ⟨fun α U hU hcov ↦ ?_⟩⟩
  let V (x : S) (a : OmegaOne) : Set S := Subtype.val ⁻¹' cylinder x.val a
  have ho (x : S) a : IsOpen (V x a) :=
    (isOpen_cylinder x.val a).preimage continuous_subtypeVal
  let P (x : S) (a : OmegaOne) := ∃ i, V x a ⊆ U i
  have he (x : S) : ∃ a, Minimal (P x) a := by
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hcov x
    have h := (nhds_basis x.val).comap (Subtype.val : S → _)
    rw [← nhds_subtype] at h
    obtain ⟨a,_,ha⟩ := h.mem_iff.mp ((hU _).mem_nhds hi)
    exact WellFoundedLT.exists_minimal inferInstance {a | P x a} ⟨a,i,ha⟩
  choose a ha using he
  let W (x : S) := V x (a x)
  have heq (x y : S) (h : (W x ∩ W y).Nonempty) : W x = W y := by
    obtain ⟨z,hx,hy⟩ := h
    have hle (x y : S) (hx : z ∈ W x) (hy : z ∈ W y)
        (hxy : a x ≤ a y) : W x = W y := by
      have hyP : P y (a x) := by
        obtain ⟨i,hi⟩ := (ha x).1
        refine ⟨i,subset_trans ?_ hi⟩
        intro w hw
        exact cylinder_subset_of_common (show z.val ∈ cylinder x.val (a x) from hx)
          (show z.val ∈ cylinder y.val (a x) from fun j hj ↦ hy j (hj.trans_le hxy)) le_rfl hw
      have hge := (ha y).2 hyP hxy
      exact Subset.antisymm (fun _ hw ↦ cylinder_subset_of_common (z := z.val) hy hx hge hw)
        (fun _ hw ↦ cylinder_subset_of_common (z := z.val) hx hy hxy hw)
    rcases le_total (a x) (a y) with hxy | hyx
    · exact hle x y hx hy hxy
    · exact (hle y x hy hx hyx).symm
  refine ⟨range W,Subtype.val,?_,iUnion_eq_univ_iff.mpr ?_,?_,?_⟩
  · rintro ⟨_,x,rfl⟩
    exact ho x _
  · intro x
    exact ⟨⟨W x,mem_range_self x⟩,mem_cylinder x.val _⟩
  · intro x
    refine ⟨W x,(ho x _).mem_nhds (mem_cylinder x.val _),
      (finite_singleton (⟨W x,mem_range_self x⟩ : range W)).subset ?_⟩
    rintro ⟨_,y,rfl⟩ h
    exact mem_singleton_iff.mpr (Subtype.ext (heq y x h))
  rintro ⟨_,x,rfl⟩
  exact (ha x).1

private theorem compactAtDense [ParacompactSpace X] (x : X)
    (h : ∀ V ∈ 𝓝 x, Dense V) : CompactSpace X := by
  refine ⟨isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hcov, hl, hsub⟩ := precise_refinement U ho (eq_univ_of_univ_subset hc)
  obtain ⟨W, hw, hf⟩ := hl x
  refine ⟨hf.toFinset, fun y _ ↦ ?_⟩
  obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hcov y
  exact mem_biUnion (hf.mem_toFinset.mpr
    (dense_iff_inter_open.mp (h W hw) (V i) (hv i) ⟨y,hi⟩)) (hsub i hi)

open _root_.OnePoint in
/-- Removing zero destroys compactness while infinity still has dense neighbourhoods. -/
theorem opc : ¬HereditarilyParacompactSpace (OnePoint ℚ) := by
  intro h
  let S : Set (OnePoint ℚ) := {(↑(0 : ℚ) : OnePoint ℚ)}ᶜ
  have ho : IsOpen S := isClosed_singleton.isOpen_compl
  let x : S := ⟨∞,by simp [S]⟩
  have : ParacompactSpace S := h.out S
  have hk : IsCompact S := isCompact_iff_compactSpace.mpr (compactAtDense x (by
    intro V hv
    have hx : Subtype.val '' V ∈ 𝓝 (∞ : OnePoint ℚ) := by
      change _ ∈ 𝓝 x.val
      rw [← ho.isOpenEmbedding_subtypeVal.map_nhds_eq]
      exact image_mem_map hv
    simpa only [Subtype.val_injective.preimage_image] using
      (OpcRationals.dense_of_mem_nhds_infty hx).preimage ho.isOpenEmbedding_subtypeVal.isOpenMap))
  obtain ⟨u,_,hu,ht⟩ := exists_seq_strictMono_tendsto (0 : ℚ)
  have hc := OnePoint.isClosed_image_coe.mpr
    ⟨ht.isCompact_insert_range.isClosed,ht.isCompact_insert_range⟩
  have he : ((↑) : ℚ → OnePoint ℚ) '' range u =
      S ∩ ((↑) : ℚ → OnePoint ℚ) '' insert 0 (range u) := by
    refine subset_antisymm ?_ ?_
    · rintro _ ⟨_, ⟨n,rfl⟩,rfl⟩
      exact ⟨fun h ↦ (hu _).ne (coe_injective h),_,.inr (mem_range_self n),rfl⟩
    rintro _ ⟨hx,y,hy,rfl⟩
    exact ⟨y,hy.resolve_left (fun hy ↦ hx (congrArg _ hy)),rfl⟩
  have hu' : IsCompact (range u) :=
    isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr (he.symm ▸ hk.inter_right hc)
  obtain ⟨n,hn⟩ := hu'.isClosed.mem_of_tendsto ht (Eventually.of_forall mem_range_self)
  exact (hu n).ne hn

/-- The first factor embeds at any point of the second. -/
theorem square : ¬HereditarilyParacompactSpace (OnePoint ℚ × OnePoint ℚ) := by
  intro h
  apply opc
  refine ⟨fun S ↦ subpara (f := fun x : S ↦ (x.val,(OnePoint.infty : OnePoint ℚ))) ?_⟩
  exact IsEmbedding.of_comp (continuous_subtypeVal.prodMk continuous_const)
    continuous_fst IsEmbedding.subtypeVal

end TopologyByExample.CoverMore

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.RadialGraph
section _Consolidated_012

/-!
# Radial graphs over widely connected metric spaces

We use the oscillating curve of the Miller cone construction over an arbitrary metric
base. Over a nontrivial widely connected base, a totally disconnected fibre preserves
wide connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample
open MillerConeBlowUp
variable {X : Type*} [MetricSpace X]
namespace RadialGraph

/-- The graph map `X → UniformCone D` driven by `dist · p`. -/
def graphMap (p : X) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] (x : X) : UniformCone D :=
  oscCurve (TopologicalSpace.denseSeq D) (dist x p)

/-- The underlying subset of `X × UniformCone D`. -/
def carrier (p : X) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] : Set (X × UniformCone D) :=
  { z | (z.1 ≠ p ∧ z.2 = graphMap p D z.1) ∨
        (z.1 = p ∧ ∃ d : D, z.2 = UniformCone.base d) }

end RadialGraph

/-- Replace a point of the metric space by a closed copy of the separable fibre. -/
abbrev RadialGraph (p : X) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] : Type _ :=
  ↥(RadialGraph.carrier p D)

namespace RadialGraph

variable {p : X} {D : Type*} [TopologicalSpace D]
  [Nonempty D] [SeparableSpace D]

/-- Inclusion of the fibre `D` over `p`. -/
def fibre (d : D) : RadialGraph p D :=
  ⟨(p, UniformCone.base d), Or.inr ⟨rfl, d, rfl⟩⟩

/-- Inclusion of the punctured metric space `{x // x ≠ p}` onto the graph part. -/
def graph (x : ({p}ᶜ : Set X)) : RadialGraph p D :=
  ⟨(x.val, graphMap p D x.val), Or.inl ⟨x.property, rfl⟩⟩

/-- Continuous projection onto `X`. -/
def proj (z : RadialGraph p D) : X := z.val.1

theorem continuous_proj : Continuous (proj (p := p) (D := D)) :=
  continuous_fst.comp continuous_subtypeVal

theorem fibre_injective : Function.Injective (fibre (p := p) (D := D)) := by
  intro d₁ d₂ h
  have h2 : UniformCone.base d₁ = UniformCone.base d₂ := congrArg (fun z ↦ z.val.2) h
  exact UniformCone.isEmbedding_base.injective h2

theorem graph_injective : Function.Injective (graph (p := p) (D := D)) := by
  intro x₁ x₂ h
  exact Subtype.ext (congrArg (fun z ↦ z.val.1) h)

theorem fibre_ne_graph (d : D) (x : ({p}ᶜ : Set X)) :
    fibre (p := p) d ≠ graph (p := p) x := by
  intro h
  have h1 : p = x.val := congrArg (fun z ↦ z.val.1) h
  exact x.property h1.symm

theorem mem_range_fibre_iff (z : RadialGraph p D) :
    z ∈ range (fibre (p := p) (D := D)) ↔ z.val.1 = p := by
  constructor
  · rintro ⟨d, rfl⟩; rfl
  · intro h1
    rcases z.property with ⟨hne, _⟩ | ⟨_, d, hd⟩
    · exact (hne h1).elim
    · exact ⟨d, Subtype.ext (Prod.ext h1.symm hd.symm)⟩

theorem mem_range_graph_iff (z : RadialGraph p D) :
    z ∈ range (graph (p := p) (D := D)) ↔ z.val.1 ≠ p := by
  constructor
  · rintro ⟨x, rfl⟩; exact x.property
  · intro hne
    rcases z.property with ⟨_, h2⟩ | ⟨heq, _⟩
    · exact ⟨⟨z.val.1, hne⟩, Subtype.ext (Prod.ext rfl h2.symm)⟩
    · exact (hne heq).elim

instance instNonempty : Nonempty (RadialGraph p D) :=
  ⟨fibre (Classical.arbitrary D)⟩

instance instNontrivial [Nontrivial X] : Nontrivial (RadialGraph p D) := by
  obtain ⟨x, hx⟩ := exists_ne p
  exact ⟨⟨fibre (Classical.arbitrary D), graph ⟨x, hx⟩, fibre_ne_graph _ _⟩⟩

theorem not_subsingleton [Nontrivial X] : ¬Subsingleton (RadialGraph p D) :=
  not_subsingleton_iff_nontrivial.2 inferInstance

/-- The fibre map `D → RadialGraph p D` is a closed embedding. -/
theorem isClosedEmbedding_fibre : IsClosedEmbedding (fibre (p := p) (D := D)) := by
  have hcomp : ((↑) : RadialGraph p D → X × UniformCone D) ∘ fibre =
      fun d ↦ (p, UniformCone.base d) := rfl
  have hemb_amb : IsEmbedding (fun d : D ↦ (p, UniformCone.base d)) :=
    (isEmbedding_prodMkRight p).comp UniformCone.isEmbedding_base
  have hemb : IsEmbedding (fibre (p := p) (D := D)) :=
    (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp (hcomp ▸ hemb_amb)
  refine ⟨hemb, ?_⟩
  have hrange : range (fibre (p := p) (D := D)) = proj ⁻¹' {p} := by
    ext z
    exact mem_range_fibre_iff z
  rw [hrange]
  exact isClosed_singleton.preimage continuous_proj

/-- `graphMap` is continuous on `{p}ᶜ`. -/
theorem continuous_graphMap_restrict :
    Continuous (fun x : ({p}ᶜ : Set X) ↦ graphMap p D x.val) := by
  rw [continuous_iff_continuousAt]
  intro x
  have hd_pos : 0 < dist x.val p := dist_pos.mpr x.property
  have hdist : ContinuousAt (fun y : ({p}ᶜ : Set X) ↦
      dist y.val p) x :=
    (continuous_subtypeVal.dist continuous_const).continuousAt
  exact ContinuousAt.comp (g := oscCurve (TopologicalSpace.denseSeq D))
    (f := fun y : ({p}ᶜ : Set X) ↦ dist y.val p)
    (continuousAt_oscCurve (TopologicalSpace.denseSeq D) hd_pos) hdist

/-- The graph map `{p}ᶜ → RadialGraph p D` is an open embedding. -/
theorem isOpenEmbedding_graph : IsOpenEmbedding (graph (p := p) (D := D)) := by
  have hcont : Continuous (graph (p := p) (D := D)) :=
    (continuous_subtypeVal.prodMk continuous_graphMap_restrict).subtype_mk _
  have hemb : IsEmbedding (graph (p := p) (D := D)) :=
    IsEmbedding.of_comp hcont continuous_proj IsEmbedding.subtypeVal
  refine ⟨hemb, ?_⟩
  have hrange : range (graph (p := p) (D := D)) = proj ⁻¹' {p}ᶜ := by
    ext z
    exact mem_range_graph_iff z
  rw [hrange]
  exact isClosed_singleton.isOpen_compl.preimage continuous_proj

/-- The distance function `dist · p` on `X` hits an entire interval
`(0, δ)`. -/
private theorem exists_dist_eq_of_lt [Nontrivial X] [PreconnectedSpace X] (p : X) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ t ∈ Ioo (0 : ℝ) δ,
      ∃ x : X, x ≠ p ∧ dist x p = t := by
  obtain ⟨q, hqp⟩ := exists_ne p
  let δ := dist q p
  have hδ : 0 < δ := dist_pos.mpr hqp
  refine ⟨δ, hδ, fun t ht ↦ ?_⟩
  let f : X → ℝ := fun x ↦ dist x p
  have hf : Continuous f := continuous_id.dist continuous_const
  have h0 : (0 : ℝ) ∈ range f := ⟨p, dist_self _⟩
  have hq : δ ∈ range f := ⟨q, rfl⟩
  have hIcc : Icc 0 δ ⊆ range f := (isPreconnected_range hf).Icc_subset h0 hq
  obtain ⟨x, hx⟩ := hIcc ⟨ht.1.le, ht.2.le⟩
  refine ⟨x, fun hxe ↦ ?_, hx⟩
  rw [hxe] at hx
  simp only [f, dist_self] at hx
  linarith [ht.1]

/-- The open graph part is dense in `RadialGraph p D`. -/
theorem denseRange_graph [Nontrivial X] [PreconnectedSpace X] :
    DenseRange (graph (p := p) (D := D)) := by
  intro z
  rcases eq_or_ne z.val.1 p with h1 | hne
  · obtain ⟨d, hd⟩ := (mem_range_fibre_iff z).mpr h1
    rw [← hd, mem_closure_iff]
    intro U hUo hfd
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hbU₂, hprod⟩ := isOpen_prod_iff.mp hWo _ _ hfd
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU₁o p hpU₁
    have hpre_open : IsOpen (UniformCone.base ⁻¹' U₂) :=
      hU₂o.preimage UniformCone.continuous_base
    have hd_mem : d ∈ UniformCone.base ⁻¹' U₂ := hbU₂
    obtain ⟨m, hm⟩ := (TopologicalSpace.denseRange_denseSeq D).exists_mem_open hpre_open ⟨d, hd_mem⟩
    obtain ⟨δ, hδ, hdist⟩ := exists_dist_eq_of_lt p
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (lt_min hr hδ)
    obtain ⟨k, hkN, hvisit⟩ := exists_visitIdx_ge m N
    have hmid_lt : midPt k < min r δ := by
      have hle : rightEnd k ≤ 1 / ((N : ℝ) + 1) := by
        unfold rightEnd
        exact one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right hkN 1)
      exact (midPt_lt_rightEnd k).trans_le (hle.trans hN.le)
    obtain ⟨x, hxp, hxdist⟩ :=
      hdist (midPt k) ⟨midPt_pos k, lt_of_lt_of_le hmid_lt (min_le_right _ _)⟩
    refine ⟨graph ⟨x, hxp⟩, ?_, mem_range_self _⟩
    apply hprod
    refine ⟨hball ?_, ?_⟩
    · change dist x p < r
      rw [hxdist]
      exact lt_of_lt_of_le hmid_lt (min_le_left _ _)
    · change graphMap p D x ∈ U₂
      rw [graphMap, hxdist, oscCurve_midPt, hvisit]
      exact hm
  · exact subset_closure ((mem_range_graph_iff z).mpr hne)

/-! ### Connectedness and wide connectedness -/

/-- `RadialGraph p D` is preconnected. -/
theorem preconnectedSpace [Nontrivial X] [WidelyConnectedSpace X] :
    PreconnectedSpace (RadialGraph p D) := by
  have hpc_punc : IsPreconnected ({p}ᶜ : Set X) :=
    WidelyConnectedSpace.isPreconnected_puncture p
  let _ : PreconnectedSpace ({p}ᶜ : Set X) :=
    isPreconnected_iff_preconnectedSpace.mp hpc_punc
  have hpc_range : IsPreconnected (range (graph (p := p) (D := D))) :=
    isPreconnected_range isOpenEmbedding_graph.continuous
  refine ⟨?_⟩
  rw [← denseRange_graph.closure_eq]
  exact hpc_range.closure

private theorem nonsubsingleton_image [TotallyDisconnectedSpace D] :
    ∀ S : Set (RadialGraph p D),
        IsPreconnected S → ¬S.Subsingleton → ¬(proj '' S).Subsingleton := by
  intro S hSc hSn hsub
  obtain ⟨z₁, hz₁, z₂, hz₂, hne⟩ := Set.not_subsingleton_iff.mp hSn
  have hproj_eq : proj z₁ = proj z₂ :=
    hsub (mem_image_of_mem proj hz₁) (mem_image_of_mem proj hz₂)
  by_cases hp : proj z₁ = p
  · have hS_sub : S ⊆ range (fibre (p := p) (D := D)) := by
      intro w hw
      rw [mem_range_fibre_iff]
      exact (hsub (mem_image_of_mem proj hw) (mem_image_of_mem proj hz₁)).trans hp
    let S₀ : Set D := fibre ⁻¹' S
    have hS₀_img : fibre '' S₀ = S := by
      ext w
      constructor
      · rintro ⟨d, hd, rfl⟩; exact hd
      · intro hw
        obtain ⟨d, rfl⟩ := hS_sub hw
        exact ⟨d, hw, rfl⟩
    have hS₀_pc : IsPreconnected S₀ :=
      isClosedEmbedding_fibre.isInducing.isPreconnected_image.mp (hS₀_img.symm ▸ hSc)
    obtain ⟨d₁, rfl⟩ := hS_sub hz₁
    obtain ⟨d₂, rfl⟩ := hS_sub hz₂
    have hd_eq : d₁ = d₂ :=
      (isTotallyDisconnected_of_totallyDisconnectedSpace (univ : Set D))
        S₀ (subset_univ _) hS₀_pc hz₁ hz₂
    exact hne (congrArg fibre hd_eq)
  · have hz₁g := (mem_range_graph_iff z₁).mpr hp
    have hp₂ : z₂.val.1 ≠ p := by
      change proj z₂ ≠ p
      rw [← hproj_eq]
      exact hp
    have hz₂g := (mem_range_graph_iff z₂).mpr hp₂
    obtain ⟨x₁, rfl⟩ := hz₁g
    obtain ⟨x₂, rfl⟩ := hz₂g
    exact hne (congrArg graph (Subtype.ext hproj_eq))

instance [Nontrivial X] [WidelyConnectedSpace X] [TotallyDisconnectedSpace D] :
    WidelyConnectedSpace (RadialGraph p D) where
  isPreconnected_univ := preconnectedSpace.isPreconnected_univ
  dense_of_preconnected A hc hn := by
    have hd := WidelyConnectedSpace.dense_of_preconnected (proj '' A)
      (hc.image proj continuous_proj.continuousOn) (nonsubsingleton_image A hc hn)
    apply Dense.of_closure
    apply Dense.mono _ (denseRange_graph (p := p) (D := D))
    rintro _ ⟨x, rfl⟩
    rw [mem_closure_iff]
    intro U hU hx
    have ho := isOpen_compl_singleton.isOpenEmbedding_subtypeVal.isOpenMap
      _ (hU.preimage isOpenEmbedding_graph.continuous)
    obtain ⟨_, ⟨y, hy, rfl⟩, z, hz, he⟩ := hd.exists_mem_open ho ⟨_, x, hx, rfl⟩
    have hneq : proj y ≠ p := he ▸ z.property
    obtain ⟨w, rfl⟩ := (mem_range_graph_iff y).2 hneq
    have hzw : z = w := Subtype.ext he
    exact ⟨graph w, hzw ▸ hz, hy⟩

end RadialGraph
end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.RadialMore
section _Consolidated_013

/-!
# Local bases, transfinite convergence and countable closed partitions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint
namespace TopologyByExample.RadialMore

universe u v

/-- Decreasing sets at each point suffice to test openness. -/
class Weak (X : Type*) [TopologicalSpace X] : Prop where
  /-- A countable weak base. -/
  out : ∃ B : X → ℕ → Set X, (∀ x n, x ∈ B x n) ∧ (∀ x, Antitone (B x)) ∧
    ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B x n ⊆ U

/-- A filter with a base indexed by a well-order, decreasing along that order. -/
def Based {X : Type u} (l : Filter X) : Prop :=
  ∃ (I : Type u) (_ : Nonempty I) (_ : LinearOrder I) (_ : WellFoundedLT I) (B : I → Set X),
    l.HasAntitoneBasis B

/-- All neighbourhood filters have well-ordered decreasing bases. -/
class WellBased (X : Type*) [TopologicalSpace X] : Prop where
  /-- A well-ordered basis at each point. -/
  out : ∀ x : X, Based (𝓝 x)

/-- A set containing the limits of all its well-ordered nets. -/
def ChainClosed {X : Type*} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ (S : Set X) [Nonempty S] [LinearOrder S] [WellFoundedLT S], S ⊆ A →
    ∀ x, Tendsto (Subtype.val : S → X) atTop (𝓝 x) → x ∈ A

/-- Well-ordered nets detect closed sets. -/
class Pseudo (X : Type*) [TopologicalSpace X] : Prop where
  /-- Radially closed sets are closed. -/
  out : ∀ A : Set X, ChainClosed A → IsClosed A

/-- Countable partitions into closed sets are trivial. -/
class SigmaConnected (X : Type*) [TopologicalSpace X] : Prop where
  /-- An integer label with closed fibres is constant. -/
  out : ∀ f : X → ℕ, (∀ n, IsClosed {x | f x = n}) → ∀ x y, f x = f y

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private theorem weak_map (e : X ≃ₜ Y) (h : Weak Y) : Weak X := by
  obtain ⟨B, hr, ha, ho⟩ := h.out
  refine ⟨fun x n ↦ e ⁻¹' B (e x) n, fun x n ↦ hr _ _, fun x _ _ h ↦ preimage_mono
    (ha _ h), fun U ↦ ?_⟩
  rw [← e.isOpen_image, ho]
  constructor
  · intro hu x hx
    obtain ⟨n, hn⟩ := hu _ (mem_image_of_mem e hx)
    exact ⟨n, fun _ hy ↦ e.injective.mem_set_image.mp (hn hy)⟩
  · rintro hu _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := hu x hx
    refine ⟨n, fun y hy ↦ ?_⟩
    obtain ⟨z, rfl⟩ := e.surjective y
    exact mem_image_of_mem e (hn hy)

/-- Invariance of weak first countability. -/
theorem weak_iff (e : X ≃ₜ Y) : Weak X ↔ Weak Y := ⟨weak_map e.symm, weak_map e⟩

/-- Decreasing neighbourhood bases are weak bases. -/
theorem weak_first [FirstCountableTopology X] : Weak X := by
  choose B hb using fun x : X ↦ (𝓝 x).exists_antitone_basis
  refine ⟨B, fun x n ↦ mem_of_mem_nhds ((hb x).mem n), fun x ↦ (hb x).antitone, ?_⟩
  intro U
  simp only [isOpen_iff_mem_nhds, (hb _).mem_iff]

/-- Symmetric balls are weak bases. -/
theorem weak_symm [Develop.Symmetrizable X] : Weak X := by
  obtain ⟨B, hr, _, ha, _, ho⟩ := Develop.Symmetrizable.out (X := X)
  exact ⟨fun x n ↦ B n x, fun x n ↦ hr n x, ha, ho⟩

/-- A weakly first-countable space is sequential. -/
theorem sequential [Weak X] : SequentialSpace X := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  constructor
  intro A hc
  rw [← isOpen_compl_iff, ho]
  intro x hx
  by_contra! h
  have he (n) : ∃ y ∈ B x n, y ∈ A := by
    by_contra! hn
    exact h n fun y hy ↦ hn y hy
  choose y hy hyA using he
  apply hx
  apply hc hyA
  apply tendsto_nhds.mpr
  intro U hu hU
  obtain ⟨n, hn⟩ := (ho U).mp hu x hU
  exact (eventually_ge_atTop n).mono fun k hk ↦ hn (ha x hk (hy k))

private structure Idx {Z : Type*} (S : Set (Set Z)) where
  val : S

/-- A well-ordered basis with any index type can be indexed by its range. -/
theorem based {Z I : Type*} [LinearOrder I] [WellFoundedLT I] [Nonempty I]
    {l : Filter Z} {B : I → Set Z} (hb : l.HasAntitoneBasis B) : Based l := by
  let t : Idx (range B) → I := fun a ↦ a.val.property.choose
  have ht (a : Idx (range B)) : B (t a) = a.val.val := a.val.property.choose_spec
  have hi : Function.Injective t := by
    intro a b h
    have he : a.val = b.val := Subtype.ext ((ht a).symm.trans ((congrArg B h).trans (ht b)))
    cases a
    cases b
    exact congrArg Idx.mk he
  let : LinearOrder (Idx (range B)) := LinearOrder.lift' t hi
  have : WellFoundedLT (Idx (range B)) := InvImage.wf t wellFounded_lt
  have : Nonempty (Idx (range B)) := ⟨⟨⟨_, mem_range_self (Classical.arbitrary I)⟩⟩⟩
  refine ⟨Idx (range B), inferInstance, inferInstance, inferInstance, B ∘ t, ?_, ?_⟩
  · apply hasBasis_iff.mpr
    intro U
    rw [hb.mem_iff]
    constructor
    · rintro ⟨i, hi⟩
      let a : Idx (range B) := ⟨⟨B i, mem_range_self _⟩⟩
      exact ⟨a, trivial, (ht a).subset.trans hi⟩
    · exact fun ⟨a, _, hu⟩ ↦ ⟨t a, hu⟩
  · exact fun _ _ h ↦ hb.antitone h

/-- Countably generated filters are well based. -/
theorem based_countable {Z : Type*} (l : Filter Z) [l.IsCountablyGenerated] : Based l := by
  obtain ⟨_, hb⟩ := l.exists_antitone_basis
  exact based hb

/-- A map transports a well-ordered base to a base of the image filter. -/
theorem Based.map {Z W : Type*} {l : Filter Z} (h : Based l) (f : Z → W) :
    Based (Filter.map f l) := by
  obtain ⟨_, _, _, _, _, hb⟩ := h
  exact based (hb.map f)

/-- Well-ordered bases pull back along maps. -/
theorem Based.comap {Z W : Type*} {l : Filter Z} (h : Based l) (f : W → Z) :
    Based (Filter.comap f l) := by
  obtain ⟨_, _, _, _, _, hb⟩ := h
  exact based (hb.comap f)

/-- A subspace of a well-based space is well based. -/
theorem embedding [WellBased Y] {f : X → Y} (hf : IsEmbedding f) : WellBased X := by
  refine ⟨fun x ↦ ?_⟩
  rw [hf.isInducing.nhds_eq_comap]
  exact (WellBased.out _).comap _

/-- Invariance of well-basedness. -/
theorem well_iff (e : X ≃ₜ Y) : WellBased X ↔ WellBased Y :=
  ⟨fun _ ↦ embedding e.symm.isEmbedding, fun _ ↦ embedding e.isEmbedding⟩

/-- Every first-countable space is well based. -/
theorem first [FirstCountableTopology X] : WellBased X := ⟨fun x ↦ based_countable (𝓝 x)⟩

/-- At a well-based point every closure point is attained by a transfinite sequence. -/
theorem Based.radial {x : X} (h : Based (𝓝 x)) {A : Set X} (hx : x ∈ closure A) :
    ∃ (S : Set X) (_ : Nonempty S) (_ : LinearOrder S) (_ : WellFoundedLT S),
      S ⊆ A ∧ Tendsto (Subtype.val : S → X) atTop (𝓝 x) := by
  obtain ⟨S, _, _, _, B, hb⟩ := h
  choose f hf using fun i : S ↦ mem_closure_iff_nhds.mp hx (B i) (hb.mem i)
  apply exists_wellOrdered_subset_of_net (f := f) (fun i ↦ (hf i).2)
  exact hb.toHasBasis.tendsto_right_iff.mpr fun i _ ↦
    (eventually_ge_atTop i).mono fun j hj ↦ hb.antitone hj (hf j).1

/-- Well-based spaces are radial. -/
theorem radial [WellBased X] : RadialSpace X :=
  ⟨fun _ x hx ↦ (WellBased.out x).radial hx⟩

/-- A net from any well-order can be thinned to a convergent well-ordered subset. -/
theorem ChainClosed.mem {A : Set X} (h : ChainClosed A) {I : Type*}
    [Nonempty I] [LinearOrder I] [WellFoundedLT I] {f : I → X} {x : X}
    (hf : ∀ i, f i ∈ A) (ht : Tendsto f atTop (𝓝 x)) : x ∈ A := by
  obtain ⟨S, _, _, _, hs, hh⟩ := exists_wellOrdered_subset_of_net hf ht
  exact h S hs x hh

/-- Continuous preimages of radially closed sets are radially closed. -/
theorem ChainClosed.preimage {A : Set Y} (h : ChainClosed A) {f : X → Y}
    (hf : Continuous f) : ChainClosed (f ⁻¹' A) :=
  fun _ _ _ _ hs x ht ↦ h.mem (f := f ∘ Subtype.val) (fun i ↦ hs i.property)
    ((hf.tendsto x).comp ht)

private theorem pseudo_map (e : X ≃ₜ Y) (h : Pseudo Y) : Pseudo X := by
  refine ⟨fun A ha ↦ ?_⟩
  simpa using (h.out _ (ha.preimage e.symm.continuous)).preimage e.continuous

/-- Invariance of pseudoradiality. -/
theorem pseudo_iff (e : X ≃ₜ Y) : Pseudo X ↔ Pseudo Y := ⟨pseudo_map e.symm, pseudo_map e⟩

/-- Radial spaces are pseudoradial. -/
theorem pseudo_radial [RadialSpace X] : Pseudo X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  obtain ⟨S, _, _, _, hs, ht⟩ := RadialSpace.out A x hx
  exact ha S hs x ht

/-- Sequential spaces are pseudoradial. -/
theorem pseudo_seq [SequentialSpace X] : Pseudo X :=
  ⟨fun _ ha ↦ IsSeqClosed.isClosed fun _ _ hf ht ↦ ha.mem hf ht⟩

/-- Sigma connectedness extends from dense continuous images. -/
theorem dense [SigmaConnected X] {g : X → Y} (hg : Continuous g) (hd : DenseRange g) :
    SigmaConnected Y := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have h : ∀ s t, f (g s) = f (g t) :=
    SigmaConnected.out (f ∘ g) (fun n ↦ (hf n).preimage hg)
  apply hd.induction_on (p := fun z ↦ f z = f y) x (hf _)
  intro s
  exact (hd.induction_on (p := fun z ↦ f z = f (g s)) y (hf _) (fun t ↦ h t s)).symm

/-- Invariance of sigma connectedness. -/
theorem sigma_iff (e : X ≃ₜ Y) : SigmaConnected X ↔ SigmaConnected Y :=
  ⟨fun _ ↦ dense e.continuous e.surjective.denseRange,
    fun _ ↦ dense e.symm.continuous e.symm.surjective.denseRange⟩

/-- A partition by nonempty disjoint closed sets contradicts sigma connectedness. -/
theorem partition {I : Type*} [Countable I] [Nontrivial I]
    (F : I → Set X) (hc : ∀ i, IsClosed (F i)) (hd : Pairwise (Function.onFun Disjoint F))
    (hu : ∀ x, ∃ i, x ∈ F i) (hn : ∀ i, (F i).Nonempty) : ¬SigmaConnected X := by
  intro h
  choose f hf using hu
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat I
  have he {x : X} {i} (hx : x ∈ F i) : f x = i := by
    by_contra hne
    exact disjoint_left.mp (hd hne) (hf _) hx
  have hcl (n) : IsClosed {x | (g ∘ f) x = n} := by
    by_cases h : n ∈ range g
    · obtain ⟨i, rfl⟩ := h
      have heq : {x | (g ∘ f) x = g i} = F i := by
        ext x
        exact ⟨fun h ↦ hg h ▸ hf x, fun hx ↦ congrArg g (he hx)⟩
      rw [heq]
      exact hc i
    · rw [show {x | (g ∘ f) x = n} = ∅ from eq_empty_iff_forall_notMem.mpr fun x hx ↦ h ⟨f x, hx⟩]
      exact isClosed_empty
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  obtain ⟨x, hx⟩ := hn i
  obtain ⟨y, hy⟩ := hn j
  exact hij ((he hx).symm.trans ((hg (h.out _ hcl x y)).trans (he hy)))

/-- A clopen separation gives a partition into two closed sets. -/
theorem connected [SigmaConnected X] : PreconnectedSpace X := by
  apply preconnectedSpace_iff_clopen.mpr
  intro A ha
  by_contra! hn
  let F : Bool → Set X := fun b ↦ if b then A else Aᶜ
  apply partition F _ _ _ _ (inferInstance : SigmaConnected X)
  · rintro (_ | _)
    · exact ha.2.isClosed_compl
    · exact ha.1
  · rintro (_ | _) (_ | _) h <;> simp_all [F, Function.onFun, disjoint_left]
  · intro x
    by_cases hx : x ∈ A
    · exact ⟨true, hx⟩
    · exact ⟨false, hx⟩
  · rintro (_ | _)
    · exact ne_empty_iff_nonempty.mp (mt compl_empty_iff.mp hn.2)
    · exact hn.1

/-- Sierpiński's theorem for compact connected Hausdorff spaces. -/
theorem compact [CompactSpace X] [PreconnectedSpace X] [T2Space X] : SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have hd : Pairwise (Function.onFun Disjoint (fun n ↦ {x | f x = n})) :=
    fun _ _ h ↦ disjoint_left.mpr fun _ ha hb ↦ h (ha.symm.trans hb)
  have hu : ⋃ n, {x | f x = n} = univ :=
    iUnion_eq_univ_iff.mpr fun x ↦ ⟨f x, rfl⟩
  exact PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ hf hd hu
    ⟨x, rfl⟩ ⟨y, rfl⟩

/-- Closed fibres are constant along paths. -/
theorem along {f : X → ℕ} (hf : ∀ n, IsClosed {x | f x = n}) {x y : X} (h : Joined x y) :
    f x = f y := by
  obtain ⟨p⟩ := h
  have : SigmaConnected unitInterval := compact
  simpa using this.out (f ∘ p) (fun n ↦ (hf n).preimage p.continuous) 0 1

/-- Path connected spaces admit no nontrivial countable closed partition. -/
theorem path [PathPreconnectedSpace X] : SigmaConnected X :=
  ⟨fun _ hf x y ↦ along hf (PathPreconnectedSpace.joined x y)⟩

/-- A dense path connected part suffices. -/
theorem dense_part {A B : Set X} (h : A ⊆ B) (ha : IsPathConnected A) (hb : B ⊆ closure A) :
    SigmaConnected B := by
  have : PathConnectedSpace A := isPathConnected_iff_pathConnectedSpace.mp ha
  have : SigmaConnected A := path
  exact dense (continuous_inclusion h) ((denseRange_inclusion_iff h).mpr hb)

/-- A dense graph in the topologist's sine curve. -/
theorem sine : SigmaConnected TopologistsSineCurve := by
  apply dense_part (A := SineCurves.graph) (subset_insert _ _) SineCurves.isPathConnected_graph
  rw [SineCurves.closure_graph, ← SineCurves.closure_sineCurve]
  exact subset_closure

open Broom in
/-- The bristles have dense union. -/
theorem broom : SigmaConnected InfiniteBroom := by
  apply dense_part (A := bristles) subset_union_left isPathConnected_bristles
  rw [closure_bristles]
  exact infiniteBroom_subset

open NestedAngles in
/-- The angles have a common apex. -/
theorem nested : SigmaConnected NestedAngles := by
  apply dense_part (A := angles) subset_union_left _
    (union_subset subset_closure axis_subset_closure)
  refine ⟨(0, 1), mem_iUnion.mpr ⟨0, Or.inl (apex_mem_segment _)⟩, fun y hy ↦ ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp hy
  have h := (isPathConnected_segment m).union (isPathConnected_halfLine m) ⟨_, corner_mem m⟩
  exact (h.joinedIn _ (Or.inl (apex_mem_segment m)) y hm).mono (fun _ h ↦ mem_iUnion.mpr ⟨m, h⟩)

/-- The real line is dense after adding the cocountable point. -/
theorem reals : SigmaConnected RealsCocountablePoint := by
  have : SigmaConnected ℝ := path
  exact dense RealsCocountablePoint.continuous_ofReal RealsCocountablePoint.dense_range_ofReal

open InfiniteCage in
/-- The compact pieces are a nontrivial countable partition. -/
theorem cage : ¬SigmaConnected InfiniteCage := by
  apply partition (fun n ↦ Subtype.val ⁻¹' piece n) (fun n ↦
    (isClosed_piece n).preimage continuous_subtypeVal)
  · exact fun _ _ h ↦ (pairwise_disjoint_piece h).preimage _
  · intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp x.property
    exact ⟨n, hn⟩
  · intro n
    obtain ⟨p, hp⟩ := (isPathConnected_piece n).nonempty
    exact ⟨⟨p, mem_iUnion.mpr ⟨n, hp⟩⟩, hp⟩

open WheelDetachedSpokes in
/-- The hub and the spokes are countably many disjoint compact pieces. -/
theorem wheel : ¬SigmaConnected WheelDetachedSpokes := by
  let F : Option ℕ → Set (ℝ × ℝ) := fun i ↦ Option.elim i {0} spoke
  have hd : Pairwise (Function.onFun Disjoint F) := by
    have h (i : ℕ) : Disjoint (F none) (F (some i)) := by
      apply disjoint_left.mpr
      rintro _ rfl hi
      have := sqNorm_pos_of_mem_spoke (n := i) hi
      norm_num [sqNorm] at this
    rintro (_ | i) (_ | j) hij
    · exact (hij rfl).elim
    · exact h j
    · exact (h i).symm
    · exact disjoint_spoke (fun he ↦ hij (congrArg some he))
  apply partition (fun i ↦ Subtype.val ⁻¹' F i)
  · rintro (_ | i)
    · exact isClosed_singleton.preimage continuous_subtypeVal
    · exact (isCompact_spoke i).isClosed.preimage continuous_subtypeVal
  · exact fun _ _ hij ↦ (hd hij).preimage _
  · rintro ⟨p, hp⟩
    rcases hp with hp | hp
    · exact ⟨none, hp⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    exact ⟨some i, hi⟩
  · rintro (_ | i)
    · exact ⟨hub, rfl⟩
    · exact ⟨ptW i 1 ⟨half_pow_le_one _, le_rfl⟩, pt_one_mem_spoke i⟩

/-- Finite unions of closed fibres are closed. -/
private theorem finite_labels [PreconnectedSpace X] (f : X → ℕ)
    (hf : ∀ n, IsClosed {x | f x = n}) (hr : (range f).Finite) (x y : X) : f x = f y := by
  have he : {z | f z = f x}ᶜ = ⋃ n ∈ range f \ {f x}, {z | f z = n} := by
    ext z
    exact ⟨fun h ↦ mem_iUnion₂.mpr ⟨f z, ⟨mem_range_self _, h⟩, rfl⟩,
      fun h he ↦ by
        obtain ⟨n, hn, hz⟩ := mem_iUnion₂.mp h
        exact hn.2 (hz.symm.trans he)⟩
  have hc : IsClopen {z | f z = f x} := by
    refine ⟨hf _, isClosed_compl_iff.mp ?_⟩
    rw [he]
    exact hr.sdiff.isClosed_biUnion fun n _ ↦ hf n
  have h := (isClopen_iff.mp hc).resolve_left (show {z | f z = f x}.Nonempty from ⟨x, rfl⟩).ne_empty
  exact (show f y = f x from Set.eq_univ_iff_forall.mp h y).symm

/-- A change of topology confined to the origin leaves only three possible
labels: those on the two open rays and that at zero. -/
theorem real_split [PreconnectedSpace X] (e : ℝ ≃ X)
    (h : ∀ {x : ℝ}, x ≠ 0 → ContinuousAt e x) : SigmaConnected X := by
  refine ⟨fun f hf ↦ finite_labels f hf ?_⟩
  have hh (A : Set ℝ) (ha : IsPathConnected A) (hn : (0 : ℝ) ∉ A)
      (x y : ℝ) (hx : x ∈ A) (hy : y ∈ A) : f (e x) = f (e y) := by
    have hc : ContinuousOn e A := fun z hz ↦
      (h (fun he ↦ hn (he ▸ hz))).continuousWithinAt
    have ht := ha.image' hc
    exact along hf (ht.joinedIn _ (mem_image_of_mem e hx) _ (mem_image_of_mem e hy)).joined
  apply (show ({f (e 0), f (e 1), f (e (-1))} : Set ℕ).Finite by simp).subset
  rintro _ ⟨z, rfl⟩
  obtain ⟨x, rfl⟩ := e.surjective z
  rcases lt_trichotomy x 0 with hx | rfl | hx
  · exact Or.inr (Or.inr (hh (Iio 0) ((convex_Iio _).isPathConnected nonempty_Iio)
      (lt_irrefl _) x (-1) hx neg_one_lt_zero))
  · exact Or.inl rfl
  · exact Or.inr (Or.inl (hh (Ioi 0) ((convex_Ioi _).isPathConnected nonempty_Ioi)
      (lt_irrefl _) x 1 hx zero_lt_one))

/-- The K-topology leaves the two open rays unchanged. -/
theorem kTopology : SigmaConnected KTopology := by
  have := KTopology.preconnectedSpace
  exact real_split KTopology.toReal.symm KTopology.continuousAt_toReal_symm

/-- The deleted intervals change neighbourhoods only at zero. -/
theorem deletedIntervals : SigmaConnected DeletedSequenceOfIntervals := by
  have := DeletedSequenceOfIntervals.preconnectedSpace
  exact real_split DeletedSequenceOfIntervals.toReal.symm
    DeletedSequenceOfIntervals.continuousAt_toReal_symm

/-- Proper closed subsets of an uncountable cocountable space cannot cover it countably. -/
theorem cocountable {Z : Type*} [Uncountable Z] : SigmaConnected (CocountableTopology Z) := by
  refine ⟨fun f hf x y ↦ ?_⟩
  by_cases h : ∃ n, {z | f z = n} = univ
  · obtain ⟨n, hn⟩ := h
    have he (a) : f a = n := eq_univ_iff_forall.mp hn a
    exact (he x).trans (he y).symm
  have hc (n) : {z | f z = n}.Countable :=
    (CocountableTopology.isClosed_iff.mp (hf n)).resolve_left fun he ↦ h ⟨n, he⟩
  have : Uncountable (CocountableTopology Z) := CocountableTopology.of.injective.uncountable
  exact (not_countable_univ ((countable_iUnion hc).mono
    (fun z _ ↦ mem_iUnion.mpr ⟨f z, rfl⟩))).elim

/-- Products preserve sigma connectedness. -/
theorem prod [SigmaConnected X] [SigmaConnected Y] : SigmaConnected (X × Y) := by
  refine ⟨fun f hf x y ↦ ?_⟩
  exact (SigmaConnected.out (fun a ↦ f (a, x.2))
    (fun n ↦ (hf n).preimage (continuous_id.prodMk continuous_const)) x.1 y.1).trans
      (SigmaConnected.out (fun b ↦ f (y.1, b))
        (fun n ↦ (hf n).preimage (continuous_const.prodMk continuous_id)) x.2 y.2)

/-- A proper nonempty countable open subset of a T₁ space gives a closed partition. -/
theorem countable_open [T1Space X] {A : Set X} (ha : IsOpen A) (hc : A.Countable)
    (hn : A.Nonempty) (hne : Aᶜ.Nonempty) : ¬SigmaConnected X := by
  have : Countable A := hc.to_subtype
  have : Nonempty A := hn.to_subtype
  let F : Option A → Set X := fun i ↦ Option.elim i Aᶜ fun x ↦ {x.val}
  apply partition F
  · rintro (_ | i)
    · exact ha.isClosed_compl
    · exact isClosed_singleton
  · rintro (_ | i) (_ | j) h
    · exact (h rfl).elim
    · exact disjoint_left.mpr fun _ hx hy ↦ hx (hy.symm ▸ j.property)
    · exact disjoint_left.mpr fun _ hx hy ↦ hy (hx.symm ▸ i.property)
    · exact disjoint_left.mpr fun _ hx hy ↦ h (congrArg some (Subtype.ext (hx.symm.trans hy)))
  · intro x
    by_cases hx : x ∈ A
    · exact ⟨some ⟨x, hx⟩, rfl⟩
    · exact ⟨none, hx⟩
  · rintro (_ | i)
    · exact hne
    · exact singleton_nonempty _

private theorem rational_open [T1Space X] (e : X ≃ ℝ)
    (ho : IsOpen (e ⁻¹' range ((↑) : ℚ → ℝ))) : ¬SigmaConnected X := by
  have hc := (countable_range ((↑) : ℚ → ℝ)).preimage e.injective
  apply countable_open ho hc
  · exact ⟨e.symm 0, by simp⟩
  · by_contra h
    have hu : univ ⊆ e ⁻¹' range ((↑) : ℚ → ℝ) := fun x _ ↦ by_contra fun hx ↦ h ⟨x, hx⟩
    exact @not_countable_univ X (e.symm.injective.uncountable) (hc.mono hu)

/-- The rational points form a countable open set. -/
theorem indiscrete : ¬SigmaConnected IndiscreteRationalExtension :=
  rational_open IndiscreteExtension.toReal IndiscreteExtension.isOpen_preimage

/-- The rational points form a countable open set. -/
theorem pointed : ¬SigmaConnected PointedRationalExtension :=
  rational_open PointedExtension.toReal PointedExtension.isOpen_preimage

private theorem base {Z I : Type*} [LinearOrder I] [WellFoundedLT I] [Nonempty I]
    {l : Filter Z} (B : I → Set Z) (hm : ∀ i, B i ∈ l)
    (hc : ∀ U ∈ l, ∃ i, B i ⊆ U) (ha : Antitone B) : Based l := by
  apply based (B := B)
  refine ⟨hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩, ha⟩
  · obtain ⟨i, hi⟩ := hc U hu
    exact ⟨i, trivial, hi⟩
  · exact fun ⟨i, _, hi⟩ ↦ mem_of_superset (hm i) hi

open LexicographicIntegerOmegaOne in
/-- Initial segments of the coordinates give decreasing bases. -/
theorem lex : WellBased LexicographicIntegerOmegaOne := by
  refine ⟨fun x ↦ based (B := cylinder x) ⟨nhds_basis x, ?_⟩⟩
  exact fun _ _ h _ hy i hi ↦ hy i (hi.trans_le h)

private theorem finite_point [FirstCountableTopology X] (x : X) :
    (𝓝 (x : OnePoint X)).IsCountablyGenerated := by
  rw [← OnePoint.isOpenEmbedding_coe.map_nhds_eq x]
  infer_instance

private theorem onePoint {Z : Type*} [LinearOrder Z] [TopologicalSpace Z] [OrderTopology Z]
    [OrderBot Z] [CompactIccSpace Z] [FirstCountableTopology Z]
    (f : OmegaOne → Z) (hm : Monotone f) (hc : ∀ x, ∃ a, x ≤ f a) :
    WellBased (OnePoint Z) := by
  refine ⟨fun x ↦ ?_⟩
  induction x using OnePoint.rec with
  | coe x =>
    have := finite_point x
    exact based_countable _
  | infty =>
    apply base (fun a ↦ (↑) '' (Iic (f a))ᶜ ∪ {∞})
    · intro a
      exact OnePoint.hasBasis_nhds_infty.mem_of_mem (i := Iic (f a))
        ⟨isClosed_Iic, by rw [← Icc_bot]; exact isCompact_Icc⟩
    · intro U hu
      obtain ⟨K, ⟨_, hk⟩, h⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hu
      obtain ⟨b, hb⟩ := hk.bddAbove
      obtain ⟨a, ha⟩ := hc b
      exact ⟨a, Subset.trans (union_subset_union (image_mono
        (compl_subset_compl.mpr fun z hz ↦ (hb hz).trans ha)) subset_rfl) h⟩
    · exact fun _ _ h ↦ union_subset_union (image_mono
        (compl_subset_compl.mpr (Iic_subset_Iic.mpr (hm h)))) subset_rfl

/-- Tails at the first uncountable ordinal. -/
theorem omega : WellBased (OnePoint OmegaOne) := onePoint id monotone_id fun x ↦ ⟨x, le_rfl⟩

/-- The ordinal points are cofinal in the long ray. -/
theorem closedLong : WellBased (OnePoint LongRay) :=
  onePoint LongRay.ofOmegaOne LongRay.strictMono_ofOmegaOne.monotone
    fun p ↦ ⟨Order.succ (ofLex p).1, (LongRay.lt_toLex_succ p).le⟩

/-- The two charts give well-ordered bases at both copies of the endpoint. -/
theorem doubled : WellBased (WithOrigins (OnePoint OmegaOne) ∞ Bool) := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk p
  rw [WithOrigins.nhds_mk]
  exact (omega.out x).map _

/-- Countable exceptional sets are bounded in the first uncountable ordinal. -/
theorem fort : WellBased (Fortissimo OmegaOne) := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | coe a =>
    rw [Fortissimo.nhds_some]
    exact based_countable _
  | point =>
    apply base (fun a : OmegaOne ↦ (Fortissimo.some '' Iic a)ᶜ)
    · intro a
      refine Fortissimo.mem_nhds_point_iff.mpr ⟨?_, ?_⟩
      · rintro ⟨y, _, hy⟩
        cases hy
      · exact (OmegaOne.countable_Iic a).mono fun y hy ↦ by
          obtain ⟨z, hz, he⟩ := not_not.mp hy
          exact (Option.some.inj he) ▸ hz
    · intro U hu
      obtain ⟨hp, hc⟩ := Fortissimo.mem_nhds_point_iff.mp hu
      obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
      refine ⟨a, fun y hy ↦ ?_⟩
      cases y with
      | point => exact hp
      | coe y => exact by_contra fun h ↦ hy ⟨y, ha h, rfl⟩
    · exact fun _ _ h ↦ compl_subset_compl.mpr (image_mono (Iic_subset_Iic.mpr h))

open FortissimoSierpinski in
/-- At the nonisolated point all neighbourhoods contain the second special point. -/
theorem fortS : WellBased FortissimoSierpinski := by
  refine ⟨fun x ↦ ?_⟩
  by_cases hx : x = p
  · subst x
    apply base (fun a : OmegaOne ↦ (pt '' Iic a)ᶜ)
    · intro a
      apply (isClosed_image_pt (OmegaOne.countable_Iic a)).isOpen_compl.mem_nhds
      rintro ⟨_, _, h⟩
      cases h
    · intro U hu
      obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
      obtain ⟨hq, hc⟩ := (FortissimoSierpinski.isOpen_iff.mp ho) hp
      obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
      refine ⟨a, fun y hy ↦ hv ?_⟩
      cases y with
      | p => exact hp
      | q => exact hq
      | pt y => exact by_contra fun h ↦ hy ⟨y, ha h, rfl⟩
    · exact fun _ _ h ↦ compl_subset_compl.mpr (image_mono (Iic_subset_Iic.mpr h))
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_singleton_of_ne hx)]
    exact based_countable _

private theorem nat_first : FirstCountableTopology (OnePoint ℕ) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | coe n => exact finite_point n
  | infty =>
    rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
    infer_instance

private theorem deleted [WellBased X] (p : X)
    (h : ∀ x : X, x ≠ p → (𝓝 x).IsCountablyGenerated) :
    WellBased ↥({(p, ∞)}ᶜ : Set (X × OnePoint ℕ)) := by
  refine ⟨fun ⟨⟨x, y⟩, he⟩ ↦ ?_⟩
  rw [nhds_subtype, nhds_prod_eq]
  apply Based.comap
  by_cases hx : x = p
  · subst x
    induction y using OnePoint.rec with
    | infty => exact False.elim (he rfl)
    | coe n =>
      rw [← OnePoint.isOpenEmbedding_coe.map_nhds_eq n, nhds_discrete ℕ, map_pure, prod_pure]
      exact (WellBased.out p).map _
  · have := h x hx
    have := nat_first
    have : (𝓝 y).IsCountablyGenerated := inferInstance
    exact based_countable _

/-- Away from the deleted corner the two local characters are compatible. -/
theorem deletedT : WellBased DeletedTychonoffPlank := by
  have := omega
  apply deleted (∞ : OnePoint OmegaOne)
  intro x hx
  induction x using OnePoint.rec with
  | infty => exact False.elim (hx rfl)
  | coe x => exact finite_point x

/-- Away from the deleted corner at least one coordinate is isolated. -/
theorem deletedD : WellBased DeletedDieudonnePlank := by
  have := fort
  apply deleted (Fortissimo.point : Fortissimo OmegaOne)
  intro x hx
  cases x with
  | point => exact False.elim (hx rfl)
  | coe x =>
    rw [Fortissimo.nhds_some]
    infer_instance

private theorem inter {Z I : Type*} {l : Filter Z} (h : Based l)
    (hn : ¬l.IsCountablyGenerated) [Countable I] {U : I → Set Z} (hu : ∀ i, U i ∈ l) :
    (⋂ i, U i) ∈ l := by
  obtain ⟨J, _, _, _, B, hb⟩ := h
  choose k hk using fun i ↦ hb.mem_iff.mp (hu i)
  by_cases hc : ∀ j, ∃ i, j ≤ k i
  · exfalso
    apply hn
    have h' : l.HasBasis (fun _ : I ↦ True) (B ∘ k) := by
      refine hasBasis_iff.mpr fun V ↦ ⟨fun hv ↦ ?_, ?_⟩
      · obtain ⟨j, hj⟩ := hb.mem_iff.mp hv
        obtain ⟨i, hi⟩ := hc j
        exact ⟨i, trivial, (hb.antitone hi).trans hj⟩
      · exact fun ⟨i, _, hi⟩ ↦ mem_of_superset (hb.mem _) hi
    exact h'.isCountablyGenerated
  push Not at hc
  obtain ⟨j, hj⟩ := hc
  exact mem_of_superset (hb.mem j) (subset_iInter fun i ↦ (hb.antitone (hj i).le).trans (hk i))

private theorem countable_point {x : X} (h : Based (𝓝 x))
    {A : Set X} (hc : A.Countable) (hx : x ∈ closure A)
    (he : ∀ y ∈ A, ∃ U ∈ 𝓝 x, y ∉ U) : (𝓝 x).IsCountablyGenerated := by
  by_contra hn
  choose U hu hy using fun y : A ↦ he y y.property
  have := hc.to_subtype
  obtain ⟨y, h1, h2⟩ := mem_closure_iff_nhds.mp hx _ (inter h hn hu)
  exact hy ⟨y, h2⟩ (mem_iInter.mp h1 _)

/-- With countable tightness every well-ordered base can be replaced by a countable one. -/
theorem tight [WellBased X] [CountablyTightSpace X] : FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  let A := {y : X | ∃ U ∈ 𝓝 x, y ∉ U}
  by_cases hx : x ∈ closure A
  · obtain ⟨C, hC, hc, he⟩ := CountablyTightSpace.out _ _ hx
    exact countable_point (WellBased.out x) hc he fun _ hy ↦ hC hy
  · have hb : (𝓝 x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ Aᶜ) := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ⟨(), trivial, fun y hy ↦ ?_⟩, ?_⟩
      · exact by_contra fun h ↦ hy ⟨U, hu, h⟩
      · exact fun ⟨_, _, h⟩ ↦ mem_of_superset
          (mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hx)
          (compl_subset_compl.mpr subset_closure)) h
    exact hb.isCountablyGenerated

open OmegaOnePlusOnePlusReverseOmega in
/-- Countable approach from the right is incompatible with uncountable left character. -/
theorem reverse : ¬WellBased OmegaOnePlusOnePlusReverseOmega := by
  intro h
  apply not_isCountablyGenerated_nhds_top
  apply countable_point (h.out _) (countable_range ofNat)
    (mem_closure_of_tendsto tendsto_ofNat (Eventually.of_forall (fun _ ↦ mem_range_self _)))
  rintro _ ⟨n, rfl⟩
  exact ⟨_, isClosed_singleton.isOpen_compl.mem_nhds (ofTop_ne_ofNat), fun h ↦ h rfl⟩

open OpenLongRay in
/-- The short end yields a countable set accumulating at infinity. -/
theorem circle : ¬WellBased (OnePoint OpenLongRay) := by
  intro h
  apply LongCircle.not_sequentialSpace
  suffices FirstCountableTopology (OnePoint OpenLongRay) by infer_instance
  refine ⟨fun p ↦ ?_⟩
  induction p using OnePoint.rec with
  | coe x => exact finite_point x
  | infty =>
    apply countable_point (h.out _) ((countable_range r).image (↑))
    · apply LongCircle.infty_mem_closure
      intro a b
      obtain ⟨n, hn⟩ := exists_r_lt a
      exact ⟨_, mem_range_self n, fun h ↦ hn.not_ge h.1⟩
    · rintro _ ⟨x, _, rfl⟩
      exact ⟨_, isClosed_singleton.isOpen_compl.mem_nhds (OnePoint.infty_ne_coe x),
        fun h ↦ h rfl⟩

/-- A countable first-countable second factor preserves pseudoradiality of well-based spaces. -/
theorem plank [WellBased X] [Countable Y] [FirstCountableTopology Y] :
    Pseudo (X × Y) := by
  have : Pseudo X := by have := radial (X := X); exact pseudo_radial
  have : Pseudo Y := pseudo_seq
  refine ⟨fun A h ↦ isClosed_of_closure_subset fun ⟨x, y⟩ hx ↦ ?_⟩
  by_cases hc : (𝓝 x).IsCountablyGenerated
  · have hc' : (𝓝 (x, y)).IsCountablyGenerated := by rw [nhds_prod_eq]; infer_instance
    obtain ⟨S, _, _, _, hs, ht⟩ := (based_countable _).radial hx
    exact h S hs _ ht
  by_contra he
  let V := ((Prod.mk x) ⁻¹' A)ᶜ
  have hv : V ∈ 𝓝 y :=
    (Pseudo.out _ (h.preimage (continuous_const.prodMk continuous_id))).isOpen_compl.mem_nhds he
  let U : V → Set X := fun v ↦ ((fun z ↦ (z, v.val)) ⁻¹' A)ᶜ
  have hu (v : V) : U v ∈ 𝓝 x :=
    (Pseudo.out _ (h.preimage (continuous_id.prodMk continuous_const))).isOpen_compl.mem_nhds
      v.property
  obtain ⟨⟨z, v⟩, ⟨hz, hv'⟩, hzv⟩ :=
    mem_closure_iff_nhds.mp hx _ (prod_mem_nhds (inter (WellBased.out x) hc hu) hv)
  exact mem_iInter.mp hz ⟨v, hv'⟩ hzv

private theorem ordinal_product [WellBased X] :
    Pseudo (X × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have := nat_first
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  exact (pseudo_iff ((Homeomorph.refl X).prodCongr
    TychonoffPlank.natHomeomorphIio)).mp plank

/-- Pseudoradiality of the full Tychonoff plank. -/
theorem tych : Pseudo (OnePoint OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have := omega
  exact ordinal_product

/-- Pseudoradiality of the Dieudonné plank of cardinality aleph one. -/
theorem dieudonne : Pseudo DieudonnePlankCardinality.AlephOnePlank := by
  have := fort
  exact ordinal_product (X := Fortissimo OmegaOne)

open Cardinal

private theorem mkOmega : #OmegaOne = ℵ₁ := by
  unfold OmegaOne
  rw [mk_toType, Ordinal.card_omega]

private theorem inject_omega (Z : Type) [Uncountable Z] : Nonempty (OmegaOne ↪ Z) := by
  change #OmegaOne ≤ #Z
  rw [mkOmega, aleph_one_le_iff]
  exact aleph0_lt_mk

open RealsCocountablePoint in
/-- Uncountably many real points give a transfinite sequence converging to infinity. -/
theorem pseudo_reals : Pseudo RealsCocountablePoint := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp (RealsCocountablePoint.isOpen_iff.mpr ⟨?_, ?_⟩)⟩
  · exact ((pseudo_seq (X := ℝ)).out _ (ha.preimage continuous_ofReal)).isOpen_compl
  · intro hi
    rw [preimage_compl, compl_compl]
    by_contra hc
    have : Uncountable ↥(ofReal ⁻¹' A) := not_countable_iff.mp hc
    obtain ⟨e⟩ := inject_omega ↥(ofReal ⁻¹' A)
    apply hi
    apply ha.mem (f := fun i ↦ ofReal (e i)) (fun i ↦ (e i).property)
    apply tendsto_nhds.mpr
    intro U hu hU
    have he := ((RealsCocountablePoint.isOpen_iff.mp hu).2 hU).preimage
      (Subtype.val_injective.comp e.injective)
    obtain ⟨a, h⟩ := OmegaOne.bddAbove_of_countable he
    exact (eventually_gt_atTop a).mono fun i hi ↦ by_contra fun hn ↦ hi.not_ge (h hn)

open FortissimoCardinalities in
/-- A chain of countable exceptional sets cannot cover aleph two points. -/
theorem fortTwo : ¬WellBased (Fortissimo AlephTwo) := by
  intro h
  have := alephTwo_uncountable
  obtain ⟨e⟩ := inject_omega AlephTwo
  obtain ⟨I, _, _, _, B, hb⟩ := h.out Fortissimo.point
  let C : I → Set AlephTwo := fun i ↦ (Fortissimo.some ⁻¹' B i)ᶜ
  have hc (i) : (C i).Countable := (Fortissimo.mem_nhds_point_iff.mp (hb.mem i)).2
  have hall (x : AlephTwo) : ∃ i, x ∈ C i := by
    obtain ⟨i, hi⟩ := hb.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
      (show Fortissimo.point ≠ Fortissimo.some x from fun h ↦ by cases h))
    exact ⟨i, fun hx ↦ hi hx rfl⟩
  choose k hk using fun a ↦ hall (e a)
  have hu : (⋃ a, C (k a)) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, hi⟩ := hall x
    obtain ⟨a, ha⟩ : ∃ a, e a ∉ C i := by
      by_contra! hn
      have hc := (hc i).preimage e.injective
      rw [show e ⁻¹' C i = Set.univ from eq_univ_of_forall hn] at hc
      exact not_countable (countable_univ_iff.mp hc)
    refine mem_iUnion.mpr ⟨a, fun h ↦ hi (hb.antitone ?_ h)⟩
    exact le_of_not_ge fun h ↦ ha fun he ↦ hk a (hb.antitone h he)
  have hle : #AlephTwo ≤ ℵ₁ := by
    have hl := mk_iUnion_le fun a ↦ C (k a)
    rw [hu, mk_univ, mkOmega] at hl
    apply hl.trans
    apply le_trans (mul_le_mul_right (show (⨆ a, #(C (k a))) ≤ ℵ₁ from ?_) ℵ₁)
    · exact (mul_eq_self (aleph0_le_aleph _)).le
    · exact ciSup_le' fun a ↦ (mk_le_aleph0_iff.mpr (hc (k a))).trans (aleph0_le_aleph _)
  rw [AlephTwo, mk_toType, Ordinal.card_omega] at hle
  exact (aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 from one_lt_two)).not_ge hle


open DoubleJones in
/-- Copies of the same local base can be used simultaneously at all lifts of a point. -/
theorem screw [WellBased X] (d : DoubleJones.Data X) : WellBased (Space d) := by
  refine ⟨fun p ↦ ?_⟩
  cases p with
  | neg =>
    have h : (𝓝 (Space.neg : Space d)).HasBasis (fun _ : ℤ ↦ True) d.lowerTail := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
      · obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
        obtain ⟨n, hn⟩ := (d.isOpen_iff.mp ho).2.1 hp
        refine ⟨n, trivial, insert_subset (hv hp) ?_⟩
        exact iUnion₂_subset fun m hm ↦ range_subset_iff.mpr fun x ↦ hv (hn m hm x)
      · exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (d.lowerTail_mem_nhds n) hn
    have := h.isCountablyGenerated
    exact based_countable _
  | pos =>
    have h : (𝓝 (Space.pos : Space d)).HasBasis (fun _ : ℤ ↦ True) d.upperTail := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
      · obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
        obtain ⟨n, hn⟩ := (d.isOpen_iff.mp ho).2.2 hp
        refine ⟨n, trivial, insert_subset (hv hp) ?_⟩
        exact iUnion₂_subset fun m hm ↦ range_subset_iff.mpr fun x ↦ hv (hn m hm x)
      · exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (d.upperTail_mem_nhds n) hn
    have := h.isCountablyGenerated
    exact based_countable _
  | point k x =>
    obtain ⟨I, _, _, _, B, hb⟩ := WellBased.out x
    let F := {n | d.chart n x = Space.point k x}
    have hf : F.Finite := (d.finite_fibre (Space.point k x)).preimage
      (f := fun n ↦ Raw.layer n x) (fun _ _ _ _ h ↦ (Raw.layer.inj h).1)
    apply base (fun i ↦ ⋃ n ∈ F, d.chart n '' B i)
    · intro i
      let V := ⋃ n ∈ F, Raw.layer n '' interior (B i)
      have hv : IsOpen V := isOpen_biUnion fun n _ ↦
        Raw.isOpenMap_layer n _ isOpen_interior
      have hx : Space.point k x ∉ d.quotient '' Vᶜ := by
        rintro ⟨z, hz, he⟩
        cases z with
        | neg | pos => cases he
        | layer n y =>
          obtain ⟨_, rfl⟩ := Space.point.inj he
          exact hz (mem_iUnion₂.mpr ⟨n, he, _, mem_interior_iff_mem_nhds.mpr (hb.mem i), rfl⟩)
      refine mem_of_superset ((d.isClosedMap _ hv.isClosed_compl).isOpen_compl.mem_nhds hx) ?_
      intro p hp
      obtain ⟨z, rfl⟩ := d.surjective_quotient p
      have hz : z ∈ V := by_contra fun h ↦ hp ⟨z, h, rfl⟩
      obtain ⟨n, hn, y, hy, rfl⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion₂.mpr ⟨n, hn, y, interior_subset hy, rfl⟩
    · intro U hu
      have h : (⋂ n ∈ F, d.chart n ⁻¹' U) ∈ 𝓝 x := by
        apply (biInter_mem hf).mpr
        intro n hn
        apply (d.continuous_chart n).continuousAt.preimage_mem_nhds
        rwa [show d.chart n x = Space.point k x from hn]
      obtain ⟨i, hi⟩ := hb.mem_iff.mp h
      exact ⟨i, iUnion₂_subset fun n hn ↦ image_subset_iff.mpr
        fun y hy ↦ mem_iInter₂.mp (hi hy) n hn⟩
    · exact fun _ _ h ↦ iUnion₂_mono fun _ _ ↦ image_mono (hb.antitone h)

/-- The Tychonoff corkscrew inherits its bases from the deleted plank. -/
theorem corkscrew : WellBased TychonoffCorkscrew.Space := by
  have := deletedT
  exact screw _

/-- Restrict the well-ordered bases after deleting one end. -/
theorem deletedCork : WellBased DeletedTychonoffCorkscrew.Space := by
  have := corkscrew
  exact embedding IsEmbedding.subtypeVal

private theorem countable_closed {A : Set X} (hc : A.Countable) (ha : IsSeqClosed A) :
    ChainClosed A := by
  intro S hne ord hw hs y ht
  have := (hc.mono hs).to_subtype
  obtain ⟨s, hs'⟩ := exists_seq_tendsto (atTop : Filter S)
  exact ha (fun n ↦ hs (s n).property) (ht.comp hs')

open ArensFort in
/-- The power contains a countable nonclosed subset closed under transfinite limits. -/
theorem power : ¬Pseudo NaturalsContinuumPower := by
  classical
  intro h
  have he : Nonempty (Set ArensFort ↪ unitInterval) := by
    change #(Set ArensFort) ≤ #unitInterval
    rw [mk_set, mk_unitInterval, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  obtain ⟨e⟩ := he
  let U := Function.invFun e
  have hu : Function.Surjective U := Function.invFun_surjective e.injective
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat ArensFort
  let f : ArensFort → NaturalsContinuumPower := fun x t ↦
    if U t ∈ 𝓝 basePoint ∧ x ∉ U t then c x + 1 else 0
  have hz (x t) (ht : U t ∈ 𝓝 basePoint) : f x t = 0 ↔ x ∈ U t := by
    simp [f, ht]
  have hf : ContinuousAt f basePoint := by
    apply continuousAt_pi.mpr
    intro t
    apply tendsto_const_nhds.congr'
    by_cases ht : U t ∈ 𝓝 basePoint
    · filter_upwards [ht] with x hx
      exact ((hz _ t ht).mpr (mem_of_mem_nhds ht)).trans ((hz _ t ht).mpr hx).symm
    · exact Eventually.of_forall fun x ↦ by simp [f, ht]
  let A := f '' {basePoint}ᶜ
  have ha : ChainClosed A := by
    apply countable_closed ((to_countable _).image f)
    intro s y hs ht
    choose x hx hfx using hs
    have hl : Tendsto (fun n ↦ f (x n)) atTop (𝓝 y) := by
      simp_rw [hfx]
      exact ht
    have hi (t) : ∀ᶠ n in atTop, f (x n) t = y t :=
      ((continuous_apply t).continuousAt.tendsto.comp hl)
        ((isOpen_discrete _).mem_nhds (mem_singleton (y t)))
    by_cases hy : ∀ t, y t = 0
    · exfalso
      apply not_tendsto_basePoint (x := x) hx
      apply tendsto_nhds.mpr
      intro V hv hp
      obtain ⟨t, rfl⟩ := hu V
      exact (hi t).mono fun n hn ↦ (hz _ t (hv.mem_nhds hp)).mp (hn.trans (hy t))
    push Not at hy
    obtain ⟨t, ht⟩ := hy
    have he (n) (hn : f (x n) t = y t) : c (x n) + 1 = y t := by
      unfold f at hn
      split at hn
      · exact hn
      · exact (ht hn.symm).elim
    obtain ⟨m, hm⟩ := (hi t).exists
    have hl' : y = f (x m) := tendsto_nhds_unique_of_eventuallyEq hl tendsto_const_nhds
      ((hi t).mono fun n hn ↦ congrArg f
        (hc (Nat.succ.inj ((he n hn).trans (he m hm).symm))))
    exact ⟨x m, hx m, hl'.symm⟩
  have hp := mem_closure_image hf basePoint_mem_closure_compl
  rw [(h.out A ha).closure_eq] at hp
  obtain ⟨x, hx, he⟩ := hp
  obtain ⟨t, ht⟩ := hu {x}ᶜ
  have hm : U t ∈ 𝓝 basePoint := ht.symm ▸ isClosed_singleton.isOpen_compl.mem_nhds
    (show basePoint ≠ x from Ne.symm hx)
  have hx' := (hz x t hm).mp ((congrFun he t).trans
    ((hz _ t hm).mpr (mem_of_mem_nhds hm)))
  rw [ht] at hx'
  exact hx' rfl

end TopologyByExample.RadialMore

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.ChainBases
section _Consolidated_014

/-!
# Bases in chains and selection in Cantor spaces

A well ordering of a nested system of open neighbourhoods extracts a decreasing
basis by discarding every set containing an earlier one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace HereditarilyConnectedSpace

variable {X : Type*} [TopologicalSpace X] [HereditarilyConnectedSpace X]

private structure Nbhd (x : X) where
  val : Set X
  property : IsOpen val ∧ x ∈ val

/-- A well-ordering of the neighbourhoods yields a well-ordered decreasing basis. -/
theorem wellBased_chain : RadialMore.WellBased X := by
  classical
  constructor
  intro x
  let A := Nbhd x
  let : LinearOrder A := WellOrderingRel.isWellOrder.linearOrder
  have : WellFoundedLT A := (WellOrderingRel.isWellOrder (α := A)).wf
  let J := {U : A | ∀ V : A, V < U → ¬V.val ⊆ U.val}
  have refineOpen (U : A) : ∃ V : J, V.val.val ⊆ U.val := by
    obtain ⟨V, hv, hm⟩ := wellFounded_lt.has_min {V : A | V.val ⊆ U.val} ⟨U, Subset.rfl⟩
    exact ⟨⟨V, fun W h h' ↦ hm W (h'.trans hv) h⟩, hv⟩
  obtain ⟨a, _⟩ := refineOpen ⟨univ, isOpen_univ, trivial⟩
  have : Nonempty J := ⟨a⟩
  have : WellFoundedLT J := InvImage.wf Subtype.val (wellFounded_lt (α := A))
  apply RadialMore.based (I := J) (B := fun j ↦ j.val.val)
  constructor
  · apply Filter.hasBasis_iff.mpr
    intro V
    refine ⟨fun h ↦ ?_, fun ⟨j, _, hj⟩ ↦
      mem_of_superset (j.val.property.1.mem_nhds j.val.property.2) hj⟩
    obtain ⟨U, hUV, ho, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨j, hj⟩ := refineOpen ⟨U, ho, hx⟩
    exact ⟨j, trivial, hj.trans hUV⟩
  · intro i j h
    rcases h.eq_or_lt with h | h
    · rw [h]
    exact (subset_or_subset i.val.property.1 j.val.property.1).resolve_left (j.property _ h)

/-- Principal upper sets are neighbourhoods of every strictly larger point. -/
theorem cSpace : CSpace X where
  exists_mem_interior_saturation U hu x hx := by
    by_cases h : ∀ y ∈ U, ∀ V : Set X, IsOpen V → x ∈ V → y ∈ V
    · refine ⟨x, hx, mem_interior_iff_mem_nhds.mpr
        (mem_of_superset (hu.mem_nhds hx) fun y hy ↦ ?_)⟩
      rw [saturation_singleton_eq]
      exact specLE_iff_forall_isOpen.mpr (h y hy)
    push Not at h
    obtain ⟨y, hy, V, hv, hxv, hyv⟩ := h
    refine ⟨y, hy, mem_interior_iff_mem_nhds.mpr
      (mem_of_superset (hv.mem_nhds hxv) fun z hz ↦ ?_)⟩
    rw [saturation_singleton_eq]
    exact specLE_iff_forall_isOpen.mpr fun W hw hyw ↦
      ((subset_or_subset hv hw).resolve_right fun he ↦ hyv (he hyw)) hz

end HereditarilyConnectedSpace

/-- Every diagonal through the rows can be excluded by testing one coordinate. -/
theorem CantorCubeTwoToC.not_alphaFour : ¬Alpha.Space .four Space := by
  obtain ⟨e⟩ := Alpha.codes
  have hi : Function.Injective (fun x : unitInterval ↦ ({x.val} : Set ℝ)) :=
    singleton_injective.comp Subtype.val_injective
  exact Alpha.power (e ∘ Function.invFun (fun x : unitInterval ↦ ({x.val} : Set ℝ)))
    (e.surjective.comp (Function.invFun_surjective hi))

/-- Cantor space maps continuously onto a nondegenerate real interval. -/
theorem cantor_not_rothberger : ¬CoverGames.Wins .point .one .sequence (ℕ → Bool) := by
  have : Nonempty (Icc (0 : ℝ) 5) := ⟨⟨0, le_rfl, by norm_num⟩⟩
  obtain ⟨f, hf, hs⟩ := exists_nat_bool_continuous_surjective_of_compact (Icc (0 : ℝ) 5)
  refine CoverGames.not_rothberger_of_interval (continuous_subtypeVal.comp hf) ?_
  intro x hx
  obtain ⟨y, hy⟩ := hs ⟨x, hx⟩
  exact ⟨y, congrArg Subtype.val hy⟩

/-- The degree-one Hurewicz theorem detects nontrivial abelian fundamental groups. -/
theorem simple_of_path_abelian_h1 {X : Type*} [TopologicalSpace X] [Nonempty X]
    [PathPreconnectedSpace X] [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X] :
    SimplyConnectedSpace X := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.RadialTests
section _Consolidated_015

/-!
# Pseudoradiality tests on two spaces with exceptional points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

open RadialMore

/-- If at most one point is nonisolated, pseudoradiality implies radiality. -/
theorem radial_of_single_exception {X : Type*} [TopologicalSpace X]
    (p : X) (ho : ∀ x, x ≠ p → IsOpen ({x} : Set X)) (h : Pseudo X) : RadialSpace X := by
  classical
  constructor
  intro A x hx
  by_contra hn
  have hxa : x ∉ A := by
    intro hm
    let S : Set X := {x}
    have : Nonempty S := ⟨⟨x, rfl⟩⟩
    let : LinearOrder S := linearOrderOfSTO WellOrderingRel
    have : WellFoundedLT S := IsWellOrder.wf (r := WellOrderingRel)
    refine hn ⟨S, inferInstance, inferInstance, inferInstance, singleton_subset_iff.mpr hm, ?_⟩
    exact tendsto_const_nhds.congr (fun i ↦ (show i.val = x from i.property).symm)
  have hxp : x = p := by
    by_contra hx'
    obtain ⟨y, he, hy⟩ := mem_closure_iff.mp hx _ (ho _ hx') rfl
    exact hxa ((show y = x from he) ▸ hy)
  subst p
  refine hxa (closure_minimal Subset.rfl (h.out A ?_) hx)
  intro S _ _ _ hs y ht
  by_cases hy : y = x
  · subst y
    exact (hn ⟨S, inferInstance, inferInstance, inferInstance, hs, ht⟩).elim
  obtain ⟨i, hi⟩ := (ht.eventually ((ho _ hy).eventually_mem rfl)).exists
  exact (show (i : X) = y from hi) ▸ hs i.property

namespace OmegaOneOmegaTwoPSpace

/-- The two-cardinal P-space has no other nonisolated point that could detect nonclosedness. -/
theorem not_pseudo : ¬Pseudo OmegaOneOmegaTwoPSpace := by
  apply mt (radial_of_single_exception pt _) not_radialSpace
  rintro (_ | ⟨a, b⟩) h
  · exact (h rfl).elim
  exact (isClopen_pair_singleton a b).isOpen

end OmegaOneOmegaTwoPSpace

namespace FiniteSupportScott

open Space

/-- The finite supports are radially closed although the full point lies in their closure. -/
theorem not_pseudo : ¬Pseudo Space := by
  intro h
  have hc : ChainClosed (range fin) := by
    intro S _ _ _ hs x ht
    cases x with
    | fin F => exact mem_range_self _
    | miss r =>
      obtain ⟨s, he⟩ := (ht.eventually ((open_miss r).eventually_mem rfl)).exists
      obtain ⟨F, hf⟩ := hs s.property
      exact Space.noConfusion (hf.trans (show s.val = miss r from he))
    | full =>
      have all (r : ℝ) : ∃ i : S, ∀ j ≥ i, r ∈ support (j : Space) :=
        eventually_atTop.mp (ht.eventually ((coordinate r).eventually_mem (mem_univ r)))
      choose i hi using all
      have count : (⋃ n : ℕ, support (i n).val).Countable := by
        apply countable_iUnion
        intro n
        obtain ⟨F, he⟩ := hs (i n).property
        rw [← he]
        exact F.countable_toSet
      obtain ⟨r, _, hr⟩ := not_subset.mp (fun hsub ↦ not_countable_univ (count.mono hsub))
      obtain ⟨F, he⟩ := hs (i r).property
      exfalso
      apply infinite_range_of_injective (Nat.cast_injective (R := ℝ))
      apply F.finite_toSet.subset
      rintro _ ⟨n, rfl⟩
      have hle : i n ≤ i r := le_of_not_ge fun hge ↦ hr (mem_iUnion.mpr ⟨n, hi r _ hge⟩)
      have hn := hi n _ hle
      rw [← he] at hn
      exact hn
  obtain ⟨F, hn⟩ := (op.mp (h.out _ hc).isOpen_compl).2 (by simp)
  exact hn (mem_range_self _)

end FiniteSupportScott

end TopologyByExample

end

end _Consolidated_015
