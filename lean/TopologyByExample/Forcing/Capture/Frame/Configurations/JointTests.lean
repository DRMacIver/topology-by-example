/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra
public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Finite

/-!
# Joint Borel tests on configurations

A binary configuration test restricts to a joint Borel relation along
any pair of charts. In the converse direction a joint Borel relation on
two finite powers gives a single configuration test on ordered pairs.
Projecting over the concatenation of the two tuples avoids any choice of
coordinates outside the specified powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame.Base

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Binary code row_code)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m n a f g : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
variable (h : Base V X S)
include h

/-- Binary tests are jointly Borel in the parameters of a pair of charts. -/
theorem binary_charts (hr : Binary S (tests V X S) R) (hm : m ∈ ZFSet.omega)
    (hn : n ∈ ZFSet.omega) (hf : f ∈ charts V X S m) (hg : g ∈ charts V X S n) :
    BorelPair V X m n fun t u ↦ R (apply f t) (apply g u) := by
  intro a ha p q hp hq
  have hv := trans (omega_mem (M := V)) ha
  obtain ⟨d, hd⟩ := h.reindex hm hv hf hp
  obtain ⟨e, he⟩ := h.reindex hn hv hg hq
  refine (h.read_family (h.check_mem (A := code S R) hr.test) hv (d.pair e)).of_iff
    fun t ht ↦ ?_
  rw [run, Form.eval_pair]
  exact (row_code (Γ := R) h.domain (h.run_mem d ht) (h.run_mem e ht)).trans
    (by rw [hd _ ht, he _ ht])

/-- A binary test restricted to a chart and a tuple is jointly Borel. -/
theorem binary_chart (hr : Binary S (tests V X S) R) (hm : m ∈ ZFSet.omega)
    (hn : n ∈ ZFSet.omega) (hf : f ∈ charts V X S m) :
    BorelPair V X m n fun t u ↦ R (apply f t) u := by
  obtain ⟨g, hg, he⟩ := h.identity_chart hn
  exact (h.binary_charts hr hm hn hf hg).of_iff fun _ _ _ hu ↦ by rw [he _ hu]

/-- A binary test restricted to two finite powers is jointly Borel. -/
theorem binary_tuples (hr : Binary S (tests V X S) R) (hm : m ∈ ZFSet.omega)
    (hn : n ∈ ZFSet.omega) : BorelPair V X m n R := by
  obtain ⟨f, hf, he⟩ := h.identity_chart hm
  exact (h.binary_chart hr hm hn hf).of_iff fun _ ht _ _ ↦ by rw [he _ ht]

/-- A tuple-valued Borel substitution is represented by a configuration family. -/
theorem substitution_family (hm : m ∈ ZFSet.omega) (ha : a ∈ V)
    (hf : Substitution V X m a f) :
    ∃ d : Family V X a, ∀ t ∈ tuples V X a, run d t = apply f t := by
  obtain ⟨g, hg, he⟩ := h.identity_chart hm
  obtain ⟨d, hd⟩ := h.reindex hm ha hg hf
  exact ⟨d, fun _ ht ↦ (hd _ ht).trans (he _ (apply_mem_codomain hf.func ht))⟩

/-- Joint Borel relations give tests of ordered pairs of configurations. -/
theorem joint_test (hs : Sections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hr : BorelPair V X m n R) :
    ZFSet.pairSep R (tuples V X m) (tuples V X n) ∈ tests V X S := by
  have hx := h.mem_X
  refine h.mem_tests.mpr ⟨hr.relation_mem hx hm hn, ?_, ?_⟩
  · intro z hz
    obtain ⟨x, ht, y, hu, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact h.domain.pair (h.tuples_sub hm ht) (h.tuples_sub hn hu)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s⟩ := exists_tupleSplit hx k l
  have hw := zfNat_mem_omega.{u} (k + l)
  have hwv := trans (omega_mem (M := V)) hw
  intro a ha p hp
  have ht : Test V X a fun t ↦ ∃ v ∈ tuples V X (zfNat (k + l)),
      v ∈ s.pullback R ∧ apply p t = ZFSet.pair (apply s.fst v) (apply s.snd v) := by
    refine project_product hx hs ha hw (R := fun t v ↦ v ∈ s.pullback R ∧
      apply p t = ZFSet.pair (apply s.fst v) (apply s.snd v)) fun b hb f g hf hg ↦ ?_
    have hv := trans (omega_mem (M := V)) hb
    obtain ⟨d, hd⟩ := h.reindex ha hv hp hf
    obtain ⟨i, hi, he⟩ := s.left.comp hg hx (trans omega_mem hm) hwv hv
    obtain ⟨j, hj, he'⟩ := s.right.comp hg hx (trans omega_mem hn) hwv hv
    obtain ⟨e, h₁⟩ := h.substitution_family hm hv hi
    obtain ⟨e', h₂⟩ := h.substitution_family hn hv hj
    refine ((Test.of_borel hx hwv (s.borel hr)).pull hx hwv hv hg.mem hg.func hg.read).and
      ?_ hx hv
    refine (h.eq_families hv d (e.pair e')).of_iff fun t ht ↦ ?_
    rw [hd _ ht, run, Form.eval_pair, ← he _ ht, ← he' _ ht, ← h₁ _ ht, ← h₂ _ ht]
    rfl
  refine ht.of_iff fun t _ ↦ ?_
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨v, hv, hv', he⟩
    exact ⟨_, apply_mem_codomain s.left.func hv, _, apply_mem_codomain s.right.func hv,
      he, (ZFSet.mem_sep.mp hv').2⟩
  · rintro ⟨x, hx, y, hy, he, hr⟩
    obtain ⟨v, hv, rfl, rfl⟩ := s.join x hx y hy
    exact ⟨_, hv, ZFSet.mem_sep.mpr ⟨hv, hr⟩, he⟩

end TopologyByExample.Forcing.CaptureFrame.Base
