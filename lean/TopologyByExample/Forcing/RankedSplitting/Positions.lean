/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RankedSplitting.Conditions
public import TopologyByExample.Forcing.SplittingCompacta.Extension
public import TopologyByExample.Forcing.RandomAutomorphisms.Homogeneity
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Changing a single row of random bits

For a given row `i`, read off its coordinates from the pairing injection. Replacing that
row has no effect on membership in the generic filter for conditions with supports omitting
`i`. Every relation on `ω₁` supported off `i` has a name involving only such conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta.Ranked

open TransitiveModel

open RandomColumns RandomPartition RandomAutomorphisms

variable {M : CTM.{u}} {κ π i n D N A s : ZFSet.{u}}

/-- Positions of the successive bits of row `i`. -/
@[expose] def positions (κ π i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun n ξ ↦ ZFSet.pair (ZFSet.pair i n) ξ ∈ π) ZFSet.omega κ

theorem positions_mem (hκ : κ ∈ M.carrier) (hπ : π ∈ M.carrier) (hi : i ∈ κ) :
    positions κ π i ∈ M.carrier := by
  have hi' := trans hκ hi
  unfold positions
  exact pairSep_mem (by zfdef) omega_mem hκ

theorem positions_inj (hπ : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) (hi : i ∈ κ) :
    IsInjection ZFSet.omega κ (positions κ π i) := by
  refine ⟨⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩, fun n hn m hm ξ hξ hnξ hmξ ↦ ?_⟩
  · obtain ⟨n, hn, ξ, hξ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩
  · obtain ⟨ξ, hξ, hu⟩ := hπ.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)
    exact ⟨ξ, pair_mem_pairSep.mpr ⟨hn, (ZFSet.pair_mem_prod.mp (hπ.1.1 hξ)).2, hξ⟩,
      fun ξ' hξ' ↦ hu _ (pair_mem_pairSep.mp hξ').2.2⟩
  · exact (ZFSet.pair_inj.mp (hπ.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hi, hm⟩) _ hξ (pair_mem_pairSep.mp hnξ).2.2
        (pair_mem_pairSep.mp hmξ).2.2)).2

theorem apply_positions (hπ : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) (hi : i ∈ κ)
    (hn : n ∈ ZFSet.omega) : apply (positions κ π i) n = apply π (ZFSet.pair i n) := by
  have he := pair_apply_mem_of_isFunc (positions_inj hπ hi).1 hn
  exact (apply_eq_of_mem (isFunction_of_isFunc hπ.1) (pair_mem_pairSep.mp he).2.2).symm

/-- Conditions whose supports omit `i`. -/
@[expose] def offConditions (P s i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ i ∉ apply s p) P

theorem offConditions_mem {P : ZFSet.{u}} (hP : P ∈ M.carrier) (hs : s ∈ M.carrier)
    (hi : i ∈ M.carrier) : offConditions P s i ∈ M.carrier :=
  sep_mem_of_definable (by zfdef) hP

theorem filter_agree (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hi : i ∈ κ)
    (hsa : ∀ e T, ZFSet.pair e T ∈ (randomPoset M.carrier κ hκ hω).P → ∀ i,
      i ∈ apply s (ZFSet.pair e T) ↔ i ∈ κ ∧ ∃ n ∈ ZFSet.omega, ∃ ξ ∈ ran e,
        ZFSet.pair (ZFSet.pair i n) ξ ∈ π)
    (x z : ZFSet.{u} → Bool) :
    ∀ p ∈ offConditions (randomPoset M.carrier κ hκ hω).P s i,
      p ∈ pointFilter M hκ hω x ↔
        p ∈ pointFilter M hκ hω (merge (ran (positions κ π i)) (x, z)) := by
  intro p hp
  obtain ⟨hp, hpi⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨e, T, rfl⟩ := exists_eq_cond hκ hω hp
  refine mem_pointFilter_iff_of_agree hκ hω fun ξ hξ ↦ (merge_of_notMem (p := (x, z)) ?_).symm
  intro hξ'
  obtain ⟨n, hn⟩ := mem_ran.mp hξ'
  obtain ⟨hn, -, h⟩ := pair_mem_pairSep.mp hn
  exact hpi ((hsa _ _ hp i).mpr ⟨hi, _, hn, _, hξ, h⟩)

theorem localName_of_off {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (hi : i ∈ aleph1In M.carrier) (hs : s ∈ M.carrier)
    (hsf : ZFSet.IsFunc P.P (cntSubsetsIn M.carrier κ) s)
    (hN : ∀ C E, ZFSet.pair C E ∈ N →
      E ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        SupportedBy M.carrier P.P κ s (genericSet P G) C E)
    (hA : Off (aleph1In M.carrier) D N i A) :
    ∀ t ∈ aleph1In M.carrier, ∃ σ ∈ M.carrier,
      LocalName P (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
        (offConditions P.P s i) σ ∧ val G σ = apply A t := by
  intro t ht
  obtain ⟨C, -, hC, hiC⟩ := hA.2 _ ht _ (apply_mem_codomain hA.1 ht)
    (pair_apply_mem_of_isFunc hA.1 ht)
  obtain ⟨hX, F, hF, hFs, hFm⟩ := hN _ _ hC
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hO := prod_mem ho ho
  have hQ := offConditions_mem P.P_mem hs (trans ho hi)
  obtain ⟨σ, hσ, hσl, hσm⟩ := exists_localName P hO hQ
    ((mem_powersetIn (prod_mem hO P.P_mem)).mp hF).1
  refine ⟨_, hσ, hσl, ?_⟩
  ext e
  rw [hσm _ hG.one_mem]
  constructor
  · rintro ⟨he, p, -, hp, hep⟩
    exact (hFm e he).mpr ⟨_, (mem_genericSet hG.subset).mpr hp, hep⟩
  · intro he
    obtain ⟨p, hp, hep⟩ := (hFm e (hX he)).mp he
    have hpG := (mem_genericSet hG.subset).mp hp
    have hpP := hG.subset hpG
    have hsub := hFs _ (hX he) _ hpP hep _ (apply_mem_codomain hsf hpP)
      (pair_apply_mem_of_isFunc hsf hpP)
    exact ⟨hX he, p, ZFSet.mem_sep.mpr ⟨hpP, fun h ↦ hiC (hsub h)⟩, hpG, hep⟩

end TopologyByExample.Forcing.SplittingCompacta.Ranked
