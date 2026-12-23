/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Fusion
public import Mathlib.Order.Lattice.Nat

/-!
# Fusion orders on wide trees

For a wide tree `T` and a number `n` let the level of `T` be the least `m ≥ n` such that all nodes
of `T` of length at least `m` have at least `2 (n + 1)` immediate successors. We write `S ≤ₙ T` if
the subtree `S` contains all nodes of `T` up to this level and each longer node of `S` has at
least `n + 1` immediate successors. These relations are transitive. If `Tₙ₊₁ ≤ₙ Tₙ` for all `n`,
then the intersection of the trees is a wide tree `T` with `T ≤ₙ Tₙ` for all `n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {V : Set ZFSet.{u}} {q s t R S T U : ZFSet.{u}} {k m n : ℕ}

/-- The number `m` is at least `n`, and nodes of length at least `m` have at least `2 (n + 1)`
immediate successors. -/
def IsBound (n : ℕ) (T : ZFSet.{u}) (m : ℕ) : Prop :=
  n ≤ m ∧ ∀ t ∈ T, m ≤ lh t → Splits (2 * (n + 1)) T t

/-- The least length from which on the nodes have at least `2 (n + 1)` immediate successors, or `n`
if this is larger. -/
noncomputable def level (n : ℕ) (T : ZFSet.{u}) : ℕ := sInf {m | IsBound n T m}

/-- The level is one of the bounds. -/
theorem isBound_level (hT : IsWide V T) (n : ℕ) : IsBound n T (level n T) := by
  obtain ⟨m, hm⟩ := hT.wide (2 * (n + 1))
  exact Nat.sInf_mem (s := {m | IsBound n T m})
    ⟨max n m, le_max_left _ _, fun t ht h ↦ hm t ht ((le_max_right _ _).trans h)⟩

/-- The level is the least bound. -/
theorem level_le (h : IsBound n T m) : level n T ≤ m := Nat.sInf_le h

/-- Characterisation of the level as the least bound. -/
theorem level_eq (h : IsBound n T m) (h' : ∀ j < m, ¬ IsBound n T j) : level n T = m :=
  (level_le h).antisymm (not_lt.mp fun hl ↦ h' _ hl (Nat.sInf_mem (s := {m | IsBound n T m})
    ⟨m, h⟩))

/-- The levels increase with the number. -/
theorem level_succ (hT : IsWide V T) (n : ℕ) : level n T ≤ level (n + 1) T :=
  have h := isBound_level hT (n + 1)
  level_le ⟨by have := h.1; omega, fun t ht hl ↦ (h.2 t ht hl).mono (by omega)⟩

/-- The subtree `S` contains the nodes of `T` up to the level of `T` and has at least `n + 1`
immediate successors at the longer nodes. -/
structure Fuses (n : ℕ) (S T : ZFSet.{u}) : Prop where
  /-- The first tree is contained in the second one. -/
  sub : S ⊆ T
  /-- The nodes up to the level are kept. -/
  low : ∀ t ∈ T, lh t ≤ level n T → t ∈ S
  /-- The nodes above the level have many immediate successors. -/
  thick : ∀ t ∈ S, level n T ≤ lh t → Splits (n + 1) S t

/-- The relation is reflexive. -/
theorem Fuses.refl (hT : IsWide V T) (n : ℕ) : Fuses n T T :=
  ⟨fun _ h ↦ h, fun _ h _ ↦ h, fun t ht h ↦ ((isBound_level hT n).2 t ht h).mono (by omega)⟩

/-- Stronger trees have larger levels. -/
theorem Fuses.level_le (h : Fuses n S T) (hS : IsWide V S) (hT : IsWide V T) :
    level n T ≤ level n S := by
  have hb := isBound_level hS n
  refine PartitionTight.level_le ⟨hb.1, fun t ht h1 ↦ ?_⟩
  by_cases h2 : lh t ≤ level n T
  · exact (hb.2 t (h.low t ht h2) h1).enlarge h.sub
  · exact (isBound_level hT n).2 t ht (not_le.mp h2).le

/-- Immediate successors are kept below the level. -/
theorem Fuses.succs (h : Fuses n S T) (hT : IsWide V T) (ht : t ∈ T) (hl : lh t < level n T) :
    succs T t ⊆ succs S t := fun v hv ↦ by
  obtain ⟨hvT, -, hlv⟩ := (hT.mem_succs ht).mp hv
  exact ZFSet.mem_sep.mpr ⟨h.low v hvT (by omega), (ZFSet.mem_sep.mp hv).2⟩

/-- The relation is transitive. -/
theorem Fuses.trans (h : Fuses n R S) (h' : Fuses n S T) (hS : IsWide V S)
    (hT : IsWide V T) : Fuses n R T := by
  have hl := h'.level_le hS hT
  refine ⟨fun _ hx ↦ h'.sub (h.sub hx), fun t ht h1 ↦ h.low t (h'.low t ht h1) (h1.trans hl),
    fun t ht h1 ↦ ?_⟩
  by_cases h2 : level n S ≤ lh t
  · exact h.thick t ht h2
  · exact (h'.thick t (h.sub ht) h1).trans (size_mono (h.succs hS (h.sub ht) (not_le.mp h2)))

/-- **Fusion.** The intersection of a sequence of trees which decreases for the increasing orders is
a wide tree below all members of the sequence. -/
theorem exists_fuse {a : ℕ → ZFSet.{u}} (ha : ∀ i, IsWide V (a i))
    (h : ∀ i, Fuses i (a (i + 1)) (a i)) (hq : q ∈ V) (hqi : ∀ t, t ∈ q ↔ ∀ i, t ∈ a i) :
    IsWide V q ∧ ∀ i, Fuses i q (a i) := by
  let μ i := level i (a i)
  have hmono : ∀ i j, i ≤ j → a j ⊆ a i := fun i j hij ↦ by
    induction hij with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun _ hx ↦ ih ((h _).sub hx)
  have hμ : Monotone μ := monotone_nat_of_le_succ fun i ↦
    ((h i).level_le (ha (i + 1)) (ha i)).trans (level_succ (ha (i + 1)) i)
  have hid i : i ≤ μ i := (isBound_level (ha i) i).1
  have hstab {i t} (ht : t ∈ a i) (hl : lh t ≤ μ i) : t ∈ q := by
    refine (hqi t).mpr fun j ↦ ?_
    rcases le_total j i with hij | hij
    · exact hmono j i hij ht
    · induction hij with
      | refl => exact ht
      | step hij ih => exact (h _).low t ih (hl.trans (hμ hij))
  have hsuccs {i t} (hl : lh t < μ i) (ht : t ∈ q) : succs (a i) t ⊆ succs q t := fun v hv ↦ by
    obtain ⟨hva, -, hlv⟩ := ((ha i).mem_succs ((hqi t).mp ht i)).mp hv
    exact ZFSet.mem_sep.mpr ⟨hstab hva (by omega), (ZFSet.mem_sep.mp hv).2⟩
  have hthick i t (ht : t ∈ q) (hl : μ i ≤ lh t) : Splits (i + 1) q t := by
    classical
    have hex : ∃ j, lh t < μ j := ⟨lh t + 1, hid (lh t + 1)⟩
    obtain ⟨j, hj, hmin⟩ : ∃ j, lh t < μ j ∧ ∀ l < j, μ l ≤ lh t :=
      ⟨Nat.find hex, Nat.find_spec hex, fun l hl ↦ not_lt.mp (Nat.find_min hex hl)⟩
    have hij : i < j := by
      by_contra hc
      exact absurd (hμ (not_lt.mp hc)) (not_le.mpr (hl.trans_lt hj))
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' (Nat.succ_le_of_lt (Nat.zero_lt_of_lt hij))
    have h1 := (h j).thick t ((hqi t).mp ht _) (hmin j (Nat.lt_succ_self j))
    exact (h1.mono (by omega)).trans (size_mono (hsuccs hj ht))
  refine ⟨⟨hq, fun t ht ↦ (ha 0).sub ((hqi t).mp ht 0),
    ⟨∅, (hqi _).mpr fun i ↦ (ha i).empty_mem⟩,
    fun t ht s hs hst ↦ (hqi s).mpr fun i ↦ (ha i).down t ((hqi t).mp ht i) s hs hst,
    fun t ht ↦ ?_, fun k ↦ ⟨μ k, fun t ht hl ↦ (hthick k t ht hl).mono (by omega)⟩⟩, fun i ↦
      ⟨fun t ht ↦ (hqi t).mp ht i, fun t ht hl ↦ hstab ht hl, fun t ht hl ↦ hthick i t ht hl⟩⟩
  obtain ⟨v, hv⟩ := (ha (lh t + 1)).next t ((hqi t).mp ht _)
  exact ⟨v, hsuccs (hid (lh t + 1)) ht hv⟩

end TopologyByExample.Forcing.PartitionTight
