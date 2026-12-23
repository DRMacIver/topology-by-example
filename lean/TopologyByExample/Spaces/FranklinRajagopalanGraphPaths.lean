/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseGraphPaths
public import TopologyByExample.Spaces.CountablyCompactChains
public import TopologyByExample.Spaces.DoubledTowerPoint
import TopologyByExample.Axioms.TowerNumber

/-!
# Paths in the graphs over the Franklin–Rajagopalan plank and its chains

Every index of the Franklin–Rajagopalan space is the limit of a sequence of natural numbers. For
the sets `T γ \ T α` with `γ < α` in the tower are too few to form a tower, so they have an
infinite pseudo-intersection. Hence the plank, its chains and the space of two compact spaces glued
along the indices each have a countable set whose sequential closure is the whole space. So the
graphs on dense sets in these spaces are path connected and locally path connected.

## Main results

* `TopologyByExample.FranklinRajagopalan.exists_tendsto_nat_index`
* `TopologyByExample.FranklinRajagopalan.plank_graph_paths`
* `TopologyByExample.FranklinRajagopalanChain.graph_paths`
* `TopologyByExample.HalfFranklinRajagopalanChain.graph_paths`
* `TopologyByExample.DoubledTowerPoint.graph_paths`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace FranklinRajagopalan

/-- Every index is the limit of a sequence of natural numbers. -/
theorem exists_tendsto_nat_index (i : Index) :
    ∃ v : ℕ → ℕ, Tendsto (fun n ↦ nat (v n)) atTop (𝓝 (index i)) := by
  let T : Iio i → Set ℕ := fun γ ↦ cotower i \ cotower γ
  obtain ⟨Y, hY, hYi, hYT⟩ : ∃ Y : Set ℕ, Y.Infinite ∧ Y ⊆ cotower i ∧
      ∀ γ < i, (Y ∩ cotower γ).Finite := by
    by_cases hi : Nonempty (Iio i)
    · by_contra! hno
      have hT : IsTower T := {
        infinite := fun γ ↦ infinite_cotower_sdiff γ.property
        almostSubset_of_le := fun γ δ h ↦ by
          rw [almostSubset_iff]
          refine (almostSubset_iff.mp (cotower_almostSubset (Subtype.coe_le_coe.mpr h))).subset ?_
          rintro n ⟨⟨hn, hd⟩, hc⟩
          exact ⟨by_contra fun h ↦ hc ⟨hn, h⟩, hd⟩
        infinite_sdiff_of_lt := fun γ δ h ↦ by
          have hf := almostSubset_iff.mp (cotower_almostSubset δ.property.le)
          refine ((infinite_cotower_sdiff (Subtype.coe_lt_coe.mpr h)).sdiff hf).mono ?_
          rintro n ⟨⟨hn, hc⟩, hd⟩
          have hni : n ∈ cotower i := by_contra fun h ↦ hd ⟨hn, h⟩
          exact ⟨⟨hni, hc⟩, fun h ↦ h.2 hn⟩
        exists_not_almostSubset := fun Y hY ↦ by
          by_contra! h
          obtain ⟨γ⟩ := hi
          have hZ : (Y ∩ cotower i).Infinite := by
            refine (hY.sdiff (almostSubset_iff.mp (h γ))).mono fun n hn ↦ ?_
            exact ⟨hn.1, (by_contra fun k ↦ hn.2 ⟨hn.1, k⟩ : n ∈ T γ).1⟩
          obtain ⟨δ, hδ, hinf⟩ := hno _ hZ inter_subset_right
          refine hinf ((almostSubset_iff.mp (h ⟨δ, hδ⟩)).subset ?_)
          rintro n ⟨⟨hn, -⟩, hd⟩
          exact ⟨hn, fun k ↦ k.2 hd⟩ }
      exact ((towerLength_le_type hT).trans_lt (Ordinal.typein_lt_type (· < ·) i)).ne
        (Ordinal.type_toType _).symm
    · exact ⟨cotower i, infinite_cotower i, Subset.rfl, fun γ hγ ↦ (hi ⟨⟨γ, hγ⟩⟩).elim⟩
  let e := hY.natEmbedding
  refine ⟨fun n ↦ e n, (hasBasis_nhds_index i).tendsto_right_iff.mpr ?_⟩
  rintro ⟨g, F⟩ hg
  have hfin : {n | (e n : ℕ) ∈ (Y ∩ lowCotower g) ∪ F}.Finite := by
    refine Finite.preimage ((Subtype.val_injective.comp e.injective).injOn) (Finite.union ?_
      F.finite_toSet)
    induction g with
    | bot => simp
    | coe γ => simpa using hYT γ (WithBot.coe_lt_coe.mp hg)
  filter_upwards [Nat.cofinite_eq_atTop ▸ hfin.compl_mem_cofinite] with n hn
  rw [nat_mem_basic]
  exact ⟨hYi (e n).property, fun h ↦ hn (.inl ⟨(e n).property, h⟩), fun h ↦ hn (.inr h)⟩

