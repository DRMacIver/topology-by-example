/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.RandomLevels
public import TopologyByExample.Forcing.CompactnessFails.ShortHechler
import TopologyByExample.Forcing.MillerModels.Models
import TopologyByExample.Forcing.RandomExtension.Bounding
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Large tower families with `𝔡 = ℵ₁ < non(ℳ)` and a partition into `ℵ₁` closed sets

Iterate Hechler forcing with finite supports in `ω₁` steps over a model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂`, and
then add `ℵ₂` random reals. The functions which dominate the levels of the iteration dominate the
levels of the random extension. So the Cantor space still has a partition into `ℵ₁` closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel UniverseProfile TowerFamily

/-- A sequence of members of a set of the ground model in a ccc extension belongs to a level. -/
theorem IsLevels.exists_mem_level {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {V : ZFSet.{u} → Set ZFSet.{u}} (hV : IsLevels M.carrier (M.extend P hG).carrier V)
    {κ e : ZFSet.{u}} (hκ : κ ∈ M.carrier) (he : e ∈ (M.extend P hG).carrier)
    (hef : ZFSet.IsFunc ZFSet.omega κ e) :
    ∃ β ∈ aleph1In (M.extend P hG).carrier, e ∈ V β := by
  have hω := omega_mem (M := M.carrier)
  have hωc : IsCountableIn M.carrier ZFSet.omega := hasInjectionIn_refl hω
  obtain ⟨F, hF, hFf, hFd, hFc, hFe⟩ := ccc_countable_approx M P hP hG hω hκ he hef
  have hR := ran_mem hF
  have hRc : IsCountableIn M.carrier (ran F) :=
    isCountableIn_of_hasSurjectionIn hR hω ⟨F, hF, ⟨fun z hz ↦ by
      obtain ⟨x, y, rfl⟩ := hFf.1 z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hFd ▸ mem_dom.mpr ⟨y, hz⟩, mem_ran.mpr ⟨x, hz⟩⟩,
      fun x hx ↦ ⟨_, pair_apply_mem hFf (hFd ▸ hx), fun y hy ↦ (apply_eq_of_mem hFf hy).symm⟩⟩,
      fun y hy ↦ by
        obtain ⟨x, hx⟩ := mem_ran.mp hy
        exact ⟨x, hFd ▸ mem_dom.mpr ⟨y, hx⟩, hx⟩⟩ hωc
  have hC : IsCountableIn M.carrier (ZFSet.sUnion (ran F)) :=
    isCountableIn_sUnion_of_isCountableIn hR hRc fun y hy ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact apply_eq_of_mem hFf hx ▸ (hFc x (hFd ▸ mem_dom.mpr ⟨y, hx⟩)).2
  have hCM := sUnion_mem hR
  refine hV.cover _ (prod_mem hω hCM) (isCountableIn_prod hω hCM hωc hC) e he fun z hz ↦ ?_
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
  refine ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr
    ⟨x, pair_apply_mem hFf (hFd ▸ hx)⟩, ?_⟩⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hef) hz ▸ hFe x hx

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a partition of the Cantor space into `ℵ₁` closed sets,
`2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable `Q`-set and a large tower family. -/
theorem realised_random_partition_towerFamily :
    ∃ N : CTM.{u}, (withTree false true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, -, -⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  obtain ⟨P, G, hG, V, hP, hs, hT, hV, hd, -, hK, hA⟩ := exists_short_hechler M hc hp
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h1 := ccc_aleph1In_eq M P hP hG
  obtain ⟨hc', hp'⟩ := continuum_of_ccc M P hP hs hc hp hG
  obtain ⟨H, hH, hTH, hR, hpH⟩ := exists_random_souslinPair (M.extend P hG) (.inl hc')
    ((power_iff_of_continuum hc').mpr hp') ⟨W, hsub hW, hT W hW hWT,
      fun K _ hK hK1 hWK ↦ hN K (hsub.trans hK) (hK1.trans h1) hWK⟩
  have hκM : aleph2In (M.extend P hG).carrier ∈ M.carrier :=
    ccc_aleph2In_eq M P hP hG ▸ aleph2In_mem
  have hω := omega_subset_alephNatIn (M := (M.extend P hG).carrier) 2
  have hU := hV.random hK hκM aleph2In_mem hω (hA _ (prod_mem omega_mem hκM))
    (fun e he hef ↦ hV.exists_mem_level hP hG hκM he hef) hH
  have h1' := ccc_aleph1In_eq (M.extend P hG) _ (randomPoset_hasCCC _ _) hH
  have hPart := hU.closedPartitionIn fun β hβ ↦ by
    have hβ := h1' ▸ hβ
    obtain ⟨h, hh, hle⟩ := hd β hβ
    obtain ⟨hhN, hhf⟩ := mem_omegaFunsIn.mp hh
    refine ⟨h, mem_omegaFunsIn.mpr ⟨subset_genericExtension _ hH.one_mem hhN, hhf⟩,
      fun f hf hff ↦ ?_⟩
    obtain ⟨K, hKβ⟩ := hK β hβ
    obtain ⟨k, hk, hkf, hfk⟩ := exists_bound_randomPart aleph2In_mem hω hH (K := K)
      (hKβ ▸ hV.sub β hβ) (hKβ ▸ hV.base β hβ hκM) (hKβ ▸ hf) hff
    exact hfk.trans_of (hle k (hKβ ▸ hk) hkf)
  have hD := (randomPoset_dominatingNumberEqAleph1In_iff (M.extend P hG) _ _ hH).mpr
    (hV.dominatingNumberEqAleph1In hd)
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hD
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h2 := hR.splitting
  have h3 := hR.covering
  have h4 := hR.uniformity
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair _
    (s := true) (b := false) (d := false) (c := false) (n := true) (B := false) (P := true)
    (by constructor <;> simp [withTree, *]) hTH (by simp) (by simp)
  have hcN := hMN.lastStep.continuumEqAleph2In hR.continuum
  exact ⟨N, h, hcN, (((keepsCardinals_of_ccc M P hP hG).trans
    (keepsCardinals_of_ccc _ _ (randomPoset_hasCCC _ _) hH)).trans
      hMN.keepsCardinals).largeTowerFamilyIn (towerNumberEqContinuumIn_of_martin hMA) hCH hcN.2⟩

end TopologyByExample.Forcing.CompactnessFails
