/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.KillStep
public import TopologyByExample.Forcing.PnRows.NextStage
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.HechlerIteration.Book
import TopologyByExample.Forcing.HechlerSouslin.Book

/-!
# Destroying a Souslin order at a stage of an iteration

Let a stage of a finite support iteration have the property of centred families, and let a relation
on `ω₁` be listed at this stage. Below each condition the iteration can be continued by an order
which destroys the relation if it is a Souslin order, and the next stage again has the property of
centred families.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {M : CTM.{u}} {Nice : CTM.{u} → Prop} {α : ZFSet.{u}}

/-- A listed relation is given by a set of pairs in the ground model. -/
private theorem exists_valRel_listed (B : Book M) (hα : α ∈ aleph2In M.carrier) {F₀ : ZFSet.{u}}
    (hF₀ : F₀ ∈ fsNicePreorders M.carrier) : ∃ U ∈ M.carrier,
      ∀ K, IsGeneric (B.poset (B.index_lt hα)) K →
        B.listed (B.index_lt hα) F₀ K = valRel (aleph1In M.carrier) U K := by
  let P := B.poset (B.index_lt hα)
  have hPM := P.P_mem
  have hO := aleph1In_mem (M := M.carrier)
  have hF := trans fsNicePreorders_mem hF₀
  have hR := ran_mem hF
  let U := ZFSet.pairSep (fun t z ↦ ∃ A ∈ ran F₀, ZFSet.pair z A ∈ F₀ ∧ t ∈ A) P.P
    (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  refine ⟨U, pairSep_mem (by zfdef) hPM (prod_mem hO hO), fun K hK ↦ ZFSet.ext fun z ↦ ?_⟩
  unfold Book.listed valRel
  refine (FSBook.mem_evalRel_iff hF₀ z).trans (Iff.trans ?_ ZFSet.mem_sep.symm)
  refine (and_congr_left' ZFSet.mem_prod.symm).trans (and_congr_right fun hz ↦ ?_)
  constructor
  · rintro ⟨A, hA, hzA, t, htA, ht⟩
    have ht := (mem_genericSet hK.subset).mp ht
    exact ⟨t, ht, ZFSet.mem_pairSep.mpr ⟨t, hK.subset ht, z, hz, rfl, A, hA, hzA, htA⟩⟩
  · rintro ⟨t, ht, h⟩
    obtain ⟨t', -, z', -, he, A, hA, hzA, htA⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨A, hA, hzA, t, htA, (mem_genericSet hK.subset).mpr ht⟩

/-- **Destroying a listed Souslin order.** Let the class of extensions allow the thinning of
families of finite sets, and let a stage of an iteration have the property of centred families.
Then below each condition of this stage the iteration can be continued by an order with countable
traces which destroys a given listed relation if this is a Souslin order, such that the next stage
has the property of centred families. -/
theorem exists_next_destroys (hN : IsThinning M Nice) (B : Book M) (hα : α ∈ aleph2In M.carrier)
    (hP : HasCentred M Nice (B.poset (B.index_lt hα))) {F₀ : ZFSet.{u}}
    (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (c : ZFSet.{u}) {p : ZFSet.{u}}
    (hp : p ∈ (B.poset (B.index_lt hα)).P) :
    ∃ p', (B.poset (B.index_lt hα)).Le p' p ∧
      ∃ B' : Book M, (∀ β ∈ α, apply B'.f β = apply B.f β) ∧ B'.Good α ∧
        (∀ K, ∀ hK : IsGeneric (B'.poset (B'.index_lt hα)) K, p' ∈ K →
          Destroys (M.extend _ hK).carrier (Avoid.env (B'.rel hα K)
            (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) ∧
        HasCentred M Nice (B'.poset (B'.index_succ hα)) := by
  obtain ⟨U₀, hU₀, hUF⟩ := exists_valRel_listed B hα hF₀
  obtain ⟨p', hp', U, hU⟩ := exists_killer hN (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hP
    hU₀ hp
  obtain ⟨F, hF, hFU⟩ := Book.exists_setName B hα hU.mem hU.mono
  obtain ⟨B', h1, h2⟩ := B.exists_update hα hF
  have hPe : B'.poset (B'.index_lt hα) = B.poset (B.index_lt hα) :=
    Book.poset_congr (B.index_lt hα) h1
  have hrel (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      B'.rel hα K = valRel (aleph1In M.carrier) U K := by
    have he : B'.rel hα K = B.listed (B.index_lt hα) F K := by
      unfold Book.rel Book.listed
      rw [h2, hPe]
    exact he.trans (ZFSet.ext fun z ↦ (hFU K hK z).trans
      (by simp only [valRel, ZFSet.mem_sep]))
  have hlis (K : Set ZFSet.{u}) :
      B'.listed (B'.index_lt hα) F₀ K = B.listed (B.index_lt hα) F₀ K := by
    unfold Book.listed
    rw [hPe]
  rw [← hPe] at hP
  have hU' : IsKiller M Nice (B'.poset (B'.index_lt hα)) U₀ p' U := hPe.symm ▸ hU
  refine ⟨p', hp', B', h1, (B'.good_iff hα).mpr fun K hK ↦ ?_, fun K hK hpK ↦ ?_,
    hasCentred_next B' hα hP hU.mem (fun K hK z ↦ ?_) hU'.centred⟩
  · rw [hrel K (hPe ▸ hK)]
    exact hU'.ccc K hK
  · rw [hrel K (hPe ▸ hK), hlis, hUF K (hPe ▸ hK)]
    exact hU'.destroys K hK hpK c
  · rw [hrel K (hPe ▸ hK)]
    simp only [valRel, ZFSet.mem_sep]

assert_standard_axioms exists_next_destroys

end TopologyByExample.Forcing.PnRows
