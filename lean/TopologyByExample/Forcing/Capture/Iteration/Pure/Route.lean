/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Decision
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Projection

/-!
# Countable families of disjoint segments

For each of the projected events in such a family we can choose a deciding
antichain, simultaneously in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c : ZFSet.{u}}

open CaptureEvents CapturePatterns

/-- A countable family of non-overlapping intervals, each with a requested event
at its upper endpoint. -/
structure Route (C : Plan V wide) (f i δ T : ZFSet.{u}) where
  /-- Countable index set for the intervals. -/
  N : ZFSet.{u}
  /-- Lower endpoint of the indexed interval. -/
  lo : ZFSet.{u} → ZFSet.{u}
  /-- Upper endpoint of the indexed interval. -/
  hi : ZFSet.{u} → ZFSet.{u}
  /-- Requested event at the upper endpoint of the indexed interval. -/
  event : ZFSet.{u} → ZFSet.{u}
  index : N ∈ V
  count : IsCountableIn V N
  lo_def : Definable2 V (fun y n ↦ y = lo n)
  hi_def : Definable2 V (fun y n ↦ y = hi n)
  event_def : Definable2 V (fun y n ↦ y = event n)
  lo_mem : ∀ n ∈ V, lo n ∈ V
  hi_mem : ∀ n ∈ V, hi n ∈ V
  event_mem : ∀ n ∈ V, event n ∈ V
  start : ∀ n ∈ N, C.Iter f (lo n)
  stop : ∀ n ∈ N, C.Iter f (hi n)
  lower : ∀ n ∈ N, i ⊆ lo n
  segment : ∀ n ∈ N, lo n ⊆ hi n
  upper : ∀ n ∈ N, hi n ⊆ δ
  apart : ∀ n ∈ N, ∀ m ∈ N, ∀ k ∈ hi n \ lo n, k ∈ hi m \ lo m → n = m
  code : ∀ n, ∀ hn : n ∈ N, Code (stop n hn).augmented T (event n)

/-- A single ground set containing the underlying sets of all the products. -/
def pairs (C : Plan V wide) := ZFSet.prod C.reservoir (patterns V C.κ C.B wide)

/-- The set of all possible pairs is old. -/
theorem pairs_mem (C : Plan V wide) : C.pairs ∈ V :=
  prod_mem C.reservoir_mem (patterns_mem C.sys.coords C.sys.mem wide)

/-- Every augmented condition is one of the pairs. -/
theorem Iter.sub_pairs (I : C.Iter f i) : I.augmented.P ⊆ C.pairs := by
  intro z hz
  obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  change p ∈ ZFSet.sep (fun p ↦ dom p ⊆ i) C.reservoir at hp
  have hp' : p ∈ C.reservoir := (ZFSet.mem_sep.mp hp).1
  exact ZFSet.pair_mem_prod.mpr ⟨hp', (System.mem_poset.mp hw).1⟩

namespace Route

variable (Q : C.Route f i δ T)

/-- The event whose truth is to be passed to the end of the segment. -/
def projected (n : ZFSet.{u}) : ZFSet.{u} :=
  C.rho f (Q.lo n) (Q.hi n) T (Q.event n)

/-- The projected event is an internal term. -/
theorem projected_mem (hf : f ∈ V) (hT : T ∈ V) : ∀ n ∈ V, Q.projected n ∈ V :=
  fun n hn ↦ C.rho_mem hf (Q.lo_mem n hn) (Q.hi_mem n hn) hT (Q.event_mem n hn)

/-- Uniform definition of the sequence of projected events. -/
theorem projected_def (hf : f ∈ V) (hT : T ∈ V) :
    Definable2 V (fun e n ↦ e = Q.projected n) := by
  unfold Definable2 projected
  refine Def5.app (C.rho_def hf) (.var 0) ?_ ?_ ?_ ?_ <;>
    zfdef [Q.lo_def, Q.lo_mem, Q.hi_def, Q.hi_mem, Q.event_def, Q.event_mem]

/-- The projected event at each index is open. -/
theorem projected_code (hT : T ∈ V) (hn : n ∈ Q.N) :
    Code (Q.start n hn).augmented T (Q.projected n) :=
  (Q.start n hn).rho_code (Q.stop n hn) hT (Q.code n hn).mem

/-- A family of decisions for all the projected events. -/
structure Decisions (t A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  fn : ZFSet.IsFunc Q.N (powersetIn V C.pairs) A
  row : ∀ n, ∀ hn : n ∈ Q.N, (Q.start n hn).Decision (Q.projected n) t (apply A n)

/-- Choose all decisions simultaneously. -/
theorem decisions (hf : f ∈ V) (hT : T ∈ V) (ht : t ∈ T) : ∃ A, Q.Decisions t A := by
  have ht' := trans hT ht
  let Good (n a : ZFSet.{u}) :=
    ∃ e ∈ V, e = Q.projected n ∧ C.Deciding f (Q.lo n) e t a
  have hd : Definable2 V Good := by
    unfold Good
    bookdef [Q.lo_def, Q.lo_mem, Q.hi_def, Q.hi_mem, Q.event_def, Q.event_mem,
      Q.projected_def hf hT, Q.projected_mem hf hT, C.deciding_def hf]
  have h (n) (hn : n ∈ Q.N) : ∃ a ∈ powersetIn V C.pairs, Good n a := by
    have he := (Q.projected_code hT hn).mem
    obtain ⟨a, D⟩ := (Q.start n hn).decision he ht'
    have ha := (mem_powersetIn C.pairs_mem).mpr
      ⟨D.mem, fun _ h ↦ (Q.start n hn).sub_pairs (D.max.1.1 h)⟩
    exact ⟨a, ha, _, he, rfl, ((Q.start n hn).decision_iff D.mem).mp D⟩
  obtain ⟨A, hA, ha, h⟩ := exists_selector_of_definable Q.index (powersetIn_mem C.pairs_mem) hd h
  refine ⟨A, hA, ha, fun n hn ↦ ?_⟩
  obtain ⟨_, -, rfl, he⟩ := h n hn
  exact ((Q.start n hn).decision_iff (apply_mem hA (trans Q.index hn))).mpr he

end Route

end Plan

end TopologyByExample.Forcing.CaptureIteration
