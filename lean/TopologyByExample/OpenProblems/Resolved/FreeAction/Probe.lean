/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FreeAction.Projections
import Mathlib.Tactic

/-!
# A continuous function detecting a discontinuous shift action

The zeroth entry selects an address. Its value selects a second
address, whose entry is the output. Changing just one remote entry
can therefore affect the output after a small translation, even when
the original input has already been fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.FreeAction

open Opit2Ch38To55

/-- A coordinate read at an address determined by the input. -/
def read (x : X) (i : A) : A := x i.toAdd.natAbs

/-- Two successive lookups starting with coordinate zero. -/
def probe (x : X) : A := read x (read x (x 0))

theorem continuous_probe : Continuous probe := by
  have hc : Continuous fun p : X × A ↦ read p.1 p.2 :=
    continuous_prod_of_discrete_right.mpr fun i ↦ continuous_apply i.toAdd.natAbs
  exact hc.comp (continuous_id.prodMk (hc.comp (continuous_id.prodMk (continuous_apply 0))))

/-- A single nonzero entry. -/
def spike (i v : ℕ) : X := fun j ↦ if j = i then Multiplicative.ofAdd (v : ℤ) else 1

theorem high (v : ℕ → ℕ) : Tendsto (fun n ↦ spike n (v n)) atTop (𝓝 1) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i] with n hn
  simp [spike, hn.ne]

theorem all_spikes {U : Set X} (hu : U ∈ 𝓝 1) :
    ∃ n : ℕ, 0 < n ∧ ∀ m, spike n m ∈ U := by
  by_contra! h
  have H (n : ℕ) : ∃ m, 0 < n → spike n m ∉ U := by
    by_cases hn : 0 < n
    · obtain ⟨m, hm⟩ := h n hn
      exact ⟨m, fun _ ↦ hm⟩
    · exact ⟨0, fun h' ↦ (hn h').elim⟩
  choose v hv using H
  obtain ⟨n, hn, he⟩ := ((eventually_gt_atTop 0).and ((high v).eventually hu)).exists
  exact hv n hn he

theorem changed {n m : ℕ} (hn : 0 < n) (hm : n < m) :
    probe (spike n m * spike 0 n) ≠ probe (spike n m * (spike 0 n * spike m 1)) := by
  have h : (1 : A) ≠ Multiplicative.ofAdd (1 : ℤ) := by
    change (0 : ℤ) ≠ 1
    norm_num
  simp [probe, read, spike, h, hn.ne, hm.ne, (hn.trans hm).ne, Ne.symm hn.ne,
    Ne.symm hm.ne, Ne.symm (hn.trans hm).ne]

theorem not_continuous : ¬ Continuous (FreeGroup.lift probe) := by
  intro hc
  have h : Continuous fun p : X × FreeGroup X ↦ FreeGroup.lift probe (shift p.1 p.2) :=
    hc.comp action.1
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp
    (h.continuousAt (x := (1, 1)) (isOpen_discrete ({1} : Set A) |>.mem_nhds (by simp)))
  obtain ⟨n, hn, hs⟩ := all_spikes hu
  let x := spike 0 n
  let y (m : ℕ) := x * spike m 1
  have hy : Tendsto y atTop (𝓝 x) := by simpa [y] using (high fun _ ↦ 1).const_mul x
  have ht : Tendsto (fun m ↦ (FreeGroup.of x)⁻¹ * FreeGroup.of (y m)) atTop (𝓝 1) := by
    simpa using (continuous_of.continuousAt.tendsto.comp hy).const_mul (FreeGroup.of x)⁻¹
  obtain ⟨m, hm, he⟩ := ((eventually_gt_atTop n).and (ht.eventually hv)).exists
  have heq := hsub (mk_mem_prod (hs m) he)
  apply changed hn hm
  simpa [x, y, inv_mul_eq_one] using heq

/-- The Markov universal property in the chapter's notation. -/
theorem markov : IsMarkovFreeTopGroup X (FreeTopGroup X) FreeTopGroup.ι :=
  ⟨inferInstance, inferInstance, FreeTopGroup.isClosedEmbedding_ι.isEmbedding,
    fun _ _ _ _ _ f hf ↦ ⟨FreeTopGroup.lift f,
      ⟨FreeTopGroup.continuous_lift hf, FreeTopGroup.lift_ι f⟩,
      fun _ hψ ↦ FreeTopGroup.hom_ext fun x ↦
        (hψ.2 x).trans (FreeTopGroup.lift_ι f x).symm⟩⟩

/-- TBE-OP-3945. The continuous canonical bijection need not be open. -/
theorem not_op3945 : ¬ MegrelishviliGAutomorphicFreeGroupHomeoFreeGGroup := by
  intro h
  have : T2Space (FreeGroup X) := hausdorff
  let φ : FreeTopGroup X →* FreeGroup X := FreeTopGroup.lift FreeGroup.of
  have cφ : Continuous φ := FreeTopGroup.continuous_lift continuous_of
  have act : IsGAction (fun g x : X ↦ g * x) :=
    ⟨continuous_mul, one_mul, mul_assoc⟩
  obtain ⟨hb, ho⟩ := h X X (FreeTopGroup X) (FreeGroup X) _ _ _ _ φ
    inferInstance inferInstance inferInstance act markov universal embedding cφ
    (FreeTopGroup.lift_ι _)
  apply not_continuous
  apply (ho.isQuotientMap cφ hb.surjective).continuous_iff.mpr
  have he : (FreeGroup.lift probe).comp φ = FreeTopGroup.lift probe :=
    FreeTopGroup.hom_ext fun x ↦ by simp [φ]
  change Continuous ((FreeGroup.lift probe).comp φ)
  rw [he]
  exact FreeTopGroup.continuous_lift continuous_probe

end TopologyByExample.OpenProblems.Resolved.FreeAction
