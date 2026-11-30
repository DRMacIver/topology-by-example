/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.MetricSpace.Gluing
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.PerfectlyNormal
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Connectedness

/-!
# Countability properties, metrizability, separation axioms and connectedness of a disjoint sum

For each of first countability, second countability, separability, the Lindelöf property,
metrizability and the Hausdorff property, the binary disjoint sum `X ⊕ Y` has the property if and
only if both `X` and `Y` have it. The same holds for the separation axioms T₀, R₀, T₁, T₂½
(Urysohn), regularity, complete regularity, normality, complete normality and perfect normality.

Mathlib already has the instances for second countability, separability, the Lindelöf property
and the Hausdorff property of `X ⊕ Y`, and the full equivalence for separability
(`TopologicalSpace.separableSpace_sum_iff`). This file adds the instances for first countability
and metrizability, and the equivalences for the other five properties.

## Main statements

* `TopologyByExample.firstCountableTopology_sum_iff`
* `TopologyByExample.secondCountableTopology_sum_iff`
* `TopologyByExample.lindelofSpace_sum_iff`
* `TopologyByExample.metrizableSpace_sum_iff`
* `TopologyByExample.t2Space_sum_iff`
* `TopologyByExample.t0Space_sum_iff`, `TopologyByExample.r0Space_sum_iff`,
  `TopologyByExample.t1Space_sum_iff`, `TopologyByExample.t25Space_sum_iff`,
  `TopologyByExample.regularSpace_sum_iff`, `TopologyByExample.completelyRegularSpace_sum_iff`,
  `TopologyByExample.normalSpace_sum_iff`, `TopologyByExample.completelyNormalSpace_sum_iff`,
  `TopologyByExample.perfectlyNormalSpace_sum_iff`.
* `TopologyByExample.SeparatedNhds.sum`: two sets of `X ⊕ Y` have disjoint open neighbourhoods if
  their traces on each summand do.
* `TopologyByExample.not_preconnectedSpace_sum`, `TopologyByExample.not_pathPreconnectedSpace_sum`:
  a sum of two nonempty spaces is neither connected nor path connected;
  `TopologyByExample.locallyConnectedSpace_sum_iff`,
  `TopologyByExample.locallyPathConnectedSpace_sum_iff`,
  `TopologyByExample.totallyDisconnectedSpace_sum_iff`,
  `TopologyByExample.totallySeparatedSpace_sum_iff`,
  `TopologyByExample.zeroDimensionalSpace_sum_iff`: the other connectedness properties hold of a
  sum if and only if they hold of both summands.

## Separation axioms

None of the separation axioms here assumes a weaker one, so the empty space has all of them, and
an empty summand changes nothing. The direction from the sum to the summands holds because each
summand is a closed and open embedded subspace, and every property here is hereditary or (for
normality) passes to closed subspaces. For the converse, a point of `X ⊕ Y` is separated from
everything in the other summand by the clopen sets `Set.range Sum.inl` and `Set.range Sum.inr`,
and a closed set, a separated pair of sets or a zero set splits into its two traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The disjoint sum of two first-countable spaces is first countable. -/
instance [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (X ⊕ Y) where
  nhds_generated_countable
    | .inl x => by rw [nhds_inl]; infer_instance
    | .inr y => by rw [nhds_inr]; infer_instance

/-- The disjoint sum of two metrizable spaces is metrizable. -/
instance [MetrizableSpace X] [MetrizableSpace Y] : MetrizableSpace (X ⊕ Y) :=
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  let := Metric.metricSpaceSum (X := X) (Y := Y)
  inferInstance

/-- A disjoint sum is first countable if and only if both summands are. -/
theorem firstCountableTopology_sum_iff :
    FirstCountableTopology (X ⊕ Y) ↔ FirstCountableTopology X ∧ FirstCountableTopology Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).firstCountableTopology,
    (IsEmbedding.inr (X := X)).firstCountableTopology⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is second countable if and only if both summands are. -/
theorem secondCountableTopology_sum_iff :
    SecondCountableTopology (X ⊕ Y) ↔ SecondCountableTopology X ∧ SecondCountableTopology Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).isInducing.secondCountableTopology,
    (IsEmbedding.inr (X := X)).isInducing.secondCountableTopology⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is Lindelöf if and only if both summands are. -/
