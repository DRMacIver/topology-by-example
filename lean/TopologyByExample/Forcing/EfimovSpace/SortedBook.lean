/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Book
public import TopologyByExample.Forcing.IndependentSplitting.StageBook
public import TopologyByExample.Forcing.MixedIteration.Reserve
public import TopologyByExample.Forcing.Sorted.Witness
import TopologyByExample.Forcing.Iteration.FiniteSupport.CentredStages
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# A mixed iteration for refined splitting

At limits we add a fresh block of Cohen reals. At successor stages we force
with avoiding orders for every name. If `s` holds we also use every name for
a slim sorted order. Both requirements are cofinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Sorted IndependentSplitting

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {α F : ZFSet.{u}} {s : Bool}

/-- Use the avoiding poset for the relation named by the listed name. -/
def avoiding (S : Setup M) : Book.Rule M := fun B F₀ F _ hα ↦
  Avoid.AlwaysCopy M B.mem B.func S.fam F₀ F hα

/-- The name at the given stage always represents a slim sorted order. -/
def Sorts (B : Book M) (hα : α ∈ aleph2In M.carrier) : Prop :=
  FSBook.Always M B.mem B.func (SomeSet WithSort) ZFSet.omega (apply B.f α) hα

/-- The Cohen, avoiding and optional sorted stages of the iteration. -/
structure IsSortedBook (S : Setup M) (s : Bool) (B : Book M) : Prop where
  copies : B.Visits (avoiding S)
  uses : s → B.SchedulesNames (SomeSet WithSort) ZFSet.omega
  lim : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, IsLim α →
    ∀ K, IsGeneric (B.poset (B.index_lt hα)) K → IsCohenOrder M S.c (B.rel hα K)
  succ : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ¬ IsLim α →
    (s ∧ Sorts B hα) ∨
      ∃ F ∈ fsNicePreorders M.carrier, Avoid.AlwaysCopy M B.mem B.func S.fam F (apply B.f α) hα

/-- The iteration exists whenever `CH` and `2^ℵ₁ = ℵ₂` hold in the ground model. -/
theorem exists_isSortedBook (hCH : CHIn M.carrier) (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) (S : Setup M) (s : Bool) :
    ∃ B : Book M, IsSortedBook S s B := by
  obtain ⟨R, hR, hRs, hc⟩ := exists_cohenOrder S.code.mem
  obtain ⟨B, hv, hu, hl, hs⟩ := Book.exists_keeping_reserved hpow
    (Book.followable_constant hR hRs) S.raw_mem S.raw_func
    (Avoid.followable_alwaysCopy M hCH S.codes.B_mem)
    (Φ := SomeSet WithSort) pureFormula_withSort.ex omega_mem s
  refine ⟨B, hv, hu, fun α hα h K hK ↦ ?_, fun α hα h ↦ hs α hα ?_⟩
  · have he : B.rel hα K = R := hl α hα (fun γ hγ hαγ ↦
      not_isLim_succ (a := γ) (hαγ ▸ h)) K hK
    rwa [he]
  · obtain ⟨a, ha, he⟩ := (isLim_or_succ (isOrdinal_aleph2In.mem hα)).resolve_left h
    exact fun hn ↦ hn a ha he

namespace IsSortedBook

variable (hB : IsSortedBook S s B)
include hB

/-- All the names supplied by the iteration represent ccc preorders. -/
theorem good (hα : α ∈ aleph2In M.carrier) : B.Good α := by
  by_cases hl : IsLim α
  · refine (fsIter_good_of_sigmaCentred M B.mem B.func hα fun K hK ↦ ?_).choose
    have h : IsStage S (M.extend _ hK).carrier (genericSet (B.poset (B.index_lt hα)) K) α
        (B.rel hα K) := .inl ⟨hl, hB.lim α hα hl K hK⟩
    obtain ⟨hr, ht, htr⟩ := h.preorder (rel_subset B hα K)
    obtain ⟨_, _, hcent⟩ := h.exists_centring (subset_genericExtension _ hK.one_mem)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
    exact ⟨_, rfl, hr, ht, fun x _ y _ z _ ↦ htr x y z, fun _ ↦ hcent.isSigmaCentredIn⟩
  rcases hB.succ α hα hl with ⟨-, hs⟩ | ⟨F, hF, hc⟩
  · exact FSBook.stageGood_of_always B.mem B.func (Φ := SomeSet WithSort)
      (fun _ _ ⟨_, _, h⟩ ↦ h.1.toBoundedPreorder) hα (Book.name_mem hα) hs
  exact (Avoid.AlwaysCopy.stageGood M B.mem B.func S.codes.B_mem hF (Book.name_mem hα) hc).choose

theorem cohenAt (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) : CohenAt B S.c hα :=
  fun K hK _ hξ _ hη _ hp _ hq h1 h2 ↦ (hB.lim α hα hl K hK).le_iff hξ hη hp hq h1 h2

/-- The stages other than the optional ones come with countable covers by directed sets. -/
theorem sort_or_centring (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    (s ∧ Sorts B hα) ∨ ∃ I W,
      IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) I W := by
  have hN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  by_cases hl : IsLim α
  · obtain ⟨I, W, hc⟩ := isCentring_cohen S.codes S.code.mem S.code.total S.code.surj
      (hB.lim α hα hl K hK)
    exact .inr ⟨I, W, hc.up hN⟩
  rcases hB.succ α hα hl with hs | ⟨F, hF, hc⟩
  · exact .inl hs
  obtain ⟨k, hk, h⟩ := hc K hK
  exact .inr ⟨_, _, h.isCentring (Avoid.small_mem (hN S.codes.B_mem)
    (B.listed_mem _ hF hK)) Avoid.empty_small (fun _ h _ h' ↦ Avoid.union_small h h')
      (hN aleph1In_mem) hk⟩

end IsSortedBook

end TopologyByExample.Forcing.EfimovSpace
