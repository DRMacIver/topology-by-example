/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Patterns
public import TopologyByExample.Forcing.LabelCovers.Build.Use
import Mathlib.Order.Filter.AtTopBot.Finite
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# From approximate records to exact agreement

For each coordinate, the discrepancies of the chosen tuples form an avoidance
request. Bound the finitely many request indices and the countably many chosen
tuple indices. A late enough approximation then works on any prescribed finite
family of distinguished labels beyond that bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

open Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H f n b I g : ZFSet.{u}}

private theorem match_one (h : Marks V H) (hf : f ∈ V) (hg : g ∈ V)
    (hb : b ∈ V) (hn : n ∈ V)
    (he : ∀ k ∈ ZFSet.omega, Near V n k b (apply f (apply g k))) (j : ZFSet.{u}) (hj : j ∈ n) :
    ∃ a ∈ aleph1In V, ∀ d ∈ aleph1In V, d ∉ a → ∀ᶠ i : ℕ in atTop,
      apply b j ∩ apply H d = apply (apply f (apply g (zfNat i))) j ∩ apply H d := by
  have hp : points V ∈ V := points_mem
  have hm := trans hn hj
  obtain ⟨a, ha, ht⟩ := h.avoid
    (P := fun k T ↦ label V T = gap (apply b j) (apply (apply f (apply g k)) j))
    (by simp only [label, gap, diff_eq]; zfdef)
    fun k hk ↦ he k hk j hj
  refine ⟨a, ha, fun d hd hn ↦ eventually_atTop.2 ?_⟩
  obtain ⟨N, hN⟩ := ht d hd hn
  refine ⟨N, fun i hi ↦ ?_⟩
  obtain ⟨T, _, he, hu⟩ := hN i hi
  rw [he] at hu
  refine ZFSet.ext fun U ↦ ?_
  rw [ZFSet.mem_inter, ZFSet.mem_inter]
  exact and_congr_left fun hx ↦ Classical.byContradiction fun h' ↦ hu U (mem_gap.mpr h') hx

private theorem match_bound (h : Marks V H) (hf : f ∈ V) (hg : g ∈ V)
    (hb : b ∈ V) (hn : n ∈ V) (ht : {j | j ∈ n}.Finite)
    (he : ∀ k ∈ ZFSet.omega, Near V n k b (apply f (apply g k))) :
    ∃ a ∈ aleph1In V, ∀ d ∈ aleph1In V, d ∉ a → ∀ᶠ i : ℕ in atTop,
      ∀ j ∈ n, apply b j ∩ apply H d = apply (apply f (apply g (zfNat i))) j ∩ apply H d := by
  classical
  have hc := match_one h hf hg hb hn he
  let r := fun j ↦ if hj : j ∈ n then (hc j hj).choose else ∅
  obtain ⟨a, ha, hs⟩ := exists_aleph1In_above_finite (M := V) (ht.image r) (by
    rintro _ ⟨j, hj, rfl⟩
    change j ∈ n at hj
    simpa only [r, dite_eq_left hj] using (hc j hj).choose_spec.1)
  refine ⟨a, ha, fun d hd hn' ↦ (eventually_all_finite ht).mpr fun j hj ↦ ?_⟩
  change j ∈ n at hj
  have he' := hs _ (Set.mem_image_of_mem r hj)
  simp only [r, dite_eq_left hj] at he'
  exact (hc j hj).choose_spec.2 d hd fun h' ↦
    hn' ((isOrdinal_aleph1In.mem ha).subset_of_mem he' h')

theorem Marks.approx (h : Marks V H) (hf : f ∈ V) (hb : b ∈ V) (hn : n ∈ ZFSet.omega)
    (hi : I ∈ V) (hs : I ⊆ aleph1In V)
    (he : ∀ k ∈ ZFSet.omega, ∃ i ∈ I, Near V n k b (apply f i)) : Approx V H n f I b := by
  have hm := trans (M := V) omega_mem hn
  have ht : {j | j ∈ n}.Finite := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact (isFiniteIn_zfNat (M := V) i).finite
  obtain ⟨g, hg, hgf, hge⟩ := exists_selector_of_definable omega_mem hi
    (P := fun k i ↦ Near V n k b (apply f i)) (by zfdef [def_near hm]) he
  obtain ⟨a, ha, hh⟩ := match_bound h hf hg hb hm ht hge
  obtain ⟨c, hc, hu⟩ := exists_countable_bound (M := V) omega_mem isCountableIn_omega
    (R := fun k i ↦ i = apply g k) (by zfdef)
    fun _ hk ↦ ⟨_, hs (apply_mem_codomain hgf hk), rfl⟩
  obtain ⟨ξ, hξ, hax, hcx⟩ := exists_aleph1In_upper ha hc
  refine ⟨ξ, hξ, fun D hd hs' ↦ ?_⟩
  have hu' : ∀ᶠ i : ℕ in atTop, Agree H n D b (apply f (apply g (zfNat i))) := by
    exact (eventually_all_finite (finite_of_mem_finSubsetsIn aleph1In_mem hd)).mpr
      fun d h ↦ hh d (subset_of_mem_finSubsetsIn aleph1In_mem hd h) fun h' ↦ hs' d h (hax h')
  obtain ⟨i, he'⟩ := hu'.exists
  obtain ⟨j, hj, rfl⟩ := hu _ (zfNat_mem_omega i)
  exact ⟨_, apply_mem_codomain hgf (zfNat_mem_omega i), hcx hj, he'⟩

end TopologyByExample.Forcing.LabelCovers.Build
