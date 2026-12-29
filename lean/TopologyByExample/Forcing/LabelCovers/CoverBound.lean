/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Stable

/-!
# A countable subfamily gives all the finite covers

If no initial segment suffices, choose ordinals with labels that cannot be covered from the
preceding segment. An unbounded sublist with sufficiently large gaps would then have no
finite coverage witness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B H J I f : ZFSet.{u}}

private theorem gaps (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    {T : ZFSet.{u} → ZFSet.{u} → Prop} (ht : Definable2 V T)
    (h : ∀ α ∈ aleph1In V, ∃ i ∈ J, α ∈ i ∧ T α i) :
    ∃ L ∈ V, L ⊆ J ∧ IsCofinalAleph1In V L ∧
      ∀ i ∈ L, ∃ α ∈ i, T α i ∧ L ∩ i ⊆ α := by
  obtain ⟨C, -, hc, hu, g, hg, hgf, hh⟩ := transitions hJ
    (D := fun α i ↦ α ∈ i ∧ T α i) (E := fun β i ↦ i = β)
    (by zfdef [ht]) (by zfdef) fun α hα ↦ by
      obtain ⟨i, hi, hlt, he⟩ := h α hα
      exact ⟨i, hi, ⟨hlt, he⟩, i, hs hi, rfl⟩
  have hmem {i} (hi : i ∈ ran g) : ∃ α ∈ C, i = apply g α := by
    rw [mem_ran_iff (isFunction_of_isFunc hgf), dom_eq_of_isFunc hgf] at hi
    exact hi
  refine ⟨_, ran_mem hg, ran_subset_of_isFunc hgf, fun α hα ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨β, hβ, hαβ⟩ := hu α hα
    exact ⟨_, apply_mem_ran_of_isFunc hgf hβ,
      mem_aleph1In_trans (hs (apply_mem_codomain hgf hβ)) hαβ (hh β hβ).1.1⟩
  · obtain ⟨α, hα, rfl⟩ := hmem hi
    refine ⟨α, (hh α hα).1.1, (hh α hα).1.2, fun j hj ↦ ?_⟩
    obtain ⟨hj, hji⟩ := ZFSet.mem_inter.mp hj
    obtain ⟨β, hβ, rfl⟩ := hmem hj
    obtain ⟨ξ, -, he, hlt⟩ := (hh β hβ).2
    rw [he]
    refine hlt α hα ?_
    rcases lt_trichotomy_aleph1 (hc hβ) (hc hα) with h | rfl | h
    · exact h
    · exact (ZFSet.mem_irrefl _ hji).elim
    obtain ⟨η, -, he', he'lt⟩ := (hh α hα).2
    have hle : apply g α ∈ β := he'.symm ▸ he'lt β hβ h
    exact (ZFSet.mem_asymm hji (mem_aleph1In_trans (hs (apply_mem_codomain hgf hβ))
      hle (hh β hβ).1.1)).elim

/-- A bounded set of indices suffices for finite covers of the entire list. -/
theorem Good.cover_bound (h : Good V B H) (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hI : I ∈ V) (hIJ : J ⊆ I)
    (hf : f ∈ V) (hff : ZFSet.IsFunc I B f) (hh : ∀ i ∈ J, apply f i ⊆ apply H i) :
    ∃ β ∈ aleph1In V, ∀ i ∈ J, ∃ F ∈ finSubsetsIn V (aleph1In V),
      F ⊆ J ∩ β ∧ Covers f F (apply f i) := by
  by_contra! hno
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  have hc := def_covers (V := V)
  let T (α i : ZFSet.{u}) : Prop := ∀ F ∈ finSubsetsIn V (aleph1In V),
    F ⊆ J ∩ α → ¬ Covers f F (apply f i)
  have ht : Definable2 V T := by zfdef [hc]
  obtain ⟨L, hL, hLJ, hlu, hl⟩ := gaps hJ hs ht fun α hα ↦ by
    obtain ⟨i, hi, he⟩ := hno _ (succ_mem_aleph1 hα)
    have hna : i ∉ insert α α := by
      intro hia
      exact he _ (singleton_mem_finSubsetsIn aleph1In_mem (hs hi))
        (fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ ZFSet.mem_inter.mpr ⟨hi, hia⟩)
        fun _ hx ↦ ⟨i, ZFSet.mem_singleton.mpr rfl, hx⟩
    refine ⟨i, hi, ?_, fun F hF hs ↦ he F hF fun j hj ↦ ?_⟩
    · rcases lt_trichotomy_aleph1 hα (hs hi) with h | rfl | h
      exacts [h, (hna (ZFSet.mem_insert _ _)).elim, (hna (ZFSet.mem_insert_of_mem _ h)).elim]
    obtain ⟨hj, hja⟩ := ZFSet.mem_inter.mp (hs hj)
    exact ZFSet.mem_inter.mpr ⟨hj, ZFSet.mem_insert_of_mem _ hja⟩
  obtain ⟨i, hi, F, hF, hs, he⟩ := h.cover_subset hL (fun _ h ↦ hs (hLJ h)) hlu hI
    (fun _ h ↦ hIJ (hLJ h)) hf hff fun i hi ↦ hh i (hLJ hi)
  obtain ⟨α, -, hn, hb⟩ := hl i hi
  exact hn F hF (fun _ hj ↦ ZFSet.mem_inter.mpr
    ⟨hLJ (ZFSet.mem_inter.mp (hs hj)).1, hb (hs hj)⟩) he

end TopologyByExample.Forcing.LabelCovers
