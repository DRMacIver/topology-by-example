/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Book
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# The restricted Martin axiom in the labelled iteration

Pull the given order and its dense sets back to relations on the
first uncountable ordinal. Once both have appeared, the schedule
offers the order itself. Its preservation property holds already
at this stage, so the iteration uses it unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel CanjarIteration

variable {M : CTM.{u}} {A : ZFSet.{u}} {B : Book M}

/-- The schedule yields Martin's axiom for the orders keeping the family. -/
theorem Schedule.martin (h : Schedule M A B) {G} (hG : IsGeneric (B.poset B.index_top) G) :
    KeepingMartinAxiomIn (M.extend _ hG).carrier A := by
  intro Q hc hk hq 𝒟 h𝒟 hi hd
  let N := (M.extend _ hG).carrier
  have hw := aleph1In_mem (M := N)
  have hω := hasInjectionIn_of_subset (omega_mem (M := N)) (omega_subset_aleph1In (M := N))
  obtain ⟨π, hπ, R, hr, E, he, hf, h0, hsur, hrs, hle, hes, hde, hcov⟩ :=
    FilteredBook.exists_transfer Q hq (insert_mem Q.P_mem h𝒟) (ZFSet.mem_insert _ _)
      (hasInjectionIn_insert_of_infinite hw hω h𝒟 Q.P_mem hi) fun D hD ↦ by
        rcases ZFSet.mem_insert_iff.mp hD with rfl | hD
        · exact fun p hp ↦ ⟨p, hp, Q.le_refl _ hp⟩
        · exact hd D hD
  have hkr := keepingOrder_pullback hc hk hπ hf h0 hsur hle
  have hW := B.aleph1_stage B.index_top hG
  rw [hW] at hrs hes hf hle hde hcov hkr
  obtain ⟨α, hα, hK, -, heK, hs⟩ := h.late.exists_stage hG hr hrs he hes
  have hsub := Book.extend_mono B.index_top (B.index_lt hα)
    (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  have heq := hs.1 (hkr.anti hsub)
  exact FilteredBook.filter_of_transfer B.mem B.func hα (h.good hα) hG heq heK Q hπ hf h0
    hle hde (fun _ h ↦ hcov _ (ZFSet.mem_insert_of_mem _ h))

end TopologyByExample.Forcing.RandomFree
