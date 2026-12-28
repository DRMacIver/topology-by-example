/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.SolenoidAxes
public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010

/-!
# Essentiality in the compact closure

A nontrivial normal subgroup contains a nontrivial rotation on a
single axis. This follows by taking a commutator with an axis
reflection or a rotation from the kernel of evaluation at one. If the
subgroup is closed, essentiality of that kernel then supplies a
nontrivial admissible tuple. We apply the dense essential subgroup
criterion as formalized for TBE-OP-0898.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

open scoped commutatorElement

private theorem comm_axis {N : Subgroup K} (hn : N.Normal) {x : K} (hx : x ∈ N)
    (i : J) (w : W) (hw : spike i w ∈ K) :
    spike i ⁅x.val i, w⁆ ∈ N.map K.subtype := by
  let y : K := ⟨spike i w, hw⟩
  have he : ⁅x, y⁆ ∈ N := by
    rw [commutatorElement_def]
    rw [mul_assoc x y x⁻¹, mul_assoc x]
    exact N.mul_mem hx (hn.conj_mem _ (N.inv_mem hx) y)
  refine ⟨⁅x, y⁆, he, ?_⟩
  funext j
  change ⁅x.val j, spike i w j⁆ = spike i ⁅x.val i, w⁆ j
  by_cases h : i = j <;> simp [spike, h, commutatorElement_def]

private theorem nontrivial_rotation {N : Subgroup K} (hn : N.Normal) (hne : N ≠ ⊥) :
    ∃ (i : J) (a : A), a ≠ 0 ∧ spike i (rot a) ∈ N.map K.subtype := by
  obtain ⟨⟨x, hx⟩, he⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hne
  obtain ⟨i, hi⟩ : ∃ i, x.val i ≠ 1 := by
    by_contra! h
    exact he (Subtype.ext (Subtype.ext (funext h)))
  by_cases ha : (x.val i).a = 0
  · have hs : (x.val i).s = true := by
      by_contra hs
      exact hi (W.mk.injEq .. |>.mpr ⟨ha, Bool.eq_false_iff.mpr hs⟩)
    have h := comm_axis hn hx i (rot (path 1))
      (tuples.le_topologicalClosure (kernel_spike i ev_path_one))
    rw [comm_rot _ hs] at h
    exact ⟨i, _, neg_ne_zero.mpr (nsmul_ne (by decide : 0 < 2) path_one_ne), h⟩
  · have h := comm_axis hn hx i reflW (reflection_mem i)
    rw [comm_refl] at h
    exact ⟨i, _, nsmul_ne (by decide : 0 < 2) ha, h⟩

/-- The tuple group is minimal. -/
theorem minimal : IsMinimalGroup H := by
  apply Solutions.TbeOp0898.minimal_of_essential H dense_H
  intro N hn hc hne
  obtain ⟨i, a, ha, h⟩ := nontrivial_rotation hn hne
  let M := N.map K.subtype
  have hm : IsClosed (M : Set (J → W)) := (hc.isCompact.image continuous_subtypeVal).isClosed
  let L : AddSubgroup A :=
    { carrier := {b | spike i (rot b) ∈ M}
      zero_mem' := by
        change spike i (rot 0) ∈ M
        rw [rot_zero, spike_one]
        exact M.one_mem
      add_mem' := by
        intro b c hb hc
        change spike i (rot (b + c)) ∈ M
        rw [rot_add, spike_mul]
        exact M.mul_mem hb hc
      neg_mem' := by
        intro b hb
        change spike i (rot (-b)) ∈ M
        rw [rot_neg, spike_inv]
        exact M.inv_mem hb }
  have hl : IsClosed (L : Set A) := hm.preimage ((spike_cont i).comp rot_cont)
  obtain ⟨b, hb, hb0, hev⟩ := kernel_essential L hl h ha
  obtain ⟨x, hx, hxe⟩ := (show spike i (rot b) ∈ M from hb)
  change x.val = spike i (rot b) at hxe
  refine ⟨x, hx, ?_, ?_⟩
  · change x.val ∈ tuples
    rw [hxe]
    exact kernel_spike i hev
  · exact fun e ↦ spike_ne i (rot_ne hb0) (hxe.symm.trans (congrArg Subtype.val e))

end TopologyByExample.OpenProblems.Resolved.Solenoid
