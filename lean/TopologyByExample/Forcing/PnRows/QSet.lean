/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.PnRows.Kinds
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.PnRows.RowSouslin
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerQSet.Separate
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# A `Q`-set from an iteration with four kinds of iterands

* `IsKindBook`: the iterands of an iteration are of the kinds described by `IsKind`.
* `IsKindBook.existsQSetIn`: the coded reals of the ground model form a `Q`-set in the last model.
* `IsKindBook.not_existsBinarySouslinTreeIn`: the last model has no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs Avoid

variable {M : CTM.{u}}

/-- All iterands are of the kinds described by `IsKind`, and each name for a relation is listed at
arbitrarily late stages. -/
structure IsKindBook (B : Book M) (A B₀ m : ZFSet.{u}) : Prop where
  /-- The stages use their names. -/
  good : ∀ α ∈ aleph2In M.carrier, B.Good α
  /-- At each stage some name is listed. -/
  stage : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      IsKind (M.extend _ hK).carrier A B₀ m (aleph1In M.carrier) (B.rel hα K)
        (B.listed (B.index_lt hα) F K)
  /-- Each name is listed at arbitrarily late stages. -/
  late : ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
    ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      IsKind (M.extend _ hK).carrier A B₀ m (aleph1In M.carrier) (B.rel hα K)
        (B.listed (B.index_lt hα) F K)

/-- A relation without successors of `1` is not a Souslin order. -/
theorem not_isSouslinOrder_of_one {T : Set ZFSet.{u}} {S : ZFSet.{u}}
    (h : ∀ y, ZFSet.pair (zfNat 1) y ∉ S) : ¬ IsSouslinOrder T (aleph1In M.carrier) S := fun hS ↦ by
  have h1 : zfNat.{u} 1 ∈ aleph1In M.carrier := omega_subset_aleph1In (zfNat_mem_omega 1)
  obtain ⟨y, -, -, hy⟩ := hS.above _ h1 _ h1
  exact h y hy

namespace IsKindBook

variable {B : Book M} {A B₀ m : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The last model has no Souslin trees. -/
theorem not_existsBinarySouslinTreeIn (h : IsKindBook B A B₀ m)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  not_existsBinarySouslinTreeIn_of_destroys B h.good (fun F hF γ hγ ↦ by
    obtain ⟨α, hα, hγα, h⟩ := h.late F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK).souslin⟩) hG