theorem lindelofSpace_sum_iff :
    LindelofSpace (X ⊕ Y) ↔ LindelofSpace X ∧ LindelofSpace Y :=
  ⟨fun _ ↦ ⟨(IsClosedEmbedding.inl (Y := Y)).LindelofSpace,
    (IsClosedEmbedding.inr (X := X)).LindelofSpace⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is metrizable if and only if both summands are. -/
theorem metrizableSpace_sum_iff :
    MetrizableSpace (X ⊕ Y) ↔ MetrizableSpace X ∧ MetrizableSpace Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).metrizableSpace,
    (IsEmbedding.inr (X := X)).metrizableSpace⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is Hausdorff if and only if both summands are. -/
theorem t2Space_sum_iff : T2Space (X ⊕ Y) ↔ T2Space X ∧ T2Space Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).t2Space, (IsEmbedding.inr (X := X)).t2Space⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-! ### Separation axioms -/

section Separation

open Set Filter Sum

/-! ### Points of different summands -/

/-- A point of the left summand does not specialize to a point of the right summand. -/
theorem not_specializes_inl_inr (x : X) (y : Y) : ¬(inl x : X ⊕ Y) ⤳ inr y := fun h ↦ by
  simpa using h.mem_open (IsOpenEmbedding.inr (X := X)).isOpen_range (mem_range_self y)

/-- A point of the right summand does not specialize to a point of the left summand. -/
theorem not_specializes_inr_inl (x : X) (y : Y) : ¬(inr y : X ⊕ Y) ⤳ inl x := fun h ↦ by
  simpa using h.mem_open (IsOpenEmbedding.inl (Y := Y)).isOpen_range (mem_range_self x)

/-! ### T₀, R₀ and T₁ -/

/-- The disjoint sum of two T₀ spaces is T₀. -/
instance [T0Space X] [T0Space Y] : T0Space (X ⊕ Y) := by
  refine (t0Space_iff_inseparable _).2 fun a b h ↦ ?_
  cases a with
  | inl x =>
    cases b with
    | inl x' => exact congrArg inl ((IsEmbedding.inl.isInducing.inseparable_iff).1 h).eq
    | inr y => exact absurd h.specializes (not_specializes_inl_inr x y)
  | inr y =>
    cases b with
    | inl x => exact absurd h.specializes (not_specializes_inr_inl x y)
    | inr y' => exact congrArg inr ((IsEmbedding.inr.isInducing.inseparable_iff).1 h).eq

/-- The disjoint sum of two R₀ spaces is R₀. -/
instance [R0Space X] [R0Space Y] : R0Space (X ⊕ Y) where
  specializes_symm := ⟨fun a b h ↦ by
    cases a with
    | inl x =>
      cases b with
      | inl x' => exact (IsEmbedding.inl.isInducing.specializes_iff.1 h).symm.map continuous_inl
      | inr y => exact absurd h (not_specializes_inl_inr x y)
    | inr y =>
      cases b with
      | inl x => exact absurd h (not_specializes_inr_inl x y)
      | inr y' => exact (IsEmbedding.inr.isInducing.specializes_iff.1 h).symm.map continuous_inr⟩

/-- The disjoint sum of two T₁ spaces is T₁. -/
instance [T1Space X] [T1Space Y] : T1Space (X ⊕ Y) :=
  t1Space_iff_t0Space_and_r0Space.2 ⟨inferInstance, inferInstance⟩

/-- A disjoint sum is T₀ if and only if both summands are. -/
theorem t0Space_sum_iff : T0Space (X ⊕ Y) ↔ T0Space X ∧ T0Space Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).t0Space, (IsEmbedding.inr (X := X)).t0Space⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is R₀ if and only if both summands are. -/
theorem r0Space_sum_iff : R0Space (X ⊕ Y) ↔ R0Space X ∧ R0Space Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).isInducing.r0Space,
    (IsEmbedding.inr (X := X)).isInducing.r0Space⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is T₁ if and only if both summands are. -/
theorem t1Space_sum_iff : T1Space (X ⊕ Y) ↔ T1Space X ∧ T1Space Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).t1Space, (IsEmbedding.inr (X := X)).t1Space⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-! ### T₂½ -/

