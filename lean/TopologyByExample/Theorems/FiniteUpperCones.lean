/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Separation.Regular
import TopologyByExample.Theorems.SparseTwin051
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Well-filteredness from finite upper cones

Suppose incomparable points have disjoint neighbourhoods and every
principal upper set is finite. If a finite set misses the intersection
of a filtered family of compact saturated sets, some member misses the
entire finite set. Apply this to the part of each upper cone outside
a given open set. Compactness then turns avoidance into open separation.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.FiniteUpperCones

variable {X : Type*} [TopologicalSpace X]

/-- An infinite principal upper set gives an injective convergent sequence. -/
public theorem finite (hn : ¬ HasNontrivialConvergentSequence X) (x : X) :
    {y | SpecLE x y}.Finite := by
  by_contra h
  let A := {y | SpecLE x y}
  let e := Set.Infinite.natEmbedding A h
  refine hn ⟨⟨fun n ↦ (e n : X), x, Subtype.val_injective.comp e.injective, ?_⟩⟩
  exact tendsto_nhds.mpr fun U ho hx ↦
    Eventually.of_forall fun n ↦ specLE_iff_forall_isOpen.mp (e n).property U ho hx

omit [TopologicalSpace X] in
private theorem avoid {𝒦 : Set (Set X)} (hne : 𝒦.Nonempty)
    (hd : DirectedOn (· ⊇ ·) 𝒦) {S : Set X} (hf : S.Finite)
    (hem : Disjoint S (⋂₀ 𝒦)) : ∃ K ∈ 𝒦, Disjoint S K := by
  induction S, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨K, hK⟩ := hne
    exact ⟨K, hK, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨K, hK, hk⟩ := ih (hem.mono_left (subset_insert _ _))
    have hx : x ∉ ⋂₀ 𝒦 := disjoint_left.mp hem (mem_insert x S)
    rw [mem_sInter] at hx
    push Not at hx
    obtain ⟨L, hL, hl⟩ := hx
    obtain ⟨M, hM, hm, hm'⟩ := hd K hK L hL
    refine ⟨M, hM, disjoint_left.mpr ?_⟩
    intro y hy he
    rcases mem_insert_iff.mp hy with rfl | hy
    · exact hl (hm' he)
    exact disjoint_left.mp hk hy (hm he)

/-- Finite principal upper sets suffice when incomparable points can
be separated by disjoint neighbourhoods. -/
public theorem wellFiltered
    (hs : ∀ x y : X, ¬ SpecLE x y → ¬ SpecLE y x → Disjoint (𝓝 x) (𝓝 y))
    (hf : ∀ x : X, {y | SpecLE x y}.Finite) : WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hd hk U ho hsub ↦ ?_⟩
  obtain ⟨K₀, hK₀⟩ := hne
  have : Nonempty 𝒦 := ⟨⟨K₀, hK₀⟩⟩
  let C (K : 𝒦) := closure ((K : Set X) ∩ Uᶜ)
  have hc : Directed (· ⊇ ·) C := by
    intro i j
    obtain ⟨K, hK, hi, hj⟩ := hd i i.property j j.property
    exact ⟨⟨K, hK⟩, closure_mono (inter_subset_inter_left _ hi),
      closure_mono (inter_subset_inter_left _ hj)⟩
  have hem : Disjoint (K₀ ∩ Uᶜ) (⋂ i, C i) := by
    refine disjoint_left.mpr fun x hx h ↦ ?_
    obtain ⟨K, hK, ha⟩ := avoid ⟨K₀, hK₀⟩ hd ((hf x).inter_of_left Uᶜ)
      (disjoint_left.mpr fun _ hy hz ↦ hy.2 (hsub hz))
    have hsep : SeparatedNhds {x} (K ∩ Uᶜ) := by
      rw [separatedNhds_iff_disjoint, nhdsSet_singleton]
      apply ((hk K hK).1.inter_right ho.isClosed_compl).disjoint_nhdsSet_right.mpr
      intro y hy
      apply hs
      · exact fun e ↦ disjoint_left.mp ha ⟨e, hy.2⟩ hy.1
      · intro e
        exact disjoint_left.mp ha ⟨specLE_refl x, hx.2⟩
          (isSaturated_iff_forall_specLE.mp (hk K hK).2 y hy.1 x e)
    exact disjoint_left.mp hsep.disjoint_closure_right rfl (mem_iInter.mp h ⟨K, hK⟩)
  obtain ⟨K, he⟩ := ((hk K₀ hK₀).1.inter_right ho.isClosed_compl).elim_directed_family_closed
    C (fun _ ↦ isClosed_closure) hem hc
  obtain ⟨M, hM, hm, hm'⟩ := hd K₀ hK₀ K K.property
  refine ⟨M, hM, fun x hx ↦ ?_⟩
  by_contra e
  exact disjoint_left.mp he ⟨hm hx, e⟩ (subset_closure ⟨hm' hx, e⟩)

/-- Complete normality separates incomparable points. -/
public theorem wellFiltered_of_completelyNormal [CompletelyNormalSpace X]
    (hn : ¬ HasNontrivialConvergentSequence X) : WellFilteredSpace X := by
  refine wellFiltered ?_ (finite hn)
  intro x y hxy hyx
  have h₁ : Disjoint (closure {x}) {y} := disjoint_singleton_right.mpr hyx
  have h₂ : Disjoint {x} (closure {y}) := disjoint_singleton_left.mpr hxy
  simpa only [nhdsSet_singleton] using completely_normal h₁ h₂

assert_standard_axioms wellFiltered_of_completelyNormal

/-- The principal upper sets of points in an irreducible closed set form
a filtered family. Well-filteredness gives them a common point in the set. -/
public theorem quasiSober_of_wellFiltered [CompletelyNormalSpace X]
    [WellFilteredSpace X] : QuasiSober X := by
  refine ⟨fun {F} hF hc ↦ ?_⟩
  let up (x : X) := saturation ({x} : Set X)
  have mono {a b : X} (h : SpecLE a b) : up b ⊆ up a := by
    simp only [up, saturation_singleton_eq]
    exact fun _ hy ↦ h.trans hy
  have hd : DirectedOn (· ⊇ ·) (up '' F) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    rcases CompletelyNormalDSpaceSober.specLE_total_of_isPreirreducible hF.2 ha hb with h | h
    · exact ⟨up b, mem_image_of_mem up hb, mono h, subset_rfl⟩
    exact ⟨up a, mem_image_of_mem up ha, subset_rfl, mono h⟩
  have hn : ¬ ⋂₀ (up '' F) ⊆ Fᶜ := by
    intro h
    have hk : ∀ K ∈ up '' F, IsCompact K ∧ IsSaturated K := by
      rintro _ ⟨x, _, rfl⟩
      exact ⟨isCompact_saturation_singleton x, isSaturated_saturation _⟩
    obtain ⟨_, ⟨a, ha, rfl⟩, e⟩ := WellFilteredSpace.exists_subset_of_sInter_subset _
      (hF.1.image up) hd hk _ hc.isOpen_compl h
    exact e (mem_saturation_singleton a) ha
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
  refine ⟨x, subset_antisymm (closure_minimal (singleton_subset_iff.mpr
    (not_not.mp hx')) hc) (fun y hy ↦ ?_)⟩
  have e : x ∈ up y := hx _ (mem_image_of_mem up hy)
  simpa only [up, saturation_singleton_eq, mem_ofPred_eq, SpecLE] using e

assert_standard_axioms quasiSober_of_wellFiltered

end TopologyByExample.FiniteUpperCones
