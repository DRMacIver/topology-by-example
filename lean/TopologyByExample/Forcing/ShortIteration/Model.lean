/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargePower.Models
public import TopologyByExample.Forcing.ShortIteration.Fusion
public import TopologyByExample.Forcing.ShortIteration.Trees
public import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Examples.SigmaCentredPart1
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds

/-!
# A partition of Cantor space into `ℵ₁` closed sets

Over a ground model of Jensen's diamond principle, the iteration of Sacks forcing of
length `ω₂` gives a model with `𝔠 = ℵ₂` in which Cantor space is a disjoint union of `ℵ₁` nonempty
closed sets. The dominating number and the uniformity of the meagre ideal are `ℵ₁` there, and
Souslin trees from the ground model survive. Depending on the ground model, `2^ℵ₁` is equal to `𝔠`
or larger.

The closed sets are defined in the ground model, from guesses given by the diamond sequence. A real
of the extension in none of them would yield a strategy in the ground model. The diamond
sequence guesses this strategy at some countable ordinal `δ`, and a fusion along
the guess gives a condition forcing the real into the closed set with index `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Over a model of the diamond principle, iterated Sacks forcing gives a partition of Cantor space
into `ℵ₁` closed sets. -/
theorem sacksIter_closedPartitionIn (M : CTM.{u}) (hD : DiamondIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) :
    ClosedPartitionIn (M.extend (sacksIterPoset M) hG).carrier := by
  let N := (M.extend (sacksIterPoset M) hG).carrier
  have hCH := diamondIn_implies_chIn hD
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In N = aleph1In M.carrier :=
    csIter_alephNatIn_eq _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG 1
  have hκ := aleph1In_mem (M := M.carrier)
  have ho := isOrdinal_aleph1In (M := M.carrier)
  obtain ⟨K, hK, -, hguess⟩ := exists_guess hD
  obtain ⟨τ, hτ, hT⟩ := exists_treeSequence hK hκ ho
  refine IsTreeSequence.closedPartitionIn (K := K) (τ := τ) (h1.symm ▸ hT) (hs hτ)
    (sacksIter_meagreUniformityEqAleph1In M hCH hG) fun x hx ↦ ?_
  rw [h1]
  by_contra! hno
  obtain ⟨g, hg, hgf, hgx⟩ := hT.exists_passBound (hs hκ) (hs hτ) hx hno
  obtain ⟨hxN, hxf⟩ := mem_cantorRealsIn.mp hx
  obtain ⟨Q, hQ, hQi⟩ := hT.exists_pureDelta0
  obtain ⟨W, hW, hWf, hWs⟩ := sacksIter_bounding_strategy M hG hκ hg hxN hgf hQ
    (treeConstants_mem hκ hτ) ((hQi x g).mpr ⟨hxf, hno, hgx⟩)
  obtain ⟨δ, hδ, s, hsM, hsδ, hsK⟩ := hguess W hW hWf
  have hsf : ZFSet.IsFunc ZFSet.omega (aleph1In M.carrier) s := by
    refine ⟨fun p hp ↦ ?_, hsδ.1.2⟩
    obtain ⟨n, hn, β, hβ, rfl⟩ := ZFSet.mem_prod.mp (hsδ.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ho.isTransitive.mem_trans hβ hδ⟩
  obtain ⟨H, hH, y, -, f, -, hff, hy, hle⟩ := hWs s hsM hsf
  obtain ⟨-, hno', hfy⟩ := (hQi y f).mp hy
  have hval (n : ℕ) : apply s (zfNat n) ∈ δ ∧ apply W (restrict s (zfNat (n + 1))) ∈ ZFSet.omega ∧
      zfNat n ∈ apply W (restrict s (zfNat (n + 1))) ∧
        Passes (zfNat n) (apply W (restrict s (zfNat (n + 1)))) y
          (apply τ (apply s (zfNat n))) := by
    have hβ := apply_mem_codomain hsδ.1 (zfNat_mem_omega n)
    have hβκ := apply_mem_codomain hsf (zfNat_mem_omega n)
    have hb := apply_mem_codomain hWf (prefix_mem_finSeqs hsf (n + 1)).2
    have hp := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hβκ⟩
    obtain ⟨hn, hpass⟩ := hfy _ hβκ _ (zfNat_mem_omega n) _ (apply_mem_codomain hff hp)
      (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hp))
    exact ⟨hβ, hb, hle n hn, hpass _ hb (hle n)⟩
  refine hno' δ hδ ((hT.body_iff hδ).mpr ⟨⟨fun β hβ ↦ ?_, fun n hn ↦ ?_⟩,
    fun n hn β _ b _ hG ↦ ?_⟩)
  · obtain ⟨n, hn, hnβ⟩ := hsδ.2 β hβ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, hn, _, (hval n).2.1, (hsK n _ _).mpr
      ⟨(apply_eq_of_mem (isFunction_of_isFunc hsf) hnβ).symm, rfl⟩⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨hβ, hb, hnb, -⟩ := hval n
    exact ⟨_, hβ, _, hb, hnb, (hsK n _ _).mpr ⟨rfl, rfl⟩⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨rfl, rfl⟩ := (hsK n _ _).mp hG
    exact (hval n).2.2.2

/-- The values of cardinal invariants after iterating Sacks forcing over a model of the
diamond principle, with the partition into closed sets and the preservation of Souslin trees. -/
theorem sacksIter_closedPartition_profile (M : CTM.{u}) (hD : DiamondIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    M.carrier ⊆ (M.extend (sacksIterPoset M) hG).carrier ∧
      aleph1In (M.extend (sacksIterPoset M) hG).carrier = aleph1In M.carrier ∧
      ContinuumEqAleph2In (M.extend (sacksIterPoset M) hG).carrier ∧
      DominatingNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier ∧
      MeagreUniformityEqAleph1In (M.extend (sacksIterPoset M) hG).carrier ∧
      ClosedPartitionIn (M.extend (sacksIterPoset M) hG).carrier ∧
      ∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W →
        IsBinarySouslinTreeIn (M.extend (sacksIterPoset M) hG).carrier W := by
  have hCH := diamondIn_implies_chIn hD
  exact ⟨subset_genericExtension _ hG.one_mem,
    csIter_alephNatIn_eq _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG 1,
    ⟨sacksIter_aleph2_injects_powerset_omega M hCH hG,
      csIter_continuum_le _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG⟩,
    sacksIter_dominatingNumberEqAleph1In M hCH hG, sacksIter_meagreUniformityEqAleph1In M hCH hG,
    sacksIter_closedPartitionIn M hD hG,
    fun _ hW hWT ↦ sacksIter_preserves_binarySouslinTree M hW hWT hG⟩

/-- A model with a partition of Cantor space into `ℵ₁` closed sets, a pair of Souslin trees with ccc
product, and `𝔡 = non(ℳ) = ℵ₁ < 𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_closedPartition_souslinPair :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ ClosedPartitionIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨W, hW, hWT, hN⟩ := diamondIn_exists_souslinPair_code hD
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  obtain ⟨hs, h1, hc, hd, hu, hp, ht⟩ := sacksIter_closedPartition_profile M hD hG
  exact ⟨M.extend _ hG, hN _ hs h1 (ht W hW hWT), hc,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (sacksIter_cardinal_upper_bounds M hGCH hG).1 hc.1, hd, hu, hp⟩