/-- The disjoint sum of two T₂½ spaces is T₂½. -/
instance [T25Space X] [T25Space Y] : T25Space (X ⊕ Y) := by
  have mixed : Disjoint (closure (range (inl : X → X ⊕ Y))) (closure (range inr)) := by
    rw [IsClosedEmbedding.inl.isClosed_range.closure_eq,
      IsClosedEmbedding.inr.isClosed_range.closure_eq]
    exact isCompl_range_inl_range_inr.disjoint
  refine t25Space_of_exists_nhds_disjoint_closure fun a b hab ↦ ?_
  cases a with
  | inl x =>
    cases b with
    | inl x' =>
      obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure (ne_of_apply_ne inl hab)
      refine ⟨inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs, inl '' t,
        IsOpenEmbedding.inl.isOpenMap.image_mem_nhds ht, ?_⟩
      rw [IsClosedEmbedding.inl.closure_image_eq, IsClosedEmbedding.inl.closure_image_eq]
      exact (disjoint_image_iff inl_injective).2 hst
    | inr y =>
      exact ⟨_, (IsOpenEmbedding.inl (Y := Y)).isOpen_range.mem_nhds (mem_range_self x), _,
        (IsOpenEmbedding.inr (X := X)).isOpen_range.mem_nhds (mem_range_self y), mixed⟩
  | inr y =>
    cases b with
    | inl x =>
      exact ⟨_, (IsOpenEmbedding.inr (X := X)).isOpen_range.mem_nhds (mem_range_self y), _,
        (IsOpenEmbedding.inl (Y := Y)).isOpen_range.mem_nhds (mem_range_self x), mixed.symm⟩
    | inr y' =>
      obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure (ne_of_apply_ne inr hab)
      refine ⟨inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs, inr '' t,
        IsOpenEmbedding.inr.isOpenMap.image_mem_nhds ht, ?_⟩
      rw [IsClosedEmbedding.inr.closure_image_eq, IsClosedEmbedding.inr.closure_image_eq]
      exact (disjoint_image_iff inr_injective).2 hst

/-- A disjoint sum is T₂½ if and only if both summands are. -/
theorem t25Space_sum_iff : T25Space (X ⊕ Y) ↔ T25Space X ∧ T25Space Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).t25Space, (IsEmbedding.inr (X := X)).t25Space⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-! ### Regularity and complete regularity -/

/-- The disjoint sum of two regular spaces is regular. -/
instance [RegularSpace X] [RegularSpace Y] : RegularSpace (X ⊕ Y) := by
  refine .of_exists_mem_nhds_isClosed_subset fun a s hs ↦ ?_
  cases a with
  | inl x =>
    rw [nhds_inl] at hs
    obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset hs
    exact ⟨inl '' t, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds ht,
      IsClosedEmbedding.inl.isClosedMap t htc, image_subset_iff.2 hts⟩
  | inr y =>
    rw [nhds_inr] at hs
    obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset hs
    exact ⟨inr '' t, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds ht,
      IsClosedEmbedding.inr.isClosedMap t htc, image_subset_iff.2 hts⟩

/-- The disjoint sum of two completely regular spaces is completely regular. -/
instance [CompletelyRegularSpace X] [CompletelyRegularSpace Y] :
    CompletelyRegularSpace (X ⊕ Y) where
  completely_regular a K hK haK := by
    rw [isClosed_sum_iff] at hK
    cases a with
    | inl x =>
      obtain ⟨f, hf, hfx, hfK⟩ := CompletelyRegularSpace.completely_regular x _ hK.1 haK
      refine ⟨Sum.elim f 1, hf.sumElim continuous_const, hfx, ?_⟩
      rintro (x' | y') h
      · exact hfK h
      · rfl
    | inr y =>
      obtain ⟨f, hf, hfy, hfK⟩ := CompletelyRegularSpace.completely_regular y _ hK.2 haK
      refine ⟨Sum.elim 1 f, continuous_const.sumElim hf, hfy, ?_⟩
      rintro (x' | y') h
      · rfl
      · exact hfK h

/-- A disjoint sum is regular if and only if both summands are. -/
theorem regularSpace_sum_iff : RegularSpace (X ⊕ Y) ↔ RegularSpace X ∧ RegularSpace Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).isInducing.regularSpace,
    (IsEmbedding.inr (X := X)).isInducing.regularSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is completely regular if and only if both summands are. -/
theorem completelyRegularSpace_sum_iff :
    CompletelyRegularSpace (X ⊕ Y) ↔ CompletelyRegularSpace X ∧ CompletelyRegularSpace Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).isInducing.completelyRegularSpace,
    (IsEmbedding.inr (X := X)).isInducing.completelyRegularSpace⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-! ### Normality, complete normality and perfect normality -/

