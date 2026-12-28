/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Sequences of clopen sets avoiding countable subsets

Let X be a nonseparable zero-dimensional hereditarily Lindelöf space. If
no countable set has closure containing a given clopen set, we can find
a clopen subset of the same kind disjoint from a prescribed countable set.

If the countable subsets of X can be listed in ω₁ steps, we can thus avoid
them in turn by sequences of clopen sets, decreasing modulo finitely many
coordinates. At a limit stage each finite list of earlier sequences has
a common refinement on all sufficiently late coordinates. At coordinate n
we use the longest feasible initial list of length at most n.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter TopologicalSpace Cardinal

namespace TopologyByExample.CountableAvoidance

/-- Nonempty clopen sets on each level, decreasing eventually as the ordinal
increases, such that each countable set misses all levels at some stage. -/
public structure Tower (X : Type) [TopologicalSpace X] where
  /-- The clopen set in level n at stage α. -/
  col : OmegaOne → ℕ → Set X
  /-- All sets are clopen. -/
  clopen : ∀ a n, IsClopen (col a n)
  /-- No level is empty. -/
  nonempty : ∀ a n, (col a n).Nonempty
  /-- Later sequences eventually refine earlier ones. -/
  anti : ∀ a b, a ≤ b → ∀ᶠ n in atTop, col b n ⊆ col a n
  /-- One sequence avoids any given countable set. -/
  avoid : ∀ A : Set X, A.Countable → ∃ a, ∀ n, Disjoint (col a n) A

variable {X : Type} [TopologicalSpace X]

