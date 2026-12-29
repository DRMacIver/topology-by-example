/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Cardinals.Inequalities
public import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# Ranked uncountable subsets of the countable ordinals

Represent a subset of size `ℵ₁` by an enumeration without repetitions. Passing
to a lower node strictly decreases the index of every retained point. Countably
many such lower nodes cannot cover the original node even modulo a countable set.
Choose a countable ordinal above the exceptions and closed under the maps from
the lower enumerations to the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.RankedPSpaces

open DowkerAlephTwo (Omega1 mk_omega1 countable_Iio_omega1)

/-- The common index set of isolated points, ordered as the first uncountable ordinal. -/
abbrev I := Omega1
/-- An uncountable set equipped with an enumeration assigning a countable rank to each point. -/
abbrev Node := I ↪ I

theorem inhabited_I : Nonempty I := Cardinal.nonempty_ord_toType (aleph_pos 1).ne'

theorem cof_I : Order.cof I = ℵ₁ :=
  (Ordinal.cof_toType _).trans Cardinal.isRegular_aleph_one.cof_ord

theorem bounded (S : Set I) (hc : S.Countable) : ∃ b, ∀ i ∈ S, i < b := by
  by_contra! hn
  have h := Order.cof_le (show IsCofinal S from fun i ↦ hn i)
  rw [cof_I] at h
  exact aleph0_lt_aleph_one.not_ge (h.trans (le_aleph0_iff_set_countable.mpr hc))

theorem countable_Iic (i : I) : (Iic i).Countable := by
  rw [← insert_Iio]
  exact (countable_Iio_omega1 _).insert _

theorem uncountable (p : Node) : ¬ (range p).Countable := by
  intro h
  have hle := le_aleph0_iff_set_countable.mpr h
  rw [mk_range_eq _ p.injective, show #I = ℵ₁ from mk_omega1] at hle
  exact aleph0_lt_aleph_one.not_ge hle

/-- Every point in the smaller range has strictly lower rank. -/
def Below (q p : Node) : Prop := ∀ i, ∃ j, i < j ∧ q i = p j

namespace Below

variable {p q r : Node}

theorem sub (h : Below q p) : range q ⊆ range p := by
  rintro _ ⟨i, rfl⟩
  obtain ⟨j, -, he⟩ := h i
  exact ⟨j, he.symm⟩

theorem trans (h : Below q p) (h' : Below p r) : Below q r := by
  intro i
  obtain ⟨j, hj, he⟩ := h i
  obtain ⟨k, hk, he'⟩ := h' j
  exact ⟨k, hj.trans hk, he.trans he'⟩

theorem drop (h : Below q p) {i j : I} (he : q i = p j) : i < j := by
  obtain ⟨k, hk, he'⟩ := h i
  exact p.injective (he'.symm.trans he) ▸ hk

theorem not_sub (h : Below q p) : ¬range p ⊆ range q := by
  intro he
  have := inhabited_I
  obtain ⟨m, -, hm⟩ := WellFounded.has_min (wellFounded_lt (α := I)) Set.univ univ_nonempty
  obtain ⟨i, hi⟩ := he (mem_range_self m)
  exact hm i (mem_univ _) (h.drop hi)

end Below

/-- A point remains even after deleting countably many lower nodes and countably
many isolated points. -/
theorem survives (p : Node) (S : Set Node) (hs : S.Countable) (hl : ∀ q ∈ S, Below q p)
    (E : Set I) (he : E.Countable) :
    ∃ i, p i ∉ E ∧ ∀ q ∈ S, p i ∉ range q := by
  classical
  obtain ⟨b, hb⟩ := bounded _ (he.preimage p.injective)
  have h : ∀ k : I, ∃ j : I, ∀ q ∈ S, ∀ a, q k = p a → a < j := by
    intro k
    obtain ⟨j, hj⟩ := bounded _ ((hs.image (fun q ↦ q k)).preimage p.injective)
    exact ⟨j, fun q hq a ha ↦ hj a ⟨q, hq, ha⟩⟩
  choose f hf using h
  have : NoMaxOrder I := ⟨fun a ↦ by
    obtain ⟨c, hc⟩ := bounded {a} (countable_singleton a)
    exact ⟨c, hc a rfl⟩⟩
  have : IsRegularCardinalOrder I := ⟨by rw [cof_I, Ordinal.type_toType]⟩
  have hc : IsClub {i : I | ∀ k < i, f k < i} :=
    IsClub.diag (by rw [cof_I]; exact aleph0_lt_aleph_one.ne') fun k ↦ isClub_Ioi (f k)
  obtain ⟨i, hi, hi'⟩ := hc.isCofinal b
  refine ⟨i, fun hpi ↦ hi'.not_gt (hb i hpi), ?_⟩
  rintro q hq ⟨k, hk⟩
  exact ((hf k q hq i hk).trans (hi k ((hl q hq).drop hk))).false

end TopologyByExample.OpenProblems.Resolved.RankedPSpaces
