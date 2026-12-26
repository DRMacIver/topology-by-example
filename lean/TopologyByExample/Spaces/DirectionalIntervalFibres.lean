/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalLinked

/-!
# The ordinary cube inside a power

The level projection is the Hausdorff reflection. Its section is also intrinsic,
since it chooses the point in each fibre linked to all the others.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

variable {ι : Type*}

/-- Project each coordinate to its level. -/
def cube (x : ι → Space) (i : ι) : I := level (x i)

/-- Choose central points in every coordinate. -/
def sectionMap (x : ι → I) (i : ι) : Space := center (x i)

theorem continuous_cube : Continuous (cube (ι := ι)) :=
  continuous_pi fun i ↦ continuous_level.comp (continuous_apply i)

theorem continuous_sectionMap : Continuous (sectionMap (ι := ι)) :=
  continuous_pi fun i ↦ embedding_center.continuous.comp (continuous_apply i)

theorem cube_sectionMap (x : ι → I) : cube (sectionMap x) = x :=
  funext fun _ ↦ level_center _

/-- Each power contains an ordinary cube as a retract. -/
theorem embedding_sectionMap : IsEmbedding (sectionMap (ι := ι)) :=
  Function.LeftInverse.isEmbedding cube_sectionMap continuous_cube continuous_sectionMap

/-- Simultaneous convergence to the chosen centre in every coordinate. -/
theorem linked_section (x : ι → Space) : Linked x (sectionMap (cube x)) := by
  choose u hu hv using fun i ↦ linked_center (x i)
  exact ⟨fun n i ↦ u i n, tendsto_pi_nhds.mpr hu, tendsto_pi_nhds.mpr hv⟩

/-- Maps into Hausdorff spaces are constant on each fibre. -/
theorem eq_of_cube {Y : Type*} [TopologicalSpace Y] [T2Space Y] {f : (ι → Space) → Y}
    (hf : Continuous f) {x y : ι → Space} (h : cube x = cube y) : f x = f y := by
  have hx := ((linked_section x).map hf).eq
  rw [h] at hx
  exact hx.trans ((linked_section y).map hf).eq.symm

/-- The unique point linked to all members of a fibre is its centre. -/
theorem eq_section_of_linked {x : ι → Space} (h : ∀ y, cube y = cube x → Linked y x) :
    x = sectionMap (cube x) := by
  classical
  funext i
  apply eq_center_of_linked
  intro q hq
  have hc : cube (Function.update x i q) = cube x := by
    funext j
    by_cases e : j = i
    · subst j
      simpa [cube] using hq
    simp [cube, Function.update_of_ne e]
  simpa using (h _ hc).map (continuous_apply i)

/-- Every homeomorphism carries centres to centres. -/
theorem map_section (e : (ι → Space) ≃ₜ (ι → Space)) (u : ι → I) :
    e (sectionMap u) = sectionMap (cube (e (sectionMap u))) := by
  apply eq_section_of_linked
  intro y hy
  have hc : cube (e.symm y) = u := by
    simpa [cube_sectionMap] using eq_of_cube (continuous_cube.comp e.symm.continuous) hy
  simpa [hc] using (linked_section (e.symm y)).map e.continuous

end TopologyByExample.DirectionalInterval
