/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Approx
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Probe
import Mathlib.Tactic.Linarith

/-!
# Extending a finite sign prescription

For a bounded series, one can fix more signs without decreasing the
partial sum over fully determined monomials. Thus a probe gives dense
open requirements on every remaining set of free signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology
variable {κ : Type*} {f : Series κ} {z z' : κ → Bool} {S : Finset κ}
  {d : ℕ} {C ε : ℝ}

/-- Sum over just the monomials determined on a finite set of labels. -/
def trunc (S : Finset κ) (f : Series κ) (z : κ → Bool) : ℝ :=
  ∑ m ∈ S.powerset, f m * char m z

theorem trunc_congr (h : ∀ i ∈ S, z i = z' i) (f : Series κ) :
    trunc S f z = trunc S f z' := by
  refine Finset.sum_congr rfl fun m hm ↦ congrArg (f m * ·) ?_
  exact Finset.prod_congr rfl fun i hi ↦ congrArg sign (h i (Finset.mem_powerset.mp hm hi))

theorem trunc_flip [DecidableEq κ] (S : Finset κ) (f : Series κ) (z : κ → Bool)
    (i : κ) (hi : i ∉ S) :
    trunc (insert i S) f z + trunc (insert i S) f (flip i z) = 2 * trunc S f z := by
  have hz (m : Finset κ) (h : m ⊆ insert i S) (hm : ¬ m ⊆ S) : i ∈ m := by
    by_contra hn
    exact hm fun j hj ↦ (Finset.mem_insert.mp (h hj)).resolve_left (fun e ↦ hn (e ▸ hj))
  rw [trunc, trunc, ← Finset.sum_add_distrib,
    ← Finset.sum_subset (Finset.powerset_mono.mpr (Finset.subset_insert i S))]
  · rw [Finset.sum_add_distrib, ← trunc, ← trunc, two_mul]
    have he (j) (hj : j ∈ S) : j ≠ i := fun h ↦ hi (h ▸ hj)
    exact congrArg (_ + ·) (trunc_congr (fun j hj ↦ flip_other z (he j hj)) f)
  · intro m hm hne
    rw [char_flip (hz m (Finset.mem_powerset.mp hm) (Finset.mem_powerset.not.mp hne)),
      mul_neg, add_neg_cancel]

theorem extend (S T : Finset κ) (f : Series κ) (z : κ → Bool) [DecidableEq κ] :
    ∃ y : κ → Bool, (∀ i ∈ S, y i = z i) ∧ trunc S f z ≤ trunc (S ∪ T) f y := by
  induction T using Finset.induction_on with
  | empty => exact ⟨z, fun _ _ ↦ rfl, by simp⟩
  | @insert i T hi ih =>
    obtain ⟨y, hy, hh⟩ := ih
    rw [Finset.union_insert]
    by_cases he : i ∈ S ∪ T
    · rw [Finset.insert_eq_of_mem he]
      exact ⟨y, hy, hh⟩
    have hf := trunc_flip _ f y i he
    rcases le_total (trunc (insert i (S ∪ T)) f y)
      (trunc (insert i (S ∪ T)) f (flip i y)) with hle | hle
    · refine ⟨flip i y, fun j hj ↦ ?_, by linarith⟩
      have hji : j ≠ i := fun e ↦ he (Finset.mem_union_left _ (e ▸ hj))
      exact (flip_other _ hji).trans (hy j hj)
    exact ⟨y, hy, by linarith⟩

theorem Weight.trunc (h : Weight f d C) (he : 0 < ε) :
    ∃ T : Finset κ, ∀ S, T ⊆ S → ∀ z, |value f z - trunc S f z| < ε := by
  classical
  obtain ⟨T, hT⟩ := h.tail he
  refine ⟨T.biUnion id, fun S hs ↦ hT S.powerset ?_⟩
  exact fun m hm ↦ Finset.mem_powerset.mpr fun _ hi ↦
    hs (Finset.mem_biUnion.mpr ⟨m, hm, hi⟩)

theorem Probe.trunc_zero (p : Probe κ) (S : Finset κ) (z : κ → Bool) :
    Tendsto (fun n ↦ trunc S (p.tests n) z) atTop (𝓝 0) := by
  have ht (m : Finset κ) (_ : m ∈ S.powerset) :=
    (p.tendsto m).mul_const (char m z)
  simpa only [trunc, zero_mul, Finset.sum_const_zero] using tendsto_finsetSum _ ht

theorem Probe.dense (p : Probe κ) (S : Finset κ) (z : κ → Bool) (he : 0 < ε) (k : ℕ) :
    ∃ n ≥ k, ∃ T : Finset κ, ∃ y : κ → Bool, (∀ i ∈ S, y i = z i) ∧
      ∀ z', (∀ i ∈ T, z' i = y i) → -ε < value (p.tests n) z' := by
  classical
  have hh := (p.trunc_zero S z).eventually
    (lt_mem_nhds (show -(ε/2) < 0 by linarith))
  obtain ⟨n, hn, hm⟩ := ((eventually_ge_atTop k).and hh).exists
  obtain ⟨T, hT⟩ := (p.limited n).trunc (half_pos he)
  obtain ⟨y, hy, hval⟩ := extend S T (p.tests n) z
  refine ⟨n, hn, S ∪ T, y, hy, fun z' hz' ↦ ?_⟩
  have ht := hT (S ∪ T) Finset.subset_union_right z'
  rw [trunc_congr hz'] at ht
  linarith [abs_lt.mp ht]

end Walsh

end TopologyByExample.Forcing.CaptureSmall
