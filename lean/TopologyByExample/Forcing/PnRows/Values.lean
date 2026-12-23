/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerQSet.Book
public import TopologyByExample.Forcing.TowerQSet.Narrow
public import TopologyByExample.Forcing.TowerQSet.Step
public import TopologyByExample.Forcing.PnRows.QSet
import TopologyByExample.Forcing.HechlerQSet.Preserve
import TopologyByExample.Forcing.HechlerQSet.Step
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.TowerQSet.Splitting
import TopologyByExample.Forcing.PnRows.KindBook
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerSouslin.Model
import all TopologyByExample.Forcing.TowerQSet.Book

/-!
# The cardinal invariants after an iteration with four kinds of iterands

* `IsKindBook.large`: the bounding number and the covering number of the meagre ideal are greater
  than `ℵ₁`, and `2 ^ ω = 2 ^ ω₁ = ω₂`.
* `IsKindBook.splittingNumberEqAleph1In`: without Laver–Prikry posets the splitting number is `ℵ₁`.
* `IsKindBook.narrow`: a narrow sequence of the ground model stays narrow.
* `IsKindBook.not_splittingNumberEqAleph1In`: with Laver–Prikry posets the splitting number is
  greater than `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows.IsKindBook

open TransitiveModel Runs Hechler

variable {M : CTM.{u}} {B : Book M} {A B₀ m : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The value of a name is in the extension. -/
private theorem listed_mem {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    B.listed (B.index_lt hα) F K ∈ (M.extend _ hK).carrier :=
  fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) hF
    (genericSet_mem_genericExtension _ hK.toIsFilter)

/-- There are arbitrarily late stages with copies of Hechler forcing. -/
theorem exists_hechler (h : IsKindBook B A B₀ m) (hm : m ≠ ∅) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) : ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), γ ∈ α ∧
      Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα := by
  obtain ⟨F, hF, hv⟩ := exists_constant_name (empty_mem M.carrier) (ZFSet.empty_subset _)
  obtain ⟨α, hα, hγα, h⟩ := h.late F hF γ hγ
  refine ⟨α, hα, hγα, fun K hK ↦ ?_⟩
  have hk := h K hK
  rw [hv B α (B.index_lt hα) K hK] at hk
  exact hk.hechler (not_isSouslinOrder_of_one fun _ ↦ ZFSet.notMem_empty _) hm.symm rfl

/-- There are arbitrarily late stages with copies of Laver–Prikry posets. -/
theorem exists_prikry (h : IsKindBook B A B₀ m) (hm : m ∈ M.carrier)
    (hms : m ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hS : ∀ T, ¬ IsSouslinOrder T (aleph1In M.carrier) m) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) : ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), γ ∈ α ∧
      Tower.AlwaysPrikry M B.mem B.func A (apply B.f α) hα := by
  obtain ⟨F, hF, hv⟩ := exists_constant_name hm hms
  obtain ⟨α, hα, hγα, h⟩ := h.late F hF γ hγ
  refine ⟨α, hα, hγα, fun K hK ↦ ?_⟩
  have hk := h K hK
  rw [hv B α (B.index_lt hα) K hK] at hk
  exact hk.prikry (hS _) rfl

/-- The bounding number and the covering number of the meagre ideal are greater than `ℵ₁`, and
`2 ^ ω = 2 ^ ω₁ = ω₂`. -/
theorem large (h : IsKindBook B A B₀ m) (hGCH : GCHIn M.carrier) (hm : m ≠ ∅)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧ PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
        ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨E, hE, hs⟩ := exists_eventuallySplits (gchIn_implies_chIn hGCH)
  obtain ⟨hBn, hC⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering M B.mem B.func hE hs
    (fun _ hγ ↦ h.exists_hechler hm hγ) hG
  have hnCH : ¬ CHIn (M.extend _ hG).carrier := fun h ↦
    hBn (chIn_implies_boundingNumberEqAleph1In h)
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem hnCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M _
    (fsIter_hasCCC M B.mem B.func _ B.index_top) hasInjectionIn_fsDomain_aleph2 hGCH hG
  exact ⟨⟨h2, h0⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
    (powersetIn_mem omega_mem) h1 h2, hBn, hC⟩

/-- If the mark is not a relation, then no Laver–Prikry posets are used and the splitting number is
`ℵ₁`. -/
theorem splittingNumberEqAleph1In (h : IsKindBook B A B₀ m) (hCH : CHIn M.carrier)
    (hB : B₀ ∈ M.carrier) (hm : ¬ m ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hG : IsGeneric (B.poset B.index_top) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨E, hE, hs⟩ := exists_eventuallySplits hCH
  have hsplit := Avoid.eventuallySplits_mixed M B.mem B.func hE hs (fun β hβ ↦ by
    obtain ⟨F, hF, h'⟩ := h.stage β hβ
    refine ⟨h.good β hβ, fun K hK ↦ ?_⟩
    have hk := h' K hK
    have hne : B.listed (B.index_lt hβ) F K ≠ m := fun he ↦ hm <| he ▸ by
      unfold Book.listed fsEvalRel
      exact ZFSet.sep_subset
    by_cases hS : IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier)
        (B.listed (B.index_lt hβ) F K)
    · exact .inl (hk.souslin hS).1
    by_cases h0 : B.listed (B.index_lt hβ) F K = ∅
    · exact .inr (.inl (hk.hechler hS hne h0))
    · exact .inr (.inr ⟨B₀, subset_genericExtension _ hK.one_mem hB, _, listed_mem hβ hF hK,
        hk.avoid hS hne h0⟩)) _ B.index_top G hG
  rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG] at hsplit
  exact hsplit.splittingNumberEqAleph1In (subset_genericExtension _ hG.one_mem hE)

/-- A narrow increasing sequence of the ground model stays narrow. -/
theorem narrow (h : IsKindBook B A B₀ m) (hCH : CHIn M.carrier) (hA : A ∈ M.carrier)
    (hAi : Tower.Increasing A (aleph1In M.carrier))
    (hAn : Tower.Narrow M.carrier A (aleph1In M.carrier)) (hB : B₀ ∈ M.carrier) {α : ZFSet.{u}}
    (hα : B.Index α) (hG : IsGeneric (B.poset hα) G) :
    Tower.Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  refine Tower.narrow_iteration M B.mem B.func hA hAn (fun β hβ ↦ ⟨h.good β hβ, fun K hK ↦ ?_⟩)
    α hα G hG
  obtain ⟨F, hF, h'⟩ := h.stage β hβ
  have hk := h' K hK
  by_cases hS : IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier)
      (B.listed (B.index_lt hβ) F K)
  · exact .inl (hk.souslin hS).1
  refine .inr fun hN ↦ ?_
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨h1, hCH'⟩ := Tower.stage_ch M B.mem B.func hCH hβ hK
  have hO := hsub (aleph1In_mem (M := M.carrier))
  have hSm := listed_mem hβ hF hK
  have hRO := hk.subset
  change Tower.Robust _ A _ (B.rel hβ K)
  by_cases hm : B.listed (B.index_lt hβ) F K = m
  · obtain ⟨U, hU, -, -, hg, e, he, hc⟩ := hk.prikry hS hm
    have hg := hg (h1 ▸ Tower.exists_good hCH' (hsub hA) (h1.symm ▸ hN))
    rw [← h1] at hN hc hRO hAi hg ⊢
    exact Tower.robust_dual hc hU hg he (hsub hA) hN hAi hRO
  by_cases h0 : B.listed (B.index_lt hβ) F K = ∅
  · obtain ⟨e, he, hc⟩ := hk.hechler hS hm h0
    rw [← h1] at hN hc hRO hO ⊢
    exact hN.robust_of_test (hsub hA) fun Neg hn Pos hnm hpm hnp ξ₀ hex ↦
      exists_test_sets hc hO he hn hnm hpm hnp hRO hex
  · obtain ⟨e, he, hc⟩ := hk.avoid hS hm h0
    rw [← h1] at hN hc hRO hO ⊢
    exact hN.robust_of_test (hsub hA) fun Neg hn Pos hnm hpm hnp ξ₀ hex ↦
      Avoid.exists_test_sets hc (hsub hB) hSm hO he hn hnm hpm hnp hRO hex

/-- With Laver–Prikry posets the splitting number is greater than `ℵ₁`. -/
theorem not_splittingNumberEqAleph1In (h : IsKindBook B A B₀ m) (hCH : CHIn M.carrier)
    (hA : A ∈ M.carrier) (hAi : Tower.Increasing A (aleph1In M.carrier))
    (hAn : Tower.Narrow M.carrier A (aleph1In M.carrier)) (hB : B₀ ∈ M.carrier)
    (hm : m ∈ M.carrier) (hms : m ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hS : ∀ T, ¬ IsSouslinOrder T (aleph1In M.carrier) m)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
  Tower.not_splittingNumberEqAleph1In M hCH B.mem B.func hA
    (fun _ hα _ hK ↦ h.narrow hCH hA hAi hAn hB (B.index_lt hα) hK)
    (fun _ hγ ↦ h.exists_prikry hm hms hS hγ) hG

assert_standard_axioms large
assert_standard_axioms splittingNumberEqAleph1In
assert_standard_axioms narrow
assert_standard_axioms not_splittingNumberEqAleph1In

end TopologyByExample.Forcing.PnRows.IsKindBook
