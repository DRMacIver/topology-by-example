/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Family

/-!
# Restricting the space forcing to the selected labels

The four tables are kept fixed, while the points, supports and lists
are recomputed with the smaller label set. Safety, regularity and the
generic conclusion then use the original tables.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {J : ZFSet.{u}}

/-- Retain just the specified labels. -/
def select (hJ : J ∈ V) (hj : J ⊆ T.I) : SpaceData V :=
  { T with I := J, labels := hJ, ord := fun i hi ↦ T.ord i (hj hi) }

variable (hJ : J ∈ V) (hj : J ⊆ T.I)

/-- A set of points on retained labels is also a set of points in the full family. -/
theorem lift_sets (hz : z ∈ (T.select hJ hj).scheme.sets) : z ∈ T.scheme.sets := by
  obtain ⟨hv, hs⟩ := (T.select hJ hj).scheme.mem_sets.mp hz
  refine T.scheme.mem_sets.mpr ⟨hv, fun t ht ↦ ?_⟩
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hs ht)
  exact ZFSet.pair_mem_prod.mpr ⟨hj hi, hx⟩

/-- A test on a retained support only involves retained points. -/
theorem lower_sets (hr : T.Regular) (hu : u ∈ (T.select hJ hj).supports)
    (hb : β ∈ aleph1In V) (hz : z ∈ T.scheme.sets)
    (hrz : ZFSet.pair u (ZFSet.pair β z) ∈ T.rules) :
    z ∈ (T.select hJ hj).scheme.sets := by
  obtain ⟨hv, hs⟩ := T.scheme.mem_sets.mp hz
  refine (T.select hJ hj).scheme.mem_sets.mpr ⟨hv, fun t ht ↦ ?_⟩
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hs ht)
  exact ZFSet.pair_mem_prod.mpr ⟨((mem_finSubsetsIn_iff hJ).mp hu).1
    (hr.on_support _ (fin_mono hJ T.labels hj hu) β hb _ hz hrz _ hi _ hx ht), hx⟩

/-- The algebraic conditions pass to arbitrary subfamilies. -/
theorem select_regular (hr : T.Regular) : (T.select hJ hj).Regular := by
  have h {u} (hu : u ∈ (T.select hJ hj).supports) := fin_mono hJ T.labels hj hu
  refine ⟨fun _ hu _ hb _ hz he _ hi ↦ hr.on_support _ (h hu) _ hb _
    (T.lift_sets hJ hj hz) he _ (hj hi), ?_,
    fun _ hu _ hb _ hn _ hz ↦ hr.legal _ (h hu) _ hb _ hn _ (T.lift_sets hJ hj hz),
    fun _ hi ↦ hr.join _ (hj hi), fun _ hi ↦ hr.single _ (hj hi)⟩
  intro u hu β hb n hn
  obtain ⟨z, hz, he⟩ := hr.total _ (h hu) β hb n hn
  exact ⟨z, T.lower_sets hJ hj hr hu hb hz (hr.legal _ (h hu) _ hb _ hn _ hz he), he⟩

/-- The selected family is safe. -/
theorem select_safe (hm : T.Maximal J) : (T.select hJ hj).Safe := by
  let D := T.select hJ hj
  intro u hu f hf hl hc
  obtain ⟨hv, hs⟩ := (mem_powersetIn D.scheme.rows_mem).mp hf
  have hf' : f ∈ T.scheme.lists := by
    refine (mem_powersetIn T.scheme.rows_mem).mpr ⟨hv, fun t ht ↦ ?_⟩
    obtain ⟨β, hb, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hs ht)
    exact ZFSet.pair_mem_prod.mpr ⟨hb, T.lift_sets hJ hj hz⟩
  have hc' : T.scheme.Cofinal f := by
    intro α ha
    obtain ⟨β, hb, h, z, hz, he⟩ := hc α ha
    exact ⟨β, hb, h, z, T.lift_sets hJ hj hz, he⟩
  obtain ⟨γ, hg, h⟩ := hm.2.1 _ (fin_mono hJ T.labels hj hu)
    ((mem_finSubsetsIn_iff hJ).mp hu).1 _ hf' hl hc'
  refine ⟨γ, hg, fun Y hy ht α ha ↦ ?_⟩
  obtain ⟨β, hb, he, z, _, hz, hx⟩ := h _ (T.lift_sets hJ hj hy) ht _ ha
  exact ⟨β, hb, he, z, (ZFSet.pair_mem_prod.mp (hs hz)).2, hz, hx⟩

/-- The closed filter data yield large sets with small countable subsets at
every label of the original family, including omitted labels. -/
theorem all_labels {M : CTM.{u}} (T : SpaceData M.carrier) (hJ : J ∈ M.carrier)
    (hm : T.Maximal J) (hr : T.Regular) (hb : ∀ i ∈ T.I, ∃ B, T.NeighbourhoodBase i B)
    (hd : T.Restricts (T.select hJ hm.1)) (ht : ∀ i ∈ T.I, T.Detects i)
    (hb' : ∀ j ∈ J, ∃ B, (T.select hJ hm.1).NeighbourhoodBase j B)
    {G : Set ZFSet.{u}} (hg : IsGeneric (T.select hJ hm.1).poset G) (hi : i ∈ T.I) :
    T.LargeSmall (M.extend _ hg).carrier i := by
  let D := T.select hJ hm.1
  have h₁ := T.select_regular hJ hm.1 hr
  have h₂ := T.select_safe hJ hm.1 hm
  by_cases hj : i ∈ J
  · exact D.listed h₁ h₂ hb' hg hj
  obtain ⟨u, hu, f, hf, hl, hc, ho⟩ := T.obstruction D hr hb hd hm hi hj
  exact T.omitted D h₁ h₂ hb' hd (T.decreasing hb) hi hj hu hf hl hc ho (ht i hi) hg

end SpaceData

end TopologyByExample.Forcing.ENS
