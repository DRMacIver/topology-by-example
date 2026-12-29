/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Space
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Adherence of a path to its high fibres

The fibre at an arbitrary countable height meets every later fibre.
The closure assumption therefore gives a countable witness within it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {p b : ZFSet.{u}}

/-- A countable subset of a fibre at a path can be chosen with that path
in its closure. -/
theorem fibre_dense (hT : T.Good V) (hc : T.Close V) (hp : p ∈ T.R)
    (hb : b ∈ aleph1In V) :
    ∃ A ∈ V, A ⊆ T.X ∧ IsCountableIn V A ∧ (∀ x ∈ A, T.At p b x) ∧ T.Adh A p := by
  have ht := hT.tails_mem
  have hpV := trans hT.r_mem hp
  have hbV := trans aleph1In_mem hb
  let D := ZFSet.sep (T.At p b) T.X
  have hD : D ∈ V := sep_mem_of_definable (by unfold Space.At; zfdef) hT.x_mem
  obtain ⟨A, hA, hs, hcc, ha⟩ := hc D hD ZFSet.sep_subset p hp fun α hα ↦ by
    obtain ⟨c, hcw, hac, hbc⟩ := exists_mem_aleph1In_above hα hb
    obtain ⟨x, hx, hxc⟩ := hT.at_nonempty p hp c hcw
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hT.at_mono hbc hxc⟩, hT.at_mono hac hxc⟩
  exact ⟨A, hA, fun _ hx ↦ ZFSet.sep_subset (hs hx), hcc,
    fun _ hx ↦ (ZFSet.mem_sep.mp (hs hx)).2, ha⟩

end TopologyByExample.Forcing.Tracked
