/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Views

/-!
# Successive projections

Replacing increasing prefixes associates. Consequently the map to
an earlier row factors through every intermediate row.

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

variable {γ : ZFSet.{u}}

/-- Each coordinate common to the new and old prefix is unchanged. -/
theorem change_self (hm : Merging D.T) (hw : w ∈ D.T) (ht : t ∈ D.T) (h : w ⊆ t) :
    replacePrefix w t = t := by
  have he := (D.bare hm).shift_dom hw ht (dom_sub h)
  refine TreePoset.eq_of_dom (TreePoset.tree_isFunction D.souslin ht) ?_ (fun _ h ↦ h) he
  intro x hx
  exact (ZFSet.mem_union.mp hx).elim (fun h' ↦ h h') fun h' ↦ (ZFSet.mem_sdiff.mp h').1

/-- Replacing an entire level gives the replacement node. -/
theorem change_all (hm : Merging D.T) (hv : v ∈ level D.T α) (hw : w ∈ level D.T α) :
    replacePrefix v w = v := by
  obtain ⟨ht, he⟩ := ZFSet.mem_sep.mp (D.change_level hm hv hw (fun _ h ↦ h))
  exact (TreePoset.eq_of_dom (TreePoset.tree_isFunction D.souslin ht) (prefix_sub _ _)
    (fun _ h ↦ h) ((ZFSet.mem_sep.mp hv).2.trans he.symm)).symm

/-- Associativity in order of increasing lengths. -/
theorem nested (hm : Merging D.T) (hv : v ∈ D.T) (hw : w ∈ D.T) (hvw : dom v ⊆ dom w)
    (t : ZFSet.{u}) :
    replacePrefix v (replacePrefix w t) = replacePrefix (replacePrefix v w) t := by
  have he := (D.bare hm).shift_dom hv hw hvw
  apply ZFSet.ext
  intro x
  have hi : (∃ i ∈ dom v, ∃ b ∈ zfNat 2, x = ZFSet.pair i b) →
      ∃ i ∈ dom w, ∃ b ∈ zfNat 2, x = ZFSet.pair i b :=
    fun ⟨i, h, h'⟩ ↦ ⟨i, hvw h, h'⟩
  unfold replacePrefix at he ⊢
  rw [he]
  simp only [ZFSet.mem_union, ZFSet.mem_sdiff, restrictBin, ZFSet.mem_sep]
  generalize (∃ i ∈ dom v, ∃ b ∈ zfNat 2, x = ZFSet.pair i b) = p at hi ⊢
  generalize (∃ i ∈ dom w, ∃ b ∈ zfNat 2, x = ZFSet.pair i b) = q at hi ⊢
  by_cases hp : p
  · simp [hp, hi hp]
  by_cases hq : q
  · simp [hp, hq]
  simp [hp, hq, or_assoc]

/-- Reading at its own level does not change a row. -/
theorem view_self (hm : Merging D.T) (hw : w ∈ level D.T α) (hz : z ∈ D.rows α) :
    D.view (level D.T α) w z = z := by
  have ha := D.ht_level hw
  refine ext_func (D.row_func ha (D.view_row hm ha (fun _ h ↦ h) hw hz))
    (D.row_func ha hz) fun v hv ↦ ?_
  rw [D.view_spec hm (fun _ h ↦ h) hw hz hv, D.change_all hm hv hw]

/-- The composite projection through a chosen node. -/
theorem view_view (hm : Merging D.T) (ha : α ∈ aleph1In V)
    (hab : α ⊆ β) (hbg : β ⊆ γ) (hv : v ∈ level D.T β)
    (hw : w ∈ level D.T γ) (hz : z ∈ D.rows γ) :
    D.view (level D.T α) v (D.view (level D.T β) w z) =
      D.view (level D.T α) (replacePrefix v w) z := by
  have hu := D.view_row hm (D.ht_level hv) hbg hw hz
  have ht := D.change_level hm hv hw hbg
  have hag : α ⊆ γ := fun _ h ↦ hbg (hab h)
  refine ext_func (D.row_func ha (D.view_row hm ha hab hv hu))
    (D.row_func ha (D.view_row hm ha hag ht hz)) fun i hi ↦ ?_
  rw [D.view_spec hm hab hv hu hi, D.view_spec hm hag ht hz hi,
    D.view_spec hm hbg hw hz (D.change_level hm hi hv hab),
    D.nested hm (ZFSet.mem_sep.mp hi).1 (ZFSet.mem_sep.mp hv).1 (by
      rw [(ZFSet.mem_sep.mp hi).2, (ZFSet.mem_sep.mp hv).2]; exact hab)]

end Chart

end TopologyByExample.Forcing.LevelSelection