private theorem seqClosure_range_nat : seqClosure (range nat) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  cases x with
  | nat n => exact subset_seqClosure ⟨n, rfl⟩
  | index i =>
    obtain ⟨v, hv⟩ := exists_tendsto_nat_index i
    exact ⟨_, fun n ↦ ⟨v n, rfl⟩, hv⟩

/-- The plank has a countable set whose sequential closure is the whole space. -/
theorem exists_countable_seqClosure_plank :
    ∃ S : Set (FranklinRajagopalan × OnePoint FranklinRajagopalan),
      S.Countable ∧ seqClosure S = univ := by
  refine ⟨range nat ×ˢ insert OnePoint.infty ((↑) '' range nat),
    (countable_range _).prod (((countable_range _).image _).insert _), ?_⟩
  refine eq_univ_of_forall fun ⟨x, y⟩ ↦ ?_
  obtain ⟨u, hu, hux⟩ := seqClosure_range_nat.symm ▸ mem_univ x
  have hy : ∃ w : ℕ → OnePoint FranklinRajagopalan,
      (∀ n, w n ∈ insert OnePoint.infty ((↑) '' range nat)) ∧ Tendsto w atTop (𝓝 y) := by
    induction y using OnePoint.rec with
    | infty => exact ⟨fun _ ↦ OnePoint.infty, fun _ ↦ mem_insert _ _, tendsto_const_nhds⟩
    | coe y =>
      obtain ⟨w, hw, hwy⟩ := seqClosure_range_nat.symm ▸ mem_univ y
      exact ⟨fun n ↦ w n, fun n ↦ .inr ⟨_, hw n, rfl⟩,
        (OnePoint.continuous_coe.tendsto y).comp hwy⟩
  obtain ⟨w, hw, hwy⟩ := hy
  exact ⟨fun n ↦ (u n, w n), fun n ↦ ⟨hu n, hw n⟩, hux.prodMk_nhds hwy⟩

/-- The graph on a dense set in the plank is path connected and locally path connected. -/
theorem plank_graph_paths :
    PathConnectedSpace (DenseGraph.onDense (FranklinRajagopalan × OnePoint FranklinRajagopalan)) ∧
      LocallyPathConnectedSpace
        (DenseGraph.onDense (FranklinRajagopalan × OnePoint FranklinRajagopalan)) :=
  DenseGraph.paths_of_seqClosure exists_countable_seqClosure_plank

end FranklinRajagopalan

