/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.Layer011

/-!
# A supercompact cardinal gives a measurable cardinal

A normal fine ultrafilter on the small subsets of a supercompact cardinal is a nonprincipal
countably complete ultrafilter. The existence of a supercompact cardinal is expressed by one
sentence of set theory, which holds in every model with a supercompact cardinal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Filter Set

universe u

namespace TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable

open Forcing

/-- The existence of a supercompact cardinal, with its sentence and its models. -/
@[expose] noncomputable def supercompactConsistent : ConsistentRelativeToSupercompact
    (∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) where
  sentence := existsSupercompactSentence
  isSentence := isSentence_existsSupercompactSentence
  faithful := by
    rw [satisfies_existsSupercompactSentence]
    simp only [mem_univ, true_and]
  model M κ hκ := ⟨M, satisfies_existsSupercompactSentence.mpr ⟨κ, hκ.1, hκ⟩⟩

section Ultrafilter

variable {κ U : ZFSet.{u}}

/-- The member of the ultrafilter given by a set of small subsets. -/
private noncomputable def code (κ : ZFSet.{u}) (A : Set (pKappaLambdaIn univ κ κ)) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ h : x ∈ pKappaLambdaIn univ κ κ, ⟨x, h⟩ ∈ A) (pKappaLambdaIn univ κ κ)

private theorem mem_code {A : Set (pKappaLambdaIn univ κ κ)} {x : ZFSet.{u}} :
    x ∈ code κ A ↔ ∃ h : x ∈ pKappaLambdaIn univ κ κ, ⟨x, h⟩ ∈ A := by
  rw [code, ZFSet.mem_sep]
  exact ⟨And.right, fun h ↦ ⟨h.choose, h⟩⟩

private theorem code_mem_powerset (A : Set (pKappaLambdaIn univ κ κ)) :
    code κ A ∈ TransitiveModel.powersetIn univ (pKappaLambdaIn univ κ κ) :=
  mem_powersetIn_univ.mpr fun _ h ↦ (mem_code.mp h).choose

/-- The filter of a normal fine ultrafilter. -/
private noncomputable def filter (h : IsNormalFineKappaCompleteUltrafilterIn univ κ κ U) :
    Filter (pKappaLambdaIn univ κ κ) where
  sets := {A | code κ A ∈ U}
  univ_sets := by
    change code κ univ ∈ U
    convert! h.top_mem
    ext x
    exact mem_code.trans ⟨fun h ↦ h.choose, fun h ↦ ⟨h, trivial⟩⟩
  sets_of_superset {A B} hA hAB := h.upward _ hA _ (code_mem_powerset B) fun x hx ↦ by
    obtain ⟨hx, hxA⟩ := mem_code.mp hx
    exact mem_code.mpr ⟨hx, hAB hxA⟩
  inter_sets {A B} hA hB := by
    change code κ (A ∩ B) ∈ U
    convert! h.inter_mem _ hA _ hB
    ext x
    rw [ZFSet.mem_inter, mem_code, mem_code, mem_code]
    exact ⟨fun ⟨hx, hA, hB⟩ ↦ ⟨⟨hx, hA⟩, hx, hB⟩, fun ⟨⟨hx, hA⟩, _, hB⟩ ↦ ⟨hx, hA, hB⟩⟩

private theorem mem_filter (h : IsNormalFineKappaCompleteUltrafilterIn univ κ κ U)
    {A : Set (pKappaLambdaIn univ κ κ)} : A ∈ filter h ↔ code κ A ∈ U := Iff.rfl

private theorem compl_iff (h : IsNormalFineKappaCompleteUltrafilterIn univ κ κ U)
    (A : Set (pKappaLambdaIn univ κ κ)) : Aᶜ ∉ filter h ↔ A ∈ filter h := by
  have he : pKappaLambdaIn univ κ κ \ code κ A = code κ Aᶜ := by
    ext x
    rw [ZFSet.mem_sdiff, mem_code, mem_code]
    exact ⟨fun ⟨hx, hn⟩ ↦ ⟨hx, fun hA ↦ hn ⟨hx, hA⟩⟩, fun ⟨hx, hn⟩ ↦ ⟨hx, fun ⟨_, hA⟩ ↦ hn hA⟩⟩
  rw [mem_filter, mem_filter, ← he, h.sdiff_mem_iff trivial trivial trivial
    fun _ h ↦ (mem_code.mp h).choose, not_not]

