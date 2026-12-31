/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Move

/-!
# Every homeomorphism acts by translation

The image of one dense row determines the displacement of all
real points. Reading the other initial marks then determines the
action on every bridge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

variable {I : Type} (P : Pattern I)

/-- The displacement at zero of the induced map of the old line. -/
def amount (e : P.Space ≃ₜ P.Space) : ℝ := P.rows.restrict e 0

variable [Nonempty I]

/-- A homeomorphism is a translation on the entire real line. -/
theorem acts (e : P.Space ≃ₜ P.Space) (x : ℝ) :
    e (P.rows.base x) = P.rows.base (P.amount e + x) := by
  let i := Classical.arbitrary I
  obtain ⟨j, hj⟩ := P.rows.map_start e i
  let t := P.offset j - P.offset i
  have h : ∀ n, t + P.rows.mark (i, n) = P.rows.mark (j, n) := by
    intro n
    rw [P.mark, P.mark]
    exact (add_assoc _ _ _).symm.trans (congrArg (· + P.seq n) (sub_add_cancel _ _))
  have k := P.rows.controlled (P.dense_row i) e hj
    (show Continuous (fun y : ℝ ↦ t + y) from continuous_const.add continuous_id) h
  have ht : P.amount e = t := by
    apply P.rows.base_injective
    rw [amount, ← P.rows.restriction, k, add_zero]
  rw [ht, k]

/-- The displacement carries offsets to offsets, without changing the index
of a bridge within its row. -/
theorem offset_image (e : P.Space ≃ₜ P.Space) (i : I) :
    ∃ j, P.offset j = P.amount e + P.offset i ∧
      ∀ n, e (P.rows.joint (i, n)) = P.rows.joint (j, n) := by
  obtain ⟨j, hj⟩ := P.rows.map_start e i
  refine ⟨j, ?_, fun n ↦ (P.rows.walk e hj n).2⟩
  have he := P.rows.base_injective (hj.symm.trans (P.acts e (P.rows.mark (i, 0))))
  rw [P.mark, P.mark, ← add_assoc] at he
  exact add_right_cancel he

theorem encoded (e : P.Space ≃ₜ P.Space) :
    ∃ u : I → I, (∀ i, P.offset (u i) = P.amount e + P.offset i) ∧
      (e : P.Space → P.Space) = P.move (P.amount e) u := by
  choose u hu he using P.offset_image e
  refine ⟨u, hu, ?_⟩
  funext z
  rcases z with x | ⟨i, n⟩
  · exact P.acts e x
  exact he i n

theorem amount_injective : Injective P.amount := by
  intro e g he
  obtain ⟨u, hu, heu⟩ := P.encoded e
  obtain ⟨v, hv, hgv⟩ := P.encoded g
  rw [he] at hu heu
  have huv : u = v := funext fun i ↦ P.injective ((hu i).trans (hv i).symm)
  ext x
  rw [heu, hgv, huv]

theorem compose (e g : P.Space ≃ₜ P.Space) :
    P.amount (e.trans g) = P.amount g + P.amount e := by
  have h := P.acts (e.trans g) 0
  rw [Homeomorph.trans_apply, P.acts, P.acts, add_zero, add_zero] at h
  exact (P.rows.base_injective h).symm

theorem zero : P.amount (Homeomorph.refl _) = 0 := by
  have h := P.acts (Homeomorph.refl _) 0
  rw [add_zero] at h
  exact (P.rows.base_injective h).symm

end Pattern

end TopologyByExample.LineBridges
