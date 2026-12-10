/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.OnePointCompactification
public import TopologyByExample.Theorems.SeqCompactProduct
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# A sequentially compact Hausdorff space that is not Urysohn

Let `B = ω₁ × (ℕ ∪ {∞})`, the product of the first uncountable ordinal with the one-point
compactification of `ℕ`. Adjoin two poles `pole false` and `pole true` to `B`. A set `U` is open
when its trace on `B` is open and, whenever it contains `pole i`, it contains the tail
`(β, ω₁) × {n | n ≡ i mod 2}` for some `β < ω₁` (even columns for `pole false`, odd columns for
`pole true`).

* The space is Hausdorff: `B` is an open Hausdorff subspace, a point `(α, q)` of `B` is separated
  from a pole by `[0, α] × (ℕ ∪ {∞})`, and the two poles use tails of opposite parity.
* It is not Urysohn: for any neighbourhoods of the two poles, a point `(α, ∞)` with `α` beyond
  both tails is a limit of even columns and of odd columns, so it lies in both closures.
* It is sequentially compact, being the union of the continuous image of the sequentially compact
  space `B` with two points.

This is a variant of the classical constructions of Hausdorff non-Urysohn spaces (two points
attached to two families of points accumulating at common limits), built over a sequentially
compact base so that the result is sequentially compact, hence countably compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact

/-- The base space `ω₁ × (ℕ ∪ {∞})`. -/
abbrev Base : Type := OmegaOne × OnePoint ℕ

/-- The points of the space: the points of `Base` and two poles. -/
inductive Pt : Type
  /-- A point of the base space. -/
  | old : Base → Pt
  /-- One of the two poles. -/
  | pole : Bool → Pt

/-- The basic tail at the pole `i`: columns of parity `i` beyond `β`. -/
def tail (i : Bool) (β : OmegaOne) : Set Base :=
  Ioi β ×ˢ (((↑) : ℕ → OnePoint ℕ) '' {n | n % 2 = i.toNat})

/-- Tails shrink as `β` grows. -/
theorem tail_anti {i : Bool} {β γ : OmegaOne} (h : β ≤ γ) : tail i γ ⊆ tail i β :=
  prod_mono (Ioi_subset_Ioi h) Subset.rfl

/-- Tails are open in the base space. -/
theorem isOpen_tail (i : Bool) (β : OmegaOne) : IsOpen (tail i β) :=
  isOpen_Ioi.prod (OnePoint.isOpen_image_coe.2 (isOpen_discrete _))

