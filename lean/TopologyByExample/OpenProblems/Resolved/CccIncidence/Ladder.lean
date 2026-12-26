/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Finite

/-!
# A simultaneous forcing for families of increasing ladders

We implement the positive coordinates of the ideal forcing of Eisworth,
Nyikos and Shelah, *Gently killing S-spaces*, §2. At each coordinate the
ladder is increasing modulo finite sets. The ideal used in the order is
the family of sets almost contained in a ladder term.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A family indexed by ordinals of ladders increasing modulo finite sets. -/
structure Ladder (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The coordinate labels. -/
  I : ZFSet.{u}
  /-- The labels belong to the model as a set. -/
  labels : I ∈ V
  /-- Each label is an ordinal. -/
  ord : ∀ i ∈ I, ZFSet.IsOrdinal i
  /-- Membership table, with entries (coordinate, stage, point). -/
  graph : ZFSet.{u}
  /-- The table belongs to the model. -/
  mem : graph ∈ V
  /-- Each ladder term lies below its index. -/
  below : ∀ i ∈ I, ∀ α ∈ aleph1In V, ∀ x ∈ aleph1In V,
    ZFSet.pair i (ZFSet.pair α x) ∈ graph → x ∈ α
  /-- Earlier terms are almost contained in later ones. -/
  inc : ∀ i ∈ I, ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, α ∈ β →
    Set.Finite {x | x ∈ aleph1In V ∧ ZFSet.pair i (ZFSet.pair α x) ∈ graph ∧
      ZFSet.pair i (ZFSet.pair β x) ∉ graph}

namespace Ladder

variable (T : Ladder V) {i j x y a b t u v α β γ δ e f p q z r : ZFSet.{u}}

/-- Membership of the indicated ladder term. -/
def Has (i α x : ZFSet.{u}) : Prop := ZFSet.pair i (ZFSet.pair α x) ∈ T.graph

/-- The space of positive entries. -/
def points := ZFSet.prod T.I (aleph1In V)

/-- The positive entries form a set in the model. -/
theorem points_mem : T.points ∈ V := prod_mem T.labels aleph1In_mem

/-- The family of possible supports. -/
def supports := b3FinSubsetsIn V T.I

/-- The set of supports belongs to the model. -/
theorem supports_mem : T.supports ∈ V := b3FinSubsetsIn_mem T.labels

/-- Almost inclusion of a whole coordinate of p in the ladder term at α. -/
def Covered (p i α : ZFSet.{u}) : Prop :=
  ∃ e ∈ b3FinSubsetsIn V (aleph1In V), ∀ x ∈ aleph1In V,
    ZFSet.pair i x ∈ p → x ∈ e ∨ T.Has i α x

/-- The local test on a positive entry. -/
def Small (t p : ZFSet.{u}) : Prop :=
  ∃ i ∈ T.I, ∃ x ∈ aleph1In V, t = ZFSet.pair i x ∧ ∃ α ∈ aleph1In V, T.Covered p i α

/-- At stage α forbid the complement of the ladder term minus e on the coordinates in u. -/
def ban (u α e : ZFSet.{u}) := ZFSet.pairSep
  (fun i x ↦ i ∈ u ∧ (x ∈ e ∨ ¬ T.Has i α x)) T.I (aleph1In V)

/-- Pointwise description of this test. -/
theorem mem_ban : ZFSet.pair i x ∈ T.ban u α e ↔ i ∈ T.I ∧ x ∈ aleph1In V ∧
    i ∈ u ∧ (x ∈ e ∨ ¬ T.Has i α x) := TreePoset.pair_mem_sep

/-- A forbidden entry has a coordinate in the support. -/
theorem of_ban (ht : t ∈ T.ban u α e) :
    ∃ i ∈ T.I, ∃ x ∈ aleph1In V, t = ZFSet.pair i x ∧ i ∈ u ∧ (x ∈ e ∨ ¬ T.Has i α x) :=
  ZFSet.mem_pairSep.mp ht

/-- The forbidden set is a subset of the points. -/
theorem ban_subset : T.ban u α e ⊆ T.points := by
  intro t ht
  obtain ⟨i, hi, x, hx, rfl, -⟩ := T.of_ban ht
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩

/-- Ban sets with internal data are internal. -/
theorem ban_mem (hu : u ∈ V) (ha : α ∈ V) (he : e ∈ V) : T.ban u α e ∈ V := by
  have hg := T.mem
  unfold ban Has
  exact pairSep_mem (by zfdef) T.labels aleph1In_mem

/-- The membership test for the rules. -/
def IsBan (u α e z : ZFSet.{u}) : Prop :=
  ∀ i ∈ T.I, ∀ x ∈ aleph1In V,
    ZFSet.pair i x ∈ z ↔ i ∈ u ∧ (x ∈ e ∨ ¬ T.Has i α x)

/-- A test is determined by membership of its points. -/
theorem isBan_iff (hz : z ⊆ T.points) : T.IsBan u α e z ↔ z = T.ban u α e := by
  constructor
  · intro h
    ext t
    by_cases ht : t ∈ T.points
    · obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp ht
      rw [T.mem_ban, and_iff_right hi, and_iff_right hx]
      exact h _ hi _ hx
    exact iff_of_false (fun h ↦ ht (hz h)) (fun h ↦ ht (T.ban_subset h))
  · rintro rfl i hi x hx
    rw [T.mem_ban, and_iff_right hi, and_iff_right hx]

/-- The rule table contains all finite omissions on every finite support. -/
def rules := ZFSet.sep (fun t ↦ ∃ u ∈ T.supports, ∃ α ∈ aleph1In V,
    ∃ z ∈ powersetIn V T.points, t = ZFSet.pair u (ZFSet.pair α z) ∧
    ∃ e ∈ b3FinSubsetsIn V (aleph1In V), T.IsBan u α e z)
  (ZFSet.prod T.supports (ZFSet.prod (aleph1In V) (powersetIn V T.points)))

/-- The rule table belongs to the model. -/
theorem rules_mem : T.rules ∈ V := by
  have hi := T.labels
  have hg := T.mem
  have hu := T.supports_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hx := powersetIn_mem T.points_mem
  have hf := b3FinSubsetsIn_mem ho
  refine sep_mem_of_definable ?_ (prod_mem hu (prod_mem ho hx))
  unfold IsBan Has
  zfdef

/-- All possible rows have exactly the prescribed form. -/
theorem of_rule (hr : ZFSet.pair u (ZFSet.pair α z) ∈ T.rules) :
    ∃ e ∈ b3FinSubsetsIn V (aleph1In V), z = T.ban u α e := by
  obtain ⟨-, v, -, β, -, y, hy, he, e, hf, hb⟩ := ZFSet.mem_sep.mp hr
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨e, hf, (T.isBan_iff ((mem_powersetIn T.points_mem).mp hy).2).mp hb⟩

/-- Each prescribed finite omission is allowed. -/
theorem rule (hu : u ∈ T.supports) (ha : α ∈ aleph1In V)
    (he : e ∈ b3FinSubsetsIn V (aleph1In V)) :
    T.ban u α e ∈ powersetIn V T.points ∧ ZFSet.pair u (ZFSet.pair α (T.ban u α e)) ∈ T.rules := by
  have hz := (mem_powersetIn T.points_mem).mpr ⟨T.ban_mem (trans T.supports_mem hu)
    (trans aleph1In_mem ha) (trans (b3FinSubsetsIn_mem aleph1In_mem) he), T.ban_subset⟩
  exact ⟨hz, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu,
    ZFSet.pair_mem_prod.mpr ⟨ha, hz⟩⟩, u, hu, α, ha, _, hz, rfl, e, he,
    (T.isBan_iff T.ban_subset).mpr rfl⟩⟩

/-- The simultaneous ideal forcing data, with all parameters needed for reflection. -/
def scheme : Scheme V where
  X := T.points
  U := T.supports
  rules := T.rules
  tag := ZFSet.pair (powersetIn V T.points)
    (ZFSet.pair T.rules (ZFSet.pair T.I T.graph))
  points := T.points_mem
  supports := T.supports_mem
  tests := T.rules_mem
  data := pair_mem (powersetIn_mem T.points_mem) (pair_mem T.rules_mem (pair_mem T.labels T.mem))
  small := T.Small
  formula := by
    have hi := T.labels
    have hg := T.mem
    have ho : aleph1In V ∈ V := aleph1In_mem
    have hf := b3FinSubsetsIn_mem ho
    unfold Small Covered Has
    zfdef
  mono := by
    rintro t p q - - hs - - ⟨i, hi, x, hx, ht, α, hα, e, he, h⟩
    exact ⟨i, hi, x, hx, ht, α, hα, e, he, fun y hy hpy ↦
      h y hy (hs _ hpy (ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩))⟩

/-- The forcing order attached to the whole family. -/
abbrev poset := T.scheme.system.poset

end Ladder

end TopologyByExample.Forcing.ENS
