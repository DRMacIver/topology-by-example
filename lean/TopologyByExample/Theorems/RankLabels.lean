/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Covering.Quotient
import Mathlib.Data.Finset.Max

/-!
# Partial labellings with bounded increases of rank

Ranks increase weakly along the word. A position with a jump in rank
has no label. Every rank carries a fixed label, so words are eventually
constant and the number of changes is bounded by the initial level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RankLabels

/-- Each position carries a label or a blank. -/
abbrev Word (G : Type) := ℕ → Option G

variable {G : Type}

/-- At level m the ranks are between zero and m, and the first m positions are blank. -/
def Valid (x : Word G) (m : ℕ) : Prop :=
  (∀ n < m, x n = none) ∧
  ∃ (c : Fin (m + 1) → G) (l h : ℕ → Fin (m + 1)),
    (∀ n, l n ≤ h n) ∧ (∀ n, h n ≤ l (n + 1)) ∧
    ∀ n ≥ m, x n = if l n = h n then some (c (l n)) else none

/-- The union of the levels. -/
def E (G : Type) : Set (Word G) := {x | ∃ m, Valid x m}

/-- The space of words before taking orbits. -/
abbrev Total (G : Type) := ↥(E G)

/-- Prescribe one label. -/
def slice (n : ℕ) (g : G) : Set (Total G) := {x | x.val n = some g}

instance : TopologicalSpace (Total G) := generateFrom {s | ∃ n g, s = slice n g}

theorem open_slice (n : ℕ) (g : G) : IsOpen (slice n g) :=
  isOpen_generateFrom_of_mem ⟨n, g, rfl⟩

theorem specializes_iff {x y : Total G} :
    x ⤳ y ↔ ∀ n g, y.val n = some g → x.val n = some g := by
  refine ⟨fun h n g hg ↦ h.mem_open (open_slice n g) hg, fun h ↦ ?_⟩
  rw [specializes_iff_pure]
  change pure x ≤ @nhds (Total G) (generateFrom {s | ∃ n g, s = slice n g}) y
  rw [nhds_generateFrom]
  refine le_iInf₂ ?_
  rintro _ ⟨hy, n, g, rfl⟩
  exact le_principal_iff.mpr (h n g hy)

/-- A constant tail starting at m. -/
def point (m : ℕ) (g : G) : Total G :=
  ⟨fun n ↦ if m ≤ n then some g else none, m, fun n hn ↦ ite_eq_right (not_le.mpr hn),
    fun _ ↦ g, fun _ ↦ 0, fun _ ↦ 0, fun _ ↦ le_rfl, fun _ ↦ le_rfl, by simp_all⟩

@[simp] theorem point_val (m : ℕ) (g : G) (n : ℕ) :
    (point m g).val n = if m ≤ n then some g else none := rfl

instance [Nonempty G] : Nonempty (Total G) := Nonempty.map (point 0) inferInstance

/-- The ranks eventually have their largest attained value. -/
theorem tail (x : Total G) : ∃ m g, ∀ n ≥ m, x.val n = some g := by
  obtain ⟨m, _, c, l, h, hl, hh, he⟩ := x.property
  have hm : Monotone l := monotone_nat_of_le_succ fun i ↦ (hl i).trans (hh i)
  obtain ⟨a, ⟨i, rfl⟩, ha⟩ := (Set.toFinite (range l)).exists_maximal (range_nonempty l)
  have hb (j : ℕ) : l j ≤ l i := le_of_not_gt fun hlt ↦
    hlt.not_ge (ha (mem_range_self j) hlt.le)
  refine ⟨max m i, c (l i), fun n hn ↦ ?_⟩
  have h₁ := le_antisymm (hb n) (hm (le_of_max_le_right hn))
  have h₂ := le_antisymm ((hh n).trans (hb _)) (h₁ ▸ hl n : l i ≤ h n)
  rw [he n (le_of_max_le_left hn), h₁, h₂, ite_eq_left rfl]

/-- A finite set of positive tests. -/
def chart (T : Finset ℕ) (a : ℕ → G) : Set (Total G) :=
  {x | ∀ n ∈ T, x.val n = some (a n)}

/-- Every nonempty basic chart specifying at least one entry is contractible. -/
def Tiny (G : Type) : Prop := ∀ (T : Finset ℕ) (a : ℕ → G),
  T.Nonempty → (chart T a).Nonempty → ContractibleSpace ↥(chart T a)

end TopologyByExample.RankLabels
