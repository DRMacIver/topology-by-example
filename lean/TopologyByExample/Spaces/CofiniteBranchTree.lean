/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiRegular
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Logic.Equiv.List
import Mathlib.Topology.Connected.Clopen

/-!
# A countable quasi-regular cut-point space

Each vertex is the common limit of countably many cofinite rows.
Neighbourhoods at a vertex contain the full descendant branches
starting with all sufficiently high rows. The closure of each such
branch adds at most the vertex itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CofiniteBranchTree

/-- A finite word, with new letters added on the left. -/
def Space := List (ℕ × ℕ)

/-- The empty word. -/
def root : Space := []

instance : Countable Space := inferInstanceAs (Countable (List (ℕ × ℕ)))

instance : Nontrivial Space := ⟨root, [(0, 0)], by intro h; cases h⟩

/-- Child in row n at position j. -/
def child (x : Space) (n j : ℕ) : Space := (n, j) :: x

/-- Descendants through the specified row. -/
def below (x : Space) (n : ℕ) : List (ℕ × ℕ) → Prop
  | [] => False
  | (m, _) :: z => (z = x ∧ m = n) ∨ below x n z

/-- All points reached by starting down the specified row. -/
def branch (x : Space) (n : ℕ) : Set Space := {z | below x n z}

private theorem child_mem (x : Space) (n j : ℕ) : child x n j ∈ branch x n :=
  Or.inl ⟨rfl, rfl⟩

private theorem child_iff {x z : Space} {n m j : ℕ} :
    child z m j ∈ branch x n ↔ z = x ∧ m = n ∨ z ∈ branch x n := Iff.rfl

instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ x n, x ∈ U ∨ (∃ j, child x n j ∈ U) → ∃ b, ∀ j ≥ b, child x n j ∈ U) ∧
    (∀ x ∈ U, ∃ b, ∀ n ≥ b, branch x n ⊆ U)
  isOpen_univ :=
    ⟨fun _ _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩, fun _ _ ↦ ⟨0, fun _ _ ↦ subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro x n h
      have get (A : Set Space) (ha : U ∩ V ⊆ A) :
          x ∈ A ∨ (∃ j, child x n j ∈ A) := h.imp (fun hx ↦ ha hx) (fun ⟨j, hj⟩ ↦ ⟨j, ha hj⟩)
      obtain ⟨b, hb⟩ := hu.1 _ _ (get U inter_subset_left)
      obtain ⟨c, hc⟩ := hv.1 _ _ (get V inter_subset_right)
      exact ⟨max b c, fun j hj ↦ ⟨hb j (le_of_max_le_left hj), hc j (le_of_max_le_right hj)⟩⟩
    intro x hx
    obtain ⟨b, hb⟩ := hu.2 _ hx.1
    obtain ⟨c, hc⟩ := hv.2 _ hx.2
    exact ⟨max b c, fun n hn ↦ subset_inter (hb n (le_of_max_le_left hn))
      (hc n (le_of_max_le_right hn))⟩
  isOpen_sUnion T ht := by
    constructor
    · intro x n hx
      have someU : ∃ U ∈ T, x ∈ U ∨ (∃ j, child x n j ∈ U) := by
        rcases hx with h | ⟨j, h⟩
        · obtain ⟨U, hu, hm⟩ := mem_sUnion.mp h
          exact ⟨U, hu, .inl hm⟩
        obtain ⟨U, hu, hm⟩ := mem_sUnion.mp h
        exact ⟨U, hu, .inr ⟨j, hm⟩⟩
      obtain ⟨U, hu, h⟩ := someU
      obtain ⟨b, hb⟩ := (ht U hu).1 x n h
      exact ⟨b, fun j hj ↦ mem_sUnion.mpr ⟨U, hu, hb j hj⟩⟩
    intro x hx
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hx
    obtain ⟨b, hb⟩ := (ht U hu).2 x h
    exact ⟨b, fun n hn ↦ (hb n hn).trans (subset_sUnion_of_mem hu)⟩

private def bound : List (ℕ × ℕ) → ℕ
  | [] => 0
  | (n, j) :: x => max (max n j) (bound x)

private theorem bounded {x z : Space} {n : ℕ} (h : z ∈ branch x n) : n ≤ bound z := by
  change below x n z at h
  induction z with
  | nil => exact h.elim
  | cons p z ih =>
    obtain ⟨m, j⟩ := p
    change (z = x ∧ m = n) ∨ below x n z at h
    rcases h with ⟨_, rfl⟩ | hz
    · exact le_max_of_le_left (le_max_left _ _)
    exact le_max_of_le_right (ih hz)

private theorem parent_out (x : Space) (n : ℕ) : x ∉ branch x n := by
  suffices h : ∀ z : List (ℕ × ℕ), below x n z → List.length x < z.length by
    exact fun hx ↦ (lt_irrefl _ (h x hx)).elim
  intro z
  induction z with
  | nil => exact fun h ↦ h.elim
  | cons p z ih =>
    obtain ⟨m, j⟩ := p
    rintro (⟨rfl, _⟩ | h)
    · simp
    exact Nat.lt_succ_of_lt (ih h)

private theorem subbranch {x z : Space} {n : ℕ} (h : z ∈ branch x n) (k : ℕ) :
    branch z k ⊆ branch x n := by
  intro w hw
  change below z k w at hw
  induction w with
  | nil => exact hw.elim
  | cons p w ih =>
    obtain ⟨m, j⟩ := p
    rcases (show (w = z ∧ m = k) ∨ below z k w from hw) with ⟨rfl, _⟩ | hw
    · exact Or.inr h
    exact Or.inr (ih hw)