/-- A space covered by a countable set and countably many continuous images of a space with a
countable sequentially dense set has such a set. -/
private theorem exists_seqClosure_of_charts {X Y ι : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [Countable ι] (h : ∃ S : Set Y, S.Countable ∧ seqClosure S = univ)
    {f : ι → Y → X} (hf : ∀ n, Continuous (f n)) {E : Set X} (hE : E.Countable)
    (hc : ∀ x, x ∈ E ∨ ∃ n y, f n y = x) : ∃ S : Set X, S.Countable ∧ seqClosure S = univ := by
  obtain ⟨S, hS, hd⟩ := h
  refine ⟨E ∪ ⋃ n, f n '' S, hE.union (countable_iUnion fun n ↦ hS.image _),
    eq_univ_of_forall fun x ↦ ?_⟩
  rcases hc x with hx | ⟨n, y, rfl⟩
  · exact subset_seqClosure (.inl hx)
  · obtain ⟨u, hu, ht⟩ := hd.symm ▸ mem_univ y
    exact ⟨fun k ↦ f n (u k), fun k ↦ .inr (mem_iUnion.mpr ⟨n, _, hu k, rfl⟩),
      ((hf n).tendsto y).comp ht⟩

namespace FranklinRajagopalanChain

/-- The graph on a dense set in the Franklin–Rajagopalan chain is path connected and locally path
connected. -/
theorem graph_paths : PathConnectedSpace (DenseGraph.onDense FranklinRajagopalanChain) ∧
    LocallyPathConnectedSpace (DenseGraph.onDense FranklinRajagopalanChain) := by
  refine DenseGraph.paths_of_seqClosure (exists_seqClosure_of_charts
    FranklinRajagopalan.exists_countable_seqClosure_plank (f := data.chart) data.continuous_chart
    (E := {.neg, .pos}) (to_countable _) fun x ↦ ?_)
  obtain ⟨_ | _ | ⟨n, y⟩, rfl⟩ := data.surjective_quotient x
  · exact .inl (.inl rfl)
  · exact .inl (.inr rfl)
  · exact .inr ⟨n, y, rfl⟩

end FranklinRajagopalanChain

namespace HalfFranklinRajagopalanChain

open FranklinRajagopalanChain

/-- The graph on a dense set in the half Franklin–Rajagopalan chain is path connected and locally
path connected. -/
theorem graph_paths : PathConnectedSpace (DenseGraph.onDense HalfFranklinRajagopalanChain) ∧
    LocallyPathConnectedSpace (DenseGraph.onDense HalfFranklinRajagopalanChain) := by
  refine DenseGraph.paths_of_seqClosure (exists_seqClosure_of_charts
    FranklinRajagopalan.exists_countable_seqClosure_plank (ι := Ici (0 : ℤ))
    (f := fun n y ↦ ⟨data.chart n y, data.chart_mem_half n.property y⟩)
    (fun n ↦ (data.continuous_chart n).subtype_mk _)
    (E := {⟨.pos, data.pos_mem_half⟩}) (countable_singleton _) ?_)
  rintro ⟨_, _ | _ | ⟨n, y⟩, h, rfl⟩
  · exact h.elim
  · exact .inl rfl
  · exact .inr ⟨⟨n, h⟩, y, rfl⟩

end HalfFranklinRajagopalanChain

namespace DoubledTowerPoint

open FranklinRajagopalan SeamedSheets

/-- The graph on a dense set in the space of two compact Franklin–Rajagopalan spaces glued along
the indices is path connected and locally path connected. -/
theorem graph_paths : PathConnectedSpace (DenseGraph.onDense DoubledTowerPoint) ∧
    LocallyPathConnectedSpace (DenseGraph.onDense DoubledTowerPoint) := by
  let S : Set (OnePoint FranklinRajagopalan) := insert OnePoint.infty ((↑) '' range nat)
  refine DenseGraph.paths_of_seqClosure ⟨⋃ l : Bool, ofBase indices l '' S,
    countable_iUnion fun l ↦ (((countable_range _).image _).insert _).image _,
    eq_univ_of_forall fun q ↦ ?_⟩
  have hS (l : Bool) {x} (hx : x ∈ S) : ofBase indices l x ∈ ⋃ l : Bool, ofBase indices l '' S :=
    mem_iUnion.mpr ⟨l, x, hx, rfl⟩
  rcases hq : q.label with _ | l
  · obtain ⟨i, hi⟩ := (label_eq_none_iff q).1 hq
    obtain ⟨v, hv⟩ := exists_tendsto_nat_index i
    refine ⟨fun n ↦ ofBase indices true (nat (v n) : OnePoint _),
      fun n ↦ hS true (.inr ⟨_, ⟨v n, rfl⟩, rfl⟩), tendsto_nhds ?_ (.inl hq)⟩
    rw [← hi]
    exact (OnePoint.continuous_coe.tendsto _).comp hv
  · rw [eq_ofBase_of_label hq]
    refine subset_seqClosure (hS l ?_)
    have hn : q.base ∉ indices := fun h ↦ by simp [(label_eq_none_iff q).2 h] at hq
    generalize q.base = x at hn
    induction x using OnePoint.rec with
    | infty => exact mem_insert _ _
    | coe x =>
      cases x with
      | nat n => exact .inr ⟨_, ⟨n, rfl⟩, rfl⟩
      | index i => exact (hn ⟨i, rfl⟩).elim

end DoubledTowerPoint

end TopologyByExample
