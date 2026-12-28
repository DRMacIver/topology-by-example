/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.FarRelationRows.AvoidingPair
public import TopologyByExample.Forcing.SouslinFree.Countable.Chains
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Nodes
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Iterations without uncountable `Q`-sets

Consider a countable support iteration of length `ω₂` over a model of the continuum hypothesis,
whose iterands preserve chains and satisfy the isomorphism condition. We show that there is no
uncountable `Q`-set in the last model (`not_existsQSetIn_of_chainPreserving`).

Suppose `X` is one. An injective sequence of length `ω₁` in `X` is coded by a subset of a ground set
of size `ℵ₁`, so the code belongs to an earlier stage. The continuum hypothesis holds there, and so
there are a set `A` of indices and a sequence `w` of indices outside `A` such that no relative `F_σ`
set separates the reals with index in `A` from those with index `w ξ`. The iteration of the
remaining iterands preserves this property. Indeed, the initial segments
of each real are comparable, and closed under passing to shorter segments.

Totally proper posets, countable posets, and forcing with several kinds of perfect trees are row
preserving (`SouslinFree/Countable`).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-! ### The order on codes of finite binary sequences -/

section Segments

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c i j W X w x r A : ZFSet.{u}}

private noncomputable def segmentOrder (c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i j ↦ ∃ t ∈ rndBinSeqs, ∃ u ∈ rndBinSeqs,
    ZFSet.pair t i ∈ c ∧ ZFSet.pair u j ∈ c ∧ u ⊆ t) ZFSet.omega ZFSet.omega

private theorem segmentOrder_mem (hc : c ∈ V) : segmentOrder c ∈ V := by
  have hB := rndBinSeqs_mem (M := V)
  exact pairSep_mem (by zfdef) omega_mem omega_mem

private theorem mem_segmentOrder : ZFSet.pair i j ∈ segmentOrder c ↔
    i ∈ ZFSet.omega ∧ j ∈ ZFSet.omega ∧ ∃ t ∈ rndBinSeqs, ∃ u ∈ rndBinSeqs,
      ZFSet.pair t i ∈ c ∧ ZFSet.pair u j ∈ c ∧ u ⊆ t :=
  pair_mem_pairSep

private theorem segmentOrder_trans (hc : IsInjection rndBinSeqs ZFSet.omega c) :
    IndexedRows.Transitive (segmentOrder c) := by
  intro i j k hij hjk
  obtain ⟨hi, hj, t, ht, u, hu, hti, huj, hut⟩ := mem_segmentOrder.mp hij
  obtain ⟨-, hk, u', hu', v, hv, huj', hvk, hvu⟩ := mem_segmentOrder.mp hjk
  obtain rfl := hc.2 u hu u' hu' j hj huj huj'
  exact mem_segmentOrder.mpr ⟨hi, hk, t, ht, v, hv, hti, hvk, fun _ h ↦ hut (hvu h)⟩

private theorem chains_segments (hX : X ⊆ cantorRealsIn V)
    (hx : ZFSet.IsFunc W X x) (hw : ZFSet.IsFunc W W w) :
    IndexedRows.Chains ZFSet.omega W (rowsAlong W (segmentCodes W c x) w) (segmentOrder c) := by
  intro m _ i hi j hj hmi hmj
  obtain ⟨-, -, a, -, ha, hai⟩ := mem_rowsAlong.mp hmi
  obtain ⟨-, -, b, -, hb, hbj⟩ := mem_rowsAlong.mp hmj
  obtain rfl := (isFunction_of_isFunc hw).2 _ _ _ ha hb
  obtain ⟨-, -, y, hy, t, ht, hti, hty⟩ := mem_segmentCodes.mp hai
  obtain ⟨-, -, z, hz, u, hu, huj, huz⟩ := mem_segmentCodes.mp hbj
  obtain rfl := (isFunction_of_isFunc hx).2 _ _ _ hy hz
  have hyf := (mem_cantorRealsIn.mp (hX (ZFSet.pair_mem_prod.mp (hx.1 hy)).2)).2
  rcases PartitionForcing.node_comparable (isFunction_of_isFunc hyf) hu ht huz hty with h | h
  · exact .inl (mem_segmentOrder.mpr ⟨hi, hj, t, ht, u, hu, hti, huj, h⟩)
  · exact .inr (mem_segmentOrder.mpr ⟨hj, hi, u, hu, t, ht, huj, hti, h⟩)

private theorem closedUnder_segments (hc : IsInjection rndBinSeqs ZFSet.omega c) :
    ∀ H ∈ rowsIn V (segmentCodes W c x) A, ProperPreservation.ClosedUnder (segmentOrder c) H := by
  intro H hH i hi j hj hij hiH
  obtain ⟨a, -, he⟩ := (ZFSet.mem_sep.mp hH).2
  obtain ⟨ha, -, y, hy, t, ht, hti, hty⟩ := mem_segmentCodes.mp ((he i hi).mp hiH)
  obtain ⟨-, -, t', ht', u, hu, hti', huj, hut⟩ := mem_segmentOrder.mp hij
  obtain rfl := hc.2 t ht t' ht' i hi hti hti'
  exact (he j hj).mpr (mem_segmentCodes.mpr
    ⟨ha, hj, y, hy, u, hu, huj, fun _ h ↦ hty (hut h)⟩)