/-- The topology: open trace on `Base`, and a tail of the right parity at each pole. -/
instance : TopologicalSpace Pt where
  IsOpen U := IsOpen (Pt.old ⁻¹' U) ∧ ∀ i, Pt.pole i ∈ U → ∃ β, tail i β ⊆ Pt.old ⁻¹' U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨⊥, subset_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun i hi ↦ ?_⟩
    obtain ⟨β, hβ⟩ := hs.2 i hi.1
    obtain ⟨γ, hγ⟩ := ht.2 i hi.2
    exact ⟨max β γ, subset_inter ((tail_anti (le_max_left β γ)).trans hβ)
      ((tail_anti (le_max_right β γ)).trans hγ)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun i hi ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun t ht ↦ (hS t ht).1
    · obtain ⟨t, htS, hit⟩ := mem_sUnion.1 hi
      obtain ⟨β, hβ⟩ := (hS t htS).2 i hit
      exact ⟨β, hβ.trans (preimage_mono (subset_sUnion_of_mem htS))⟩

/-- The definition of the open sets. -/
theorem isOpen_iff {U : Set Pt} :
    IsOpen U ↔ IsOpen (Pt.old ⁻¹' U) ∧ ∀ i, Pt.pole i ∈ U → ∃ β, tail i β ⊆ Pt.old ⁻¹' U :=
  Iff.rfl

/-- The inclusion of the base space is continuous. -/
theorem continuous_old : Continuous Pt.old :=
  continuous_def.2 fun _ hU ↦ hU.1

/-- The inclusion of the base space is injective. -/
theorem old_injective : Function.Injective Pt.old := fun _ _ h ↦ by cases h; rfl

/-- Open subsets of the base space are open in the whole space. -/
theorem isOpen_image_old {V : Set Base} (hV : IsOpen V) : IsOpen (Pt.old '' V) := by
  refine ⟨by rwa [old_injective.preimage_image], fun i hi ↦ ?_⟩
  obtain ⟨_, _, h⟩ := hi
  cases h

/-- The basic open neighbourhood of a pole. -/
def poleNhd (i : Bool) (β : OmegaOne) : Set Pt :=
  insert (Pt.pole i) (Pt.old '' tail i β)

/-- The basic neighbourhoods of the poles are open. -/
theorem isOpen_poleNhd (i : Bool) (β : OmegaOne) : IsOpen (poleNhd i β) := by
  have hpre : Pt.old ⁻¹' poleNhd i β = tail i β := by
    ext y
    simp [poleNhd, old_injective.eq_iff]
  refine ⟨hpre ▸ isOpen_tail i β, fun j hj ↦ ?_⟩
  rcases hj with h | ⟨_, _, h⟩
  · cases h
    exact ⟨β, hpre.symm ▸ Subset.rfl⟩
  · cases h

/-- A natural number has only one parity. -/
theorem mod_two_toNat_injective {i j : Bool} {n : ℕ} (hi : n % 2 = i.toNat)
    (hj : n % 2 = j.toNat) : i = j := by
  cases i <;> cases j <;> simp_all

/-- The space is Hausdorff. -/
instance : T2Space Pt := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with y₁ | i <;> rcases y with y₂ | j
  · have hne : y₁ ≠ y₂ := fun h ↦ hxy (h ▸ rfl)
    obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation hne
    refine ⟨_, _, isOpen_image_old hu, isOpen_image_old hv, mem_image_of_mem _ hxu,
      mem_image_of_mem _ hyv, ?_⟩
    exact (disjoint_image_iff old_injective).2 huv
  · refine ⟨Pt.old '' (Iic y₁.1 ×ˢ univ), poleNhd j y₁.1,
      isOpen_image_old ((OmegaOne.isOpen_Iic _).prod isOpen_univ), isOpen_poleNhd j y₁.1,
      mem_image_of_mem _ ⟨mem_Iic.2 le_rfl, mem_univ _⟩, mem_insert _ _, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨z, hz, rfl⟩ hz'
    rcases hz' with h | ⟨w, hw, hwz⟩
    · cases h
    · cases old_injective hwz
      exact (not_lt.2 (mem_Iic.1 hz.1)) (mem_Ioi.1 hw.1)
  · refine ⟨poleNhd i y₂.1, Pt.old '' (Iic y₂.1 ×ˢ univ), isOpen_poleNhd i y₂.1,
      isOpen_image_old ((OmegaOne.isOpen_Iic _).prod isOpen_univ), mem_insert _ _,
      mem_image_of_mem _ ⟨mem_Iic.2 le_rfl, mem_univ _⟩, ?_⟩
    rw [disjoint_right]
    rintro _ ⟨z, hz, rfl⟩ hz'
    rcases hz' with h | ⟨w, hw, hwz⟩
    · cases h
    · cases old_injective hwz
      exact (not_lt.2 (mem_Iic.1 hz.1)) (mem_Ioi.1 hw.1)
  · have hij : i ≠ j := fun h ↦ hxy (h ▸ rfl)
    refine ⟨poleNhd i ⊥, poleNhd j ⊥, isOpen_poleNhd i ⊥, isOpen_poleNhd j ⊥, mem_insert _ _,
      mem_insert _ _, ?_⟩
    rw [disjoint_left]
    rintro z hz hz'
    rcases hz with h | ⟨w, hw, rfl⟩ <;> rcases hz' with h' | ⟨w', hw', hww'⟩
    · exact hij (by rw [h] at h'; cases h'; rfl)
    · rw [h] at hww'
      cases hww'
    · cases h'
    · cases old_injective hww'
      obtain ⟨-, n, hn, hnw⟩ := hw
      obtain ⟨-, n', hn', hnw'⟩ := hw'
      rw [← hnw'] at hnw
      cases OnePoint.coe_injective hnw
      exact hij (mod_two_toNat_injective hn hn')

/-- Every point `(α, ∞)` with `α > β` lies in the closure of the tail of the pole `i`. -/
theorem old_mem_closure_tail (i : Bool) {β α : OmegaOne} (hβα : β < α) :
    Pt.old (α, ∞) ∈ closure (Pt.old '' tail i β) := by
  rw [mem_closure_iff_nhds]
  intro W hW
  have hW' : Pt.old ⁻¹' W ∈ 𝓝 ((α, ∞) : Base) := continuous_old.continuousAt.preimage_mem_nhds hW
  have hcoe : Tendsto ((↑) : ℕ → OnePoint ℕ) atTop (𝓝 ∞) := by
    have h := OnePoint.tendsto_coe_infty (X := ℕ)
    rwa [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at h
  have hlin : Tendsto (fun n : ℕ ↦ 2 * n + i.toNat) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ show id n ≤ _ by simp only [id]; omega) tendsto_id
  have hseq : Tendsto (fun n : ℕ ↦ ((α, ((2 * n + i.toNat : ℕ) : OnePoint ℕ)) : Base)) atTop
      (𝓝 (α, ∞)) :=
    tendsto_const_nhds.prodMk_nhds (hcoe.comp hlin)
  obtain ⟨n, hn⟩ := (hseq.eventually hW').exists
  refine ⟨_, hn, mem_image_of_mem _ ⟨hβα, 2 * n + i.toNat, ?_, rfl⟩⟩
  change (2 * n + i.toNat) % 2 = i.toNat
  cases i <;> simp [Nat.add_mod]

/-- The space is not Urysohn: neighbourhoods of the two poles always have meeting closures. -/
theorem not_t25Space : ¬T25Space Pt := fun _ ↦ by
  obtain ⟨s, hs, t, ht, hst⟩ :=
    exists_nhds_disjoint_closure (x := Pt.pole false) (y := Pt.pole true) (by simp)
  obtain ⟨U, hUs, hUo, hU⟩ := mem_nhds_iff.1 hs
  obtain ⟨V, hVt, hVo, hV⟩ := mem_nhds_iff.1 ht
  obtain ⟨β, hβ⟩ := hUo.2 false hU
  obtain ⟨γ, hγ⟩ := hVo.2 true hV
  obtain ⟨α, hα⟩ := exists_gt (max β γ)
  have h1 : Pt.old (α, ∞) ∈ closure s := closure_mono
    ((image_subset_iff.2 hβ).trans hUs) (old_mem_closure_tail false ((le_max_left _ _).trans_lt hα))
  have h2 : Pt.old (α, ∞) ∈ closure t := closure_mono
    ((image_subset_iff.2 hγ).trans hVt) (old_mem_closure_tail true ((le_max_right _ _).trans_lt hα))
  exact hst.le_bot ⟨h1, h2⟩

/-- The space is sequentially compact. -/
instance : SeqCompactSpace Pt := by
  have : SeqCompactSpace (OnePoint ℕ) := seqCompactSpace_onePoint_of_firstCountableTopology
  have huniv : (univ : Set Pt) = range Pt.old ∪ {Pt.pole false} ∪ {Pt.pole true} := by
    ext x
    rcases x with y | i
    · simp
    · cases i <;> simp
  rw [← isSeqCompact_univ_iff, huniv, ← image_univ]
  exact ((isSeqCompact_univ.image continuous_old.seqContinuous).union isSeqCompact_singleton).union
    isSeqCompact_singleton

/-- The space is a Baire space, because `Base = ω₁ × (ℕ ∪ {∞})` is a dense open locally compact
Hausdorff (hence Baire) subspace. -/
theorem baireSpace : BaireSpace Pt := by
  have hBase_lc : LocallyCompactSpace Base := inferInstance
  have hBase_baire : BaireSpace Base := BaireSpace.of_t2Space_locallyCompactSpace
  have hdense : Dense (range Pt.old) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases x with
    | old y => exact ⟨Pt.old y, hxU, mem_range_self y⟩
    | pole i =>
      obtain ⟨β, hβ⟩ := (isOpen_iff.mp hUo).2 i hxU
      refine ⟨Pt.old (Order.succ β, (i.toNat : OnePoint ℕ)), hβ ?_, mem_range_self _⟩
      exact ⟨Order.lt_succ β, i.toNat, by cases i <;> decide, rfl⟩
  refine ⟨fun f hfo hfd ↦ ?_⟩
  have hbase_dense : Dense (⋂ n, Pt.old ⁻¹' f n) :=
    dense_iInter_of_isOpen (fun n ↦ (hfo n).preimage continuous_old) fun n ↦ by
      rw [dense_iff_inter_open]
      intro V hVo ⟨y, hyV⟩
      obtain ⟨z, hzV, hzf⟩ := (hfd n).inter_open_nonempty (Pt.old '' V)
        (isOpen_image_old hVo) ⟨Pt.old y, y, hyV, rfl⟩
      obtain ⟨w, hwV, rfl⟩ := hzV
      exact ⟨w, hwV, hzf⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨z, hzU, ⟨y, rfl⟩⟩ := hdense.inter_open_nonempty U hUo hUne
  obtain ⟨w, hwU, hwI⟩ := hbase_dense.inter_open_nonempty (Pt.old ⁻¹' U)
    (hUo.preimage continuous_old) ⟨y, hzU⟩
  exact ⟨Pt.old w, hwU, mem_iInter.mpr fun n ↦ mem_iInter.mp hwI n⟩

end TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact
