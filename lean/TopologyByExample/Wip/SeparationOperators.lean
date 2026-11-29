/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Wip.SeparationSum
public import TopologyByExample.Wip.SeparationTheorems

/-!
# Separation axioms of products, countable powers, open extensions and one-point compactifications

For the separation axioms T₀, R₀, T₁, T₂ (Hausdorff), T₂½ (Urysohn), regularity, complete
regularity, normality, complete normality and perfect normality, this file records what passes
through four constructions.

* **Binary products and countable powers.** T₀, R₀, T₁, T₂, T₂½, regularity and complete
  regularity hold for `X × Y` (with both factors nonempty) and for `ℕ → X` if and only if they
  hold for the factors. Mathlib has every instance except T₂½, added here. Normality, complete
  normality and perfect normality pass from the product to a nonempty factor's companion (a factor
  is a retract and a subspace of the product), but not in general from the factors to the product.
* **The open extension** `OpenExtension X` (one new point whose nonempty open sets are the open sets
  of `X` with the new point added): it is T₀ if and only if `X` is. If `X` is nonempty it is not
  R₀, hence not T₁, regular, completely regular or perfectly normal; and it is normal if and only
  if no two disjoint closed sets of `X` are both nonempty.
* **The one-point compactification** `OnePoint X`: it is T₀ (respectively T₁) if and only if `X`
  is, and T₂½ if and only if `X` is Hausdorff and weakly locally compact; for a T₁ space `X` the
  same holds for regularity, complete regularity and normality. Regularity, complete regularity,
  complete normality and perfect normality pass to `X`, an open subspace.

## Main statements

* `TopologyByExample.t25Space_prod_iff`, `TopologyByExample.regularSpace_prod_iff`, and the like
  for the other properties; `TopologyByExample.normalSpace_of_normalSpace_prod_left`,
  `TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left`, ...
* `TopologyByExample.t25Space_pi_nat_iff`, `TopologyByExample.regularSpace_pi_nat_iff`, ...;
  `TopologyByExample.normalSpace_of_normalSpace_pi_nat`, ...
* `TopologyByExample.OpenExtension.t0Space_iff`, `TopologyByExample.OpenExtension.not_r0Space`,
  `TopologyByExample.OpenExtension.normalSpace_iff`,
  `TopologyByExample.OpenExtension.not_normalSpace`.
* `TopologyByExample.t0Space_onePoint_iff`, `TopologyByExample.t1Space_onePoint_iff`,
  `TopologyByExample.t25Space_onePoint_iff`, `TopologyByExample.normalSpace_onePoint_iff`, ...

## Tags

product, countable power, open extension, one-point compactification, separation axiom, normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

/-! ### T₂½ for products -/

section T25

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of two T₂½ spaces is T₂½. -/
instance [T25Space X] [T25Space Y] : T25Space (X × Y) := by
  refine t25Space_of_exists_nhds_disjoint_closure fun a b hab ↦ ?_
  rcases not_and_or.1 (mt Prod.ext_iff.2 hab) with h | h
  · obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure h
    refine ⟨Prod.fst ⁻¹' s, continuous_fst.continuousAt hs, Prod.fst ⁻¹' t,
      continuous_fst.continuousAt ht, ?_⟩
    exact (hst.preimage _).mono (continuous_fst.closure_preimage_subset _)
      (continuous_fst.closure_preimage_subset _)
  · obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure h
    refine ⟨Prod.snd ⁻¹' s, continuous_snd.continuousAt hs, Prod.snd ⁻¹' t,
      continuous_snd.continuousAt ht, ?_⟩
    exact (hst.preimage _).mono (continuous_snd.closure_preimage_subset _)
      (continuous_snd.closure_preimage_subset _)

/-- A product of T₂½ spaces is T₂½. -/
instance {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] [∀ i, T25Space (Z i)] :
    T25Space (∀ i, Z i) := by
  refine t25Space_of_exists_nhds_disjoint_closure fun a b hab ↦ ?_
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hab
  obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure hi
  refine ⟨Function.eval i ⁻¹' s, (continuous_apply i).continuousAt hs, Function.eval i ⁻¹' t,
    (continuous_apply i).continuousAt ht, ?_⟩
  exact (hst.preimage _).mono ((continuous_apply i).closure_preimage_subset _)
    ((continuous_apply i).closure_preimage_subset _)

end T25

/-! ### Binary products -/

section Prod

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of nonempty spaces is T₀ if and only if both factors are. -/
theorem t0Space_prod_iff [Nonempty X] [Nonempty Y] :
    T0Space (X × Y) ↔ T0Space X ∧ T0Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).t0Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).t0Space⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is R₀ if and only if both factors are. -/
