/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.AddOmegaOne.Bounds
public import TopologyByExample.OpenProblems.Resolved.TightModel.LabelGraph
public import TopologyByExample.OpenProblems.Resolved.TightModel.SmallPool
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.Cardinals.SmallSubsets

/-!
# Counting countable support iterations with small name pools

The pools may use arbitrary names. Counting the graph of a
condition by its countable domain reduces the bound to a union
of the earlier pools. We also count names for subsets of ω₁
in each intermediate extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


variable {α γ : ZFSet.{u}} (S : CSIterSpec M κ)

/-- The pair consisting of a prefix order and its carrier has a definable graph. -/
theorem prefix_def : Definable3 M.carrier fun γ C L ↦
    C = csIterP M S γ ∧ L = csIterLe M S γ := by
  have hd := wfRec_definable (fun _ hx _ hr ↦ csIterStep_mem S hx hr) (definable3_csIterStep S)
  have hh : Definable3 M.carrier fun γ C L ↦ ZFSet.pair C L = wfRec (csIterStep M S) γ := by
    zfdef [hd]
  exact hh.of_iff fun _ _ ↦ by beta_reduce; rw [wfRec_csIterStep, ZFSet.pair_inj]

/-- The actual name pool at stage γ. -/
abbrev reservoir (γ : ZFSet.{u}) := S.stageB γ (csIterP M S γ) (csIterLe M S γ)

/-- All actual pools are internal. -/
theorem reservoir_mem (h : γ ∈ M.carrier) : reservoir S γ ∈ M.carrier :=
  S.stageB_mem _ _ _ h (csIterP_mem S h) (csIterLe_mem S h)

/-- Definability of the actual pools. -/
theorem reservoir_def : Definable2 M.carrier fun γ B ↦ B = reservoir S γ := by
  have hd : DefinablePred M.carrier fun ρ ↦ ρ 3 = S.stageB (ρ 2) (ρ 1) (ρ 0) :=
    S.stageB_def.reindex fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 3
  have hh : Definable2 M.carrier fun γ B ↦ ∃ C ∈ M.carrier, ∃ L ∈ M.carrier,
      (C = csIterP M S γ ∧ L = csIterLe M S γ) ∧ B = S.stageB γ C L := by
    zfdef [prefix_def S, hd]
  refine hh.of_iff fun _ h ↦ ⟨?_, fun he ↦ ?_⟩
  · rintro ⟨_, _, _, _, ⟨rfl, rfl⟩, hb⟩
    exact hb
  exact ⟨_, csIterP_mem S (h 0), _, csIterLe_mem S (h 0), ⟨rfl, rfl⟩, he⟩

/-- A bound for the order at a stage from bounds on all earlier pools. -/
theorem prefix_size (hc : GCHIn M.carrier) (ha : α ∈ M.carrier)
    (hs : α ⊆ aleph2In M.carrier)
    (hb : ∀ γ ∈ α, HasInjectionIn M.carrier (reservoir S γ) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier (csIterP M S α) (aleph2In M.carrier) := by
  have h₂ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hα := hasInjectionIn_of_subset ha hs
  obtain ⟨F, hf, hfn, hfd, hv⟩ := mkFuncIn_mem ha
    (fun _ h ↦ reservoir_mem S (trans ha h)) (reservoir_def S)
  have hu := sUnion_mem (ran_mem hf)
  have hh := hasInjectionIn_sUnion_of_indexed_card h₂ isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) ha hα hf hfn hfd fun i hi ↦ by rw [hv i hi]; exact hb _ hi
  have hz := prod_mem ha hu
  refine hasInjectionIn_aleph2_of_small_subsets_of_gch hc (csIterP_mem S ha) hz
    (hasInjectionIn_prod_of_bounds h₂ isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
      ha hu hα hh) ?_ ?_
  · intro p hp
    obtain ⟨hm, hn, hd, _, he⟩ := (mem_csIterP_raw S ha).mp hp
    refine (mem_powersetIn hz).mpr ⟨hm, fun z hz ↦ ?_⟩
    obtain ⟨i, t, rfl⟩ := hn.1 _ hz
    have hi := mem_dom.mpr ⟨_, hz⟩
    have hj := hd hi
    have ht := (he i hi).1
    rw [apply_eq_of_mem hn hz] at ht
    exact ZFSet.pair_mem_prod.mpr ⟨hj, ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr
      ⟨i, pair_apply_mem hfn (hfd.symm ▸ hj)⟩, (hv i hj).symm ▸ ht⟩⟩
  intro p hp
  obtain ⟨hm, hn, _, he, _⟩ := (mem_csIterP_raw S ha).mp hp
  exact hasInjectionIn_trans hm (dom_mem hm) aleph1In_mem (graph_size hm hn)
    (hasInjectionIn_trans (dom_mem hm) omega_mem aleph1In_mem he
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))

/-- The induction for the full iteration assumes only a bound on
the pool when the prefix already has the desired size. -/
theorem iteration_size (I : CSIterSpec M (aleph2In M.carrier)) (hc : GCHIn M.carrier)
    (hb : ∀ γ ∈ aleph2In M.carrier, HasInjectionIn M.carrier (csIterP M I γ)
      (aleph2In M.carrier) → HasInjectionIn M.carrier (reservoir I γ) (aleph2In M.carrier))
    (ha : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier (csIterP M I α) (aleph2In M.carrier) := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    have hs := csIter_subset_kappa I ha
    exact prefix_size I hc (csIter_mem_M I ha) hs fun γ h ↦ hb γ (hs h)
      (ih γ h (ZFSet.mem_insert_of_mem _ (hs h)))

/-- Count names for subsets of the ground ω₁ after a small forcing. -/
theorem power_bound (hc : GCHIn M.carrier) (hcc : HasAleph2CC M.carrier P)
    (hp : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) (hg : IsGeneric P G) :
    HasInjectionIn (M.extend _ hg).carrier
      (powersetIn (M.extend _ hg).carrier (aleph1In M.carrier)) (aleph2In M.carrier) := by
  have h₁ : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h₂ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨hr, hw⟩ := isRegularCardinalIn_cardSuccIn h₁ isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)
  have ha := hasInjectionIn_antichains_of_aleph2CC hc h₂ hr hw aleph1In_mem_aleph2In P hcc hp
  have hn := hasInjectionIn_funsIn_of_gch_regular hc h₂ hr hw aleph1In_mem_aleph2In
    (antichainsIn_mem P) ha
  have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  exact hasInjectionIn_trans (powersetIn_mem (hs h₁)) (hs (funsIn_mem h₁ (antichainsIn_mem P)))
    (hs h₂) (ccc_powersetIn_injects_funsIn_antichains M P hg h₁) (hn.in_larger_model hs)

end TopologyByExample.Forcing.TightIteration
