/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Tail
public import TopologyByExample.Slices.Dispersion.Rise
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# Contraction and embedded arcs to the extra point

Take the coordinatewise maximum with a path whose finite support escapes every
bounded stage. The resulting homotopy fixes the extra point. A clock coordinate
chosen off the initial support makes each individual path an embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section
open Set Filter Topology Function
open scoped unitInterval

namespace TopologyByExample.PilotTail

open Space

/-- Every stage before the endpoint uses only finitely many coordinates. -/
theorem rise_finite (k : ℕ) (t : I) (ht : t ≠ 1) :
    (support fun i ↦ rise k i t).Finite := by
  obtain ⟨n, hn⟩ := rise_bound k (isCompact_singleton (x := t)) (Ne.symm ht)
  exact (finite_Iio n).subset fun i hi ↦ lt_of_not_ge fun h ↦ hi (hn t rfl i h)

/-- Coordinatewise enlargement before the final time. -/
def enlarge (k : ℕ) (t : I) (ht : t ≠ 1) (x : Y) : Y :=
  ⟨fun i ↦ max (x.val i) (rise k i t),
    (x.property.union (rise_finite k t ht)).subset (by
      intro i hi
      by_contra hn
      have hx : x.val i = 0 := Classical.byContradiction fun h ↦ hn (Or.inl h)
      have hr : rise k i t = 0 := Classical.byContradiction fun h ↦ hn (Or.inr h)
      exact hi (by simp [hx, hr]))⟩

/-- Enlargement cannot take a point into a stage it has left. -/
theorem enlarge_out (k : ℕ) (t : I) (ht : t ≠ 1) {x : Y} {n : ℕ} (hx : x ∉ E n) :
    enlarge k t ht x ∉ E n := by
  intro he
  apply hx
  intro i hi
  have le : x.val i ≤ (enlarge k t ht x).val i := le_max_left _ _
  rw [he i hi] at le
  exact le_antisymm le (x.val i).property.1

open Classical in
/-- A contraction onto the extra point that preserves each tail neighbourhood. -/
def escape (k : ℕ) (t : I) : Space → Space
  | vertex => vertex
  | pt x => if h : t = 1 then vertex else pt (enlarge k t h x)

/-- Enlargement starts at the original point. -/
theorem escape_zero (k : ℕ) (x : Space) : escape k 0 x = x := by
  cases x with
  | vertex => rfl
  | pt x =>
    rw [escape, dite_eq_right zero_ne_one]
    congr 1
    apply Subtype.ext
    funext i
    exact (congrArg (max (x.val i)) (rise_zero k i)).trans
      (max_eq_left (show (0 : I) ≤ x.val i from (x.val i).property.1))

/-- The last time sends all points to the vertex. -/
theorem escape_one (k : ℕ) (x : Space) : escape k 1 x = vertex := by
  cases x <;> simp [escape]

/-- The homotopy preserves all canonical vertex neighbourhoods. -/
theorem escape_tail (k n : ℕ) (t : I) {x : Space} (hx : x ∈ (pt '' E n)ᶜ) :
    escape k t x ∈ (pt '' E n)ᶜ := by
  cases x with
  | vertex => exact hx
  | pt x =>
    rw [escape]
    split
    · simp
    · rintro ⟨z, hz, he⟩
      have hh := pt_injective he
      exact enlarge_out _ _ _ (fun h ↦ hx (mem_image_of_mem _ h)) (hh ▸ hz)

private theorem escape_at_end (k : ℕ) (x : Space) :
    ContinuousAt (fun p : I × Space ↦ escape k p.1 p.2) (1, x) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  change escape k 1 x ∈ U at hx
  rw [escape_one] at hx
  obtain ⟨n, hn⟩ := ((isOpen_iff U).mp hu).2 hx
  have ho : IsOpen {p : I × Space | (0 : I) < rise k n p.1} :=
    isOpen_lt continuous_const ((continuous_rise k n).comp continuous_fst)
  apply Filter.mem_of_superset (ho.mem_nhds (x := (1, x)) (by
    change (0 : I) < rise k n 1
    rw [rise_one]
    exact zero_lt_one))
  rintro ⟨t, y⟩ ht
  change escape k t y ∈ U
  cases y with
  | vertex => exact hx
  | pt y =>
    rw [escape]
    split
    · exact hx
    · rename_i ht'
      apply hn
      intro he
      have h : (0 : I) < (enlarge k t ht' y).val n :=
        lt_of_lt_of_le (show (0 : I) < rise k n t from ht) (le_max_right _ _)
      exact (ne_of_gt h) (he n le_rfl)

/-- Continuity holds jointly, including over the vertex and at time one. -/
theorem continuous_escape (k : ℕ) :
    Continuous (fun p : I × Space ↦ escape k p.1 p.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, z⟩
  by_cases ht : t = 1
  · subst t
    exact escape_at_end k z
  cases z with
  | vertex =>
    apply tendsto_nhds.mpr
    intro U hu h
    obtain ⟨n, hn⟩ := ((isOpen_iff U).mp hu).2 h
    have ho := (isOpen_tail n).preimage (continuous_snd (X := I))
    apply Filter.mem_of_superset (ho.mem_nhds (x := (t, vertex)) (by simp))
    intro p hp
    have he := escape_tail k n p.1 (x := p.2) hp
    change escape k p.1 p.2 ∈ U
    generalize escape k p.1 p.2 = y at he ⊢
    cases y with
    | vertex => exact h
    | pt y => exact hn _ fun e ↦ he (mem_image_of_mem _ e)
  | pt x =>
    have ho := (isOpen_compl_singleton (x := (1 : I))).isOpenEmbedding_subtypeVal
    apply ((ho.prodMap isOpenEmbedding_pt).continuousAt_iff
      (x := (⟨t, ht⟩, x)) (g := fun p ↦ escape k p.1 p.2)).mp
    have he : Continuous (fun p : ↥({(1 : I)}ᶜ : Set I) × Y ↦
        enlarge k p.1.val p.1.property p.2) := by
      apply Continuous.subtype_mk
      apply continuous_pi
      intro i
      exact ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_snd)).max
        ((continuous_rise k i).comp (continuous_subtypeVal.comp continuous_fst))
    apply (isOpenEmbedding_pt.continuous.comp he).continuousAt.congr
    filter_upwards with p
    exact (show escape k p.1.val (pt p.2) = _ by
      rw [escape, dite_eq_right (show p.1.val ≠ 1 from p.1.property)]
      rfl).symm

/-- The escape homotopy contracts the whole space. -/
theorem contractibleSpace : ContractibleSpace Space :=
  ⟨⟨{
    toFun := ContinuousMap.const Space ()
    invFun := ContinuousMap.const Unit vertex
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ escape 0 (unitInterval.symm p.1) p.2,
        (continuous_escape 0).comp
          ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd)⟩
      map_zero_left := fun x ↦ by simpa using escape_one 0 x
      map_one_left := fun x ↦ by simpa using escape_zero 0 x
    }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩
  }⟩⟩

end TopologyByExample.PilotTail
