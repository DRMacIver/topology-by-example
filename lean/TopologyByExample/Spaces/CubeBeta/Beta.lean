/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Connected
public import TopologyByExample.Spaces.CubeBeta.FiniteFactor
public import TopologyByExample.Spaces.UpperChain.Transfer
public import TopologyByExample.Theorems.DowkerTransfers

/-!
# Reflecting copies of βℕ and failure of pseudoradiality

The core is closed. A free ultrafilter in a copy of βℕ cannot have a
finite neighbourhood, so its image lies in the core or at the tip.
The tip specializes to every such point, ruling it out as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.CubeBeta

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

theorem pseudo_core [CompactSpace K] [Nonempty L] (D : Diagram K L)
    (h : RadialMore.Pseudo (Space D)) : RadialMore.Pseudo K :=
  RadialMore.Pseudo.of_closedEmbedding (closed_embedding D)

theorem free_in_core {f : Ultrafilter ℕ → Space D} (hf : IsEmbedding f)
    {p : Ultrafilter ℕ} (hp : p.toFilter ≤ cofinite) :
    f p = tip ∨ f p ∈ range (inside D) := by
  have h : ¬(basic (f p) ∅).Finite := by
    intro hfin
    have hu := (open_basic (f p) ∅).mem_nhds (basic_empty _)
    have ht := hf.continuous.continuousAt.tendsto.comp p.tendsto_pure_self
    exact infinite_mem hp (ht hu)
      (hfin.preimage (hf.injective.comp Ultrafilter.pure_injective).injOn)
  cases he : f p with
  | tip => exact Or.inl rfl
  | core x => exact Or.inr (mem_range_self _)
  | _ => exact (h (by rw [he]; simp [basic, fork])).elim

theorem beta_core [CompactSpace K] (D : Diagram K L)
    (h : ContainsBetaNat (Space D)) : ContainsBetaNat K := by
  obtain ⟨f, hf⟩ := h.out
  obtain ⟨e, he, hp⟩ := embed_star (infinite_univ : (univ : Set ℕ).Infinite)
  have hmem p := free_in_core hf (hp p).1
  apply lift_betaNat (embedding D) (hf.comp he)
  intro p
  apply (hmem p).resolve_left
  intro ht
  have : Nontrivial (Ultrafilter ℕ) := Ultrafilter.pure_injective.nontrivial
  obtain ⟨q, hq⟩ := exists_ne p
  have hsp : f (e p) ⤳ f (e q) := by
    rw [ht]
    rcases hmem q with h | ⟨x, hx⟩
    · rw [h]
    rw [← hx]
    exact tip_core _ _
  exact hq ((hf.comp he).isInducing.specializes_iff.mp hsp).eq.symm

theorem beta_iff [CompactSpace K] (D : Diagram K L) :
    ContainsBetaNat (Space D) ↔ ContainsBetaNat K := by
  refine ⟨beta_core D, fun h ↦ ?_⟩
  obtain ⟨f, hf⟩ := h.out
  exact ⟨_, (embedding D).comp hf⟩

theorem beta_marked_iff [CompactSpace K] (D : Diagram K L)
    (Y : Type) [TopologicalSpace Y] [Nonempty Y] [Finite Y] :
    ContainsBetaNat (OpenExtension (Space D) × Y) ↔ ContainsBetaNat K := by
  refine ⟨fun h ↦ beta_core D (OpenExtension.betaNat_base (beta_of_prod_finite h)), fun h ↦ ?_⟩
  obtain ⟨f, hf⟩ := ((beta_iff D).mpr h).out
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨_, (isEmbedding_prodMkLeft y).comp (OpenExtension.isEmbedding_some.comp hf)⟩

end TopologyByExample.CubeBeta