private abbrev Region (X : Type) [TopologicalSpace X] :=
  {U : Set X // IsClopen U ∧ ¬IsSeparable U}

variable [ZeroDimensionalSpace X] [HereditarilyLindelofSpace X]

private theorem shrink (U : Region X) (A : Set X) (ha : A.Countable) :
    ∃ V : Region X, V.val ⊆ U.val ∧ Disjoint V.val A := by
  let W := U.val \ closure A
  have hw : IsOpen W := U.property.1.isOpen.sdiff isClosed_closure
  choose B hc hx hb using fun x : W ↦ exists_isClopen_mem_of_isOpen hw x.property
  have hcov : W ⊆ ⋃ x, B x := fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩
  obtain ⟨D, hd, he⟩ := (HereditarilyLindelofSpace.isLindelof W).elim_countable_subcover
    B (fun x ↦ (hc x).isOpen) hcov
  have : Countable D := hd.to_subtype
  by_cases h : ∀ x : D, IsSeparable (B x.val)
  · exfalso
    apply U.property.2
    refine ((IsSeparable.iUnion h).union ha.isSeparable.closure).mono ?_
    intro x hu
    by_cases hxa : x ∈ closure A
    · exact Or.inr hxa
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (he ⟨hu, hxa⟩)
    exact Or.inl (mem_iUnion.mpr ⟨⟨y, hy⟩, hxy⟩)
  push Not at h
  obtain ⟨x, hn⟩ := h
  exact ⟨⟨B x.val, hc _, hn⟩, fun _ hy ↦ (hb _ hy).1,
    Set.disjoint_left.mpr fun _ hy hA ↦ (hb _ hy).2 (subset_closure hA)⟩

private theorem next_row (hn : ¬SeparableSpace X) (A : Set X) (ha : A.Countable)
    (a : OmegaOne) (old : ∀ b, b < a → ℕ → Region X) :
    ∃ r : ℕ → Region X, (∀ n, Disjoint (r n).val A) ∧
      ((∀ b (hb : b < a) c (hc : c < a), b < c →
        ∀ᶠ n in atTop, (old c hc n).val ⊆ (old b hb n).val) →
        ∀ b (hb : b < a), ∀ᶠ n in atTop, (r n).val ⊆ (old b hb n).val) := by
  classical
  have := (OmegaOne.countable_Iio a).to_subtype
  obtain ⟨e, hi⟩ := Countable.exists_injective_nat (Iio a)
  let P (n k : ℕ) := ∃ U : Region X,
    ∀ b : Iio a, e b < k → U.val ⊆ (old b b.property n).val
  have h0 (n) : P n 0 :=
    ⟨⟨univ, isClopen_univ, fun h ↦ hn (isSeparable_univ_iff.mp h)⟩,
      fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  choose U hu using fun n ↦ Nat.findGreatest_spec (Nat.zero_le n) (h0 n)
  choose r hr hd using fun n ↦ shrink (U n) A ha
  refine ⟨r, hd, fun h b hb ↦ ?_⟩
  let j : Iio a := ⟨b, hb⟩
  let F := e ⁻¹' Iic (e j)
  have hf : F.Finite := (finite_Iic (e j)).preimage hi.injOn
  obtain ⟨c, -, hm⟩ := hf.exists_maximal (show F.Nonempty from ⟨j, show e j ≤ e j from le_rfl⟩)
  have he (i) (hi : i ∈ F) :
      ∀ᶠ n in atTop, (old c c.property n).val ⊆ (old i i.property n).val := by
    rcases lt_or_eq_of_le (show i ≤ c from le_of_not_gt fun hc ↦
      hc.not_ge (hm hi hc.le)) with hl | rfl
    · exact h i i.property c c.property hl
    · exact Eventually.of_forall fun _ ↦ Subset.rfl
  filter_upwards [(eventually_all_finite hf).mpr he, eventually_gt_atTop (e j)] with n hn hne
  have hP : P n (e j + 1) :=
    ⟨old c c.property n, fun i he ↦ hn i (Nat.le_of_lt_succ he)⟩
  exact (hr n).trans (hu n j (Nat.le_findGreatest hne hP))

private noncomputable def row (hn : ¬SeparableSpace X) (f : OmegaOne → ℕ → X) :
    OmegaOne → ℕ → Region X :=
  wellFounded_lt.fix fun a old ↦
    (next_row hn (range (f a)) (countable_range _) a old).choose

private theorem row_spec (hn : ¬SeparableSpace X) (f : OmegaOne → ℕ → X) (a : OmegaOne) :
    (∀ n, Disjoint (row hn f a n).val (range (f a))) ∧
    ∀ b < a, ∀ᶠ n in atTop, (row hn f a n).val ⊆ (row hn f b n).val := by
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    have he : row hn f a =
        (next_row hn (range (f a)) (countable_range _) a (fun c _ ↦ row hn f c)).choose := by
      rw [row, WellFounded.fix_eq]
    rw [he]
    have hp := (next_row hn (range (f a)) (countable_range _) a
      (fun c _ ↦ row hn f c)).choose_spec
    exact ⟨hp.1, hp.2 fun b _ c hc h ↦ (ih c hc).2 b h⟩

/-- Under CH a nonseparable zero-dimensional hereditarily Lindelöf space of
size at most continuum carries a decreasing tower avoiding countable sets. -/
public theorem nonempty_tower [Nonempty X] (hn : ¬SeparableSpace X)
    (hX : #X ≤ 𝔠) (ch : continuum.{0} = aleph 1) : Nonempty (Tower X) := by
  classical
  obtain ⟨e⟩ := (Cardinal.le_def (ℕ → X) OmegaOne).mp (by
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    change #X ^ ℵ₀ ≤ #((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [mk_toType, Ordinal.card_omega, ← ch]
    exact (power_le_power_right hX).trans_eq continuum_power_aleph0)
  let f := Function.invFun e
  refine ⟨fun a n ↦ (row hn f a n).val, fun a n ↦ (row hn f a n).property.1, ?_, ?_, ?_⟩
  · intro a n
    by_contra h
    exact (row hn f a n).property.2 (not_nonempty_iff_eq_empty.mp h ▸
      countable_empty.isSeparable)
  · intro a b h
    rcases h.eq_or_lt with rfl | hl
    · exact Eventually.of_forall fun _ ↦ Subset.rfl
    exact (row_spec hn f b).2 a hl
  · intro A hA
    obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hA
    obtain ⟨a, rfl⟩ := Function.invFun_surjective e.injective g
    exact ⟨a, fun n ↦ ((row_spec hn f a).1 n).mono_right hg⟩

end TopologyByExample.CountableAvoidance
