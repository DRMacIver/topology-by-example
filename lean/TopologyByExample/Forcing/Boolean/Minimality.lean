/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Names.Valuation
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading names in a transitive model containing the filter

A single well-founded recursion collects the values of all subnames.
The same calculation supplies the graph on any given set of names,
definability of evaluation, and minimality of the generic extension.
The filter need not be generic for the recursion itself.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

private def valRecStep (GSet x r : ZFSet.{u}) : ZFSet.{u} :=
  let prev := ZFSet.sUnion (ran r)
  let valx := ZFSet.sep
    (fun v ↦ ∃ σ ∈ dom prev, ∃ p ∈ GSet, ZFSet.pair σ p ∈ x ∧ ZFSet.pair σ v ∈ prev)
    (ran prev)
  insert (ZFSet.pair x valx) prev

private theorem valRecStep_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {GSet x r : ZFSet.{u}} (hGN : GSet ∈ N) (hxN : x ∈ N) (hrN : r ∈ N) :
    valRecStep GSet x r ∈ N := by
  have hp := sUnion_mem (ran_mem hrN)
  exact insert_mem (pair_mem hxN (sep_mem_of_definable (by zfdef) (ran_mem hp))) hp

private theorem definable3_valRecStep {N : Set ZFSet.{u}} [TransitiveModel N]
    {GSet : ZFSet.{u}} (hGN : GSet ∈ N) :
    Definable3 N (fun x r y ↦ y = valRecStep GSet x r) := by
  unfold valRecStep
  dsimp only
  zfdef

private theorem wfRec_valRecStep_spec {G : Set ZFSet.{u}} {GSet : ZFSet.{u}}
    (hGSet : ∀ p, p ∈ GSet ↔ p ∈ G) (x : ZFSet.{u}) :
    ZFSet.pair x (val G x) ∈ wfRec (valRecStep GSet) x ∧
    (∀ y ∈ x, wfRec (valRecStep GSet) y ⊆ wfRec (valRecStep GSet) x) ∧
    (∀ pr ∈ wfRec (valRecStep GSet) x, ∃ u, pr = ZFSet.pair u (val G u)) := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    rw [wfRec_eq]
    dsimp only [valRecStep]
    set prev := ZFSet.sUnion (ran (wfRecGraph (valRecStep GSet) x))
    have hPrevSub : ∀ y ∈ x, wfRec (valRecStep GSet) y ⊆ prev := fun y hy z hz ↦
      ZFSet.mem_sUnion.mpr ⟨wfRec (valRecStep GSet) y,
        mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hy, rfl⟩⟩, hz⟩
    have hPrevPairs : ∀ pr ∈ prev, ∃ u, pr = ZFSet.pair u (val G u) := fun pr hpr ↦ by
      obtain ⟨S, hSran, hprS⟩ := ZFSet.mem_sUnion.mp hpr
      obtain ⟨y, hy⟩ := mem_ran.mp hSran
      obtain ⟨y', hy'x, hEq⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (ih y.rank (hr ▸ ZFSet.rank_lt_of_mem hy'x) y rfl).2.2 pr hprS
    have hValEq : ZFSet.sep
        (fun v ↦ ∃ σ ∈ dom prev, ∃ p ∈ GSet, ZFSet.pair σ p ∈ x ∧ ZFSet.pair σ v ∈ prev)
        (ran prev) = val G x := by
      ext v
      rw [ZFSet.mem_sep, mem_val]
      constructor
      · rintro ⟨_, σ, _, p, hpG, hσpx, hσv⟩
        obtain ⟨u, hu⟩ := hPrevPairs _ hσv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu
        exact ⟨σ, p, hσpx, (hGSet p).mp hpG, rfl⟩
      · rintro ⟨σ, p, hσpx, hpG, rfl⟩
        have hltPair : (ZFSet.pair σ p).rank < α := hr ▸ ZFSet.rank_lt_of_mem hσpx
        have hltSing : ({σ} : ZFSet.{u}).rank < α :=
          (ZFSet.rank_lt_of_mem (ZFSet.mem_pair.mpr (Or.inl rfl))).trans hltPair
        have hltσ : σ.rank < α :=
          (ZFSet.rank_lt_of_mem (ZFSet.mem_singleton.mpr rfl)).trans hltSing
        have h1 : ZFSet.pair σ (val G σ) ∈ wfRec (valRecStep GSet) σ := (ih σ.rank hltσ σ rfl).1
        have h2 : ZFSet.pair σ (val G σ) ∈ wfRec (valRecStep GSet) ({σ} : ZFSet.{u}) :=
          (ih ({σ} : ZFSet.{u}).rank hltSing {σ} rfl).2.1 σ (ZFSet.mem_singleton.mpr rfl) h1
        have h3 : ZFSet.pair σ (val G σ) ∈ wfRec (valRecStep GSet) (ZFSet.pair σ p) :=
          (ih (ZFSet.pair σ p).rank hltPair (ZFSet.pair σ p) rfl).2.1 {σ}
            (ZFSet.mem_pair.mpr (Or.inl rfl)) h2
        have hσPair : ZFSet.pair σ (val G σ) ∈ prev := hPrevSub _ hσpx h3
        exact ⟨mem_ran.mpr ⟨σ, hσPair⟩, σ, mem_dom.mpr ⟨val G σ, hσPair⟩,
          p, (hGSet p).mpr hpG, hσpx, hσPair⟩
    rw [hValEq]
    refine ⟨ZFSet.mem_insert _ _, fun y hy z hz ↦
      ZFSet.mem_insert_of_mem _ (hPrevSub y hy hz), fun pr hpr ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hpr with rfl | hprPrev
    · exact ⟨x, rfl⟩
    · exact hPrevPairs pr hprPrev

/-- **Minimality of generic extensions:** if `N` is a transitive model containing a set `GSet`
representing `G` and containing `τ`, then `val G τ ∈ N`. -/
theorem val_mem_of_transitiveModel {N : Set ZFSet.{u}} [TransitiveModel N]
    {G : Set ZFSet.{u}} {GSet τ : ZFSet.{u}}
    (hGN : GSet ∈ N) (hGSet : ∀ p, p ∈ GSet ↔ p ∈ G) (hτN : τ ∈ N) :
    val G τ ∈ N := by
  have hFM : wfRec (valRecStep GSet) τ ∈ N :=
    wfRec_mem (fun _ hx _ hr ↦ valRecStep_mem hGN hx hr) (definable3_valRecStep hGN) hτN
  exact trans (ran_mem hFM) (mem_ran.mpr ⟨_, (wfRec_valRecStep_spec hGSet τ).1⟩)

/-- If `M ⊆ N` and `genericSet poset G ∈ N`, then `genericExtension M poset.P G ⊆ N`. -/
theorem genericExtension_subset_of_mem {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hGSub : G ⊆ poset.P)
    (hSub : M ⊆ N) (hGN : genericSet poset G ∈ N) :
    genericExtension M poset.P G ⊆ N := by
  rintro x ⟨τ, hτM, _, rfl⟩
  exact val_mem_of_transitiveModel hGN (fun p ↦ mem_genericSet hGSub) (hSub hτM)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}} {g : ZFSet.{u}}

