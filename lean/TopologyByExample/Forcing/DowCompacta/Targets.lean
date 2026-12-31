/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Stages
import TopologyByExample.Forcing.Definability.Choice

/-!
# Coding countable sets of centres

Code a countable set of ordinals by a sequence of labels for the
corresponding test conditions. Reading an arbitrary relation in place
of a sequence still gives a countable set. Thus the countability
requirement on the block order needs no additional forcing test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- The centres named by a relation, retaining only points of the current square. -/
def targets (d e Z : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega, apply e (apply Z n) = probe t) d

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d t x W e Z m D : ZFSet.{u}}

theorem targets_mem (hd : d ∈ V) (he : e ∈ V) (hZ : Z ∈ V) : targets d e Z ∈ V :=
  sep_mem_of_definable (by unfold probe; zfdef) hd

theorem targets_sub : targets d e Z ⊆ d := ZFSet.sep_subset

theorem probe_inj (h : probe x = probe t) : x = t := by
  have he := (ZFSet.pair_inj.mp h).2
  have hm : ZFSet.pair ∅ x ∈ ({ZFSet.pair ∅ t} : ZFSet.{u}) :=
    he ▸ ZFSet.mem_singleton.mpr rfl
  exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hm)).2

theorem targets_countable (hd : d ∈ V) (he : e ∈ V) (hZ : Z ∈ V) :
    IsCountableIn V (targets d e Z) := by
  have hp : Definable2 V fun t n ↦ apply e (apply Z n) = probe t := by
    unfold probe
    zfdef
  exact hasInjectionIn_of_selector (targets_mem hd he hZ) omega_mem hp
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
    fun _ _ _ _ _ _ h k ↦ probe_inj (h.symm.trans k)

/-- One code works at all stages containing the specified nonempty set. -/
theorem Labels.code (h : Labels V m W e) (hm : m ∈ V) (hw : ZFSet.omega ⊆ W)
    (hD : D ∈ V) (hs : D ⊆ m) (hne : ∃ t, t ∈ D) (hc : IsCountableIn V D) :
    ∃ Z ∈ V, Z ⊆ ZFSet.prod W W ∧ ∀ d, D ⊆ d → targets d e Z = D := by
  obtain ⟨_, ht⟩ := hne
  obtain ⟨f, hf, hff, ho⟩ := hasSurjectionIn_of_hasInjectionIn hD omega_mem ht hc
  have he := h.mem
  have hp : Definable2 V fun n i ↦ apply e i = probe (apply f n) := by
    unfold probe
    zfdef
  obtain ⟨Z, hZ, hz, hr⟩ := exists_selector_of_definable omega_mem h.width hp fun _ hn ↦
    h.lists.2 _ (probe_code hm (hs (apply_mem_codomain hff hn)))
  refine ⟨_, hZ, fun p hP ↦ ?_, fun d hd ↦ ?_⟩
  · obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hz.1 hP)
    exact ZFSet.pair_mem_prod.mpr ⟨hw hn, hi⟩
  ext x
  rw [targets, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, n, hn, heq⟩
    rw [← probe_inj ((hr _ hn).symm.trans heq)]
    exact apply_mem_codomain hff hn
  intro hx
  obtain ⟨n, hn, hnx⟩ := ho x hx
  exact ⟨hd hx, n, hn, (hr _ hn).trans (congrArg probe
    (apply_eq_of_mem (isFunction_of_isFunc hff) hnx))⟩

end TopologyByExample.Forcing.DowCompacta