/-- Two sets of a disjoint sum have disjoint open neighbourhoods if their traces on each summand
do. -/
theorem SeparatedNhds.sum {s t : Set (X ⊕ Y)} (h₁ : SeparatedNhds (inl ⁻¹' s) (inl ⁻¹' t))
    (h₂ : SeparatedNhds (inr ⁻¹' s) (inr ⁻¹' t)) : SeparatedNhds s t := by
  obtain ⟨U₁, V₁, hU₁, hV₁, hsU₁, htV₁, hUV₁⟩ := h₁
  obtain ⟨U₂, V₂, hU₂, hV₂, hsU₂, htV₂, hUV₂⟩ := h₂
  have hlr : ∀ (A : Set X) (B : Set Y), Disjoint (inl '' A) (inr '' B) := fun A B ↦
    isCompl_range_inl_range_inr.disjoint.mono (image_subset_range _ _) (image_subset_range _ _)
  refine ⟨inl '' U₁ ∪ inr '' U₂, inl '' V₁ ∪ inr '' V₂,
    (IsOpenEmbedding.inl.isOpenMap _ hU₁).union (IsOpenEmbedding.inr.isOpenMap _ hU₂),
    (IsOpenEmbedding.inl.isOpenMap _ hV₁).union (IsOpenEmbedding.inr.isOpenMap _ hV₂),
    ?_, ?_, ?_⟩
  · rintro (x | y) h
    exacts [.inl (mem_image_of_mem _ (hsU₁ h)), .inr (mem_image_of_mem _ (hsU₂ h))]
  · rintro (x | y) h
    exacts [.inl (mem_image_of_mem _ (htV₁ h)), .inr (mem_image_of_mem _ (htV₂ h))]
  · refine disjoint_union_left.2 ⟨disjoint_union_right.2 ⟨?_, hlr _ _⟩,
      disjoint_union_right.2 ⟨(hlr _ _).symm, ?_⟩⟩
    exacts [(disjoint_image_iff inl_injective).2 hUV₁, (disjoint_image_iff inr_injective).2 hUV₂]

/-- The disjoint sum of two normal spaces is normal. -/
instance [NormalSpace X] [NormalSpace Y] : NormalSpace (X ⊕ Y) where
  normal s t hs ht hst := by
    rw [isClosed_sum_iff] at hs ht
    exact SeparatedNhds.sum (normal_separation hs.1 ht.1 (hst.preimage _))
      (normal_separation hs.2 ht.2 (hst.preimage _))

/-- The disjoint sum of two completely normal spaces is completely normal. -/
instance [CompletelyNormalSpace X] [CompletelyNormalSpace Y] :
    CompletelyNormalSpace (X ⊕ Y) where
  completely_normal s t hst hts := by
    have hl := IsOpenEmbedding.inl (X := X) (Y := Y).isOpenMap.preimage_closure_eq_closure_preimage
      continuous_inl
    have hr := IsOpenEmbedding.inr (X := X) (Y := Y).isOpenMap.preimage_closure_eq_closure_preimage
      continuous_inr
    rw [← separatedNhds_iff_disjoint]
    refine SeparatedNhds.sum (separatedNhds_iff_disjoint.2 (completely_normal ?_ ?_))
      (separatedNhds_iff_disjoint.2 (completely_normal ?_ ?_))
    · rw [← hl]; exact hst.preimage _
    · rw [← hl]; exact hts.preimage _
    · rw [← hr]; exact hst.preimage _
    · rw [← hr]; exact hts.preimage _

/-- The disjoint sum of two perfectly normal spaces is perfectly normal: a closed set is the zero
set of the function that is, on each summand, a function whose zero set is its trace there. -/
instance [PerfectlyNormalSpace X] [PerfectlyNormalSpace Y] :
    PerfectlyNormalSpace (X ⊕ Y) := by
  refine perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.2 fun s hs ↦ ?_
  rw [isClosed_sum_iff] at hs
  obtain ⟨f, hfs, hf⟩ := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.1 ‹_› _ hs.1
  obtain ⟨g, hgs, hg⟩ := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.1 ‹_› _ hs.2
  refine ⟨⟨Sum.elim f g, f.continuous.sumElim g.continuous⟩, ?_, ?_⟩
  · ext (x | y)
    · exact Set.ext_iff.1 hfs x
    · exact Set.ext_iff.1 hgs y
  · rintro (x | y)
    exacts [hf x, hg y]

