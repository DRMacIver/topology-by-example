/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Classes
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.CutCountable

/-!
# Perfect normality of the compact interval of cuts

For an open set U, identify coordinates when every cut outside U agrees on
them. The two coordinates defining a nonempty basic interval inside U
belong to one class. Between these coordinates lies an entire tree cone
in the same class. Only countably many such classes occur. Choose countable coinitial
and cofinal subsets in them to cover U by countably many clopen intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L X T a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

/-- The coordinates on opposite sides of a cut occur in increasing order. -/
theorem CutSystem.between (s : CutSystem M L X T a b r) {d i j : ZFSet.{0}}
    (hd : d ∈ X) (hi : i ∈ d) (hj : j ∈ L) (hjn : j ∉ d) : r i j := by
  obtain ⟨_, hs, _, _, hc⟩ := (s.cut d).mp hd
  exact (s.total i (hs hi) j hj (fun h ↦ hjn (h ▸ hi))).resolve_right
    (fun h ↦ hjn (hc j hj i hi h))

/-- All closed sets of the cut space are Gδ in the model. -/
theorem CutSystem.gdelta (s : CutSystem M L X T a b r) (hs : IsBinarySouslinTreeIn M L)
    (inside : ∀ i ∈ L, ∀ j ∈ L, r i j → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r i u ∧ r u j) :
    ClosedGdeltaIn M X T := by
  intro U hu
  let Q (i j : ZFSet.{0}) : Prop := ∀ d ∈ X, d ∉ U → (i ∈ d ↔ j ∈ d)
  have hq : Definable2 M Q := DefinablePred.ball_const trans s.hx
    ((DefinablePred.mem_const (trans s.ht hu) 0).not.imp
      ((DefinablePred.mem nonempty 1 0).iff (DefinablePred.mem nonempty 2 0)))
  have heq : Equivalence Q :=
    ⟨fun _ _ _ _ ↦ Iff.rfl, fun h _ hd hn ↦ (h _ hd hn).symm,
      fun h h' _ hd hn ↦ (h _ hd hn).trans (h' _ hd hn)⟩
  obtain ⟨B, hb, _, hbc, hrep⟩ := cone_representatives s.hl hs hq heq
  obtain ⟨D, hd, hdl, hdc, hright⟩ :=
    cofinal_classes s.hl hs s.hr s.irr s.tr inside hq hb hbc
  have hrev : Definable2 M (fun i j ↦ r j i) :=
    DefinablePred.reindex s.hr (fun | 0 => 1 | _ => 0)
  obtain ⟨C, hc, hcl, hcc, hleft⟩ := cofinal_classes s.hl hs hrev s.irr
    (fun i hi j hj k hk hji hkj ↦ s.tr k hk j hj i hi hkj hji)
    (fun i hi j hj hji ↦ by
      obtain ⟨t, ht, hcone⟩ := inside j hj i hi hji
      exact ⟨t, ht, fun u hU htu ↦ (hcone u hU htu).symm⟩) hq hb hbc
  have hsub : C ∪ D ⊆ L := fun _ h ↦ (ZFSet.mem_union.mp h).elim
    (fun h ↦ hcl h) (fun h ↦ hdl h)
  apply s.gdelta_of_countable hu (union_mem hc hd) hsub (isCountableIn_union hc hd hcc hdc)
  intro d hdu
  have hdx := s.top.2.1 U hu hdu
  obtain ⟨i, hi, j, hj, hjn, hbasic⟩ := s.basic U hu d hdu
  have hil := ((s.cut d).mp hdx).2.1 hi
  have hij : Q i j := by
    intro e he hn
    exact ⟨fun hie ↦ of_not_not fun hn' ↦ hn (hbasic e he hie hn'),
      fun hje ↦ ((s.cut e).mp he).2.2.2.2 i hil j hje (s.between hdx hi hj hjn)⟩
  obtain ⟨t, ht, hcone⟩ := inside i hil j hj (s.between hdx hi hj hjn)
  have hsame : ∀ u ∈ L, t ⊆ u → Q i u := by
    intro u hul htu e he hn
    have hcut := ((s.cut e).mp he).2.2.2.2
    obtain ⟨hiu, huj⟩ := hcone u hul htu
    exact ⟨fun hie ↦ hcut u hul j ((hij e he hn).mp hie) huj, fun hue ↦ hcut i hil u hue hiu⟩
  have hit := hsame t ht (fun _ h ↦ h)
  obtain ⟨z, hz, htz⟩ := hrep t ht (fun u hu' htu ↦ heq.trans (heq.symm hit) (hsame u hu' htu))
  have hzi := heq.symm (heq.trans hit htz)
  obtain ⟨m, hm, hzm, him⟩ := hleft z hz i hil hzi
  obtain ⟨n, hn, hzn, hnj⟩ := hright z hz j hj (heq.trans hzi hij)
  refine ⟨m, ZFSet.mem_union.mpr (Or.inl hm), n, ZFSet.mem_union.mpr (Or.inr hn),
    of_not_not (fun h ↦ him (s.between hdx hi (hcl hm) h)),
    fun h ↦ hnj (s.between hdx h hj hjn), ?_⟩
  intro e he hme hne
  by_contra hn'
  exact hne ((heq.trans (heq.symm hzm) hzn e he hn').mp hme)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
