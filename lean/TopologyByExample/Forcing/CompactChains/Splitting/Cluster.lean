/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointFar.Ultra
public import TopologyByExample.Forcing.CompactPoints.Adherence
import TopologyByExample.Forcing.Combinatorics.InfiniteSets

/-!
# Cluster points of sequences of ultrafilters

The sets belonging to every sufficiently late term form a filter.
Every ultrafilter extending this filter is a cluster point. We work
inside a model of the continuum hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Splitting

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {r f n z : ZFSet.{u}}

/-- Each member of the ultrafilter belongs to arbitrarily late terms of the sequence. -/
@[expose] def Clusters (r f z : ZFSet.{u}) : Prop :=
  ∀ A ∈ z, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ A ∈ apply r (apply f n)

theorem isUltra (h : Joint.IsUltra V z) : IsUltra V (· ∈ z) :=
  ⟨fun {W} hW ↦ (ZFSet.eq_empty_or_nonempty W).resolve_left fun he ↦ h.empty (he ▸ hW),
    fun hW hW' ↦ h.inter _ hW _ hW', h.up, fun hW ↦ h.ultra _ hW⟩

theorem principal (hn : n ∈ ZFSet.omega) :
    ∃ y ∈ V, Joint.IsUltra V y ∧ ∀ A ∈ y, n ∈ A := by
  let y := ZFSet.sep (fun A ↦ n ∈ A) (realsIn V)
  have hn' := trans (omega_mem (M := V)) hn
  have hy : y ∈ V := sep_mem_of_definable (by zfdef) realsIn_mem
  refine ⟨y, hy, ⟨ZFSet.sep_subset, fun h ↦ ZFSet.notMem_empty _ (ZFSet.mem_sep.mp h).2,
    fun A hA B hB ↦ ?_, fun A hA ↦ ?_⟩, fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  · obtain ⟨hA, ha⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨hB, hb⟩ := ZFSet.mem_sep.mp hB
    exact ZFSet.mem_sep.mpr ⟨inter_reals hA hB, ZFSet.mem_inter.mpr ⟨ha, hb⟩⟩
  · by_cases h : n ∈ A
    · exact .inl (ZFSet.mem_sep.mpr ⟨hA, h⟩)
    exact .inr (ZFSet.mem_sep.mpr ⟨co_mem hA, mem_co.mpr ⟨hn, h⟩⟩)

theorem exists_clusters (hCH : CHIn V) (hr : r ∈ V) (hf : f ∈ V)
    (hu : ∀ n ∈ ZFSet.omega, Joint.IsUltra V (apply r (apply f n))) :
    ∃ y ∈ V, Joint.IsUltra V y ∧ Clusters r f y := by
  let F := ZFSet.sep (fun A ↦ ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
    m ∈ n → A ∈ apply r (apply f n)) (realsIn V)
  have hω : ZFSet.omega ∈ V := omega_mem
  have hF : F ∈ V := sep_mem_of_definable (by zfdef) realsIn_mem
  have h0 : ∅ ∉ F := by
    intro h
    obtain ⟨-, m, hm, hl⟩ := ZFSet.mem_sep.mp h
    exact (hu _ (ZFSet.omega_succ hm)).empty (hl _ (ZFSet.omega_succ hm) (ZFSet.mem_insert _ _))
  have hw : ZFSet.omega ∈ F := by
    refine ZFSet.mem_sep.mpr ⟨omega_reals, _, ZFSet.omega_zero, fun n hn _ ↦ ?_⟩
    refine ((hu n hn).ultra _ omega_reals).resolve_right fun h ↦ (hu n hn).empty ?_
    have he : co (ZFSet.omega.{u}) = ∅ := by
      rw [ZFSet.eq_empty]
      exact fun i hi ↦ (mem_co.mp hi).2 (mem_co.mp hi).1
    exact he ▸ h
  have hi : ∀ A ∈ F, ∀ B ∈ F, A ∩ B ∈ F := by
    intro A hA B hB
    obtain ⟨hA, i, hi, ha⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨hB, j, hj, hb⟩ := ZFSet.mem_sep.mp hB
    obtain ⟨m, hm, hl⟩ := omega_max hi hj
    refine ZFSet.mem_sep.mpr ⟨inter_reals hA hB, m, hm, fun n hn hmn ↦ ?_⟩
    exact (hu n hn).inter _ (ha n hn (hl _ hn hmn).1) _ (hb n hn (hl _ hn hmn).2)
  obtain ⟨y, hy, hU, hFy⟩ := Joint.exists_isUltra hCH hF ZFSet.sep_subset hi h0 ⟨_, hw⟩
  refine ⟨y, hy, hU, fun A hA m hm ↦ ?_⟩
  by_contra! h
  have hc : co A ∈ y := hFy (ZFSet.mem_sep.mpr ⟨co_mem (hU.sub hA), m, hm,
    fun n hn hmn ↦ ((hu n hn).ultra _ (hU.sub hA)).resolve_left (h n hn hmn)⟩)
  obtain ⟨i, hi, hi'⟩ := (isUltra hU).nonempty ((isUltra hU).inter hA hc) |>.imp
    (fun _ h ↦ ZFSet.mem_inter.mp h)
  exact (mem_co.mp hi').2 hi

end TopologyByExample.Forcing.CompactPoints.Cells.Splitting
