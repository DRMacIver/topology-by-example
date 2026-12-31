/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.PPoint.LimitCompare
public import TopologyByExample.Forcing.SouslinFree.Countable.LimitFusion
import TopologyByExample.Forcing.SouslinFree.Countable.Records

/-!
# Following the continuations of a hitting master

The comparison argument follows the labelled fusion used for P-points.
Its hypotheses here are only the cofinality, coherence and internality of
the labels and the countability of their supports.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
The application of the shared row lemmas was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IndexedRows

variable {M : CTM.{u}} {J κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q₀ e c τ E X : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w v a γ : ZFSet.{u}} {q F : ℕ → ZFSet.{u}} {H : Plan J S hβ θ N w e c τ E X}

open PPointLimit PPointLimit.Setup TransitiveModel

namespace Run

variable (L : Run H p q₀ r q F)

include L

/-- The same comparison of labelled prefixes applies with empty P-point data. -/
theorem labelled : Labelled (S := S) (hβ := hβ) (θ := θ) (N := N) (w := w)
    ⟨H.model, H.index, H.sub, H.grow, H.cof⟩ ∅ ∅ ∅ r q F :=
  ⟨L.mem, L.res, L.internal, L.valid, L.step⟩

/-- Each row table has witnesses in the elementary submodel,
and the common extension also certifies the corresponding hit in X. -/
theorem joint_witness {D : ZFSet.{u}} (hd : D ∈ N) (hu : RowTable J (P S hβ) E D)
    (hv : (P S hβ).Le v r) :
    ∃ z, (P S hβ).Le z v ∧ ∃ s ∈ N, ∃ b ∈ (P S hβ).P, ∃ i ∈ ZFSet.omega,
      (P S hβ).Le z s ∧ (P S hβ).Le z b ∧ ZFSet.pair s i ∈ D ∧ ZFSet.pair b i ∈ X :=
  joint_witness_of_recorded L.labelled H.enum L.recorded hd hu hv

theorem guard : Guard J (P S hβ) N E X r := by
  intro D hd hu v _ hv
  obtain ⟨z, hz, s, -, b, hb, i, hi, hzs, h⟩ := L.joint_witness hd hu hv
  exact ⟨z, hz.mem_left, hz, s, hzs.mem_right, b, hb, i, hi, hzs, h⟩

theorem generic : IsNGenericIn M.carrier (P S hβ) N r :=
  generic_of_recorded L.labelled H.enum L.recorded H.carrier H.order (H.rows β hβ (H.sub 0)).full

/-- The first continuation is followed whenever its restricted condition
is in use. -/
theorem master (hp : p ∈ (P S hβ).P) : Master (P S hβ) N (stage w 0) q₀ p r :=
  master_of_first L.labelled L.generic hp L.initial L.first

end Run

end TopologyByExample.Forcing.IndexedRows
