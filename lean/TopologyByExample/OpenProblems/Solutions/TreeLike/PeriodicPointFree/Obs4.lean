/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Obs3

/-!
# Observables on the punctured fibre, part 4: cells of the itinerary space

The level-`k` cell of a point `κ` of the itinerary space records, for the first `k` times `t`,
the level-`k` index of the E-part of `κ t` (a thread of `E`, whose level-`k` coordinate is
`2 J / N k`) and the bit of `κ t`. Cells are locally constant (`continuous_cell`), each level
refines the previous one (`cell_eq_of_cell_succ_eq`), and together they separate points
(`eq_of_forall_cell_eq`). Finally, the level-`k` cell of the itinerary of a point `y` of `E'` of
depth at most `k` depends only on the coordinates of `y` up to level `3 k`
(`cell_itinMap_eq`): along the first `k` steps the depth grows by at most one per step, and the
data read at level `k` only involve coordinates up to the depth plus `k`.

The construction is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-- A continuous map into a discrete space is locally constant. -/
theorem eventually_eq_of_continuous {X β : Type*} [TopologicalSpace X] [TopologicalSpace β]
    [DiscreteTopology β] {f : X → β} (hf : Continuous f) (x : X) :
    ∀ᶠ x' in 𝓝 x, f x' = f x := by
  have := hf.tendsto x
  rw [nhds_discrete β, tendsto_pure] at this
  exact this

/-- The level-`k` index, as an element of `Fin (N k + 1)`. -/
def Jcell (k : ℕ) (x : Base) : Fin (N k + 1) := ⟨min (Jlev k x) (N k), by omega⟩

/-- The level-`k` index only depends on the level-`k` coordinate. -/
theorem Jcell_congr {k : ℕ} {x x' : Base} (h : x.val k = x'.val k) : Jcell k x = Jcell k x' := by
  simp only [Jcell, Jlev, h]

