/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.Forcing.Cichon.Reflection.Points

/-!
# Selecting witnesses from the elementary hull

An ambient covering family indexed by an initial ordinal yields witnesses
whose indices are visible. Conversely, a sequence on a shorter ordinal
with a visible code admits a single visible real escaping it. This step
does not need the target cardinal to be regular.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter hiding map_inf map_bot map_top
open Preparation BooleanRelation Cardinal

variable {B : Type u} [CompleteBooleanAlgebra B]
variable {R : RealName B → RealName B → B} {κ : Cardinal.{u}}

/-- Index a family of names by all elements of the initial ordinal. -/
theorem indexed_cover (h : Minimum R κ) :
    ∃ F : ZFSet.{u} → RealName B, ∀ x, (⨆ i ∈ κ.ord.toZFSet, R x (F i)) = ⊤ := by
  obtain ⟨s, hs, hcov⟩ := h.upper
  obtain ⟨e⟩ := (le_def _ _).mp (hs.trans (mk_ord_toType κ).ge)
  let f (a : s) := (toZFSetOrderIso κ.ord (e a)).val
  have hi : Function.Injective f := fun _ _ he => e.injective (toZFSetOrderIso_injective he)
  let F := Function.extend f Subtype.val (fun _ => default)
  have hf (a : s) : F (f a) = a.val := hi.extend_apply _ _ _
  refine ⟨F, fun x => top_unique (hcov.ge.trans ?_)⟩
  refine (iInf_le _ x).trans (iSup₂_le fun y hy => ?_)
  let a : s := ⟨y, hy⟩
  exact le_iSup₂_of_le (f a) (toZFSetOrderIso κ.ord (e a)).property (by rw [hf])

/-- Boolean value one for the existence of a real escaping a given shorter sequence. -/
theorem indexed_escape (h : Minimum R κ) (F : ZFSet.{u} → RealName B)
    {I : ZFSet.{u}} (hi : I ∈ κ.ord.toZFSet) :
    (⨆ x, (⨆ i ∈ I, R x (F i))ᶜ) = ⊤ := by
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hi
  have hs : #o.ToType < κ := by rw [mk_toType]; exact lt_ord.mp ho
  have hz := h.indexed_lower hs (fun i => F (toZFSetOrderIso o i).val)
  rw [← compl_iInf, compl_eq_top]
  refine bot_unique (le_trans (iInf_mono fun x => ?_) hz.le)
  refine iSup₂_le fun i hi => ?_
  obtain ⟨j, rfl⟩ := exists_toZFSetOrderIso_eq hi
  exact le_iSup (fun i => R x (F (toZFSetOrderIso o i).val)) j

variable [Nontrivial B]

/-- Choose the covering index from the hull for every visible challenge. -/
theorem eventually_cover (hc : BooleanCCC B) {F : ZFSet.{u} → RealName B}
    (hf : ∀ x, (⨆ i ∈ κ.ord.toZFSet, R x (F i)) = ⊤) :
    ∀ᶠ t in frames B, ∀ x, t.visible x →
      ∃ i ∈ κ.ord.toZFSet, i ∈ t.s.carrier ∧ t.visible (F i) ∧ t.w (R x (F i)) := by
  filter_upwards [eventually_join_visible hc (nameCode B) id (fun x i =>
    ⨆ _ : i ∈ κ.ord.toZFSet, R x (F i)),
    eventually_frame (eventually_closed fun i _ => nameCode B (F i))] with t hw hv x hx
  obtain ⟨i, his, hi⟩ := (hw x hx).mp (by rw [hf, map_top]; trivial)
  by_cases hm : i ∈ κ.ord.toZFSet
  · exact ⟨i, hm, his, hv _ his _ his, by simpa [hm] using hi⟩
  · simp [hm] at hi

/-- A single visible real misses all members of a proposed shorter family.
The family is allowed to depend on any visible parameter A. -/
theorem eventually_escape (h : Minimum R κ) (hc : BooleanCCC B)
    (F : ZFSet.{u} → ZFSet.{u} → RealName B) :
    ∀ᶠ t in frames B, ∀ A ∈ t.s.carrier, ∀ I ∈ κ.ord.toZFSet, I ∈ t.s.carrier →
      ∃ x, t.visible x ∧ ∀ i ∈ I, ¬t.w (R x (F A i)) := by
  filter_upwards [eventually_join_visible hc pairCode (nameCode B)
    (fun a x => (⨆ i ∈ a.2, R x (F a.1 i))ᶜ)] with t ht A ha I hi hs
  have he : t.w (⨆ x, (⨆ i ∈ I, R x (F A i))ᶜ) := by
    rw [indexed_escape h _ hi, map_top]
    trivial
  obtain ⟨x, hx, hw⟩ := (ht (A, I) (t.s.pair_mem ha hs)).mp he
  rw [map_compl'] at hw
  refine ⟨x, hx, fun i hI hpos => hw ?_⟩
  exact OrderHomClass.mono t.w (le_iSup₂_of_le i hI le_rfl) hpos

end TopologyByExample.Forcing.Reflection