theorem r0Space_prod_iff [Nonempty X] [Nonempty Y] :
    R0Space (X × Y) ↔ R0Space X ∧ R0Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.r0Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.r0Space⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is T₁ if and only if both factors are. -/
theorem t1Space_prod_iff [Nonempty X] [Nonempty Y] :
    T1Space (X × Y) ↔ T1Space X ∧ T1Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).t1Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).t1Space⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is Hausdorff if and only if both factors are. -/
theorem t2Space_prod_iff [Nonempty X] [Nonempty Y] :
    T2Space (X × Y) ↔ T2Space X ∧ T2Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).t2Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).t2Space⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is T₂½ if and only if both factors are. -/
theorem t25Space_prod_iff [Nonempty X] [Nonempty Y] :
    T25Space (X × Y) ↔ T25Space X ∧ T25Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).t25Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).t25Space⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is regular if and only if both factors are. -/
theorem regularSpace_prod_iff [Nonempty X] [Nonempty Y] :
    RegularSpace (X × Y) ↔ RegularSpace X ∧ RegularSpace Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.regularSpace,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.regularSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is completely regular if and only if both factors are. -/
theorem completelyRegularSpace_prod_iff [Nonempty X] [Nonempty Y] :
    CompletelyRegularSpace (X × Y) ↔ CompletelyRegularSpace X ∧ CompletelyRegularSpace Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.completelyRegularSpace,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.completelyRegularSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If `X × Y` is normal and `Y` is nonempty, then `X` is normal: it is a retract of the
product. -/
theorem normalSpace_of_normalSpace_prod_left [Nonempty Y] [NormalSpace (X × Y)] :
    NormalSpace X :=
  normalSpace_of_leftInverse (continuous_id.prodMk continuous_const) continuous_fst
    (f := fun x ↦ (x, Classical.arbitrary Y)) fun _ ↦ rfl

/-- If `X × Y` is normal and `X` is nonempty, then `Y` is normal: it is a retract of the
product. -/
theorem normalSpace_of_normalSpace_prod_right [Nonempty X] [NormalSpace (X × Y)] :
    NormalSpace Y :=
  normalSpace_of_leftInverse (continuous_const.prodMk continuous_id) continuous_snd
    (f := fun y ↦ (Classical.arbitrary X, y)) fun _ ↦ rfl

/-- If `X × Y` is completely normal and `Y` is nonempty, then `X` is completely normal. -/
theorem completelyNormalSpace_of_completelyNormalSpace_prod_left [Nonempty Y]
    [CompletelyNormalSpace (X × Y)] : CompletelyNormalSpace X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.completelyNormalSpace

/-- If `X × Y` is completely normal and `X` is nonempty, then `Y` is completely normal. -/
theorem completelyNormalSpace_of_completelyNormalSpace_prod_right [Nonempty X]
    [CompletelyNormalSpace (X × Y)] : CompletelyNormalSpace Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.completelyNormalSpace

/-- If `X × Y` is perfectly normal and `Y` is nonempty, then `X` is perfectly normal. -/
theorem perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left [Nonempty Y]
    [PerfectlyNormalSpace (X × Y)] : PerfectlyNormalSpace X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.perfectlyNormalSpace

/-- If `X × Y` is perfectly normal and `X` is nonempty, then `Y` is perfectly normal. -/
theorem perfectlyNormalSpace_of_perfectlyNormalSpace_prod_right [Nonempty X]
    [PerfectlyNormalSpace (X × Y)] : PerfectlyNormalSpace Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.perfectlyNormalSpace

end Prod

/-! ### Countable powers -/

section PiNat

variable {X : Type*} [TopologicalSpace X]

/-- The countable power `ℕ → X` is T₀ if and only if `X` is. -/
theorem t0Space_pi_nat_iff : T0Space (ℕ → X) ↔ T0Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.t0Space, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is R₀ if and only if `X` is. -/
theorem r0Space_pi_nat_iff : R0Space (ℕ → X) ↔ R0Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.isInducing.r0Space, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is T₁ if and only if `X` is. -/
theorem t1Space_pi_nat_iff : T1Space (ℕ → X) ↔ T1Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.t1Space, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is T₂½ if and only if `X` is. -/
theorem t25Space_pi_nat_iff : T25Space (ℕ → X) ↔ T25Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.t25Space, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is regular if and only if `X` is. -/
theorem regularSpace_pi_nat_iff : RegularSpace (ℕ → X) ↔ RegularSpace X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.isInducing.regularSpace, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is completely regular if and only if `X` is. -/
theorem completelyRegularSpace_pi_nat_iff :
    CompletelyRegularSpace (ℕ → X) ↔ CompletelyRegularSpace X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.isInducing.completelyRegularSpace, fun _ ↦ inferInstance⟩

