/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Trace
public import TopologyByExample.Theorems.CellLike.ZeroClass

/-!
# Detecting low-degree classes by fibre and section

If the fibre has no positive cohomology below n, a degree n
class starting in filtration one can be moved to filtration n.
There it comes from a scalar base cochain.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {f : E ⟶ B} {n p : ℕ} {a : Co E}

/-- Vanishing of cohomology in the interval strictly between zero and n. -/
def Gap (X : SSet.{0}) (n : ℕ) : Prop :=
  ∀ ⦃q⦄ ⦃x : H X⦄, 0 < q → q < n → Pure q x.val → x = 0

namespace Charts

variable (C : Charts f X)

include C

theorem promote (h : Gap X (n + 1)) (ha : Pure (n + 1) a) (hd : d a = 0)
    (hw : W f 1 a) (hp : 0 < p) (hn : p ≤ n + 1) :
    ∃ b, Pure (n + 1) b ∧ d b = 0 ∧ W f p b ∧ cl b = cl a := by
  induction p, hp using Nat.le_induction with
  | base => exact ⟨a, ha, hd, hw, rfl⟩
  | succ p hp ih =>
    obtain ⟨b, hb, hb', hw', he⟩ := ih (by omega)
    obtain ⟨u, hu⟩ := Layer.exists_of_weight C hw' (by rw [hb']; exact W.zero _ _)
    have hz : u = 0 := by
      funext x
      exact h (q := n + 1 - p) (by omega) (by omega)
        (hu.degree (by rwa [Nat.add_sub_of_le (show p ≤ n + 1 by omega)]) x)
    rw [hz] at hu
    obtain ⟨t, _, ht⟩ := hu.exact_of_zero
    have hw'' := ht.on_part (n + 1)
    rw [map_add, hb.part_eq, part_d] at hw''
    exact ⟨_, hb.add (pure_part n t).d, by rw [map_add, hb', d_d, add_zero], hw'',
      by rw [map_add, cl_d, add_zero, he]⟩

theorem scalar_layer (hx : ScalarZero X) (ha : Pure n a) (hd : d a = 0) (hw : W f n a) :
    ∃ b, Normal n b ∧ ∃ u, a = pull f b + d u := by
  obtain ⟨v, hv⟩ := Layer.exists_of_weight C hw (by rw [hd]; exact W.zero _ _)
  have hs (x : B.nonDegenerate n) : ∃ t : F, t • cl (unitCo X) = v x := by
    rcases hx.scalar (hv.degree (q := 0) ha x) with he | he
    · exact ⟨0, by rw [zero_smul, he]⟩
    · exact ⟨1, by rw [one_smul, he]; rfl⟩
  choose t ht using hs
  have hm := normal_ndCo t
  have h' := (trace_unit C).layer hm.pure hm.nrm (Normal.one E).pure
    (Normal.one X).pure (d_unitCo X)
  rw [cup_unitCo] at h'
  have he : (fun x : B.nonDegenerate n ↦ ndCo t (.mk x.val) • cl (unitCo X)) = v := by
    funext x
    rw [ndCo_apply, ht]
  rw [he] at h'
  obtain ⟨w, _, hw'⟩ := (hv.cancel h').exact_of_zero
  have hz := (hw'.on_part n).high_zero (pure_part n _) (Nat.lt_succ_self _)
  rw [map_add, map_add, ha.part_eq, (hm.pure.pull _).part_eq] at hz
  refine ⟨_, hm, ?_⟩
  cases n with
  | zero =>
    rw [part_zero_d, add_zero] at hz
    exact ⟨0, by rw [map_zero, add_zero]; exact eq_of_sum_zero hz⟩
  | succ n =>
    rw [part_d, add_assoc] at hz
    exact ⟨_, eq_of_sum_zero hz⟩

end Charts

end TopologyByExample.CellLike
