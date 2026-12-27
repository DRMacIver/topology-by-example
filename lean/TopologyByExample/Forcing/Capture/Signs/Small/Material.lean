/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Evaluation
public import TopologyByExample.Forcing.Capture.Signs.Small.Signals

/-!
# Representing series by traces

A family of series on a countable vocabulary is coded by one trace
test. The convention works in both directions, even when a code is
supplied without any validity condition on the represented cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

open Walsh

/-- The constant zero oracle is visible. -/
theorem blank (m : Language.{u}) : m.Visible (fun _ _ ↦ ∅) := by
  refine ⟨fun _ _ ↦ m.zero, ?_⟩
  have ha := m.alg
  have hk := m.known
  have he := ha.empty
  trace_def ha

/-- The values obtained from arbitrary traces of rationals are arithmetic. -/
theorem Scalar.amount [Numerical m] {P : ZFSet.{u} → Oracle.{u} → α → Fraction → Prop}
    (hp : m.Arith fun t f (a : α × Fraction) ↦ P t f a.1 a.2) :
    m.Scalar fun t f a ↦ Language.amount (P t f a) := by
  have hb : m.Arith fun t f a ↦ Bounded (P t f a) := by
    unfold Bounded
    apply Arith.and (Arith.ex hp)
    apply Arith.ex
    apply Arith.all
    apply Arith.imp (hp.pull (Simple.id.fst.fst.pair Simple.id.snd))
    aform [Arith.fraction_lt]
  unfold Scalar
  simp_rw [amount_lt]
  apply Arith.or
  · apply Arith.and (hb.pull Simple.id.fst)
    apply Arith.ex
    apply Arith.and (hp.pull (Simple.id.fst.fst.pair Simple.id.snd))
    aform [Arith.fraction_lt]
  apply Arith.and (hb.not.pull Simple.id.fst)
  aform [Scalar.cut, Scalar.zero]

end Language

namespace Program

open Language Walsh

variable {m : Language.{u}} {α : Type*} [Codec m α] {e v Z : ZFSet.{u}}

/-- The signs on a measurable list can be used in arithmetic tests. -/
theorem read_signs (hv : Germ.Array m.space m.tests v) (hz : Z ∈ m.tests) :
    m.Arith fun t _ i ↦ signs Z v t i = true := by
  have a := m.alg
  have hh := hv.mem
  have hp : Binary m.space m.tests fun t i ↦ ∃ z ∈ Z, row v (ZFSet.pair t i) z := by
    unfold row
    trace_def a
  refine Arith.start hp fun t ht i ↦ ?_
  simp only [signs_true, write_nat, hv.at_iff ht (zfNat_mem_omega i), Germ.seq]
  exact ⟨fun ⟨_, hm, he⟩ ↦ he.symm ▸ hm, fun h ↦ ⟨_, h, rfl⟩⟩

/-- The family of series read from one code. -/
theorem read_series [Numerical m] (he : e ∈ m.tests) :
    m.Expansion (fun t _ (i : α) ↦ series e (ZFSet.pair t (m.write i))) := by
  let R (t p : ZFSet.{u}) := row e (ZFSet.pair t (unpack (unpack p).1).1)
    (ZFSet.pair (unpack (unpack p).1).2 (unpack p).2)
  have a := m.alg
  have hr : Binary m.space m.tests R := by unfold R row; trace_def a
  unfold Expansion series
  apply Scalar.amount
  refine Arith.start hr fun t ht i ↦ ?_
  rcases i with ⟨⟨i, s⟩, q⟩
  simp only [R, write_pair, unpack_pair]
  rfl

/-- Every arithmetic family of series is read from one test. -/
theorem store_series {F : ZFSet.{u} → α → Series ℕ}
    (hf : m.Expansion (fun t _ ↦ F t)) :
    ∃ e ∈ m.tests, ∀ t ∈ m.space, ∀ i, series e (ZFSet.pair t (m.write i)) = F t i := by
  obtain ⟨P, hp, he⟩ := Arith.eval hf m.blank
  let R (p : ZFSet.{u}) := P (unpack (unpack p).1).1
    (ZFSet.pair (ZFSet.pair (unpack (unpack p).1).2 (unpack (unpack p).2).1)
      (unpack (unpack p).2).2)
  have a := m.alg
  have hr : Unary m.space m.tests R := by unfold R; trace_def a [hp]
  refine ⟨_, hr.test, fun t ht i ↦ ?_⟩
  funext s
  have hh (q : Fraction) : row (ZFSet.sep R m.space) (ZFSet.pair t (m.write i)) (argument s q) ↔
      fraction q < F t i s := by
    change ZFSet.pair (ZFSet.pair t (m.write i)) (m.write (s,q)) ∈ ZFSet.sep R m.space ↔ _
    rw [ZFSet.mem_sep, and_iff_right (a.pair (a.pair ht (m.arg i)) (m.arg (s,q)))]
    simp only [R, write_pair, unpack_pair]
    exact he _ ht ((i, s), q)
  exact (congrArg amount (funext fun q ↦ propext (hh q))).trans (amount_lower _)

end Program

end TopologyByExample.Forcing.CaptureSmall
