/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.ModelTheory.Skolem
public import Mathlib.Order.Filter.CountableInter
public import TopologyByExample.Forcing.Cichon.Reflection.Base

/-!
# Simultaneously closing a countable elementary hull

Prescribe any countable collection of operations on sets. Alternately close
under these operations and the Skolem functions of the language of sets.
The union is a countable elementary hull with all the prescribed closures.
A countably complete filter packages this construction for reuse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u v

open Filter Set

private abbrev Op := ZFSet.{u} → ZFSet.{u} → ZFSet.{u}

/-- Hulls closed under a given binary operation. -/
def closedHulls (f : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) : Set Hull.{u} :=
  {s | ∀ x ∈ s.carrier, ∀ y ∈ s.carrier, f x y ∈ s.carrier}

section Skolem

open Cardinal FirstOrder.Language Substructure

private abbrev L := setLang.sum setLang.skolem₁

private theorem symbol_countable : Countable (Σ n, L.Functions n) :=
  mk_le_aleph0_iff.mp
    (card_functions_sum_skolem₁_le.trans (max_le le_rfl setLang_card_le_aleph0))

private def step (o : Set Op.{u}) (s : Set ZFSet.{u}) : Set ZFSet.{u} :=
  s ∪ ⋃ f ∈ o, Set.image2 f s s

private def stages (o : Set Op.{u}) : ℕ → L.Substructure ZFSet.{u}
  | 0 => closure L ∅
  | n + 1 => closure L (step o (stages o n))

private theorem stages_countable {o : Set Op.{u}} (ho : o.Countable) (n : ℕ) :
    ((stages o n : Set ZFSet.{u})).Countable := by
  let := symbol_countable
  induction n with
  | zero => exact countable_coe_iff.mp (countable_empty.substructure_closure L)
  | succ n ih =>
    have h : (step o (stages o n : Set ZFSet.{u})).Countable :=
      ih.union (ho.biUnion fun f _ => ih.image2 ih f)
    exact countable_coe_iff.mp (h.substructure_closure L)

private theorem stages_mono (o : Set Op.{u}) : Monotone (stages o) :=
  monotone_nat_of_le_succ fun n _ hx => subset_closure (Or.inl hx : _ ∈ step o (stages o n))

/-- Every countable list of extra closure requirements can be imposed at once. -/
private theorem simultaneous {o : Set Op.{u}} (ho : o.Countable) :
    ∃ s : Hull.{u}, ∀ f ∈ o, s ∈ closedHulls f := by
  let T := ⨆ n, stages o n
  have ht (x : ZFSet.{u}) : x ∈ T ↔ ∃ n, x ∈ stages o n :=
    mem_iSup_of_directed (stages_mono o).directed_le
  have hc : (T : Set ZFSet.{u}).Countable :=
    (countable_iUnion (stages_countable ho)).mono fun x hx => mem_iUnion.mpr ((ht x).mp hx)
  refine ⟨⟨T.elementarySkolem₁Reduct, hc⟩, fun f hf x hx y hy => ?_⟩
  obtain ⟨m, hx⟩ := (ht x).mp hx
  obtain ⟨n, hy⟩ := (ht y).mp hy
  have h : f x y ∈ step o (stages o (max m n)) :=
    Or.inr (mem_iUnion₂.mpr ⟨f, hf, x, stages_mono o (le_max_left _ _) hx,
      y, stages_mono o (le_max_right _ _) hy, rfl⟩)
  exact (ht _).mpr ⟨max m n + 1, subset_closure h⟩

end Skolem

/-- The filter of sufficiently closed countable elementary hulls. -/
def hulls : Filter Hull.{u} := countableGenerate (Set.range closedHulls)

instance : CountableInterFilter hulls.{u} :=
  inferInstanceAs (CountableInterFilter (countableGenerate (Set.range closedHulls.{u})))

instance : hulls.{u}.NeBot := by
  refine ⟨fun h => ?_⟩
  have he : ∅ ∈ hulls.{u} := by rw [h]; exact mem_bot
  obtain ⟨t, ht, hc, he⟩ := mem_countableGenerate_iff.mp he
  have : Countable t := hc.to_subtype
  choose f hf using fun a : t => ht a.property
  obtain ⟨s, hs⟩ := simultaneous (countable_range f)
  exact he (mem_sInter.mpr fun a ha => hf ⟨a, ha⟩ ▸ hs _ (mem_range_self (f := f) ⟨a, ha⟩))

theorem eventually_closed (f : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) :
    ∀ᶠ s in hulls, ∀ x ∈ s.carrier, ∀ y ∈ s.carrier, f x y ∈ s.carrier :=
  CountableGenerateSets.basic (mem_range_self f : closedHulls f ∈ Set.range closedHulls)

theorem eventually_mem (x : ZFSet.{u}) : ∀ᶠ s in hulls, x ∈ s.carrier :=
  (eventually_closed fun _ _ => x).mono fun s h => h _ s.omega_mem _ s.omega_mem

theorem eventually_at {A : Type v} (e : A ↪ ZFSet.{u}) (f : A → ZFSet.{u}) :
    ∀ᶠ s in hulls, ∀ a, e a ∈ s.carrier → f a ∈ s.carrier := by
  let g := Function.extend e f (fun _ => ∅)
  filter_upwards [eventually_closed fun x _ => g x] with s h a ha
  have hg : g (e a) = f a := e.injective.extend_apply _ _ _
  exact hg ▸ h _ ha _ ha

theorem eventually_many {A : Type v} (e : A ↪ ZFSet.{u}) (f : A → Set ZFSet.{u})
    (hf : ∀ a, (f a).Countable) :
    ∀ᶠ s in hulls, ∀ a, e a ∈ s.carrier → f a ⊆ s.carrier := by
  choose g hg using fun a => ((hf a).insert ∅).exists_eq_range (insert_nonempty ∅ _)
  filter_upwards [eventually_countable_forall.mpr fun n => eventually_at e fun a => g a n]
    with s hs a ha z hz
  have h : z ∈ range (g a) := (hg a) ▸ mem_insert_of_mem ∅ hz
  obtain ⟨n, rfl⟩ := h
  exact hs n a ha

end TopologyByExample.Forcing.Reflection
