/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactBook
public import TopologyByExample.Spaces.AlphaTwoCompactCharacter

/-!
# Reserving unit vectors for density

Include, among the sets on which the new character must keep taking nonzero
values, the unit vectors annihilated by any given finite list of predecessors.
Each such set contains a tail of every row, so it is uncontrolled.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)

variable {α : OmegaOne} (c : Iio α → Char)

/-- A finite list of older characters can be left unchanged while toggling the
new value, using a single unit vector outside a specified finite set. -/
def Fresh (d : Char) : Prop :=
  ∀ (S : Finset D) (T : Finset (Iio α)), ∃ t ∉ S,
    d (unit t) ≠ 0 ∧ ∀ i ∈ T, c i (unit t) = 0

private def candidates (T : Finset (Iio α)) : Set K :=
  {x | ∃ t, x = unit t ∧ ∀ i ∈ T, c i (unit t) = 0}

variable {A : Set (Set K)}

/-- A controlled set omits arbitrarily late units of at least one row. -/
def Omits (A : Set (Set K)) : Prop :=
  ∀ P, Controlled A P → ∃ n, ∀ m : ℕ, ∃ j ≥ m, unit (n, j) ∉ P

theorem Good.omits (h : Good A) : Omits A := by
  intro P hp
  obtain ⟨n, hn⟩ := (h.controlled hp).misses_row
  exact ⟨n, fun m ↦ ⟨m, le_rfl, fun he ↦ disjoint_left.mp hn he (mem_range_self m)⟩⟩

private theorem uncontrolled (hg : Omits A) (hc : ∀ i n, Null (c i) (row n))
    (T : Finset (Iio α)) : ¬Controlled A (candidates c T) := by
  intro h
  obtain ⟨n, hn⟩ := hg _ h
  have hi : Injective (fun j : ℕ ↦ (n, j)) := fun _ _ h ↦ (Prod.mk.inj h).2
  have hv (i : Iio α) : ∀ᶠ j in cofinite, c i (unit (n, j)) = 0 := by
    have ht := (hc i n).tendsto (null_units.comp hi.tendsto_cofinite)
      (Eventually.of_forall fun j ↦ mem_range_self j)
    exact ht (show {(0 : F)} ∈ 𝓝 (0 : F) from by rw [nhds_discrete]; exact mem_pure.mpr rfl)
  have hu := (eventually_all_finset T).mpr fun i _ ↦ hv i
  rw [Nat.cofinite_eq_atTop] at hu
  obtain ⟨m, hm⟩ := eventually_atTop.mp hu
  obtain ⟨j, hj, he⟩ := hn m
  exact he ⟨(n, j), rfl, hm j hj⟩

theorem choose_fresh (ha : A.Countable) (hg : Omits A) (had : Admissible A)
    (hc : ∀ i n, Null (c i) (row n)) (W : Set K) :
    ∃ d : Char, (∀ P ∈ A, Null d P) ∧ (Controlled A W ∨ ¬Null d W) ∧ Fresh c d := by
  classical
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset (Iio α))
  let T : ℕ → Set K
    | 0 => if Controlled A W then candidates c ∅ else W
    | n + 1 => candidates c (f n)
  have ht (n : ℕ) : ¬Controlled A (T n) := by
    cases n with
    | zero =>
      simp only [T]
      split
      · exact uncontrolled c hg hc _
      assumption
    | succ n => exact uncontrolled c hg hc _
  obtain ⟨d, hd, he⟩ := prevent_all ha had T ht
  refine ⟨d, hd, or_iff_not_imp_left.mpr fun h ↦ ?_, fun S U ↦ ?_⟩
  · simpa [T, h] using he 0
  obtain ⟨n, rfl⟩ := hf U
  by_contra! h
  refine he (n + 1) ((S.finite_toSet.image unit).subset ?_)
  rintro _ ⟨⟨t, rfl, ht⟩, hn⟩
  exact ⟨t, by_contra fun h' ↦ (h t h' hn).elim fun i hi ↦ hi.2 (ht i hi.1), rfl⟩

end TopologyByExample.Alpha.CompactRamsey
