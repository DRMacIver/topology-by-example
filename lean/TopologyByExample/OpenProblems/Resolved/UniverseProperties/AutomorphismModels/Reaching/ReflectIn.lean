/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Reaching.Stationary
public import TopologyByExample.Forcing.TrivialInPowerRows.Reflect
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Layer030
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.CH
import TopologyByExample.Forcing.Unpredictable.Relation

/-!
# Reflection to stages in a given set

The reflection theorem of `TopologyByExample.Forcing.TrivialInPowerRows.Reflect`, for stages in a
given reaching set `U`. The original theorem is the case in which `U` consists of all stages. The
proof is the same.

* `exists_reflecting_stage_in`: the result.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing TransitiveModel Unpredictable PPointLimit MillerReflect TrivialAutomorphisms
  PartitionForcing TrivialInPowerRows

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hAll : ProperIteration.AllPic S) (hCH : CHIn M.carrier) (hG : IsGeneric (last S) G)
  {U : ZFSet.{u}} {ι : Type*} [Finite ι]
  {T : ι → Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

include hAll hCH in
/-- **Reflection to a stage in a reaching set.** Let `F` be a name and let `T i` be finitely many
first-order relations such that in the last model each set `a` of natural numbers is related by each
`T i` to some set `b`. Then there are arbitrarily large stages `α` of uncountable cofinality in the
reaching set `U` whose models contain relations `R i` with the following properties: `R i` relates
each set of natural numbers in the model to some set, and if `R i` relates `a` to `b`, then `T i`
relates `a` to `b` in all extensions by generic filters which agree with `G` below `α`. -/
theorem exists_reflecting_stage_in (hU : letI := (M.extend _ hG).model
    Reaching (M.extend _ hG).carrier U) {F : ZFSet.{u}} {d : ι → ZFSet.{u}} (hF : F ∈ M.carrier)
    (hFn : IsName (last S).P F) (hd : ∀ i, d i ∈ M.carrier)
    (hT : ∀ i, PureFormula fun V ρ ↦ T i V (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    (h : ∀ i, ∀ a ∈ (M.extend _ hG).carrier, a ⊆ ZFSet.omega →
      ∃ b ∈ (M.extend _ hG).carrier, b ⊆ ZFSet.omega ∧
        T i (M.extend _ hG).carrier a b (val G F) (d i))
    {β₀ : ZFSet.{u}} (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, α ∈ U ∧ β₀ ∈ α ∧
      CountablyBounded (M.extend _ hG).carrier α ∧ ∀ i, ∃ R ∈ (At hα hG).carrier,
        (∀ a ∈ (At hα hG).carrier, a ⊆ ZFSet.omega → ∃ b, ZFSet.pair a b ∈ R) ∧
        ∀ a b, ZFSet.pair a b ∈ R →
          (a ∈ (At hα hG).carrier ∧ a ⊆ ZFSet.omega) ∧ (b ∈ (At hα hG).carrier ∧ b ⊆ ZFSet.omega) ∧
          ∀ H (hH : IsGeneric (last S) H), part S hα H = part S hα G →
            T i (M.extend _ hH).carrier a b (val H F) (d i) := by
  have := M.model
  let N := (M.extend _ hG).carrier
  have hN : TransitiveModel N := (M.extend _ hG).model
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e2 : aleph2In N = aleph2In M.carrier := aleph2In_last hAll hCH hG
  have hκo := isOrdinal_aleph2In (M := M.carrier)
  have hQM := (last S).P_mem
  choose E hE hE1 hE2 using fun i ↦ exists_read_relation (P := last S) (hT i) hF hFn (hd i)
  have hcl := closureTest_forall fun i ↦ closureTest_settles hAll hCH hG (hE i) fun a ha haω ↦ by
    obtain ⟨b, hb, hbω, hab⟩ := h i a ha haω
    refine ⟨b, hb, hbω, fun σ hσ τ hτ h1 h2 ↦ hE2 i G hG σ hσ τ hτ ?_⟩
    rw [h1, h2]
    exact hab
  obtain ⟨α, hα, hαU, hβα, hb, hc⟩ := hU.exists_above hcl (β := β₀) (e2.symm ▸ hβ₀)
  rw [e2] at hα
  have hαs := hκo.isTransitive _ hα
  refine ⟨α, hα, hαU, hβα, hb, fun i ↦ ?_⟩
  have hK := part_generic hα hG
  let V := (At hα hG).carrier
  have hV : TransitiveModel V := (At hα hG).model
  have hMV : M.carrier ⊆ V := subset_genericExtension _ hK.one_mem
  have hVN : V ⊆ N := carrier_upTo hαs hG
  let k := genericSet (P S (ZFSet.mem_insert_of_mem _ hα)) (part S hα G)
  have hk : k ∈ V := genericSet_mem_genericExtension _ hK.toIsFilter
  have hkm (p : ZFSet.{u}) : p ∈ k ↔ p ∈ G ∧ dom p ⊆ α := by
    rw [mem_genericSet hK.subset]
    exact ⟨fun h ↦ ⟨h.2, ((mem_stage_iff (hb := ZFSet.mem_insert _ _) hαs).mp h.1).2⟩,
      fun h ↦ ⟨(mem_stage_iff (hb := ZFSet.mem_insert _ _) hαs).mpr ⟨hG.subset h.1, h.2⟩, h.1⟩⟩
  have hQ := hMV hQM
  have hC := hMV (readCodes_mem hQM)
  have hEV := hMV (hE i)
  have hαV := hMV (trans aleph2In_mem hα)
  have hW := powersetIn_mem (omega_mem (M := V))
  let L (a b : ZFSet.{u}) := ∃ σ ∈ cs S, ∃ τ ∈ cs S, Below (last S).P σ α ∧ Below (last S).P τ α ∧
    Coded k σ a ∧ Coded k τ b ∧ ∃ q ∈ k, ZFSet.pair q (ZFSet.pair σ τ) ∈ E i
  have hL : Definable2 V L := by unfold L Below Coded; zfdef
  have hR {a b : ZFSet.{u}} : ZFSet.pair a b ∈ ZFSet.pairSep L (powersetIn V ZFSet.omega)
      (powersetIn V ZFSet.omega) ↔ (a ∈ V ∧ a ⊆ ZFSet.omega) ∧ (b ∈ V ∧ b ⊆ ZFSet.omega) ∧
        L a b := by
    rw [← mem_powersetIn omega_mem, ← mem_powersetIn omega_mem]
    refine ⟨fun h ↦ ?_, fun ⟨h1, h2, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨a, h1, b, h2, rfl, h⟩⟩
    obtain ⟨a', h1, b', h2, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h⟩
  have hread {σ : ZFSet.{u}} (hσ : σ ∈ cs S) (hs : Below (last S).P σ α) :
      read k σ = read (gs S G) σ := read_upTo hαs hG hσ hs
  refine ⟨_, pairSep_mem hL hW hW, fun a ha haω ↦ ?_, fun a b hab ↦ ?_⟩
  · obtain ⟨β, hβ, σ, hσ, hσβ, hσa⟩ := exists_early_read hG hα hb ha haω
    obtain ⟨γ, hγ, hβγ, hs⟩ := hc β hβ
    have hγo := (hκo.mem hα).mem hγ
    obtain ⟨σ', hσ', hσα, hσa', τ, hτ, hτα, q, hq, hqα, hqE⟩ := hs i σ hσ
      (hσβ.mono (hγo.isTransitive _ hβγ)) a ((mem_powersetIn omega_mem).mpr ⟨hVN ha, haω⟩)
        ((coded_iff haω).mpr hσa.symm)
    refine ⟨read k τ, hR.mpr ⟨⟨ha, haω⟩, ⟨read_mem hk (hMV ((mem_readCodes hQM).mp hτ).1),
      read_subset⟩, σ', hσ', τ, hτ, hσα, hτα, (coded_iff haω).mpr ?_,
      (coded_iff read_subset).mpr rfl, q, (hkm q).mpr ⟨(mem_genericSet hG.subset).mp hq, hqα⟩, hqE⟩⟩
    rw [hread hσ' hσα]
    exact (coded_iff haω).mp hσa'
  · obtain ⟨h1, h2, σ, hσ, τ, hτ, hσα, hτα, hσa, hτb, q, hq, hqE⟩ := hR.mp hab
    refine ⟨h1, h2, fun H hH hHG ↦ ?_⟩
    have hqH : q ∈ H := by
      have : q ∈ part S hα G := (mem_genericSet hK.subset).mp hq
      exact (hHG ▸ this : q ∈ part S hα H).2
    have h := (hE1 i q σ τ hqE).2.2.2 H hH hqH
    have hv {ρ : ZFSet.{u}} (hρ : ρ ∈ cs S) (hs : Below (last S).P ρ α) :
        read (genericSet (last S) H) ρ = read k ρ := by
      rw [← read_upTo (hc := ZFSet.mem_insert_of_mem _ hα) hαs hH hρ hs]
      exact congrArg (fun X ↦ read (genericSet _ X) ρ) hHG
    rwa [hv hσ hσα, hv hτ hτα, ← (coded_iff h1.2).mp hσa, ← (coded_iff h2.2).mp hτb] at h

end TopologyByExample.TrivialGluing
