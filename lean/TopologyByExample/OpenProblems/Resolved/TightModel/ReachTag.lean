/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.NearHull

/-!
# Countable witnesses inside a submodel

A single tag works for all row spaces, all source nodes and all
earlier relations. The open test need not be in the model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit

/-- A countable support for entry in the sequential closure of a fibre. -/
def Support (α A t x X : ZFSet.{u}) :=
  X ⊆ D.rows α ∧ IsCountableIn V X ∧
    x ∈ D.hull (level D.T α) X (D.fibre (level D.T α) A t)

/-- The witness relation on codes. -/
def Supports (p X : ZFSet.{u}) :=
  ∃ α ∈ aleph1In V, ∃ A ∈ D.relations, ∃ t ∈ D.T, ∃ x ∈ D.rows α,
    p = ZFSet.pair α (ZFSet.pair A (ZFSet.pair t x)) ∧ D.Support α A t x X

/-- The coded relation is definable. -/
theorem supports_def : Definable2 V D.Supports := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hr := D.relations_mem
  have ht := D.tree
  unfold Supports Support hull Spans fibre
  simp only [ZFSet.mem_sep]
  change Definable2 V (fun p X ↦
    ∃ α ∈ aleph1In V, ∃ A ∈ D.relations, ∃ t ∈ D.T, ∃ x ∈ D.rows α,
      p = ZFSet.pair α (ZFSet.pair A (ZFSet.pair t x)) ∧ X ⊆ D.rows α ∧ IsCountableIn V X ∧
      x ∈ X ∧ ∀ C ∈ powersetIn V (D.rows α), D.Closed (level D.T α) X C →
        (∀ y ∈ X, y ∈ D.rows α ∧ ZFSet.pair t y ∈ A → y ∈ C) → x ∈ C)
  zfdef [D.def_rows, D.def_level, D.def_closed, def_power (V := V),
    definable1_isCountableIn (M := V)]
  all_goals first
    | exact fun _ ha ↦ D.level_at ha
    | exact fun _ ha ↦ D.rows_at ha
    | exact fun _ ha ↦ powersetIn_mem ha

/-- Closure of the submodel under witnesses for earlier fibres. -/
def Supported (K : ZFSet.{u}) :=
  ∀ α ∈ Model.height V K, ∀ A ∈ D.relations, A ∈ K → ∀ t ∈ D.T, t ∈ K →
    ∀ x ∈ D.rows α, x ∈ K → D.Reached (level D.T α) A t x → ∃ X ∈ K, D.Support α A t x X

/-- Submodels containing the given tag are closed under witnesses. -/
theorem tagged_supported : Tagged V D.Supported := by
  have hm := prod_mem (aleph1In_mem (M := V)) (prod_mem D.relations_mem
    (prod_mem D.tree (powersetIn_mem (prod_mem D.tree D.names))))
  apply (Tagged.witness hm D.supports_def).imp
  intro θ K N h α ha A ha' hak t ht htk x hx hxk he
  obtain ⟨hk, hα⟩ := ZFSet.mem_inter.mp ha
  have hl := level_mem D.tree hα
  obtain ⟨X, hX, hh⟩ := D.countable_witness hl (D.rows_mem hα)
    (D.fibre_mem hl (N.trans hak) (N.trans htk)) (fun _ h ↦ h) he
  obtain ⟨hv, hs, hc⟩ := (mem_cntSubsetsIn (D.rows_mem hα)).mp hX
  obtain ⟨Y, hy, _, _, _, _, _, _, _, _, he', hY⟩ := h _
    (ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr
      ⟨ha', ZFSet.pair_mem_prod.mpr ⟨ht, D.row_sub hα hx⟩⟩⟩)
    (N.pair hk (N.pair hak (N.pair htk hxk)))
    ⟨X, hv, α, hα, A, ha', t, ht, x, hx, rfl, hs, hc, hh⟩
  obtain ⟨rfl, e⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨rfl, e₂⟩ := ZFSet.pair_inj.mp e
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
  exact ⟨Y, hy, hY⟩

/-- Obtain a point in the actual fibre meeting a possibly external open requirement. -/
theorem supported_term (N : Model V θ K) (h : D.Supported K)
    (ha : α ∈ Model.height V K) (hA : A ∈ D.relations) (hak : A ∈ K)
    (ht : t ∈ D.T) (htk : t ∈ K) (hx : x ∈ D.rows α) (hxk : x ∈ K)
    (he : D.Reached (level D.T α) A t x)
    {P : ZFSet.{u} → Prop} (hp : D.Near (level D.T α) P) (hpx : P x) :
    ∃ y ∈ D.rows α, y ∈ K ∧ ZFSet.pair t y ∈ A ∧ P y := by
  obtain ⟨X, hk, hs, hc, h⟩ := h _ ha A hA hak t ht htk x hx hxk he
  obtain ⟨y, hy, hu, hp⟩ := D.near_hull (level_mem D.tree (ZFSet.mem_inter.mp ha).2)
    hp hs h hpx
  exact ⟨y, hs hy, N.countable_subset hk hc hy, (ZFSet.mem_sep.mp hu).2, hp⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
