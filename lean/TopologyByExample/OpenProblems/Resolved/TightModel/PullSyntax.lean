/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TestSyntax

/-!
# Uniform definition of the inherited requirements

A projected tuple can be computed by restriction from a fixed
diagram on all of T. This allows both levels to vary.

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

variable {γ c : ZFSet.{u}}

/-- Compute a view by restricting the diagram on the whole tree. -/
theorem view_restrict (α w z : ZFSet.{u}) :
    D.view (level D.T α) w z = restrict (D.view D.T w z) (level D.T α) := by
  apply ZFSet.ext
  intro p
  constructor
  · intro h
    unfold view relation at h
    obtain ⟨-, v, hv, y, hy, rfl, he⟩ := ZFSet.mem_sep.mp h
    exact pair_mem_restrict.mpr
      ⟨mem_relation.mpr ⟨(ZFSet.mem_sep.mp hv).1, hy, he⟩, hv⟩
  intro h
  obtain ⟨-, v, hv, y, rfl⟩ := mem_restrict.mp h
  obtain ⟨-, hy, he⟩ := mem_relation.mp (pair_mem_restrict.mp h).1
  exact mem_relation.mpr ⟨hv, hy, he⟩

/-- Membership in an arbitrary lifted test. -/
theorem pull_iff : p ∈ D.pull α β c w F ↔
    ∃ t ∈ D.T, ∃ z ∈ D.rows β, p = ZFSet.pair t z ∧
      ZFSet.pair (source c w t) (D.view (level D.T α) w z) ∈ F := by
  unfold pull relation
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, ?_⟩
  rintro ⟨t, ht, z, hz, rfl, h⟩
  exact mem_relation.mpr ⟨ht, hz, h⟩

/-- Internal version of the lifting operation for arbitrary indices. -/
theorem pull_at (ha : α ∈ V) (hb : β ∈ V) (hc : c ∈ V) (hw : w ∈ V) (hf : F ∈ V) :
    D.pull α β c w F ∈ V := by
  have hl := D.level_at ha
  apply relation_mem D.tree (D.rows_at hb)
  unfold source
  zfdef [D.def_view hl, def_subst (V := V)]
  all_goals first
    | exact fun _ ha _ hb ↦ D.view_mem hl ha hb
    | exact fun _ ha _ hb ↦ subst_mem ha hb

/-- Definability with both levels and the earlier sequence free. -/
theorem def_inherited (hc : c ∈ V) :
    Definable3 V (fun γ f X ↦ D.Inherited γ c f X) := by
  have ht := D.tree
  have h : DefinablePred V (fun ρ ↦ ∃ α ∈ ρ 0, ∃ w ∈ level D.T (ρ 0),
      ∃ F ∈ apply (ρ 1) α, ∀ p ∈ V, p ∈ ρ 2 ↔
        ∃ t ∈ D.T, ∃ z ∈ D.rows (ρ 0), p = ZFSet.pair t z ∧
          ZFSet.pair (source (apply c α) w t)
            (restrict (D.view D.T w z) (level D.T α)) ∈ F) := by
    unfold source
    zfdef [D.def_level, D.def_rows, D.def_view ht, def_subst (V := V), Deck.def_apply (V := V)]
    all_goals first
      | exact fun _ ha _ hb ↦ D.view_mem ht ha hb
      | exact fun _ ha _ hb ↦ subst_mem ha hb
      | exact fun _ ha _ hb ↦ apply_mem ha hb
      | exact fun _ ha ↦ D.level_at ha
      | exact fun _ ha ↦ D.rows_at ha
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  unfold Inherited
  refine exists_congr fun α ↦ and_congr_right fun hα ↦ exists_congr fun w ↦
    and_congr_right fun hw ↦ exists_congr fun F ↦ and_congr_right fun hf ↦ ?_
  have ha := trans (hv 0) hα
  have hmem := D.pull_at ha (hv 0) (apply_mem hc ha) (trans (D.level_at (hv 0)) hw)
    (trans (apply_mem (hv 1) ha) hf)
  rw [← equal_ground (hv 2) hmem]
  simp only [D.pull_iff, D.view_restrict]

end Chart

end TopologyByExample.Forcing.LevelSelection
