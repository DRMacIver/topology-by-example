/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RatioBlocks
public import TopologyByExample.Theorems.FiniteDimensionLabels

/-!
# Finite labellings along a ray

At each vertex and its outgoing edge, bound both the support of a word
and the ratios between its labels. Each edge specialises to its endpoints.
The bounds increase along the ray.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.StageLabels

/-- Vertices and edges of the ray of nonnegative integers. -/
inductive Stage
  | v (n : ℕ)
  | e (n : ℕ)
  deriving DecidableEq

open Stage

instance : Countable Stage := by
  let f : Stage → ℕ × Bool
    | v n => (n, false)
    | e n => (n, true)
  have hf : Function.Injective f := by rintro (n | n) (m | m) <;> simp [f]
  exact hf.countable

/-- A vertex and its outgoing edge have the same height. -/
def height : Stage → ℕ
  | v n | e n => n

@[simp] theorem height_v (n : ℕ) : height (v n) = n := rfl

@[simp] theorem height_e (n : ℕ) : height (e n) = n := rfl

instance : TopologicalSpace Stage where
  IsOpen U := (∀ n, v n ∈ U → e n ∈ U) ∧ (∀ n, v (n + 1) ∈ U → e n ∈ U)
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := ⟨fun n h ↦ ⟨hu.1 n h.1, hv.1 n h.2⟩,
    fun n h ↦ ⟨hu.2 n h.1, hv.2 n h.2⟩⟩
  isOpen_sUnion _ hs := by
    constructor
    · rintro n ⟨U, hu, h⟩
      exact ⟨U, hu, (hs U hu).1 n h⟩
    · rintro n ⟨U, hu, h⟩
      exact ⟨U, hu, (hs U hu).2 n h⟩

theorem open_iff {U : Set Stage} : IsOpen U ↔
    (∀ n, v n ∈ U → e n ∈ U) ∧ (∀ n, v (n + 1) ∈ U → e n ∈ U) := Iff.rfl

theorem left (n : ℕ) : e n ⤳ v n := specializes_iff_forall_open.mpr fun _ h ↦ h.1 n

theorem right (n : ℕ) : e n ⤳ v (n + 1) := specializes_iff_forall_open.mpr fun _ h ↦ h.2 n

instance : AlexandrovDiscrete Stage where
  isOpen_sInter _ hs := ⟨fun n h U hu ↦ (hs U hu).1 n (h U hu),
    fun n h U hu ↦ (hs U hu).2 n (h U hu)⟩

theorem open_height_le (n : ℕ) : IsOpen {s : Stage | height s ≤ n} :=
  ⟨fun _ h ↦ h, fun i h ↦ (Nat.le_succ i).trans h⟩

/-- The labels carried by a finite word. -/
def labels {G : Type*} (x : FiniteLabels.Total G) : Set G :=
  {a | ∃ i, x.val.val i = some a}

variable {G : Type*} [Group G] [Countable G]

/-- Words allowed at height `m`. -/
structure Valid (x : FiniteLabels.Total G) (m : ℕ) : Prop where
  /-- The support ends at or before `m`. -/
  bound : ∀ i, m < i → x.val.val i = none
  /-- Every ratio lies in the finite set allowed at this height. -/
  ratios : ∀ a ∈ labels x, ∀ b ∈ labels x, a⁻¹ * b ∈ RatioBlocks.D G m

theorem Valid.mono {x : FiniteLabels.Total G} {m n : ℕ} (h : Valid x m) (hmn : m ≤ n) :
    Valid x n :=
  ⟨fun i hi ↦ h.bound i (hmn.trans_lt hi),
    fun a ha b hb ↦ RatioBlocks.mono hmn (h.ratios a ha b hb)⟩

/-- The subspace of words and stages satisfying the support and ratio bounds. -/
abbrev Total (G : Type*) [Group G] [Countable G] :=
  {p : FiniteLabels.Total G × Stage // Valid p.1 (height p.2)}

instance : AlexandrovDiscrete (Total G) := by
  have : AlexandrovDiscrete (FiniteLabels.Total G) := FiniteLabels.total_alexandrov
  unfold Total
  infer_instance

instance : Nonempty (Total G) := by
  have he {g : G} (hg : g ∈ labels (FiniteLabels.first G)) : g = 1 := by
    obtain ⟨i, hi⟩ := hg
    cases i with
    | zero => exact (Option.some.inj hi).symm
    | succ => cases hi
  refine ⟨⟨(FiniteLabels.first G, v 0), fun i hi ↦ ?_, fun a ha b hb ↦ ?_⟩⟩
  · cases i with
    | zero => exact (Nat.lt_irrefl _ hi).elim
    | succ => rfl
  · rw [he ha, he hb, inv_mul_cancel]
    exact RatioBlocks.one_mem _

end TopologyByExample.StageLabels
