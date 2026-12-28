/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceNames
public import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.MixedIteration.Book

/-!
# Scheduling all requests from the final extension

In the iteration of A. Dow, *Compact C-closed spaces need not be sequential*, requests
for splitting nodes and for diagonalizing the tests on a branch can both be coded by
relations on the first uncountable ordinal. An auxiliary schedule enumerates names for
all such relations. It is fixed before the book of actual orders is built.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration

open TopologyByExample.Forcing TransitiveModel

variable {M : CTM.{u}} {B : Book M} {G K : Set ZFSet.{u}} {α β γ X Y : ZFSet.{u}}

/-- A schedule drawn from the same space of nice names as the actual book. -/
structure Schedule (M : CTM.{u}) where
  /-- Ground-model function. -/
  f : ZFSet.{u}
  mem : f ∈ M.carrier
  func : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) f
  repeats : ∀ F ∈ fsNicePreorders M.carrier, ∀ β ∈ aleph2In M.carrier,
    ∃ α ∈ aleph2In M.carrier, β ∈ α ∧ apply f α = F

/-- The ground model supplies such a schedule under GCH. -/
theorem exists_schedule (h : GCHIn M.carrier) : Nonempty (Schedule M) := by
  obtain ⟨f, hm, hf, hr⟩ := exists_fsBookkeeping_of_gch h
  exact ⟨f, hm, hf, hr⟩

/-- Interpret the request on the actual prefix generic. -/
def Schedule.request (S : Schedule M) (B : Book M) (hα : α ∈ aleph2In M.carrier)
    (K : Set ZFSet.{u}) : ZFSet.{u} :=
  fsEvalRel M.carrier (apply S.f α) (genericSet (B.poset (B.index_lt hα)) K)

/-- Each request belongs to the intermediate model that interprets it. -/
theorem Schedule.request_mem (S : Schedule M) (hα : α ∈ aleph2In M.carrier)
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    S.request B hα K ∈ (M.extend _ hK).carrier :=
  fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem)
    (apply_mem_codomain S.func hα) (genericSet_mem_genericExtension _ hK.toIsFilter)

/-- Represent an intermediate relation by one nice name whose entries all
have supports in the initial segment. -/
theorem supported (hγ : γ ∈ aleph2In M.carrier) (hK : IsGeneric (B.poset (B.index_lt hγ)) K)
    (hx : X ∈ (M.extend _ hK).carrier) :
    ∃ F ∈ fsNicePreorders M.carrier,
      (∀ z ∈ grid M.carrier, apply F z ⊆ fsDomain M.carrier γ) ∧
      ∀ z ∈ grid M.carrier, z ∈ X ↔ ∃ p ∈ apply F z, p ∈ K := by
  have hi := B.index_lt hγ
  let P := B.poset hi
  have hw : grid M.carrier ∈ M.carrier := prod_mem aleph1In_mem aleph1In_mem
  obtain ⟨τ, hm, hn, rfl⟩ := hx
  obtain ⟨F, hf, -, hv⟩ := ccc_nice_antichain_map M P hw hm hn
  obtain ⟨hF, hFf⟩ := (mem_funsIn hw (antichainsIn_mem P)).mp hf
  have hd := fsDomain_mem (M := M.carrier) aleph2In_mem
  refine ⟨F, (mem_funsIn hw (cntSubsetsIn_mem hd)).mpr ⟨hF, ?_, hFf.2⟩, ?_,
    fun z hz ↦ hv z hz K hK⟩
  · intro z hz
    obtain ⟨x, hx', A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    obtain ⟨ham, ha⟩ := (mem_antichainsIn P).mp hA
    have hs' := Book.domain_mono B.index_top hi (B.index_subset hi)
    exact ZFSet.pair_mem_prod.mpr ⟨hx', (mem_cntSubsetsIn hd).mpr
      ⟨ham, fun _ h ↦ hs' (ha.1 h), fsIter_hasCCC M B.mem B.func _ hi A ham ha⟩⟩
  · exact fun _ hz ↦ ((mem_antichainsIn P).mp (apply_mem_codomain hFf hz)).2.1

/-- The prescribed request is read arbitrarily late, in particular after a
second prescribed small set has entered the model. -/
theorem Schedule.often (S : Schedule M) (hG : IsGeneric (B.poset B.index_top) G)
    (hx : X ∈ (M.extend _ hG).carrier) (hs : X ⊆ grid M.carrier)
    (hy : Y ∈ (M.extend _ hG).carrier) (ht : Y ⊆ aleph1In M.carrier)
    (hβ : β ∈ aleph2In M.carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, β ∈ α ∧ S.request B hα (B.res G α) = X ∧
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α), Y ∈ (M.extend _ hK).carrier := by
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hp := hasInjectionIn_card_prod_self ho isCardinalIn_aleph1In omega_subset_aleph1In
  obtain ⟨γ, hγ, hxy⟩ := Book.exists_stage_forall hG [X, Y] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨⟨hx, _, prod_mem ho ho, hp, hs⟩, hy, _, ho, hasInjectionIn_refl ho, ht⟩)
  have hi := B.index_lt hγ
  have hk := Book.res_generic B.index_top hi (B.index_subset hi) hG
  obtain ⟨F, hf, hdom, hval⟩ := supported hγ hk (hxy hk X (by simp))
  obtain ⟨δ, hδ, hβδ, hγδ⟩ := FilteredBook.exists_max hβ hγ
  obtain ⟨α, hα, hδα, ha⟩ := S.repeats F hf δ hδ
  have hγa : γ ⊆ α := fun _ h ↦ (isOrdinal_aleph2In.mem hα).isTransitive _ hδα (hγδ h)
  have hm := Book.domain_mono (B.index_lt hα) hi hγa
  refine ⟨α, hα, ?_, ?_, fun hK ↦ Book.stage_mono (B.index_lt hα) hi hγa hK hk (hxy hk Y (by simp))⟩
  · exact ZFSet.IsOrdinal.mem_of_subset_of_mem (isOrdinal_aleph2In.mem hβ)
      (isOrdinal_aleph2In.mem hα) hβδ hδα
  · have hK := Book.res_generic B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)) hG
    ext z
    unfold request fsEvalRel
    rw [ZFSet.mem_sep, ha]
    by_cases hz : z ∈ grid M.carrier
    · rw [and_iff_right hz, hval z hz]
      refine exists_congr fun p ↦ and_congr_right fun h ↦ ?_
      rw [mem_genericSet hK.subset]
      exact ⟨fun hp ↦ ⟨hp.1, hdom z hz h⟩, fun hp ↦ ⟨hp.1, hm hp.2⟩⟩
    · exact ⟨fun h ↦ (hz h.1).elim, fun h ↦ (hz (hs h)).elim⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration
