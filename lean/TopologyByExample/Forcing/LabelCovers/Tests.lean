/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Bounds

/-!
# Filter bases from finite tests

Within each bounded block the sets of petals passing individual finite tests form a filter
base. The union of two tests is a common refinement. The block condition then provides a common
bound for passing all these tests while also avoiding a prescribed finite set of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k α β : ZFSet.{u}}
  {H : ZFSet.{u} → ZFSet.{u} → Prop}
  {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

private theorem tests_block (hk : k ∈ ZFSet.omega) (hH : Definable2 V H) (hp : Definable3 V P)
    (hm : ∀ β ∈ aleph1In V, ∀ D E : ZFSet.{u}, D ⊆ E → ∀ s, P β E s → P β D s)
    (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V)
    (he : ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, H β d) →
      ∃ s ∈ finSubsetsIn V (aleph1In V), s ⊆ β ∧ (∀ x ∈ s, x ∉ α) ∧
        HasBijectionIn V k s ∧ P β D s) :
    ∃ C ∈ V, (∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, H β d) →
      ∃ A ∈ C, ∀ s ∈ A, s ∈ finSubsetsIn V (aleph1In V) ∧ s ⊆ β ∧ P β D s) ∧
      Block V k α β C := by
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  have hαV := trans aleph1In_mem hα
  have hβV := trans aleph1In_mem hβ
  have hkV := trans (omega_mem (M := V)) hk
  have hb := definable_hasBijectionIn (V := V)
  let Q (D s : ZFSet.{u}) : Prop := s ⊆ β ∧ (∀ x ∈ s, x ∉ α) ∧ HasBijectionIn V k s ∧ P β D s
  have hQ : Definable2 V Q := by zfdef [hb, hp]
  let T := finSubsetsIn V (aleph1In V)
  let A (D : ZFSet.{u}) := ZFSet.sep (Q D) T
  have hA (D) (hD : D ∈ T) : A D ∈ V := by
    have hDV := trans hfin hD
    exact sep_mem_of_definable (by zfdef [hQ]) hfin
  let C := ZFSet.sep (fun a ↦ ∃ D ∈ T, (∀ d ∈ D, H β d) ∧ a = A D) (powersetIn V T)
  have hT : T ∈ V := hfin
  have hC : C ∈ V := sep_mem_of_definable (by unfold A; zfdef [hH, hQ]) (powersetIn_mem hT)
  have hmem (D) (hD : D ∈ T) (hd : ∀ d ∈ D, H β d) : A D ∈ C :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hT).mpr ⟨hA D hD, ZFSet.sep_subset⟩, D, hD, hd, rfl⟩
  have hsub {D E : ZFSet.{u}} (h : D ⊆ E) : A E ⊆ A D := by
    intro s hs
    obtain ⟨hs, h1, h2, h3, h4⟩ := ZFSet.mem_sep.mp hs
    exact ZFSet.mem_sep.mpr ⟨hs, h1, h2, h3, hm β hβ D E h s h4⟩
  refine ⟨C, hC, fun D hD hd ↦ ⟨_, hmem D hD hd, fun s hs ↦ ?_⟩,
    ⟨_, hmem ∅ (empty_mem_finSubsetsIn aleph1In_mem) fun d hd ↦ (ZFSet.notMem_empty d hd).elim,
      trivial⟩, fun a ha ↦ ?_, fun a ha b hb ↦ ?_, fun a ha s hs ↦ ?_⟩
  · obtain ⟨hs, h1, -, -, h2⟩ := ZFSet.mem_sep.mp hs
    exact ⟨hs, h1, h2⟩
  · obtain ⟨-, D, hD, hd, rfl⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨s, hs, hh⟩ := he D hD hd
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, hh⟩, trivial⟩
  · obtain ⟨-, D, hD, hd, rfl⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨-, E, hE, he, rfl⟩ := ZFSet.mem_sep.mp hb
    exact ⟨_, hmem _ (union_mem_finSubsetsIn aleph1In_mem hD hE)
      (fun d hh ↦ (ZFSet.mem_union.mp hh).elim (hd d) (he d)),
      hsub fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hsub fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  · obtain ⟨-, D, -, -, rfl⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨-, h1, h2, h3, -⟩ := ZFSet.mem_sep.mp hs
    exact ⟨h1, h2, h3⟩

/-- Turn bounded witnesses for finite tests into witnesses avoiding any further finite
collection of vertices. -/
theorem Blocks.reflect (h : Blocks V R) (hk : k ∈ ZFSet.omega) (hH : Definable2 V H)
    (hp : Definable3 V P)
    (hm : ∀ β ∈ aleph1In V, ∀ D E : ZFSet.{u}, D ⊆ E → ∀ s, P β E s → P β D s)
    (he : ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V,
      ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, H β d) →
        ∃ s ∈ finSubsetsIn V (aleph1In V), s ⊆ β ∧ (∀ x ∈ s, x ∉ α) ∧
          HasBijectionIn V k s ∧ P β D s) :
    ∃ ξ ∈ aleph1In V, ∀ F ∈ finSubsetsIn V (aleph1In V), ∃ β ∈ ξ,
      ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, H β d) →
        ∃ s ∈ finSubsetsIn V (aleph1In V), s ⊆ β ∧ P β D s ∧ Misses R s F := by
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  let Q (β C : ZFSet.{u}) : Prop := ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, H β d) →
    ∃ A ∈ C, ∀ s ∈ A, s ∈ finSubsetsIn V (aleph1In V) ∧ s ⊆ β ∧ P β D s
  have hQ : Definable2 V Q := by zfdef [hH, hp]
  obtain ⟨ξ, hξ, hw⟩ := h.uniform hk hQ fun α hα ↦ by
    obtain ⟨β, hβ, he⟩ := he α hα
    exact ⟨β, hβ, tests_block hk hH hp hm hα hβ he⟩
  refine ⟨ξ, hξ, fun F hF ↦ ?_⟩
  obtain ⟨β, hβ, C, -, hc, hh⟩ := hw F hF
  refine ⟨β, hβ, fun D hD hd ↦ ?_⟩
  obtain ⟨A, ha, he⟩ := hc D hD hd
  obtain ⟨s, hs, hm⟩ := hh A ha
  obtain ⟨hs, hb, hp⟩ := he s hs
  exact ⟨s, hs, hb, hp, hm⟩

end TopologyByExample.Forcing.LabelCovers
