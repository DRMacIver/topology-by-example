/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Space
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable neighbourhoods at a terminal path

Choose a sequence of basic neighbourhoods refining every given
neighbourhood from some index on. This lets us use countable compactness
in the second coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

namespace Space

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {x : ZFSet.{u}}

/-- A local base with eventual refinement. -/
theorem local_base (h : T.Good V) (hx : x ∈ T.X) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega T.B f ∧ (∀ n ∈ ZFSet.omega, x ∈ apply f n) ∧
      ∀ b ∈ T.B, x ∈ b → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → apply f n ⊆ b := by
  obtain ⟨C, hC, hs, hc, hB⟩ := h.first x hx
  obtain ⟨b, hb, hxb⟩ := h.cover x (h.x_sub hx)
  obtain ⟨c, hc', -⟩ := hB b hb hxb
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hC omega_mem hc' hc
  have finite (n : ℕ) : ∃ U ∈ T.B, x ∈ U ∧ ∀ i ∈ zfNat n, x ∈ apply e i → U ⊆ apply e i := by
    induction n with
    | zero => exact ⟨b, hb, hxb, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
    | succ n ih =>
      obtain ⟨U, hU, hxu, hu⟩ := ih
      by_cases hn : x ∈ apply e (zfNat n)
      · obtain ⟨W, hW, hxw, hw⟩ := h.refine U hU _
          (hs (apply_mem_codomain hef (zfNat_mem_omega n))) x hxu hn
        refine ⟨W, hW, hxw, fun i hi hx _ hy ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        · exact (ZFSet.mem_inter.mp (hw hy)).2
        · exact hu i hi hx (ZFSet.mem_inter.mp (hw hy)).1
      · refine ⟨U, hU, hxu, fun i hi hx ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        exacts [(hn hx).elim, hu i hi hx]
  have hxV := trans h.x_mem hx
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable omega_mem h.b_mem
    (P := fun n U ↦ x ∈ U ∧ ∀ i ∈ n, x ∈ apply e i → U ⊆ apply e i)
    (by zfdef) fun n hn ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact finite m
  refine ⟨f, hf, hff, fun n hn ↦ (hfs n hn).1, fun B hB' hxb ↦ ?_⟩
  obtain ⟨d, hd, hxd, hdb⟩ := hB B hB' hxb
  obtain ⟨m, hm, hmd⟩ := hes d hd
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) hmd
  exact ⟨m, hm, fun n hn hmn _ hy ↦ hdb ((hfs n hn).2 m hmn hxd hy)⟩

end Space

end TopologyByExample.Forcing.Tracked