end Segments

/-- **No uncountable `Q`-sets.** In the last model of a countable support iteration of length `ω₂`
of chain preserving posets with CH at the proper initial stages and the `ℵ₂`-chain condition, every
`Q`-set of reals is countable. -/
theorem not_existsQSetIn_of_chStages (hAll : CHStages S)
    {d : ZFSet.{u}} (hd : d ∈ M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      IndexedRows.ChainPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) d)
    (hG : IsGeneric (full S) G) : ¬ ExistsQSetIn (finalModel hG).carrier := by
  rintro ⟨X, hX, hXc, hQ⟩
  obtain ⟨x, hx, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXc
  have hω := omega_mem (M := M.carrier)
  have h1 := aleph1In_mem (M := M.carrier)
  have hMN := ground_subset hG
  have he : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  obtain ⟨c, hc, hci⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  let r := segmentCodes (aleph1In M.carrier) c x
  have hrN : r ∈ (finalModel hG).carrier := segmentCodes_mem (hMN h1) (hMN hc) hx
  have hrs : r ⊆ ZFSet.prod (aleph1In M.carrier) ZFSet.omega := fun z hz ↦ by
    obtain ⟨ζ, hζ, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hζ, hi⟩
  have hp := prod_mem h1 hω
  obtain ⟨β, hβ, h⟩ := exists_stage_of_subset hAll.aleph2CC hG hp
    (hasInjectionIn_trans hp (prod_mem h1 h1) h1
      (hasInjectionIn_of_subset hp fun z hz ↦ by
        obtain ⟨ζ, hζ, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hζ, omega_subset_aleph1In hi⟩)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    hrN hrs
  have hrβ : r ∈ (stage hG hβ).carrier := h β hβ fun _ h ↦ h
  have hβN := stage_subset hG hβ
  have heβ : aleph1In (stage hG hβ).carrier = aleph1In M.carrier :=
    iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) (generic_upTo hG hβ)
  obtain ⟨A, hA, hAW, w, hw, hwf, hwA, hcatch⟩ := exists_avoiding_pair
    (hAll.ch hβ (generic_upTo hG hβ)) hrβ
  rw [heβ] at hAW hwf hcatch
  have h1β : aleph1In M.carrier ∈ (stage hG hβ).carrier := ground_stage hG hβ h1
  rw [he] at hxi
  have hne : IndexedRows.NonemptyRows ZFSet.omega (aleph1In M.carrier)
      (rowsAlong (aleph1In M.carrier) r w) := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨ζ, hζ, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hζ, hi⟩
    · obtain ⟨a, haw, -⟩ := hwf.2 ξ hξ
      have ha := (ZFSet.pair_mem_prod.mp (hwf.1 haw)).2
      obtain ⟨y, hy, -⟩ := hxi.1.2 a ha
      obtain ⟨i, hi, -⟩ := hci.1.2 ∅ empty_mem_rndBinSeqs
      have hiω := (ZFSet.pair_mem_prod.mp (hci.1.1 hi)).2
      exact ⟨i, hiω, mem_rowsAlong.mpr ⟨hξ, hiω, a, ha, haw, mem_segmentCodes.mpr
        ⟨ha, hiω, y, hy, ∅, empty_mem_rndBinSeqs, hi, ZFSet.empty_subset _⟩⟩⟩
  have hfin := IndexedRows.CatchesRows.preserved_chains hAll.proper
    isLimitOrdinal_aleph2In.2.2 hd hrow
    (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hβ)
    h1 hG (rowsAlong_mem h1β hrβ hw) hne (rowsIn_mem hrβ hA) (segmentOrder_mem hc)
    (segmentOrder_trans hci) (chains_segments hQ.1 hxi.1 hwf) (closedUnder_segments hci) hcatch
  rw [← he] at hxi hAW hwf
  refine not_isQSetIn_of_catches (F := rowsIn (stage hG hβ).carrier r A) (hMN hc) hci hx hxi
    (hβN hA) hAW hwf hwA (fun b hb ↦ ?_) ?_ hQ
  · rw [he]
    exact (ZFSet.mem_sep.mp hb).2
  · rw [he]
    exact hfin

/-- Chain preserving iterands with the isomorphism condition exclude uncountable `Q`-sets. -/
theorem not_existsQSetIn_of_chainPreserving (hAll : AllPic S) (hCH : CHIn M.carrier)
    {d : ZFSet.{u}} (hd : d ∈ M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      IndexedRows.ChainPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) d)
    (hG : IsGeneric (full S) G) : ¬ ExistsQSetIn (finalModel hG).carrier :=
  not_existsQSetIn_of_chStages (hAll.chStages hCH) hd hrow hG

/-- **No uncountable `Q`-sets.** In the last model of a countable support iteration of length `ω₂`
of row preserving posets with the isomorphism condition, over a model of the continuum hypothesis,
every `Q`-set of reals is countable. -/
theorem not_existsQSetIn_of_rowPreserving (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      IndexedRows.RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (full S) G) : ¬ ExistsQSetIn (finalModel hG).carrier :=
  not_existsQSetIn_of_chainPreserving hAll hCH (empty_mem _)
    (fun γ hγ K hK ↦ IndexedRows.RowPreserving.chains (hrow γ hγ K hK)) hG

end TopologyByExample.Forcing.FarRelationRows
