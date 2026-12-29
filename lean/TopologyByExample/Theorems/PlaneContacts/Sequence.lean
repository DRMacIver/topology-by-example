/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Limit
public import TopologyByExample.Theorems.PlaneContacts.Patch
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A countable sequence of affine target neighbourhoods

Protect the inverse on a growing closed set. Each chosen point
in the allowed region eventually lies in its interior, and hence
retains an affine inverse neighbourhood in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

open Cancellation

variable {m : ℕ} {U : Set (E m)} {ε : ℝ} {H : E m ≃ₜ E m}

private theorem stabilize {F : ℕ → Patches m} {p : ℕ → E m} {δ : ℕ → ℝ}
    (hs : ∀ n, Patches.Step U (p n) (δ n) (F n) (F (n + 1))) {n k : ℕ} (hn : n ≤ k)
    {z : E m} (hz : z ∉ U ∨ z ∈ (F n).keep) : (F k).map.symm z = (F n).map.symm z := by
  have hm : Monotone fun i ↦ (F i).keep := monotone_nat_of_le_succ fun i ↦ (hs i).grows
  induction k, hn using Nat.le_induction with
  | base => rfl
  | succ k hk ih =>
    refine Eq.trans ?_ ih
    exact hz.elim (fun h ↦ (hs k).outside h) fun h ↦ (hs k).same (hm hk h)

/-- Prescribe an affine inverse germ at each of countably many points
of an open set by an arbitrarily small postcomposition there. -/
theorem install_sequence (hH : Inside H univ) (hu : IsOpen U)
    (p : ℕ → E m) (hε : 0 < ε) :
    ∃ L : E m ≃ₜ E m, (∀ y ∉ U, L y = y) ∧ (∀ y, dist (L y) y < ε) ∧
      ∀ n, p n ∈ U → AffineAt (H.trans L).symm (p n) := by
  let δ (n : ℕ) := ε / 4 * (1 / 2 : ℝ) ^ n
  have hd (n) : 0 < δ n := by unfold δ; positivity
  choose next hn using fun (n : ℕ) (A : Patches m) ↦ A.advance hu (p n) (hd n)
  let B : Patches m := ⟨H, hH, ∅, isClosed_empty, fun _ h ↦ (notMem_empty _ h).elim⟩
  let F : ℕ → Patches m := Nat.rec B next
  have hs (n) : Patches.Step U (p n) (δ n) (F n) (F (n + 1)) := hn n (F n)
  obtain ⟨G, -, hlim, hdist⟩ := homeo_limit (δ := ε / 4) (fun n ↦ (F n).map)
    (fun n ↦ (hs n).front) (fun n ↦ (hs n).back)
  have hstay (n) (z) (hz : z ∉ U ∨ z ∈ (F n).keep) : G.symm z = (F n).map.symm z := by
    have he : (fun i ↦ (F i).map.symm z) =ᶠ[atTop] fun _ ↦ (F n).map.symm z :=
      (eventually_ge_atTop n).mono fun _ hi ↦ stabilize hs hi hz
    exact tendsto_nhds_unique ((hlim z).congr' he) tendsto_const_nhds
  let L := H.symm.trans G
  have heq : H.trans L = G := by ext x : 1; simp [L]
  refine ⟨L, fun y hy ↦ ?_, fun y ↦ ?_, fun n hp ↦ ?_⟩
  · exact G.symm_apply_eq.mp (hstay 0 y (.inl hy)) |>.symm
  · have hh : dist (G (H.symm y)) (H (H.symm y)) ≤ 2 * (ε / 4) := hdist _
    rw [H.apply_symm_apply] at hh
    exact hh.trans_lt (by linarith)
  rw [heq]
  have h := (hs n).covers hp
  exact ((F (n + 1)).good _ (mem_of_mem_nhds h)).congr
    (eventually_of_mem h fun z hz ↦ hstay (n + 1) z (.inr hz))

assert_standard_axioms install_sequence

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
