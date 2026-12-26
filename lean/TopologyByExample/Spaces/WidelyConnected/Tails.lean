/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.WidelyConnected.Projection
import Mathlib.Tactic.NormNum

/-!
# Connected sets meeting two cofinally different tails

The cuts at one quarter and three quarters lie on opposite sides of the two middle
passages. A connected subset crossing between them must realize both endpoints of
every earlier finite projection, and hence must realize that whole projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.LiphamLarge

variable {ι : Type*} [LinearOrder ι] {f g : ι → Bool} {S : Set (Cube ι)}

/-- The labellings differ at some coordinate above every prescribed bound. -/
def CofinalDifference (f g : ι → Bool) : Prop := ∀ i, ∃ j > i, f j ≠ g j

theorem CofinalDifference.disjoint (h : CofinalDifference f g) :
    Disjoint (tailClass f) (tailClass g) := by
  rw [disjoint_left]
  intro x hx hy
  obtain ⟨a, ha⟩ := mem_iUnion.mp hx
  obtain ⟨b, hb⟩ := mem_iUnion.mp hy
  obtain ⟨j, hj, he⟩ := h (max a b)
  exact he (mark_injective ((ha j ((le_max_left _ _).trans hj.le)).symm.trans
    (hb j ((le_max_right _ _).trans hj.le))))

private theorem cross_between_marks {x y : Cube ι} (hx : x ∈ S) (hy : y ∈ S)
    (hc : IsPreconnected S) {i : ι} {a b : Bool} (hne : a ≠ b)
    (hx' : x.val i = mark a) (hy' : y.val i = mark b) :
    Icc (1 : ℝ) 3 ⊆ (fun z : Cube ι ↦ 4 * (z.val i : ℝ)) '' S := by
  have ht : Continuous (fun z : Cube ι ↦ 4 * (z.val i : ℝ)) :=
    continuous_const.mul (continuous_entry i)
  have h₃ : (4 : ℝ) * (3 / 4) = 3 := by norm_num
  cases a <;> cases b
  · exact (hne rfl).elim
  · simpa [hx', hy', mark, h₃] using hc.intermediate_value hx hy ht.continuousOn
  · simpa [hx', hy', mark, h₃] using hc.intermediate_value hy hx ht.continuousOn
  · exact (hne rfl).elim

theorem CofinalDifference.dense [Nonempty ι] (h : CofinalDifference f g)
    (hc : IsPreconnected S) {x y : Cube ι} (hx : x ∈ S) (hy : y ∈ S)
    (hx' : x ∈ tailClass f) (hy' : y ∈ tailClass g) : Dense S := by
  obtain ⟨a, ha⟩ := mem_iUnion.mp hx'
  obtain ⟨b, hb⟩ := mem_iUnion.mp hy'
  intro z
  apply mem_closure_of_codes
  intro F
  obtain ⟨i, hi, hfg⟩ := h (max (max a b) (F.val.max' F.property))
  simp only [gt_iff_lt, max_lt_iff] at hi
  have hF (k) (hk : k ∈ F.val) : k < i := (F.val.le_max' k hk).trans_lt hi.2
  have hit := cross_between_marks hx hy hc hfg (ha i hi.1.1.le) (hb i hi.1.2.le)
  obtain ⟨v, hv, hv'⟩ := hit (show (5 / 2 : ℝ) ∈ Icc 1 3 from by norm_num)
  obtain ⟨w, hw, hw'⟩ := hit (show (3 / 2 : ℝ) ∈ Icc 1 3 from by norm_num)
  have h₀ := (code F).fits hF v
  have h₁ := (code F).fits hF w
  dsimp only at hv' hw'
  rw [hv'] at h₀
  rw [hw'] at h₁
  have hv₀ := h₀.1 (.inr (by norm_num))
  have hw₁ := h₁.2 (.inl (by norm_num))
  apply hc.intermediate_value hv hw (code F).cont.continuousOn
  rw [hv₀, hw₁]
  exact (code F).mem z

end TopologyByExample.LiphamLarge
