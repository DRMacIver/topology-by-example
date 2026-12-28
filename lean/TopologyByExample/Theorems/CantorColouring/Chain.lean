/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Layers

/-!
# A chain of sequentially closed pieces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal

variable {X L : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
theorem uncountable_piece {U : Set X} {ι : Type} [Countable ι] (P : ι → Set X)
    (hu : ¬ U.Countable) (h : ∀ x ∈ U, ∃ i, x ∈ P i) :
    ∃ i, ¬ (U ∩ P i).Countable := by
  by_contra! h'
  exact hu ((countable_iUnion h').mono fun x hx ↦ by
    obtain ⟨i, hi⟩ := h x hx
    exact mem_iUnion.mpr ⟨i, hx, hi⟩)

theorem seq_subset {D P : Set X} (hs : D ⊆ P) (hp : IsSeqClosed P) : seqClosure D ⊆ P := by
  rintro x ⟨f, hf, ht⟩
  exact hp (fun n ↦ hs (hf n)) ht

theorem capture_single {P : Set X} (hp : IsSeqClosed P) : Captures P {P} :=
  fun U hs hu ↦ ⟨U, Subset.rfl, hu, fun _ h _ ↦ ⟨P, rfl, seq_subset (h.trans hs) hp⟩⟩

variable [LinearOrder L]

/-- If one countable set needs unboundedly many stages, those stages already
cover the union. Otherwise every countable set fits into one closed piece. -/
theorem capture_chain (P : L → Set X) (hm : Monotone P) (hs : ∀ i, IsSeqClosed (P i))
    (J : Set L) {A : Set X} (hc : ∀ x ∈ A, ∃ j ∈ J, x ∈ P j) :
    Captures A (P '' J) := by
  intro U hu hn
  by_cases hb : ∀ D ⊆ U, D.Countable → ∃ j ∈ J, D ⊆ P j
  · refine ⟨U, Subset.rfl, hn, fun D hd hD ↦ ?_⟩
    obtain ⟨j, hj, hp⟩ := hb D hd hD
    exact ⟨P j, mem_image_of_mem P hj, seq_subset hp (hs j)⟩
  push Not at hb
  obtain ⟨D, hd, hD, h⟩ := hb
  have : Countable D := hD.to_subtype
  choose j hj hp using fun x : D ↦ hc x (hu (hd x.property))
  have hcov (x) (hx : x ∈ U) : ∃ y : D, x ∈ P (j y) := by
    obtain ⟨k, hk, hxk⟩ := hc x (hu hx)
    obtain ⟨y, hy, hyk⟩ := not_subset.mp (h k hk)
    exact ⟨⟨y, hy⟩, hm (le_of_not_ge fun he ↦ hyk (hm he (hp ⟨y, hy⟩))) hxk⟩
  obtain ⟨x, hx⟩ := uncountable_piece (fun x ↦ P (j x)) hn hcov
  exact ⟨_, inter_subset_left, hx, fun _ h _ ↦
    ⟨_, mem_image_of_mem P (hj x), seq_subset (h.trans inter_subset_right) (hs _)⟩⟩

theorem of_chain [WellFoundedLT L] (P : L → Set X) (hm : Monotone P)
    (hs : ∀ i, IsSeqClosed (P i)) (hc : ∀ x, ∃ i, x ∈ P i)
    (hp : ∀ i, Splittable (P i)) : Splittable (univ : Set X) := by
  refine of_layers P ?_ (fun i ↦ capture_single (hs i)) ?_ hp
  · rw [← image_univ]
    apply capture_chain P hm hs
    intro x _
    obtain ⟨i, hi⟩ := hc x
    exact ⟨i, mem_univ _, hi⟩
  · intro i
    apply capture_chain P hm hs
    intro x hx
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hx
    exact ⟨j, hj, h⟩

end TopologyByExample.CantorColouring
