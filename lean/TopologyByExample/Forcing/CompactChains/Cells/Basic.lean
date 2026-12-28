/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Proper
public import TopologyByExample.Forcing.JointFar.Shrink
public import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Cells of ordinals in a countable submodel

We use the ranks of countable ordinals with a single label. The cells
are subsets of the height of the submodel. A cell is witnessed by an
open set and a level whose intersection below the height is confined
to the prescribed set of indices. These data will be preserved by
the correspondence between two lifts of the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open PartitionTight hiding reals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K p A B t t' y : ZFSet.{u}}

/-- A single label suffices. -/
abbrev labels (V : Set ZFSet.{u}) [TransitiveModel V] (K : ZFSet.{u}) := indices V {∅} K

/-- All the parameters are present in the submodel. -/
structure Params (V : Set ZFSet.{u}) [TransitiveModel V] (θ K R k I : ZFSet.{u}) : Prop
    extends ParModel V θ K {∅} k I where
  rel : R ∈ K

theorem params (hK : Model V θ K) (hp : p ∈ conds V R k I) (hpK : p ∈ K) :
    Params V θ K R k I := by
  obtain ⟨⟨hR, hk, hI, hr⟩, -⟩ := PointSetting.pars_mem_model hK hp hpK
  have h0 := hK.countable_subset (hK.omega_mem hpK) isCountableIn_omega ZFSet.omega_zero
  have hE : ({∅} : ZFSet.{u}) ∈ K := hK.finite_mem h0
    ((Set.finite_singleton ∅).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ h0
  exact ⟨⟨hK, hE, hk, hI, hr⟩, hR⟩

/-- An ordinal in the cell of index `t` for `A`. -/
def Cell (V : Set ZFSet.{u}) [TransitiveModel V] (R k I K A t y : ZFSet.{u}) : Prop :=
  y ∈ Model.height V K ∧ ∃ e ∈ K, ∃ X ∈ K, ∃ r ∈ ZFSet.omega.{u},
    ∃ γ ∈ Model.height V K, ∃ α ∈ γ, ∃ W ∈ realsIn V,
      IsCountableIn V e ∧ (∀ d ∈ e, IsTask V {∅} d) ∧ Coherent V e ∅ X ∧
      fst t ⊆ r ∧ fst (snd t) ⊆ e ∧ ZFSet.pair r γ ∈ X ∧ W ∈ K ∧
      (∀ ζ ∈ γ, At I y ζ) ∧ Inside V R k y W ∧
      ∀ ξ ∈ Model.height V K, At I ξ α → In k ξ W → ξ ∈ A

/-- Each index has a nonempty cell. -/
def Usable (V : Set ZFSet.{u}) [TransitiveModel V] (R k I K A : ZFSet.{u}) : Prop :=
  ∀ t ∈ labels V K, ∃ y ∈ Model.height V K, Cell V R k I K A t y

theorem Cell.mono (h : Cell V R k I K A t' y) (hA : A ⊆ B) (ht : IndexLe t t') :
    Cell V R k I K B t y := by
  obtain ⟨hy, e, he, X, hX, r, hr, γ, hγ, α, hα, W, hW,
    h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈, h₉, h⟩ := h
  exact ⟨hy, e, he, X, hX, r, hr, γ, hγ, α, hα, W, hW,
    h₁, h₂, h₃, fun _ hx ↦ h₄ (ht.1 hx), fun _ hx ↦ h₅ (ht.2.1 hx),
    h₆, h₇, h₈, h₉, fun ξ hx hξ hi ↦ hA (h ξ hx hξ hi)⟩

theorem Cell.mem (S : PointSetting V R k I) (h : Cell V R k I K A t y) : y ∈ A := by
  obtain ⟨hy, _, _, _, _, _, _, _, _, α, hα, _, hW, -, -, -, -, -, -, -, hAt, hi, h⟩ := h
  exact h _ hy (hAt α hα) (S.in_of_inside hW hi)

theorem labels_mem (hK : K ∈ V) : labels V K ∈ V :=
  indices_mem (singleton_mem (empty_mem _)) hK

theorem labels_countable (hK : K ∈ V) (hc : IsCountableIn V K) :
    IsCountableIn V (labels V K) := indices_countable (singleton_mem (empty_mem _)) hK hc

namespace Params

variable (h : Params V θ K R k I)

include h

theorem zero : ∅ ∈ K :=
  h.countable_subset (h.omega_mem h.rel) isCountableIn_omega ZFSet.omega_zero

theorem singleton {x : ZFSet.{u}} (hx : x ∈ K) : ({x} : ZFSet.{u}) ∈ K :=
  h.finite_mem hx ((Set.finite_singleton x).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
    fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hx

theorem one : ∃ t, t ∈ labels V K :=
  h.toParModel.exists_index ⟨∅, ZFSet.mem_singleton.mpr rfl⟩

theorem above (ht : t ∈ labels V K) (ht' : t' ∈ labels V K) :
    ∃ s ∈ labels V K, IndexLe t s ∧ IndexLe t' s :=
  h.toParModel.exists_above (fun a ha b hb ↦ by
    obtain rfl := ZFSet.mem_singleton.mp ha
    obtain rfl := ZFSet.mem_singleton.mp hb
    exact ⟨∅, ZFSet.mem_singleton.mpr rfl, fun _ h ↦ h, fun _ h ↦ h⟩) ht ht'

theorem mem_model (ht : t ∈ labels V K) : t ∈ K := by
  obtain ⟨r, e, a, rfl, hr, he, ha, -⟩ := exists_of_mem_indices ht
  exact h.pair (h.countable_subset (h.omega_mem h.rel) isCountableIn_omega hr) (h.pair he ha)

/-- The full height is usable. -/
theorem usable (S : PointSetting V R k I) : Usable V R k I K (Model.height V K) := by
  intro t ht
  obtain ⟨r, e, a, rfl, hr, he, ha, hc, hd, ha'⟩ := exists_of_mem_indices ht
  obtain rfl := ZFSet.mem_singleton.mp ha'
  obtain ⟨X, hX, hco, γ, hγ, h0, hγX⟩ := exists_coherent_model h.toModel he hc hd
    (ZFSet.mem_singleton.mpr rfl) ha hr
  obtain ⟨hγK, hγ1⟩ := ZFSet.mem_inter.mp hγ
  obtain ⟨y, hy, hat⟩ := S.exists_at hγ1
  have hIK := h.seq
  have hn : ∃ x, x ∈ K := ⟨R, h.rel⟩
  obtain ⟨y, hyK, hy⟩ := h.pick (sep_mem_model h.toModel (h.aleph1 h.rel)
    (R := fun y ↦ ZFSet.pair y γ ∈ I) (by bdef hn)) ⟨y, ZFSet.mem_sep.mpr ⟨hy, hat⟩⟩
  obtain ⟨hy, hat⟩ := ZFSet.mem_sep.mp hy
  have hyδ := ZFSet.mem_inter.mpr ⟨hyK, hy⟩
  have hco0 : co (ZFSet.omega : ZFSet.{u}) = ∅ :=
    (ZFSet.eq_empty _).mpr fun _ h ↦ (mem_co.mp h).2 (mem_co.mp h).1
  refine ⟨y, hyδ, hyδ, e, he, X, hX, r, hr, γ, hγ, ∅, h0, _, omega_reals, hc, hd, hco,
    ?_, ?_, hγX, h.omega_mem h.rel, fun ζ hζ ↦ S.at_anti hζ hat, ⟨_, omega_reals,
      S.in_omega hy, hco0 ▸ S.far_empty⟩, fun _ h _ _ ↦ h⟩
  all_goals
    simp only [fst_pair, snd_pair]
    exact fun _ h ↦ h

end Params

end TopologyByExample.Forcing.CompactPoints.Cells
