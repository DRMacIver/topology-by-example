/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Petal
public import TopologyByExample.Forcing.DowCompacta.Continuity

/-!
# A countable set meeting the petals of an antichain

Fix a common family of positive tags. If the petals escape finite unions
of rows, retain a countable sample with the same property. Any condition
outside this sample has to meet some row indexed by the sample, since the
sample has a member missing all rows of that condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H A C R p a : ZFSet.{u}}

private def Names (d R a p : ZFSet.{u}) : Prop :=
  a ⊆ d ∧ ∀ x ∈ d, x ∈ a ↔ ∃ y ∈ d, ∃ n ∈ ZFSet.omega,
    ZFSet.pair x n ∉ R ∧ mark x y n ∈ p

private theorem names_iff : Names d R a p ↔ a = petal d R p := by
  constructor
  · rintro ⟨hs, h⟩
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hs hx, (h _ (hs hx)).mp hx⟩,
      fun hx ↦ (h _ (ZFSet.mem_sep.mp hx).1).mpr (ZFSet.mem_sep.mp hx).2⟩
  rintro rfl
  exact ⟨ZFSet.sep_subset, fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩

private theorem rows_of_sample (hd : d ∈ V) (hH : H ∈ V) (hR : Rows V d H)
    (hC : C ∈ V) (hc : IsCountableIn V C) (hs : C ⊆ (colourOrder hd hH).P) :
    ∃ X ∈ V, X ⊆ d ∧ IsCountableIn V X ∧ ∀ p ∈ C, ∀ t ∈ d, Hit H (indices d p) t → t ∈ X := by
  let I (p y : ZFSet.{u}) := ∃ x ∈ d, ∃ n ∈ ZFSet.omega, mark x y n ∈ p
  let Y := ZFSet.sep (fun y ↦ ∃ p ∈ C, I p y) d
  have hi : Definable2 V I := by unfold I mark; zfdef
  have hy : Y ∈ V := sep_mem_of_definable (by zfdef [hi]) hd
  have hcnt : IsCountableIn V Y := by
    refine isCountableIn_biUnion hC hd hc hi fun p hp ↦ ?_
    have hf := finite_of_mem_finSubsetsIn (triples_mem hd) ((mem_colour hd hH).mp (hs hp)).1
    obtain ⟨hm, -, hfin⟩ := (mem_finSubsetsIn hd).mp (indices_mem hd hf)
    exact isCountableIn_of_isFiniteIn hm hfin
  refine ⟨_, sep_mem_of_definable (by unfold Hit; zfdef) hd, ZFSet.sep_subset,
    hits_countable hd hH hy hR ZFSet.sep_subset hcnt, ?_⟩
  rintro p hp t ht ⟨y, hy, hyt⟩
  obtain ⟨hyd, hpy⟩ := ZFSet.mem_sep.mp hy
  exact ZFSet.mem_sep.mpr ⟨ht, y, ZFSet.mem_sep.mpr ⟨hyd, p, hp, hpy⟩, hyt⟩

/-- Outside a countable exceptional set of conditions, every petal meets a fixed countable set. -/
theorem countable_hits {hd : d ∈ V} {hH : H ∈ V}
    (hR : Rows V d H) (ht : Tight V d H) (hA : A ∈ V) (ha : (colourOrder hd hH).IsAntichain A)
    (hr : R ∈ V) (hfix : ∀ p ∈ A, Fixed d R p) :
    ∃ C ∈ V, IsCountableIn V C ∧ ∃ X ∈ V, X ⊆ d ∧ IsCountableIn V X ∧
      ∀ p ∈ A, p ∉ C → ∃ x ∈ X, x ∈ petal d R p := by
  let P := ZFSet.sep (fun a ↦ ∃ p ∈ A, Names d R a p) (finSubsetsIn V d)
  have hname : Definable2 V (Names d R) := by unfold Names mark; zfdef
  have hm : P ∈ V := sep_mem_of_definable (by zfdef [hname]) (finSubsetsIn_mem hd)
  have hpet : Petals d P := fun _ h ↦ (mem_finSubsetsIn_iff hd).mp (ZFSet.mem_sep.mp h).1
  have hfin (p) (hp : p ∈ A) : {t | t ∈ p}.Finite :=
    finite_of_mem_finSubsetsIn (triples_mem hd) ((mem_colour hd hH).mp (ha.1 hp)).1
  have hpetal (p) (hp : p ∈ A) : petal d R p ∈ P :=
    ZFSet.mem_sep.mpr ⟨petal_mem hd R (hfin p hp), p, hp, names_iff.mpr rfl⟩
  by_cases he : Escapes d H P
  · obtain ⟨B, hb, hs, hc, hbe⟩ := ht P hm hpet he
    obtain ⟨C, hcm, hca, hcc, hw⟩ := sample hb hc hA hname
    obtain ⟨X, hx, hxd, hxc, hcov⟩ := rows_of_sample hd hH hR hcm hcc (hca.trans ha.1)
    refine ⟨C, hcm, hcc, X, hx, hxd, hxc, fun p hp hn ↦ ?_⟩
    obtain ⟨hi, hf⟩ := (mem_finSubsetsIn_iff hd).mp (indices_mem hd (hfin p hp))
    obtain ⟨a, ham, hav⟩ := hbe _ hi hf
    obtain ⟨q, hq, heq⟩ := hw _ ham (ZFSet.mem_sep.mp (hs ham)).2
    rw [names_iff] at heq
    subst a
    by_contra! h
    refine ha.2 p hp q (hca hq) (fun e ↦ hn (e ▸ hq)) (compat_of_avoids
      (ha.1 hp) (ha.1 (hca hq)) (hfix p hp) (hfix q (hca hq)) ?_ hav)
    exact fun t ht hh ↦ h t (hcov q hq t (ZFSet.mem_sep.mp ht).1 hh) ht
  unfold Escapes at he
  push Not at he
  obtain ⟨F, hf, hfin, hm⟩ := he
  have hF := mem_of_mem_finSubsetsIn hd (mem_finSubsetsIn_of_finite hd hfin hf)
  refine ⟨∅, empty_mem V, isCountableIn_empty, _, sep_mem_of_definable (by unfold Hit; zfdef) hd,
    ZFSet.sep_subset, hits_countable hd hH hF hR hf (isCountableIn_of_finite hF hfin), ?_⟩
  intro p hp _
  obtain ⟨x, hx, hhit⟩ := hm _ (hpetal _ hp)
  exact ⟨x, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hx).1, hhit⟩, hx⟩

end TopologyByExample.Forcing.DowCompacta
