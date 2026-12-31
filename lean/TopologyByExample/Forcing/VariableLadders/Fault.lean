/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Responses
public import TopologyByExample.Forcing.VariableLadders.Stationary

/-!
# Certifying a failed prediction in the ground forcing

The certificate consists of a condition deciding enough values of
the proposed predictor and a one-mark extension giving the opposite
answer. Keeping the original condition in the certificate avoids
assuming that arbitrary conditions belong to the chosen filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

/-- The index set for the four-place relation in the prediction principle. -/
def indices (W : ZFSet.{u}) :=
  ZFSet.prod (ZFSet.prod W ZFSet.omega) (ZFSet.prod W W)

/-- Indices at a single height, with the last two coordinates below that height. -/
def localIndices (e : ZFSet.{u}) :=
  ZFSet.prod (ZFSet.prod {e} ZFSet.omega) (ZFSet.prod e e)

/-- An entry of the four-place relation. -/
abbrev entry (e m x i : ZFSet.{u}) := ZFSet.pair (ZFSet.pair e m) (ZFSet.pair x i)

/-- The m-th answer is positive, as witnessed by s. -/
def Forecast (Q R s e m : ZFSet.{u}) : Prop :=
  ∃ x ∈ e, ∃ i ∈ e, Accept R (ZFSet.pair x i) s ∧ Accept Q (entry e m x i) s

/-- The positive answers are cofinal. -/
def Often (Q R s e : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ Forecast Q R s e m

/-- Enough decisions to compute all the answers at e. -/
def Prepared (E Q R H e s : ZFSet.{u}) : Prop :=
  ∅ ∈ e ∧ Accept E e s ∧ Closed R e s ∧ Closed H e s ∧
    ∀ x ∈ localIndices e, Accept Q x s ∨ Reject Q x s

/-- A certificate guaranteeing an incorrect prediction. -/
def Fault (P W a E Q R H t : ZFSet.{u}) : Prop :=
  ∃ s ∈ P, s ⊆ t ∧ ∃ e ∈ W, Prepared E Q R H e s ∧
    ((mark a e (zfNat 0) ∈ t ∧ Often Q R s e) ∨
      (mark a e (zfNat 1) ∈ t ∧ ¬ Often Q R s e))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P W a E Q R H s e t : ZFSet.{u}}

theorem fault_def (hp : P ∈ V) (hw : W ∈ V) (ha : a ∈ V) (he : E ∈ V) (hq : Q ∈ V)
    (hr : R ∈ V) (hh : H ∈ V) : Definable1 V (Fault P W a E Q R H) := by
  have hz := zfNat_mem (M := V) 0
  have ho := zfNat_mem (M := V) 1
  unfold Fault Prepared Closed Often Forecast localIndices Accept Reject
  zfdef [Edges.def_fn]

theorem local_mem (he : e ∈ V) : localIndices e ∈ V :=
  prod_mem (prod_mem (singleton_mem he) omega_mem) (prod_mem he he)

theorem local_count (he : e ∈ aleph1In V) : IsCountableIn V (localIndices e) :=
  let hm := trans aleph1In_mem he
  let hc := isCountableIn_of_mem_aleph1In he
  isCountableIn_prod (prod_mem (singleton_mem hm) omega_mem) (prod_mem hm hm)
    (isCountableIn_prod (singleton_mem hm) omega_mem (isCountableIn_singleton hm)
      isCountableIn_omega) (isCountableIn_prod hm hm hc hc)

theorem local_sub (he : e ∈ aleph1In V) : localIndices e ⊆ indices (aleph1In V) := by
  intro z hz
  obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨y, hy, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
  obtain ⟨x, hx, i, hi, rfl⟩ := ZFSet.mem_prod.mp hv
  have h := isOrdinal_aleph1In.subset_of_mem he
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_singleton.mp hy) ▸ he, hm⟩,
    ZFSet.pair_mem_prod.mpr ⟨h hx, h hi⟩⟩

end TopologyByExample.Forcing.VariableLadders
