/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ClosedPass

/-!
# Correcting an exact transgression

When the base class is zero, adjust the primitive by the
pullback of a base primitive. Adjust the latter by a closed
class as well so that it contributes zero on the subspace.
The trace is unaffected because the degree is positive.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {S B E X : SSet.{0}} {f : E ⟶ B} {k : S ⟶ B}
  {C : Charts f X} {ρ : S ⊗ X ⟶ E} {p : ℕ} {x : H B} {y : H X}

theorem Normal.trace_zero {a : Co B} (ha : Normal p a) (hp : 0 < p) (C : Charts f X) :
    Trace C (CellLike.pull f a) 0 := by
  intro m t j
  rw [pull_comp, ← pull_comp (C.chart t), C.over, pull_comp,
    (ha.pull _).vertex_zero hp]

/-- The cohomology map is onto in each degree. -/
def Covers (k : S ⟶ B) : Prop :=
  ∀ ⦃p : ℕ⦄ (x : H S), Pure p x.val → ∃ w : H B, act k w = x

namespace Passage

variable (u : Passage C ρ p x y)

theorem base_zero (e : ρ ≫ f = fst S X ≫ k) (g : S ⟶ X) : pull k u.a = 0 := by
  have ht : pull (fst S X) (pull k u.a) = 0 := by
    rw [← pull_comp, ← e, pull_comp, ← u.differential, ← d_pull, u.along, d_pull,
      u.cycle, map_zero]
  have h := congrArg (pull (lift (𝟙 S) g)) ht
  rwa [← pull_comp, lift_fst, pull_id, map_zero] at h

theorem modified (hs : Covers k) (hx : x = 0) :
    ∃ z, Normal p z ∧ d z = u.a ∧ cl (pull k z) = 0 := by
  obtain ⟨z, hz, he⟩ := u.base.primitive u.closed (u.source.trans hx)
  obtain ⟨w, hw⟩ := hs (cl (pull k z)) (hz.pure.pull k).on_cl
  let t := grade p w
  have ht : Normal p t.val := ⟨pure_grade _ _, t.normal⟩
  have h : act k t = cl (pull k z) := by
    rw [show t = grade p w from rfl, ← grade_act, hw, (hz.pure.pull k).on_cl.grade_eq]
  refine ⟨z + t.val, hz.add ht, ?_, ?_⟩
  · rw [map_add, he, t.d_val, add_zero]
  · rw [map_add, map_add, ← act_def, h, twice_zero]

include u in
theorem correction (e : ρ ≫ f = fst S X ≫ k) (g : S ⟶ X)
    (hs : Covers k) (hx : x = 0) (hp : 0 < p) :
    Nonempty (ClosedPass C ρ p y) := by
  obtain ⟨z, hz, he, h⟩ := u.modified hs hx
  have hc : d (u.b + pull f z) = 0 := by rw [map_add, d_pull, he, u.differential, twice_zero]
  refine ⟨⟨u.b + pull f z, u.c, u.extension.add (hz.pull _), u.fibre,
    hc, u.cycle, ?_, ?_, u.target⟩⟩
  · simpa only [add_zero] using u.trace.add (hz.trace_zero hp C)
  · have hk : d (pull k z) = 0 := by rw [d_pull, he, u.base_zero e g]
    rw [act_cl _ hc, map_add, u.along, ← pull_comp ρ, e, pull_comp, map_add, ← act_cl _ hk,
      h, map_zero, add_zero, ← act_cl _ u.cycle, u.target]

end Passage

end TopologyByExample.CellLike
