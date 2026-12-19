/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallNetworks
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.CountableChainCondition

/-!
# A base from disjoint neighbourhoods in core-compact spaces

Choose disjoint neighbourhoods once for each pair admitting them. Given
open sets V way below U, each point outside the closure of U has a finite
intersection of chosen neighbourhoods missing V. If the countable chain
condition holds, countably many of these suffice to cover a dense subset of
the exterior of U.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.CoreWeight

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem codes {α : Type u} (ha : #α ≤ 𝔠) :
    #{s : Set α // #s ≤ ℵ₀} ≤ 𝔠 :=
  (mk_bounded_set_le α ℵ₀).trans
    ((power_le_power_right (max_le ha aleph0_le_continuum)).trans_eq continuum_power_aleph0)

private theorem finite_separators {U V : Set X} (hu : IsOpen U) (hv : WayBelowOpen V U)
    (T : X → X → Set X)
    (ht : ∀ x y, SeparatedNhds ({x} : Set X) {y} →
      IsOpen (T x y) ∧ y ∈ T x y ∧ x ∈ (closure (T x y))ᶜ)
    (y : X) (hy : y ∉ closure U) :
    ∃ s : Set X, s.Finite ∧ IsOpen (⋂ x ∈ s, T x y) ∧ y ∈ ⋂ x ∈ s, T x y ∧
      Disjoint V (⋂ x ∈ s, T x y) := by
  have sep (x : X) (hx : x ∈ U) : SeparatedNhds ({x} : Set X) {y} :=
    ⟨U, (closure U)ᶜ, hu, isClosed_closure.isOpen_compl, singleton_subset_iff.mpr hx,
      singleton_subset_iff.mpr hy, disjoint_left.mpr fun _ h h' ↦ h' (subset_closure h)⟩
  let S (x : X) := (closure (T x y))ᶜ
  obtain ⟨F, hs, hf, hc⟩ := hv.2 (S '' U)
    (by rintro _ ⟨x, _, rfl⟩; exact isClosed_closure.isOpen_compl)
    (fun x hx ↦ mem_sUnion.mpr ⟨_, mem_image_of_mem S hx, (ht x y (sep x hx)).2.2⟩)
  choose f hfu he using fun b : F ↦ hs b.property
  have : Finite F := hf
  have hfin := finite_range f
  have hsub : range f ⊆ U := range_subset_iff.mpr hfu
  refine ⟨_, hfin, hfin.isOpen_biInter ?_, ?_, ?_⟩
  · exact fun x hx ↦ (ht x y (sep x (hsub hx))).1
  · exact mem_iInter₂.mpr fun x hx ↦ (ht x y (sep x (hsub hx))).2.1
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  obtain ⟨b, hb, hzb⟩ := mem_sUnion.mp (hc hz)
  have hmiss : z ∈ S (f ⟨b, hb⟩) := (he ⟨b, hb⟩).symm ▸ hzb
  exact hmiss (subset_closure (mem_iInter₂.mp hz' _ (mem_range_self _)))

/-- A semiregular core-compact space of cardinality at most continuum
satisfying the countable chain condition has weight at most continuum. -/
theorem weight [SemiregularSpace X] [CoreCompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hc : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  classical
  have pick (x y : X) (h : SeparatedNhds ({x} : Set X) {y}) :
      ∃ T : Set X, IsOpen T ∧ y ∈ T ∧ x ∈ (closure T)ᶜ := by
    obtain ⟨S, T, hs, ht, hx, hy, hd⟩ := h
    refine ⟨T, ht, hy rfl, fun h ↦ ?_⟩
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h S hs (hx rfl)
    exact disjoint_left.mp hd hz hz'
  choose! T ht using pick
  let A := X × {s : Set X // #s ≤ ℵ₀}
  let B (p : A) := ⋂ x ∈ p.2.val, T x p.1
  let W (c : {s : Set A // #s ≤ ℵ₀}) := (closure (⋃ p ∈ c.val, B p))ᶜ
  have ha : #A ≤ 𝔠 := by
    unfold A
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hc (codes hc)).trans_eq (mul_eq_self aleph0_le_continuum)
  refine ⟨range W, ?_, mk_range_le.trans (codes ha)⟩
  refine SemiregularSpace.isTopologicalBasis.isTopologicalBasis_of_exists_subset ?_ ?_
  · rintro _ ⟨c, rfl⟩
    exact isClosed_closure.isOpen_compl
  intro U hu x hx
  have hreg : interior (closure U) = U := hu
  have ho : IsOpen U := hreg ▸ isOpen_interior
  obtain ⟨V, hv, hxv, hway⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hx
  let Y := (closure U)ᶜ
  have hy : IsOpen Y := isClosed_closure.isOpen_compl
  have : WeaklyLindelofSpace Y := WeaklyLindelofSpace.of_ccc
    (ccc_of_isOpenEmbedding hy.isOpenEmbedding_subtypeVal hccc)
  choose s hf hop hmem hd using fun y : Y ↦ finite_separators ho hway T ht y y.property
  let a (y : Y) : A := ⟨y, s y, le_aleph0_iff_set_countable.mpr (hf y).countable⟩
  obtain ⟨J, hj, hden⟩ := WeaklyLindelofSpace.elim (fun y : Y ↦ (Subtype.val : Y → X) ⁻¹' B (a y))
    (fun y ↦ (hop y).preimage continuous_subtypeVal) (fun y ↦ ⟨y, hmem y⟩)
  let c : {s : Set A // #s ≤ ℵ₀} := ⟨a '' J, le_aleph0_iff_set_countable.mpr (hj.image a)⟩
  refine ⟨W c, mem_range_self _, ?_, ?_⟩
  · intro hin
    obtain ⟨z, hz, hzc⟩ := mem_closure_iff.mp hin V hv hxv
    obtain ⟨p, ⟨i, _, rfl⟩, hz'⟩ := mem_iUnion₂.mp hzc
    exact disjoint_left.mp (hd i) hz hz'
  · have hcov : Y ⊆ closure (⋃ p ∈ c.val, B p) := by
      intro y hy'
      refine mem_closure_iff.mpr fun O ho' hyo ↦ ?_
      obtain ⟨z, hz, hz'⟩ := hden.inter_open_nonempty _
        (ho'.preimage (continuous_subtypeVal (p := (· ∈ Y)))) ⟨⟨y, hy'⟩, hyo⟩
      obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hz'
      exact ⟨z, hz, mem_iUnion₂.mpr ⟨a i, mem_image_of_mem a hi, hzi⟩⟩
    have hsub : W c ⊆ closure U := fun _ h ↦ Classical.byContradiction fun hn ↦ h (hcov hn)
    exact (interior_maximal hsub isClosed_closure.isOpen_compl).trans hreg.subset

end TopologyByExample.CoreWeight
