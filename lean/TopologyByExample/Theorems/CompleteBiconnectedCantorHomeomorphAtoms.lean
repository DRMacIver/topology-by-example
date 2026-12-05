/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorHomeomorphTools

/-!
# Splitting matched finite clopen atoms with a prescribed compact graph

A compact partial matching with injective second projection prescribes a
closed positive and negative set inside each atom. Nowhere denseness of its
projection leaves room to realize every required nonempty side of a split.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [CompactSpace Y] [T2Space Y]
  [ZeroDimensionalSpace Y] [PerfectSpace Y] [Finite ι]

omit [T2Space Y] [ZeroDimensionalSpace Y] [PerfectSpace Y] [Finite ι] in
/-- Matched compact clopen families have exactly the same inhabited complete atoms. -/
theorem fibre_nonempty_iff {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) (t : ι → Bool) :
    (fibre A t).Nonempty ↔ (fibre B t).Nonempty := by
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨y, hy⟩ := h.exists_signature x
    exact ⟨y, hy.trans hx⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, hx⟩ := h.symm.exists_signature y
    exact ⟨x, hx.trans hy⟩

/-- One atom can be split while respecting a compact prescribed partial matching. -/
theorem exists_atom_split {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) {K : Set (X × Y)} (hKc : IsCompact K)
    (hKi : Set.InjOn Prod.snd K) (hKn : IsNowhereDense (Prod.snd '' K))
    (hKs : ∀ p ∈ K, signature A p.1 = signature B p.2)
    (U : Clopens X) (t : ι → Bool) :
    ∃ V : Clopens Y, (V : Set Y) ⊆ fibre B t ∧
      ((V : Set Y).Nonempty ↔ (fibre A t ∩ (U : Set X)).Nonempty) ∧
      ((fibre B t ∩ (V : Set Y)ᶜ).Nonempty ↔ (fibre A t ∩ (U : Set X)ᶜ).Nonempty) ∧
      ∀ p ∈ K, signature A p.1 = t → (p.1 ∈ U ↔ p.2 ∈ V) := by
  classical
  have hAC := isClopen_fibre_finite A t
  have hBC := isClopen_fibre_finite B t
  by_cases hp : (fibre A t ∩ (U : Set X)).Nonempty
  swap
  · refine ⟨⊥, empty_subset _, ?_, ?_, ?_⟩
    · simpa using hp
    · constructor
      · intro hn
        obtain ⟨x, hx⟩ := (fibre_nonempty_iff h t).mpr (by simpa using hn)
        exact ⟨x, hx, fun hxU ↦ hp ⟨x, hx, hxU⟩⟩
      · rintro ⟨x, hx, _⟩
        simpa using (fibre_nonempty_iff h t).mp ⟨x, hx⟩
    · intro p hpK hpt
      constructor
      · intro hpU
        exact (hp ⟨p.1, hpt, hpU⟩).elim
      · exact False.elim
  by_cases hn : (fibre A t ∩ (U : Set X)ᶜ).Nonempty
  swap
  · refine ⟨⟨fibre B t, hBC⟩, subset_rfl, ?_, ?_, ?_⟩
    · exact iff_of_true ((fibre_nonempty_iff h t).mp (hp.mono inter_subset_left)) hp
    · simpa using hn
    · intro p hpK hpt
      refine ⟨fun _ ↦ (hKs p hpK).symm.trans hpt, fun _ ↦ ?_⟩
      by_contra hpU
      exact hn ⟨p.1, hpt, hpU⟩
  let L := Prod.snd '' (K ∩ Prod.fst ⁻¹' (fibre A t ∩ (U : Set X)))
  let N := Prod.snd '' (K ∩ Prod.fst ⁻¹' (fibre A t ∩ (U : Set X)ᶜ))
  have hLc : IsCompact L := (hKc.inter_right
    ((hAC.inter U.isClopen).isClosed.preimage continuous_fst)).image continuous_snd
  have hNc : IsCompact N := (hKc.inter_right
    ((hAC.inter U.isClopen.compl).isClosed.preimage continuous_fst)).image continuous_snd
  have hLF : L ⊆ Prod.snd '' K := image_mono inter_subset_left
  have hNF : N ⊆ Prod.snd '' K := image_mono inter_subset_left
  have hLC : L ⊆ fibre B t := by
    rintro y ⟨p, ⟨hpK, hpt, _⟩, rfl⟩
    exact (hKs p hpK).symm.trans hpt
  have hLN : Disjoint L N := by
    refine disjoint_left.mpr ?_
    rintro y ⟨p, ⟨hpK, _, hpU⟩, hpy⟩ ⟨q, ⟨hqK, _, hqU⟩, hqy⟩
    have hpq := hKi hpK hqK (hpy.trans hqy.symm)
    exact hqU (hpq ▸ hpU)
  obtain ⟨V, hVB, hLV, hVN, hVn, hBVn⟩ := exists_clopen_split
    (C := ⟨fibre B t, hBC⟩) ((fibre_nonempty_iff h t).mp (hp.mono inter_subset_left))
    (hKc.image continuous_snd).isClosed hKn hLc hNc hLC hLF hNF hLN
  refine ⟨V, hVB, iff_of_true hVn hp, iff_of_true hBVn hn, ?_⟩
  intro p hpK hpt
  constructor
  · intro hpU
    exact hLV ⟨p, ⟨hpK, hpt, hpU⟩, rfl⟩
  · intro hpV
    by_contra hpU
    exact disjoint_left.mp hVN hpV ⟨p, ⟨hpK, hpt, hpU⟩, rfl⟩

end TopologyByExample.Conj5CantorHomeomorph
