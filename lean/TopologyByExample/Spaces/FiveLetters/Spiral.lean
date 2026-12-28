/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Walk
public import TopologyByExample.Spaces.Octagon.CircleTopology

/-!
# Lifts of the winding maps on the cuffs

After a full revolution of the input, the initial letter is changed
by the multiplicity power of the permutation. If that power is trivial
we can use the angular coordinate modulo one turn. A supplementary real
coordinate permits the extra winding across the annuli.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters.Circle

open CWOctagon CWOctagon.Bridge

variable (g : Perm Letter)

theorem walk_fibre (t : ℝ) (y : Cover g) (hy : proj g y = wrap t) :
    ∃ s, walk g s t = y := by
  obtain ⟨F, ht, hf⟩ := ((covering g).existsUnique_continuousMap_lifts wrap t y hy).exists
  obtain ⟨s, hs⟩ := fibre_zero g (F 0) ((congrFun hf 0).trans wrap_zero)
  have he : (walk g s : ℝ → Cover g) = F :=
    (covering g).eq_of_comp_eq (walk g s).continuous F.continuous
      ((funext (proj_walk g s)).trans hf.symm) 0 ((walk_zero g s).trans hs)
  exact ⟨s, (congrFun he t).trans ht⟩

theorem walk_inj (t : ℝ) : Injective fun s ↦ walk g s t := by
  intro s u h
  have he := (covering g).eq_of_comp_eq (walk g s).continuous (walk g u).continuous
    ((funext (proj_walk g s)).trans (funext (proj_walk g u)).symm) t h
  have h₀ := congrFun he 0
  rwa [walk_zero, walk_zero, left.injEq] at h₀

variable {g} {p : ℕ} (hp : g ^ p = 1) (s : Letter)

include hp in
theorem spiral_periodic (v : ℝ) : Periodic (fun t : ℝ ↦ walk g s (p * t + v)) 1 := by
  intro t
  dsimp only
  rw [mul_add, mul_one, add_right_comm, walk_nat, hp, Perm.one_apply]

theorem wrap_quotient : IsQuotientMap (Prod.map wrap (id : ℝ → ℝ)) := by
  have ho : IsOpenMap wrap := (AddCircle.isCoveringMap_coe (1 : ℝ)).isOpenMap
  refine (ho.prodMap IsOpenMap.id).isQuotientMap
    (wrap.continuous.prodMap continuous_id) ?_
  rintro ⟨x, v⟩
  obtain ⟨t, -, rfl⟩ := wrap_surj x
  exact ⟨(t, v), rfl⟩

/-- The lift of a winding map with a possible further turn. -/
def spiral : C(Turn × ℝ, Cover g) where
  toFun z := (spiral_periodic hp s z.2).lift z.1
  continuous_toFun := by
    apply wrap_quotient.continuous_iff.mpr
    change Continuous fun z : ℝ × ℝ ↦ walk g s (p * z.1 + z.2)
    fun_prop

theorem spiral_wrap (t v : ℝ) : spiral hp s (wrap t, v) = walk g s (p * t + v) := rfl

@[simp] theorem proj_spiral (x : Turn) (v : ℝ) :
    proj g (spiral hp s (x, v)) = wind p x + wrap v := by
  obtain ⟨t, -, rfl⟩ := wrap_surj x
  rw [spiral_wrap, proj_walk, wrap_add, wind_wrap]

@[simp] theorem spiral_zero : spiral hp s (0, 0) = left s := by
  rw [← wrap_zero, spiral_wrap, mul_zero, add_zero, walk_zero]

theorem spiral_int (x : Turn) (q : ℤ) :
    spiral hp s (x, q) = spiral hp ((g ^ q) s) (x, 0) := by
  obtain ⟨t, -, rfl⟩ := wrap_surj x
  rw [spiral_wrap, spiral_wrap, walk_int, add_zero]

include hp in
theorem spiral_fibre (x : Turn) (y : Cover g) (hy : proj g y = wind p x) :
    ∃ u, spiral hp u (x, 0) = y := by
  obtain ⟨t, -, rfl⟩ := wrap_surj x
  rw [wind_wrap] at hy
  obtain ⟨u, hu⟩ := walk_fibre g _ y hy
  exact ⟨u, by rw [spiral_wrap, add_zero, hu]⟩

theorem spiral_inj (x : Turn) : Injective fun u ↦ spiral hp u (x, 0) := by
  obtain ⟨t, -, rfl⟩ := wrap_surj x
  exact walk_inj g _

end TopologyByExample.FiveLetters.Circle