private theorem countableInter (h : IsNormalFineKappaCompleteUltrafilterIn univ κ κ U)
    (hω : ZFSet.omega ∈ κ) : CountableInterFilter (filter h) := by
  refine ⟨fun S hS hmem ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | hne
  · rw [sInter_empty]
    exact univ_mem
  obtain ⟨A, rfl⟩ := hS.exists_eq_range hne
  let i (k : ℕ) : (ZFSet.omega : ZFSet.{u}) := ⟨zfNat k, zfNat_mem_omega k⟩
  have hi : Function.Injective i := fun k l h ↦ zfNat_injective (congrArg Subtype.val h)
  let f (n : (ZFSet.omega : ZFSet.{u})) : ZFSet.{u} := code κ (A (Function.invFun i n))
  have hf : ZFSet.IsFunc ZFSet.omega U (funGraph ZFSet.omega f) :=
    isFunc_funGraph fun n ↦ hmem _ (mem_range_self _)
  refine h.upward _ (h.kappa_complete _ hω _ trivial hf) _ (code_mem_powerset _) fun x hx ↦ ?_
  obtain ⟨hxP, hx⟩ := ZFSet.mem_sep.mp hx
  refine mem_code.mpr ⟨hxP, ?_⟩
  rintro _ ⟨k, rfl⟩
  have h1 : Forcing.apply (funGraph ZFSet.omega f) (zfNat k) = code κ (A k) := by
    refine apply_eq_of_mem (isFunction_funGraph f) (pair_mem_funGraph.mpr ⟨zfNat_mem_omega k, ?_⟩)
    change code κ (A (Function.invFun i (i k))) = _
    rw [Function.leftInverse_invFun hi k]
  have h2 := hx _ (zfNat_mem_omega k)
  rw [h1] at h2
  exact (mem_code.mp h2).choose_spec

end Ultrafilter

/-- A supercompact cardinal gives a set with a nonprincipal countably complete ultrafilter. -/
theorem exists_not_belowMeasurable {κ : ZFSet.{u}} (hκ : IsSupercompactIn univ κ) :
    ∃ A : Type u, ¬BelowMeasurable A := by
  obtain ⟨-, hω, hreg, hU⟩ := hκ
  obtain ⟨U, -, h⟩ := hU κ trivial hreg.1.1 fun _ h ↦ h
  refine ⟨Shrink.{u} (pKappaLambdaIn univ κ κ), fun hB ↦ ?_⟩
  have hB' : BelowMeasurable (pKappaLambdaIn univ κ κ) :=
    hB.of_injective (equivShrink.{u} (pKappaLambdaIn univ κ κ)).injective
  obtain ⟨⟨x, hx⟩, hxU⟩ := hB'.out (Ultrafilter.ofComplNotMemIff (filter h) (compl_iff h))
    (countableInter h hω)
  have hxU : code κ {⟨x, hx⟩} ∈ U := hxU
  have hlim : IsLimitOrdinal κ := isLimitOrdinal_of_isCardinalIn trivial hreg.1 hreg.2.1
  -- by fineness every ordinal below `κ` is a member of `x`
  have hall : ∀ α ∈ κ, α ∈ x := by
    intro α hα
    obtain ⟨y, hy⟩ := h.nonempty_of_mem (h.inter_mem _ hxU _ (h.fine α hα))
    obtain ⟨hy1, hy2⟩ := ZFSet.mem_inter.mp hy
    obtain ⟨hyP, hyx⟩ := mem_code.mp hy1
    have he : y = x := congrArg Subtype.val hyx
    exact he ▸ (ZFSet.mem_sep.mp hy2).2
  have hs := sUnion_mem_of_mem_pKappaKappa trivial hω hreg hx
  have hs' := hall _ (hlim.2.2 _ hs)
  exact ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr ⟨_, hs', ZFSet.mem_insert _ _⟩)

end TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable
