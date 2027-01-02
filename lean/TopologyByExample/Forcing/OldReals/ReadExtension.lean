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

/-- Over any ground model with Martin's axiom at `ℵ₁` and continuum `ℵ₂`,
adding `ℵ₁` random reals gives the reading, localisation and cardinal
properties simultaneously, for a suitable generic filter. -/
theorem extension_read_of_MA (M : CTM.{0}) (hc : ContinuumEqAleph2In M.carrier)
    (hm : MartinAxiomAleph1In M.carrier) :
    let P := randomPoset M.carrier (aleph1In M.carrier) aleph1In_mem omega_subset_aleph1In
    ∃ G, ∃ hG : IsGeneric P G,
      let N := M.extend P hG
      IsDominatingIn N.carrier (omegaFunsIn M.carrier) ∧
      (∀ A ∈ N.carrier, A ⊆ omegaFunsIn M.carrier →
        HasInjectionIn N.carrier A (aleph1In N.carrier) →
        ∃ T ∈ M.carrier, LocalizesIn N.carrier A T) ∧
      ContinuumEqAleph2In N.carrier ∧ ¬BoundingNumberEqAleph1In N.carrier ∧
        NullUniformityEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
        Reads (reals M.carrier) (reals N.carrier) := by
  intro P
  obtain ⟨G, hG, hr⟩ := exists_reading_generic M
  obtain ⟨hd, hl, hc, hb, hS⟩ := randomExtension_of_MA M hc hm hG
  exact ⟨G, hG, hd, hl, hc, hb, hS.nullUniformityEqAleph1In,
    existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hS, hr⟩

/-- Some pair of models has the reading, localisation and cardinal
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
  obtain ⟨G, hG, h⟩ := extension_read_of_MA M hc hm
  exact ⟨M, M.extend _ hG, subset_genericExtension _ hG.one_mem, h⟩

end TopologyByExample.Forcing.OldReals