/-- Evaluation itself is definable once the model contains the filter. -/
theorem def_val (hg : g ∈ M) (he : ∀ p, p ∈ g ↔ p ∈ G) :
    Definable2 M fun y x ↦ y = val G x := by
  have hm : ∀ x ∈ M, wfRec (valRecStep g) x ∈ M := fun _ hx ↦ wfRec_mem
    (fun _ ha _ hr ↦ valRecStep_mem hg ha hr) (definable3_valRecStep hg) hx
  have hd := wfRec_definable (fun _ ha _ hr ↦ valRecStep_mem hg ha hr)
    (definable3_valRecStep hg)
  have hb : Definable2 M fun y x ↦ ∃ A ∈ M, A = wfRec (valRecStep g) x ∧
      ZFSet.pair x y ∈ A := by zfdef [hd]
  refine hb.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, hm _ (hρ 1), rfl, h.symm ▸
    (wfRec_valRecStep_spec he _).1⟩⟩
  rintro ⟨_, -, rfl, hp⟩
  obtain ⟨x, hx⟩ := (wfRec_valRecStep_spec he _).2.2 _ hp
  obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp hx
  exact hy

/-- The closure hypothesis needed by `zfdef` together with `def_val`. -/
theorem val_mem (hg : g ∈ M) (he : ∀ p, p ∈ g ↔ p ∈ G) :
    ∀ τ ∈ M, val G τ ∈ M := fun _ ht ↦ val_mem_of_transitiveModel hg he ht

/-- Given an internal parameter representing a filter, the evaluations
of all names in a prescribed set can be read from one internal graph. -/
theorem CSIter.valuation_graph {G : Set ZFSet.{u}} {g B : ZFSet.{u}} (hg : g ∈ M)
    (he : ∀ p, p ∈ g ↔ p ∈ G) (hB : B ∈ M) :
    ∃ E ∈ M, ∀ τ ∈ B, ∀ y, ZFSet.pair τ y ∈ E ↔ y = val G τ := by
  have hm : wfRec (valRecStep g) B ∈ M :=
    wfRec_mem (fun _ hx _ hr ↦ valRecStep_mem hg hx hr) (definable3_valRecStep hg) hB
  obtain ⟨-, hs, hp⟩ := wfRec_valRecStep_spec he B
  refine ⟨_, hm, fun τ hτ y ↦ ⟨fun h ↦ ?_, fun hy ↦ ?_⟩⟩
  · obtain ⟨σ, heq⟩ := hp _ h
    obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp heq
    exact hy
  subst y
  exact hs τ hτ (wfRec_valRecStep_spec he τ).1

end TopologyByExample.Forcing