/-- A model with a partition of Cantor space into `ℵ₁` closed sets, a pair of Souslin trees with ccc
product, and `𝔡 = non(ℳ) = ℵ₁ < 𝔠 = ℵ₂ < 2^ℵ₁`. -/
theorem exists_ctm_closedPartition_large_power :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier ∧
      ClosedPartitionIn N.carrier := by
  obtain ⟨M, hCH, -, -, -, hge, -, -, -, -, hD, -⟩ := exists_ctm_model5a_full.{u}
  obtain ⟨W, hW, hWT, hN⟩ := diamondIn_exists_souslinPair_code hD
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  obtain ⟨hs, h1, hc, hd, hu, hp, ht⟩ := sacksIter_closedPartition_profile M hD hG
  have hP := powersetIn_mem (M := M.carrier) omega_mem
  have hκ := aleph1In_mem (M := M.carrier)
  have hno : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier) := fun h ↦ by
    refine not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := M.carrier)) ?_
    exact hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem aleph2In_mem
      (hasInjectionIn_of_subset aleph3In_mem (alephNatIn_subset_alephOmegaIn 3))
      (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem hP) aleph2In_mem hge
        (hasInjectionIn_trans (powersetIn_mem hP) (powersetIn_mem hκ) aleph2In_mem
          (hasInjectionIn_powersetIn_of_hasInjectionIn hP hκ hCH) h))
  have hWN := ht W hW hWT
  exact ⟨M.extend _ hG, hN _ hs h1 hWN, ⟨W, hs hW, hWN⟩, hc,
    not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG) hc.2 hno, hd, hu, hp⟩

end TopologyByExample.Forcing
