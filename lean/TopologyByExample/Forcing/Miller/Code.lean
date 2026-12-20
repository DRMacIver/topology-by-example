/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.Miller.CodeEncode
public import TopologyByExample.Forcing.Miller.CodeRelation
import TopologyByExample.Forcing.Layer018

/-!
# Simultaneous decoding for the Miller predictor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U V B l m : ZFSet.{u}}

/-- Decode one suitable pair of relations at every finite sequence. Both
the family of finite rows and the family of threshold functions belong
to the model. Each selected code works uniformly for all reals z. -/
theorem decode_all {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : DefinablePred N (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hex : ∀ s ∈ finSeqs ZFSet.omega, ∃ U ∈ N, ∃ V ∈ N, ∃ l ∈ ZFSet.omega,
      l ≠ ∅ ∧ R s U V l) :
    ∃ B ∈ N, ZFSet.IsFunc (finSeqs ZFSet.omega) (powersetIn N (powersetIn N ZFSet.omega)) B ∧
      (∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn N (apply B s)) ∧
      ∃ m ∈ N, ZFSet.IsFunc (finSeqs ZFSet.omega) (omegaFunsIn N) m ∧
        ∀ s ∈ finSeqs ZFSet.omega, ∃ U ∈ N, ∃ V ∈ N, ∃ l ∈ ZFSet.omega,
          l ≠ ∅ ∧ R s U V l ∧ ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ z,
            apply (apply m s) k ∈ i → ¬ Fault U V l i k z →
              ∃ y ∈ apply B s, ∀ j ∈ k, (j ∈ z ↔ j ∈ y) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have he : ∀ s ∈ finSeqs ZFSet.omega, ∃ b ∈ powersetIn N (powersetIn N ZFSet.omega),
      ∃ f ∈ omegaFunsIn N, Reads N R s b f := by
    intro s hs
    obtain ⟨u, hu, v, hv, l, hl, hne, h⟩ := hex s hs
    obtain ⟨b, hb, hf, hrows⟩ := exists_rows hu hl
    obtain ⟨f, hF, ht⟩ := exists_thresholds hv
    exact ⟨b, hb, f, hF, hf, u, hu, v, hv, l, hl, hne, h, hrows, ht⟩
  obtain ⟨B, hb, hB, m, hm, hF, hall⟩ := select_two (finSeqs_mem_of_mem hw)
    (powersetIn_mem (powersetIn_mem hw)) omegaFunsIn_mem (definable_reads hr) he
  refine ⟨B, hb, hB, fun s hs ↦ ?_, m, hm, hF, fun s hs ↦ ?_⟩
  · obtain ⟨hf, _, _, _, _, _, _, hne, _, hrows, _⟩ := hall s hs
    exact ⟨hrows.nonempty hne, hf⟩
  obtain ⟨-, u, hu, v, hv, l, hl, hne, h, hrows, ht⟩ := hall s hs
  exact ⟨u, hu, v, hv, l, hl, hne, h, hrows.approx ht (apply_mem_codomain hF hs)⟩

end TopologyByExample.Forcing.MillerApprox
