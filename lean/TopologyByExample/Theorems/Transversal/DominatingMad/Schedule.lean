/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.DominatingMad.Step
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Repeated requests along the continuum

The continuum has uncountable cofinality. Every finite or countable
list of generators therefore occurs before a later instance of each
request, even when the continuum is singular.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.DominatingMad

open TopologyByExample.Alpha.Matrix
open CardinalCharacteristics
open Cardinal hiding univ
open Sparse (Request Step generators)
open scoped Ordinal

/-- The initial ordinal of the continuum. -/
abbrev Index : Type := (𝔠 : Cardinal.{0}).ord.ToType

theorem cardinal_index : #Index = 𝔠 := mk_ord_toType _

theorem initial (a : Index) : #(Iio a) < 𝔠 := by
  have he : Cardinal.ord #Index = typeLT Index := by
    rw [cardinal_index, Ordinal.type_toType]
  simpa only [cardinal_index] using Cardinal.mk_Iio_lt a he

private theorem upper (c : ℕ → Index) : ∃ d, ∀ n, c n < d := by
  have hs : #(range c) < Order.cof Index := by
    unfold Index
    rw [Ordinal.cof_toType]
    change #(range c) < (2 ^ ℵ₀ : Cardinal.{0}).ord.cof
    exact (mk_range_le.trans mk_nat.le).trans_lt (lt_cof_ord_power le_rfl Cardinal.one_lt_two)
  obtain ⟨d, hd⟩ := not_isCofinal_iff.mp fun h ↦ hs.not_ge (Order.cof_le h)
  exact ⟨d, fun n ↦ hd _ (mem_range_self n)⟩

private theorem enumerate :
    ∃ e : Index → Request, ∀ t (c : ℕ → Index), ∃ a, e a = t ∧ ∀ n, c n < a := by
  have hT : #(Request × Index) = #Index := by
    simp only [Request, mk_sum, mk_prod, mk_arrow, mk_nat, lift_id, mk_set, mk_eq_aleph0 D,
      two_power_aleph0, cardinal_index, continuum_power_aleph0,
      add_eq_self aleph0_le_continuum, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp hT
  refine ⟨fun i ↦ (e.symm i).1, fun t c ↦ ?_⟩
  obtain ⟨a, ha⟩ := upper c
  have ex : ∃ j, a ≤ e (t, j) := by
    by_contra! hn
    let v (j : Index) : Iio a := ⟨e (t, j), hn j⟩
    have hv : Injective v := fun _ _ he ↦
      (Prod.mk.inj (e.injective (congrArg Subtype.val he))).2
    exact (initial a).not_ge (cardinal_index.ge.trans (mk_le_of_injective hv))
  obtain ⟨j, hj⟩ := ex
  exact ⟨e (t, j), congrArg Prod.fst (e.symm_apply_apply _), fun n ↦ (ha n).trans_le hj⟩

/-- Restriction to all stages strictly preceding a given stage. -/
@[expose] def before (f : Index → Step) (a : Index) (i : Iio a) : Step := f i

/-- Each step is valid relative to its predecessors. -/
@[expose] def Valid (f : Index → Step) : Prop :=
  ∀ a, ∃ d, Works (before f a) d (f a)

/-- Each request is performed after any prescribed sequence of stages. -/
@[expose] def Complete (f : Index → Step) : Prop :=
  ∀ d (c : ℕ → Index), ∃ a, (∀ n, c n < a) ∧ Works (before f a) d (f a)

private noncomputable def stage (h : dominatingNumber = 𝔠) (e : Index → Request) :
    Index → Step :=
  wellFounded_lt.fix fun a old ↦
    (choose_step ((initial a).trans_eq h.symm) (fun i ↦ old i.val i.property) (e a)).choose

/-- Execute all the requests, using the dominating number at each stage. -/
theorem schedule (h : dominatingNumber = 𝔠) : ∃ f : Index → Step, Valid f ∧ Complete f := by
  obtain ⟨e, he⟩ := enumerate
  have hw (a) : Works (before (stage h e) a) (e a) (stage h e a) := by
    conv => arg 3; rw [stage, WellFounded.fix_eq]
    exact (choose_step ((initial a).trans_eq h.symm) (before (stage h e) a) (e a)).choose_spec
  refine ⟨stage h e, fun a ↦ ⟨e a, hw a⟩, fun d c ↦ ?_⟩
  obtain ⟨a, rfl, ha⟩ := he d c
  exact ⟨a, ha, hw a⟩

end TopologyByExample.Alpha.Transversal.DominatingMad
