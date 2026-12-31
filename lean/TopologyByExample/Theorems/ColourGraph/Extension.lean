/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Clopen
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Locally constant extension from a nowhere dense set

Encode the required values by binary sequences. Extend each Boolean
coordinate by a clopen neighbourhood and use the P-space property to
decide all of them on one neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {D ι Y : Type*} [TopologicalSpace D] [T1Space D] [PSpace D] [Nonempty Y]

/-- Any map on a nowhere dense subset taking values in a nonempty set
of size at most continuum extends to a locally constant map. -/
theorem ClopenOnNowhereDense.extend (h : ClopenOnNowhereDense D)
    (e : ι ↪ D) (hn : IsNowhereDense (range e)) (c : Y ↪ (ℕ → Bool)) (f : ι → Y) :
    ∃ q : D → Y, IsLocallyConstant q ∧ ∀ i, q (e i) = f i := by
  classical
  let A (n : ℕ) := e '' {i | c (f i) n = true}
  let B (n : ℕ) := e '' {i | c (f i) n ≠ true}
  have aux (n : ℕ) : ∃ U : Set D, IsClopen U ∧ ∀ i, e i ∈ U ↔ c (f i) n = true := by
    have hab : A n ⊆ (B n)ᶜ := by
      rintro _ ⟨i,hi,rfl⟩ ⟨j,hj,he⟩
      exact hj (e.injective he ▸ hi)
    have hb : IsClosed (B n) := h.closed (hn.mono (image_subset_range _ _))
    obtain ⟨U,hu,hs,ht⟩ := h _ _ (hn.mono (image_subset_range _ _)) hb.isOpen_compl hab
    exact ⟨U,hu,fun i ↦ ⟨fun hi ↦ Classical.byContradiction
      fun hne ↦ ht hi ⟨i,hne,rfl⟩,fun hi ↦ hs ⟨i,hi,rfl⟩⟩⟩
  choose U hu he using aux
  let p (x : D) (n : ℕ) := decide (x ∈ U n)
  have hp : IsLocallyConstant p := by
    refine (IsLocallyConstant.iff_exists_open _).mpr fun x ↦ ?_
    have ex (n : ℕ) : ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, p y n = p x n := by
      by_cases hx : x ∈ U n
      · exact ⟨_,(hu n).isOpen,hx,fun y hy ↦ by simp [p,hx,hy]⟩
      exact ⟨_,(hu n).compl.isOpen,hx,fun y (hy : y ∉ U n) ↦ by simp [p,hx,hy]⟩
    choose W ho hx hh using ex
    exact ⟨_,PSpace.isOpen_iInter W ho,mem_iInter.mpr hx,
      fun _ hy ↦ funext fun n ↦ hh n _ (mem_iInter.mp hy n)⟩
  refine ⟨_,hp.comp (invFun c),fun i ↦ ?_⟩
  have hi : p (e i) = c (f i) := funext fun n ↦ by simp [p,he n i]
  rw [comp_apply,hi,leftInverse_invFun c.injective]

end TopologyByExample.ColourGraph
