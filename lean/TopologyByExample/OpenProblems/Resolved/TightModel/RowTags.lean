/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TagClosure

/-!
# Closure under operations on rows in a countable model

The row spaces, projections and lifts must be available as actual
elements of the submodel, in addition to their existence in the
ground model.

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

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

/-- The reference node at a countable height. -/
theorem node (ha : α ∈ aleph1In V) : apply S.c α ∈ level D.T α := S.coherent.node _ ha

/-- The maximal family at a countable height. -/
theorem full (ha : α ∈ aleph1In V) : D.Full (level D.T α) (apply S.c α) (apply S.f α) :=
  S.coherent.full _ ha

/-- The diagram of projections can be included in the tag. -/
theorem tagged_view (D : Chart V) : Tagged V (fun K ↦
    ∀ α ∈ Model.height V K, ∀ β ∈ aleph1In V,
      ∀ w ∈ D.T, w ∈ K → ∀ z ∈ D.rows β, z ∈ K → D.view (level D.T α) w z ∈ K) := by
  have ht := D.tree
  have ho : aleph1In V ∈ V := aleph1In_mem
  let U := powersetIn V (ZFSet.prod D.T D.Y)
  have hu : U ∈ V := powersetIn_mem (prod_mem ht D.names)
  let R (p x : ZFSet.{u}) := ∃ α ∈ aleph1In V, ∃ w ∈ D.T, ∃ z ∈ U,
    p = ZFSet.pair α (ZFSet.pair w z) ∧ x = restrict (D.view D.T w z) (level D.T α)
  have hd : Definable2 V R := by
    unfold R
    zfdef [D.def_level, D.def_view ht]
    all_goals first
      | exact fun _ ha _ hb ↦ D.view_mem ht ha hb
      | exact fun _ ha ↦ D.level_at ha
  apply (Tagged.witness (prod_mem ho (prod_mem ht hu)) hd).imp
  intro θ K H h α ha β hb w hw hwk z hz hzk
  obtain ⟨hk, hα⟩ := ZFSet.mem_inter.mp ha
  have hv : z ∈ V := H.trans hzk
  have hzu : z ∈ U := by
    refine (mem_powersetIn (prod_mem ht D.names)).mpr ⟨hv, fun p hp ↦ ?_⟩
    obtain ⟨v, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((D.row_func hb hz).1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1, hy⟩
  obtain ⟨x, hx, _, _, _, _, _, _, he, he'⟩ := h _
    (ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hw, hzu⟩⟩)
    (H.pair hk (H.pair hwk hzk))
    ⟨_, D.view_mem (level_mem ht hα) (H.trans hwk) hv, α, hα, w, hw, z, hzu,
      rfl, D.view_restrict _ _ _⟩
  obtain ⟨rfl, e⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  rwa [he', ← D.view_restrict] at hx

/-- The diagram of lifts can also be included. -/
theorem tagged_pull : Tagged V (fun K ↦
    ∀ α ∈ Model.height V K, ∀ w ∈ D.T, w ∈ K → ∀ F ∈ apply S.f α,
      F ∈ K → D.pull α (dom w) (apply S.c α) w F ∈ K) := by
  have ht := D.tree
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hf := S.families
  have hc := S.nodes
  let U := D.options.sUnion
  have hu : U ∈ V := sUnion_mem D.options_mem
  let R (p X : ZFSet.{u}) := ∃ α ∈ aleph1In V, ∃ w ∈ D.T, ∃ F ∈ U,
    p = ZFSet.pair α (ZFSet.pair w F) ∧ ∀ q ∈ V, q ∈ X ↔
      ∃ t ∈ D.T, ∃ z ∈ D.rows (dom w), q = ZFSet.pair t z ∧
        ZFSet.pair (source (apply S.c α) w t)
          (restrict (D.view D.T w z) (level D.T α)) ∈ F
  have hd : Definable2 V R := by
    unfold R source
    zfdef [D.def_level, D.def_rows, D.def_view ht, def_subst (V := V), Deck.def_apply (V := V)]
    all_goals first
      | exact fun _ ha _ hb ↦ D.view_mem ht ha hb
      | exact fun _ ha _ hb ↦ subst_mem ha hb
      | exact fun _ ha _ hb ↦ apply_mem ha hb
      | exact fun _ ha ↦ D.level_at ha
      | exact fun _ ha ↦ D.rows_at ha
  apply (Tagged.witness (prod_mem ho (prod_mem ht hu)) hd).imp
  intro θ K H h α ha w hw hwk F hF hFk
  obtain ⟨hk, hα⟩ := ZFSet.mem_inter.mp ha
  have hv := D.pull_mem hα (D.souslin.isOrdinal_dom hw) (apply_mem hc (H.trans hk))
    (H.trans hwk) (H.trans hFk)
  have hfu : F ∈ U := ZFSet.mem_sUnion.mpr ⟨_, D.full_option hα (S.full hα), hF⟩
  obtain ⟨X, hx, _, _, _, _, _, _, he, he'⟩ := h _
    (ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hw, hfu⟩⟩)
    (H.pair hk (H.pair hwk hFk))
    ⟨_, hv, α, hα, w, hw, F, hfu, rfl, by simp only [D.pull_iff, D.view_restrict,
      implies_true]⟩
  obtain ⟨rfl, e⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  have heq := (equal_ground (H.trans hx) hv).mp (by
    simpa only [D.pull_iff, D.view_restrict] using he')
  rwa [heq] at hx

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
