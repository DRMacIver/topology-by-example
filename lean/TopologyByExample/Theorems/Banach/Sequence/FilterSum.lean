/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cofinite
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Absorption of coordinates by filter null spaces

For a free filter `ℱ`, functions tending to zero along `ℱ` absorb any finite
number of unrestricted coordinates, in the pointwise topology. If the filter
is strictly finer than the cofinite filter, even countably many unrestricted
coordinates can be included. Here it suffices to have a distinguished zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology Set Cardinal

namespace TopologyByExample.Banach

universe u v

variable {ι : Type u} {κ : Type v} {ℱ : Filter ι}

/-- An infinite set can absorb countably many extra indices. -/
theorem nonempty_sum_equiv_of_countable [Infinite ι] [Countable κ] :
    Nonempty (ι ⊕ κ ≃ ι) := by
  rw [← lift_mk_eq', mk_sum, lift_add, lift_lift, lift_lift, lift_umax.{u, v}]
  have hι : ℵ₀ ≤ lift.{v} #ι := aleph0_le_lift.mpr (aleph0_le_mk ι)
  exact add_eq_left hι ((lift_le.mpr mk_le_aleph0).trans (lift_aleph0.trans_le hι))

/-- If the filter is strictly finer than the cofinite filter, a countable
set of new coordinates can be inserted outside a filter-large set. -/
theorem exists_sum_equiv_map_eq_of_lt_cofinite [Countable κ] (h : ℱ < cofinite) :
    ∃ e : ι ⊕ κ ≃ ι, map (e ∘ Sum.inl) ℱ = ℱ := by
  classical
  obtain ⟨s, hs, hcof⟩ : ∃ s ∈ ℱ, s ∉ @cofinite ι := by
    by_contra! h'
    exact h.not_ge (fun {_} hs ↦ h' _ hs)
  have hi : (sᶜ : Set ι).Infinite := hcof
  let := hi.to_subtype
  obtain ⟨d⟩ := nonempty_sum_equiv_of_countable (ι := ↥(sᶜ)) (κ := κ)
  let b := Equiv.Set.sumCompl s
  let e := (Equiv.sumCongr b.symm (Equiv.refl κ)).trans
    ((Equiv.sumAssoc _ _ _).trans ((Equiv.sumCongr (Equiv.refl _) d).trans b))
  refine ⟨e, (map_congr (m₂ := id) ?_).trans map_id⟩
  filter_upwards [hs] with i hi
  change b ((Equiv.sumCongr (Equiv.refl _) d) (Equiv.sumAssoc _ _ _
    (Sum.inl (b.symm i)))) = i
  rw [show b.symm i = Sum.inl ⟨i, hi⟩ from Equiv.Set.sumCompl_symm_apply_of_mem hi]
  rfl

/-- Inserting finitely many coordinates preserves the cofinite filter. -/
theorem map_inl_cofinite_eq [Finite κ] (e : ι ⊕ κ ≃ ι) :
    map (e ∘ Sum.inl) cofinite = cofinite := by
  apply le_antisymm (e.injective.comp Sum.inl_injective).tendsto_cofinite
  intro s hs
  have ht : ((e ∘ Sum.inl) ⁻¹' s)ᶜ.Finite := hs
  refine ((ht.image (e ∘ Sum.inl)).union (finite_range (e ∘ Sum.inr))).subset ?_
  intro i hi
  obtain ⟨j, rfl⟩ := e.surjective i
  cases j with
  | inl k => exact Or.inl ⟨k, hi, rfl⟩
  | inr k => exact Or.inr ⟨k, rfl⟩

/-- Every free filter on an infinite set admits a reindexing with any
finite collection of additional coordinates. -/
theorem exists_sum_equiv_map_eq [Infinite ι] [Finite κ] (h : ℱ ≤ cofinite) :
    ∃ e : ι ⊕ κ ≃ ι, map (e ∘ Sum.inl) ℱ = ℱ := by
  rcases h.eq_or_lt with he | hl
  · obtain ⟨e⟩ := nonempty_sum_equiv_of_countable (ι := ι) (κ := κ)
    exact ⟨e, he.symm ▸ map_inl_cofinite_eq e⟩
  exact exists_sum_equiv_map_eq_of_lt_cofinite hl

variable (ℱ) (V : Type*) [TopologicalSpace V] [Zero V]

/-- Functions tending to zero along a filter, with the topology of
pointwise convergence. -/
abbrev filterNull := {f : ι → V // Tendsto f ℱ (𝓝 0)}

variable {ℱ V}

/-- A reindexing preserving the filter splits off unrestricted coordinates. -/
def filterNullSplit (e : ι ⊕ κ ≃ ι) (h : map (e ∘ Sum.inl) ℱ = ℱ) :
    filterNull ℱ V ≃ₜ filterNull ℱ V × (κ → V) := by
  let b : (ι → V) ≃ₜ (ι → V) × (κ → V) :=
    (Homeomorph.piCongrLeft (Y := fun _ ↦ V) e).symm.trans
      Homeomorph.sumArrowHomeomorphProdArrow
  let s := {x : ι → V | Tendsto x ℱ (𝓝 0)}
  let u := (Set.univ : Set (κ → V))
  have hb (x : ι → V) : x ∈ s ↔ b x ∈ s ×ˢ u := by
    change Tendsto x ℱ (𝓝 0) ↔ Tendsto (x ∘ e ∘ Sum.inl) ℱ (𝓝 0) ∧ True
    rw [and_true, ← tendsto_map'_iff, h]
  exact (b.subtype hb).trans ((Homeomorph.Set.prod s u).trans
    ((Homeomorph.refl _).prodCongr (Homeomorph.Set.univ _)))

/-- A filter null space absorbs every finite power of the coordinate space. -/
def filterNullProdFinite [Infinite ι] [Finite κ] (h : ℱ ≤ cofinite) :
    filterNull ℱ V ≃ₜ filterNull ℱ V × (κ → V) :=
  filterNullSplit _ (exists_sum_equiv_map_eq (κ := κ) h).choose_spec

/-- Absorption of a single unrestricted coordinate. -/
def filterNullProd [Infinite ι] (h : ℱ ≤ cofinite) :
    filterNull ℱ V ≃ₜ filterNull ℱ V × V :=
  (filterNullProdFinite h).trans
    ((Homeomorph.refl _).prodCongr (Homeomorph.piUnique fun _ : Unit ↦ V))

/-- Every filter strictly finer than the cofinite filter also permits
absorption of a countable power of the coordinate space. -/
def filterNullProdCountable [Countable κ] (h : ℱ < cofinite) :
    filterNull ℱ V ≃ₜ filterNull ℱ V × (κ → V) :=
  filterNullSplit _ (exists_sum_equiv_map_eq_of_lt_cofinite (κ := κ) h).choose_spec

end TopologyByExample.Banach
