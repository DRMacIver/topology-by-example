/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DomainTheoryMainClosures
public import TopologyByExample.Theorems.PSpaces
import Mathlib.Tactic.TypeStar

/-!
# Cardinal bounds from principal neighbourhoods and finite covers

The bases used in `DomainTheoryCore` for countable C-spaces and second
countable Noetherian spaces give analogous bounds at the continuum.
The Scott topology on the first uncountable ordinal with its endpoint
illustrates the distinction between a basis of principal upper sets and
closure under countable intersections of open sets.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Topology TopologicalSpace Set
open Cardinal hiding univ

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- On a C-space the interiors of principal upper sets suffice. -/
theorem weightAtMostContinuum_of_cSpace [CSpace X] (h : #X ≤ 𝔠) :
    WeightAtMostContinuum X := by
  let B (y : X) := interior (saturation ({y} : Set X))
  refine ⟨range B, ?_, mk_range_le.trans h⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hu ↦ ?_
  · rintro _ ⟨y, rfl⟩
    exact isOpen_interior
  obtain ⟨y, hy, hxy⟩ := CSpace.exists_mem_interior_saturation U hu x hx
  refine ⟨B y, mem_range_self y, hxy, fun z hz ↦ ?_⟩
  have hle : SpecLE y z := by
    have hm : z ∈ saturation ({y} : Set X) := interior_subset hz
    rwa [saturation_singleton_eq] at hm
  exact specLE_iff_forall_isOpen.mp hle U hu hy

/-- On a Noetherian T₀ space each point has a finite code in any given basis. -/
theorem cardinalityAtMostContinuum_of_noetherian_weight [NoetherianSpace X] [T0Space X]
    [h : WeightAtMostContinuum X] : #X ≤ 𝔠 := by
  classical
  obtain ⟨B, hb, hc⟩ := h.out
  let U (x : X) := (closure ({x} : Set X))ᶜ
  have code (x : X) : ∃ F : Finset B, U x = ⋃ b ∈ F, b.val := by
    have hcov : U x ⊆ ⋃ b ∈ {b : B | b.val ⊆ U x}, b.val := by
      intro y hy
      obtain ⟨b, hB, hyb, hs⟩ := hb.exists_subset_of_mem_open hy isClosed_closure.isOpen_compl
      exact mem_iUnion₂.mpr ⟨⟨b, hB⟩, hs, hyb⟩
    obtain ⟨S, hs, hf, hu⟩ := (NoetherianSpace.isCompact (U x)).elim_finite_subcover_image
      (fun b _ ↦ hb.isOpen b.property) hcov
    refine ⟨hf.toFinset, subset_antisymm ?_ ?_⟩
    · simpa using hu
    · exact iUnion₂_subset fun b hmem ↦ hs (hf.mem_toFinset.mp hmem)
  choose f hf using code
  have hi : Function.Injective f := by
    intro x y he
    have hxy : U x = U y := by rw [hf x, he, ← hf y]
    exact (inseparable_iff_closure_eq.mpr (compl_injective hxy)).eq
  refine (mk_le_of_injective hi).trans ?_
  by_cases hinf : Infinite B
  · rwa [mk_finset_of_infinite]
  · have : Finite B := not_infinite_iff_finite.mp hinf
    exact mk_le_aleph0.trans aleph0_lt_continuum.le

namespace OmegaOneSuccScottSpace

/-- The cardinal estimate does not require the continuum hypothesis. -/
theorem mk_le_continuum : #OmegaOneSuccScottSpace ≤ 𝔠 :=
  omegaOneSuccScottSpace_mk.le.trans aleph_one_le_continuum

private def ray (b : OmegaOne) : Set OmegaOneSuccScottSpace :=
  {x | (b : WithTop OmegaOne) < x.val}

/-- Every nonempty open contains the top and a smaller point. -/
theorem no_isolated : ¬HasIsolatedPoint OmegaOneSuccScottSpace := by
  rintro ⟨x, ho⟩
  have h : (⟨⊤⟩ : OmegaOneSuccScottSpace) = x := mem_singleton_iff.mp
    (specLE_iff_forall_isOpen.mp (specLE_iff.mpr (show x.val ≤ ⊤ from le_top))
      _ ho (mem_singleton x))
  subst x
  rcases isOpen_iff.mp ho with he | he | ⟨b, he⟩
  · exact (singleton_nonempty _).ne_empty he
  · have hm : (⟨(⊥ : OmegaOne)⟩ : OmegaOneSuccScottSpace) ∈
        ({⟨⊤⟩} : Set OmegaOneSuccScottSpace) := by
      rw [he]
      trivial
    exact WithTop.coe_ne_top (congrArg val (mem_singleton_iff.mp hm))
  · have hm : (⟨(Order.succ b : OmegaOne)⟩ : OmegaOneSuccScottSpace) ∈
        ({⟨⊤⟩} : Set OmegaOneSuccScottSpace) := by
      rw [he]
      exact WithTop.coe_lt_coe.mpr (Order.lt_succ b)
    exact WithTop.coe_ne_top (congrArg val (mem_singleton_iff.mp hm))

/-- The intersection of the open tails above the finite ordinals is not open. -/
theorem not_pSpace : ¬PSpace OmegaOneSuccScottSpace := by
  intro h
  let b (n : ℕ) := (Order.succ^[n]) (⊥ : OmegaOne)
  let U := ⋂ n, ray (b n)
  have ho : IsOpen U := PSpace.isOpen_iInter _ fun n ↦
    isOpen_iff.mpr (Or.inr (Or.inr ⟨b n, rfl⟩))
  have ht : (⟨⊤⟩ : OmegaOneSuccScottSpace) ∈ U :=
    mem_iInter.mpr fun n ↦ WithTop.coe_lt_top (b n)
  have hb : (⟨(⊥ : OmegaOne)⟩ : OmegaOneSuccScottSpace) ∉ U :=
    fun hx ↦ lt_irrefl ((⊥ : OmegaOne) : WithTop OmegaOne) (mem_iInter.mp hx 0)
  rcases isOpen_iff.mp ho with he | he | ⟨a, he⟩
  · rw [he] at ht
    exact ht
  · exact hb (by rw [he]; trivial)
  have ha : (⟨(Order.succ a : OmegaOne)⟩ : OmegaOneSuccScottSpace) ∈ U := by
    rw [he]
    exact WithTop.coe_lt_coe.mpr (Order.lt_succ a)
  have haa : (⟨a⟩ : OmegaOneSuccScottSpace) ∈ U := by
    refine mem_iInter.mpr fun n ↦ WithTop.coe_lt_coe.mpr ?_
    have hlt : b (n + 1) < Order.succ a := WithTop.coe_lt_coe.mp (mem_iInter.mp ha (n + 1))
    rw [show b (n + 1) = Order.succ (b n) from Function.iterate_succ_apply' _ _ _] at hlt
    exact Order.succ_lt_succ_iff.mp hlt
  rw [he] at haa
  exact lt_irrefl (a : WithTop OmegaOne) haa

end OmegaOneSuccScottSpace
end TopologyByExample
