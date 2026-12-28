/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConditionalBasesPairs
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# A decodable triple colouring on ω₂

This is a block variant of the argument of J. López-Abad and S. Todorcevic,
*Positional graphs and conditional structure of weakly null sequences*, §§4–5.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Positional


open Filter Cardinal Set
open scoped Cardinal

/-- A free ultrafilter concentrated on a specified range, making triples admissible. -/
def Ready {I : Type} (P : Paint I) (s : ℕ → I) (U : Ultrafilter I) : Prop :=
  (∀ x, ∀ᶠ y in U.toFilter, y ≠ x) ∧ (∀ᶠ x in U.toFilter, x ∈ range s) ∧
  ∀ᶠ x in U.toFilter, ∀ᶠ b in U.toFilter, ∀ᶠ c in U.toFilter, P.ok x b c

private theorem shifted {I J : Type} [LinearOrder I] [LinearOrder J] [WellFoundedLT J]
    (U : Ultrafilter I) (free : ∀ x, ∀ᶠ y in U.toFilter, y ≠ x)
    (incr : ∀ᶠ a in U.toFilter, ∀ᶠ b in U.toFilter, a < b)
    (e : I → I → J) (inj : ∀ {a a' b}, a < b → a' < b → e a b = e a' b → a = a') :
    ∀ᶠ a in U.toFilter, ∀ᶠ b in U.toFilter, ∀ᶠ c in U.toFilter, e a b < e b c := by
  have neq : ∀ᶠ a in U.toFilter, ∀ᶠ b in U.toFilter, ∀ᶠ c in U.toFilter, ¬ e a b = e b c := by
    simp only [Ultrafilter.eventually_not]
    intro h
    obtain ⟨a, ha, ia⟩ := (h.and incr).exists
    obtain ⟨a', ⟨ha', ia'⟩, ne⟩ := ((h.and incr).and (free a)).exists
    obtain ⟨b, ⟨hb, hb'⟩, ab, ab'⟩ := ((ha.and ha').and (ia.and ia')).exists
    obtain ⟨c, hc, hc'⟩ := (hb.and hb').exists
    exact ne (inj ab' ab (hc'.trans hc.symm))
  by_contra h
  simp only [← Ultrafilter.eventually_not] at h
  let R (a b : I) := ∀ᶠ c in U.toFilter, e b c < e a b
  let Q (a : I) := ∀ᶠ b in U.toFilter, R a b
  have q : ∀ᶠ a in U.toFilter, Q a :=
    (h.and neq).mono fun _ ha => (ha.1.and ha.2).mono fun _ hb =>
      (hb.1.and hb.2).mono fun _ hc => lt_of_le_of_ne (le_of_not_gt hc.1) (Ne.symm hc.2)
  let S : Set J := {j | ∃ a b, Q b ∧ R a b ∧ e a b = j}
  have non : S.Nonempty := by
    obtain ⟨a, ha⟩ := q.exists
    obtain ⟨b, hb, r⟩ := (q.and ha).exists
    exact ⟨_, a, b, hb, r, rfl⟩
  obtain ⟨_, ⟨a, b, hb, r, rfl⟩, least⟩ := wellFounded_lt.has_min S non
  obtain ⟨c, ⟨hc, bc⟩, lt⟩ := ((q.and hb).and r).exists
  exact least _ ⟨b, c, hc, bc, rfl⟩ lt

private theorem injections {I J : Type} [LinearOrder I] [Nonempty J]
    (h : ∀ i : I, #(Iio i) ≤ #J) :
    ∃ e : I → I → J, ∀ {a a' b}, a < b → a' < b → e a b = e a' b → a = a' := by
  let g := fun i => (show Nonempty (Iio i ↪ J) from h i).some
  refine ⟨fun a b => if l : a < b then g b ⟨a, l⟩ else Classical.arbitrary J, ?_⟩
  intro a a' b l l' eq
  simp only [dite_eq_left l, dite_eq_left l'] at eq
  exact congrArg Subtype.val ((g b).injective eq)

/-- All proper initial segments of the initial ordinal have smaller cardinality. -/
theorem small_segment {k : Cardinal.{0}} (i : k.ord.ToType) : #(Iio i) < k := by
  simpa using Cardinal.mk_Iio_lt i (by simp [Ordinal.type_toType])

/-- The two successive predecessor enumerations give a colouring on the initial ordinal ω₂. -/
theorem colouring :
    ∃ P : Paint (aleph.{0} 2).ord.ToType, ∀ s : ℕ → (aleph.{0} 2).ord.ToType,
      StrictMono s → ∃ U, Ready P s U := by
  let I := (aleph.{0} 2).ord.ToType
  let J := (aleph.{0} 1).ord.ToType
  have : Nonempty J := Cardinal.mk_ne_zero_iff.mp (by
    rw [show #J = ℵ₁ by simp [J]]
    exact (aleph_pos 1).ne')
  obtain ⟨e, he⟩ := injections (I := I) (J := J) fun i => by
    rw [show #J = ℵ₁ by simp [J]]
    apply Order.le_of_lt_succ
    rw [succ_aleph, one_add_one_eq_two]
    exact small_segment i
  obtain ⟨g, hg⟩ := injections (I := J) (J := ℕ) fun j => by
    rw [mk_nat, ← lt_aleph_one_iff]
    exact small_segment j
  let P : Paint I := {
    f := fun a b c => g (e a b) (e b c)
    ok := fun a b c => a < b ∧ e a b < e b c
    decode := fun h k eq => he h.1 k.1 (hg h.2 k.2 eq) }
  refine ⟨P, fun s hs => ?_⟩
  let U := (hyperfilter ℕ).map s
  have rangeU : ∀ᶠ x in U.toFilter, x ∈ range s :=
    show ∀ᶠ i in (hyperfilter ℕ).toFilter, s i ∈ range s from
      Eventually.of_forall fun i => mem_range_self i
  have tail (i : ℕ) : ∀ᶠ x in U.toFilter, s i < x :=
    show ∀ᶠ j in (hyperfilter ℕ).toFilter, s i < s j from
      ((eventually_gt_atTop i).filter_mono Nat.hyperfilter_le_atTop).mono fun _ h => hs h
  have free (x : I) : ∀ᶠ y in U.toFilter, y ≠ x := by
    by_cases hx : x ∈ range s
    · obtain ⟨i, rfl⟩ := hx
      exact (tail i).mono fun _ h => h.ne'
    · exact rangeU.mono fun _ hy eq => hx (eq ▸ hy)
  have incr : ∀ᶠ a in U.toFilter, ∀ᶠ b in U.toFilter, a < b :=
    rangeU.mono fun _ ⟨i, eq⟩ => eq ▸ tail i
  exact ⟨U, free, rangeU, (incr.and (shifted U free incr e he)).mono fun _ ha =>
    (ha.1.and ha.2).mono fun _ hb => hb.2.mono fun _ hc => ⟨hb.1, hc⟩⟩

end TopologyByExample.OpenProblems.Resolved.Positional