/-- **The `Q`-set.** The coded reals form an uncountable `Q`-set in the last model. -/
theorem existsQSetIn (h : IsKindBook B A B₀ m) {x i : ZFSet.{u}} (hB : Codes M.carrier x i B₀)
    (hm : ∀ ξ, ZFSet.pair ∅ ξ ∉ m) (hG : IsGeneric (B.poset B.index_top) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have h1M := aleph1In_mem (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hxN := hsub hB.x_mem
  have hxF := isFunction_of_isFunc hB.func
  refine ⟨ran x, ran_mem hxN, fun hc ↦ not_isCountableIn_aleph1In (M := N) ?_, fun y hy ↦ ?_,
    fun A' hA hAx ↦ ?_⟩
  · rw [e1]
    refine isCountableIn_of_hasInjectionIn (hsub h1M) (ran_mem hxN) ⟨x, hxN, ⟨fun z hz ↦ ?_,
      hB.func.2⟩, fun a ha b hb y _ h h' ↦ hB.inj a ha b hb ?_⟩ hc
    · obtain ⟨a, ha, y, -, rfl⟩ := ZFSet.mem_prod.mp (hB.func.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
    · rw [apply_eq_of_mem hxF h, apply_eq_of_mem hxF h']
  · obtain ⟨a, ha⟩ := mem_ran.mp hy
    obtain ⟨hyM, hyf⟩ := mem_cantorRealsIn.mp (ZFSet.pair_mem_prod.mp (hB.func.1 ha)).2
    exact mem_cantorRealsIn.mpr ⟨hsub hyM, hyf⟩
  -- the relation which codes the subset
  let S := ZFSet.pairSep (fun z ξ ↦ z = ∅ ∧ ∃ y ∈ A', ZFSet.pair ξ y ∈ x) (aleph1In M.carrier)
    (aleph1In M.carrier)
  have hS : S ∈ N := pairSep_mem ((((PureDelta0.isEmpty 0).and (PureDelta0.bex 2
    (PureDelta0.pair_mem 2 0 4))).toDefinable2 (M := N) [A', x]
      (by simpa using ⟨hA, hxN⟩)).of_iff fun _ _ ↦ Iff.rfl) (hsub h1M) (hsub h1M)
  have hSm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) :
      ZFSet.pair ∅ ξ ∈ S ↔ apply x ξ ∈ A' := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨h0, hξ, rfl, _, h, pair_apply hB.func hξ⟩⟩
    rintro ⟨-, -, -, y, hy, hp⟩
    rwa [apply_eq_of_mem hxF hp]
  by_cases hS0 : S = ∅
  · refine ⟨∅, empty_mem N, isCountableIn_empty, fun y hy ↦ iff_of_false (fun hyA ↦ ?_) ?_⟩
    · obtain ⟨ξ, hξ⟩ := mem_ran.mp hy
      have hξ1 := (ZFSet.pair_mem_prod.mp (hB.func.1 hξ)).1
      exact ZFSet.notMem_empty _ (hS0 ▸ (hSm hξ1).mpr (apply_eq_of_mem hxF hξ ▸ hyA))
    · rintro ⟨T, hT, -⟩
      exact ZFSet.notMem_empty _ hT
  have hSne : S ≠ m := fun he ↦ hS0 <| by
    rw [ZFSet.eq_empty]
    intro z hz
    obtain ⟨a, -, ξ, -, rfl, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact hm ξ (he ▸ hz)
  obtain ⟨F₀, hF₀, α₀, hα₀, hF₀α⟩ := FilteredBook.exists_name B.mem B.func (Φ := fun _ _ ↦ True)
    (σ := fun _ ↦ ∅) ((PureDelta0.eq 0 0).toPureFormula.of_iff
      fun _ _ _ _ ↦ iff_of_true rfl trivial) (fun _ ↦ empty_mem M.carrier) (fun _ _ _ _ _ h ↦
      h) (fun _ _ _ _ ↦ trivial) hG hS
      Filling.pairSep_subset trivial
  obtain ⟨α, hα, hα₀α, hkind⟩ := h.late F₀ hF₀ α₀ hα₀
  have hK := FilteredBook.isGeneric_stage M B.mem B.func hα hG
  have he := (hF₀α α hα hα₀α).2
  have hk := hkind _ hK
  rw [show B.listed (B.index_lt hα) F₀ _ = S from he] at hk
  obtain ⟨e, heK, hc⟩ := hk.avoid (not_isSouslinOrder_of_one fun y hy ↦
    empty_ne_zfNat_one (Filling.pair_mem_pairSep.mp hy).2.2.1.symm) hSne hS0
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hSK : S ∈ (M.extend _ hK).carrier := he ▸
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsK hF₀
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hKN : (M.extend _ hK).carrier ⊆ N :=
    fsIter_extend_subset B.mem B.func (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hα)
      (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hα h) hK hG rfl
  obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ :=
    b3_fsIter_stage_generic_filter M B.mem B.func hα (h.good α hα) hG
  have hBK := hsK hB.B_mem
  refine hB.exists_family hsub (values_mem (hKN (small_mem hBK hSK)) (hKN heK) hH) fun ξ hξ ↦ ?_
  rw [← hSm hξ]
  refine ⟨not_often_values hc hBK hSK (hsK h1M) heK hHO hdir hgen, fun hno ↦ ?_⟩
  by_contra hξS
  refine hno (often_values hc hBK hSK (hsK h1M) heK (hsK (trans h1M hξ)) hgen (hB.often hξ)
    fun η hη ↦ hB.almost_disjoint hξ (Filling.pair_mem_pairSep.mp hη).2.1 fun he ↦ hξS (he ▸ hη))

end IsKindBook

assert_standard_axioms IsKindBook.existsQSetIn

end TopologyByExample.Forcing.PnRows
