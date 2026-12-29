/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Cells.Basic

/-!
# Bounded tests for cells and indices

Inside a countable elementary submodel, a set belonging to the
submodel is countable exactly when it is a subset of the submodel.
This lets us describe the cells by bounded formulas in any larger
submodel containing the first one as an element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open PartitionTight hiding reals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K β N A t y : ZFSet.{u}}

private def IndexB (V : Set ZFSet.{u}) [TransitiveModel V] (K t : ZFSet.{u}) : Prop :=
  ∃ r ∈ ZFSet.omega.{u}, ∃ e ∈ K, ∃ c ∈ K, c = ZFSet.pair e ∅ ∧ t = ZFSet.pair r c ∧
    (∀ d ∈ e, d ∈ K) ∧ (∀ d ∈ e, IsTask V {∅} d)

/-- Bounded formula describing the cell of a valid index. -/
def CellB (V : Set ZFSet.{u}) [TransitiveModel V] (R k I K A t y : ZFSet.{u}) : Prop :=
  y ∈ Model.height V K ∧ ∃ e ∈ K, ∃ X ∈ K, ∃ r ∈ ZFSet.omega.{u},
    ∃ γ ∈ Model.height V K, ∃ α ∈ γ, ∃ W ∈ realsIn V,
      (∀ d ∈ e, d ∈ K) ∧ (∀ d ∈ e, IsTask V {∅} d) ∧ Coherent V e ∅ X ∧
      (∃ r₀ ∈ ZFSet.omega.{u}, ∃ e₀ ∈ K, ∃ c ∈ K, c = ZFSet.pair e₀ ∅ ∧ t = ZFSet.pair r₀ c ∧
        (∀ i ∈ r₀, i ∈ r) ∧ (∀ d ∈ e₀, d ∈ e)) ∧
      ZFSet.pair r γ ∈ X ∧ W ∈ K ∧ (∀ ζ ∈ γ, At I y ζ) ∧
      InsideB (realsIn V) ZFSet.omega R k y W ∧
      ∀ ξ ∈ Model.height V K, At I ξ α → In k ξ W → ξ ∈ A

namespace Params

variable (h : Params V θ K R k I)

include h

private theorem counted {e : ZFSet.{u}} (he : e ∈ K) (hs : ∀ d ∈ e, d ∈ K) :
    IsCountableIn V e :=
  isCountableIn_of_subset (h.trans he) h.elem.1 (fun _ h ↦ hs _ h) h.elem.2.1

theorem cell_iff (ht : t ∈ labels V K) :
    CellB V R k I K A t y ↔ Cell V R k I K A t y := by
  constructor
  · rintro ⟨hy, e, he, X, hx, r, hr, γ, hγ, α, hα, W, hW, hc, hd, hco,
      ⟨r₀, _, e₀, _, _, _, rfl, rfl, hr₀, he₀⟩, hm, hw, hat, hi, hs⟩
    refine ⟨hy, e, he, X, hx, r, hr, γ, hγ, α, hα, W, hW, h.counted he hc, hd, hco,
      ?_, ?_, hm, hw, hat, (Setting.inside_iff hW).mpr hi, hs⟩
    · rw [fst_pair]
      exact fun _ h ↦ hr₀ _ h
    · rw [snd_pair, fst_pair]
      exact fun _ h ↦ he₀ _ h
  · obtain ⟨r₀, e₀, a, rfl, hr₀, he₀, ha, _, _, ha'⟩ := exists_of_mem_indices ht
    obtain rfl := ZFSet.mem_singleton.mp ha'
    rintro ⟨hy, e, he, X, hx, r, hr, γ, hγ, α, hα, W, hW, hc, hd, hco, hsr, hse,
      hm, hw, hat, hi, hs⟩
    simp only [fst_pair, snd_pair] at hsr hse
    exact ⟨hy, e, he, X, hx, r, hr, γ, hγ, α, hα, W, hW, fun _ h' ↦ h.countable_subset he hc h',
      hd, hco, ⟨r₀, hr₀, e₀, he₀, _, h.pair he₀ ha, rfl, rfl,
        fun _ h ↦ hsr h, fun _ h ↦ hse h⟩, hm, hw, hat, (Setting.inside_iff hW).mp hi, hs⟩

theorem labels_mem_model (hN : Model V β N) (hKN : K ∈ N) : labels V K ∈ N := by
  have h1 := hN.aleph1 hKN
  have hω := hN.omega_mem hKN
  have h0 := hN.countable_subset hKN h.elem.2.1 h.zero
  have hE := hN.countable_subset hKN h.elem.2.1 h.rels
  have hn : ∃ x, x ∈ N := ⟨K, hKN⟩
  suffices e : labels V K = ZFSet.sep (IndexB V K) K from
    e ▸ sep_mem_model hN hKN (by unfold IndexB IsTask; bdef hn)
  ext t
  rw [ZFSet.mem_sep]
  constructor
  · intro ht
    obtain ⟨r, e, a, rfl, hr, he, ha, hc, hd, ha'⟩ := exists_of_mem_indices ht
    obtain rfl := ZFSet.mem_singleton.mp ha'
    exact ⟨h.mem_model ht, r, hr, e, he, _, h.pair he ha, rfl, rfl,
      fun _ h' ↦ h.countable_subset he hc h', hd⟩
  · rintro ⟨-, r, hr, e, he, _, _, rfl, rfl, hc, hd⟩
    exact mem_indices.mpr ⟨hr, he, h.zero, h.counted he hc, hd, ZFSet.mem_singleton.mpr rfl⟩

omit h in
theorem height_mem_model (hN : Model V β N) (hKN : K ∈ N) : Model.height V K ∈ N := by
  have h1 := hN.aleph1 hKN
  have hn : ∃ x, x ∈ N := ⟨K, hKN⟩
  have he : Model.height V K = ZFSet.sep (· ∈ aleph1In V) K := by
    ext x
    rw [Model.height, ZFSet.mem_inter, ZFSet.mem_sep]
  rw [he]
  exact sep_mem_model hN hKN (by bdef hn)

theorem bounded_cell (hN : Model V β N) (hKN : K ∈ N)
    {a t y : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : BTerm N a) (ht : BTerm N t) (hy : BTerm N y) :
    BDef N (fun ρ ↦ CellB V R k I K (a ρ) (t ρ) (y ρ)) := by
  have h1 := hN.aleph1 hKN
  have hω := hN.omega_mem hKN
  have hδ := height_mem_model hN hKN
  have hm := hN.countable_subset hKN h.elem.2.1
  have h0 := hm h.zero
  have hE := hm h.rels
  have hR := hm h.rel
  have hk := hm h.list
  have hI := hm h.seq
  have hr := hm h.real
  have hn : ∃ x, x ∈ N := ⟨K, hKN⟩
  unfold CellB IsTask Coherent InsideB In At
  bdef hn
  all_goals first
    | exact hy
    | exact ht.shift.shift.shift.shift.shift.shift.shift.shift.shift
    | exact ha.shift.shift.shift.shift.shift.shift.shift
    | exact hy.shift.shift.shift.shift.shift.shift.shift

end Params

end TopologyByExample.Forcing.CompactPoints.Cells
