/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphInvolutions.Approximations
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Prescribing the fixed set of an involution

A compact connected metric space with a resolution admitting disjoint bridges has an
involution with every prescribed closed fixed set, including the empty set. The intersection
of the nested symmetric relations is the graph of the required homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

namespace Resolution

variable {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    (T : Resolution X) {A : Set X}

private theorem sequence (hA : IsClosed A) :
    ∃ P : ℕ → T.Approximation A, ∀ n, (P (n + 1)).relation ⊆ (P n).relation ∧
      (P (n + 1)).Accurate (1 / (n + 1 : ℝ)) := by
  obtain ⟨p⟩ := Approximation.nonempty T A
  have step (n : ℕ) (Q : T.Approximation A) :=
    Q.improve hA (one_div_pos.mpr (show 0 < (n + 1 : ℝ) from
      add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) one_pos))
  let P : ℕ → T.Approximation A := Nat.rec p (fun n Q ↦ (step n Q).choose)
  exact ⟨P, fun n ↦ (step n (P n)).choose_spec⟩

/-- Every closed set is the fixed set of an involutive homeomorphism. No nonemptiness
hypothesis on the designated set is needed. -/
theorem exists_involution (T : Resolution X) (hA : IsClosed A) :
    ∃ h : X ≃ₜ X, Involutive h ∧ {x | h x = x} = A := by
  obtain ⟨P, hP⟩ := T.sequence hA
  have total (x : X) : ∃ y, ∀ n, (x, y) ∈ (P n).relation := by
    let t (n : ℕ) := {y | (x, y) ∈ (P n).relation}
    have ht (n) : IsClosed (t n) := (P n).closed.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed t
      (fun n _ hy ↦ (hP n).1 hy) (fun n ↦ (P n).total x) (ht 0).isCompact ht
    have hm := mem_iInter.mp hy
    exact ⟨y, hm⟩
  choose f hf using total
  have unique (x y : X) (hy : ∀ n, (x, y) ∈ (P n).relation) : f x = y := by
    by_contra hn
    obtain ⟨n, hlt⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
    exact hlt.not_ge ((hP n).2.1 x _ _ (hf x _) (hy _))
  have ht : Involutive f := fun x ↦ unique _ _ fun n ↦ (P n).symm (hf x n)
  have hc : Continuous f := by
    apply continuous_of_isClosed_graph
    have he : f.graph = ⋂ n, (P n).relation := by
      ext ⟨x, y⟩
      rw [mem_iInter]
      change f x = y ↔ _
      exact ⟨fun h n ↦ h ▸ hf x n, unique x y⟩
    rw [he]
    exact isClosed_iInter fun n ↦ (P n).closed
  let H : X ≃ₜ X :=
    { toFun := f
      invFun := f
      left_inv := ht
      right_inv := ht
      continuous_toFun := hc
      continuous_invFun := hc }
  refine ⟨H, ht, ?_⟩
  ext x
  change f x = x ↔ x ∈ A
  refine ⟨fun he ↦ ?_, fun hx ↦ unique x x fun n ↦ (P n).diag hx⟩
  rw [← hA.closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hd' := hf x (n + 1)
  rw [he] at hd'
  obtain ⟨y, hy, hd⟩ := (hP n).2.2 x hd'
  exact ⟨y, hy, hd.trans_lt hn⟩

end Resolution

end TopologyByExample.GraphInvolutions
