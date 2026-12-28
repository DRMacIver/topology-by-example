/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Basic
public import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Definability of weighted hits

An upper bound on the fraction of entries can be tested by one injection between finite sets.
This makes the heavy sets and the neighbourhood tests definable in every transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T F c : ZFSet.{u}}

theorem definable_miss_support (hT : T ∈ V) :
    Definable2 V fun c F ↦ Miss V T c (support F) :=
  (definable_miss hT).app (.var 0) (.dom (.var 1))

theorem size_eq_count (h : {z | z ∈ F}.Finite) : size F = count F :=
  h.encard_eq_coe

private theorem definable_small (j : ℕ) {f e : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hf : DefTerm V f) (he : DefTerm V e) (hs : ∀ ρ, e ρ ⊆ f ρ) :
    DefinablePred V fun ρ ↦ {z | z ∈ f ρ}.Finite ∧ j * count (e ρ) ≤ count (f ρ) := by
  have hj : zfNat.{u} j ∈ V := trans omega_mem (zfNat_mem_omega j)
  have hp := DefTerm.prod (.const hj) he
  refine ((definable1_isFiniteIn.app hf).and
    (definable_hasInjectionIn.app hp hf)).of_iff fun ρ hρ ↦ ?_
  rw [show IsFiniteIn V (f ρ) ↔ {z | z ∈ f ρ}.Finite from
    ⟨IsFiniteIn.finite, isFiniteIn_of_finite (hf.mem ρ hρ)⟩]
  refine and_congr_right fun h ↦ ?_
  have h' : {z | z ∈ e ρ}.Finite := h.subset (fun _ hz ↦ hs ρ hz)
  rw [hasInjectionIn_iff_size (hp.mem ρ hρ) (hf.mem ρ hρ) (Set.encard_ne_top_iff.mpr h),
    size_prod, size_zfNat, size_eq_count h', size_eq_count h]
  exact_mod_cast Iff.rfl

theorem definable_heavy (k : ℕ) : Definable2 V (Heavy k) := by
  refine definable_small (k + 1) (.var 0) ?_ fun _ ↦ ZFSet.sep_subset
  exact .sep (.var 0) (.not (.mem' (defTerm_fst (.var 0)) (.var 2)))

theorem definable_wNear (hT : T ∈ V) (k : ℕ) : Definable3 V (WNear V k T) := by
  have hf := finSets_mem (N := V)
  have hh := definable_heavy (V := V) k
  have hn := definable_near hT
  unfold WNear
  zfdef [hh, hn]

theorem light_iff (hF : F ∈ masses V) (k : ℕ) :
    Light V (k + 1) T c F ↔ ∃ E ∈ finSets V, Heavy k F E ∧ Miss V T c E := by
  obtain ⟨_, hf, -⟩ := mem_masses.mp hF
  constructor
  · intro h
    let E := ZFSet.sep (fun z ↦ ¬ Cov V T c z) (support F)
    obtain ⟨hs, hsf⟩ := mem_finSets.mp (support_mem hF)
    refine ⟨E, mem_finSets.mpr ⟨fun _ hz ↦ hs (ZFSet.sep_subset hz),
      hsf.subset fun _ hz ↦ ZFSet.sep_subset hz⟩, ⟨hf, le_trans (Nat.mul_le_mul_left _
      (count_mono (finite_portion hf (Cov V T c)) ?_)) h.2⟩, fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩
    intro z hz
    obtain ⟨hz, hne⟩ := mem_portion.mp hz
    exact mem_portion.mpr ⟨hz, Classical.byContradiction fun hn ↦ hne
      (ZFSet.mem_sep.mpr ⟨support_fst hF hz, hn⟩)⟩
  · rintro ⟨E, -, he, hm⟩
    refine ⟨hf, le_trans (Nat.mul_le_mul_left _ (count_mono
      (finite_portion hf (· ∉ E)) ?_)) he.2⟩
    intro z hz
    obtain ⟨hz, hcz⟩ := mem_portion.mp hz
    exact mem_portion.mpr ⟨hz, fun hz' ↦ hm _ hz' hcz⟩

end TopologyByExample.Forcing.SubOstaszewski.Weighted