/-- If the countable power `ℕ → X` is normal, then so is `X`: the constant sequences form a retract
of the power. -/
theorem normalSpace_of_normalSpace_pi_nat [NormalSpace (ℕ → X)] : NormalSpace X :=
  normalSpace_of_leftInverse (f := fun x : X ↦ fun _ : ℕ ↦ x) (g := fun f ↦ f 0)
    isEmbedding_const_pi_nat.continuous (continuous_apply 0) fun _ ↦ rfl

/-- If the countable power `ℕ → X` is completely normal, then so is `X`. -/
theorem completelyNormalSpace_of_completelyNormalSpace_pi_nat
    [CompletelyNormalSpace (ℕ → X)] : CompletelyNormalSpace X :=
  isEmbedding_const_pi_nat.isInducing.completelyNormalSpace

/-- If the countable power `ℕ → X` is perfectly normal, then so is `X`. -/
theorem perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat
    [PerfectlyNormalSpace (ℕ → X)] : PerfectlyNormalSpace X :=
  isEmbedding_const_pi_nat.isInducing.perfectlyNormalSpace

end PiNat

/-! ### The open extension -/

namespace OpenExtension

variable {X : Type*} [TopologicalSpace X]

/-- A point of `X` does not specialize to the new point of the open extension, which is open. -/
theorem not_some_specializes_point (x : X) : ¬(x : OpenExtension X) ⤳ point := fun h ↦
  some_ne_point x (h.mem_open isOpen_singleton_point rfl)

/-- The open extension is T₀ if `X` is. -/
instance [T0Space X] : T0Space (OpenExtension X) := by
  refine (t0Space_iff_inseparable _).2 fun a b h ↦ ?_
  cases a with
  | point =>
    cases b with
    | point => rfl
    | coe y => exact absurd h.specializes' (not_some_specializes_point y)
  | coe x =>
    cases b with
    | point => exact absurd h.specializes (not_some_specializes_point x)
    | coe y => exact congrArg some (isEmbedding_some.isInducing.inseparable_iff.1 h).eq

/-- The open extension is T₀ if and only if `X` is. -/
theorem t0Space_iff : T0Space (OpenExtension X) ↔ T0Space X :=
  ⟨fun _ ↦ isEmbedding_some.t0Space, fun _ ↦ inferInstance⟩

/-- The open extension of a nonempty space is not R₀: the new point specializes to every point,
but no point of `X` specializes to the new point. -/
theorem not_r0Space [Nonempty X] : ¬R0Space (OpenExtension X) := fun _ ↦
  not_some_specializes_point (Classical.arbitrary X) (point_specializes _).symm

/-- The open extension of a nonempty space is not regular. -/
theorem not_regularSpace [Nonempty X] : ¬RegularSpace (OpenExtension X) := fun _ ↦
  not_r0Space (X := X) inferInstance

/-- The open extension of a nonempty space is not perfectly normal. -/
theorem not_perfectlyNormalSpace [Nonempty X] : ¬PerfectlyNormalSpace (OpenExtension X) :=
  fun _ ↦ not_r0Space (X := X) inferInstance

/-- A closed set of the open extension that contains the new point is everything. -/
theorem eq_univ_of_isClosed_of_point_mem {s : Set (OpenExtension X)} (hs : IsClosed s)
    (h : point ∈ s) : s = univ := by
  have : closure ({point} : Set (OpenExtension X)) ⊆ s :=
    closure_minimal (singleton_subset_iff.2 h) hs
  rwa [closure_singleton_point, univ_subset_iff] at this

