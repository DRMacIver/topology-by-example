/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SupportSeparation.Unpredictable
public import TopologyByExample.Forcing.ColumnModels.RandomValues
import TopologyByExample.Forcing.Cardinals.CountableFunctions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomAutomorphisms.Homogeneity
import TopologyByExample.Forcing.RandomSouslin.QSet
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separation and unpredictability in the random model

A random condition depends on the range of its enumeration of coordinates. A translation
by a constant changes a single coordinate of a generic point and preserves genericity.
The resulting independent bits give the separation and unpredictability principles,
with no hypothesis on the continuum of the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel RandomColumns RandomAutomorphisms

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hw : ZFSet.omega ⊆ κ)
  (hbig : ¬ IsCountableIn M.carrier κ)

include hbig in
/-- Flipping a single coordinate of a random point gives a random point. -/
theorem randomPoint_flip {x : ZFSet.{u} → Bool} {ξ : ZFSet.{u}} (hξ : ξ ∈ κ)
    (hx : IsGeneric (randomPoset M.carrier κ hκ hw) (pointFilter M hκ hw x)) :
    ∃ y, IsGeneric (randomPoset M.carrier κ hκ hw) (pointFilter M hκ hw y) ∧
      y ξ = !x ξ ∧ ∀ ζ, ζ ≠ ξ → y ζ = x ζ := by
  have hξM := trans hκ hξ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hD := sdiff_mem hκ (singleton_mem hξM)
  have hu : ¬ IsCountableIn M.carrier (κ \ {ξ}) := by
    intro h
    apply hbig
    refine isCountableIn_of_subset hκ (insert_mem hξM hD) ?_ (isCountableIn_insert hξM hD h)
    intro ζ hζ
    by_cases he : ζ = ξ
    · exact ZFSet.mem_insert_iff.mpr (.inl he)
    exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sdiff.mpr
      ⟨hζ, fun e ↦ he (ZFSet.mem_singleton.mp e)⟩)
  obtain ⟨e, heM, hei⟩ := hasInjectionIn_trans hω aleph1In_mem hD
    (hasInjectionIn_of_subset hω omega_subset_aleph1In)
    (hasInjectionIn_aleph1_of_not_isCountableIn hD hu)
  have he : IsInjection ZFSet.omega κ e :=
    isInjection_of_subset hei fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
  let a : ZFSet.{u} := {ZFSet.pair (zfNat 0) ξ}
  let c := ZFSet.prod ZFSet.omega.{u} rndBinSeqs
  have hsing {ζ} (h : ζ ∈ ran a) : ζ = ξ := by
    obtain ⟨_, h⟩ := mem_ran.mp h
    exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).2
  have hd : ∀ ζ ∈ ran e, ζ ∉ ran a := fun _ hζ h ↦
    (ZFSet.mem_sdiff.mp (ran_subset_of_isFunc hei.1 hζ)).2 (ZFSet.mem_singleton.mpr (hsing h))
  have ha : a ∈ M.carrier := singleton_mem (pair_mem (trans hω (zfNat_mem_omega 0)) hξM)
  have hc : c ∈ M.carrier := prod_mem hω rndBinSeqs_mem
  refine ⟨_, isGeneric_translate hκ hw ha heM hc he hd hx, ?_,
    fun ζ h ↦ translate_of_notMem fun hz ↦ h (hsing hz)⟩
  have hbit : ∃ n ∈ value c (along x e), ZFSet.pair (zfNat n) ξ ∈ a :=
    ⟨0, ⟨0, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, word_mem _ _⟩⟩,
      ZFSet.mem_singleton.mpr rfl⟩
  exact translate_of_mem hbit

include hbig in
/-- The individual coins give a countably supported family of independent tests. -/
theorem randomPoset_independentBits :
    Nonempty (IndependentBits (randomPoset M.carrier κ hκ hw) κ) := by
  let P := randomPoset M.carrier κ hκ hw
  have hf := funsIn_mem (M := M.carrier) omega_mem hκ
  have ht := powersetIn_mem (M := M.carrier) rndBinSeqs_mem
  obtain ⟨s, hs, hsf, hr⟩ := exists_selector_of_definable P.P_mem (cntSubsetsIn_mem hκ)
    (P := fun p S ↦ ∃ e ∈ funsIn M.carrier ZFSet.omega κ,
      ∃ T ∈ powersetIn M.carrier rndBinSeqs, p = ZFSet.pair e T ∧ S = ran e) (by zfdef) (by
      intro p hp
      obtain ⟨e, he, T, hT, rfl, hi, -⟩ := (mem_randomPoset_P hκ hw).mp hp
      have heM := ((mem_funsIn omega_mem hκ).mp he).1
      exact ⟨_, (mem_cntSubsetsIn hκ).mpr ⟨ran_mem heM, ran_subset_of_isFunc hi.1,
        isCountableIn_ran_of_isFunc_omega heM hi.1⟩, e, he, T, hT, rfl, rfl⟩)
  obtain ⟨c, hc, hcf, hcoin⟩ := exists_selector_of_definable hκ P.P_mem definable2_isCoin
    fun _ h ↦ exists_isCoin hκ hw h
  have hm (x : ZFSet.{u} → Bool) (ζ) (hζ : ζ ∈ κ) :
      apply c ζ ∈ pointFilter M hκ hw x ↔ x ζ = true := by
    have hp := apply_mem_codomain hcf hζ
    change (_ ∧ x ∈ randomSet (apply c ζ)) ↔ _
    rw [(hcoin ζ hζ).randomSet hκ hw hp, and_iff_right hp]
    rfl
  refine ⟨⟨hκ, s, hs, hsf, c, hc, hcf, fun G hG ξ hξ ↦ ?_⟩⟩
  obtain ⟨x, rfl⟩ := exists_point hκ hw hG
  obtain ⟨y, hy, hbit, hfix⟩ := randomPoint_flip hκ hw hbig hξ hG
  refine ⟨_, hy, fun p hp hmiss ↦ ?_, fun ζ hζ ↦ ?_⟩
  · obtain ⟨e, -, T, -, rfl, h⟩ := hr p hp
    rw [h] at hmiss
    exact mem_pointFilter_iff_of_agree hκ hw fun ζ hζ ↦
      (hfix ζ (fun e ↦ hmiss (e ▸ hζ))).symm
  · rw [hm y ζ hζ, hm x ζ hζ]
    by_cases h : ζ = ξ
    · subst ζ
      simp [hbit]
    · simp [h, hfix ζ h]

include hbig in
/-- Adding uncountably many random reals gives the separation principle. -/
theorem randomPoset_separationPrincipleIn {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hw) G) :
    CoherentNormality.SeparationPrincipleIn (M.extend _ hG).carrier := by
  obtain ⟨B⟩ := randomPoset_independentBits hκ hw hbig
  exact B.separationPrincipleIn (randomPoset_hasCCC hκ hw) hbig hG

include hbig in
/-- Adding uncountably many random reals gives the unpredictability principle. -/
theorem randomPoset_unpredictabilityPrincipleIn {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hw) G) :
    CoherentNormality.UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  obtain ⟨B⟩ := randomPoset_independentBits hκ hw hbig
  exact B.unpredictabilityPrincipleIn (randomPoset_hasCCC hκ hw) hbig hG

assert_standard_axioms randomPoset_separationPrincipleIn
assert_standard_axioms randomPoset_unpredictabilityPrincipleIn

end TopologyByExample.Forcing
