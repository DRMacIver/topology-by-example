/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Charts

/-!
# The old points adjacent to a bridge

Each bridge is inseparable by disjoint neighbourhoods from
its two endpoints and from no other old point. Continuous maps
to Hausdorff targets must identify these three points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- The graph joining distinct points admitting no disjoint neighbourhoods. -/
def Adjacent {X : Type*} [TopologicalSpace X] (x y : X) :=
  x ≠ y ∧ ¬ Disjoint (𝓝 x) (𝓝 y)

namespace Adjacent

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z] {x y : X}

theorem symm (h : Adjacent x y) : Adjacent y x :=
  ⟨h.1.symm, fun d ↦ h.2 d.symm⟩

theorem push (h : Adjacent x y) {e : X → Z} (he : Continuous e) (hi : Injective e) :
    Adjacent (e x) (e y) :=
  ⟨hi.ne h.1, fun d ↦ h.2 (Filter.disjoint_of_map
    (d.mono (he.tendsto x) (he.tendsto y)))⟩

theorem agree [T2Space Z] (h : Adjacent x y) {f : X → Z} (hf : Continuous f) :
    f x = f y := by
  by_contra hn
  exact h.2 (Filter.disjoint_of_map
    ((disjoint_nhds_nhds.mpr hn).mono (hf.tendsto x) (hf.tendsto y)))

end Adjacent

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

def side (b : I × ℕ) (s : Set ℝ) : Filter Y :=
  map (D.chart b) (𝓝[s] 0)

theorem side_le (b : I × ℕ) (s : Set ℝ) : D.side b s ≤ 𝓝 (D.mark b) :=
  (D.opened b).continuous.continuousAt.continuousWithinAt

instance left_neBot (b : I × ℕ) : NeBot (D.side b (Iio 0)) := by
  unfold side
  infer_instance

instance right_neBot (b : I × ℕ) : NeBot (D.side b (Ioi 0)) := by
  unfold side
  infer_instance

variable [T2Space Y]

/-- The two endpoints are exactly the old points adjacent to a bridge. -/
theorem ends (x : Y) (b : I × ℕ) :
    Adjacent (D.base x) (D.joint b) ↔ x = D.mark b ∨ x = D.mark (step b) := by
  have := D.t1
  have hn := D.apart x b
  unfold Adjacent
  rw [D.joint_filter, disjoint_sup_right, and_iff_right (disjoint_nhds_pure hn),
    ← D.open_base.map_nhds_eq, Filter.disjoint_map D.base_injective, and_iff_right hn]
  change ¬ Disjoint (𝓝 x) (D.side b (Iio 0) ⊔ D.side (step b) (Ioi 0)) ↔ _
  constructor
  · intro h
    by_contra! he
    exact h (disjoint_sup_right.mpr
      ⟨(disjoint_nhds_nhds.mpr he.1).mono_right (D.side_le b _),
       (disjoint_nhds_nhds.mpr he.2).mono_right (D.side_le (step b) _)⟩)
  rintro (rfl | rfl) h
  · exact (NeBot.ne (inferInstance : NeBot (D.side b (Iio 0))))
      ((disjoint_sup_right.mp h).1.symm.eq_bot_of_le (D.side_le b _))
  exact (NeBot.ne (inferInstance : NeBot (D.side (step b) (Ioi 0))))
    ((disjoint_sup_right.mp h).2.symm.eq_bot_of_le (D.side_le (step b) _))

theorem previous (b : I × ℕ) : Adjacent (D.point b) (D.joint b) :=
  (D.ends _ b).mpr (.inl rfl)

theorem following (b : I × ℕ) : Adjacent (D.point (step b)) (D.joint b) :=
  (D.ends _ b).mpr (.inr rfl)

end Rows

end TopologyByExample.LineBridges
