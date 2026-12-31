/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.StageFilters
public import TopologyByExample.Forcing.LabelledPairs.Orders
public import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.Preservation.PropertyK

/-!
# Combining guesses for open graphs with Martin's axiom for a class of orders

Fix a ccc poset `T`. At successor stages we give priority to listed orders whose product
with `T` is ccc. At stages of uncountable cofinality we use diamond to guess the sections
of a sequence and an open graph on them. Whenever an admissible order admits a clique map
for the graph, we use such an order. The iteration preserves the chain condition of `T`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel OCAZFC MillerReflect PartitionForcing

variable {M : CTM.{u}} {B : Book M} {T : ForcingPoset M.carrier}

/-- An iteration of admissible orders, returning to all listed orders and answering
the guesses of the open graph book. -/
structure Schedule (B : Book M) (T : ForcingPoset M.carrier) : Prop where
  /-- Every order preserves the chain condition of `T`. -/
  step : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      admissible (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K)
        (ZFSet.pair T.P T.le)
  /-- Each name for an order is considered at arbitrarily late stages. -/
  late : B.SchedulesCompanions (fun N _ ↦ Responds (aleph1In M.carrier) (ZFSet.pair T.P T.le) N)
  /-- Guess an initial segment closed under the specified bounds. -/
  guess : ∀ p₁ ∈ fsDomain M.carrier (aleph2In M.carrier), ∀ τ ∈ ocaNamesSeq M.carrier,
    ∀ τB ∈ ocaNamesB M.carrier, ∀ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M.carrier P →
      (∀ x ∈ aleph2In M.carrier, ∃ y ∈ aleph2In M.carrier, x ∈ y ∧ P x y) →
      (∀ x ∈ aleph2In M.carrier, ∀ y ∈ aleph2In M.carrier, ∀ z ∈ aleph2In M.carrier,
        y ∈ z → P x y → P x z) →
      ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧
        (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α) ∧
        ∃ e ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) α e ∧
          (∀ i ∈ α, ∃ ξ ∈ aleph1In M.carrier, apply e ξ = i) ∧
          ∃ τX ∈ ocaNamesX M.carrier,
            AnswersFor admissible (ZFSet.pair T.P T.le) B hα τX τB ∧
            ∀ ξ ∈ aleph1In M.carrier, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
              apply τX (ZFSet.pair ξ k) = apply τ (ZFSet.pair (apply e ξ) k)

/-- Diamond supplies an iteration with both kinds of stages. -/
theorem exists_schedule (T : ForcingPoset M.carrier) (hGCH : GCHIn M.carrier)
    (hD : HasGuesses M.carrier) : ∃ B : Book M, Schedule B T := by
  obtain ⟨tag, ht, htf, ma, hm, hmf, oca, ho, hof, hlate, hguess⟩ := hD.books hGCH
  have hc := pair_mem T.P_mem T.le_mem
  have hex {N : Set ZFSet.{u}} [TransitiveModel N] (hs : M.carrier ⊆ N)
      (_ : aleph1In N = aleph1In M.carrier) :
      ∃ R ∈ N, admissible N (aleph1In M.carrier) R (ZFSet.pair T.P T.le) := by
    have hO := hs aleph1In_mem
    exact ⟨_, prod_mem hO hO, admissible_full (omega_subset_aleph1In ZFSet.omega_zero)⟩
  obtain ⟨B, h0, h1⟩ := exists_answering_book_for M admissible_def hc (fun h ↦ h.1)
    hex (followable_responds hc) ht htf hm hmf ho hof
  refine ⟨B, fun α hα K hK ↦ ?_, fun F hF γ hγ ↦ ?_, fun p hp τ hτ τB hB P hP hPc hPm ↦ ?_⟩
  · rcases mem_zfNat_two.mp (apply_mem_codomain htf hα) with h | h
    · exact (h0 α hα h K hK).1
    · obtain ⟨p, _, z, hz, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hof hα)
      obtain ⟨τX, _, τB, _, rfl⟩ := ZFSet.mem_prod.mp hz
      exact (h1 α hα h p τX τB he K hK).admissible
  · obtain ⟨α, hα, hγα, htα, he⟩ := hlate F hF γ hγ
    exact ⟨α, hα, hγα, he ▸ h0 α hα htα⟩
  · obtain ⟨α, hα, hb, hcl, htα, e, he, hef, hes, τX, hX, heq, hx⟩ :=
      hguess p hp τ hτ τB hB P hP hPc hPm
    exact ⟨α, hα, hb, hcl, e, he, hef, hes, τX, hX, h1 _ hα htα _ _ _ heq, hx⟩

theorem Schedule.good (h : Schedule B T) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
    B.Good α :=
  (B.good_iff hα).mpr fun K hK ↦ isCccOrder_of_admissible (h.step α hα K hK)
    (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK)

/-- The product of every initial segment with the prescribed poset is ccc. -/
theorem Schedule.prod (h : Schedule B T) (hT : HasCCC M.carrier T) {α : ZFSet.{u}}
    (hα : B.Index α) : HasCCC M.carrier (prodPoset (B.poset hα) T) := by
  refine CoherentTree.prod_hasCCC_of_step (fsFrame M.carrier) B.mem B.func
    (T := fun _ : Unit ↦ T) (fun _ ↦ hT) ?_ α hα ()
  intro β hβ hp K hK Q hq hl _
  have ht := lift_hasCCC_of_prod (hasCCC_of_prod (hp ())) (hp ()) hK
  change Q.P = aleph1In M.carrier at hq
  change Q.le = B.rel hβ K at hl
  refine prod_hasCCC_of_admissible ht (hq.trans
    (ccc_aleph1In_eq M _ (hasCCC_of_prod (hp ())) hK).symm) ?_
  rw [hq, hl]
  exact h.step β hβ K hK

end TopologyByExample.Forcing.LabelledPairs