private theorem open_branch (x : Space) (n : ℕ) : IsOpen (branch x n) := by
  constructor
  · rintro y k (hy | ⟨j, hj⟩)
    · exact ⟨0, fun _ _ ↦ child_iff.mpr (.inr hy)⟩
    exact ⟨0, fun _ _ ↦ child_iff.mpr (child_iff.mp hj)⟩
  exact fun _ hy ↦ ⟨0, fun k _ ↦ subbranch hy k⟩

private theorem late_child {x y : Space} {n j : ℕ} (hj : bound x < j) :
    child y n j ≠ x := by
  have h : j ≤ bound (child y n j) := le_max_of_le_left (le_max_right _ _)
  exact fun he ↦ hj.not_ge (he ▸ h)

private theorem late_branch {x y z : Space} {n : ℕ} (hn : bound x < n)
    (hz : z ∈ branch y n) : z ≠ x :=
  fun he ↦ hn.not_ge (he ▸ bounded hz)

instance : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ⟨?_, ?_⟩⟩
  · exact fun _ _ _ ↦ ⟨bound x + 1, fun _ hj ↦ late_child hj⟩
  exact fun _ _ ↦ ⟨bound x + 1, fun _ hn _ hz ↦ late_branch hn hz⟩

private def outside (x : Space) (n : ℕ) := {z : Space | z ≠ x ∧ z ∉ branch x n}

private theorem outside_child {x y : Space} {n : ℕ} (hy : y ∈ outside x n)
    (k j : ℕ) (hne : child y k j ≠ x) : child y k j ∈ outside x n :=
  ⟨hne, fun h ↦ hy.2 ((child_iff.mp h).resolve_left fun he ↦ hy.1 he.1)⟩

private theorem outside_high {x y : Space} {n k : ℕ} (hy : y ∈ outside x n)
    (hk : bound x < k) : branch y k ⊆ outside x n := by
  intro z hz
  change below y k z at hz
  induction z with
  | nil => exact hz.elim
  | cons p z ih =>
    obtain ⟨m, j⟩ := p
    have hne : child z m j ≠ x := late_branch hk (show child z m j ∈ branch y k from hz)
    rcases (show (z = y ∧ m = k) ∨ below y k z from hz) with ⟨rfl, _⟩ | hz
    · exact outside_child hy m j hne
    exact outside_child (ih hz) m j hne

private theorem open_outside (x : Space) (n : ℕ) : IsOpen (outside x n) := by
  constructor
  · rintro y k (hy | ⟨j, hj⟩)
    · exact ⟨bound x + 1, fun j hm ↦ outside_child hy k j (late_child hm)⟩
    refine ⟨bound x + 1, fun m hm ↦ ⟨late_child hm, ?_⟩⟩
    exact fun h ↦ hj.2 (child_iff.mpr (child_iff.mp h))
  exact fun _ hy ↦ ⟨bound x + 1, fun _ hk ↦ outside_high hy hk⟩

private theorem clopen_all {U : Set Space} (hu : IsClopen U) (h : root ∈ U) :
    U = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  induction x with
  | nil => exact h
  | cons p x ih =>
    obtain ⟨n, j⟩ := p
    by_contra hn
    obtain ⟨b, hb⟩ := hu.isOpen.1 x n (.inl ih)
    obtain ⟨c, hc⟩ := hu.isClosed.isOpen_compl.1 x n (.inr ⟨j, hn⟩)
    exact hc _ (le_max_right b c) (hb _ (le_max_left b c))

instance : PreconnectedSpace Space := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  by_cases h : root ∈ U
  · exact .inr (clopen_all hu h)
  left
  rw [← compl_compl U, clopen_all hu.compl h, compl_univ]

theorem cut : CutPointSpace Space := by
  have : ConnectedSpace Space := ⟨inferInstance⟩
  refine ⟨fun x h ↦ ?_⟩
  have cover : ({x}ᶜ : Set Space) ⊆ branch x 0 ∪ outside x 0 :=
    fun z hz ↦ (em (z ∈ branch x 0)).imp_right fun h ↦ ⟨hz, h⟩
  have hne (n : ℕ) : child x n 0 ≠ x := by
    intro he
    have hh := child_mem x n 0
    rw [he] at hh
    exact parent_out x n hh
  obtain ⟨z, -, ha, hb⟩ := h _ _ (open_branch x 0) (open_outside x 0) cover
    ⟨_, hne 0, child_mem x 0 0⟩
    ⟨_, hne 1, hne 1, fun hm ↦ (parent_out x 0) ((child_iff.mp hm).resolve_left (by simp))⟩
  exact hb.2 ha

theorem quasiRegular : QuasiRegularSpace Space := by
  rintro U hu ⟨x, hx⟩
  obtain ⟨n, hn⟩ := hu.2 x hx
  refine ⟨_, open_branch x n, ⟨_, child_mem x n 0⟩, ?_⟩
  intro z hz
  by_contra h
  have ho : z ∈ outside x n := ⟨fun he ↦ h (he.symm ▸ hx), fun hm ↦ h (hn n le_rfl hm)⟩
  obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp hz _ (open_outside x n) ho
  exact ha.2 ha'

end TopologyByExample.CofiniteBranchTree
