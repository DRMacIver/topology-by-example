/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerPoints.Iterand
public import TopologyByExample.Forcing.TowerPoints.Generic
public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.Model.Elements

/-!
# Killing towers by bookkeeping

Code a putative tower in the last model by the set of pairs consisting
of an index and one of the numbers in the indexed set. This set is
read by a small table from the generic filter at each sufficiently late
stage. At one such stage the bookkeeping function supplies the table to
the promise poset, adding a pseudointersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerPoints

open TransitiveModel ProperIteration BoundedQSet PartitionForcing StageReflect

variable {M : CTM.{u}} {b : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- A small task reading all the sets in a putative tower. -/
theorem exists_code (hcc : HasAleph2CC M.carrier (full S))
    (hPs : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    {T : ZFSet.{u}} (hT : T ∈ (finalModel hG).carrier)
    (ht : IsTowerIn (finalModel hG).carrier (aleph1In M.carrier) T) :
    ∃ c ∈ PartitionForcing.Small M.carrier, ∅ ∈ c ∧ tag ∉ c ∧
      ∃ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β →
        ∀ i ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
          InSection c (genericSet (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ))
            (upTo (S := S) β G)) n i ↔ n ∈ apply T i := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hr := ran_mem hT
  let X := ZFSet.pairSep (fun i n ↦ ∃ A ∈ ran T, ZFSet.pair i A ∈ T ∧ n ∈ A)
    (aleph1In M.carrier) ZFSet.omega
  have hX : X ∈ (finalModel hG).carrier := pairSep_mem (by zfdef) (ground_subset hG h1) omega_mem
  have hi := hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In
    h1 hw (hasInjectionIn_refl h1) (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  have hs := aleph1In_mem_heredCardLtIn (aleph2In_mem (M := M.carrier)) isCardinalIn_aleph2In
    aleph1In_mem_aleph2In
  obtain ⟨E, hE, ⟨-, hEt⟩, α, hα, he⟩ := exists_smallName_of_small hcc hPs hG (prod_mem h1 hw)
    (fun z hz ↦ by
      obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
      exact small_pair (small_trans hs hi) (small_trans omega_small hn)) hi hX
  refine ⟨insert ∅ E, small_insert small_empty hE, ZFSet.mem_insert _ _,
    fun h ↦ (ZFSet.mem_insert_iff.mp h).elim tag_ne_empty hEt, α, hα,
    fun β hβ hαβ i hi n hn ↦ ?_⟩
  have hK := generic_upTo hG hβ
  have h := he β hβ hαβ (ZFSet.pair i n) (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)
  refine Iff.trans (Iff.trans ?_ h.symm) ?_
  · exact exists_congr fun p ↦ and_congr (mem_genericSet hK.subset)
      (ZFSet.mem_insert_iff.trans (or_iff_right (pair_ne_empty _ _)))
  have hp := pair_apply_mem (isFunction_of_isFunc ht.2.1) ((dom_eq_of_isFunc ht.2.1).symm ▸ hi)
  refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨hi, hn, _, mem_ran.mpr ⟨i, hp⟩, hp, h⟩⟩
  rintro ⟨-, -, A, -, hA, ha⟩
  exact apply_eq_of_mem (isFunction_of_isFunc ht.2.1) hA ▸ ha

/-- At every sufficiently late occurrence of the task the generic filter rules out the tower. -/
theorem not_tower_final (hb : b ∈ M.carrier) (hbk : IsBookkeeping M b)
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hPs : (full S).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ∀ β ∈ tasks M b, SameStage S (schedule hb) β)
    (hG : IsGeneric (full S) G) : ¬ TowerNumberEqAleph1In (finalModel hG).carrier := by
  have ht : TasksOccur (described M.carrier) hb S (∅ ∈ ·) := by
    intro x hx h0 hn α hα
    obtain ⟨β, hβ, hαβ, hbβ⟩ := hbk.2 x hx α hα
    have hs := hst β ((mem_tasks (isFunction_of_isFunc hbk.1) hβ hbβ).mpr
      ⟨fun h ↦ ZFSet.notMem_empty _ (h ▸ h0), hn⟩)
    refine ⟨β, hβ, hαβ, hbβ, fun K hK ↦ ?_⟩
    rw [(described M.carrier).eval_of_sameStage hb hs hβ hK]
    exact fun H hH ↦ ⟨H, hH, fun _ h ↦ h⟩
  rintro ⟨T, hT, htow⟩
  rw [iter_aleph1 hAll.proper _ hG] at htow
  obtain ⟨c, hc, h0, hn, α, hα, he⟩ := exists_code (hAll.aleph2CC hCH) hPs hG hT htow
  obtain ⟨β, hβ, hαβ, hbβ, htask⟩ := ht c hc h0 hn α hα
  obtain rfl := entry_eq (isFunction_of_isFunc hbk.1) hbβ
  have hK := generic_upTo hG hβ
  have hN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  obtain ⟨H', hH', hsub'⟩ := htask _ hK H hH
  exact not_tower (hN aleph1In_mem) (hN (entry_mem hb (trans aleph2In_mem hβ)))
    (genericSet_mem_genericExtension _ hK.toIsFilter) hH' (stage_subset hG hβ)
    (hsub (hsub' (genericSet_mem_genericExtension _ hH'.toIsFilter)))
    ⟨_, omega_subset_aleph1In ZFSet.omega_zero⟩ (he β hβ hαβ) htow

end TopologyByExample.Forcing.TowerPoints
