/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Spec
import TopologyByExample.Forcing.Cardinals.Dominating
import TopologyByExample.Forcing.Combinatorics.TowerOfCH
import TopologyByExample.Forcing.Iteration.FiniteSupport.GroundBounds
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Random.BoundingOrder

/-!
# The bounding number and the tower number after an iteration of random forcing

Consider the finite support iteration of length `ω₂` which adds a random real at each stage, over a
countable transitive model of the continuum hypothesis.

* `fsRandom_ground_bound`: for each new function there is a function in the ground model which
  eventually dominates each function of the ground model that is eventually below the new one.
  This follows from `FSFrame.exists_ground_bound`, because random forcing adds no unbounded
  functions.
* `fsRandom_boundingNumberEqAleph1In`: the bounding number of the extension is `ℵ₁`.
* `fsRandom_towerNumberEqAleph1In`: the tower number of the extension is `ℵ₁`.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
The common tree measure was applied by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If the names of trees at a stage have an enumeration of length `ω₁`, the continuum hypothesis
holds: a subset of `ω` is coded by the constant sequences whose length belongs to the set. -/
theorem chIn_of_treeNames_enumeration {M : Set ZFSet.{u}} [TransitiveModel M] {α e : ZFSet.{u}}
    (hα : α ∈ M) (he : e ∈ M) (hef : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e)
    (hes : ∀ τ ∈ fsRndTreeNames M α, ∃ ξ ∈ aleph1In M, ZFSet.pair ξ τ ∈ e) : CHIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h0 : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hD := fsDomain_mem (M := M) hα
  have hC := cntSubsetsIn_mem hD
  have hpw := powersetIn_mem (M := M) hw
  let c : ZFSet.{u} := {∅}
  have hc : c ∈ M := singleton_mem h0
  have hs {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.prod n c ∈ rndBinSeqs.{u} := by
    refine mem_finSeqs.mpr ⟨n, hn, fun p hp ↦ ?_, fun k hk ↦ ⟨∅, ZFSet.pair_mem_prod.mpr
      ⟨hk, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦ ZFSet.mem_singleton.mp
        (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨k, hk, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.mem_singleton.mp hy ▸
      zfNat_mem_iff.mpr (by omega : 0 < 2)⟩
  have hcC : c ∈ cntSubsetsIn M (fsDomain M α) := (mem_cntSubsetsIn hD).mpr ⟨hc,
    fun p hp ↦ ZFSet.mem_singleton.mp hp ▸ empty_mem_fsDomain hα,
    isCountableIn_of_subset hc hw (fun p hp ↦ ZFSet.mem_singleton.mp hp ▸ ZFSet.omega_zero)
      isCountableIn_omega⟩
  have h0C : ∅ ∈ cntSubsetsIn M (fsDomain M α) := (mem_cntSubsetsIn hD).mpr ⟨h0,
    ZFSet.empty_subset _, isCountableIn_of_subset h0 hw (ZFSet.empty_subset _) isCountableIn_omega⟩
  let D (ξ : ZFSet.{u}) := ZFSet.sep (fun n ↦ ∅ ∈ apply (apply e ξ) (ZFSet.prod n c)) ZFSet.omega
  have hDm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : D ξ ∈ powersetIn M ZFSet.omega := by
    have := trans aleph1In_mem hξ
    exact (mem_powersetIn hw).mpr ⟨sep_mem_of_definable (by zfdef) hw, ZFSet.sep_subset⟩
  let E := ZFSet.pairSep (fun ξ x ↦ ∀ n ∈ ZFSet.omega.{u}, n ∈ x ↔
    ∅ ∈ apply (apply e ξ) (ZFSet.prod n c)) (aleph1In M) (powersetIn M ZFSet.omega)
  have hE {ξ x : ZFSet.{u}} : ZFSet.pair ξ x ∈ E ↔ ξ ∈ aleph1In M ∧ x = D ξ := by
    refine pair_mem_pairSep.trans ⟨fun ⟨hξ, hx, h⟩ ↦ ⟨hξ, ZFSet.ext fun n ↦ ?_⟩, ?_⟩
    · have hx := ((mem_powersetIn hw).mp hx).2
      exact ⟨fun hn ↦ ZFSet.mem_sep.mpr ⟨hx hn, (h n (hx hn)).mp hn⟩, fun hn ↦
        (h n (ZFSet.mem_sep.mp hn).1).mpr (ZFSet.mem_sep.mp hn).2⟩
    · rintro ⟨hξ, rfl⟩
      exact ⟨hξ, hDm hξ, fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩
  refine chIn_iff_hasSurjectionIn.mpr ⟨E, pairSep_mem (by zfdef) aleph1In_mem hpw,
    ⟨fun p hp ↦ ?_, fun ξ hξ ↦ ⟨D ξ, hE.mpr ⟨hξ, rfl⟩, fun x hx ↦
      (hE.mp hx).2⟩⟩, fun x hx ↦ ?_⟩
  · obtain ⟨ξ, hξ, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hx⟩
  obtain ⟨hxM, hxw⟩ := (mem_powersetIn hw).mp hx
  obtain ⟨τ, hτ, hτf, hτx⟩ := exists_selector_of_definable hB hC (P := fun s A ↦ ∅ ∈ A ↔
      ∃ n ∈ x, s = ZFSet.prod n c) (by zfdef) fun s _ ↦ by
    by_cases h : ∃ n ∈ x, s = ZFSet.prod n c
    · exact ⟨c, hcC, iff_of_true (ZFSet.mem_singleton.mpr rfl) h⟩
    · exact ⟨∅, h0C, iff_of_false (ZFSet.notMem_empty _) h⟩
  obtain ⟨ξ, hξ, hξτ⟩ := hes τ ((mem_funsIn hB hC).mpr ⟨hτ, hτf⟩)
  refine ⟨ξ, hξ, hE.mpr ⟨hξ, ZFSet.ext fun n ↦ ?_⟩⟩
  rw [ZFSet.mem_sep, apply_eq_of_mem (isFunction_of_isFunc hef) hξτ]
  refine ⟨fun hn ↦ ⟨hxw hn, (hτx _ (hs (hxw hn))).mpr ⟨n, hn, rfl⟩⟩, fun ⟨hn, h⟩ ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := (hτx _ (hs hn)).mp h
  obtain rfl : n = m := by
    ext k
    have := ZFSet.ext_iff.mp h (ZFSet.pair k ∅)
    simpa only [ZFSet.pair_mem_prod, c, ZFSet.mem_singleton, and_true] using this
  exact hm

/-- **Bounds in the ground model.** For each function `g` in the extension there is a function in
the ground model which eventually dominates each function of the ground model that is eventually
below `g`. -/
theorem fsRandom_ground_bound (M : CTM.{u})
    {book eBook : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) {g : ZFSet.{u}}
    (hg : g ∈ omegaFunsIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier) :
    ∃ b ∈ omegaFunsIn M.carrier, ∀ f ∈ omegaFunsIn M.carrier,
      EventuallyLe f g → EventuallyLe f b := by
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hen {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) : apply eBook β ∈ M.carrier :=
    apply_mem heBookM (trans h2 hβ)
  have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In (omega_subset_aleph1In ZFSet.omega_zero)
  have hCH : CHIn M.carrier := by
    obtain ⟨-, -, hef, hes, -⟩ := heBookSpec ∅ h02
    exact chIn_of_treeNames_enumeration (empty_mem _) (hen h02) hef fun τ hτ ↦ by
      obtain ⟨ξ, hξ, -, h⟩ := hes τ hτ
      exact ⟨ξ, hξ, h⟩
  refine FSFrame.exists_ground_bound (fsFrame M.carrier) (hb := hBookM) (hbf := hBookFunc) hCH
    (fun γ hγ ↦ fsIter_hasCCC M hBookM hBookFunc γ hγ) (fun β hβ hgood K hK ↦ ?_)
    (ZFSet.mem_insert _ _) hG hg
  have hc := fsIter_hasCCC M hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ)
  have hstage := heBookSpec β hβ
  have hF := apply_mem_codomain hBookFunc hβ
  let P := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ)
  let Q := fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ) hF hgood.1 hK
  have : TransitiveModel (genericExtension M.carrier P.P K) := (M.extend P hK).model
  have hsub := subset_genericExtension P hK.one_mem
  have hKN : genericSet P K ∈ (M.extend P hK).carrier :=
    genericSet_mem_genericExtension P hK.toIsFilter
  have h1N := hsub (aleph1In_mem (M := M.carrier))
  obtain ⟨Λ, hΛ, hΛS⟩ := fsRndEffTree_map_mem_ext hsub (trans h2 hβ) (hen hβ) hstage.2.2.1 hKN h1N
    fun _ h ↦ h
  obtain ⟨hle, hsur⟩ := fsRandomStageWith_eval_spec M hBookM hBookFunc hβ (hen hβ) hstage K hK
  refine ⟨Q, rfl, rfl, (fsIter_isCCC_iff M hBookM hBookFunc _ hF hgood.1 hc).mp hgood.2 K hK,
    addsNoUnbounded_of_trees h1N Q.le_subset hΛ hΛS (fun ξ hξ ↦ ⟨?_, ?_, ?_⟩) hle hsur⟩
  · exact fsRndEffTree_mem_ext hsub (trans h2 hβ) hstage.2.2.1 hξ hKN
  · exact fsRndEffTree_isPrunedTree _ _ _
  · exact fsRndEffTree_posMeas _ _ _

