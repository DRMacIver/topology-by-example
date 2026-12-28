/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Base
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.Capture.Iteration.Wide.CutClosure
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countably many coherent choices suffice

If one can choose a suffix pattern along a fixed total assignment at
each cut, it suffices to use countably many of those choices to secure
agreement with every pattern. The countable family belongs to the
smaller model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {δ T X A F s p i j k t : ZFSet.{u}}

open TreePoset (ctbl ctbl_mem mem_ctbl)
open CaptureStart

private theorem bound_clashes (ho : δ.IsOrdinal) (hx : X ⊆ δ) (h0 : ∅ ∈ X)
    (hl : ∀ j ∈ X, ∀ k ∈ dom (apply F j), k ∈ δ → insert k k ∈ X)
    {A : Set ZFSet.{u}} (ha : A.Finite) :
    ∃ i ∈ X, ∀ k ∈ A, k ∈ δ → (∃ j ∈ X, k ∈ dom (apply F j)) → k ∈ i := by
  induction A, ha using Set.Finite.induction_on with
  | empty => exact ⟨_, h0, fun k h ↦ (Set.notMem_empty k h).elim⟩
  | @insert k A _ _ ih =>
    obtain ⟨i, hi, h⟩ := ih
    by_cases hk : k ∈ δ ∧ ∃ j ∈ X, k ∈ dom (apply F j)
    · obtain ⟨hkd, j, hj, hkj⟩ := hk
      have hm := hl j hj k hkj hkd
      rcases (ho.mem (hx hi)).subset_total (ho.mem (hx hm)) with he | he
      · refine ⟨_, hm, fun l h' hd he' ↦ ?_⟩
        rcases Set.mem_insert_iff.mp h' with rfl | h'
        exacts [ZFSet.mem_insert _ _, he (h l h' hd he')]
      · refine ⟨_, hi, fun l h' hd he' ↦ ?_⟩
        rcases Set.mem_insert_iff.mp h' with rfl | h'
        exacts [he (ZFSet.mem_insert _ _), h l h' hd he']
    refine ⟨_, hi, fun l h' hd he' ↦ ?_⟩
    rcases Set.mem_insert_iff.mp h' with rfl | h'
    exacts [(hk ⟨hd, he'⟩).elim, h l h' hd he']

/-- A countable family of permitted suffixes agreeing, one at a time,
with all patterns coherent with the total assignment. -/
structure CutFamily (V : Set ZFSet.{u}) [TransitiveModel V] (δ T s : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (X F : ZFSet.{u}) : Prop where
  cuts : X ∈ V
  sub : X ⊆ δ
  count : IsCountableIn V X
  mem : F ∈ V
  func : ZFSet.IsFunc X T F
  good : ∀ j ∈ X, R j (apply F j)
  cover : ∀ p, dom p ⊆ δ → Coherent p s → ∃ j ∈ X, Agree p (apply F j)

/-- Choose the countable family in the smaller model. -/
theorem cut_family (h : FixedCounts V W) (hd : δ ∈ V) (ho : δ.IsOrdinal)
    (h0 : ∅ ∈ δ) (hl : ∀ k ∈ δ, insert k k ∈ δ) (ht : T ∈ V)
    (hc : ∀ t ∈ T, IsCountableIn V t) (hs : s ∈ W)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R)
    (hR : ∀ j ∈ δ, ∀ t ∈ T, R j t → ∀ k ∈ dom t, k ∉ j)
    (he : ∀ j ∈ δ, ∃ t ∈ T, t ⊆ s ∧ R j t) :
    ∃ X F, CutFamily V δ T s R X F := by
  let B := ZFSet.pairSep R δ T
  have hb : B ∈ W := h.sub (pairSep_mem hr hd ht)
  let D (j t : ZFSet.{u}) := t ⊆ s ∧ ZFSet.pair j t ∈ B
  have hD : Definable2 W D := by unfold D; zfdef
  obtain ⟨F, hf, hff, hfD⟩ := exists_selector_of_definable (h.sub hd) (h.sub ht) hD
    fun j hj ↦ by
      obtain ⟨t, ht, ht', hr⟩ := he j hj
      exact ⟨_, ht, ht', pair_mem_pairSep.mpr ⟨hj, ht, hr⟩⟩
  obtain ⟨X, hx, hz, hcl⟩ := cut_closure (h.sub hd) h0 hl (h.sub ht)
    (fun _ ht ↦ h.up (hc _ ht)) hf hff
  obtain ⟨hx, hxδ, hxc⟩ := (mem_ctbl (h.sub hd)).mp hx
  have hxv := h.old _ hd _ hx hxδ hxc
  have hh := isFunc_restrict_of_subset hff hxδ
  have hm := restrict_mem hf hx
  have hf' := h.old _ (prod_mem hxv ht) _ hm hh.1 (graph_countable hx hxc hm hh)
  have eq {j} (hj : j ∈ X) : apply (restrict F X) j = apply F j :=
    apply_restrict (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hxδ hj) hj
  have hgood {j} (hj : j ∈ X) := (pair_mem_pairSep.mp (hfD j (hxδ hj)).2).2.2
  refine ⟨_, _, hxv, hxδ, h.down hxv hxc, hf', hh, fun j hj ↦ ?_, fun p hp hps ↦ ?_⟩
  · rw [eq hj]
    exact hgood hj
  obtain ⟨j, hj, hbound⟩ := bound_clashes ho hxδ hz hcl hps
  refine ⟨j, hj, ?_⟩
  rw [eq hj]
  intro k a b ha hb
  by_contra hn
  have hk := mem_dom.mpr ⟨b, hb⟩
  exact hR j (hxδ hj) _ (apply_mem_codomain hff (hxδ hj)) (hgood hj) k hk
    (hbound k ⟨a, b, ha, (hfD j (hxδ hj)).1 hb, hn⟩
      (hp (mem_dom.mpr ⟨a, ha⟩)) ⟨j, hj, hk⟩)

end TopologyByExample.Forcing.CaptureWide
