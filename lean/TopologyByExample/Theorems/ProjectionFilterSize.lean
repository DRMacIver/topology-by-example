/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanRigid
import TopologyByExample.Theorems.ProjectionFanCofinite
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Spaces.Sphere
import all TopologyByExample.Theorems.WeightExamples
import all TopologyByExample.Operators.GapTransfers

/-!
# Stars with at most countably many exceptions

If every neighbourhood of the centre contains all but countably many
whole arms, compact arms yield a Lindelöf space. An open marked set
also allows a basis indexed by one countable list of neighbourhoods
and the family of exceptional sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection.Fan

open WedgeAt Space CompactHausdorff

variable {ι X : Type} {F : Filter ι} {P : Set X} {o : X} {s : Tag.S} [TopologicalSpace X]

theorem filter_lindelof [CompactSpace X] (hG : cocountable ≤ F) :
    LindelofSpace (Tagged F univ o s) := by
  let W := Tagged F univ o s
  constructor
  apply isLindelof_of_countable_subcover
  intro J U hu hc
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_univ (inr hub)))
  let f (i : ι) (x : X) : W := inr (arm i x)
  have hf (i : ι) : Continuous (f i) := WedgeAt.continuous_inr.comp (continuous_arm i)
  let D := {i : ι | ¬ MapsTo (f i) univ (U j)}
  have hd : D.Countable := mem_cocountable.mp
    (hG ((((hu j).preimage WedgeAt.continuous_inr).2 hj).2))
  let K := range (inl : Tag.S → W) ∪ ⋃ i ∈ D, range (f i)
  have hk : IsLindelof K := (isCompact_range WedgeAt.continuous_inl).isLindelof.union
    (hd.isLindelof_biUnion fun i _ ↦ (isCompact_range (hf i)).isLindelof)
  obtain ⟨B, hb, hs⟩ := hk.elim_countable_subcover U hu ((subset_univ _).trans hc)
  refine ⟨insert j B, hb.insert j, fun z _ ↦ ?_⟩
  rw [biUnion_insert]
  rcases Tag.parts z with ⟨a, rfl⟩ | ⟨x, rfl⟩
  · exact .inr (hs (.inl (mem_range_self a)))
  cases x with
  | hub => exact .inl hj
  | pt i y =>
    rw [← arm_ne i y.prop]
    by_cases hi : i ∈ D
    · exact .inr (hs (.inr (mem_iUnion₂.mpr ⟨i, hi, mem_range_self y.val⟩)))
    exact .inl (of_not_not hi (mem_univ y.val))

theorem filter_separable [Countable ι] [Nonempty ι] [SeparableSpace X] :
    SeparableSpace (Tagged F P o s) := by
  let W := Tagged F P o s
  let f (i : ι) (x : X) : W := inr (arm i x)
  have hf (i : ι) : Continuous (f i) := WedgeAt.continuous_inr.comp (continuous_arm i)
  apply isSeparable_univ_iff.mp
  apply ((isSeparable_range (WedgeAt.continuous_inl (x₀ := s) (y₀ := (hub : Space F P o)))).union
    (IsSeparable.iUnion fun i ↦ isSeparable_range (hf i))).mono
  intro z _
  rcases Tag.parts z with ⟨a, rfl⟩ | ⟨x, rfl⟩
  · exact .inl (mem_range_self a)
  obtain ⟨i, y, rfl⟩ := covered x
  exact .inr (mem_iUnion.mpr ⟨i, mem_range_self y⟩)

variable [SecondCountableTopology X] [T2Space X] [Nonempty ι]

