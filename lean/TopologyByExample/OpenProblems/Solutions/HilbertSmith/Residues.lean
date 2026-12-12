/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.NumberTheory.Padics.ProperSpace
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-!
# Compatible residues of the p-adic integers

The coordinates of a p-adic integer give its compatible residues modulo the powers of `p`.
This identifies the usual p-adic topology with the subspace topology on compatible residues.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Function Set Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.HilbertSmith

variable (p : ℕ) [Fact p.Prime]

private noncomputable def residues (x : ℤ_[p]) : PAdicInt p := by
  letI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  refine ⟨fun n => (PadicInt.toZModPow (n + 1) x).val, fun n => ⟨ZMod.val_lt _, ?_⟩⟩
  have h := congrArg ZMod.val (PadicInt.cast_toZModPow (n + 1) (n + 2) (by omega) x)
  rwa [ZMod.cast_eq_val, ZMod.val_natCast] at h

private theorem continuous_residues : Continuous (residues p) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro n
  apply continuous_iff_continuousAt.mpr
  intro x
  refine (continuousAt_const (y := (PadicInt.toZModPow (n + 1) x).val)).congr_of_eventuallyEq ?_
  have hp : 0 < (p : ℝ) := by
    exact_mod_cast (Fact.out : p.Prime).pos
  have hpos : 0 < (p : ℝ) ^ (-(n + 1 : ℕ) : ℤ) := zpow_pos hp _
  filter_upwards [Metric.ball_mem_nhds x hpos] with y hy
  have hnorm : ‖y - x‖ ≤ (p : ℝ) ^ (-(n + 1 : ℕ) : ℤ) := by
    exact le_of_lt (by simpa only [Metric.mem_ball, dist_eq_norm] using hy)
  rw [PadicInt.norm_le_pow_iff_mem_span_pow, ← PadicInt.ker_toZModPow,
    RingHom.mem_ker, map_sub, sub_eq_zero] at hnorm
  exact congrArg ZMod.val hnorm

private theorem residues_injective : Injective (residues p) := by
  let : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  intro x y xy
  apply PadicInt.ext_of_toZModPow.mp
  intro n
  cases n with
  | zero => exact @Subsingleton.elim (ZMod 1) inferInstance _ _
  | succ n =>
    have h := congrArg (fun a : PAdicInt p => a.val n) xy
    exact ZMod.val_injective _ h

omit [Fact p.Prime] in
private theorem residue_mod_of_le (x : PAdicInt p) {m n : ℕ} (hmn : m ≤ n) :
    x.val n % p ^ (m + 1) = x.val m := by
  induction n, hmn using Nat.le_induction with
  | base => exact Nat.mod_eq_of_lt (x.property m).1
  | succ n hmn ih =>
    rw [← Nat.mod_mod_of_dvd (x.val (n + 1)) (pow_dvd_pow p (Nat.succ_le_succ hmn)),
      (x.property n).2, ih]

private theorem residues_surjective : Surjective (residues p) := by
  intro x
  have hlim : Tendsto (fun n : ℕ => residues p (x.val n : ℤ_[p])) atTop (𝓝 x) := by
    rw [tendsto_subtype_rng, tendsto_pi_nhds]
    intro m
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop m] with n hn
    change x.val m = (PadicInt.toZModPow (m + 1) (x.val n : ℤ_[p])).val
    rw [map_natCast, ZMod.val_natCast, residue_mod_of_le p x hn]
  have hclosed : IsClosed (range (residues p)) :=
    (isCompact_range (continuous_residues p)).isClosed
  exact hclosed.mem_of_tendsto hlim (Eventually.of_forall fun n => mem_range_self _)

/-- A topological p-adic integer group is homeomorphic to the p-adic integers, with addition
corresponding to the group multiplication. -/
theorem exists_equiv (G : Type) [Group G] [TopologicalSpace G] (hg : IsPAdicIntGroup p G) :
    ∃ e : ℤ_[p] ≃ₜ G, ∀ a b, e (a + b) = e a * e b := by
  let : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  obtain ⟨_, _, _, e, he⟩ := hg
  let r : ℤ_[p] ≃ PAdicInt p :=
    Equiv.ofBijective (residues p) ⟨residues_injective p, residues_surjective p⟩
  let h : ℤ_[p] ≃ₜ PAdicInt p :=
    Continuous.homeoOfEquivCompactToT2 (f := r) (continuous_residues p)
  refine ⟨h.trans e.symm, fun a b => e.injective (Subtype.ext (funext fun n => ?_))⟩
  change (e (e.symm (h (a + b)))).val n = (e (e.symm (h a) * e.symm (h b))).val n
  rw [he, e.apply_symm_apply, e.apply_symm_apply, e.apply_symm_apply]
  change (PadicInt.toZModPow (n + 1) (a + b)).val =
    ((PadicInt.toZModPow (n + 1) a).val + (PadicInt.toZModPow (n + 1) b).val) % p ^ (n + 1)
  rw [map_add, ZMod.val_add]

end TopologyByExample.HilbertSmith
