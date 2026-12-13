/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Perfect maps from Lindelöf spaces

A Lindelöf Čech-complete space admits a perfect surjection onto a subspace of
the Hilbert cube. Separate the space from each closed piece of its Čech remainder
using countably many continuous functions. Every fiber of the resulting compact
map that meets the space is contained in it. The square is Lindelöf as well,
since products of proper maps are proper.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology TopologicalSpace QagtPartQ2

private theorem lindelof_of_proper {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [LindelofSpace Y] {p : X → Y} (hp : IsProperMap p) : LindelofSpace X := by
  classical
  refine isLindelof_univ_iff.mp (isLindelof_iff_countable_subcover.mpr ?_)
  intro ι U ho hc
  choose F hF using fun y : Y ↦
    (hp.isCompact_preimage (isCompact_singleton (x := y))).elim_finite_subcover
      U ho ((subset_univ _).trans hc)
  let V (y : Y) := (p '' (⋃ i ∈ F y, U i)ᶜ)ᶜ
  have hv (y) : IsOpen (V y) := (hp.isClosedMap _
    (isOpen_biUnion fun i _ ↦ ho i).isClosed_compl).isOpen_compl
  have he : univ ⊆ ⋃ y, V y := by
    refine fun y _ ↦ mem_iUnion.mpr ⟨y, ?_⟩
    rintro ⟨x, hx, hxy⟩
    exact hx (hF y hxy)
  obtain ⟨S, hs, h⟩ := isLindelof_univ.elim_countable_subcover V hv he
  refine ⟨⋃ y ∈ S, (F y : Set ι), hs.biUnion fun y _ ↦ (F y).countable_toSet, ?_⟩
  intro x _
  obtain ⟨y, hys, hy⟩ := mem_iUnion₂.mp (h (mem_univ (p x)))
  have hx : x ∈ ⋃ i ∈ F y, U i := by
    by_contra hn
    exact hy ⟨x, hn, rfl⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨y, hys, hi⟩, hxi⟩

private theorem to_range {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {p : X → Y} (hp : Continuous p)
    (hc : ∀ S : Set X, IsClosed S → ∃ T : Set Y, IsClosed T ∧
      ∀ x : X, p x ∈ T ↔ p x ∈ p '' S)
    (hk : ∀ y, IsCompact (p ⁻¹' {y})) : IsPerfectMap (rangeFactorization p) := by
  refine ⟨hp.subtype_mk _, fun S hS ↦ ?_, ?_, fun y ↦ ?_⟩
  · obtain ⟨T, hT, h⟩ := hc S hS
    convert hT.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ range p)) using 1
    ext ⟨_, x, rfl⟩
    rw [mem_preimage, h x]
    exact ⟨fun ⟨z, hz, he⟩ ↦ ⟨z, hz, congrArg Subtype.val he⟩,
      fun ⟨z, hz, he⟩ ↦ ⟨z, hz, Subtype.ext he⟩⟩
  · rintro ⟨_, x, rfl⟩
    exact ⟨x, rfl⟩
  · convert hk y.val using 1
    exact Set.ext fun _ ↦ Subtype.ext_iff

/-- A perfect metric image of a Lindelöf space can be taken inside the Hilbert cube.
The corresponding perfect map on squares gives the Lindelöf condition there. -/
public theorem map_of_pspace {G : Type} [TopologicalSpace G] [LindelofSpace G]
    (h : IsParacompactPSpace G) :
    ∃ p : G → (ℕ → unitInterval), Continuous p ∧ IsClosedMap (rangeFactorization p) ∧
      (∀ y, IsCompact (p ⁻¹' {y})) ∧ LindelofSpace (G × G) := by
  obtain ⟨_, M, t, f, hm, hf, hc, hs, hk⟩ := h
  have : LindelofSpace M := isLindelof_univ_iff.mp (by
    simpa only [image_univ, hs.range_eq] using isLindelof_univ.image hf)
  let _ := metrizableSpaceMetric M
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := M)
  have hp : IsProperMap f :=
    isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨hf, hc, hk⟩
  have compact (y) : IsCompact ((e ∘ f) ⁻¹' {y}) := by
    by_cases hy : y ∈ range e
    · obtain ⟨z, rfl⟩ := hy
      convert hk z using 1
      exact Set.ext fun x ↦ he.injective.eq_iff
    · have ht : (e ∘ f) ⁻¹' {y} = ∅ :=
        eq_empty_of_forall_notMem fun x hx ↦ hy ⟨f x, hx⟩
      rw [ht]
      exact isCompact_empty
  refine ⟨e ∘ f, he.continuous.comp hf,
    (to_range (he.continuous.comp hf) ?_ compact).2.1, compact,
    lindelof_of_proper (hp.prodMap hp)⟩
  intro S hS
  obtain ⟨T, hT, heT⟩ := he.isInducing.isClosed_iff.mp (hc _ hS)
  refine ⟨T, hT, fun x ↦ ?_⟩
  rw [image_comp, Function.comp_apply, he.injective.mem_set_image]
  exact show f x ∈ e ⁻¹' T ↔ f x ∈ f '' S by rw [heT]

/-- Realize Čech completeness by a countable family of functions such that no
fiber meets both the space and its remainder. -/
private theorem separate_remainder {G : Type} [TopologicalSpace G] [LindelofSpace G]
    (h : IsCechComplete G) :
    ∃ f : StoneCech G → ℕ → unitInterval, Continuous f ∧
      ∀ x : G, ∀ z, f z = f (stoneCechUnit x) → z ∈ range stoneCechUnit := by
  classical
  obtain ⟨_, h⟩ := h
  obtain ⟨O, ho, he⟩ := h.eq_iInter_nat
  let e : G → StoneCech G := stoneCechUnit
  have hx (n : ℕ) (x : G) : e x ∈ O n :=
    mem_iInter.mp (he ▸ (mem_range_self x : e x ∈ range e)) n
  choose u hu hz hone using fun n x ↦
    CompletelyRegularSpace.completely_regular (e x) _ (ho n).isClosed_compl
      (not_not.mpr (hx n x))
  let V (n : ℕ) (x : G) := {y : G | u n x (e y) ≠ 1}
  have hv (n x) : IsOpen (V n x) :=
    isOpen_ne_fun ((hu n x).comp continuous_stoneCechUnit) continuous_const
  have hc (n) : univ ⊆ ⋃ x, V n x :=
    fun x _ ↦ mem_iUnion.mpr ⟨x, show u n x (e x) ≠ 1 by rw [hz]; exact zero_ne_one⟩
  choose S hs hS using fun n ↦ isLindelof_univ.elim_countable_subcover (V n) (hv n) (hc n)
  let D := insert (0 : C(StoneCech G, unitInterval))
    (⋃ n : ℕ, (fun x ↦ (⟨u n x, hu n x⟩ : C(StoneCech G, unitInterval))) '' S n)
  have hd : D.Countable := (countable_iUnion fun n ↦ (hs n).image _).insert _
  obtain ⟨a, ha⟩ := hd.exists_eq_range (insert_nonempty _ _)
  refine ⟨fun z i ↦ a i z, continuous_pi fun i ↦ (a i).continuous, fun x z h ↦ ?_⟩
  rw [he]
  refine mem_iInter.mpr fun n ↦ ?_
  obtain ⟨y, hy, hne⟩ := mem_iUnion₂.mp (hS n (mem_univ x))
  have hm : (⟨u n y, hu n y⟩ : C(StoneCech G, unitInterval)) ∈ D :=
    Or.inr (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hy⟩)
  obtain ⟨i, hi⟩ := ha ▸ hm
  have heq : a i z = a i (e x) := congrFun h i
  rw [hi] at heq
  by_contra hn
  exact hne (heq.symm.trans (hone n y hn))

/-- A Čech-complete Lindelöf space has a perfect map onto a subspace of the
Hilbert cube, and its square is Lindelöf. -/
public theorem map_of_cech {G : Type} [TopologicalSpace G] [LindelofSpace G]
    (h : IsCechComplete G) :
    ∃ p : G → (ℕ → unitInterval), Continuous p ∧ IsClosedMap (rangeFactorization p) ∧
      (∀ y, IsCompact (p ⁻¹' {y})) ∧ LindelofSpace (G × G) := by
  obtain ⟨f, hf, he⟩ := separate_remainder h
  have hG := h.1
  let e : G → StoneCech G := stoneCechUnit
  let p := f ∘ e
  have hp : Continuous p := hf.comp continuous_stoneCechUnit
  have hk (y) : IsCompact (p ⁻¹' {y}) := by
    by_cases hy : y ∈ range p
    · obtain ⟨x, rfl⟩ := hy
      exact isEmbedding_stoneCechUnit.isInducing.isCompact_preimage'
        (isClosed_singleton.preimage hf).isCompact (fun z hz ↦ he x z hz)
    · have ht : p ⁻¹' {y} = ∅ := eq_empty_of_forall_notMem fun x hx ↦ hy ⟨x, hx⟩
      rw [ht]
      exact isCompact_empty
  have hpr : IsPerfectMap (rangeFactorization p) := by
    refine to_range hp ?_ hk
    intro S hS
    obtain ⟨T, hT, hTS⟩ := isEmbedding_stoneCechUnit.isInducing.isClosed_iff.mp hS
    refine ⟨f '' T, hf.isClosedMap _ hT, fun x ↦ ⟨?_, ?_⟩⟩
    · rintro ⟨z, hz, hez⟩
      obtain ⟨y, rfl⟩ := he x z hez
      exact ⟨y, hTS ▸ (show y ∈ e ⁻¹' T from hz), hez⟩
    · rintro ⟨y, hy, hey⟩
      rw [← hTS] at hy
      exact ⟨e y, hy, hey⟩
  exact map_of_pspace ⟨hG, range p, inferInstance, rangeFactorization p, inferInstance, hpr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
