/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Exams.BasisGraph

/-!
# Substituting in an array of variables

The change of basis acts on an entire Borel family. A single formula
for graph membership computes exactly the resulting Borel array.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program.Selection

open TransitiveModel Capture.Trace Language Walsh Germ TreePoset CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {m : Language.{u}} [Numerical m] {a : Selection.{u}} {w : Reindex.{u}}
  {k t v v' e : ZFSet.{u}} {r : ℕ}

/-- The graph query at a valid token. -/
theorem labels_iff (a : Selection.{u}) (S k v e u : ZFSet.{u}) (r : ℕ) :
    a.labels.test V v e (changeToken k S r) u ↔
      ∃ t ∈ S, ∃ n ∈ ZFSet.omega, ∃ z ∈ S, u = ZFSet.pair (ZFSet.pair t n) z ∧
        a.labelAt k (zfNat r) v e t n z := by
  simp only [labels, changeToken, unpack_pair]

/-- A single Borel graph provides all substituted sequences. -/
theorem Computes.labels (h : a.Computes k w) (hw : Known w)
    (hv : Germ.Array m.space m.tests v) (he : e ∈ m.tests)
    (h' : ∀ u, u ∈ v' ↔ u ∈ m.space ∧
      a.labels.test V v e (changeToken k m.space r) u) :
    Germ.Array m.space m.tests v' ∧
      ∀ t ∈ m.space, ∀ n, seq v' t n = seq v t (w v e t r n) := by
  obtain ⟨P, hp, hh⟩ := Arith.eval (hw m _ _ hv he) m.visible_zero
  let R t n z := ∃ j ∈ ZFSet.omega,
    P t (ZFSet.pair (ZFSet.pair (zfNat r) n) j) ∧ row v (ZFSet.pair t j) z
  have hr (t) (ht : t ∈ m.space) n (hn : n ∈ ZFSet.omega) z :
      a.labelAt k (zfNat r) v e t n z ↔ R t n z := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine exists_congr fun j ↦ and_congr_right fun hj ↦ ?_
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact and_congr ((h.index ..).trans (hh t ht ((r, n), j)).symm) Iff.rfl
  have hl : Listing m.space m.tests R := by
    refine ⟨?_, fun t ht i hi ↦ ?_⟩
    · have a := m.alg
      have hω := m.naturals
      have hr := m.arg r
      change zfNat r ∈ m.space at hr
      unfold R
      trace_def a [hp, binary_row a hv.mem]
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    have H z := (hr t ht _ hi z).symm.trans (h.label_iff hv ht e z r n)
    exact ⟨_, ⟨hv.seq_mem ht _, (H _).mpr rfl⟩, fun _ hz ↦ ((H _).mp hz.2).symm⟩
  obtain ⟨hv', hout⟩ := Germ.array_of_relation (f := v') m.alg m.naturals hl fun u ↦ by
    rw [h', labels_iff]
    exact and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
      exists_congr fun n ↦ and_congr_right fun hn ↦ exists_congr fun z ↦
        and_congr_right fun _ ↦ and_congr Iff.rfl (hr t ht n hn z)
  refine ⟨hv', fun t ht n ↦ ?_⟩
  exact ((h.label_iff hv ht _ _ _ _).mp ((hr t ht _ (zfNat_mem_omega n) _).mpr
    (hout t ht _ (zfNat_mem_omega n)))).symm

/-- Query for the new coefficients. -/
def coefficients (a : Selection.{u}) : Requirement.{u} where
  test _ _ v e c u := ∃ t ∈ (unpack (unpack c).2).1, ∃ p ∈ (unpack (unpack c).2).2,
    u = ZFSet.pair t p ∧ a.cut (unpack (unpack (unpack c).1).1).2 (input e t v t ∅) p
  uniform := by
    unfold input
    uform [left, right, a.coefficient.use]

/-- The coefficient query at a valid token. -/
theorem coefficients_iff (a : Selection.{u}) (S k v e u : ZFSet.{u}) (r : ℕ) :
    a.coefficients.test V v e (changeToken k S r) u ↔
      ∃ t ∈ S, ∃ p ∈ entries S, u = ZFSet.pair t p ∧ a.cut (unpack k).2 (input e t v t ∅) p := by
  simp only [coefficients, changeToken, unpack_pair]

end TopologyByExample.Forcing.CaptureSmall.Program.Selection
