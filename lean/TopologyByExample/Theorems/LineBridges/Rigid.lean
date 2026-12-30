/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Walk
public import TopologyByExample.Theorems.LineBridges.Constant
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A single dense chain of bridges enforces rigidity

Continuity on the old space determines the map from its values
along one dense row. Its action there determines the images of
all other marked points and bridges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

/-- Reading the homeomorphism on a dense row determines its restriction. -/
theorem controlled {i j : I} (hi : D.DenseRow i) (e : D.Space ≃ₜ D.Space)
    (he : e (D.point (i, 0)) = D.point (j, 0)) {f : Y → Y} (hf : Continuous f)
    (hm : ∀ n, f (D.mark (i, n)) = D.mark (j, n)) (y : Y) :
    e (D.base y) = D.base (f y) := by
  have eq : D.restrict e = f := by
    apply DenseRange.equalizer hi (D.continuous_restrict e) hf
    funext n
    change D.restrict e (D.mark (i, n)) = f (D.mark (i, n))
    apply D.base_injective
    rw [← D.restriction, hm]
    exact (D.walk e he n).1
  rw [D.restriction, eq]

/-- The first point in any dense row has trivial stabilizer. -/
theorem determines {i : I} (hi : D.DenseRow i) (e : D.Space ≃ₜ D.Space)
    (he : e (D.point (i, 0)) = D.point (i, 0)) : e = Homeomorph.refl D.Space := by
  have h := D.controlled hi e he continuous_id (fun _ ↦ rfl)
  ext x
  rcases x with y | ⟨j, n⟩
  · exact h y
  exact (D.walk e (i := j) (j := j) (h _) n).2

/-- One dense row suffices when there is only one row. -/
theorem rigid [Subsingleton I] {i : I} (hi : D.DenseRow i) : RigidSpace D.Space := by
  constructor
  intro e
  obtain ⟨j, hj⟩ := D.map_start e i
  rw [Subsingleton.elim j i] at hj
  exact D.determines hi e hj

/-- Evaluation at a single initial mark bounds the homeomorphism group. -/
theorem injects {i : I} (hi : D.DenseRow i) : ∃ f : (D.Space ≃ₜ D.Space) → I, Injective f := by
  choose f hf using fun e ↦ D.map_start e i
  refine ⟨f, fun e g heg ↦ ?_⟩
  have he : e.trans g.symm = Homeomorph.refl D.Space := by
    apply D.determines hi
    change g.symm (e _) = _
    rw [hf e, heg, ← hf g, g.symm_apply_apply]
  ext x
  exact g.symm_apply_eq.mp (show g.symm (e x) = x from DFunLike.congr_fun he x)

theorem countable_group [Countable I] {i : I} (hi : D.DenseRow i) :
    CountableHomeomorphismGroup D.Space := by
  obtain ⟨_, hf⟩ := D.injects hi
  exact ⟨hf.countable⟩

end Rows

end TopologyByExample.LineBridges