/-- A disjoint sum is normal if and only if both summands are. -/
theorem normalSpace_sum_iff : NormalSpace (X ⊕ Y) ↔ NormalSpace X ∧ NormalSpace Y :=
  ⟨fun _ ↦ ⟨(IsClosedEmbedding.inl (Y := Y)).normalSpace,
    (IsClosedEmbedding.inr (X := X)).normalSpace⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is completely normal if and only if both summands are. -/
theorem completelyNormalSpace_sum_iff :
    CompletelyNormalSpace (X ⊕ Y) ↔ CompletelyNormalSpace X ∧ CompletelyNormalSpace Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).isInducing.completelyNormalSpace,
    (IsEmbedding.inr (X := X)).isInducing.completelyNormalSpace⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is perfectly normal if and only if both summands are. -/
theorem perfectlyNormalSpace_sum_iff :
    PerfectlyNormalSpace (X ⊕ Y) ↔ PerfectlyNormalSpace X ∧ PerfectlyNormalSpace Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).isInducing.perfectlyNormalSpace,
    (IsEmbedding.inr (X := X)).isInducing.perfectlyNormalSpace⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

end Separation

/-! ### Connectedness properties -/

section Connectedness

open Set

/-- A sum of two nonempty spaces is not preconnected: a preconnected set lies in one summand. -/
theorem not_preconnectedSpace_sum [Nonempty X] [Nonempty Y] : ¬PreconnectedSpace (X ⊕ Y) :=
  fun _ ↦ by
    rcases Sum.isPreconnected_iff.1 (isPreconnected_univ (α := X ⊕ Y)) with
      ⟨t, -, ht⟩ | ⟨t, -, ht⟩
    · obtain ⟨x, -, hx⟩ := ht.subset (mem_univ (Sum.inr (Classical.arbitrary Y)))
      exact Sum.inl_ne_inr hx
    · obtain ⟨x, -, hx⟩ := ht.subset (mem_univ (Sum.inl (Classical.arbitrary X)))
      exact Sum.inr_ne_inl hx

/-- A sum of two nonempty spaces is not path preconnected. -/
theorem not_pathPreconnectedSpace_sum [Nonempty X] [Nonempty Y] :
    ¬PathPreconnectedSpace (X ⊕ Y) :=
  fun _ ↦ not_preconnectedSpace_sum (X := X) (Y := Y) inferInstance

/-- The image of a clopen set of `X` in `X ⊕ Y` is clopen. -/
theorem isClopen_image_inl {s : Set X} (hs : IsClopen s) : IsClopen (Sum.inl '' s : Set (X ⊕ Y)) :=
  ⟨IsClosedEmbedding.inl.isClosedMap _ hs.isClosed, IsOpenEmbedding.inl.isOpenMap _ hs.isOpen⟩

/-- The image of a clopen set of `Y` in `X ⊕ Y` is clopen. -/
theorem isClopen_image_inr {s : Set Y} (hs : IsClopen s) : IsClopen (Sum.inr '' s : Set (X ⊕ Y)) :=
  ⟨IsClosedEmbedding.inr.isClosedMap _ hs.isClosed, IsOpenEmbedding.inr.isOpenMap _ hs.isOpen⟩

/-- The sum of two locally connected spaces is locally connected. -/
instance [LocallyConnectedSpace X] [LocallyConnectedSpace Y] : LocallyConnectedSpace (X ⊕ Y) :=
  locallyConnectedSpace_iff_isTopologicalBasis_isOpen_isPreconnected.2 <| by
    refine (IsTopologicalBasis.isOpen_isPreconnected (α := X)).sum
      (IsTopologicalBasis.isOpen_isPreconnected (α := Y)) |>.of_isOpen_of_subset
      (fun _ hs ↦ hs.1) ?_
    rintro _ (⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩)
    · exact ⟨IsOpenEmbedding.inl.isOpenMap _ hs.1,
        hs.2.image _ continuous_inl.continuousOn⟩
    · exact ⟨IsOpenEmbedding.inr.isOpenMap _ hs.1,
        hs.2.image _ continuous_inr.continuousOn⟩

/-- A sum of spaces is locally connected if and only if both summands are. -/
theorem locallyConnectedSpace_sum_iff :
    LocallyConnectedSpace (X ⊕ Y) ↔ LocallyConnectedSpace X ∧ LocallyConnectedSpace Y :=
  ⟨fun _ ↦ ⟨(IsOpenEmbedding.inl (X := X) (Y := Y)).locallyConnectedSpace,
      (IsOpenEmbedding.inr (X := X) (Y := Y)).locallyConnectedSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A sum of spaces is locally path connected if and only if both summands are. -/
