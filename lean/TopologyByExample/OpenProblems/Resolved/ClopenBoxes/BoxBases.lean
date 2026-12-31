/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Clopen boxes with nested coordinate bases

Use nested clopen neighbourhood bases in the factors to obtain a
basis of clopen sets for the box topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClopenBoxes

variable {R : Type} [TopologicalSpace R]

/-- The countable box power. -/
def Space (R : Type) := ℕ → R

/-- A box with given factors. -/
def box (V : ℕ → Set R) : Set (Space R) := {x | ∀ j, x j ∈ V j}

instance : TopologicalSpace (Space R) :=
  generateFrom {S | ∃ V : ℕ → Set R, (∀ n, IsOpen (V n)) ∧ S = Set.pi univ V}

theorem open_box {V : ℕ → Set R} (hV : ∀ j, IsOpen (V j)) : IsOpen (box V) := by
  apply isOpen_generateFrom_of_mem
  refine ⟨V, hV, ?_⟩
  ext x
  exact ⟨fun h j _ ↦ h j, fun h j ↦ h j (mem_univ _)⟩

theorem continuous_at_coord (j : ℕ) : Continuous (fun x : Space R ↦ x j) := by
  classical
  rw [continuous_def]
  intro U hu
  let V (n : ℕ) := if n = j then U else (univ : Set R)
  have hv : ∀ n, IsOpen (V n) := by
    intro n
    unfold V
    split
    · exact hu
    · exact isOpen_univ
  have he : (fun x : Space R ↦ x j) ⁻¹' U = box V := by
    ext x
    simp [V, box]
  rw [he]
  exact open_box hv

theorem clopen_box {V : ℕ → Set R} (hV : ∀ j, IsClopen (V j)) : IsClopen (box V) := by
  refine ⟨?_, open_box fun j ↦ (hV j).isOpen⟩
  have he : box V = ⋂ j, (fun x : Space R ↦ x j) ⁻¹' V j := by
    ext x
    simp [box]
  rw [he]
  exact isClosed_iInter fun j ↦ (hV j).isClosed.preimage (continuous_at_coord j)

instance [T2Space R] : T2Space (Space R) := by
  constructor
  intro x y h
  obtain ⟨j, hj⟩ := Function.ne_iff.mp h
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hj
  exact ⟨_, _, hu.preimage (continuous_at_coord j), hv.preimage (continuous_at_coord j), hx, hy,
    hd.preimage _⟩

/-- Nested clopen neighbourhood bases at the points of a factor. -/
structure Bases (R : Type) [TopologicalSpace R] where
  /-- The neighbourhood of index n. -/
  B : R → ℕ → Set R
  /-- These neighbourhoods are clopen. -/
  clopen : ∀ a n, IsClopen (B a n)
  /-- The centre belongs to each neighbourhood. -/
  centre : ∀ a n, a ∈ B a n
  /-- Higher indices give a decreasing neighbourhood basis. -/
  basis : ∀ a, (𝓝 a).HasAntitoneBasis (B a)

theorem bases [FirstCountableTopology R] [ZeroDimensionalSpace R] : Nonempty (Bases R) := by
  choose B hb h using fun a : R ↦
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp ‹_› a).exists_antitone_subbasis
  exact ⟨B, fun a n ↦ (hb a n).1, fun a n ↦ (hb a n).2, h⟩

theorem Bases.refine (b : Bases R) {U : Set (Space R)} (hu : IsOpen U) {x : Space R}
    (hx : x ∈ U) : ∃ f : ℕ → ℕ, box (fun j ↦ b.B (x j) (f j)) ⊆ U := by
  change GenerateOpen _ U at hu
  induction hu with
  | basic s hs =>
    obtain ⟨V, hv, rfl⟩ := hs
    choose f _ hf using fun j ↦ (b.basis (x j)).toHasBasis.mem_iff.mp
      ((hv j).mem_nhds (hx j (mem_univ _)))
    exact ⟨f, fun _ hy j _ ↦ hf j (hy j)⟩
  | univ => exact ⟨0, subset_univ _⟩
  | inter s t _ _ hs ht =>
    obtain ⟨f, hf⟩ := hs hx.1
    obtain ⟨g, hg⟩ := ht hx.2
    exact ⟨fun j ↦ max (f j) (g j), fun y hy ↦
      ⟨hf fun j ↦ (b.basis (x j)).antitone (le_max_left _ _) (hy j),
        hg fun j ↦ (b.basis (x j)).antitone (le_max_right _ _) (hy j)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨V, hv, h⟩ := hx
    obtain ⟨f, hf⟩ := ih V hv h
    exact ⟨f, hf.trans (subset_sUnion_of_mem hv)⟩

/-- A neighbourhood avoiding every basic set with a specified centre
that omits a given point. -/
theorem Bases.avoid (b : Bases R) (a y : R) :
    ∃ U : Set R, IsOpen U ∧ y ∈ U ∧ ∀ k, y ∉ b.B a k → Disjoint U (b.B a k) := by
  classical
  by_cases h : ∃ k, y ∉ b.B a k
  · exact ⟨_, (b.clopen a (Nat.find h)).isClosed.isOpen_compl, Nat.find_spec h, fun k hk ↦
      disjoint_compl_left.mono_right ((b.basis a).antitone (Nat.find_min' h hk))⟩
  · exact ⟨univ, isOpen_univ, mem_univ _, fun k hk ↦ (h ⟨k, hk⟩).elim⟩

end TopologyByExample.OpenProblems.Resolved.ClopenBoxes