/-- The open extension of `X` is normal if and only if no two disjoint closed sets of `X` are
both nonempty: two nonempty open sets of the open extension always meet at the new point. -/
theorem normalSpace_iff : NormalSpace (OpenExtension X) ↔
    ∀ s t : Set X, IsClosed s → IsClosed t → Disjoint s t → s = ∅ ∨ t = ∅ := by
  constructor
  · intro _ s t hs ht hst
    by_contra! h
    obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
      normal_separation (isClosedEmbedding_some.isClosedMap s hs)
        (isClosedEmbedding_some.isClosedMap t ht)
        ((disjoint_image_iff some_injective).2 hst)
    have hpU := point_mem_of_isOpen hU ((h.1.image some).mono hsU)
    have hpV := point_mem_of_isOpen hV ((h.2.image some).mono htV)
    exact hUV.ne_of_mem hpU hpV rfl
  · intro h
    refine ⟨fun s t hs ht hst ↦ ?_⟩
    by_cases hps : point ∈ s
    · rw [eq_univ_of_isClosed_of_point_mem hs hps, univ_disjoint] at hst
      rw [hst]
      exact SeparatedNhds.empty_right _
    by_cases hpt : point ∈ t
    · rw [eq_univ_of_isClosed_of_point_mem ht hpt, disjoint_univ] at hst
      rw [hst]
      exact SeparatedNhds.empty_left _
    have hsub {u : Set (OpenExtension X)} (hu : point ∉ u) : u = some '' (some ⁻¹' u) := by
      rw [image_preimage_eq_inter_range, range_some, inter_eq_left.2]
      exact fun z hz hzp ↦ hu (mem_singleton_iff.1 hzp ▸ hz)
    rcases h _ _ (hs.preimage continuous_some) (ht.preimage continuous_some)
      (hst.preimage some) with h' | h'
    · rw [hsub hps, h', image_empty]
      exact SeparatedNhds.empty_left _
    · rw [hsub hpt, h', image_empty]
      exact SeparatedNhds.empty_right _

/-- The open extension of a T₁ space with two distinct points is not normal. -/
theorem not_normalSpace [T1Space X] [Nontrivial X] : ¬NormalSpace (OpenExtension X) := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  intro h
  rcases normalSpace_iff.1 h {x} {y} isClosed_singleton isClosed_singleton
    (disjoint_singleton.2 hxy) with h' | h' <;> exact (singleton_nonempty _).ne_empty h'

end OpenExtension

/-! ### The one-point compactification -/

section OnePoint

variable {X : Type*} [TopologicalSpace X]

/-- The one-point compactification of `X` is T₀ if and only if `X` is. -/
theorem t0Space_onePoint_iff : T0Space (OnePoint X) ↔ T0Space X :=
  ⟨fun _ ↦ isOpenEmbedding_coe.isEmbedding.t0Space, fun _ ↦ inferInstance⟩

/-- The one-point compactification of `X` is T₁ if and only if `X` is. -/
theorem t1Space_onePoint_iff : T1Space (OnePoint X) ↔ T1Space X :=
  ⟨fun _ ↦ isOpenEmbedding_coe.isEmbedding.t1Space, fun _ ↦ inferInstance⟩

/-- The one-point compactification of a Hausdorff, weakly locally compact space is normal and
T₁, hence completely regular, regular and T₂½. -/
theorem t25Space_onePoint [T2Space X] [WeaklyLocallyCompactSpace X] : T25Space (OnePoint X) :=
  inferInstance

/-- The one-point compactification of `X` is T₂½ if and only if `X` is Hausdorff and weakly
locally compact. -/
theorem t25Space_onePoint_iff :
    T25Space (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ t25Space_onePoint⟩

/-- The one-point compactification of a T₁ space `X` is regular if and only if `X` is Hausdorff and
weakly locally compact. -/
theorem regularSpace_onePoint_iff [T1Space X] :
    RegularSpace (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The one-point compactification of a T₁ space `X` is completely regular if and only if `X` is
Hausdorff and weakly locally compact. -/
theorem completelyRegularSpace_onePoint_iff [T1Space X] :
    CompletelyRegularSpace (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The one-point compactification of a T₁ space `X` is normal if and only if `X` is Hausdorff and
weakly locally compact. -/
theorem normalSpace_onePoint_iff [T1Space X] :
    NormalSpace (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If the one-point compactification of `X` is regular, then so is `X`. -/
theorem regularSpace_of_onePoint [RegularSpace (OnePoint X)] : RegularSpace X :=
  isOpenEmbedding_coe.isInducing.regularSpace

/-- If the one-point compactification of `X` is completely regular, then so is `X`. -/
theorem completelyRegularSpace_of_onePoint [CompletelyRegularSpace (OnePoint X)] :
    CompletelyRegularSpace X :=
  isOpenEmbedding_coe.isInducing.completelyRegularSpace

/-- If the one-point compactification of `X` is completely normal, then so is `X`. -/
theorem completelyNormalSpace_of_onePoint [CompletelyNormalSpace (OnePoint X)] :
    CompletelyNormalSpace X :=
  isOpenEmbedding_coe.isInducing.completelyNormalSpace

/-- If the one-point compactification of `X` is perfectly normal, then so is `X`. -/
theorem perfectlyNormalSpace_of_onePoint [PerfectlyNormalSpace (OnePoint X)] :
    PerfectlyNormalSpace X :=
  isOpenEmbedding_coe.isInducing.perfectlyNormalSpace

/-- The one-point compactification of a space that is not normal is not completely normal. -/
theorem not_completelyNormalSpace_onePoint (h : ¬NormalSpace X) :
    ¬CompletelyNormalSpace (OnePoint X) :=
  not_completelyNormalSpace_of_isInducing isOpenEmbedding_coe.isInducing h

end OnePoint

end TopologyByExample