/-- **The bounding number is `ℵ₁`** in the extension. The functions of the ground model stay
unbounded, since the successor of an eventual bound cannot itself lie below it. -/
theorem fsRandom_boundingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {book eBook : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    BoundingNumberEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  let P := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hsub := subset_genericExtension P hG.one_mem
  have hccc := fsIter_hasCCC M hBookM hBookFunc _ (ZFSet.mem_insert _ _)
  have h1 := ccc_aleph1In_eq M P hccc hG
  obtain ⟨e, he, hi⟩ := hasInjectionIn_trans omegaFunsIn_mem
    (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem
    rnd_hasInjectionIn_omegaFunsIn_powerset hCH
  refine ⟨omegaFunsIn M.carrier, hsub omegaFunsIn_mem, h1 ▸ ⟨e, hsub he, hi⟩, ?_, ?_⟩
  · intro f hf
    obtain ⟨hfM, hfF⟩ := mem_omegaFunsIn.mp hf
    exact mem_omegaFunsIn.mpr ⟨hsub hfM, hfF⟩
  intro g hg
  obtain ⟨b, hb, hbound⟩ := fsRandom_ground_bound M hBookM hBookFunc heBookM heBookSpec hG hg
  obtain ⟨f, hf, hs⟩ := rnd_exists_succ_fun hb
  refine ⟨f, hf, fun h ↦ ?_⟩
  obtain ⟨n, hn, hle⟩ := hbound f hf h
  have hle' := hle n hn (fun _ hz ↦ hz)
  rw [hs n hn] at hle'
  exact ZFSet.mem_irrefl _ (hle' (ZFSet.mem_insert _ _))

/-- **The tower number is `ℵ₁`** in the extension, because it is at most the bounding number. -/
theorem fsRandom_towerNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {book eBook : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    TowerNumberEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  have : TransitiveModel (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier :=
    (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).model
  exact boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
    (fsRandom_boundingNumberEqAleph1In M hCH hBookM hBookFunc heBookM heBookSpec hG)

end TopologyByExample.Forcing
