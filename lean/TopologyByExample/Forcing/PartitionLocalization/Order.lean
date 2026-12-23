/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionLocalization.Basic
public import Mathlib.Order.Lattice.Nat

/-!
# Orders for the fusion of fat trees

For fat trees `S ⊆ T` we write `S ≤ₙ T` if `S` contains all nodes of `T` up to the least length from
which on all sets of labels of `T` are big with the exponent `n + 1`, and the sets of labels of `S`
at longer nodes are big with the exponent `n`. These relations are transitive, and every sequence
`a` with `a (i + 1) ≤ᵢ a i` has a lower bound for them, its intersection.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} {D : Params M}
  {q s t R S T U : ZFSet.{u}} {k m n : ℕ}

/-- The number `m` is at least `n`, and the sets of labels at nodes of length at least `m` are big
with the exponent `n + 1`. -/
def IsBound (D : Params M) (n : ℕ) (T : ZFSet.{u}) (m : ℕ) : Prop :=
  n ≤ m ∧ ∀ t ∈ T, m ≤ lh t → Spl D (n + 1) T t

/-- The least bound. -/
def level (D : Params M) (n : ℕ) (T : ZFSet.{u}) : ℕ := sInf {m | IsBound D n T m}

/-- The level is one of the bounds. -/
theorem isBound_level (hT : IsFat D V T) (n : ℕ) : IsBound D n T (level D n T) := by
  obtain ⟨m, hm⟩ := hT.big (n + 1)
  exact Nat.sInf_mem (s := {m | IsBound D n T m})
    ⟨max n m, le_max_left _ _, fun t ht h ↦ hm t ht ((le_max_right _ _).trans h)⟩

/-- The level is the least bound. -/
theorem level_le (h : IsBound D n T m) : level D n T ≤ m := Nat.sInf_le h

/-- Characterisation of the level as the least bound. -/
theorem level_eq (h : IsBound D n T m) (h' : ∀ j < m, ¬ IsBound D n T j) : level D n T = m :=
  (level_le h).antisymm (not_lt.mp fun hl ↦ h' _ hl (Nat.sInf_mem (s := {m | IsBound D n T m})
    ⟨m, h⟩))

/-- The levels increase with the number. -/
theorem level_succ (hT : IsFat D V T) (n : ℕ) : level D n T ≤ level D (n + 1) T :=
  have h := isBound_level hT (n + 1)
  level_le ⟨by have := h.1; omega, fun t ht hl ↦ (h.2 t ht hl).mono (by omega)⟩

/-- The subtree `S` contains the nodes of `T` up to the level of `T`, and its sets of labels at the
longer nodes are big with the exponent `n`. -/
structure Fuses (D : Params M) (n : ℕ) (S T : ZFSet.{u}) : Prop where
  /-- The first tree is contained in the second one. -/
  sub : S ⊆ T
  /-- The nodes up to the level are kept. -/
  low : ∀ t ∈ T, lh t ≤ level D n T → t ∈ S
  /-- The sets of labels above the level are big. -/
  thick : ∀ t ∈ S, level D n T ≤ lh t → Spl D n S t

/-- The relation is reflexive. -/
theorem Fuses.refl (hT : IsFat D V T) (n : ℕ) : Fuses D n T T :=
  ⟨fun _ h ↦ h, fun _ h _ ↦ h, fun t ht h ↦ ((isBound_level hT n).2 t ht h).mono (by omega)⟩

/-- Stronger trees have larger levels. -/
theorem Fuses.level_le (h : Fuses D n S T) (hS : IsFat D V S) (hT : IsFat D V T) :
    level D n T ≤ level D n S := by
  have hb := isBound_level hS n
  refine PartitionLocalization.level_le ⟨hb.1, fun t ht h1 ↦ ?_⟩
  by_cases h2 : lh t ≤ level D n T
  · exact (hb.2 t (h.low t ht h2) h1).enlarge h.sub
  · exact (isBound_level hT n).2 t ht (not_le.mp h2).le

/-- Labels are kept below the level. -/
theorem Fuses.labels (h : Fuses D n S T) (hT : IsFat D V T) (ht : t ∈ T) (hl : lh t < level D n T) :
    nums (lab T t) ⊆ nums (lab S t) := fun d hd ↦
  mem_nums_lab.mpr (h.low _ (mem_nums_lab.mp hd) (by rw [lh_snoc (hT.seq ht)]; omega))

