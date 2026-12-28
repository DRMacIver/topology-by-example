/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinPoints.Iterand
public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Model.Sections

/-!
# Reading orders and dense sets at a common stage

Both relations on the ground first uncountable ordinal are read
from small names. It suffices to schedule the order. All the dense
sets are present at each sufficiently late occurrence of its name.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MartinPoints

open TransitiveModel ProperIteration BoundedQSet PartitionForcing StageReflect


variable {M : CTM.{u}} {b : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- Read a binary relation on the first uncountable ordinal from a small name. -/
theorem exists_code (hcc : HasAleph2CC M.carrier (full S))
    (hPs : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    {R : ZFSet.{u}} (hR : R ∈ (finalModel hG).carrier)
    (hr : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ c ∈ PartitionForcing.Small M.carrier, ∅ ∈ c ∧ tag ∉ c ∧
      ∃ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β →
        read (aleph1In M.carrier) c (genericSet (csIterPoset M S
          (ZFSet.mem_insert_of_mem _ hβ)) (upTo (S := S) β G)) = R := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hi := hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In
    h1 h1 (hasInjectionIn_refl h1) (hasInjectionIn_refl h1)
  have hs := aleph1In_mem_heredCardLtIn (aleph2In_mem (M := M.carrier)) isCardinalIn_aleph2In
    aleph1In_mem_aleph2In
  obtain ⟨E, hE, ⟨-, hEt⟩, α, hα, he⟩ := exists_smallName_of_small hcc hPs hG (prod_mem h1 h1)
    (fun z hz ↦ by
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
      exact small_pair (small_trans hs hi) (small_trans hs hj)) hi hR
  refine ⟨insert ∅ E, small_insert small_empty hE, ZFSet.mem_insert _ _,
    fun h ↦ (ZFSet.mem_insert_iff.mp h).elim tag_ne_empty hEt, α, hα,
    fun β hβ hαβ ↦ ZFSet.ext fun z ↦ ZFSet.mem_sep.trans ?_⟩
  have hK := generic_upTo hG hβ
  rw [and_congr_right (fun hz ↦ Iff.trans (exists_congr fun p ↦
    and_congr (mem_genericSet hK.subset)
      (ZFSet.mem_insert_iff.trans (or_iff_right (pair_ne_empty _ _)))) (he β hβ hαβ z hz).symm)]
  exact and_iff_right_of_imp (fun h ↦ hr h)

/-- The step generic gives a directed set meeting every named dense section. -/
theorem step_filter {N V : Set ZFSet.{u}} [TransitiveModel N]
    {W c g R E : ZFSet.{u}} (hw : W ∈ N) (h0 : ∅ ∈ W) (hc : c ∈ N) (hg : g ∈ N)
    {H : Set ZFSet.{u}} (hH : IsGeneric (MartinPoints.poset hw h0 hc hg) H)
    (hHv : genericSet (MartinPoints.poset hw h0 hc hg) H ∈ V)
    (hr : read W c g = R) (hb : BoundedPreorder N W R) (he : E ∈ N)
    (hd : ∀ γ ∈ W, ∀ ξ ∈ W, ∃ η ∈ W, ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ R) :
    ∃ F ∈ V, F ⊆ W ∧ ∅ ∈ F ∧
      (∀ ξ ∈ F, ∀ η ∈ F, ∃ ζ ∈ F, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) ∧
      ∀ γ ∈ W, ∃ η ∈ F, ZFSet.pair γ η ∈ E := by
  have hr' : chooseOrder N W c g = R := by rw [chooseOrder, hr, ite_eq_left hb]
  refine ⟨_, hHv, fun _ h ↦ hH.subset ((mem_genericSet hH.subset).mp h),
    (mem_genericSet hH.subset).mpr hH.one_mem, ?_, ?_⟩
  · intro ξ hξ η hη
    obtain ⟨ζ, hζ, h1, h2⟩ := hH.directed ((mem_genericSet hH.subset).mp hξ)
      ((mem_genericSet hH.subset).mp hη)
    rw [← hr']
    exact ⟨ζ, (mem_genericSet hH.subset).mpr hζ, h1, h2⟩
  intro γ hγ
  obtain ⟨η, hη, he'⟩ := hH.meets_dense _ (sectionIn_mem he hw (trans hw hγ)) (by
    intro ξ hξ
    obtain ⟨η, hη, hE, hR⟩ := hd γ hγ ξ hξ
    rw [← hr'] at hR
    exact ⟨η, mem_sectionIn.mpr ⟨hη, hE⟩, hR⟩)
  exact ⟨η, (mem_genericSet hH.subset).mpr hη, (mem_sectionIn.mp he').2⟩

/-- At a late occurrence of the code for the order, the generic meets all the dense sets. -/
theorem exists_filter (hb : b ∈ M.carrier) (hbk : IsBookkeeping M b)
    (hcc : HasAleph2CC M.carrier (full S))
    (hPs : (full S).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ∀ β ∈ tasks M b, SameStage S (schedule hb) β)
    (hG : IsGeneric (full S) G) {R E : ZFSet.{u}}
    (hR : R ∈ (finalModel hG).carrier)
    (hrs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hE : E ∈ (finalModel hG).carrier)
    (hes : E ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hord : BoundedPreorder (finalModel hG).carrier (aleph1In M.carrier) R)
    (hd : ∀ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier,
      ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ R) :
    ∃ F ∈ (finalModel hG).carrier, F ⊆ aleph1In M.carrier ∧ ∅ ∈ F ∧
      (∀ ξ ∈ F, ∀ η ∈ F, ∃ ζ ∈ F, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) ∧
      ∀ γ ∈ aleph1In M.carrier, ∃ η ∈ F, ZFSet.pair γ η ∈ E := by
  have ht : TasksOccur (described M.carrier) hb S (∅ ∈ ·) := by
    intro x hx h0 hn α hα
    obtain ⟨β, hβ, hαβ, hbβ⟩ := hbk.2 x hx α hα
    have hs := hst β ((mem_tasks (isFunction_of_isFunc hbk.1) hβ hbβ).mpr
      ⟨fun h ↦ ZFSet.notMem_empty _ (h ▸ h0), hn⟩)
    refine ⟨β, hβ, hαβ, hbβ, fun K hK ↦ ?_⟩
    rw [(described M.carrier).eval_of_sameStage hb hs hβ hK]
    exact fun H hH ↦ ⟨H, hH, fun _ h ↦ h⟩
  obtain ⟨c, hc, h0, hn, α, hα, hr⟩ := exists_code hcc hPs hG hR hrs
  obtain ⟨d, hd', -, -, α', hα', he⟩ := exists_code hcc hPs hG hE hes
  obtain ⟨γ, hγ, h1, h2⟩ : ∃ γ ∈ aleph2In M.carrier, α ⊆ γ ∧ α' ⊆ γ := by
    rcases (isOrdinal_aleph2In.mem hα).subset_total (isOrdinal_aleph2In.mem hα') with h | h
    · exact ⟨α', hα', h, fun _ hx ↦ hx⟩
    · exact ⟨α, hα, fun _ hx ↦ hx, h⟩
  obtain ⟨β, hβ, hγβ, hbβ, htask⟩ := ht c hc h0 hn γ hγ
  obtain rfl := entry_eq (isFunction_of_isFunc hbk.1) hbβ
  have hK := generic_upTo hG hβ
  have hN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hg := genericSet_mem_genericExtension _ hK.toIsFilter
  have hEN : E ∈ (M.extend _ hK).carrier := by
    rw [← he β hβ (fun _ h ↦ hγβ (h2 h))]
    exact read_mem (hN aleph1In_mem) (hN (trans PartitionForcing.small_mem hd')) hg
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  obtain ⟨H', hH', hsub'⟩ := htask _ hK H hH
  exact step_filter (hN aleph1In_mem) (omega_subset_aleph1In ZFSet.omega_zero)
    (hN (entry_mem hb (trans aleph2In_mem hβ))) hg hH'
    (hsub (hsub' (genericSet_mem_genericExtension _ hH'.toIsFilter)))
    (hr β hβ (fun _ h ↦ hγβ (h1 h))) (hord.anti (stage_subset hG hβ)) hEN hd

end TopologyByExample.Forcing.MartinPoints
