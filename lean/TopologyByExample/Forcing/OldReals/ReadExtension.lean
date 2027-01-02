/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Lift
public import TopologyByExample.Forcing.OldReals.ReadCode
public import TopologyByExample.Forcing.OldReals.ReadInterleave
public import TopologyByExample.Forcing.OldReals.ReadWeight
import TopologyByExample.Forcing.RandomExtension.Splitting

/-!
# A random extension with spare digits for every reading

Choose a single generic point passing all ground-model tests along
all old supports. Interleaving fresh coordinates into each support
retains the reading on the even digits. This can be done in the
extension where old functions dominate and old slaloms localise.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OldReals

open PartitionTight TransitiveModel RandomColumns

/-- A generic filter adding `ℵ₁` random reals for which every real in
the extension has an even-digit reading. -/
theorem exists_reading_generic (M : CTM.{u}) :
    let P := randomPoset M.carrier (aleph1In M.carrier) aleph1In_mem omega_subset_aleph1In
    ∃ G, ∃ hG : IsGeneric P G, Reads (reals M.carrier) (reals (M.extend P hG).carrier) := by
  intro P
  have hk := aleph1In_mem (M := M.carrier)
  have hω := omega_subset_aleph1In (M := M.carrier)
  obtain ⟨x, hx, ha⟩ := ((ae_isGeneric M hk hω).and (ae_passes_along M (aleph1In M.carrier))).exists
  have hs : M.carrier ⊆ (M.extend P hx).carrier := subset_genericExtension P hx.one_mem
  refine ⟨pointFilter M hk hω x, hx, fun X hX ↦ ?_⟩
  obtain ⟨e, he, hei, c, hc, hl, hr⟩ := exists_value M hk hω hx (R := natSet X) hX
  obtain ⟨d, hd, hdi, hde⟩ := exists_interleaving he hei
  have hev : evens (along x d) = along x e := funext fun n ↦ congrArg x (hde n)
  obtain ⟨H, hH, hlen, hread⟩ := read_level_code hc hl (along x e)
  refine ⟨along x d, along_mem_reals (hs hd) hdi (graph_mem M hk hω hx),
    ha d hd hdi, H, hH, hlen, fun i ↦ ?_⟩
  rw [hev]
  exact zfNat_mem_natSet.symm.trans ((hr i).trans (hread i))

/-- Over a ground model with Martin's axiom at `ℵ₁` and continuum `ℵ₂`,
adding `ℵ₁` random reals gives the reading, localisation and cardinal
properties simultaneously. -/
theorem extensions_read :
    ∃ M N : CTM.{0}, M.carrier ⊆ N.carrier ∧
      IsDominatingIn N.carrier (omegaFunsIn M.carrier) ∧
      (∀ A ∈ N.carrier, A ⊆ omegaFunsIn M.carrier →
        HasInjectionIn N.carrier A (aleph1In N.carrier) →
        ∃ T ∈ M.carrier, LocalizesIn N.carrier A T) ∧
      ContinuumEqAleph2In N.carrier ∧ ¬BoundingNumberEqAleph1In N.carrier ∧
        NullUniformityEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
        Reads (reals M.carrier) (reals N.carrier) := by
  obtain ⟨M, -, hc, -, -, -, -, -, -, -, -, -, -, hm⟩ := exists_ctm_ma_aleph1_profile.{0}
  have hk := aleph1In_mem (M := M.carrier)
  have hω := omega_subset_aleph1In (M := M.carrier)
  let P := randomPoset M.carrier (aleph1In M.carrier) hk hω
  obtain ⟨G, hG, hr⟩ := exists_reading_generic M
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hd := hasInjectionIn_infinite_ord_prod_omega hk isOrdinal_aleph1In hω
  have hi : HasInjectionIn M.carrier (aleph1In M.carrier) (aleph2In M.carrier) :=
    hasInjectionIn_of_subset hk (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  have hS := randomPoset_existsSierpinskiSetIn M hk hω (fun _ h ↦ h) hd hG
  refine ⟨M, M.extend P hG, hs, ⟨?_, randomPoset_omega_omega_bounding M hk hω hG⟩,
    localizes_of_ccc M hm P (randomPoset_hasCCC hk hω) hG,
    randomPoset_continuum_of_le_aleph2 M hc hi hG,
    mt (randomPoset_boundingNumberEqAleph1In_iff M hk hω hG).mp
      (martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hm),
    hS.nullUniformityEqAleph1In, existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hS, hr⟩
  intro f hf
  obtain ⟨h, he⟩ := mem_omegaFunsIn.mp hf
  exact mem_omegaFunsIn.mpr ⟨hs h, he⟩

end TopologyByExample.Forcing.OldReals
