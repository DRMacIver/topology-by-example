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
    have hf := colour_finite (hs hp)
    obtain ⟨hm, -, hfin⟩ := (mem_finSubsetsIn hd).mp (indices_mem hd hf)
    exact isCountableIn_of_isFiniteIn hm hfin
  refine ⟨_, sep_mem_of_definable (by unfold Hit; zfdef) hd, ZFSet.sep_subset,
    hits_countable hd hH hy hR ZFSet.sep_subset hcnt, ?_⟩
  rintro p hp t ht ⟨y, hy, hyt⟩
  obtain ⟨hyd, hpy⟩ := ZFSet.mem_sep.mp hy
  exact ZFSet.mem_sep.mpr ⟨ht, y, ZFSet.mem_sep.mpr ⟨hyd, p, hp, hpy⟩, hyt⟩

/-- If no countable set meets all petals, a countable subfamily still escapes
all finite unions of rows. A countable set bounds the rows it tests. -/
theorem escaping_sample {hd : d ∈ V} {hH : H ∈ V}
    (hR : Rows V d H) (ht : Tight V d H) (hA : A ∈ V) (ha : A ⊆ (colourOrder hd hH).P)
    (hr : R ∈ V) (hmiss : ∀ X ∈ V, IsCountableIn V X → ∃ p ∈ A, ∀ x ∈ X, x ∉ petal d R p) :
    ∃ C ∈ V, C ⊆ A ∧ IsCountableIn V C ∧ ∃ X ∈ V, X ⊆ d ∧ IsCountableIn V X ∧
      (∀ p ∈ C, ∀ t ∈ d, Hit H (indices d p) t → t ∈ X) ∧
      ∀ F, F ⊆ d → {x | x ∈ F}.Finite → ∃ q ∈ C, ∀ t ∈ petal d R q, ¬ Hit H F t := by
  let P := ZFSet.sep (fun a ↦ ∃ p ∈ A, Names d R a p) (finSubsetsIn V d)
  have hname : Definable2 V (Names d R) := by unfold Names mark; zfdef
  have hm : P ∈ V := sep_mem_of_definable (by zfdef [hname]) (finSubsetsIn_mem hd)
  have hpet : Petals d P := fun _ h ↦ (mem_finSubsetsIn_iff hd).mp (ZFSet.mem_sep.mp h).1
  have hpetal (p) (hp : p ∈ A) : petal d R p ∈ P :=
    ZFSet.mem_sep.mpr ⟨petal_mem hd R (colour_finite (ha hp)), p, hp, names_iff.mpr rfl⟩
  have he : Escapes d H P := by
    intro F hf hfin
    have hF := mem_of_mem_finSubsetsIn hd (mem_finSubsetsIn_of_finite hd hfin hf)
    obtain ⟨p, hp, hu⟩ := hmiss _ (sep_mem_of_definable (by unfold Hit; zfdef) hd)
      (hits_countable hd hH hF hR hf (isCountableIn_of_finite hF hfin))
    exact ⟨_, hpetal p hp, fun t ht hh ↦ hu t (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp ht).1, hh⟩) ht⟩
  obtain ⟨B, hb, hs, hc, hbe⟩ := ht P hm hpet he
  obtain ⟨C, hcm, hca, hcc, hw⟩ := sample hb hc hA hname
  obtain ⟨X, hx, hxd, hxc, hcov⟩ := rows_of_sample hd hH hR hcm hcc (hca.trans ha)
  refine ⟨C, hcm, hca, hcc, X, hx, hxd, hxc, hcov, fun F hf hfin ↦ ?_⟩
  obtain ⟨a, ham, hav⟩ := hbe F hf hfin
  obtain ⟨q, hq, heq⟩ := hw _ ham (ZFSet.mem_sep.mp (hs ham)).2
  exact ⟨q, hq, (names_iff.mp heq) ▸ hav⟩

/-- Outside a countable exceptional set of conditions, every petal meets a fixed countable set. -/
theorem countable_hits {hd : d ∈ V} {hH : H ∈ V}
    (hR : Rows V d H) (ht : Tight V d H) (hA : A ∈ V) (ha : (colourOrder hd hH).IsAntichain A)
    (hr : R ∈ V) (hfix : ∀ p ∈ A, Fixed d R p) :
    ∃ C ∈ V, IsCountableIn V C ∧ ∃ X ∈ V, X ⊆ d ∧ IsCountableIn V X ∧
      ∀ p ∈ A, p ∉ C → ∃ x ∈ X, x ∈ petal d R p := by
  by_cases h : ∀ X ∈ V, IsCountableIn V X → ∃ p ∈ A, ∀ x ∈ X, x ∉ petal d R p
  · obtain ⟨C, hcm, hca, hcc, X, hx, hxd, hxc, hcov, he⟩ :=
      escaping_sample hR ht hA ha.1 hr h
    refine ⟨C, hcm, hcc, X, hx, hxd, hxc, fun p hp hn ↦ ?_⟩
    obtain ⟨hi, hf⟩ := (mem_finSubsetsIn_iff hd).mp (indices_mem hd (colour_finite (ha.1 hp)))
    obtain ⟨q, hq, hav⟩ := he _ hi hf
    by_contra! h
    refine ha.2 p hp q (hca hq) (fun e ↦ hn (e ▸ hq)) (compat_of_avoids
      (ha.1 hp) (ha.1 (hca hq)) (hfix p hp) (hfix q (hca hq)) ?_ hav)
    exact fun t ht hh ↦ h t (hcov q hq t (ZFSet.mem_sep.mp ht).1 hh) ht
  push Not at h
  obtain ⟨X, hx, hc, ht⟩ := h
  refine ⟨∅, empty_mem V, isCountableIn_empty, d ∩ X, inter_mem hd hx,
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1),
    isCountableIn_of_subset (inter_mem hd hx) hx (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hc,
    fun p hp _ ↦ ?_⟩
  obtain ⟨x, hx, hxp⟩ := ht p hp
  exact ⟨x, ZFSet.mem_inter.mpr ⟨(ZFSet.mem_sep.mp hxp).1, hx⟩, hxp⟩

end TopologyByExample.Forcing.DowCompacta
