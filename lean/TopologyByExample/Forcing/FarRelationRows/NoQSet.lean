/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.FarRelationRows.AvoidingPair
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Iterations without uncountable `Q`-sets

Consider a countable support iteration of length `ω₂` over a model of the continuum hypothesis,
whose iterands are row preserving and satisfy the isomorphism condition. We show that there is no
uncountable `Q`-set in the last model (`not_existsQSetIn_of_rowPreserving`).

Suppose `X` is one. An injective sequence of length `ω₁` in `X` is coded by a subset of a ground set
of size `ℵ₁`, so the code belongs to an earlier stage. The continuum hypothesis holds there, and so
there are a set `A` of indices and a sequence `w` of indices outside `A` such that no relative `F_σ`
set separates the reals with index in `A` from those with index `w ξ`. The iteration of the
remaining iterands preserves this property.

Totally proper posets, countable posets, and forcing with several kinds of perfect trees are row
preserving (`ConvergenceModels/Rows/Requirements.lean`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **No uncountable `Q`-sets.** In the last model of a countable support iteration of length `ω₂`
of row preserving posets with the isomorphism condition, over a model of the continuum hypothesis,
every `Q`-set of reals is countable. -/
theorem not_existsQSetIn_of_rowPreserving (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      IndexedRows.RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (full S) G) : ¬ ExistsQSetIn (finalModel hG).carrier := by
  rintro ⟨X, hX, hXc, hQ⟩
  obtain ⟨x, hx, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXc
  have hω := omega_mem (M := M.carrier)
  have h1 := aleph1In_mem (M := M.carrier)
  have hMN := ground_subset hG
  have he : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  obtain ⟨c, hc, hci⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  let r := segmentCodes (aleph1In M.carrier) c x
  have hrN : r ∈ (finalModel hG).carrier := segmentCodes_mem (hMN h1) (hMN hc) hx
  have hrs : r ⊆ ZFSet.prod (aleph1In M.carrier) ZFSet.omega := fun z hz ↦ by
    obtain ⟨ζ, hζ, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hζ, hi⟩
  have hp := prod_mem h1 hω
  obtain ⟨β, hβ, h⟩ := exists_stage_of_subset (hAll.aleph2CC hCH) hG hp
    (hasInjectionIn_trans hp (prod_mem h1 h1) h1
      (hasInjectionIn_of_subset hp fun z hz ↦ by
        obtain ⟨ζ, hζ, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hζ, omega_subset_aleph1In hi⟩)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    hrN hrs
  have hrβ : r ∈ (stage hG hβ).carrier := h β hβ fun _ h ↦ h
  have hβN := stage_subset hG hβ
  have heβ : aleph1In (stage hG hβ).carrier = aleph1In M.carrier :=
    iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) (generic_upTo hG hβ)
  obtain ⟨A, hA, hAW, w, hw, hwf, hwA, hcatch⟩ := exists_avoiding_pair
    (ProperIteration.csIter_ch S hCH hAll hβ (generic_upTo hG hβ)) hrβ
  rw [heβ] at hAW hwf hcatch
  have h1β : aleph1In M.carrier ∈ (stage hG hβ).carrier := ground_stage hG hβ h1
  rw [he] at hxi
  have hne : IndexedRows.NonemptyRows ZFSet.omega (aleph1In M.carrier)
      (rowsAlong (aleph1In M.carrier) r w) := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨ζ, hζ, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hζ, hi⟩
    · obtain ⟨a, haw, -⟩ := hwf.2 ξ hξ
      have ha := (ZFSet.pair_mem_prod.mp (hwf.1 haw)).2
      obtain ⟨y, hy, -⟩ := hxi.1.2 a ha
      obtain ⟨i, hi, -⟩ := hci.1.2 ∅ empty_mem_rndBinSeqs
      have hiω := (ZFSet.pair_mem_prod.mp (hci.1.1 hi)).2
      exact ⟨i, hiω, mem_rowsAlong.mpr ⟨hξ, hiω, a, ha, haw, mem_segmentCodes.mpr
        ⟨ha, hiω, y, hy, ∅, empty_mem_rndBinSeqs, hi, ZFSet.empty_subset _⟩⟩⟩
  have hfin := IndexedRows.CatchesRows.preserved hAll.proper isLimitOrdinal_aleph2In.2.2 hrow
    (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hβ)
    h1 hG (rowsAlong_mem h1β hrβ hw) hne (rowsIn_mem hrβ hA) hcatch
  rw [← he] at hxi hAW hwf
  refine not_isQSetIn_of_catches (F := rowsIn (stage hG hβ).carrier r A) (hMN hc) hci hx hxi
    (hβN hA) hAW hwf hwA (fun b hb ↦ ?_) ?_ hQ
  · rw [he]
    exact (ZFSet.mem_sep.mp hb).2
  · rw [he]
    exact hfin

end TopologyByExample.Forcing.FarRelationRows
