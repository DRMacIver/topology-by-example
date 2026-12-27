/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
import Mathlib.Tactic.TypeStar

/-!
# Ultranormality from σ-locally finite clopen bases

Local finiteness groups all basic sets inside an open set into
countably many clopen sets. An elementary first occurrence argument
then produces a clopen separator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltranormalSpace
variable {X : Type*} [TopologicalSpace X]

/-- If every open set is a countable union of clopens, disjoint closed sets
can be separated by a clopen. -/
theorem of_countable_clopen_unions
    (h : ∀ U : Set X, IsOpen U → ∃ F : ℕ → Set X, (∀ n, IsClopen (F n)) ∧ (⋃ n, F n) = U) :
    UltranormalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, hu, he⟩ := h _ hb.isOpen_compl
  obtain ⟨V, hv, hf⟩ := h _ ha.isOpen_compl
  let W (n : ℕ) := U n \ ⋃ k ≤ n, V k
  have hw (n : ℕ) : IsClopen (W n) :=
    (hu n).diff ((finite_Iic n).isClopen_biUnion fun i _ ↦ hv i)
  have hl : A ⊆ ⋃ n, W n := by
    intro x hx
    have hy : x ∈ Bᶜ := disjoint_left.mp hd hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset hy)
    refine mem_iUnion.mpr ⟨n, hn, ?_⟩
    intro hz
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hz
    exact hf.subset (mem_iUnion.mpr ⟨i, hi⟩) hx
  refine ⟨_, ⟨isOpen_compl_iff.mp ?_, isOpen_iUnion fun n ↦ (hw n).isOpen⟩, hl, ?_⟩
  · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hf.symm.subset (show x ∈ Aᶜ from fun h ↦ hx (hl h)))
    have ho := (hv n).diff ((finite_Iio n).isClopen_biUnion fun i _ ↦ hw i)
    refine mem_of_superset (ho.isOpen.mem_nhds (x := x) ⟨hn, ?_⟩) ?_
    · intro hs
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hs
      exact hx (mem_iUnion.mpr ⟨i, hi⟩)
    rintro y ⟨hy, hy'⟩ hs
    obtain ⟨i, hi⟩ := mem_iUnion.mp hs
    rcases lt_or_ge i n with hin | hin
    · exact hy' (mem_iUnion₂.mpr ⟨i, hin, hi⟩)
    exact hi.2 (mem_iUnion₂.mpr ⟨n, hin, hy⟩)
  intro x hx hs
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  exact he.subset (mem_iUnion.mpr ⟨n, hn.1⟩) hx

/-- A clopen base which is a countable union of locally finite families suffices. -/
theorem of_clopen_basis {ι : ℕ → Type*} (F : ∀ n, ι n → Set X)
    (hc : ∀ n i, IsClopen (F n i)) (hl : ∀ n, LocallyFinite (F n))
    (hb : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ n i, x ∈ F n i ∧ F n i ⊆ U) :
    UltranormalSpace X := by
  apply of_countable_clopen_unions
  intro U hu
  let G (n : ℕ) (i : {i // F n i ⊆ U}) := F n i.val
  have hf (n) : LocallyFinite (G n) := (hl n).comp_injective Subtype.val_injective
  refine ⟨fun n ↦ ⋃ i, G n i, fun n ↦ ⟨(hf n).isClosed_iUnion (fun i ↦ (hc _ _).isClosed),
    isOpen_iUnion fun i ↦ (hc _ _).isOpen⟩, Subset.antisymm ?_ ?_⟩
  · exact iUnion_subset fun n ↦ iUnion_subset fun i ↦ i.property
  intro x hx
  obtain ⟨n, i, hxi, hi⟩ := hb U hu x hx
  exact mem_iUnion₂.mpr ⟨n, ⟨i, hi⟩, hxi⟩

end TopologyByExample.UltranormalSpace