theorem filter_weight (hG : cocountable ≤ F) (hp : IsOpen P) (hi : #ι ≤ 𝔠) :
    WeightAtMostContinuum (Space F P o) := by
  classical
  let Y := Space F P o
  let D := {U : Set ι // U ∈ F}
  have hd : #D ≤ 𝔠 := by
    let g (U : D) : {C : Set ι // C.Countable} := ⟨U.valᶜ, mem_cocountable.mp (hG U.prop)⟩
    have hg : Function.Injective g := fun _ _ he ↦ Subtype.ext
      (compl_injective (congrArg Subtype.val he))
    exact (mk_le_of_injective hg).trans (smallSubsets hi)
  choose V hv hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let a (p : ℕ × D) : Set Y := interior
    (fold ⁻¹' V o p.1 ∪ (index ⁻¹' p.2.val ∩ patches))
  let b (p : ι × X × ℕ) : Set Y := arm p.1 '' (V p.2.1 p.2.2 \ {o})
  refine ⟨range a ∪ range b, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨p, rfl⟩ | ⟨⟨i, x, n⟩, rfl⟩)
    · exact isOpen_interior
    exact open_arm i ((hv x n).2.sdiff isClosed_singleton) (by simp)
  · rintro (_ | ⟨i, y⟩) U hz hu
    · have hh := hu.mem_nhds hz
      rw [nhds_hub hp] at hh
      obtain ⟨ha, he⟩ := mem_sup.mp hh
      obtain ⟨W, hw, hs⟩ := mem_comap.mp ha
      obtain ⟨n, hn⟩ := (hb o).mem_iff.mp hw
      obtain ⟨E, hE, ht⟩ := mem_comap.mp (mem_inf_principal.mp he)
      refine ⟨_, .inl (mem_range_self (f := a) (n, ⟨E, hE⟩)), ?_, interior_subset.trans ?_⟩
      · rw [mem_interior_iff_mem_nhds, nhds_hub hp]
        exact mem_sup.mpr ⟨mem_comap.mpr ⟨_, (hv o n).2.mem_nhds (hv o n).1, subset_union_left⟩,
          mem_inf_principal.mpr (mem_comap.mpr ⟨E, hE, fun _ hi hp ↦ .inr ⟨hi, hp⟩⟩)⟩
      exact union_subset ((preimage_mono hn).trans hs) (fun _ h ↦ ht h.1 h.2)
    obtain ⟨n, hn⟩ := (hb y.val).mem_iff.mp
      ((hu.1 i).mem_nhds (show y.val ∈ arm i ⁻¹' U by rwa [mem_preimage, arm_ne i y.prop]))
    exact ⟨_, .inr (mem_range_self (f := b) (i, y.val, n)),
      ⟨y.val, ⟨(hv _ _).1, y.prop⟩, arm_ne _ y.prop⟩, image_subset_iff.mpr
        (sdiff_subset.trans hn)⟩
  have hx : #X ≤ 𝔠 := secondCountable_t0_cardinalityAtMostContinuum
  refine (mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans ?_) (mk_range_le.trans ?_)).trans_eq
      (Cardinal.add_eq_self aleph0_le_continuum))
  · rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' aleph0_le_continuum hd).trans_eq continuum_mul_self
  rw [mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_nat]
  exact (mul_le_mul' hi ((mul_le_mul' hx aleph0_le_continuum).trans_eq continuum_mul_self)).trans_eq
    continuum_mul_self

theorem filter_tagged_weight (hF : F ≤ cofinite) (hG : cocountable ≤ F)
    (hp : IsOpen P) (hi : #ι ≤ 𝔠) : WeightAtMostContinuum (Tagged F P o s) := by
  have : T2Space (Space F P o) := hausdorff hF
  have : WeightAtMostContinuum (Space F P o) := filter_weight hG hp hi
  have : WeightAtMostContinuum Tag.S := secondCountable_weightAtMostContinuum
  have : WeightAtMostContinuum (Tag.S × Space F P o) := weightAtMostContinuum_prod
  exact GapTransfers.weightAtMostContinuum_of_isEmbedding Tag.axes.isEmbedding

end TopologyByExample.IndependentProjection.Fan
