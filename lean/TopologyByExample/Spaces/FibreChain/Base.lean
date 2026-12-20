/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Maps.Basic

/-!
# Replacing points by finite chains

A neighbourhood of a point contains all higher points in its fibre and all
fibres over a punctured neighbourhood in the base. The projection is open,
and every choice of representatives gives a continuous section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FibreChain

variable {X : Type} {n : X → ℕ}

/-- Replace each point `x` by a chain with `n x + 1` elements. -/
structure Space (n : X → ℕ) where
  /-- The point under this chain. -/
  base : X
  /-- The index in the chain, starting from zero. -/
  level : Fin (n base + 1)

/-- The section choosing the first element. -/
def bottom (n : X → ℕ) (x : X) : Space n := ⟨x, 0⟩

/-- The section choosing the last element. -/
def top (n : X → ℕ) (x : X) : Space n := ⟨x, Fin.last _⟩

variable [TopologicalSpace X]

/-- The two conditions on opens in the chain space. -/
def Open (s : Set (Space n)) : Prop :=
  (∀ x (i j : Fin (n x + 1)), i ≤ j → (⟨x, i⟩ : Space n) ∈ s → (⟨x, j⟩ : Space n) ∈ s) ∧
  ∀ z ∈ s, ∃ U : Set X, IsOpen U ∧ z.base ∈ U ∧ ∀ w : Space n, w.base ∈ U → w.base ≠ z.base → w ∈ s

instance : TopologicalSpace (Space n) where
  IsOpen := Open
  isOpen_univ := ⟨fun _ _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨univ, isOpen_univ, trivial,
    fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ h k := by
    refine ⟨fun x i j hij hz ↦ ⟨h.1 x i j hij hz.1, k.1 x i j hij hz.2⟩, ?_⟩
    intro z hz
    obtain ⟨U, hU, hu, f⟩ := h.2 z hz.1
    obtain ⟨V, hV, hv, g⟩ := k.2 z hz.2
    exact ⟨U ∩ V, hU.inter hV, ⟨hu, hv⟩, fun w hw e ↦ ⟨f w hw.1 e, g w hw.2 e⟩⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro x i j hij ⟨s, hs, hi⟩
      exact ⟨s, hs, (h s hs).1 x i j hij hi⟩
    rintro z ⟨s, hs, hz⟩
    obtain ⟨U, hU, hu, f⟩ := (h s hs).2 z hz
    exact ⟨U, hU, hu, fun w hw e ↦ ⟨s, hs, f w hw e⟩⟩

/-- Opens contain final segments and nearby fibres. -/
theorem isOpen_iff {s : Set (Space n)} : IsOpen s ↔ Open s := Iff.rfl

/-- Projection onto the underlying space is continuous. -/
theorem continuous_base : Continuous (Space.base (n := n)) :=
  continuous_def.mpr fun s hs ↦ isOpen_iff.mpr ⟨fun _ _ _ _ h ↦ h,
    fun _ h ↦ ⟨s, hs, h, fun _ hw _ ↦ hw⟩⟩

/-- Any choice of a single point from each fibre is continuous. -/
theorem continuous_section {f : X → Space n} (h : ∀ x, (f x).base = x) : Continuous f := by
  refine continuous_def.mpr fun s hs ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U, hU, hu, g⟩ := (isOpen_iff.mp hs).2 (f x) hx
  refine Filter.mem_of_superset (hU.mem_nhds (h x ▸ hu : x ∈ U)) fun y hy ↦ ?_
  by_cases e : y = x
  · exact e.symm ▸ hx
  exact g (f y) (by rwa [h]) (by rwa [h, h])

/-- The bottom section is continuous. -/
theorem continuous_bottom : Continuous (bottom n) := continuous_section fun _ ↦ rfl

/-- The top section is continuous. -/
theorem continuous_top : Continuous (top n) := continuous_section fun _ ↦ rfl

/-- Projection maps open sets to open sets. -/
theorem open_base : IsOpenMap (Space.base (n := n)) := by
  intro s hs
  have he : Space.base '' s = top n ⁻¹' s := by
    ext x
    constructor
    · rintro ⟨⟨x, i⟩, hi, rfl⟩
      exact (isOpen_iff.mp hs).1 x i _ (Fin.le_last i) hi
    exact fun hx ↦ ⟨top n x, hx, rfl⟩
  rw [he]
  exact hs.preimage continuous_top

/-- Every point specializes to the bottom of its fibre. -/
theorem specializes_bottom (z : Space n) : z ⤳ bottom n z.base :=
  specializes_iff_forall_open.mpr fun _ hs ↦ (isOpen_iff.mp hs).1 _ 0 z.level (Fin.zero_le _)

/-- The top of a fibre specializes to every point in it. -/
theorem specializes_top (z : Space n) : top n z.base ⤳ z :=
  specializes_iff_forall_open.mpr fun _ hs ↦ (isOpen_iff.mp hs).1 _ z.level _ (Fin.le_last _)

/-- Removing a proper initial segment in a single fibre gives an open set. -/
theorem isOpen_cut [T1Space X] (x : X) (j : Fin (n x + 1)) :
    IsOpen {w : Space n | w.base ≠ x ∨ j.val ≤ w.level.val} := by
  refine isOpen_iff.mpr ⟨fun _ _ _ h hw ↦ Or.imp_right (fun a ↦ le_trans a h) hw, ?_⟩
  intro z _
  by_cases h : z.base = x
  · exact ⟨univ, isOpen_univ, trivial, fun w _ e ↦ Or.inl (h ▸ e)⟩
  exact ⟨{x}ᶜ, isClosed_singleton.isOpen_compl, h, fun _ hw _ ↦ Or.inl hw⟩

/-- The specialization relation within a fibre is the chain order. -/
theorem specializes_iff [T1Space X] (x : X) (i j : Fin (n x + 1)) :
    (⟨x, i⟩ : Space n) ⤳ ⟨x, j⟩ ↔ j ≤ i := by
  constructor
  · intro h
    exact (h.mem_open (isOpen_cut x j) (Or.inr le_rfl)).resolve_left (not_not.mpr rfl)
  exact fun h ↦ specializes_iff_forall_open.mpr fun _ hs ↦ (isOpen_iff.mp hs).1 x j i h

end TopologyByExample.FibreChain
