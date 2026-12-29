/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Prepared

/-!
# Choosing the covering petals backwards

Reserve an interval for one label and make the remaining choices above that interval. The
remaining petals form a finite set of rows. A representative in the reserved interval which
avoids those rows is compatible with all the choices made so far.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R H I p r k f i j α η δ q : ZFSet.{u}} {hR : R ∈ V}

private theorem Petals.prepend (h : Petals V R I p r k)
    (hi : i ∈ I) (hηi : η ∈ i) (hm : HasMatch V R H I p r f j α η)
    (hq : q ∈ (poset hR).P) (hqi : (poset hR).Le q (apply p i))
    (hh : ∀ x ∈ q \ r, η ∈ x) :
    ∃ l ∈ I, l ∈ η ∧ apply f j ∩ apply H i = apply f l ∩ apply H i ∧
      ∃ t ∈ (poset hR).P, (poset hR).Le t q ∧ (poset hR).Le t (apply p l) ∧
        ∀ x ∈ t \ r, α ∈ x := by
  have hqf := (mem_poset.mp hq).1
  have hF : q \ r ∈ finSubsetsIn V (aleph1In V) :=
    mem_finSubsetsIn_of_subset aleph1In_mem hqf fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
  obtain ⟨l, hl, hlη, he, hs, ha, hmiss⟩ := hm.2 _ hF i (h.sub hi) (ZFSet.mem_asymm hηi)
  have hqr : r ⊆ q := fun _ hx ↦ (le_iff.mp hqi).2.2 (h.root i hi hx)
  have hlp : apply p l ∈ (poset hR).P := h.free l hl
  have hc : (poset hR).Compat (apply p l) q := by
    refine compat_of_misses hlp hq (fun _ hx hy ↦ ZFSet.mem_sdiff.mpr
      ⟨hx, fun hr ↦ hy (hqr hr)⟩)
      (fun _ hx hy ↦ ZFSet.mem_sdiff.mpr ⟨hx, fun hr ↦ hy (h.root l hl hr)⟩)
      hmiss fun x hx y hy hxy ↦ ?_
    have hx1 := subset_of_mem_finSubsetsIn aleph1In_mem hF hx
    exact (ZFSet.mem_asymm hxy (mem_aleph1In_trans hx1 (hs hy) (hh x hx))).elim
  have hu := union_mem_poset hc
  refine ⟨l, hl, hlη, he, _, hu,
    le_iff.mpr ⟨hu, hq, fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩,
    le_iff.mpr ⟨hu, hlp, fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩, fun x hx ↦ ?_⟩
  obtain ⟨hx, hxr⟩ := ZFSet.mem_sdiff.mp hx
  rcases ZFSet.mem_union.mp hx with hx | hx
  · exact ha x (ZFSet.mem_sdiff.mpr ⟨hx, hxr⟩)
  exact mem_aleph1In_trans (subset_of_mem_finSubsetsIn aleph1In_mem hqf hx)
    hm.1 (hh x (ZFSet.mem_sdiff.mpr ⟨hx, hxr⟩))

/-- Simultaneously replace a finite set of labels by representatives compatible with the
target condition, keeping agreement inside the distinguished set of the target. -/
theorem Petals.replace (h : Petals V R I p r k) (hR : R ∈ V)
    (hi : i ∈ I) (hδ : δ ∈ aleph1In V) (hδi : δ ∈ i) (hh : ∀ x ∈ apply p i \ r, δ ∈ x)
    {K : Set ZFSet.{u}} (hK : K.Finite)
    (hm : ∀ j ∈ K, ∀ α ∈ δ, ∃ η ∈ δ, HasMatch V R H I p r f j α η)
    (hα : α ∈ δ) :
    ∃ q ∈ (poset hR).P, (poset hR).Le q (apply p i) ∧ (∀ x ∈ q \ r, α ∈ x) ∧
      ∃ E ∈ finSubsetsIn V (aleph1In V), E ⊆ I ∩ δ ∧ (∀ l ∈ E, (poset hR).Le q (apply p l)) ∧
        ∀ j ∈ K, Covers f E (apply f j ∩ apply H i) := by
  induction K, hK using Set.Finite.induction_on generalizing α with
  | empty =>
    have hp : apply p i ∈ (poset hR).P := h.free i hi
    refine ⟨_, hp, .refl hp, fun x hx ↦ ?_, ∅, empty_mem_finSubsetsIn aleph1In_mem,
      ZFSet.empty_subset _, fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim, fun _ hx ↦ hx.elim⟩
    exact mem_aleph1In_trans (subset_of_mem_finSubsetsIn aleph1In_mem (h.finite hi) hx)
      hα (hh x hx)
  | @insert j K _ _ ih =>
    obtain ⟨η, hη, hmatch⟩ := hm j (.inl rfl) α hα
    obtain ⟨q, hq, hqi, hhi, E, hE, hes, heq, hc⟩ :=
      ih (fun y hy ↦ hm y (.inr hy)) hη
    obtain ⟨l, hl, hlη, he, t, ht, htq, htl, hta⟩ :=
      h.prepend hi (mem_aleph1In_trans (h.sub hi) hη hδi) hmatch hq hqi hhi
    refine ⟨t, ht, htq.trans hqi, hta, _, insert_mem_finSubsetsIn aleph1In_mem (h.sub hl) hE,
      fun y hy ↦ ?_, fun y hy ↦ ?_, fun y hy x hx ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
      exacts [ZFSet.mem_inter.mpr ⟨hl, mem_aleph1In_trans hδ hlη hη⟩, hes hy]
    · rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
      exacts [htl, htq.trans (heq y hy)]
    · rcases hy with rfl | hy
      · rw [he] at hx
        exact ⟨l, ZFSet.mem_insert _ _, (ZFSet.mem_inter.mp hx).1⟩
      obtain ⟨z, hz, hxz⟩ := hc y hy x hx
      exact ⟨z, ZFSet.mem_insert_of_mem _ hz, hxz⟩

end TopologyByExample.Forcing.LabelCovers