/-- The relation is transitive. -/
theorem Fuses.trans (h : Fuses D n R S) (h' : Fuses D n S T) (hS : IsFat D V S)
    (hT : IsFat D V T) : Fuses D n R T := by
  have hl := h'.level_le hS hT
  refine ⟨fun _ hx ↦ h'.sub (h.sub hx), fun t ht h1 ↦ h.low t (h'.low t ht h1) (h1.trans hl),
    fun t ht h1 ↦ ?_⟩
  by_cases h2 : level D n S ≤ lh t
  · exact h.thick t ht h2
  · exact hasBig_mono (h'.thick t (h.sub ht) h1) le_rfl (h.labels hS (h.sub ht) (not_le.mp h2))

/-- The relations become weaker for smaller numbers. -/
theorem Fuses.mono (h : Fuses D n S T) (hT : IsFat D V T) (hm : m ≤ n) : Fuses D m S T := by
  have hl : level D m T ≤ level D n T := monotone_nat_of_le_succ (level_succ hT) hm
  refine ⟨h.sub, fun t ht hlt ↦ h.low t ht (hlt.trans hl), fun t ht hlt ↦ ?_⟩
  by_cases h1 : level D n T ≤ lh t
  · exact (h.thick t ht h1).mono hm
  · exact hasBig_mono ((isBound_level hT m).2 t (h.sub ht) hlt) (by omega)
      (h.labels hT (h.sub ht) (not_le.mp h1))

/-- **Fusion.** The intersection of a sequence of trees which decreases for the increasing orders is
a fat tree below all members of the sequence. -/
theorem exists_fuse {a : ℕ → ZFSet.{u}} (ha : ∀ i, IsFat D V (a i))
    (h : ∀ i, Fuses D i (a (i + 1)) (a i)) (hq : q ∈ V) (hqi : ∀ t, t ∈ q ↔ ∀ i, t ∈ a i) :
    IsFat D V q ∧ ∀ i, Fuses D i q (a i) := by
  let μ i := level D i (a i)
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
  have hlab {i t} (hl : lh t < μ i) (ht : t ∈ q) : nums (lab (a i) t) ⊆ nums (lab q t) :=
    fun d hd ↦ mem_nums_lab.mpr (hstab (mem_nums_lab.mp hd) (by
      rw [lh_snoc ((ha i).seq ((hqi t).mp ht i))]; omega))
  have hthick i t (ht : t ∈ q) (hl : μ i ≤ lh t) : Spl D i q t := by
    classical
    have hex : ∃ j, lh t < μ j := ⟨lh t + 1, hid (lh t + 1)⟩
    obtain ⟨j, hj, hmin⟩ : ∃ j, lh t < μ j ∧ ∀ l < j, μ l ≤ lh t :=
      ⟨Nat.find hex, Nat.find_spec hex, fun l hl ↦ not_lt.mp (Nat.find_min hex hl)⟩
    have hij : i < j := by
      by_contra hc
      exact absurd (hμ (not_lt.mp hc)) (not_le.mpr (hl.trans_lt hj))
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' (Nat.succ_le_of_lt (Nat.zero_lt_of_lt hij))
    have h1 := (h j).thick t ((hqi t).mp ht _) (hmin j (Nat.lt_succ_self j))
    exact hasBig_mono h1 (by omega) (hlab hj ht)
  refine ⟨⟨hq, ⟨fun t ht ↦ (ha 0).tree.sub ((hqi t).mp ht 0),
    (hqi _).mpr fun i ↦ (ha i).tree.ne,
    fun t ht s hs hst ↦ (hqi s).mpr fun i ↦ (ha i).tree.down t ((hqi t).mp ht i) s hs hst,
    fun t ht ↦ ?_⟩, fun k ↦ ⟨μ k, fun t ht hl ↦ hthick k t ht hl⟩⟩, fun i ↦
      ⟨fun t ht ↦ (hqi t).mp ht i, fun t ht hl ↦ hstab ht hl, fun t ht hl ↦ hthick i t ht hl⟩⟩
  obtain ⟨d, hd⟩ := (ha (lh t + 1)).tree.next t ((hqi t).mp ht _)
  exact ⟨d, mem_nums_lab.mp (hlab (hid (lh t + 1)) ht (mem_nums_lab.mpr hd))⟩

end TopologyByExample.Forcing.PartitionLocalization
