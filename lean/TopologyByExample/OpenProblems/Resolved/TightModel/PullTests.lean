/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ViewSequences

/-!
# Inherited tests from earlier levels

Use the same tail for the new source and the projection of the
tuple. The source prefix is changed back to the reference node of
the earlier family.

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

/-- Projection of the source whose prefix has already been read. -/
def source (c w t : ZFSet.{u}) := replacePrefix (replacePrefix c w) t

/-- Lift a test on the cone of c to a test at the level of w. -/
def pull (α β c w F : ZFSet.{u}) :=
  relation D.T (D.rows β) fun t z ↦
    ZFSet.pair (source c w t) (D.view (level D.T α) w z) ∈ F

/-- The lifted test is internal. -/
theorem pull_mem (ha : α ∈ aleph1In V) (hb : β ∈ aleph1In V)
    (hc : c ∈ V) (hw : w ∈ V) (hf : F ∈ V) : D.pull α β c w F ∈ V := by
  have hl := level_mem D.tree ha
  apply relation_mem D.tree (D.rows_mem hb)
  unfold source
  zfdef [D.def_view hl, def_subst (V := V)]
  all_goals first
    | exact fun _ ha _ hb ↦ D.view_mem hl ha hb
    | exact fun _ ha _ hb ↦ subst_mem ha hb

/-- Evaluation of the lifted test. -/
theorem mem_pull (ht : t ∈ D.T) (hz : z ∈ D.rows β) :
    ZFSet.pair t z ∈ D.pull α β c w F ↔
      ZFSet.pair (source c w t) (D.view (level D.T α) w z) ∈ F := by
  rw [pull, mem_relation, and_iff_right ht, and_iff_right hz]

/-- The translated source lies in the earlier cone. -/
theorem source_node (hm : Merging D.T) (hab : α ⊆ β)
    (hc : c ∈ level D.T α) (hw : w ∈ level D.T β) (ht : t ∈ D.T) (hle : β ⊆ dom t) :
    source c w t ∈ D.T ∧ c ⊆ source c w t := by
  obtain ⟨hu, he⟩ := ZFSet.mem_sep.mp (D.change_level hm hc hw hab)
  exact ⟨(D.bare hm).shifted hu ht (by rw [he]; exact hle),
    fun _ h ↦ prefix_sub _ _ (prefix_sub _ _ h)⟩

/-- The lift is an admissible test. -/
theorem pull_test (hm : Merging D.T) (hab : α ⊆ β)
    (hc : c ∈ level D.T α) (hw : w ∈ level D.T β) (hb : b ∈ level D.T β)
    (hf : F ∈ D.tests (level D.T α) c) : D.pull α β c w F ∈ D.tests (level D.T β) b := by
  have ha := D.ht_level hc
  have hβ := D.ht_level hb
  have hc' := trans (level_mem D.tree ha) hc
  have hw' := trans (level_mem D.tree hβ) hw
  have hf' := trans (D.tests_mem (level_mem D.tree ha) hc') hf
  have hmem := D.pull_mem ha hβ hc' hw' hf'
  have height {t} (h : b ⊆ t) : β ⊆ dom t := by rw [← (ZFSet.mem_sep.mp hb).2]; exact dom_sub h
  obtain ⟨-, hi, hcl⟩ := ZFSet.mem_sep.mp hf
  refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem D.tree (D.rows_mem hβ))).mpr
    ⟨hmem, by unfold pull relation; exact ZFSet.sep_subset⟩, ?_, ?_⟩
  · intro t ht hbt s hs hts z hz hp
    have hst := D.source_node hm hab hc hw ht (height hbt)
    have hss := D.source_node hm hab hc hw hs (height fun _ h ↦ hts (hbt h))
    obtain ⟨hu, he⟩ := ZFSet.mem_sep.mp (D.change_level hm hc hw hab)
    have hle : dom (replacePrefix c w) ⊆ dom t := by rw [he]; exact height hbt
    exact (D.mem_pull hs hz).mpr (hi _ hst.1 hst.2 _ hss.1
      ((D.bare hm).shift_mono ht hs hts hu hle) _ (D.view_row hm ha hab hw hz)
      ((D.mem_pull ht hz).mp hp))
  intro t ht hbt
  have hst := D.source_node hm hab hc hw ht (height hbt)
  refine D.closed_view hm ha hab hw (hcl _ hst.1 hst.2) fun z hz ↦ ?_
  rw [fibre, fibre, ZFSet.mem_sep, ZFSet.mem_sep, D.mem_pull ht hz,
    and_iff_right (D.view_row hm ha hab hw hz), and_iff_right hz]

/-- A second lift introduces no extra constraint. -/
theorem pull_pull (hm : Merging D.T) (hab : α ⊆ β) (hbg : β ⊆ γ)
    (hc : c ∈ level D.T α) (hb : b ∈ level D.T β) (hv : v ∈ level D.T β)
    (hw : w ∈ level D.T γ) (ht : t ∈ D.T) (hz : z ∈ D.rows γ)
    (hle : γ ⊆ dom t) :
    ZFSet.pair t z ∈ D.pull β γ b w (D.pull α β c v F) ↔
      ZFSet.pair t z ∈ D.pull α γ c (replacePrefix v w) F := by
  have hu := D.change_level hm hc hv hab
  have hbw := D.change_level hm hb hw hbg
  have hvw := D.change_level hm hv hw hbg
  have hβ := (ZFSet.mem_sep.mp hb).2
  have hγ := (ZFSet.mem_sep.mp hw).2
  have h₁ : dom (replacePrefix c v) ⊆ dom (replacePrefix b w) := by
    rw [(ZFSet.mem_sep.mp hu).2, (ZFSet.mem_sep.mp hbw).2]; exact hbg
  have h₂ : dom (replacePrefix c v) ⊆ dom w := by
    rw [(ZFSet.mem_sep.mp hu).2, hγ]; exact hbg
  have h₃ : dom c ⊆ dom v := by
    rw [(ZFSet.mem_sep.mp hc).2, (ZFSet.mem_sep.mp hv).2]; exact hab
  rw [D.mem_pull ht hz, D.mem_pull (D.source_node hm hbg hb hw ht hle).1
    (D.view_row hm (D.ht_level hb) hbg hw hz), D.mem_pull ht hz,
    D.view_view hm (D.ht_level hc) hab hbg hv hw hz]
  unfold source
  rw [D.nested hm (ZFSet.mem_sep.mp hu).1 (ZFSet.mem_sep.mp hbw).1 h₁,
    D.overwrite hm (ZFSet.mem_sep.mp hu).1 (ZFSet.mem_sep.mp hb).1 (ZFSet.mem_sep.mp hw).1
      (by rw [hβ, (ZFSet.mem_sep.mp hu).2]) h₂,
    D.nested hm (ZFSet.mem_sep.mp hc).1 (ZFSet.mem_sep.mp hv).1 h₃]

end Chart

end TopologyByExample.Forcing.LevelSelection
