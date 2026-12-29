/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Result
public import TopologyByExample.Forcing.OrbitDow.Run
import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Proper.Closed
import TopologyByExample.Forcing.Proper.CountableCover

/-!
# The Dow neighbourhood system in the extension with a finite-change action

A countable subset of the final ordinal is contained in a countable set
from the ground model. Request that cover after the subset appears.
One block stage suffices for all uncovered subsets of its request in
the intermediate model. Thus the requests can be fixed before the
iteration while still giving the full capture property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitDow

open TransitiveModel DowCompacta FSFrame

variable {M : CTM.{u}} {p : Orbit.Plan M} {q : Layout M.carrier}
  {B : Book M} {G : Set ZFSet.{u}} {N : ZFSet.{u} → CTM.{u}} {D : ZFSet.{u}}

local notation "κ" => aleph2In M.carrier

private theorem ground_cover (s : Along q B G N κ)
    (hD : D ∈ (N κ).carrier) (hs : D ⊆ κ) (hc : IsCountableIn (N κ).carrier D) :
    ∃ E ∈ M.carrier, IsCountableIn M.carrier E ∧ D ⊆ E ∧ ∃ δ ∈ κ, E ⊆ δ := by
  have h := ZFSet.mem_insert κ κ
  have hg := s.levels.gen _ h
  rw [s.levels.ext _ h] at hD hc
  obtain ⟨A, ha, ha', hda⟩ := proper_countable_cover M (B.poset B.index_top)
    (isProperIn_of_hasCCC _ (B.hasCCC B.index_top)) hg aleph2In_mem hD hs hc
  have he := inter_mem ha aleph2In_mem
  have hec := isCountableIn_of_subset he ha (fun _ h ↦ (ZFSet.mem_inter.mp h).1) ha'
  have hw := hasInjectionIn_trans he omega_mem aleph1In_mem hec
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  exact ⟨_, he, hec, fun _ hh ↦ ZFSet.mem_inter.mpr ⟨hda hh, hs hh⟩,
    exists_bound_of_hasInjectionIn_aleph1_aleph2 he (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hw⟩

/-- Request a cover of the set at a stage where the set itself is also available. -/
private theorem requested (h : Prepared p q) (s : Along q B G N κ)
    (hD : D ∈ (N κ).carrier) (hs : D ⊆ κ) (hc : IsCountableIn (N κ).carrier D)
    (hne : ∃ x, x ∈ D) :
    ∃ d ∈ κ, d ∈ q.block ∧ D ⊆ request M q G d ∧ D ∈ (N d).carrier := by
  obtain ⟨E, he, hec, hde, δ, hδ, heδ⟩ := ground_cover s hD hs hc
  have hdδ := hde.trans heδ
  obtain ⟨x, hx⟩ := hne
  have hn : δ ≠ ∅ := fun e ↦ ZFSet.notMem_empty _ (e ▸ hdδ hx)
  have hm := trans aleph2In_mem hδ
  obtain ⟨Z, hz, hzs, hz'⟩ := (q.labels δ hδ).code hm omega_subset_aleph1In he heδ
    ⟨_, hde hx⟩ hec
  have hu := s.levels.ground (ZFSet.mem_insert _ _)
  obtain ⟨Y, hy, hys, hy'⟩ := ((q.labels δ hδ).mono hu hm).code (hu hm)
    omega_subset_aleph1In hD hdδ ⟨x, hx⟩ hc
  obtain ⟨F, hF, a, ha, hf⟩ := s.late hy hys
  obtain ⟨r, hr, har, hδr⟩ := (fsFrame M.carrier).exists_max ha hδ
  obtain ⟨d, hd, hrd, hb, ht, hraw⟩ := h.late _ hz hzs δ hδ hn _ hr
  have hrd' := (isOrdinal_aleph2In.mem hd).isTransitive _ hrd
  have hed := heδ.trans (hδr.trans hrd')
  have hd' := ZFSet.mem_insert_of_mem κ hd
  have h0 : ∅ ∈ cut (fsFrame M.carrier) G d := by
    rw [s.levels.filter_eq hd']
    exact (mem_genericSet (s.levels.gen d hd').subset).mpr (s.levels.gen d hd').one_mem
  refine ⟨d, hd, hb, ?_, ?_⟩
  · have heq : (fsFrame M.carrier).eval (apply q.raw d) (cut (fsFrame M.carrier) G d) = Z :=
      hraw _ h0
    rwa [request, ht, heq, hz' d hed]
  have hv := s.levels.ground hd'
  have hY : Y ∈ (N d).carrier := by
    rw [← hf d hd (har.trans hrd')]
    exact (fsFrame M.carrier).eval_mem_ext hv hF (s.levels.cut_mem hd')
  rw [← hy' d (hde.trans hed)]
  exact targets_mem (s.levels.stage hd') (hv (q.labels δ hδ).mem) hY

theorem Prepared.principle (h : Prepared p q) (hr : p.Regular B)
    (hb : ∀ α, ∀ hα : α ∈ κ, Follows q B α hα)
    (hg : IsGeneric (B.poset B.index_top) G) : PrincipleIn (M.extend _ hg).carrier := by
  obtain ⟨N, hl, he⟩ := exists_levels (I := fsFrame M.carrier) (hb := B.mem) (hbf := B.func)
    B.index_top hg
  have s : Along q B G N κ :=
    ⟨hl, fun a _ ↦ hb a, fun a ha _ ↦ hr.good _ ha⟩
  change N κ = M.extend (B.poset B.index_top) hg at he
  rw [← he, PrincipleIn, s.length]
  refine ⟨_, s.history_mem (ZFSet.mem_insert _ _), s.sound.rows, fun _ h ↦ s.special h, ?_⟩
  intro D hD hs hc hi
  have hn : ∃ x, x ∈ D := by
    rcases D.eq_empty_or_nonempty with rfl | hd
    · exact (hi isFiniteIn_empty).elim
    exact hd
  obtain ⟨d, hd, hdb, hde, hda⟩ := requested h s hD hs hc hn
  exact s.captured_of_subset hd hdb hde hda hD hi

/-- One iteration supports both the finite-change argument and the Dow compactum. -/
theorem exists_regular (hg : GCHIn M.carrier) (hd : DiamondIn M.carrier) :
    ∃ p : Orbit.Plan M, ∃ B : Book M, p.Regular B ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        DowCompacta.PrincipleIn (M.extend _ hG).carrier := by
  obtain ⟨p, q, h⟩ := exists_prepared hg hd
  obtain ⟨B, hr, hb⟩ := h.exists_run
  exact ⟨p, B, hr, fun _ hG ↦ h.principle hr hb hG⟩

end TopologyByExample.Forcing.OrbitDow
