/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable sets of Cohen conditions

A countable set of coordinates has only countably many Cohen conditions. Countably many antichains
of Cohen forcing use only countably many coordinates.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `I` is countable then so is the poset for adding `I` Cohen reals. -/
theorem isCountableIn_cohenPoset_of_isCountableIn {I : ZFSet.{u}} (hIM : I ∈ M)
    (hICnt : IsCountableIn M I) : IsCountableIn M (cohenPoset M I hIM).P := by
  have h2 := zfNat_mem (M := M) 2
  have hIω := prod_mem hIM omega_mem
  have hX := prod_mem hIω h2
  refine isCountableIn_of_subset (cohenPoset M I hIM).P_mem (finSubsetsIn_mem hX) (fun p hp ↦ ?_)
    (isCountableIn_finSubsetsIn hX (isCountableIn_prod hIω h2
      (isCountableIn_prod hIM omega_mem hICnt isCountableIn_omega) (isCountableIn_zfNat 2)))
  obtain ⟨hpM, hps, hpf, hpd⟩ := (mem_cohenPoset_P hIM).mp hp
  exact (mem_finSubsetsIn hX).mpr ⟨hpM, hps, isFiniteIn_of_isFunction_dom_finite hpM hpf hpd⟩

/-- Let `F ∈ M` assign antichains of Cohen forcing to the members of a countable set `D`. Then only
countably many coordinates occur in these antichains. -/
theorem cohenPoset_support_countable {κ D F : ZFSet.{u}} (hκM : κ ∈ M) (hD : D ∈ M)
    (hDc : IsCountableIn M D) (hF : F ∈ funsIn M D (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun α ↦ ∃ n ∈ D, ∃ p ∈ apply F n,
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
    I ∈ M ∧ IsCountableIn M I := by
  intro I
  let P := cohenPoset M κ hκM
  have hP : P.P ∈ M := P.P_mem
  have h2 := zfNat_mem (M := M) 2
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hD (antichainsIn_mem P)).mp hF
  have hA {n : ZFSet.{u}} (hn : n ∈ D) := (mem_antichainsIn P).mp (apply_mem_codomain hFf hn)
  -- countably many conditions occur
  let W := ZFSet.sep (fun p ↦ ∃ n ∈ D, p ∈ apply F n) P.P
  have hW : W ∈ M := sep_mem_of_definable (by zfdef) hP
  have hWc : IsCountableIn M W := by
    refine hasInjectionIn_of_cover (R := fun n p ↦ p ∈ apply F n) omega_mem isCardinalIn_omega
      subset_rfl hW hD hDc (by zfdef) (fun p hp ↦ (ZFSet.mem_sep.mp hp).2) fun n hn ↦ ?_
    have hnM := trans hD hn
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hW) (hA hn).1
      (fun p hp ↦ (ZFSet.mem_sep.mp hp).2) (cohenPoset_hasCCC hκM _ (hA hn).1 (hA hn).2)
  have hI : I ∈ M := sep_mem_of_definable (by zfdef) hκM
  refine ⟨hI, hasInjectionIn_of_cover (R := fun p α ↦ ∃ m ∈ ZFSet.omega, ∃ b ∈ zfNat.{u} 2,
    ZFSet.pair (ZFSet.pair α m) b ∈ p) omega_mem isCardinalIn_omega subset_rfl hI hW hWc
    (by zfdef) (fun α hα ↦ ?_) fun p hp ↦ ?_⟩
  · obtain ⟨-, n, hn, p, hp, h⟩ := ZFSet.mem_sep.mp hα
    exact ⟨p, ZFSet.mem_sep.mpr ⟨(hA hn).2.1 hp, n, hn, hp⟩, h⟩
  · -- a condition is finite, so it has finitely many coordinates
    obtain ⟨hpM, -, -, hpd⟩ := (mem_cohenPoset_P hκM).mp (ZFSet.mem_sep.mp hp).1
    have hdM := dom_mem (dom_mem hpM)
    refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hI) hdM (fun α hα ↦ ?_)
      (isCountableIn_of_isFiniteIn hdM (isFiniteIn_of_finite hdM (finite_dom hpd.finite)))
    obtain ⟨m, -, b, -, h⟩ := (ZFSet.mem_sep.mp hα).2
    exact mem_dom.mpr ⟨m, mem_dom.mpr ⟨b, h⟩⟩

end TopologyByExample.Forcing
