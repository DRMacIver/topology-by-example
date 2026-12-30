/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Regular

/-!
# Adjoining one clopen separator

The new bit is forced to be true on the closure of the interior of the first
closed set. Away from both closed sets it agrees with a prescribed bit. Each new
basic open therefore contains an old open restricted by the prescribed bit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ClopenRefinement

/-- A pair is eligible for a cut if it is separated, or if both sets are
nowhere dense and they are disjoint. -/
def Eligible {X : Type*} [TopologicalSpace X] (A B : Set X) : Prop :=
  (Disjoint (closure A) B ∧ Disjoint A (closure B)) ∨
    (Disjoint A B ∧ IsNowhereDense A ∧ IsNowhereDense B)

/-- Every eligible pair admits a clopen separator. -/
def HasSeparators (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, Eligible A B →
    ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ Disjoint C B

variable {X : Type*} [TopologicalSpace X]

/-- Clopen separators give complementary open neighborhoods. -/
theorem HasSeparators.completelyNormal (h : HasSeparators X) : CompletelyNormalSpace X := by
  constructor
  intro A B ha hb
  obtain ⟨C, hc, hac, hd⟩ := h A B (.inl ⟨ha, hb⟩)
  exact separatedNhds_iff_disjoint.mp ⟨C, Cᶜ, hc.2, hc.1.isOpen_compl, hac,
    fun _ h' ↦ disjoint_left.mp hd.symm h', disjoint_compl_right⟩

/-- A clopen separator between an open set and its exterior is exactly its closure. -/
theorem HasSeparators.extremallyDisconnected (h : HasSeparators X) :
    ExtremallyDisconnected X := by
  constructor
  intro A ha
  have hd : Disjoint A (closure (closure A)ᶜ) := by
    refine disjoint_left.mpr fun _ hx hcl ↦ ?_
    obtain ⟨_, hy, hy'⟩ := mem_closure_iff.mp hcl A ha hx
    exact hy' (subset_closure hy)
  obtain ⟨C, hc, hac, hd'⟩ := h A _ (.inl ⟨disjoint_compl_right, hd⟩)
  have he : closure A = C := subset_antisymm (closure_minimal hac hc.1)
    (fun _ hx ↦ Classical.byContradiction fun h' ↦ disjoint_left.mp hd' hx h')
  exact he.symm ▸ hc.2

/-- A nowhere dense set can be separated from any point of its closure outside it. -/
theorem HasSeparators.closed_of_nowhereDense (h : HasSeparators X) (A : Set X)
    (ha : IsNowhereDense A) : IsClosed A := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  have hd : Disjoint A {x} := disjoint_singleton_right.mpr hn
  have hx' := ha.closure.mono (singleton_subset_iff.mpr hx)
  obtain ⟨C, hc, hs, hd'⟩ := h A {x} (.inr ⟨hd, ha, hx'⟩)
  exact disjoint_singleton_right.mp hd' (closure_minimal hs hc.1 hx)

open scoped Classical in
/-- The bit to activate for a pair of sets, using the auxiliary bit on the exterior. -/
noncomputable def cut (A B : Set X) (t : X → Bool) (x : X) : Bool :=
  decide (x ∈ closure (interior (closure A)) ∨
    (x ∈ A ∧ x ∉ interior (closure B)) ∨ (x ∉ closure B ∧ t x = true))

open scoped Classical in
private theorem cut_iff {A B : Set X} {t : X → Bool} {x : X} :
    cut A B t x = true ↔ x ∈ closure (interior (closure A)) ∨
      (x ∈ A ∧ x ∉ interior (closure B)) ∨ (x ∉ closure B ∧ t x = true) :=
  decide_eq_true_iff

/-- On an eligible pair, the cut places the two sets on opposite sides. -/
theorem cut_separates {A B : Set X} (t : X → Bool)
    (h : Eligible A B) :
    A ⊆ {x | cut A B t x = true} ∧ Disjoint {x | cut A B t x = true} B := by
  have h' : Disjoint (closure (interior (closure A))) B ∧
      Disjoint A (interior (closure B)) ∧ Disjoint A B := by
    rcases h with ⟨ha, hb⟩ | ⟨hd, ha, hb⟩
    · exact ⟨ha.mono_left (closure_minimal interior_subset isClosed_closure),
        hb.mono_right interior_subset, hb.mono_right subset_closure⟩
    · rw [show interior (closure A) = ∅ from ha, show interior (closure B) = ∅ from hb]
      simp only [closure_empty, empty_disjoint, disjoint_empty, true_and, hd]
  refine ⟨fun _ hx ↦ cut_iff.mpr (.inr (.inl ⟨hx, disjoint_left.mp h'.2.1 hx⟩)),
    disjoint_left.mpr fun _ hx hy ↦ ?_⟩
  rcases cut_iff.mp hx with hu | ⟨hu, _⟩ | ⟨hv, _⟩
  · exact disjoint_left.mp h'.1 hu hy
  · exact disjoint_left.mp h'.2.2 hu hy
  · exact hv (subset_closure hy)

private theorem outside {A O : Set X} (ho : IsOpen O) {x : X} (hx : x ∈ O)
    (h : x ∉ interior (closure A)) : (O ∩ (closure A)ᶜ).Nonempty := by
  by_contra h'
  have hs : O ⊆ closure A :=
    fun y hy ↦ Classical.byContradiction fun hm ↦ h' ⟨y, hy, hm⟩
  exact h (interior_maximal hs ho hx)

/-- Whichever side of the cut meets an old open set, some nonempty old open subset
lands on that side whenever the auxiliary bit has the specified value. -/
theorem cut_refines (A B : Set X) (t : X → Bool) {O : Set X} (ho : IsOpen O)
    {x : X} (hx : x ∈ O) :
    ∃ V ⊆ O, IsOpen V ∧ V.Nonempty ∧
      ∀ y ∈ V, t y = cut A B t x → cut A B t y = cut A B t x := by
  by_cases h : cut A B t x = true
  · rw [h]
    rcases cut_iff.mp h with hu | h'
    · refine ⟨O ∩ interior (closure A), inter_subset_left, ho.inter isOpen_interior,
        mem_closure_iff.mp hu O ho hx, fun _ hy _ ↦ ?_⟩
      exact cut_iff.mpr (.inl (subset_closure hy.2))
    · have hn : x ∉ interior (closure B) :=
        h'.elim And.right fun hv hmem ↦ hv.1 (interior_subset hmem)
      refine ⟨O ∩ (closure B)ᶜ, inter_subset_left, ho.inter isClosed_closure.isOpen_compl,
        outside ho hx hn, fun _ hy ht ↦ ?_⟩
      exact cut_iff.mpr (.inr (.inr ⟨hy.2, ht⟩))
  · have hn : x ∉ closure (interior (closure A)) :=
      fun hx' ↦ h (cut_iff.mpr (.inl hx'))
    have hne := outside ho hx (show x ∉ interior (closure A) from
      fun hx' ↦ hn (subset_closure hx'))
    refine ⟨O ∩ (closure A)ᶜ, inter_subset_left, ho.inter isClosed_closure.isOpen_compl,
      hne, fun y hy ht ↦ Bool.eq_iff_iff.mpr ⟨fun he ↦ ?_, fun he ↦ (h he).elim⟩⟩
    rcases cut_iff.mp he with hu | ⟨hu, _⟩ | ⟨_, hu⟩
    · exact (hy.2 (closure_minimal interior_subset isClosed_closure hu)).elim
    · exact (hy.2 (subset_closure hu)).elim
    · exact ht.symm.trans hu

end TopologyByExample.ClopenRefinement
