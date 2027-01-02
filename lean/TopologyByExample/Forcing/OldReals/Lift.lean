/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Martin
public import TopologyByExample.Forcing.RandomExtension.Model
public import TopologyByExample.Forcing.RandomExtension.Bounding
public import TopologyByExample.Forcing.FiniteSupportAlpha.NullUniformity
import TopologyByExample.Forcing.Random.Sierpinski
import TopologyByExample.Forcing.SouslinExtension.Sequences

/-!
# Localisation of old functions in a ccc extension

The countable chain condition covers a new family of at most ℵ₁ old
functions by an old family of the same size bound. The old slalom for
the latter family still works. For random forcing we also have domination,
and adding ℵ₁ random reals gives the required small non-null set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel

/-- An old slalom survives on any subfamily in the larger model. -/
theorem LocalizesIn.mono {V W : Set ZFSet.{u}} {A C T : ZFSet.{u}} (h : LocalizesIn V C T)
    (hs : V ⊆ W) (ha : A ⊆ C) : LocalizesIn W A T := by
  refine ⟨h.1, fun n hn ↦ ?_, fun f hf ↦ h.2.2 f (ha hf)⟩
  obtain ⟨s, hsV, hu, ⟨i, hi, hI⟩, he⟩ := h.2.1 n hn
  exact ⟨s, hs hsV, hu, ⟨i, hs hi, hI⟩, he⟩

/-- Every small family of old functions is localised by an old slalom. -/
theorem localizes_of_ccc (M : CTM.{u}) (hm : MartinAxiomAleph1In M.carrier)
    (P : ForcingPoset M.carrier) (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    let W := (M.extend P hG).carrier
    ∀ A ∈ W, A ⊆ omegaFunsIn M.carrier → HasInjectionIn W A (aleph1In W) →
      ∃ T ∈ M.carrier, LocalizesIn W A T := by
  intro W A ha hs hi
  obtain ⟨C, hC, hj, hc, haC⟩ := ccc_exists_ground_cover M P hc hG ha omegaFunsIn_mem hs hi
  obtain ⟨T, ht, hl⟩ := localizes_of_MA hm hC hc hj
  exact ⟨T, ht, hl.mono (subset_genericExtension P hG.one_mem) haC⟩

/-- Over any model of Martin's axiom at ℵ₁ with continuum ℵ₂, every
generic extension by ℵ₁ random reals is dominated by the old functions,
which admit old slaloms, and has the stated cardinal values. -/
theorem randomExtension_of_MA (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hm : MartinAxiomAleph1In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier (aleph1In M.carrier) aleph1In_mem
      omega_subset_aleph1In) G) :
    let N := M.extend _ hG
    IsDominatingIn N.carrier (omegaFunsIn M.carrier) ∧
      (∀ A ∈ N.carrier, A ⊆ omegaFunsIn M.carrier →
        HasInjectionIn N.carrier A (aleph1In N.carrier) →
        ∃ T ∈ M.carrier, LocalizesIn N.carrier A T) ∧
      ContinuumEqAleph2In N.carrier ∧ ¬BoundingNumberEqAleph1In N.carrier ∧
        ExistsSierpinskiSetIn N.carrier := by
  have hk := aleph1In_mem (M := M.carrier)
  have hω := omega_subset_aleph1In (M := M.carrier)
  let P := randomPoset M.carrier (aleph1In M.carrier) hk hω
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hd := hasInjectionIn_infinite_ord_prod_omega hk isOrdinal_aleph1In hω
  have hi : HasInjectionIn M.carrier (aleph1In M.carrier) (aleph2In M.carrier) :=
    hasInjectionIn_of_subset hk (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  refine ⟨⟨?_, randomPoset_omega_omega_bounding M hk hω hG⟩,
    localizes_of_ccc M hm P (randomPoset_hasCCC hk hω) hG,
    randomPoset_continuum_of_le_aleph2 M hc hi hG,
    mt (randomPoset_boundingNumberEqAleph1In_iff M hk hω hG).mp
      (martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hm),
    randomPoset_existsSierpinskiSetIn M hk hω (fun _ h ↦ h) hd hG⟩
  intro f hf
  obtain ⟨h, he⟩ := mem_omegaFunsIn.mp hf
  exact mem_omegaFunsIn.mpr ⟨hs h, he⟩

/-- Add ℵ₁ random reals to a model of Martin's axiom at ℵ₁ with continuum
ℵ₂. The old functions dominate and admit old slaloms in the extension. -/
theorem extensions :
    ∃ M N : CTM.{u}, M.carrier ⊆ N.carrier ∧
      IsDominatingIn N.carrier (omegaFunsIn M.carrier) ∧
      (∀ A ∈ N.carrier, A ⊆ omegaFunsIn M.carrier →
        HasInjectionIn N.carrier A (aleph1In N.carrier) →
        ∃ T ∈ M.carrier, LocalizesIn N.carrier A T) ∧
      ContinuumEqAleph2In N.carrier ∧ ¬BoundingNumberEqAleph1In N.carrier ∧
        NullUniformityEqAleph1In N.carrier := by
  obtain ⟨M, -, hc, -, -, -, -, -, -, -, -, -, -, hm⟩ := exists_ctm_ma_aleph1_profile.{u}
  let P := randomPoset M.carrier (aleph1In M.carrier) aleph1In_mem omega_subset_aleph1In
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hd, hl, hc, hb, hS⟩ := randomExtension_of_MA M hc hm hG
  exact ⟨M, M.extend P hG, subset_genericExtension P hG.one_mem, hd, hl, hc, hb,
    hS.nullUniformityEqAleph1In⟩

end TopologyByExample.Forcing.OldReals
