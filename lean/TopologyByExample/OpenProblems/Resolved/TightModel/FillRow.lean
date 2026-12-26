/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PullTests

/-!
# Filling one class of coordinates

The classes at level β are indexed by tails starting at α. After
changing the entries of one class the projections at all the other
classes are unchanged.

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

/-- A constant row. -/
theorem constant_row (ha : α ∈ aleph1In V) (hy : y ∈ D.Y) :
    ∃ z ∈ D.rows α, ∀ v ∈ level D.T α, apply z v = y := by
  have hv := trans D.names hy
  have hl := level_mem D.tree ha
  obtain ⟨z, hz, hf, he⟩ := Singular.select_rel hl D.names
    (R := fun _ x ↦ x = y) (by zfdef) fun _ _ ↦ ⟨_, hy, rfl⟩
  exact ⟨z, (mem_funsIn hl D.names).mpr ⟨hz, hf⟩,
    fun _ h ↦ he _ _ (CohenSymmetry.graph hf h)⟩

/-- Substitute y in the class p, keeping all other entries of z. -/
theorem fill (hm : Merging D.T) (hab : α ⊆ β)
    (hb : b ∈ level D.T α) (hp : p ∈ level D.T β)
    (hy : y ∈ D.rows α) (hz : z ∈ D.rows β) :
    ∃ x ∈ D.rows β, ∀ w ∈ level D.T β,
      (replacePrefix b w = p → D.view (level D.T α) w x = y) ∧
      (replacePrefix b w ≠ p → D.view (level D.T α) w x = D.view (level D.T α) w z) := by
  have ha := D.ht_level hb
  have hβ := D.ht_level hp
  have hl := level_mem D.tree ha
  have hu := level_mem D.tree hβ
  have hb' := trans hl hb
  have hp' := trans hu hp
  have hy' := trans (D.rows_mem ha) hy
  have hz' := trans (D.rows_mem hβ) hz
  let P (i r : ZFSet.{u}) := ∃ v ∈ level D.T α, v ⊆ i ∧
    (replacePrefix b i = p → r = apply y v) ∧ (replacePrefix b i ≠ p → r = apply z i)
  have hd : Definable2 V P := by
    unfold P
    zfdef [Deck.def_apply (V := V), def_subst (V := V)]
    all_goals exact fun _ ha _ hb ↦ subst_mem ha hb
  have hs (i) (hi : i ∈ level D.T β) : ∃ r ∈ D.Y, P i r := by
    obtain ⟨ht, he⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨v, hv, he', hvi⟩ := TreePoset.exists_restrict D.souslin ht ha (he.symm ▸ hab)
    have hvl : v ∈ level D.T α := ZFSet.mem_sep.mpr ⟨hv, he'⟩
    by_cases h : replacePrefix b i = p
    · exact ⟨_, apply_mem_codomain (D.row_func ha hy) hvl, v, hvl, hvi,
        fun _ ↦ rfl, fun hn ↦ (hn h).elim⟩
    exact ⟨_, apply_mem_codomain (D.row_func hβ hz) hi, v, hvl, hvi,
      fun he ↦ (h he).elim, fun _ ↦ rfl⟩
  obtain ⟨x, hx, hF, he⟩ := Singular.select_rel hu D.names hd hs
  have hrow := (mem_funsIn hu D.names).mpr ⟨hx, hF⟩
  refine ⟨x, hrow, fun w hw ↦ ?_⟩
  have heq (v) (hv : v ∈ level D.T α) :
      (replacePrefix b w = p → apply (D.view (level D.T α) w x) v = apply y v) ∧
      (replacePrefix b w ≠ p → apply (D.view (level D.T α) w x) v =
        apply (D.view (level D.T α) w z) v) := by
    have hi := D.change_level hm hv hw hab
    obtain ⟨u, hu, hus, h⟩ := he _ _ (CohenSymmetry.graph hF hi)
    obtain rfl := D.same_cut (ZFSet.mem_sep.mp hi).1 hv (prefix_sub _ _) hu hus
    have he' := D.overwrite hm (ZFSet.mem_sep.mp hb).1 (ZFSet.mem_sep.mp hv).1
      (ZFSet.mem_sep.mp hw).1 (by rw [(ZFSet.mem_sep.mp hb).2, (ZFSet.mem_sep.mp hv).2])
      (by rw [(ZFSet.mem_sep.mp hb).2, (ZFSet.mem_sep.mp hw).2]; exact hab)
    rw [he'] at h
    rw [D.view_spec hm hab hw hrow hv, D.view_spec hm hab hw hz hv]
    exact h
  have hx' := D.row_func ha (D.view_row hm ha hab hw hrow)
  exact ⟨fun h ↦ ext_func hx' (D.row_func ha hy) fun _ hv ↦ (heq _ hv).1 h,
    fun h ↦ ext_func hx' (D.row_func ha (D.view_row hm ha hab hw hz))
      fun _ hv ↦ (heq _ hv).2 h⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
