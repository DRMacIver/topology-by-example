/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Name
import TopologyByExample.Forcing.ForestNodes.Choices
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.Preservation.ProductCCC
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Forcing aligned rows

A generic extension containing unboundedly many of the given conditions supplies arbitrarily
many aligned blocks above each countable ordinal. Choose, back in the ground model, a tuple of
indices at each ordinal and a condition extending the corresponding conditions and forcing
alignment of the tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {ν I d q : ZFSet.{u}} {m : ℕ}

local notation "W" => aleph1In M.carrier

/-- Ground-model choices of rows and conditions witnessing their alignment. -/
theorem ForestName.table (h : ForestName M P ν) (hc : HasCCC M.carrier P)
    (hi : IsBlocks M.carrier I d m) (hq : q ∈ M.carrier) (hqf : ZFSet.IsFunc W P.P q) (n : ℕ) :
    ∃ r ∈ M.carrier, ZFSet.IsFunc W P.P r ∧ ∃ U ∈ M.carrier,
      ∀ α ∈ W, Row I (apply U α) α (zfNat n) ∧
        (∀ i ∈ zfNat n, P.Le (apply r α) (apply q (apply (apply U α) i))) ∧
        ∀ G, IsGeneric P G → apply r α ∈ G → Aligned (val G ν) d (apply U α) α (zfNat n) W := by
  have hO := aleph1In_mem (M := M.carrier)
  have hn := zfNat_mem (M := M.carrier) n
  have hI := hi.mem
  have hl := P.le_mem
  have ht := CaptureVertices.funs_mem (zfNat_mem_omega n) hI
  obtain ⟨E, hE, hEm, hEa⟩ := h.alignment hI hi.num_mem n
  let D (α p t : ZFSet.{u}) := Row I t α (zfNat n) ∧
    (∀ i ∈ zfNat n, ZFSet.pair p (apply q (apply t i)) ∈ P.le) ∧ Tr E p α t
  have hD : Definable3 M.carrier D := by unfold D Row Tr; zfdef [DefTerm.apply]
  obtain ⟨G, hG, A, hA, hAI, hAu, hGq⟩ := exists_generic_uncountable M P hc hI hi.sub
    (not_isCountableIn_of_cofinal hI hi.sub hi.cofinal) hq hqf
  have h1 := ccc_aleph1In_eq M P hc hG
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hA' := (hi.extend hs h1).mono hA hAI
    (isCofinal_of_uncountable hA (h1.symm ▸ fun _ hx ↦ hi.sub (hAI hx)) hAu)
  have hv : val G ν ∈ (M.extend P hG).carrier := ⟨ν, h.mem, h.name, rfl⟩
  obtain ⟨r, hr, hrf, hrs⟩ := exists_selector_of_definable hO P.P_mem
    (P := fun α p ↦ ∃ t ∈ ZFSet.funs (zfNat n) I, D α p t) (by zfdef [hD]) fun α hα ↦ by
      obtain ⟨t, htf, htr, ha⟩ :=
        hA'.options hv (h1.symm ▸ h.tree G hG) (h1.symm ▸ h.early G hG) (h1.symm ▸ hα) n
      have htf' := isFunc_mono htf hAI
      obtain ⟨p, hp, hpE⟩ := (hEa α hα t htf' G hG).mp (h1 ▸ ha)
      obtain ⟨s, hs, hsq⟩ := hG.toIsFilter.exists_forall_lt n
        (φ := fun i v ↦ v = apply q (apply t i)) fun i hi ↦
          ⟨_, hGq _ (apply_mem_codomain htf hi), rfl⟩
      obtain ⟨p', hp', hp'p, hp's⟩ := hG.directed hp hs
      refine ⟨p', hG.subset hp', t, ZFSet.mem_funs.mpr htf',
        fun i hi ↦ ⟨hAI (htr i hi).1, (htr i hi).2⟩, fun i hi ↦ ?_, hEm _ _ _ hp'p hpE⟩
      obtain ⟨_, -, rfl, hs⟩ := hsq i hi
      exact P.le_trans hp's hs
  obtain ⟨U, hU, hUf, hUs⟩ := exists_selector_of_definable hO ht
    (P := fun α t ↦ D α (apply r α) t) (by zfdef [hD, DefTerm.apply]) hrs
  refine ⟨r, hr, hrf, U, hU, fun α hα ↦ ?_⟩
  obtain ⟨hrow, hle, htest⟩ := hUs α hα
  exact ⟨hrow, hle, fun G hG hrG ↦ (hEa α hα _
    (ZFSet.mem_funs.mp (apply_mem_codomain hUf hα)) G hG).mpr ⟨_, hrG, htest⟩⟩

end TopologyByExample.Forcing.PnRows