theorem locallyPathConnectedSpace_sum_iff :
    LocallyPathConnectedSpace (X ⊕ Y) ↔
      LocallyPathConnectedSpace X ∧ LocallyPathConnectedSpace Y :=
  ⟨fun _ ↦ ⟨(IsOpenEmbedding.inl (X := X) (Y := Y)).locallyPathConnectedSpace,
      (IsOpenEmbedding.inr (X := X) (Y := Y)).locallyPathConnectedSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A sum of spaces is totally disconnected if and only if both summands are. -/
theorem totallyDisconnectedSpace_sum_iff :
    TotallyDisconnectedSpace (X ⊕ Y) ↔ TotallyDisconnectedSpace X ∧ TotallyDisconnectedSpace Y :=
  ⟨fun _ ↦ ⟨totallyDisconnectedSpace_of_injective (f := (Sum.inl : X → X ⊕ Y)) continuous_inl
        Sum.inl_injective,
      totallyDisconnectedSpace_of_injective (f := (Sum.inr : Y → X ⊕ Y)) continuous_inr
        Sum.inr_injective⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The sum of two totally separated spaces is totally separated. -/
instance [TotallySeparatedSpace X] [TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X ⊕ Y) :=
  totallySeparatedSpace_iff_exists_isClopen.2 fun a b hab ↦ by
    rcases a with x | y <;> rcases b with x' | y'
    · obtain ⟨U, hU, hx, hx'⟩ :=
        exists_isClopen_of_totally_separated fun h : x = x' ↦ hab (congrArg _ h)
      exact ⟨Sum.inl '' U, isClopen_image_inl hU, mem_image_of_mem _ hx,
        fun ⟨z, hz, e⟩ ↦ hx' (Sum.inl_injective e ▸ hz)⟩
    · exact ⟨range Sum.inl, isClopen_range_inl, mem_range_self x,
        fun ⟨_, e⟩ ↦ Sum.inl_ne_inr e⟩
    · exact ⟨range Sum.inr, isClopen_range_inr, mem_range_self y,
        fun ⟨_, e⟩ ↦ Sum.inr_ne_inl e⟩
    · obtain ⟨U, hU, hy, hy'⟩ :=
        exists_isClopen_of_totally_separated fun h : y = y' ↦ hab (congrArg _ h)
      exact ⟨Sum.inr '' U, isClopen_image_inr hU, mem_image_of_mem _ hy,
        fun ⟨z, hz, e⟩ ↦ hy' (Sum.inr_injective e ▸ hz)⟩

/-- A sum of spaces is totally separated if and only if both summands are. -/
theorem totallySeparatedSpace_sum_iff :
    TotallySeparatedSpace (X ⊕ Y) ↔ TotallySeparatedSpace X ∧ TotallySeparatedSpace Y :=
  ⟨fun _ ↦ ⟨totallySeparatedSpace_of_injective (f := (Sum.inl : X → X ⊕ Y)) continuous_inl
        Sum.inl_injective,
      totallySeparatedSpace_of_injective (f := (Sum.inr : Y → X ⊕ Y)) continuous_inr
        Sum.inr_injective⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The sum of two zero-dimensional spaces is zero-dimensional: the images of the clopen sets of
the summands form a base. -/
instance [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] : ZeroDimensionalSpace (X ⊕ Y) :=
  .of_isTopologicalBasis
    (by
      rintro _ (⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩)
      exacts [isClopen_image_inl hs, isClopen_image_inr hs])
    (isTopologicalBasis_isClopen.sum isTopologicalBasis_isClopen)

/-- A sum of spaces is zero-dimensional if and only if both summands are. -/
theorem zeroDimensionalSpace_sum_iff :
    ZeroDimensionalSpace (X ⊕ Y) ↔ ZeroDimensionalSpace X ∧ ZeroDimensionalSpace Y :=
  ⟨fun _ ↦ ⟨zeroDimensionalSpace_of_isInducing (IsEmbedding.inl (X := X) (Y := Y)).isInducing,
      zeroDimensionalSpace_of_isInducing (IsEmbedding.inr (X := X) (Y := Y)).isInducing⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

end Connectedness

end TopologyByExample
