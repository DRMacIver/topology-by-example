/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Representatives

/-!
# Homeomorphisms supported on one or two arms

Two exchanges need not commute. One nontrivial slide on
one arm has infinite order. Away from any chosen point,
other arms are available to exchange.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

private theorem tip_neq {v w : Word} (h : v ≠ w) : arm v 1 ≠ arm w 1 :=
  fun he ↦ by simpa [h] using congrArg (coord v) he

theorem not_abelian : ¬ AbelianHomeomorphismGroup Space := by
  intro h
  have he := congrArg (fun f : Space ≃ₜ Space ↦ f (arm [1] 1))
    (h.out (exchange [] [0]) (exchange [] [1]))
  simp only [Homeomorph.trans_apply, exchange_arm] at he
  exact tip_neq (v := []) (w := [0]) (by decide) (by
    simpa [Equiv.swap_apply_def] using he)

theorem stabilizers (x : Space) : ∃ e : Space ≃ₜ Space, e x = x ∧ e ≠ Homeomorph.refl Space := by
  obtain ⟨w, t, rfl⟩ := exists_arm x
  let u := w ++ [0]
  let v := w ++ [1]
  have hu : w ≠ u := fun h ↦ by simpa [u] using congrArg List.length h
  have hv : w ≠ v := fun h ↦ by simpa [v] using congrArg List.length h
  have hd : v ≠ u := fun h ↦ by simpa [u, v] using congrArg List.getLast? h
  refine ⟨exchange u v, ?_, fun h ↦ tip_neq hd ?_⟩
  · rw [exchange_arm, Equiv.swap_apply_of_ne_of_ne hu hv]
  simpa [exchange_arm] using congrArg (fun e : Space ≃ₜ Space ↦ e (arm u 1)) h

private theorem preserves_order {e : I ≃ₜ I} (he : e 0 = 0) : StrictMono e := by
  intro s t hst
  by_contra! hn
  have hs : e t ∈ Icc (e 0) (e s) := ⟨by rw [he]; exact unitInterval.nonneg', hn⟩
  obtain ⟨z, hz, he'⟩ := intermediate_value_Icc (show 0 ≤ s from unitInterval.nonneg')
    e.continuous.continuousOn hs
  obtain rfl := e.injective he'
  exact hst.not_ge hz.2

theorem not_torsion : ¬ TorsionHomeomorphismGroup Space := by
  intro h
  let t : I := ⟨3 / 4, by norm_num, by norm_num⟩
  obtain ⟨e, he, hm⟩ := interval_move middle_interior
    (show t.val ∈ Ioo (0 : ℝ) 1 by norm_num [t])
  let f := shuffle he [] []
  have hi : StrictMono (fun n : ℕ ↦ (e : I → I)^[n] middle) := by
    apply strictMono_nat_of_lt_succ
    intro n
    rw [iterate_succ_apply]
    apply (preserves_order he).iterate n
    rw [hm]
    change middle.val < t.val
    norm_num [middle, t]
  have hf (n : ℕ) :
      (f : Space → Space)^[n] (arm [] middle) = arm [] ((e : I → I)^[n] middle) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [iterate_succ_apply', ih, iterate_succ_apply', shuffle_source]
  obtain ⟨n, hn, he'⟩ := h.out f
  have heq := hf n
  rw [he'] at heq
  exact (hi hn).ne (arm_injective _ heq)

end TopologyByExample.BranchHedgehog