/-- On `E`, equal level-`k` indices mean equal level-`k` coordinates. -/
theorem coord_eq_of_Jcell_eq {k : ℕ} {x x' : Base} (hx : x ∈ E) (hx' : x' ∈ E)
    (h : Jcell k x = Jcell k x') : x.val k = x'.val k := by
  apply coord_eq_of_Jlev_eq hx hx'
  have h1 := (coord_eq_Jlev hx k).2
  have h2 := (coord_eq_Jlev hx' k).2
  have := congrArg Fin.val h
  simp only [Jcell] at this
  omega

/-- The level-`k` cell of a point of the itinerary space: for each of the first `k` times, the
level-`k` index of the E-part and the bit. -/
def cell (k : ℕ) (κ : ItinSpace gE obs) : Fin k → Fin (N k + 1) × Bool :=
  fun t ↦ (Jcell k (κ.val t).fst, (κ.val t).snd)

/-- Cells are locally constant. -/
theorem continuous_cell (k : ℕ) : Continuous (cell k) := by
  refine continuous_of_eventually_eq fun κ ↦ ?_
  have hall : ∀ t : Fin k, ∀ᶠ κ' in 𝓝 κ, cell k κ' t = cell k κ t := fun t ↦ by
    have hfst : Continuous fun κ' : ItinSpace gE obs ↦ (κ'.val t).fst :=
      continuous_fst.comp ((continuous_apply _).comp continuous_subtypeVal)
    have hsnd : Continuous fun κ' : ItinSpace gE obs ↦ (κ'.val t).snd :=
      continuous_snd.comp ((continuous_apply _).comp continuous_subtypeVal)
    have h1 := (hfst.tendsto κ).eventually
      (eventually_coord_eq (κ.val t).fst (fst_mem_E κ t) k)
    filter_upwards [h1, eventually_eq_of_continuous hsnd κ] with κ' h1 h2
    simp only [cell]
    rw [Jcell_congr (h1 (fst_mem_E κ' t) k le_rfl), h2]
  filter_upwards [Filter.eventually_all.mpr hall] with κ' h
  exact funext h

/-- Each level of cells refines the previous one. -/
theorem cell_eq_of_cell_succ_eq {k : ℕ} {κ κ' : ItinSpace gE obs}
    (h : cell (k + 1) κ = cell (k + 1) κ') : cell k κ = cell k κ' := by
  funext t
  have ht := congrFun h (Fin.castSucc t)
  simp only [cell, Prod.mk.injEq, Fin.val_castSucc] at ht
  simp only [cell]
  refine Prod.ext (Jcell_congr ?_) ht.2
  exact coord_eq_of_le (coord_eq_of_Jcell_eq (fst_mem_E κ t) (fst_mem_E κ' t) ht.1)
    (Nat.le_succ k)

/-- Cells separate the points of the itinerary space. -/
theorem eq_of_forall_cell_eq {κ κ' : ItinSpace gE obs} (h : ∀ k, cell k κ = cell k κ') :
    κ = κ' := by
  apply Subtype.ext
  funext t
  have hK := congrFun (h (t + 1)) ⟨t, by omega⟩
  simp only [cell, Prod.mk.injEq] at hK
  refine Prod.ext ?_ hK.2
  apply Subtype.ext
  funext i
  have hI := congrFun (h (max i t + 1)) ⟨t, by omega⟩
  simp only [cell, Prod.mk.injEq] at hI
  exact coord_eq_of_le (coord_eq_of_Jcell_eq (fst_mem_E κ t) (fst_mem_E κ' t) hI.1)
    (by omega)

/-! ### Determination -/

/-- The base map raises the depth by at most one on `E'`. -/
theorem depth_gmap_le {x : Base} (hx : x ∈ E) (hne : x ≠ e) : depth (gmap x) ≤ depth x + 1 := by
  by_cases h : IsRm x
  · rw [depth_gmap_of_isRm hx hne h]
  · rw [depth_gmap_of_not_isRm hx hne h]
    omega

/-- Along an orbit in `E'` the depth grows by at most one per step. -/
theorem depth_iterate_le (y : E') (t : ℕ) : depth (gE^[t] y).val ≤ depth y.val + t := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Function.iterate_succ_apply', gE_val]
    have := depth_gmap_le (gE^[t] y).property.1 (gE^[t] y).property.2
    omega

/-- **Determination.** The level-`k` cell of the itinerary of a point of depth at most `k`
depends only on its coordinates up to level `3 k`. -/
theorem cell_itinMap_eq {k : ℕ} {y y' : E'} (hd : depth y.val ≤ k)
    (h : ∀ i ≤ 3 * k, y.val.val i = y'.val.val i) :
    cell k (itinMap gE.continuous continuous_obs y) =
      cell k (itinMap gE.continuous continuous_obs y') := by
  funext t
  set x := (gE^[t.val] y).val
  set x' := (gE^[t.val] y').val
  have hxx : ∀ i ≤ 3 * k, x'.val i = x.val i := fun i hi ↦ by
    simp only [x, x', iterate_gE_val, iterate_gmap_apply, h i hi]
  have hdx : depth x ≤ k + t.val := (depth_iterate_le y t.val).trans (by omega)
  have htk := t.isLt
  have hlow : ∀ i ≤ depth x + 1, x'.val i = x.val i := fun i hi ↦ hxx i (by omega)
  have hx := (gE^[t.val] y).property
  have hdep : depth x' = depth x := depth_eq_of_coord_eq hx.1 hx.2 hlow
  have hj : jIdx x' = jIdx x := jIdx_eq_of_coord_eq hx.1 hx.2 hlow
  change (Jcell k (obs (gE^[t.val] y)).fst, (obs (gE^[t.val] y)).snd) =
    (Jcell k (obs (gE^[t.val] y')).fst, (obs (gE^[t.val] y')).snd)
  simp only [obs, obsE]
  change (Jcell k (if jIdx x = deg (depth x) / 2 then e else theta (depth x) x),
      bitOf (depth x) (jIdx x)) =
    (Jcell k (if jIdx x' = deg (depth x') / 2 then e else theta (depth x') x'),
      bitOf (depth x') (jIdx x'))
  rw [hdep, hj]
  refine Prod.ext (Jcell_congr ?_) rfl
  split_ifs
  · rfl
  · rw [theta_apply, theta_apply, hxx (depth x + k) (by omega)]

end TopologyByExample.TreeLike.PeriodicPointFree
